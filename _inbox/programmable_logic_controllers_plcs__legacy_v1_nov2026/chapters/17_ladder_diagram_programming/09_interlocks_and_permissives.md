## Interlocks and Permissives

### Overview

**Interlocks** and **permissives** are the conditions that decide whether a piece of equipment is allowed to start, allowed to keep running, or must stop. They are implemented in Ladder Diagram (LD), defined in IEC 61131-3, almost entirely with contacts placed in **series** (AND logic) with the command path of an output. They turn a bare start/stop circuit into a controlled, protected, and predictable machine function.

Six terms used throughout:

- A **rung** is one horizontal network of conditions (contacts) and actions (coils or instructions) between the left and right power rails.
- **Power flow** (logical continuity) is the metaphor for whether a path of TRUE elements exists from the left rail to a given point. No electrical current moves through a PLC program, because the processor evaluates Boolean values in memory.
- A **normally open (NO) contact** `--[ ]--` passes power flow when its bit is 1. A **normally closed (NC) contact** `--[/]--` passes power flow when its bit is 0.
- A **seal-in (holding) circuit** places an output's own NO contact in parallel with the momentary start condition so the output holds itself on.
- A **permissive** is a condition that must be satisfied **before** an action may begin.
- An **interlock** is a condition that must remain satisfied **while** an action is in progress, or that prevents two actions from occurring together.

**Key Points**

- A permissive answers "may I start?" An interlock answers "may I keep running, and may this happen at the same time as that?" The two terms are used loosely in industry, so define them explicitly in the project's documentation.
- Both are normally built from contacts in series with the command, so **any one** failing condition blocks or removes the output.
- Placement in the rung decides behavior: a permissive belongs in the **start path only**, and an interlock belongs in series with the **whole** seal-in block.
- Conditions should be gathered into **named intermediate bits** such as `Ready_To_Start` and `Run_Allowed`, which keeps rungs short and makes the reason a machine will not start visible.
- Software interlocks protect equipment and process. They are **not** a substitute for hard-wired or safety-rated protection of people.
- Terminology, instruction names, and behavior of memory retention vary across vendors and software versions. Verify against the target platform's documentation.

---

### Terminology and Classification

Usage differs between companies and standards, so the table below gives the working definitions used in this reference.

| Term | Needed to Start? | Needed to Keep Running? | Effect When Lost While Running | Typical Example |
| --- | --- | --- | --- | --- |
| **Permissive** | Yes | No | Nothing, the output continues | Lube pressure established, mode allows start, tank not empty |
| **Run interlock** | Yes | Yes | Output drops immediately | Guard closed, downstream conveyor running, cooling water flowing |
| **Mutual-exclusion interlock** | Opposite output must be off | Opposite output must stay off | Output drops, or the opposite command is refused | Forward/reverse contactors, fill and drain valves |
| **Sequence interlock** | Prior step complete | Often yes | Sequence holds or aborts | Pump 2 starts only after pump 1 confirms running |
| **Trip (fault stop)** | Blocks start while active | Stops the output when it occurs | Output drops, usually latched until reset | Overload, high temperature, drive fault |
| **Safety interlock** | Yes | Yes | Hazard removed through certified hardware | Guard-door switch on a hazardous machine |
| **Bypass (override)** | Not applicable | Not applicable | Defeats one or more conditions | Maintenance override of a non-safety interlock |

#### Where Each Belongs in the Rung

```plaintext
|  Start_PB   Permissive_1    Stop_OK   Interlock_1   Trip_OK      Motor_Run |
|---[ ]--------[ ]-----+-------[ ]--------[ ]----------[ ]-----------( )-----|
|                      |                                                     |
|  Motor_Run           |                                                     |
|---[ ]----------------+                                                     |
```

$$Motor\_Run = (Start\_PB \cdot Permissive_1 + Motor\_Run) \cdot Stop\_OK \cdot Interlock_1 \cdot Trip\_OK$$

#### Structured Text Equivalent



```
Motor_Run := ((Start_PB AND Permissive_1) OR Motor_Run)
             AND Stop_OK AND Interlock_1 AND Trip_OK;
```

The permissive sits only in the Start term, so losing it after the motor is running does not break the seal-in. The stop, interlock, and trip terms sit after the parallel block, so losing any of them drops the output.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260" width="700" height="260" font-family="monospace" font-size="12">
<title>Permissive and Interlock Placement (svg_diagram)</title>
<rect x="0" y="0" width="700" height="260" fill="white" />
<text x="350" y="20" text-anchor="middle" font-weight="bold">Permissive and Interlock Placement (svg_diagram)</text>
<line x1="20" y1="40" x2="20" y2="240" stroke="black" stroke-width="4" />
<line x1="680" y1="40" x2="680" y2="240" stroke="black" stroke-width="4" />
<line x1="20" y1="100" x2="60" y2="100" stroke="black" stroke-width="2" />
<rect x="60" y="82" width="90" height="36" fill="none" stroke="black" stroke-width="2" />
<text x="105" y="104" text-anchor="middle">Start_PB</text>
<line x1="150" y1="100" x2="180" y2="100" stroke="black" stroke-width="2" />
<rect x="180" y="82" width="110" height="36" fill="none" stroke="black" stroke-width="2" />
<text x="235" y="104" text-anchor="middle">Permissive</text>
<line x1="290" y1="100" x2="330" y2="100" stroke="black" stroke-width="2" />
<line x1="330" y1="100" x2="330" y2="170" stroke="black" stroke-width="2" />
<line x1="60" y1="170" x2="330" y2="170" stroke="black" stroke-width="2" />
<line x1="60" y1="100" x2="60" y2="170" stroke="black" stroke-width="2" />
<rect x="150" y="152" width="100" height="36" fill="white" stroke="black" stroke-width="2" />
<text x="200" y="174" text-anchor="middle">Seal-in</text>
<line x1="330" y1="100" x2="370" y2="100" stroke="black" stroke-width="2" />
<rect x="370" y="82" width="80" height="36" fill="none" stroke="black" stroke-width="2" />
<text x="410" y="104" text-anchor="middle">Stop_OK</text>
<line x1="450" y1="100" x2="480" y2="100" stroke="black" stroke-width="2" />
<rect x="480" y="82" width="80" height="36" fill="none" stroke="black" stroke-width="2" />
<text x="520" y="104" text-anchor="middle">Interlock</text>
<line x1="560" y1="100" x2="590" y2="100" stroke="black" stroke-width="2" />
<circle cx="610" cy="100" r="20" fill="none" stroke="black" stroke-width="2" />
<text x="610" y="104" text-anchor="middle">Out</text>
<line x1="630" y1="100" x2="680" y2="100" stroke="black" stroke-width="2" />
<text x="235" y="60" text-anchor="middle">start path only</text>
<text x="465" y="60" text-anchor="middle">whole block, series</text>
<text x="350" y="225" text-anchor="middle">Permissive: start only. Interlock and stop: in series with the whole parallel block.</text>
</svg>

---

### Permissives

A permissive is a go/no-go check at the moment of starting. It answers whether it is **safe and sensible** to begin.

#### Typical Permissives

| Category | Examples |
| --- | --- |
| Mode | Auto selected, Local/Remote correct, maintenance mode off |
| Utilities | Air pressure OK, cooling water flowing, lube oil pressure established |
| Process state | Tank not empty, downstream not full, valve in correct position |
| Equipment health | No active trips, drive ready, motor protection healthy |
| Sequence | Preceding equipment confirmed running, previous step complete |
| Personnel | Warning horn completed, area clear acknowledged |

#### Collecting Permissives into One Bit

```plaintext
Rung 0:  Group the start permissives
|  Auto_Mode  Air_OK  Oil_Press_OK  No_Trip  Tank_Not_Empty       Ready_To_Start |
|---[ ]--------[ ]-------[ ]----------[ ]--------[ ]-------------------( )--------|

Rung 1:  Use the group in the start path
|  Start_PB   Ready_To_Start        Stop_OK    Run_Allowed            Pump_Run |
|---[ ]--------[ ]-----+--------------[ ]--------[ ]---------------------( )----|
|                      |                                                       |
|  Pump_Run            |                                                       |
|---[ ]----------------+                                                       |
```

$$Ready\_To\_Start = Auto \cdot Air_{OK} \cdot Oil_{OK} \cdot NoTrip \cdot TankNotEmpty$$

**Benefits of a grouped bit**

- The HMI can show a single **Ready** indicator.
- A technician sees at once whether the machine is ready, and a monitored list of permissive bits shows **which** one is missing.
- The grouped bit is reusable by auto-sequence logic, a start-inhibit message, and an alarm summary.

#### Start-Inhibit Messages



```
Not_Ready_Reason :=
    SEL(NOT Auto_Mode,        0,  1)   // 1 = not in Auto
  + SEL(NOT Air_OK,           0,  2)   // 2 = no air pressure
  + SEL(NOT Oil_Press_OK,     0,  4)   // 4 = no oil pressure
  + SEL(Any_Trip,             0,  8);  // 8 = trip active
```

A bit-weighted word lets an HMI display every missing permissive at once. The `SEL` function selects its second argument when the first is FALSE and its third when TRUE. Function availability and syntax vary by platform.

**Key Points**

- A permissive that is only in the Start path has **no effect after starting**. Use that deliberately, and document it.
- If a permissive must also stop the equipment when lost, it is really an **interlock** and belongs in the series section.
- Where a lost permissive should produce an alarm without stopping, add an alarm rung driven by the loss, and leave the run path alone.

---

### Interlocks

An interlock continuously supervises a condition. When it fails, the output drops.

#### Run Interlock

```plaintext
|  Start_PB    Stop_OK    Guard_Closed   Cooling_OK                 Press_Run |
|---[ ]----+-----[ ]---------[ ]-----------[ ]------------------------( )-----|
|          |                                                                  |
|  Press_Run                                                                  |
|---[ ]----+                                                                  |
```

$$Press\_Run = (Start\_PB + Press\_Run) \cdot Stop_{OK} \cdot Guard_{Closed} \cdot Cooling_{OK}$$

Because `Guard_Closed` and `Cooling_OK` are in series with the whole block, losing either one drops `Press_Run`. After the condition returns, the seal-in has been broken, so a **new Start** is required. This is the three-wire, no-automatic-restart behavior.

#### Mutual-Exclusion Interlock (Forward/Reverse)

```plaintext
|  Fwd_PB   Stop_OK   Rev_Run   Overload_OK                       Fwd_Run |
|---[ ]----+--[ ]------[/]--------[ ]--------------------------------( )----|
|          |                                                               |
|  Fwd_Run |                                                               |
|---[ ]----+                                                               |

|  Rev_PB   Stop_OK   Fwd_Run   Overload_OK                       Rev_Run |
|---[ ]----+--[ ]------[/]--------[ ]--------------------------------( )----|
|          |                                                               |
|  Rev_Run |                                                               |
|---[ ]----+                                                               |
```

$$Fwd\_Run = (Fwd\_PB + Fwd\_Run) \cdot Stop_{OK} \cdot \overline{Rev\_Run} \cdot Overload_{OK}$$



$$Rev\_Run = (Rev\_PB + Rev\_Run) \cdot Stop_{OK} \cdot \overline{Fwd\_Run} \cdot Overload_{OK}$$

**Behavior**

| Fwd_PB | Rev_PB | Fwd_Run (before) | Rev_Run (before) | Fwd_Run (after) | Rev_Run (after) |
| --- | --- | --- | --- | --- | --- |
| 1 | 0 | 0 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 | 1 | 0 |
| 0 | 0 | 1 | 0 | 1 | 0 |

In the third row both buttons are pressed in the same scan. The forward rung executes first, writes `Fwd_Run` = 1, and the reverse rung then reads that updated value through its NC contact and refuses to energize. Rung order therefore decides which direction wins. If neither should win, add a mutual-exclusion check on both buttons, for example `Fwd_PB AND NOT Rev_PB` in the forward rung and `Rev_PB AND NOT Fwd_PB` in the reverse rung.

**Software interlock is not enough.** For reversing starters and any pair of contactors that would short the supply or damage equipment if both closed, add **hard-wired interlocking** in the field. Typical methods are the NC auxiliary contacts of each contactor wired in series with the opposite coil, and mechanical interlocks on the contactors. A software fault, a forced output, a program error, or a welded contactor can defeat a software-only interlock.

#### Reversal Delay (Dead Time)

A running motor must stop and spin down before it is reversed.

```plaintext
Rung 0:  Direction-change dead time
|  Fwd_Run   Rev_Run                                 Dead_Time_Timer |
|---[/]--------[/]----------------------------[ TON  PT = 3 s ]------|

Rung 1:  Reverse start requires the dead time to have elapsed
|  Rev_PB    Dead_Time_Timer.DN   ...                      Rev_Run   |
```

The timer runs while neither direction is energized, and a direction start requires its done bit. Timer names and status bits vary by platform. Choose the dead time from the motor, load inertia, and drive or starter data.

---

### Interlock Types in Practice

| Interlock Type | Purpose | Example |
| --- | --- | --- |
| **Equipment protection** | Prevent damage | Pump will not run with suction valve closed, compressor will not run without oil pressure |
| **Process** | Maintain correct process conditions | Heater off if flow lost, feed off if reactor temperature high |
| **Sequence** | Enforce order of operations | Downstream conveyor must run before the upstream one starts |
| **Mutual exclusion** | Two actions must not happen together | Fill and drain valves, forward and reverse contactors |
| **Mode** | Only one control source in command | Auto commands ignored while the equipment is in Manual |
| **Position** | Mechanical state must be correct | Valve fully open before pump starts, door latched before cycle |
| **Pressure/level/temperature limits** | Keep the process in bounds | High-level trip closes the inlet valve |
| **Safety** | Protect personnel | Guard-door switch, light curtain (certified safety hardware) |

---

### Trips and Latched Faults

A **trip** stops equipment when an abnormal condition occurs. Most trips are **latched**: the output stays off after the abnormal condition clears until the operator acknowledges and resets. This prevents an automatic restart when, for example, a pressure switch chatters near its limit.

```plaintext
Rung 0:  Latch the trip (set dominant: a new trip is never lost)
|  High_Temp_Sensor                                   Temp_Trip |
|---[ ]-------------------------------------------------(S)----|

Rung 1:  Reset only when the cause has cleared
|  Reset_PB    High_Temp_Sensor                       Temp_Trip |
|---[ ]----------[/]------------------------------------(R)----|

Rung 2:  Use the trip as an interlock in the run path
|  Start_PB   Stop_OK   Temp_Trip                      Heater_Run |
|---[ ]----+----[ ]--------[/]--------------------------( )------|
|          |                                                     |
|  Heater_Run                                                    |
|---[ ]----+                                                     |
```

$$Temp\_Trip_{n+1} = High\_Temp + \overline{Reset\_PB \cdot \overline{High\_Temp}} \cdot Temp\_Trip_n$$

**Key Points**

- A latched trip appears as an **NC contact** of the trip bit in the series section of the run path.
- Make the reset conditional on the cause being gone, so a held Reset button cannot clear an active condition.
- Decide whether trips are retentive across a power cycle. An active trip normally should be remembered, while run commands normally should not.
- Use a **first-out** indication when many trips can occur in a cascade, so the first trip, which is usually the cause, is recorded separately from the consequential ones.

---

### Failing Safe: Signal Polarity and Wiring

An interlock should fail toward the safe state. Field devices used as interlocks and stops are therefore normally wired so that **healthy = circuit closed = bit 1**. A broken wire, blown fuse, or failed input channel then reads as 0 and removes the permission.

| Field Device | Bit Value When Healthy | Contact in Run Path |
| --- | --- | --- |
| Guard switch, NC contact closed when guard is closed | 1 | NO contact `--[ ]--` |
| Low-pressure switch, contact closed when pressure is adequate | 1 | NO contact |
| High-temperature switch, contact opens at high temperature | 1 | NO contact |
| Fault relay that **closes** on fault | 0 | NC contact `--[/]--` (does **not** fail safe on a wire break) |

Tag descriptions should state the polarity explicitly, such as `Guard_Closed` "1 = guard closed and healthy". Many commissioning faults arise from confusing the device type with the contact symbol.

**Analog interlocks** need extra care:

- Detect a **broken wire or out-of-range signal**, for example a 4 to 20 mA signal below about 3.6 mA, and treat it as a fault. Thresholds vary by module and instrument.
- Add a **hysteresis** (a deadband) between the trip and reset thresholds so the signal near the setpoint does not chatter.
- Add a short **on-delay** to ignore brief spikes where the process allows it.

$$Trip\ on:\ PV \ge SP_{trip} \qquad Reset\ when:\ PV \le SP_{trip} - H$$



---

### Worked Example 1: Pump Station with Layered Conditions

**Requirement:** A transfer pump moves liquid from a source tank to a process tank.

- To **start**: Auto mode, source level not low, discharge valve open (confirmed), no active trip.
- To **keep running**: source level above the low-low limit, discharge valve still open, no active trip, Stop healthy.
- Dry run protection trips the pump if the source level falls to low-low.

| Tag | Type | Polarity / Description |
| --- | --- | --- |
| `Auto_Mode` | Input | 1 = Auto selected |
| `Src_Level_Low` | Input | 1 = level above low switch (healthy) |
| `Src_Level_LL` | Input | 1 = level above low-low switch (healthy) |
| `Disch_Valve_Open` | Input | 1 = limit switch confirms open |
| `Stop_PB` | Input | NC pushbutton, 1 = healthy |
| `Overload_OK` | Input | 1 = healthy |
| `Dry_Run_Trip` | Internal | Latched trip |
| `Reset_PB` | Input | Trip reset |
| `Pump_Run` | Output | Pump contactor |

```plaintext
Rung 0:  Start permissives
|  Auto_Mode   Src_Level_Low   Disch_Valve_Open                Ready_To_Start |
|---[ ]----------[ ]--------------[ ]-------------------------------( )-------|

Rung 1:  Dry-run trip (latched when the source level reaches low-low while running)
|  Pump_Run   Src_Level_LL                               Dry_Run_Trip |
|---[ ]---------[/]----------------------------------------(S)--------|

Rung 2:  Trip reset
|  Reset_PB   Src_Level_LL                               Dry_Run_Trip |
|---[ ]---------[ ]----------------------------------------(R)--------|

Rung 3:  Pump run command
|  Start_PB   Ready_To_Start      Stop_PB  Overload_OK  Disch_Valve_Open  Dry_Run_Trip  Pump_Run |
|---[ ]--------[ ]-----+------------[ ]-------[ ]----------[ ]--------------[/]----------( )-----|
|                      |                                                                         |
|  Pump_Run            |                                                                         |
|---[ ]----------------+                                                                         |
```

$$Pump\_Run = (Start \cdot Ready + Pump\_Run) \cdot Stop_{OK} \cdot Overload_{OK} \cdot ValveOpen \cdot \overline{DryRunTrip}$$

**Layering**

| Condition | Role | Located In |
| --- | --- | --- |
| `Auto_Mode`, `Src_Level_Low` | Start permissive | `Ready_To_Start`, start path only |
| `Disch_Valve_Open` | Start permissive **and** run interlock | In both places |
| `Stop_PB`, `Overload_OK` | Run interlock | Series section |
| `Dry_Run_Trip` | Latched trip | NC contact in the series section |

**Scan trace (selected scans)**

| Scan | Start_PB | Ready | Src_Level_LL | Valve Open | Dry_Run_Trip | Pump_Run | Explanation |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 0 | 1 | 1 | 1 | 0 | 0 | Idle and ready |
| 2 | 1 | 1 | 1 | 1 | 0 | 1 | Start accepted |
| 3 | 0 | 1 | 1 | 1 | 0 | 1 | Seal-in holds |
| 4 | 0 | 1 | 0 | 1 | 1 | 0 | Low-low level, trip latches, pump drops |
| 5 | 0 | 1 | 1 | 1 | 1 | 0 | Level recovered but trip still latched |
| 6 | 0 | 1 | 1 | 1 | 0 | 0 | Reset accepted, no automatic restart |
| 7 | 1 | 1 | 1 | 1 | 0 | 1 | New start accepted |

Rung 1 reads `Pump_Run` before rung 3 updates it, so the trip responds on the scan after the level is lost, which is negligible for a process response measured in seconds.

---

### Worked Example 2: Conveyor Line with Downstream Interlocking

**Requirement:** Three conveyors, C1 (discharge end), C2, and C3 (infeed). A conveyor may run only if the conveyor downstream of it is running, so material is never delivered onto a stopped belt. If a downstream conveyor stops, every conveyor upstream of it stops too.

```plaintext
Rung 0:  C1 (no downstream conveyor)
|  C1_Start   C1_Stop_OK   C1_OL_OK  Line_Allowed                    C1_Run |
|---[ ]----+----[ ]-----------[ ]--------[ ]-------------------------( )-----|
|          |                                                                |
|  C1_Run  |                                                                |
|---[ ]----+                                                                |

Rung 1:  C2 requires C1 running (feedback)
|  C2_Start  C2_Stop_OK  C2_OL_OK  C1_Fdbk                            C2_Run |
|---[ ]----+----[ ]---------[ ]-------[ ]----------------------------( )-----|
|          |                                                                 |
|  C2_Run  |                                                                 |
|---[ ]----+                                                                 |

Rung 2:  C3 requires C2 running (feedback)
|  C3_Start  C3_Stop_OK  C3_OL_OK  C2_Fdbk                            C3_Run |
|---[ ]----+----[ ]---------[ ]-------[ ]----------------------------( )-----|
|          |                                                                 |
|  C3_Run  |                                                                 |
|---[ ]----+                                                                 |
```

$$C2\_Run = (C2\_Start + C2\_Run) \cdot C2_{Stop} \cdot C2_{OL} \cdot C1\_Fdbk$$



$$C3\_Run = (C3\_Start + C3\_Run) \cdot C3_{Stop} \cdot C3_{OL} \cdot C2\_Fdbk$$

**Why feedback instead of the command bit**

- The interlock then reflects the **actual** state of the downstream conveyor, so a failed contactor or tripped overload upstream is respected.
- A short feedback delay (a few seconds of contactor and drive response) must be tolerated by the start logic, which is why the interlock sits on the feedback, while a **start spacing timer** staggers starts.

**Cascade stop:** When C1 trips, `C1_Fdbk` falls, `C2_Run` drops, `C2_Fdbk` falls, and `C3_Run` drops. Each stage reacts one scan after the stage before it, so the entire upstream line is stopped within a few scans. If a controlled run-out of material is needed instead, use off-delay (TOF) timers in the interlock path, as in the sequence logic of a full line controller.

---

### Worked Example 3: Valve Pair with Mutual Exclusion and Position Confirmation

**Requirement:** A tank has a fill valve and a drain valve that must never be open together. Each valve must confirm its position within 5 seconds, or a fault is raised and both are commanded closed.

| Tag | Description |
| --- | --- |
| `Fill_Req` | Request to fill |
| `Drain_Req` | Request to drain |
| `Fill_Cmd`, `Drain_Cmd` | Valve commands (outputs) |
| `Fill_Open_LS`, `Drain_Open_LS` | 1 = valve confirmed open |
| `Fill_Closed_LS`, `Drain_Closed_LS` | 1 = valve confirmed closed |
| `Valve_Fault` | Latched fault |
| `Tank_High`, `Tank_Low` | 1 = level at high, low switch |

```plaintext
Rung 0:  Fill command (drain must be commanded closed AND confirmed closed)
|  Fill_Req   Tank_High   Drain_Cmd   Drain_Closed_LS  Valve_Fault     Fill_Cmd |
|---[ ]--------[/]----------[/]-----------[ ]-------------[/]-------------( )----|

Rung 1:  Drain command (fill must be commanded closed AND confirmed closed)
|  Drain_Req  Tank_Low    Fill_Cmd   Fill_Closed_LS   Valve_Fault     Drain_Cmd |
|---[ ]--------[/]----------[/]-----------[ ]-------------[/]-------------( )----|

Rung 2:  Fill valve position supervision
|  Fill_Cmd   Fill_Open_LS                            Fill_Pos_Timer |
|---[ ]----------[/]-------------------------[ TON  PT = 5 s ]-------|
```

$$Fill\_Cmd = Fill\_Req \cdot \overline{Tank\_High} \cdot \overline{Drain\_Cmd} \cdot DrainClosed_{LS} \cdot \overline{Valve\_Fault}$$

**Key points of this design**

- The mutual-exclusion contacts use **both** the command bit and the confirmed-closed limit switch, so the pair stays interlocked even if one valve sticks.
- The command rungs execute in order, so when both requests arrive in one scan, the **fill** rung wins, because `Fill_Cmd` is written first and the drain rung then reads `Fill_Cmd` = 1. If that priority is not acceptable, add an explicit arbitration bit before both rungs.
- A fault, timer, or limit-switch loss closes both valves by removing both commands.

---

### Bypasses and Overrides

Maintenance and commissioning sometimes need to defeat an interlock. Uncontrolled bypasses are a frequent contributor to equipment damage and accidents, so they require explicit design.

```plaintext
|  Interlock_Input                                    Interlock_Effective |
|---[ ]----+-----------------------------------------------( )------------|
|          |                                                              |
|  Bypass_Active                                                          |
|---[ ]----+                                                              |
```

$$Interlock_{Effective} = Interlock_{Input} + Bypass_{Active}$$

| Good Practice | Reason |
| --- | --- |
| Permit bypasses only for **non-safety** interlocks | Safety interlocks must not be defeatable through program logic |
| Require a key switch or an authorized access level for the bypass command | Prevents casual or accidental use |
| Make the bypass **time-limited** and clear it on timeout, mode change, or power cycle | A forgotten bypass is a latent hazard |
| Show an **active bypass** indication on the HMI and in the alarm summary | Makes the defeated protection visible |
| Log activation and clearing with a timestamp | Supports audit and incident analysis |
| Never allow a bypass to be **retentive** across restarts | Prevents an interlock being silently defeated after power loss |
| Use a bypass **per interlock**, not a single global bypass | Limits the scope of what is defeated |
| Review and control bypasses under a management-of-change procedure | Matches typical industrial practice |

Remote or network commands that can set a bypass bit need particular care. Restrict who may write it and consider a dedicated authenticated mechanism.

---

### Interlock Scan and Timing Considerations

```mermaid
flowchart TD
    A[Scan starts: inputs sampled into input image] --> B[Compute grouped permissive and interlock bits]
    B --> C[Compute trips and latched faults]
    C --> D[Run command rungs: seal-in with permissives and interlocks]
    D --> E[Supervision timers: feedback, position, run-out]
    E --> F[Output rungs copy commands to physical outputs]
    F --> G[Output image copied to hardware at scan end]
    G --> A
```

| Concept | Effect on Interlocks |
| --- | --- |
| Input snapshot | Inputs are typically sampled once per scan, so a very brief interlock violation shorter than the scan plus filter time can be missed |
| Rung order | An interlock bit written in a later rung than its consumer is read one scan late, so compute grouped bits **before** the rungs that use them |
| Immediate output update | Physical outputs usually change at end-of-scan, so a command removed early in the scan still reaches the hardware at the output update |
| Input filtering | Input modules filter noise, adding a delay of a few milliseconds that varies by module and configuration |
| Task rates | An interlock written in a fast task and read in a slow task can be missed if it is short |
| Skipped code | Rungs in a jumped-over or uncalled routine do not update, so an interlock bit may hold a stale value [behavior varies by platform] |
| Network I/O | Distributed or networked I/O adds delay, and a communication loss must have a defined fail state |

**Approximate worst-case time from an interlock violation to the output response**

$$T_{response,max} \approx T_{filter} + 2 \cdot T_{scan} + T_{output}$$

This is a rough estimate. Actual timing depends on task configuration, I/O update rates, and module hardware. Where a hazardous response time is critical, use hard-wired devices or safety-rated hardware with specified response times.

**Key Points**

- Keep interlock-evaluation rungs in code that executes **every scan**, and never inside a conditionally executed section.
- Calculate grouped bits first, then command rungs, then outputs.
- Use latching for very brief critical events, such as a trip, so a single-scan violation cannot be lost.
- Interlocks that depend on fast events, such as overspeed, should use hardware inputs, interrupt tasks, or drive-based protection.

---

### Reusable Function Block in Structured Text

Interlock logic repeats for every piece of equipment, so it is usually packaged once and instantiated per device.



```
FUNCTION_BLOCK FB_Equipment
VAR_INPUT
    Start_Cmd      : BOOL;      // momentary start request
    Stop_Healthy   : BOOL;      // TRUE = stop circuits healthy
    Permissives    : BOOL;      // TRUE = all START permissives satisfied
    Interlocks     : BOOL;      // TRUE = all RUN interlocks satisfied
    Bypass_Enable  : BOOL;      // authorized bypass of non-safety interlocks
    Feedback       : BOOL;      // contactor auxiliary or drive status
    Reset_Cmd      : BOOL;
    FB_Timeout     : TIME := T#3s;
END_VAR
VAR_OUTPUT
    Run_Cmd        : BOOL;
    Fault          : BOOL;
    Ready          : BOOL;
    Not_Ready_Code : INT;
END_VAR
VAR
    Start_Edge     : R_TRIG;
    Reset_Edge     : R_TRIG;
    FS_Timer       : TON;
    Eff_Interlock  : BOOL;
END_VAR

Eff_Interlock := Interlocks OR Bypass_Enable;

Ready := Permissives AND Eff_Interlock AND Stop_Healthy AND NOT Fault;

// Priority-coded reason (first failing condition wins)
IF NOT Stop_Healthy THEN       Not_Ready_Code := 1;
ELSIF Fault THEN               Not_Ready_Code := 2;
ELSIF NOT Eff_Interlock THEN   Not_Ready_Code := 3;
ELSIF NOT Permissives THEN     Not_Ready_Code := 4;
ELSE                           Not_Ready_Code := 0;
END_IF;

Start_Edge(CLK := Start_Cmd);
Reset_Edge(CLK := Reset_Cmd);

FS_Timer(IN := Run_Cmd AND NOT Feedback, PT := FB_Timeout);

IF FS_Timer.Q THEN
    Fault := TRUE;
ELSIF Reset_Edge.Q AND NOT Run_Cmd THEN
    Fault := FALSE;
END_IF;

Run_Cmd := ((Start_Edge.Q AND Permissives) OR Run_Cmd)
           AND Stop_Healthy AND Eff_Interlock AND NOT Fault;
END_FUNCTION_BLOCK
```

**Usage**



```
Pump1(Start_Cmd := Pump1_Start, Stop_Healthy := Pump1_Stop_OK,
      Permissives := Pump1_Perm, Interlocks := Pump1_Intl,
      Bypass_Enable := Pump1_Bypass, Feedback := Pump1_Fdbk,
      Reset_Cmd := Reset_PB);
Pump1_Out := Pump1.Run_Cmd;
```

Instance memory, retention defaults, and the way outputs can be read inside a block differ between development environments. Confirm that `Run_Cmd` initializes to FALSE and is not retained across power cycles unless restart is intended. In this block, the bypass applies to `Interlocks` only and never to `Stop_Healthy`, which keeps the stop path outside the bypass.

---

### Interlock Documentation: the Cause-and-Effect Matrix

A **cause-and-effect matrix** is a compact way to specify and review interlocks before programming them. Rows are causes (conditions) and columns are effects (actions).

| Cause \ Effect | Pump P1 Trip | Valve V1 Close | Alarm | Start Inhibit |
| --- | --- | --- | --- | --- |
| Source level low-low | X |  | X | X |
| Discharge pressure high | X | X | X | X |
| Motor overload | X |  | X | X |
| Discharge valve not open (while running) | X |  | X |  |
| Guard open | X | X | X | X |
| Emergency stop (hard-wired) | X (hardware) | X (hardware) | X | X |

The same matrix then becomes the test script during commissioning: for each cause, simulate the condition and verify each marked effect, and verify that unmarked effects do **not** occur.

**Documentation checklist for each interlock**

- Tag name and description, including polarity ("1 = healthy").
- Source (field device, other program section, communications).
- Classification (permissive, run interlock, trip, safety).
- Action on activation and the condition for recovery (automatic or manual reset).
- Bypass allowed or not, and who may authorize it.
- Test method and record.

---

### Hard-Wired and Safety Interlocks

Software interlocks protect equipment and the process. Protection of **people** requires a separately engineered safety function.

| Function | Recommended Implementation |
| --- | --- |
| Emergency stop | Hard-wired certified emergency-stop devices and safety relays, or a safety-rated controller. The PLC monitors status for indication and diagnostics |
| Guard-door interlocks protecting people | Safety-rated interlock switches evaluated by safety logic |
| Reversing contactors | Mechanical interlock and electrical NC auxiliary interlocks in addition to program logic |
| Motor and cable overload protection | Overload relay or protective device in the power circuit, with its contact monitored by the PLC |
| Overspeed, over-pressure protection of vessels | Independent protective devices, relief valves, or safety instrumented systems as required by the hazard analysis |
| Safety integrity and performance level | Determined by functional-safety standards such as IEC 61508, IEC 62061, ISO 13849-1, and IEC 61511 |

**Principle:** Ordinary PLC code is not certified for safety functions. A program interlock can **supplement** a safety function, for example by providing a more informative message, but it must never be the only protection against a hazard to people.

---

### Design Best Practices

- **Define the vocabulary first.** Decide what "permissive," "interlock," and "trip" mean on the project and apply the definitions consistently.
- **Place permissives in the start path only, and interlocks in series with the whole block.**
- **Use named intermediate bits** such as `Ready_To_Start` and `Run_Allowed`, and expose them to the HMI.
- **Show the reason** a start is inhibited, using a priority-coded message or a list of unmet conditions.
- **Wire interlocks fail-safe** (healthy = closed = 1), and document the polarity in tag descriptions.
- **Supervise analog interlocks** for broken wire and range faults, and add hysteresis and, where suitable, a short delay.
- **Latch trips** and require a deliberate reset that is only effective when the cause has cleared.
- **Prefer feedback signals over command bits** when one machine depends on another being truly running.
- **Do not mode-gate stops.** Gate starts by mode, and accept stops from every station.
- **Never rely on software alone** for reversing contactors or for protecting people. Add hard-wired and certified protection.
- **Control bypasses:** per-interlock, authorized, time-limited, visible, logged, and never retentive.
- **Evaluate conditions before using them.** Compute grouped bits and trips first, then command rungs, then outputs.
- **Keep interlock code in routines that execute every scan**, and avoid placing it in sections that can be jumped over.
- **Define communication-loss behavior** for interlocks that depend on remote or networked signals.
- **Test every interlock** from a cause-and-effect matrix, including the failure of the signal itself (wire off).
- **Control changes.** Re-test after edits, and keep a record of modifications to interlock logic.

---

### Commissioning Test Checklist

| Test | Expected Result |
| --- | --- |
| Start with every permissive satisfied | Output starts and holds |
| Remove each start permissive in turn, then press Start | Output does not start, and the start-inhibit message identifies the cause |
| Remove a start permissive after the output is running | Output keeps running (permissive only) |
| Remove each run interlock while running | Output drops, and a new Start is required after the condition clears |
| Restore an interlock without pressing Start | Output stays off |
| Lift the wire of each interlock input | Treated as a lost interlock (fails safe) |
| Disconnect a 4 to 20 mA signal used as an interlock | Out-of-range fault raised, output removed |
| Trigger a latched trip, then clear its cause | Output stays off until a deliberate reset |
| Press Reset while the cause is still present | Trip stays latched |
| Press forward and reverse together | Only one direction energizes, or neither, as designed |
| Force one reversing output on | Hard-wired interlock still prevents the second contactor from closing |
| Hold Start while an interlock clears | No automatic restart, unless two-wire operation is specified |
| Activate and then time out a bypass | Interlock is effective again, with the bypass indication shown and logged |
| Cycle power while an interlock bypass is active | Bypass is cleared at start-up |
| Lose network or HMI communications | Defined behavior occurs (stop, hold, or alarm) |
| Check each cause-and-effect matrix row | Every marked effect occurs, and unmarked ones do not |

Record the results and repeat the relevant tests after any program or wiring change.

---

### Common Mistakes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Machine drops out when a start-only condition changes | Permissive placed in series with the whole block | Move it to the Start branch only, or accept that it behaves as an interlock |
| Machine keeps running when a protective condition is lost | Interlock placed in the Start branch only, or inside the seal-in path | Place the interlock in series with the whole parallel block |
| Machine will not start and the reason is unclear | Many series conditions with no visibility | Group them into named bits and add a start-inhibit message |
| Interlock never releases | Latched trip with no reset path, or reset blocked by the condition | Check the reset rung online, and confirm the cause has cleared |
| Interlock appears inverted | Wrong contact type for the field device polarity | Read the bit online and compare it with the contact (NO needs 1, NC needs 0) |
| Wire break does not stop the machine | Interlock device wired NO (closed on fault) | Rewire with fail-safe polarity (NC, closed when healthy) |
| Both outputs of an interlocked pair energize | Software interlock only, forced output, duplicate coil, or logic written in two places | Add hard-wired interlock, check cross-references and forces, merge duplicate writers |
| Interlock responds one scan late | Condition bit written after the rung that reads it | Reorder: compute conditions before commands |
| Interlock chatters near a setpoint | Analog or switch signal without hysteresis | Add a deadband and, if suitable, an on-delay |
| Equipment restarts after power returns | Run command or a bypass bit stored in retentive memory | Use non-retentive memory, clear on first scan, require a new Start |
| Brief violation missed | Pulse shorter than the scan and input filter time | Latch the event, use a faster input, or use an interrupt task |
| Interlock bit stale when a section is disabled | Evaluation rung inside a jumped-over or uncalled routine | Evaluate interlocks in code that always executes |
| Bypass left active after maintenance | No timeout, retentive bypass, no visibility | Add a timeout, clear at start-up, add HMI indication and logging |
| Sequence stalls waiting for feedback | Feedback timing, wiring, or a timeout shorter than the real response | Measure the response and set timeouts with margin |

**Online troubleshooting method**

1. Monitor the run rung in RUN mode and find the first contact that blocks power flow on every path.
2. If the blocking element is a grouped bit such as `Ready_To_Start`, monitor the rung that produces it and repeat.
3. Read each referenced bit in the tag table and compare it with the contact type.
4. Check the field device: switch state, wiring, power supply, and input module status LED.
5. Search cross-references for every instruction that writes the interlock and run bits.
6. Check forces on the bits, the contacts, and the physical outputs.
7. Confirm that the evaluation rungs execute every scan (not jumped, not in an uncalled routine, task enabled).
8. Check for an active bypass on the interlock in question.
9. If behavior changes after a power cycle or mode change, review memory retention and first-scan logic.

---

### Practice Exercises

1. State the difference between a permissive and an interlock, and give one example of each for a compressor.
2. Write the Boolean expression and Structured Text for a pump that needs `Suction_OK` to start, but needs `Guard_Closed` and `Stop_OK` to start and keep running.
3. A permissive is accidentally wired in series with the whole parallel block. Describe what happens during a brief dip in that condition while the machine is running.
4. Explain why an NC contact of the opposite direction's output is used in a forward/reverse circuit, and why hard-wired interlocking is also needed.
5. Design a latched high-temperature trip that resets only when the temperature has dropped below the trip point and the operator presses Reset.
6. A 4 to 20 mA level transmitter is used as a low-level interlock. List three fault conditions that the logic should detect, and the safe action for each.
7. Write a priority-coded start-inhibit message for four unmet conditions, where the first failing condition wins.
8. Design a downstream-first interlock for three conveyors using feedback bits, and explain what happens when the middle conveyor trips.
9. A bypass bit is stored in retentive memory. Describe the hazard and give three design measures to reduce it.
10. Build a cause-and-effect matrix for a tank with high-level, low-level, and pump-overload conditions affecting an inlet valve, an outlet pump, and an alarm.

**Exercise answer outlines**

- Exercise 1: A permissive is needed only to start (for example, oil pressure established). An interlock must hold while running (for example, guard closed).
- Exercise 2: $Pump = (Start \cdot Suction_{OK} + Pump) \cdot Guard_{Closed} \cdot Stop_{OK}$, and in ST: `Pump := ((Start AND Suction_OK) OR Pump) AND Guard_Closed AND Stop_OK;`
- Exercise 3: The condition now acts as a run interlock, so a dip drops the machine, the seal-in is lost, and a new Start is required.
- Exercise 4: The NC contact blocks one coil while the other is on. If both coils energize through a program fault, forcing, or timing, a short circuit or mechanical damage may result, so NC auxiliary contacts and a mechanical interlock are added in the field.
- Exercise 5: Set the trip on `Temp ≥ SP`, and reset on `Reset_PB AND Temp < SP − Hysteresis`. Use the trip as an NC contact in the run path.
- Exercise 6: Broken wire or under-range signal (treat as fault, stop or inhibit), out-of-range high signal (fault), and a stuck value (a rate-of-change or plausibility check, alarm and inhibit). Thresholds depend on the instrument.
- Exercise 8: Each conveyor requires the downstream feedback bit. When the middle conveyor trips, its feedback falls and the infeed conveyor drops, while the discharge conveyor may continue to clear material.
- Exercise 9: After power restoration the bypass is still active, so protection is silently defeated. Use non-retentive memory, a timeout, a key-switch authorization, HMI indication, and clear on first scan.

---

**Conclusion**

Permissives and interlocks give a start/stop circuit its protective intelligence. Permissives decide whether starting is allowed, interlocks decide whether running may continue, mutual-exclusion interlocks keep incompatible actions apart, and latched trips prevent unattended restart after a fault. Dependable designs place each condition in the correct part of the rung, wire interlocks fail-safe, group conditions into named bits with visible reasons, supervise analog signals, control bypasses tightly, evaluate conditions before the rungs that use them, and verify everything with a cause-and-effect matrix and a commissioning checklist. Protection of people always belongs in certified hard-wired or safety-rated hardware, with program interlocks supporting but never replacing it.

**Related Topics**

- Start/stop logic in PLC programs
- Seal-in and hold circuits
- Latch, unlatch, set, and reset coils
- Normally open and normally closed contacts
- Series and parallel logic branches
- Timers (TON, TOF, TP) for delays, supervision, and dead time
- Alarm management, first-out indication, and acknowledgment logic
- Hand-Off-Auto and Local/Remote mode selection
- Forward/reverse and reversing starter control
- Sequential control and state-machine programming
- Analog signal scaling, range checking, and hysteresis
- Cause-and-effect matrices and functional specification
- Safety circuits, safety relays, and safety-rated controllers
- Management of change and bypass control procedures