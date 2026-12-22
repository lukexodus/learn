## Start Stop Logic in PLC Programs

### Overview

**Start/stop logic** is the most common control pattern in PLC programming. It lets an operator, or another part of the program, start equipment such as a motor, pump, fan, or conveyor with a momentary command, keeps the equipment running after that command ends, and stops it when a stop command, fault, or lost permission appears. The pattern is built in Ladder Diagram (LD), defined in IEC 61131-3, and it carries over to Structured Text and Function Block Diagram.

Five terms used throughout:

- A **rung** is one horizontal network of conditions (contacts) and actions (coils or instructions) between the left and right power rails.
- **Power flow** (logical continuity) is the metaphor for whether a path of TRUE elements exists from the left rail to a given point. No electrical current moves through a PLC program, because the processor evaluates Boolean values in memory.
- A **normally open (NO) contact** `--[ ]--` passes power flow when its bit is 1. A **normally closed (NC) contact** `--[/]--` passes power flow when its bit is 0.
- A **seal-in (holding) circuit** places an output's own NO contact in parallel with the momentary start condition, so the output holds itself on after Start is released.
- A **scan** is the repeating cycle in which the PLC samples inputs, solves the program from top to bottom, and updates outputs.

**Key Points**

- The core structure is **starts in parallel, stops in series**. Alternative start sources and the seal-in contact form a parallel block, and every stop condition and run permission sits in series with the whole block.
- Stop conditions are normally **dominant**. If Start and Stop are active together, the output goes or stays off.
- Stop and safety-related field devices are wired **normally closed**, so a broken wire reads as a stop. An NC-wired stop button therefore appears in the program as an **NO contact** on a bit that reads 1 when healthy.
- Start/stop logic usually grows beyond one rung. Real designs add **permissives**, **interlocks**, **run feedback supervision**, **fault latching**, **pre-start warnings**, **sequencing**, and **restart control**.
- **Unintended restart** is the main hazard of poorly designed start/stop logic, for example after a power loss, a stop condition clearing, or a held start signal.
- A program-level stop is **not** a safety function. Emergency stops and personnel protection require certified hard-wired devices or safety-rated controllers.
- Instruction names, memory retention, and first-scan behavior vary across vendors and software versions. Verify against the target platform's documentation.

---

### Control Philosophies: Three-Wire and Two-Wire

Start/stop control comes from two classical relay-panel philosophies.

| Aspect | Three-Wire (Momentary) Control | Two-Wire (Maintained) Control |
| --- | --- | --- |
| Command device | Momentary Start and momentary Stop pushbuttons | Maintained switch, level switch, thermostat, or automatic contact |
| Holding mechanism | Seal-in contact holds the output | The command itself is held |
| Behavior after power loss and restoration | Stays off until Start is pressed again | Restarts automatically if the command is still present |
| Behavior after a stop condition clears | Stays off | Restarts automatically if the command is still present |
| Typical applications | Motors, conveyors, machinery where unexpected restart is hazardous | Pumps controlled by level switches, ventilation, remotely supervised plant items |
| Main risk | Seal-in fails to hold (design error) | Unexpected automatic restart |

**Two-wire equivalent in a PLC**

```plaintext
|  Run_Switch    Stop_OK    Interlock_OK              Pump_Run |
|---[ ]----------[ ]----------[ ]----------------------( )-----|
```

$$Pump\_Run = Run\_Switch \cdot Stop\_OK \cdot Interlock\_OK$$

Two-wire logic needs no seal-in, because the output follows the command. Use it only where automatic restart is acceptable and has been assessed as safe.

---

### The Basic Start/Stop Rung

#### Tag Definitions

| Tag | Type | Description |
| --- | --- | --- |
| `Start_PB` | Input | NO pushbutton, 1 = pressed |
| `Stop_PB` | Input | NC pushbutton, 1 = not pressed (healthy), 0 = pressed or wire broken |
| `Overload_OK` | Input | Overload relay auxiliary, 1 = healthy |
| `Motor_Run` | Output | Motor contactor coil |

#### Ladder Representation

```plaintext
|  Start_PB    Stop_PB     Overload_OK             Motor_Run   |
|---[ ]----+-----[ ]----------[ ]-------------------( )--------|
|          |                                                  |
|  Motor_Run                                                  |
|---[ ]----+                                                  |
```

$$Motor\_Run = (Start\_PB + Motor\_Run) \cdot Stop\_PB \cdot Overload\_OK$$

#### Structured Text Equivalent



```
Motor_Run := (Start_PB OR Motor_Run) AND Stop_PB AND Overload_OK;
```

#### Sequence of Operation

1. **Idle:** `Start_PB` = 0 and `Motor_Run` = 0. Neither parallel path passes power flow, so the coil is off.
2. **Start pressed:** `Start_PB` = 1 and the series conditions are healthy. Power flow reaches the coil and `Motor_Run` becomes 1.
3. **Start released:** `Start_PB` returns to 0. The seal-in contact now reads `Motor_Run` = 1 and keeps the path open.
4. **Stop pressed or condition lost:** a series contact opens, `Motor_Run` becomes 0, and the seal-in contact opens with it. Releasing Stop does not restart the motor.

#### Scan Trace

| Scan | Start_PB | Stop_PB | Overload_OK | Motor_Run (before) | Motor_Run (after) | Explanation |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 0 | 1 | 1 | 0 | 0 | Idle |
| 2 | 1 | 1 | 1 | 0 | 1 | Start closes the rung |
| 3 | 0 | 1 | 1 | 1 | 1 | Seal-in holds |
| 4 | 0 | 0 | 1 | 1 | 0 | Stop opens the series path |
| 5 | 0 | 1 | 1 | 0 | 0 | Stop released, no restart |
| 6 | 1 | 0 | 1 | 0 | 0 | Start while Stop is active, blocked |
| 7 | 1 | 1 | 1 | 0 | 1 | Start accepted |
| 8 | 0 | 1 | 0 | 1 | 0 | Overload trip drops the output |

The seal-in contact reads the value of `Motor_Run` left from the previous scan. The hold therefore depends on the coil bit keeping its value between scans, which a standard coil does.

---

### Stop Polarity and Fail-Safe Wiring

A stop device should fail toward stopping. An NC field contact does this: the circuit is closed at rest, so a broken wire, loose terminal, or failed input looks the same as a Stop press.

| Condition | `Stop_PB` Bit | Program Meaning |
| --- | --- | --- |
| Button released, wiring healthy | 1 | Permit run |
| Button pressed | 0 | Stop |
| Wire broken | 0 | Stop (fails safe) |
| Input module channel failed open | 0 | Stop (typically) |

**Polarity rules**

| Field Device | Bit Value When Healthy | Contact in Run Path |
| --- | --- | --- |
| NC stop pushbutton | 1 | **NO contact** `--[ ]--` |
| NO stop pushbutton | 0 | NC contact `--[/]--` (does **not** fail safe on a wire break) |
| NC overload relay auxiliary | 1 | NO contact |
| NO fault relay (closes on fault) | 0 | NC contact |

Document the meaning of each bit in the tag description, such as `Stop_PB` "1 = not pressed". Many beginner errors come from confusing the physical device type with the contact symbol.

---

### Stop-Dominant versus Start-Dominant

In the basic rung the Stop contact is in series **after** the parallel block, so Stop overrides both Start and the seal-in.

| Start_PB | Stop_PB (1 = healthy) | Motor_Run (before) | Motor_Run (after) |
| --- | --- | --- | --- |
| 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 1 |
| 0 | 1 | 1 | 1 |
| 1 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 |

A **start-dominant** variant places Stop only in the seal-in path:

```plaintext
|  Start_PB                                           Motor_Run   |
|---[ ]----+-----------------------------------------( )---------|
|          |                                                      |
|  Motor_Run  Stop_PB                                             |
|---[ ]--------[ ]-----+                                          |
```

$$Motor\_Run = Start\_PB + Motor\_Run \cdot Stop\_PB$$

| Variant | Equation | Start and Stop Both Active |
| --- | --- | --- |
| Stop-dominant | $(Start + Q) \cdot Stop_{OK}$ | Output off |
| Start-dominant | $Start + Q \cdot Stop_{OK}$ | Output on |

Use stop-dominant logic for motors and actuators, where off is the safe state. Start-dominant logic suits fault or alarm capture, where a trip must not be cancelled by a simultaneous clear request.

---

### Permissives, Interlocks, and Trips

Conditions that gate a start/stop circuit fall into three categories, and each belongs in a different place in the rung.

| Category | Needed to Start? | Needed to Keep Running? | Placement | Example |
| --- | --- | --- | --- | --- |
| **Start permissive** | Yes | No | In series with the **Start path only** | Lube pressure established before start, mode allows start |
| **Run interlock** | Yes | Yes | In series with the **whole parallel block** | Guard closed, downstream conveyor running |
| **Trip (fault stop)** | Blocks start while active | Stops the output when it occurs | In series with the whole block, usually also latched | Overload, high temperature, drive fault |

#### Worked Example: Permissive and Interlock Placement

**Requirement:** A compressor needs oil pressure confirmed to start, but a momentary pressure dip while running must not by itself cause a stop. It must not run with the guard open.

| Tag | Description |
| --- | --- |
| `Start_PB` | NO pushbutton, 1 = pressed |
| `Oil_Press_OK` | Start permissive, 1 = pressure established |
| `Stop_PB` | NC pushbutton, 1 = healthy |
| `Guard_Closed` | Run interlock, 1 = guard closed |
| `Comp_Run` | Compressor contactor |

```plaintext
|  Start_PB   Oil_Press_OK           Stop_PB   Guard_Closed         Comp_Run |
|---[ ]--------[ ]-----+--------------[ ]---------[ ]---------------( )-----|
|                      |                                                    |
|  Comp_Run            |                                                    |
|---[ ]----------------+                                                    |
```

$$Comp\_Run = (Start\_PB \cdot Oil\_Press\_OK + Comp\_Run) \cdot Stop\_PB \cdot Guard\_Closed$$



```
Comp_Run := ((Start_PB AND Oil_Press_OK) OR Comp_Run) AND Stop_PB AND Guard_Closed;
```

`Oil_Press_OK` is only in the Start branch, so losing it after start does not break the seal-in. If low oil pressure must stop the compressor, move it to the series section or add a separate low-pressure trip with a delay.

**Key Points**

- Placing a permissive in the wrong location is a common logic error. A permissive inside the seal-in path or a run interlock inside only the Start branch changes the behavior.
- A **trip** that should require operator attention is usually latched by a fault bit, then used as an NC contact in the run path (see the fault-supervision section).
- Group multiple conditions into named intermediate bits such as `Ready_To_Start` and `Run_Allowed`, so rungs stay short and monitorable.

---

### Multiple Stations and Command Sources

#### Starts in Parallel, Stops in Series

```plaintext
|  Local_Start                      Local_Stop  Remote_Stop  Allowed     Pump_Run |
|---[ ]----+----------+-------------[ ]----------[ ]----------[ ]----------( )-----|
|          |          |                                                           |
|  Remote_Start       |                                                           |
|---[ ]----+          |                                                           |
|          |          |                                                           |
|  HMI_Start          |                                                           |
|---[ ]----+          |                                                           |
|          |          |                                                           |
|  Pump_Run           |                                                           |
|---[ ]----+----------+                                                           |
```

$$Pump\_Run = (Local\_Start + Remote\_Start + HMI\_Start + Pump\_Run) \cdot Local\_Stop \cdot Remote\_Stop \cdot Allowed$$

Any station can start, and any station can stop. All NC stop devices are therefore effectively in series. Where possible, wire NC stop contacts in series in the field, so one wire break stops the equipment even if the PLC input channels fail.

#### Local/Remote Selection



```
Start_Req := (Local_Mode  AND Local_Start)
          OR (Remote_Mode AND Remote_Start_Pulse)
          OR (Remote_Mode AND HMI_Start_Pulse);
Motor_Run := (Start_Req OR Motor_Run) AND Stop_OK AND Allowed;
```

**Design principle:** gate **start** commands by mode, but never gate **stop** commands by mode. Any authorized station should always be able to stop the equipment.

#### One-Shot Start Commands

A start that is held at 1 restarts the equipment as soon as a stop condition clears. This happens with a stuck pushbutton, a maintained remote bit, or an HMI bit that was never cleared. Use rising-edge detection so a new start requires a new 0 → 1 transition:

```plaintext
Rung 0:  Detect a new start request
|  Remote_Start                                       Start_Pulse |
|---[P]---------------------------------------------------( )---|

Rung 1:  Seal-in using the pulse
|  Start_Pulse   Stop_OK    Allowed                  Conv_Run   |
|---[ ]----+------[ ]----------[ ]----------------------( )-----|
|          |                                                    |
|  Conv_Run                                                     |
|---[ ]----+                                                    |
```

The `[P]` contact (positive transition) is TRUE for one scan on each 0 → 1 change. Edge instruction names, symbols, and storage-bit requirements vary by platform.

#### HMI and Network Commands

| Practice | Reason |
| --- | --- |
| Treat HMI start as a request bit and detect its rising edge in the PLC | A stuck or maintained bit cannot restart equipment repeatedly |
| Clear the request after the PLC consumes it (handshake) | The HMI cannot leave a stale start pending |
| Prefer a dedicated stop request that is also accepted from every other source | Stop remains available even when mode logic changes |
| Add a heartbeat or watchdog to remote supervisory commands | Loss of communications can then be defined as stop or hold, deliberately |
| Never let a single communications bit be the only stop path for hazardous equipment | Network faults can leave bits unchanged |



```
// PLC-side handshake for an HMI start request bit
HMI_Start_Edge(CLK := HMI_Start_Req);
HMI_Start_Pulse := HMI_Start_Edge.Q;
IF HMI_Start_Pulse THEN
    HMI_Start_Req := FALSE;   // consume the request
END_IF;
```

---

### Separating Command, Output, and Feedback

Simple rungs drive the contactor coil directly from the seal-in. More robust designs separate three ideas:

| Bit | Meaning | Source |
| --- | --- | --- |
| **Run command** (`Motor_Cmd`) | The program wants the motor to run | Seal-in logic |
| **Output** (`Motor_Out`) | Physical output driving the contactor or drive | Copy of the command, after any final gating |
| **Feedback** (`Motor_Fdbk`) | The motor is actually running | Contactor auxiliary contact, drive status, or speed signal |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" font-family="monospace" font-size="12">
<title>Start Stop Control Architecture (svg_diagram)</title>
<rect x="0" y="0" width="700" height="300" fill="white" />
<text x="350" y="20" text-anchor="middle" font-weight="bold">Start Stop Control Architecture (svg_diagram)</text>
<rect x="20" y="40" width="170" height="60" fill="none" stroke="black" stroke-width="2" />
<text x="105" y="65" text-anchor="middle">Command sources</text>
<text x="105" y="83" text-anchor="middle">Local / Remote / HMI</text>
<rect x="260" y="40" width="170" height="60" fill="none" stroke="black" stroke-width="2" />
<text x="345" y="65" text-anchor="middle">Mode, permissive,</text>
<text x="345" y="83" text-anchor="middle">interlock, stop logic</text>
<rect x="500" y="40" width="170" height="60" fill="none" stroke="black" stroke-width="2" />
<text x="585" y="65" text-anchor="middle">Seal-in rung</text>
<text x="585" y="83" text-anchor="middle">Motor_Cmd</text>
<rect x="500" y="190" width="170" height="60" fill="none" stroke="black" stroke-width="2" />
<text x="585" y="215" text-anchor="middle">Output module</text>
<text x="585" y="233" text-anchor="middle">Contactor / drive</text>
<rect x="260" y="190" width="170" height="60" fill="none" stroke="black" stroke-width="2" />
<text x="345" y="215" text-anchor="middle">Feedback input</text>
<text x="345" y="233" text-anchor="middle">Aux contact / status</text>
<rect x="20" y="190" width="170" height="60" fill="none" stroke="black" stroke-width="2" />
<text x="105" y="212" text-anchor="middle">Supervision timers</text>
<text x="105" y="228" text-anchor="middle">and fault latch</text>
<line x1="190" y1="70" x2="260" y2="70" stroke="black" stroke-width="2" marker-end="url(#arr)" />
<line x1="430" y1="70" x2="500" y2="70" stroke="black" stroke-width="2" marker-end="url(#arr)" />
<line x1="585" y1="100" x2="585" y2="190" stroke="black" stroke-width="2" marker-end="url(#arr)" />
<line x1="500" y1="220" x2="430" y2="220" stroke="black" stroke-width="2" marker-end="url(#arr)" />
<line x1="260" y1="220" x2="190" y2="220" stroke="black" stroke-width="2" marker-end="url(#arr)" />
<line x1="105" y1="190" x2="290" y2="100" stroke="black" stroke-width="2" marker-end="url(#arr)" />
<text x="540" y="150" text-anchor="end">drives</text>
<text x="465" y="212" text-anchor="middle">motor</text>
<text x="465" y="240" text-anchor="middle">runs</text>
<text x="170" y="150" text-anchor="start">fault blocks run</text>
</svg>

#### Worked Example: Fail-to-Start and Fail-to-Stop Supervision

**Requirement:** After a start command, the contactor auxiliary contact must confirm running within 3 seconds, or the circuit trips with a failure alarm. If the feedback stays ON for 3 seconds after the command is removed (a possible welded contactor), raise a separate alarm.

| Tag | Description |
| --- | --- |
| `Motor_Cmd` | Seal-in command bit (internal) |
| `Motor_Out` | Output to contactor |
| `Motor_Fdbk` | Input, 1 = contactor auxiliary confirms running |
| `Start_Fail` | Latched alarm |
| `Stop_Fail` | Latched alarm |
| `Reset_PB` | Alarm reset pushbutton |

```plaintext
Rung 0:  Command seal-in (faults block the command)
|  Start_Pulse   Stop_OK   Allowed  Start_Fail  Stop_Fail       Motor_Cmd |
|---[ ]----+------[ ]--------[ ]------[/]---------[/]--------------( )-----|
|          |                                                              |
|  Motor_Cmd                                                              |
|---[ ]----+                                                              |

Rung 1:  Output
|  Motor_Cmd                                          Motor_Out |
|---[ ]-------------------------------------------------( )-----|

Rung 2:  Fail-to-start timer (commanded but not confirmed)
|  Motor_Cmd   Motor_Fdbk                            FS_Timer   |
|---[ ]----------[/]------------------------[ TON  PT = 3 s ]---|

Rung 3:  Fail-to-stop timer (feedback present with no command)
|  Motor_Cmd   Motor_Fdbk                            FO_Timer   |
|---[/]----------[ ]------------------------[ TON  PT = 3 s ]---|

Rung 4:  Latch fail-to-start
|  FS_Timer.DN                                        Start_Fail |
|---[ ]-------------------------------------------------(S)-----|

Rung 5:  Latch fail-to-stop
|  FO_Timer.DN                                        Stop_Fail  |
|---[ ]-------------------------------------------------(S)-----|

Rung 6:  Reset (only with no command and the condition cleared)
|  Reset_PB     Motor_Cmd                             Start_Fail |
|---[ ]-----------[/]-------------------------------------(R)-----|
|  Reset_PB     Motor_Cmd   Motor_Fdbk                Stop_Fail  |
|---[ ]-----------[/]--------[/]---------------------------(R)---|
```

**Output**

If the contactor fails to pull in, `FS_Timer` finishes, `Start_Fail` latches, and the NC contact in rung 0 drops the command. If the feedback stays on after the command ends, `Stop_Fail` latches and blocks a restart. The timeout values and alarm actions depend on the contactor, drive, and application. Timer names and status bits (`.DN`) vary by platform.

**Key Points**

- Feedback supervision converts "the output is on" into "the equipment is actually running", which catches failed contactors, open overload circuits, and welded contacts.
- Reset requires the command to be off, so a held Start cannot immediately re-trigger the sequence. Use a one-shot Start as shown earlier.
- A stop-failure alarm is a warning that the physical contactor may not be opening. Treat it as a hardware problem, not a software reset item.

---

### Pre-Start Warning and Start Delay

Many machines require an audible or visual warning before motion begins. A warning phase is a small state between "stopped" and "running".

```plaintext
Rung 0:  One-shot on Start
|  Start_PB                                           Start_Pulse |
|---[P]---------------------------------------------------( )---|

Rung 1:  Warning phase (ends when running; any stop or fault cancels it)
|  Start_Pulse   Start_Perm       Stop_OK  Interlock  Motor_Run  Fault    Warn_Active |
|---[ ]-----------[ ]----+---------[ ]------[ ]--------[/]-------[/]---------( )-----|
|                        |                                                           |
|  Warn_Active           |                                                           |
|---[ ]------------------+                                                           |

Rung 2:  Horn and warning timer
|  Warn_Active                                          Horn_On |
|---[ ]---------------------------------------------------( )---|
|  Warn_Active                                       Warn_Timer |
|---[ ]----------------------------------[ TON  PT = 5 s ]------|

Rung 3:  Run seal-in, started when the warning time has elapsed
|  Warn_Timer.DN              Stop_OK  Interlock  Fault        Motor_Run |
|---[ ]----+-------------------[ ]------[ ]--------[/]-------------( )--|
|          |                                                            |
|  Motor_Run                                                            |
|---[ ]----+                                                            |
```

**Sequence**

1. Start pressed while permitted: `Warn_Active` seals in, the horn sounds, and `Warn_Timer` starts.
2. If Stop or an interlock opens during the warning, `Warn_Active` drops and the timer resets, so the motor never starts.
3. After 5 seconds `Warn_Timer.DN` closes the run rung and `Motor_Run` seals in.
4. On the next scan the NC `Motor_Run` contact in rung 1 ends the warning phase, which silences the horn and resets the timer. The seal-in holds the run state.

Other start delays follow the same pattern: a TON timer enabled by a start request, with the delayed done bit used as the start condition of the run seal-in.

---

### Stopping Methods

A stop command does not always mean removing power immediately. IEC 60204-1 defines stop categories that are widely used when specifying stop behavior. Confirm current requirements for the specific machine and region.

| Stop Category | Description | Typical Program Behavior |
| --- | --- | --- |
| Category 0 | Immediate removal of power to the actuator (uncontrolled stop, load coasts or is braked mechanically) | Drop `Motor_Out` directly |
| Category 1 | Controlled stop with power available until standstill, then power removed | Command a ramp-down or brake, wait for zero speed or a timer, then drop power |
| Category 2 | Controlled stop with power remaining on the actuator | Command zero speed or hold position, keep the drive enabled |

For a variable-frequency drive, the **run command** and the **drive enable** are often separate signals. A normal Stop typically removes the run command, which lets the drive decelerate. A fault or an emergency stop removes the enable or safe-torque-off signal. Drive signal names and behavior vary by manufacturer.

---

### Sequenced Start and Stop of Multiple Drives

Material-handling lines usually start **downstream first** (so material is never delivered onto a stopped conveyor) and stop **upstream first** (so the line clears). A fault on any drive stops everything upstream of it.

**Requirement:** Three conveyors, C1 (discharge), C2, and C3 (infeed). Start order is C1, C2, C3 with a 3 s spacing, each confirmed by feedback. Stop order is C3 immediately, C2 after a 10 s run-out, then C1 after a further 10 s. Any drive fault aborts the run-out and stops everything.



```
// Line_Run  : stop-dominant seal-in for the line (includes NOT Line_Fault in its series path)
// C1_Running, C2_Running : feedback bits
// Line_Fault : OR of all drive trips (latched)

C1_Tail(IN := C2_Req, PT := T#10s);          // TOF run-out timers
C2_Tail(IN := C3_Req, PT := T#10s);
D1(IN := C1_Running, PT := T#3s);            // TON start spacing timers
D2(IN := C2_Running, PT := T#3s);

C1_Req := Line_Run OR (C1_Tail.Q AND NOT Line_Fault);
C2_Req := (Line_Run AND C1_Running AND D1.Q) OR (C2_Tail.Q AND NOT Line_Fault);
C3_Req := Line_Run AND C2_Running AND D2.Q AND NOT Line_Fault;
```

Each `Cn_Req` then feeds the individual drive's start/stop block. This code is illustrative, and run-out times, trip behavior, and spacing must be tailored to the process. The `Cn_Tail` timers are TOF (off-delay) timers: `Q` stays TRUE for the preset time after `IN` goes FALSE, which provides the run-out.

**Key Points**

- Keep the line-level start/stop (`Line_Run`) separate from the individual drive start/stop logic, so each drive still has its own interlocks, feedback supervision, and local stop.
- The sequence can be written as a state machine (see the state view below), which scales better than chains of timers for larger lines.

---

### Restart Behavior After Power Loss and Faults

Whether equipment may restart automatically is a **risk-assessment decision**, not a software default.

| Event | Seal-In Behavior [platform dependent] |
| --- | --- |
| Power loss and restoration | The output bit typically returns to 0 unless it is stored in retentive memory |
| Run → Stop → Run mode change | The bit may keep or lose its value depending on the memory area and settings |
| Program download | Bits may be reinitialized to configured initial values |
| First scan | Logic can explicitly clear run bits |
| Stop condition clears while Start is still held | Restarts if Start is level-based. It does not restart if Start uses edge detection |
| Fault clears | Restarts only if a start request is still present and nothing latched the fault |

**Retentive memory warning:** If the seal-in bit lives in retentive memory, it can be restored as 1 at restart. The seal-in contact then reads 1 on the first scan, and the equipment starts as soon as the series conditions are satisfied, without a new Start command.

**Preventing unintended restart**

- Place run command bits in **non-retentive** memory.
- Clear run bits on the **first scan**, using the platform's startup bit or startup block.
- Use **edge detection** on start commands.
- Latch trips and require an explicit **reset**.
- Add a hard-wired undervoltage release or a three-wire control circuit where the risk assessment requires it.

```plaintext
|  First_Scan                                          Motor_Cmd |
|---[ ]--------------------------------------------------(R)----|
```

`First_Scan` stands for the platform's first-scan or startup indication, and the name and mechanism vary. A reset coil on a bit that a standard coil also writes creates multiple writers. Place the reset **before** the seal-in rung, or clear a separate retained request bit instead, and document the choice.

**Auto-restart by design:** Some plants require equipment to resume after a brief power dip. If so, use an explicit `Auto_Restart_Allowed` bit, a maximum outage time (timer), a restart delay (staggered start to limit inrush), and a warning when applicable, rather than relying on retained memory by accident.

Commonly referenced machinery standards, such as IEC 60204-1 and NFPA 79, include requirements about unexpected start-up and about restart after power restoration or emergency-stop reset. Verify the current edition and the local requirements for the machine.

---

### Reusable Function Block in Structured Text

Start/stop logic repeats for every motor, so it is usually packaged once and instantiated per drive.



```
FUNCTION_BLOCK FB_StartStop
VAR_INPUT
    Start_Cmd    : BOOL;        // momentary start request
    Stop_Healthy : BOOL;        // TRUE = stop circuits healthy (NC field wiring)
    Permissive   : BOOL;        // required to START only
    Interlock    : BOOL;        // required to START and to keep RUNNING
    Feedback     : BOOL;        // contactor auxiliary or drive status
    Reset_Cmd    : BOOL;        // fault reset request
    FB_Timeout   : TIME := T#3s;
END_VAR
VAR_OUTPUT
    Run_Cmd      : BOOL;        // command to the contactor or drive
    Fault        : BOOL;        // latched failure
END_VAR
VAR
    Start_Edge   : R_TRIG;
    Reset_Edge   : R_TRIG;
    FS_Timer     : TON;         // fail-to-start supervision
    FO_Timer     : TON;         // fail-to-stop supervision
END_VAR

Start_Edge(CLK := Start_Cmd);
Reset_Edge(CLK := Reset_Cmd);

FS_Timer(IN := Run_Cmd AND NOT Feedback, PT := FB_Timeout);
FO_Timer(IN := NOT Run_Cmd AND Feedback, PT := FB_Timeout);

IF FS_Timer.Q OR FO_Timer.Q THEN
    Fault := TRUE;                                   // set has priority
ELSIF Reset_Edge.Q AND NOT Run_Cmd AND NOT Feedback THEN
    Fault := FALSE;
END_IF;

Run_Cmd := ((Start_Edge.Q AND Permissive) OR Run_Cmd)
           AND Stop_Healthy AND Interlock AND NOT Fault;
END_FUNCTION_BLOCK
```

**Usage**



```
Pump1(Start_Cmd := Pump1_Start, Stop_Healthy := Pump1_Stop_OK,
      Permissive := Suction_OK, Interlock := Guard_Closed,
      Feedback := Pump1_Fdbk, Reset_Cmd := Reset_PB);
Pump1_Out := Pump1.Run_Cmd;
```

Instance memory, retention defaults, and the way outputs can be read inside a block differ between development environments. In particular, confirm that `Run_Cmd` initializes to FALSE and is not retained across power cycles unless restart is intended.

**Key Points**

- The block holds the safety-relevant start/stop *pattern* in one place, so a fix or review applies to every motor.
- Because the block reads `Run_Cmd` and `Fault` from the previous execution, supervision acts with a one-scan latency, which is negligible against a seconds-long timeout.
- Hard-wired stops and safety devices remain outside the block, in the field wiring and safety hardware.

---

### State View

The same behavior can be viewed as a small state machine.

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Warning: Start pulse and permissives OK
    Warning --> Running: Warning time elapsed
    Warning --> Stopped: Stop opens or interlock lost
    Running --> Stopped: Stop opens or interlock lost
    Running --> Faulted: Feedback lost or trip
    Warning --> Faulted: Trip
    Stopped --> Faulted: Feedback present while stopped
    Faulted --> Stopped: Reset pressed and cause cleared
```

| State | Run Command | Typical Indications |
| --- | --- | --- |
| Stopped | Off | Ready lamp when permissives are satisfied |
| Warning | Off | Horn or beacon on |
| Running | On | Run lamp, feedback confirmed |
| Faulted | Off | Fault lamp, alarm to the HMI |

---

### Timing Behavior

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 370" width="660" height="370" font-family="monospace" font-size="12">
<title>Start Stop Timing Diagram (svg_diagram)</title>
<rect x="0" y="0" width="660" height="370" fill="white" />
<text x="330" y="20" text-anchor="middle" font-weight="bold">Start Stop Timing Diagram (svg_diagram)</text>
<text x="8" y="62" text-anchor="start">Start_PB</text>
<text x="8" y="122" text-anchor="start">Stop_PB</text>
<text x="8" y="182" text-anchor="start">Horn_On</text>
<text x="8" y="242" text-anchor="start">Run_Cmd</text>
<text x="8" y="302" text-anchor="start">Feedback</text>
<polyline points="130,70 170,70 170,45 210,45 210,70 620,70" fill="none" stroke="black" stroke-width="2" />
<polyline points="130,105 450,105 450,130 500,130 500,105 620,105" fill="none" stroke="black" stroke-width="2" />
<polyline points="130,190 170,190 170,165 270,165 270,190 620,190" fill="none" stroke="black" stroke-width="2" />
<polyline points="130,250 270,250 270,225 450,225 450,250 620,250" fill="none" stroke="black" stroke-width="2" />
<polyline points="130,310 290,310 290,285 470,285 470,310 620,310" fill="none" stroke="black" stroke-width="2" />
<line x1="170" y1="35" x2="170" y2="320" stroke="gray" stroke-width="1" stroke-dasharray="4,4" />
<line x1="270" y1="35" x2="270" y2="320" stroke="gray" stroke-width="1" stroke-dasharray="4,4" />
<line x1="450" y1="35" x2="450" y2="320" stroke="gray" stroke-width="1" stroke-dasharray="4,4" />
<text x="220" y="154" text-anchor="middle">warning time</text>
<text x="360" y="215" text-anchor="middle">held by seal-in</text>
<text x="475" y="148" text-anchor="start">Stop pressed (0)</text>
<text x="280" y="332" text-anchor="start">contactor delay</text>
<text x="330" y="358" text-anchor="middle">time (Stop_PB shown as 1 = healthy, dips low when pressed)</text>
</svg>

The start pulse begins the warning phase. The run command rises when the warning time elapses and stays on after Start is released. Feedback follows with the contactor's mechanical delay. Pressing Stop (the bit going to 0) drops the run command, and the feedback falls shortly afterwards.

---

### Scan-Cycle Behavior

| Concept | Effect on Start/Stop Logic |
| --- | --- |
| Input snapshot | Inputs are typically sampled once per scan, so a pulse shorter than the scan time plus input filtering can be missed |
| Seal-in read | The seal-in contact reads the coil bit from the previous scan, so the hold depends on the coil bit retaining its value |
| Rung order | A feedback or fault bit written in a later rung is read by earlier rungs one scan late |
| Skipped code | A rung in a jumped-over or uncalled routine does not update, so the output holds its last value [behavior varies by platform] |
| Output update | A physical output typically changes at the end-of-scan output update, even if the coil bit changed earlier in the scan |
| Task rates | A start pulse produced in a fast task can be missed by a slower task that reads it |

Keep start/stop rungs in code that executes **every scan**, and place them after the logic that produces their conditions (faults, permissives, edge pulses).

---

### Set/Reset Alternative

A set/reset coil pair can implement the same behavior with reset dominance set by rung order.

```plaintext
Rung 0:  Set when a start is allowed
|  Start_Pulse   Allowed   Stop_OK                     Motor_Cmd |
|---[ ]-----------[ ]--------[ ]--------------------------(S)---|

Rung 1:  Reset on any stop condition (placed AFTER the set rung)
|  Stop_OK                                              Motor_Cmd |
|---[/]-------------------------------------------------(R)-----|

Rung 2:  Reset when no longer allowed
|  Allowed                                              Motor_Cmd |
|---[/]-------------------------------------------------(R)-----|
```

The reset rungs sit after the set rung, so the reset wins when both are TRUE in the same scan. This form has no built-in drop-out on a lost power flow, and the bit stays set across a retentive restart unless initialization logic clears it. For motors and actuators, the standard-coil seal-in is generally the safer default.

---

### Hard-Wired Stop and Safety

A PLC program is not a substitute for hard-wired protection.

| Function | Recommended Implementation |
| --- | --- |
| Emergency stop | Hard-wired, certified emergency-stop devices and safety relays, or a safety-rated controller. The PLC can monitor the status for indication and diagnostics |
| Guard interlocks protecting people | Safety-rated interlock switches and safety logic |
| Motor overload protection | Overload relay or protective device in the power circuit, with its contact monitored by the PLC |
| Safe restart after an emergency stop | Reset of the emergency stop must not by itself restart the machine, which requires a separate deliberate start |
| Performance level and integrity of safety functions | Determined by applicable functional-safety standards such as ISO 13849-1 or IEC 62061, which are outside ordinary PLC logic |

The ordinary start/stop circuit provides **operational control**. Treat any function that protects people as a safety function with its own design, validation, and standards.

---

### Design Best Practices

- **Use exactly one standard coil per run bit.** Multiple standard coils on the same bit overwrite each other, and the last one executed wins.
- **Place stops and run interlocks in series with the whole parallel block**, and put start permissives only in the Start path.
- **Wire stop and safety-related field devices NC**, and document the bit polarity in the tag description.
- **Make stop dominant** unless there is a documented reason for start dominance.
- **Never mode-gate a stop.** Gate starts by mode, and accept stops from every station.
- **Use edge detection on maintained, HMI, and network start sources.**
- **Put run bits in non-retentive memory and clear them on the first scan**, unless auto-restart is deliberately specified.
- **Supervise feedback** (fail-to-start and fail-to-stop) for equipment where a failed contactor or drive matters, and latch the fault until reset.
- **Require the command to be off for a fault reset**, so a held Start cannot instantly retrigger.
- **Separate command, output, and feedback bits** for important equipment.
- **Use intermediate named bits** such as `Ready_To_Start` and `Run_Allowed`, and keep rungs short.
- **Standardize with a function block or add-on instruction** so every drive behaves identically and fixes apply everywhere.
- **Define communications-loss behavior** for remote commands deliberately (stop, hold, or alarm).
- **Add rung comments** stating dominance, polarity, and restart intent.
- **Do not rely on program logic alone for personnel protection.**

---

### Commissioning Test Checklist

| Test | Expected Result |
| --- | --- |
| Power up the controller with no commands | Output stays off |
| Press and release Start | Output turns on and holds after release |
| Press Stop while running | Output drops and does not restart on release |
| Lift the Stop wire (simulated wire break) | Output cannot start, or drops out if running |
| Hold Start, then press and release Stop | Output stays off (edge-based start) or the behavior matches the design intent |
| Press Start and Stop together | Output stays off (stop-dominant) |
| Open an interlock while running | Output drops |
| Open a start permissive while running | Output keeps running if it is a start permissive only |
| Trip the overload | Output drops, start blocked until healthy |
| Remove the feedback signal while running | Fail-to-start or loss-of-feedback alarm after the timeout |
| Keep the feedback ON with no command | Fail-to-stop alarm after the timeout |
| Cycle power while running | Output does not restart unless auto-restart is specified |
| Switch the controller Run → Stop → Run while running | Behavior matches the retention design |
| Remove and reset the emergency stop | Machine does not restart without a new Start |
| Lose HMI or network communications | Defined behavior occurs (stop, hold, or alarm) |

Record the results and repeat the relevant tests after any program change.

---

### Common Mistakes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Motor stops when Start is released | Seal-in contact missing, in series instead of parallel, or addressed to the wrong bit | Put the output's own NO contact in parallel with Start and verify the address |
| Motor will not stop when Stop is pressed | Stop placed inside only the Start branch, polarity inverted, a second coil or force holding the bit on, or the motor driven by another routine | Place Stop in series with the whole path, check bit polarity online, search cross-references and forces |
| Motor restarts as soon as Stop is released | Start signal still held (stuck button, maintained remote or HMI bit) | Use rising-edge detection on the Start command |
| Motor restarts after power returns | Run bit in retentive memory, or a held start command | Use non-retentive memory, clear on first scan, use edge-based starts |
| Motor will not start | Permissive or interlock FALSE, latched fault not reset, Stop polarity inverted, hard-wired circuit open, or output forced off | Monitor the rung, trace the first non-passing contact, and read each bit |
| Output flickers | Duplicate coils or a marginal contact such as a pressure switch near its threshold | Merge into one coil; add hysteresis, a deadband, or a minimum on/off time |
| Output stays ON in a "disabled" section | Rung inside a jumped-over or uncalled routine | Clear the output explicitly when leaving the section |
| Command bit on but contactor not pulled in | Output module, wiring, fuse, overload circuit, or contactor fault | Check module status LEDs, measure at the terminals, and check the field circuit |
| Nuisance fail-to-start trips | Timeout shorter than contactor or drive response, or feedback wiring problem | Measure the actual response and set the timeout with margin |
| Fault will not reset | Cause still present, reset conditions not met, or reset rung not executing | Check the reset rung online and the condition bits |
| HMI start does nothing | Request bit not detected as an edge, wrong mode, or handshake not clearing the bit | Check the bit, the mode logic, and the consume-and-clear logic |
| Pre-start horn runs but the motor never starts | `Warn_Timer.DN` not used by the run rung, or the warning phase dropped by a stop or interlock | Monitor `Warn_Active`, the timer, and the run rung |

**Online troubleshooting method**

1. Monitor the run rung in RUN mode and note which parallel path passes power flow.
2. Trace from the left rail to the first element that blocks flow on every path.
3. Read each referenced bit in the tag table and compare it with the contact type (NO needs 1, NC needs 0).
4. Search cross-references for every instruction that writes the run bit.
5. Check forces on the output bit, the contacts, and the physical output.
6. Confirm the rung executes every scan (not jumped, not in an uncalled routine, task enabled).
7. Check the field side: output module status, fuse, contactor, overload, and wiring.
8. If behavior changes after a power cycle or mode change, review memory retention and first-scan logic.

---

### Practice Exercises

1. Write the Boolean expression and Structured Text for a start/stop rung with a Start button, an NC-wired Stop button, and an overload contact.
2. Explain why an NC-wired Stop button is programmed with an NO contact, and describe what happens if the program uses an NC contact instead.
3. Draw the stop-dominant and the start-dominant versions of the seal-in and give the output for Start = 1 with Stop pressed.
4. A permissive (`Oil_Press_OK`) is wired in series with the whole parallel block instead of the Start branch. Describe how the behavior changes during a brief pressure dip while the machine is running.
5. Add a remote start source, a local stop and a remote stop, and a fault bit to a start/stop rung, and write the resulting Boolean expression.
6. A motor restarts when the Stop button is released while the remote Start bit is still 1. Give two design changes that prevent this.
7. Design a start/stop circuit with a 5 s warning horn that cancels if Stop is pressed during the warning.
8. Design fail-to-start supervision that latches an alarm if feedback is not present 2 seconds after the command, with a reset that requires the command to be off.
9. For three conveyors, specify the start order, the stop order, and what should happen when the middle conveyor trips.
10. A motor restarts unexpectedly after a power outage. List three program-level measures and one measure that does not depend on the PLC.

**Exercise answer outlines**

- Exercise 1: $Y = (Start + Y) \cdot Stop \cdot Overload_{OK}$, and in ST: `Y := (Start OR Y) AND Stop AND Overload_OK;`
- Exercise 2: An NC device is closed at rest, so its bit is 1 when healthy and the program needs an NO contact (passes flow when the bit is 1). An NC contact would block the path at rest, so the motor could never start. Pressing the button would then pass flow, which is the opposite of the intent.
- Exercise 3: Stop-dominant gives $Y = 0$. Start-dominant gives $Y = Start + Y \cdot Stop_{OK} = 1$, because Start bypasses the Stop contact.
- Exercise 4: The permissive now acts as a run interlock, so a pressure dip during running drops the motor and the seal-in releases.
- Exercise 6: Use rising-edge detection on the start command, or require the start source to return to 0 before accepting a new start.
- Exercise 9: Start C1, then C2, then C3, each confirmed by feedback with a delay. Stop C3 first, then C2 after a run-out, then C1. If C2 trips, C3 stops immediately, C1 may stop or stay according to the process requirement, and run-out timers are aborted.
- Exercise 10: Non-retentive run bits, first-scan clear, and edge-based start detection prevent a program-level restart. A hard-wired three-wire circuit or an undervoltage release prevents it independently of the PLC.

---

**Conclusion**

Start/stop logic turns momentary operator commands into maintained equipment control by placing a seal-in contact in parallel with the start conditions and every stop condition, interlock, and fault in series with the whole block. A dependable implementation chooses stop dominance on purpose, wires stops normally closed, puts permissives and interlocks in the correct positions, uses edge detection on maintained or network commands, supervises feedback, latches faults until reset, and controls restart behavior after power loss and mode changes. Standardizing the pattern in a reusable block and verifying it with a commissioning test list keeps it consistent across equipment, and personnel-protection functions always belong in certified hard-wired or safety-rated hardware rather than in an ordinary program seal-in.

**Related Topics**

- Seal-in and hold circuits
- Normally open and normally closed contacts
- Output coils: standard, negated, set, and reset
- Rising and falling edge detection
- Timers (TON, TOF, TP) for warnings, delays, and supervision
- Interlocking and permissive design
- Forward/reverse and reversing starter control
- Reduced-voltage and star-delta starter sequencing
- Jog and inching control
- Sequential start/stop and state-machine programming
- Retentive memory and first-scan initialization
- Alarm latching, acknowledgment, and fault reset logic
- Hand-Off-Auto and Local/Remote mode selection
- Variable-frequency drive run and enable control
- Safety circuits, stop categories, and safety-rated controllers