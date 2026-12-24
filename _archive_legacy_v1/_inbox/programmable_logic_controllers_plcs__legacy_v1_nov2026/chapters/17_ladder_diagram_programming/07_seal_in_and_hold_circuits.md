## Seal In and Hold Circuits

### Overview

A **seal-in circuit** (also called a **holding circuit**, **latching circuit**, or **maintained circuit**) is a Ladder Diagram (LD) pattern, defined within the IEC 61131-3 graphical language, in which an output's own contact is placed in parallel with the momentary start condition. Once the output turns on, its own contact provides an alternate path for power flow, so the output stays on after the start signal is released. A series stop condition breaks the path and drops the output out.

The pattern originates in hard-wired relay control, where a contactor's auxiliary contact "seals in" around the Start pushbutton. In a PLC the same behavior is reproduced with a software contact that references the output bit.

Four terms used throughout:

- A **rung** is one horizontal network of conditions (contacts) and actions (coils or instructions) between the left and right power rails.
- **Power flow** (logical continuity) is the metaphor for whether a path of TRUE elements exists from the left rail to a given point. No electrical current moves through a PLC program, because the processor evaluates Boolean values in memory.
- A **normally open (NO) contact** `--[ ]--` passes power flow when its bit is 1, and a **normally closed (NC) contact** `--[/]--` passes power flow when its bit is 0.
- A **standard (energize) output coil** `--( )--` writes the rung state to its bit on every scan it executes.

**Key Points**

- The seal-in contact is an NO contact of the **output's own bit**, placed in **parallel** with the start condition.
- Stop and permissive conditions go in **series** with the **whole** parallel block, so any one of them breaks the holding path.
- The circuit is **self-clearing**: it holds only while power flow continues. Losing any series condition drops the output immediately.
- The seal-in contact must read the coil bit that the same rung writes. This works because the contact reads the value from the previous scan (or the latest value written), as explained in the scan-cycle section.
- Seal-in circuits are generally preferred over set/reset latch coils for motors and actuators, because the output does not remain set across a power loss or mode change [retention behavior depends on platform].
- Instruction names and details differ across vendors and software versions. Verify against the target platform's documentation.

---

### Basic Circuit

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

#### Tag Definitions

| Tag | Type | Description |
| --- | --- | --- |
| `Start_PB` | Input | NO pushbutton, 1 = pressed |
| `Stop_PB` | Input | NC pushbutton, 1 = not pressed (healthy), 0 = pressed or wire broken |
| `Overload_OK` | Input | 1 = overload relay healthy |
| `Motor_Run` | Output | Motor contactor coil |

The Stop button is wired as a physical NC device so that a broken wire reads as a stop. Because the bit is 1 when healthy, the program uses an **NO contact** on `Stop_PB`.

---

### How the Circuit Works

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280" width="640" height="280" font-family="monospace" font-size="13">
<rect x="0" y="0" width="640" height="280" fill="white" />
<text x="320" y="20" text-anchor="middle" font-weight="bold">Seal-In Circuit Structure (svg_diagram)</text>
<line x1="30" y1="40" x2="30" y2="260" stroke="black" stroke-width="4" />
<line x1="610" y1="40" x2="610" y2="260" stroke="black" stroke-width="4" />
<line x1="30" y1="100" x2="110" y2="100" stroke="black" stroke-width="2" />
<line x1="110" y1="86" x2="110" y2="114" stroke="black" stroke-width="2" />
<line x1="130" y1="86" x2="130" y2="114" stroke="black" stroke-width="2" />
<line x1="130" y1="100" x2="200" y2="100" stroke="black" stroke-width="2" />
<text x="120" y="74" text-anchor="middle">Start_PB</text>
<line x1="200" y1="100" x2="280" y2="100" stroke="black" stroke-width="2" />
<line x1="280" y1="86" x2="280" y2="114" stroke="black" stroke-width="2" />
<line x1="300" y1="86" x2="300" y2="114" stroke="black" stroke-width="2" />
<line x1="300" y1="100" x2="370" y2="100" stroke="black" stroke-width="2" />
<text x="290" y="74" text-anchor="middle">Stop_PB</text>
<line x1="370" y1="100" x2="440" y2="100" stroke="black" stroke-width="2" />
<line x1="440" y1="86" x2="440" y2="114" stroke="black" stroke-width="2" />
<line x1="460" y1="86" x2="460" y2="114" stroke="black" stroke-width="2" />
<line x1="460" y1="100" x2="500" y2="100" stroke="black" stroke-width="2" />
<text x="450" y="74" text-anchor="middle">Ovld_OK</text>
<path d="M 500 84 Q 488 100 500 116" fill="none" stroke="black" stroke-width="2" />
<path d="M 540 84 Q 552 100 540 116" fill="none" stroke="black" stroke-width="2" />
<line x1="540" y1="100" x2="610" y2="100" stroke="black" stroke-width="2" />
<text x="520" y="74" text-anchor="middle">Motor_Run</text>
<line x1="70" y1="100" x2="70" y2="180" stroke="black" stroke-width="2" />
<line x1="70" y1="180" x2="110" y2="180" stroke="black" stroke-width="2" />
<line x1="110" y1="166" x2="110" y2="194" stroke="black" stroke-width="2" />
<line x1="130" y1="166" x2="130" y2="194" stroke="black" stroke-width="2" />
<line x1="130" y1="180" x2="200" y2="180" stroke="black" stroke-width="2" />
<line x1="200" y1="100" x2="200" y2="180" stroke="black" stroke-width="2" />
<text x="120" y="156" text-anchor="middle">Motor_Run</text>
<text x="120" y="212" text-anchor="middle">seal-in contact</text>
<text x="320" y="250" text-anchor="middle">Parallel block (Start OR seal-in) in series with Stop and Overload</text>
</svg>

The diagram is schematic. The parallel block spans the Start contact, and the series Stop and Overload contacts follow it.

**Sequence of operation**

1. **Idle:** `Start_PB` = 0 and `Motor_Run` = 0. Neither parallel path passes power flow, so the coil is off.
2. **Start pressed:** `Start_PB` = 1 and the series permissives are healthy. Power flow reaches the coil, so `Motor_Run` becomes 1.
3. **Start released:** `Start_PB` returns to 0, but the seal-in contact now reads `Motor_Run` = 1 and passes power flow. The coil stays on.
4. **Stop pressed or permissive lost:** a series contact opens, power flow to the coil is lost, and `Motor_Run` becomes 0. The seal-in contact then opens too, so releasing Stop does not restart the motor.

#### Scan Trace

| Scan | Start_PB | Stop_PB | Overload_OK | Motor_Run (before) | Motor_Run (after) | Explanation |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 0 | 1 | 1 | 0 | 0 | Idle |
| 2 | 1 | 1 | 1 | 0 | 1 | Start closes the rung |
| 3 | 0 | 1 | 1 | 1 | 1 | Seal-in path holds |
| 4 | 0 | 0 | 1 | 1 | 0 | Stop opens the series path |
| 5 | 0 | 1 | 1 | 0 | 0 | Stop released, no restart |
| 6 | 1 | 1 | 1 | 0 | 1 | New start accepted |
| 7 | 0 | 1 | 0 | 1 | 0 | Overload trip drops the output |
| 8 | 1 | 1 | 0 | 0 | 0 | Start blocked while overload persists |

---

### Timing Behavior

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="monospace" font-size="13">
<rect x="0" y="0" width="640" height="300" fill="white" />
<text x="320" y="20" text-anchor="middle" font-weight="bold">Seal-In Timing Diagram (svg_diagram)</text>
<text x="8" y="80" text-anchor="start">Start_PB</text>
<text x="8" y="150" text-anchor="start">Stop_PB</text>
<text x="8" y="220" text-anchor="start">Motor_Run</text>
<polyline points="110,90 150,90 150,50 200,50 200,90 560,90" fill="none" stroke="black" stroke-width="2" />
<polyline points="110,130 330,130 330,160 380,160 380,130 560,130" fill="none" stroke="black" stroke-width="2" />
<polyline points="110,230 150,230 150,190 330,190 330,230 560,230" fill="none" stroke="black" stroke-width="2" />
<line x1="150" y1="35" x2="150" y2="250" stroke="gray" stroke-width="1" stroke-dasharray="4,4" />
<line x1="330" y1="35" x2="330" y2="250" stroke="gray" stroke-width="1" stroke-dasharray="4,4" />
<text x="240" y="182" text-anchor="middle">held by seal-in</text>
<text x="340" y="120" text-anchor="start">Stop pressed (bit = 0)</text>
<text x="320" y="278" text-anchor="middle">time (Stop_PB shown as 1 = healthy, dips low when pressed)</text>
</svg>

The output rises with the start pulse, stays high after Start is released, and falls when the Stop bit goes to 0.

---

### Scan-Cycle Behavior

```mermaid
flowchart TD
    A[Scan reaches seal-in rung] --> B[Read Start_PB, Stop_PB, Overload_OK from input image]
    B --> C[Read Motor_Run bit for seal-in contact]
    C --> D{Start OR Motor_Run?}
    D -->|No| G[Rung FALSE]
    D -->|Yes| E{Stop_PB = 1 AND Overload_OK = 1?}
    E -->|No| G
    E -->|Yes| F[Rung TRUE]
    F --> H[Coil writes Motor_Run = 1]
    G --> I[Coil writes Motor_Run = 0]
    H --> J[Later rungs read the new value in the same scan]
    I --> J
    J --> K[Output image copied to hardware at scan end]
```

**Key Points**

- The seal-in contact reads `Motor_Run` as it stood when the rung begins executing, which is the value written at the end of the previous scan. The coil then writes the new value.
- The hold therefore depends on the output bit retaining its value **between scans**, which a standard coil does.
- Because the coil is written every scan, a rung that is skipped (by a jump or an uncalled routine) leaves `Motor_Run` at its last value [behavior varies by platform]. Keep seal-in rungs in code that executes every scan.
- For a physical output, the field device typically sees the final coil value at the output update at the end of the scan.

---

### Stop Placement: Dominance of Stop over Start

In the basic circuit the Stop contact is in series **after** the parallel block, so Stop overrides both Start and the seal-in. Pressing Start and Stop together produces an **off** output.

| Start_PB | Stop_PB (1 = healthy) | Motor_Run (before) | Motor_Run (after) |
| --- | --- | --- | --- |
| 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 1 |
| 0 | 1 | 1 | 1 |
| 1 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 |

This is called a **stop-dominant** (reset-dominant) circuit and is the usual default for motors and actuators, because the safe state is off.

#### Start-Dominant Variant

A **start-dominant** circuit places the Stop contact **inside** the seal-in path only:

```plaintext
|  Start_PB                                           Motor_Run   |
|---[ ]----+-----------------------------------------( )---------|
|          |                                                      |
|  Motor_Run  Stop_PB                                             |
|---[ ]--------[ ]-----+                                          |
```

$$Motor\_Run = Start\_PB + Motor\_Run \cdot Stop\_PB$$

With this form, holding Start overrides Stop. Use it only when "on" must win, which is uncommon for motor outputs. It is more typical for fault or alarm capture.

| Variant | Equation | Both Start and Stop Active |
| --- | --- | --- |
| Stop-dominant | $(Start + Q) \cdot Stop_{OK}$ | Output off |
| Start-dominant | $Start + Q \cdot Stop_{OK}$ | Output on |

---

### Worked Example 1: Multiple Start and Stop Sources

**Requirement:** A pump can be started locally, remotely, or from an HMI. It stops on any of: local Stop, remote Stop, high-pressure fault, or overload trip.

| Tag | Type | Description |
| --- | --- | --- |
| `Local_Start` | Input | NO pushbutton, 1 = pressed |
| `Remote_Start` | Input | 1 = remote start requested |
| `HMI_Start` | Internal | 1 = HMI start requested |
| `Local_Stop` | Input | NC pushbutton, 1 = healthy |
| `Remote_Stop` | Input | NC contact, 1 = healthy |
| `Press_High` | Input | 1 = high-pressure condition |
| `Overload_OK` | Input | 1 = overload healthy |
| `Pump_Run` | Output | Pump contactor |

```plaintext
|  Local_Start                   Local_Stop  Remote_Stop  Press_High  Overload_OK   Pump_Run |
|---[ ]----+----------+----------[ ]----------[ ]-----------[/]---------[ ]-----------( )----|
|          |          |                                                                    |
|  Remote_Start       |                                                                    |
|---[ ]----+          |                                                                    |
|          |          |                                                                    |
|  HMI_Start          |                                                                    |
|---[ ]----+          |                                                                    |
|          |          |                                                                    |
|  Pump_Run           |                                                                    |
|---[ ]----+----------+                                                                    |
```

$$Pump\_Run = (Local\_Start + Remote\_Start + HMI\_Start + Pump\_Run) \cdot Local\_Stop \cdot Remote\_Stop \cdot \overline{Press\_High} \cdot Overload\_OK$$



```
Pump_Run := (Local_Start OR Remote_Start OR HMI_Start OR Pump_Run)
            AND Local_Stop AND Remote_Stop AND NOT Press_High AND Overload_OK;
```

**Key Points**

- **Parallel** elements provide alternative ways to start and hold. **Series** elements are permissives that must all be satisfied.
- A held Start button does not restart the pump after a stop condition clears only if the Start source is momentary. A maintained Start signal, such as a remote bit left at 1, restarts the pump as soon as the stop condition clears. Use one-shot (edge) detection on start commands when this is not wanted.

---

### Worked Example 2: Start with a One-Shot Command

**Requirement:** Prevent an automatic restart when a stop condition clears while a remote start command is still held at 1.

```plaintext
Rung 0:  Detect a new start request
|  Remote_Start                                       Start_Pulse |
|---[P]---------------------------------------------------( )---|

Rung 1:  Seal-in using the pulse
|  Start_Pulse   Stop_OK    Overload_OK              Conv_Run   |
|---[ ]----+------[ ]----------[ ]----------------------( )-----|
|          |                                                    |
|  Conv_Run                                                     |
|---[ ]----+                                                    |
```

The `[P]` contact (positive-transition) produces a one-scan pulse on each 0 → 1 change of `Remote_Start`. A request that is still held at 1 after the stop condition clears produces no new edge, so the conveyor stays off until the command is released and issued again. Edge instruction names, symbols, and storage-bit requirements vary by platform.

---

### Worked Example 3: Seal-In with Timed Drop-Out

**Requirement:** After a Start press, a fan runs for at most 60 seconds, then stops automatically.

```plaintext
Rung 0:  Seal-in
|  Start_PB    Stop_PB   Timer_Done_Not              Fan_Run   |
|---[ ]----+-----[ ]--------[/]------------------------( )------|
|          |                                                   |
|  Fan_Run |                                                   |
|---[ ]----+                                                   |

Rung 1:  Run timer
|  Fan_Run                                           Fan_Timer   |
|---[ ]------------------------------------[ TON  PT = 60 s ]---|

Rung 2:  Done bit used as a stop condition in Rung 0
|  Fan_Timer.DN                                      Timer_Done  |
|---[ ]--------------------------------------------------( )----|
```

In rung 0, the NC contact must reference the done indicator. This example uses the label `Timer_Done_Not` schematically to represent an **NC contact of `Timer_Done`**, so the fan drops out when the timer completes. The timer rung is enabled by `Fan_Run`, so it resets when the fan stops. Timer instruction names and status-bit names vary by platform.

$$Fan\_Run = (Start\_PB + Fan\_Run) \cdot Stop\_PB \cdot \overline{Timer\_Done}$$

**Output**

The fan starts on a Start press, holds through the seal-in, and drops out when either Stop is pressed or the 60 s timer finishes. Because the timer is enabled by `Fan_Run`, it resets on drop-out and is ready for the next start. Timer-done bits written in a later rung are read by rung 0 one scan late, which is acceptable for a 60 s timer.

---

### Worked Example 4: Start/Stop with Run Feedback and Failure-to-Start Alarm

**Requirement:** After the start command, the contactor's auxiliary contact (`Motor_Feedback`) must confirm within 3 seconds, or the circuit trips and sets a failure alarm.

| Tag | Description |
| --- | --- |
| `Motor_Cmd` | Seal-in command bit (internal) |
| `Motor_Feedback` | Input, 1 = contactor auxiliary confirms running |
| `Start_Fail` | Latched alarm |
| `Reset_PB` | Alarm reset pushbutton |

```plaintext
Rung 0:  Command seal-in
|  Start_PB    Stop_PB   Start_Fail                  Motor_Cmd  |
|---[ ]----+-----[ ]--------[/]-------------------------( )-----|
|          |                                                   |
|  Motor_Cmd                                                   |
|---[ ]----+                                                   |

Rung 1:  Output to contactor
|  Motor_Cmd                                          Motor_Out  |
|---[ ]--------------------------------------------------( )----|

Rung 2:  Feedback timer (runs while commanded but not confirmed)
|  Motor_Cmd   Motor_Feedback                         FB_Timer   |
|---[ ]----------[/]---------------------[ TON  PT = 3 s ]------|

Rung 3:  Latch failure
|  FB_Timer.DN                                        Start_Fail |
|---[ ]--------------------------------------------------(S)----|

Rung 4:  Reset failure
|  Reset_PB     Motor_Cmd                             Start_Fail |
|---[ ]-----------[/]-------------------------------------(R)----|
```

The failure alarm blocks the command seal-in through the NC contact in rung 0. Reset requires `Reset_PB` with the command off, so a held Start cannot immediately re-trigger the sequence. Feedback-confirmed running is a common design pattern. The timeout value and alarm handling depend on the application.

---

### Seal-In versus Set/Reset Latch Coils

| Feature | Seal-In (Standard Coil + Own Contact) | Set/Reset Coil Pair |
| --- | --- | --- |
| Holding mechanism | Rung stays TRUE through the output's own contact | Bit is stored, and the rung can go FALSE |
| Effect of power-flow loss | Output drops out immediately | Output stays until the reset rung is TRUE |
| After power or mode change | Typically starts de-energized [platform dependent] | May remain set if memory is retentive [platform dependent] |
| Coil count per bit | One standard coil | Separate set and reset coils |
| Dominance | Set by Stop contact placement | Set by rung order |
| Typical use | Motor start/stop, actuators | Alarms, sequence steps, remembered states |
| Main risk | Rung not executed leaves the bit unchanged | Unexpected restart after retained state |

**Equivalent Set/Reset form (reset-dominant)**

```plaintext
Rung 0:  Start_PB     Stop_PB   Overload_OK         Motor_Run
         --[ ]----------[ ]--------[ ]----------------(S)--

Rung 1:  Stop_PB                                     Motor_Run
         --[/]---------------------------------------(R)--

Rung 2:  Overload_OK                                 Motor_Run
         --[/]---------------------------------------(R)--
```

The set rung includes the permissives so the motor cannot start while they are not met. The reset rungs come later in the program, so reset dominates when both are TRUE. This form has no automatic drop-out on power loss unless retention and first-scan logic are configured deliberately.

---

### Power Loss, Restart, and Mode Changes

| Event | Seal-In Behavior [platform dependent] |
| --- | --- |
| Power loss and restore | Output bit typically returns to 0 unless the bit is in retentive memory, and the start must be reissued |
| Run → Stop → Run | Bit may keep or lose its value depending on memory area and settings |
| Program download | Bits may be reinitialized to configured initial values |
| First scan | Logic can explicitly clear run bits |
| Forcing | Forcing the output or a contact changes behavior regardless of the logic until the force is removed |

**Retentive memory warning:** If the seal-in output bit lives in retentive memory, the bit may be restored as 1 at restart. At the first scan, the seal-in contact then reads 1, so the motor restarts without a new Start command as soon as the series permissives are satisfied. For motors and other equipment where an unexpected restart is hazardous, place run bits in non-retentive memory, or clear them with first-scan logic:

```plaintext
|  First_Scan                                          Motor_Run |
|---[ ]--------------------------------------------------(R)----|
```

`First_Scan` stands for the platform's startup bit or startup block, and the name and mechanism vary. Note that a reset coil on the same bit as a standard coil creates multiple writers, so place the reset **before** the seal-in rung or clear a separate retained command bit instead, and document it.

Whether a restart after power restoration is acceptable is a risk-assessment decision, not a software default. Many installations require **no automatic restart**, which is often implemented with a hard-wired three-wire control circuit or an undervoltage release in addition to the program.

---

### Hard-Wired Three-Wire Circuit Comparison

The PLC seal-in mirrors the traditional **three-wire** motor control circuit.

```plaintext
Hard-wired relay logic (schematic):

L1 ---[Stop NC]---+---[Start NO]---+---[Overload NC]---( M coil )--- L2
|                |
                  +---[ M aux NO ]-+
```

| Aspect | Hard-Wired Three-Wire | PLC Seal-In |
| --- | --- | --- |
| Hold element | Contactor auxiliary contact | Software contact of the output bit |
| Loss of control power | Contactor drops out, and it stays off after restoration until Start is pressed | Depends on retention and startup logic |
| Failure of PLC or program | Independent of the PLC if the circuit is hard-wired | Dependent on the PLC |
| Safety stop | Can be part of a certified circuit | Not a certified safety function by itself |

Using the contactor's **auxiliary feedback contact** as the PLC input, instead of the PLC output bit, makes the seal-in reflect the true contactor state. This is useful when the contactor can fail to pull in or can weld.

---

### Design Best Practices

- **Use exactly one standard coil per seal-in bit.** Multiple standard coils on the same bit overwrite each other, and the last one executed wins.
- **Place Stop and permissive contacts in series with the entire parallel block**, not inside a single branch, unless start-dominant behavior is intended and documented.
- **Wire stop and safety-related field devices as NC** so a broken wire de-energizes the circuit, and document the bit polarity.
- **Put the seal-in contact on the output's own bit**, or on an internal command bit when a feedback check or interposing logic is used.
- **Decide dominance deliberately** and add a rung comment, such as "Stop overrides Start."
- **Prevent unintended restart:** use non-retentive memory for run bits, clear them on the first scan, and use edge detection on maintained start sources.
- **Add feedback confirmation** (an auxiliary contact and a timeout) for critical equipment so a failure to start or a welded contactor is detected.
- **Keep seal-in rungs in code that executes every scan.** Avoid placing them in routines or zones that can be skipped.
- **Handle HMI and network start commands with one-shot or handshake logic**, so a stuck or maintained command bit cannot restart equipment unexpectedly.
- **Use clear tag names and comments**, for example `Conv1_Motor_Run`, and note the seal-in intent.
- **Do not rely on a software seal-in or stop alone for personnel protection.** Emergency stops and safety interlocks require certified, hard-wired safety devices or safety-rated controllers that comply with applicable standards.

---

### Common Mistakes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Motor stops when Start is released | Seal-in contact missing, in series instead of parallel, or referencing the wrong bit | Place the output's own NO contact in parallel with Start and verify the address |
| Motor will not stop when Stop is pressed | Stop contact placed inside the Start branch only, wired NO but programmed for NC polarity, or a second coil or force holding the bit on | Place Stop in series with the whole path, check bit polarity online, search cross-references and forces |
| Motor will not start | A series permissive is FALSE, Stop bit polarity inverted, or output forced off | Monitor the rung, trace the first non-passing contact, and read each bit |
| Motor restarts after power restoration | Run bit stored in retentive memory, or a held start command | Use non-retentive memory, clear on first scan, and use one-shot start detection |
| Output flickers | Duplicate coils writing the same bit | Merge conditions into one rung with a single coil |
| Output stays ON when its section is disabled | Seal-in rung inside a jumped-over or uncalled routine | Clear the output explicitly when leaving the section |
| Circuit holds even though all series conditions look open | The seal-in contact reads a latched or forced bit | Check for forces and for set/reset instructions writing the same bit |
| Output seals in but contactor does not close | Output module, wiring, fuse, or contactor fault | Check module status, measure at terminals, and verify the load circuit |
| Holding behavior differs from intent on both-active inputs | Dominance of Start and Stop reversed | Reposition the Stop contact (series with the whole block versus inside the seal-in path) |

**Online troubleshooting method**

1. Monitor the rung in RUN mode and note which parallel path passes power flow.
2. Trace from the left rail to the first element that blocks flow on every path.
3. Read `Motor_Run` and each series bit in the tag table and compare with the contact type (NO needs 1, NC needs 0).
4. Search cross-references for every instruction that writes `Motor_Run`.
5. Check forces on the output bit, the contacts, and the physical output.
6. Confirm the rung executes every scan (not jumped, not in an uncalled routine, task enabled).
7. If the hold persists unexpectedly, check retentive memory settings and first-scan logic.

---

### Practice Exercises

1. Write the Boolean expression and Structured Text for a seal-in rung with Start, an NC-wired Stop, and an overload contact.
2. Draw the stop-dominant and the start-dominant versions of a seal-in circuit and give the output for Start = 1 and Stop pressed.
3. A Stop button wired NC is programmed with an NC contact. Describe what happens when it is pressed and when its wire breaks.
4. Add a second Start location (a remote command) and a fault bit that blocks starting, and write the resulting Boolean expression.
5. Explain why placing the Stop contact inside the Start branch only (and not in series with the whole parallel block) prevents the circuit from stopping while the seal-in is active.
6. A motor restarts when power returns. List three ways to prevent this in the program and one that does not rely on the PLC.
7. Design a seal-in circuit that drops out if the contactor feedback does not confirm within 2 seconds, and latches a failure alarm until reset.
8. Convert a set/reset motor start into an equivalent seal-in circuit and compare the behavior after a power cycle if the bit is retentive.

**Exercise answer outlines**

- Exercise 1: $Y = (Start + Y) \cdot Stop \cdot Overload_{OK}$, and in ST: `Y := (Start OR Y) AND Stop AND Overload_OK;`
- Exercise 2: Stop-dominant gives $Y = 0$ (because the Stop contact is in series with everything). Start-dominant gives $Y = Start + Y \cdot Stop_{OK} = 1$, because Start bypasses the Stop contact.
- Exercise 3: With an NC contact on an NC-wired stop, the bit is 1 at rest, so the NC contact blocks flow and the motor can never start. Pressing the button sets the bit to 0, which would then pass flow. Correct polarity uses an **NO** contact for an NC-wired Stop.
- Exercise 5: With Stop only in the Start branch, the seal-in path bypasses it, so Stop cannot break the hold.
- Exercise 6: Non-retentive memory, first-scan clear, and one-shot start detection prevent a program-level restart. A hard-wired three-wire circuit or an undervoltage release prevents it independently of the PLC.

---

**Conclusion**

A seal-in (hold) circuit places an output's own NO contact in parallel with a momentary start condition and puts the stop and permissive contacts in series with the whole block. This makes the output maintain itself until power flow is deliberately broken, and it automatically drops out when any series condition is lost. Reliable designs choose stop dominance on purpose, use NC field wiring for stops, keep one coil per bit, control retention and first-scan behavior to prevent unintended restarts, and add feedback verification where failures matter. Personnel-protection functions always belong in certified hard-wired or safety-rated hardware rather than in an ordinary program seal-in.

**Related Topics**

- Normally open and normally closed contacts
- Output coils: standard, negated, set, and reset
- Latch, unlatch, set, and reset coils
- Series and parallel logic branches
- Edge detection and one-shot instructions
- Timers (TON, TOF, TP) for feedback and drop-out supervision
- Retentive and non-retentive memory and first-scan initialization
- Start/stop control of motors, including forward/reverse interlocking
- Alarm latching and acknowledgment logic
- Safety circuits and safety-rated controllers