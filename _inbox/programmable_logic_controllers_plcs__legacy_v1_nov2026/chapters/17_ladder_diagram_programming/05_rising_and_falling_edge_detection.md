## Rising and Falling Edge Detection

### Overview

**Edge detection** is the technique of reacting to a *change* in a Boolean signal instead of to its *level*. A **rising edge** (positive transition, 0 → 1) is the moment a signal turns on. A **falling edge** (negative transition, 1 → 0) is the moment it turns off. In Ladder Diagram (LD), defined in IEC 61131-3, edge detection produces a **one-scan pulse**: a bit that is TRUE for exactly one program scan when the transition occurs.

Four terms used throughout:

- A **rung** is one horizontal network of conditions (contacts) and actions (coils or instructions) between the left and right power rails.
- **Power flow** (logical continuity) is the metaphor for whether a path of TRUE elements exists from the left rail to a given point. No electrical current moves through a PLC program, because the processor evaluates Boolean values in memory.
- A **scan** is one repeating cycle in which the PLC samples inputs, solves the program from top to bottom, and updates outputs.
- A **one-shot** is an instruction or pattern that turns a sustained TRUE condition into a single-scan TRUE pulse.

**Key Points**

- A level-based rung acts on *every scan* a condition is TRUE. An edge-based rung acts *once* per transition.
- An edge is detected by comparing the signal's **current** state with its state in the **previous scan**. The PLC must remember the previous state in a memory bit, often called a **storage bit** or **edge memory bit**.
- Instruction names, symbols, and the number of memory bits required differ across vendors and software versions. Verify against the target platform's instruction reference.
- Edge detection only sees what the scan sees. A signal that goes high and low between two input samples produces no edge.
- Every edge instruction needs its **own** storage bit, and the edge logic should execute **every scan**.

---

### Level versus Edge

Consider a part sensor that stays ON for 200 ms while a part passes, driving a rung that adds 1 to a counter.

| Approach | Behavior | Count per Part at 10 ms Scan |
| --- | --- | --- |
| Level-triggered `ADD` on `Part_Sensor` | Adds 1 every scan the sensor is TRUE | $200 / 10 = 20$ |
| Edge-triggered `ADD` on rising-edge pulse | Adds 1 on the 0 → 1 transition only | 1 |

Instructions such as `ADD`, `MOV`, and `INC` execute every scan their rung is TRUE. Whenever an action must happen *once per event*, an edge pulse is needed to trigger it.

---

### Principle of Operation

For a signal $X$ sampled in scan $n$, with $X_{n-1}$ the stored value from the previous scan:

$$P_n = X_n \cdot \overline{X_{n-1}} \qquad \text{(rising edge)}$$



$$F_n = \overline{X_n} \cdot X_{n-1} \qquad \text{(falling edge)}$$

After computing the pulse, the stored state is updated for the next scan:

$$X_{n-1} \leftarrow X_n$$

#### Structured Text Equivalent



```
Rising  := X AND NOT X_prev;
Falling := (NOT X) AND X_prev;
X_prev  := X;
```

The assignment to `X_prev` must come **after** the pulse calculations. Updating it first makes both pulses always FALSE.

#### Standard Function Blocks

IEC 61131-3 defines two edge-detection function blocks. Each instance stores its own previous state internally.

| Block | Input | Output | Behavior |
| --- | --- | --- | --- |
| `R_TRIG` | `CLK` | `Q` | `Q` is TRUE for one scan when `CLK` goes FALSE → TRUE |
| `F_TRIG` | `CLK` | `Q` | `Q` is TRUE for one scan when `CLK` goes TRUE → FALSE |



```
Part_Edge(CLK := Part_Sensor);
IF Part_Edge.Q THEN
    Parts_Count := Parts_Count + 1;
END_IF;
```

---

### Timing Behavior

The diagram shows a signal `X`, its one-scan-delayed copy `X_prev`, and the resulting rising and falling pulses over ten scans.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" width="700" height="320" font-family="monospace" font-size="13">
<rect x="0" y="0" width="700" height="320" fill="white" />
<text x="350" y="20" text-anchor="middle" font-weight="bold">Rising and Falling Edge Timing (svg_diagram)</text>
<text x="8" y="80" text-anchor="start">X</text>
<text x="8" y="140" text-anchor="start">X_prev</text>
<text x="8" y="200" text-anchor="start">Rising</text>
<text x="8" y="260" text-anchor="start">Falling</text>
<g stroke="gray" stroke-width="1" stroke-dasharray="4,4">
<line x1="100" y1="35" x2="100" y2="280" />
<line x1="150" y1="35" x2="150" y2="280" />
<line x1="200" y1="35" x2="200" y2="280" />
<line x1="250" y1="35" x2="250" y2="280" />
<line x1="300" y1="35" x2="300" y2="280" />
<line x1="350" y1="35" x2="350" y2="280" />
<line x1="400" y1="35" x2="400" y2="280" />
<line x1="450" y1="35" x2="450" y2="280" />
<line x1="500" y1="35" x2="500" y2="280" />
<line x1="550" y1="35" x2="550" y2="280" />
<line x1="600" y1="35" x2="600" y2="280" />
</g>
<g text-anchor="middle">
<text x="125" y="46">1</text>
<text x="175" y="46">2</text>
<text x="225" y="46">3</text>
<text x="275" y="46">4</text>
<text x="325" y="46">5</text>
<text x="375" y="46">6</text>
<text x="425" y="46">7</text>
<text x="475" y="46">8</text>
<text x="525" y="46">9</text>
<text x="575" y="46">10</text>
</g>
<polyline points="100,90 200,90 200,60 350,60 350,90 450,90 450,60 550,60 550,90 600,90" fill="none" stroke="black" stroke-width="2" />
<polyline points="100,150 250,150 250,120 400,120 400,150 500,150 500,120 600,120" fill="none" stroke="black" stroke-width="2" />
<polyline points="100,210 200,210 200,180 250,180 250,210 450,210 450,180 500,180 500,210 600,210" fill="none" stroke="black" stroke-width="2" />
<polyline points="100,270 350,270 350,240 400,240 400,270 550,270 550,240 600,240 600,270" fill="none" stroke="black" stroke-width="2" />
<text x="350" y="304" text-anchor="middle">scan number (each pulse lasts exactly one scan)</text>
</svg>

#### Scan Trace

| Scan | X | X_prev | Rising $X \cdot \overline{X_{prev}}$ | Falling $\overline{X} \cdot X_{prev}$ |
| --- | --- | --- | --- | --- |
| 1 | 0 | 0 | 0 | 0 |
| 2 | 0 | 0 | 0 | 0 |
| 3 | 1 | 0 | **1** | 0 |
| 4 | 1 | 1 | 0 | 0 |
| 5 | 1 | 1 | 0 | 0 |
| 6 | 0 | 1 | 0 | **1** |
| 7 | 0 | 0 | 0 | 0 |
| 8 | 1 | 0 | **1** | 0 |
| 9 | 1 | 1 | 0 | 0 |
| 10 | 0 | 1 | 0 | **1** |

---

### Per-Scan Algorithm

```mermaid
flowchart TD
    A[Scan reaches edge instruction] --> B[Read current state X]
    B --> C[Read stored previous state X_prev]
    C --> D{X = 1 and X_prev = 0?}
    D -->|Yes| E[Rising pulse = 1]
    D -->|No| F[Rising pulse = 0]
    C --> G{X = 0 and X_prev = 1?}
    G -->|Yes| H[Falling pulse = 1]
    G -->|No| I[Falling pulse = 0]
    E --> J[Store X into X_prev]
    F --> J
    H --> J
    I --> J
    J --> K[Later rungs read the pulse bit in the same scan]
```

---

### Instruction Forms

| Platform | Rising Edge | Falling Edge | Notes |
| --- | --- | --- | --- |
| IEC 61131-3 | `R_TRIG` block, `--|P|--` contact, `--(P)--` coil | `F_TRIG` block, `--|N|--` contact, `--(N)--` coil | Block instances hold their own memory |
| Rockwell Logix 5000 | `ONS`, `OSR`, `OSRI` | `OSF`, `OSFI` | Each instruction needs a storage bit |
| Siemens TIA Portal | `P` contact, `P_TRIG` coil, `R_TRIG` block | `N` contact, `N_TRIG` coil, `F_TRIG` block | Contact and coil forms require an edge memory bit |
| Mitsubishi | `PLS`, `LDP` | `PLF`, `LDF` | Pulse output lasts one scan |
| Omron | `DIFU`, upward-differentiation prefix | `DIFD`, downward-differentiation prefix | Availability depends on CPU series |

Names and exact semantics vary by vendor, series, and software version. Confirm the behavior of the specific instruction before relying on it.

#### Text Representations

```plaintext
Positive-transition contact + standard coil:

|  Part_Sensor                                        Part_Pulse |
|---[P]--------------------------------------------------( )----|

Positive-transition coil (edge of the rung condition):

|  Part_Sensor                                        Part_Pulse |
|---[ ]--------------------------------------------------(P)----|

Negative-transition contact + standard coil:

|  Part_Sensor                                        Part_Done  |
|---[N]--------------------------------------------------( )----|
```

#### Rung-Based versus Bit-Based Edge Detection

| Type | What Is Examined | Example |
| --- | --- | --- |
| Rung-based (for example, `ONS`, `OSR`, or a `(P)` coil) | The **combined result** of all logic to its left | `Start_PB AND Auto_Mode` |
| Bit-based (for example, a `[P]` contact, `OSRI`, or `R_TRIG`) | A **single** bit or input parameter | `Start_PB` alone |

The distinction matters when conditions combine. With `Start_PB` held down, a rung-based edge on `Start_PB AND Auto_Mode` fires when `Auto_Mode` later turns TRUE. A bit-based edge on `Start_PB` does not fire, because `Start_PB` itself did not change.

---

### Worked Example 1: Part Counting

**Requirement:** Count each part that passes a photoeye, regardless of how long the photoeye stays blocked.

| Tag | Type | Description |
| --- | --- | --- |
| `Part_Sensor` | Input | 1 = part blocking the beam |
| `Part_Pulse` | Internal | One-scan pulse per part |
| `Parts_Count` | Integer | Running total |
| `Reset_Count_PB` | Input | Operator reset |

```plaintext
Rung 0:  Detect arrival of a part
|  Part_Sensor                                        Part_Pulse |
|---[P]--------------------------------------------------( )----|

Rung 1:  Increment once per part
|  Part_Pulse                                                    |
|---[ ]----------------------[ ADD  Parts_Count + 1 -> Parts_Count ]--|

Rung 2:  Operator reset
|  Reset_Count_PB                                                |
|---[ ]----------------------[ MOV  0 -> Parts_Count ]---------------|
```

**Output**

`Parts_Count` increases by exactly 1 per part. If the reset rung and the increment rung are TRUE in the same scan, the rung executed later in the scan determines the final value.

Counter instructions such as IEC `CTU` and Rockwell `CTU` already respond to a transition of their count-up input or rung condition, so adding another one-shot in front of them is typically unnecessary. Confirm each platform's counting behavior in its instruction reference.

---

### Worked Example 2: Pushbutton Toggle

**Requirement:** Each press of a pushbutton flips a light between ON and OFF.

```plaintext
Rung 0:  One-shot of the button
|  Toggle_PB                                          PB_Pulse |
|---[P]--------------------------------------------------( )----|

Rung 1:  Flip the state (exclusive-OR using the coil's own bit)
|       PB_Pulse    Light_On                          Light_On  |
|---+----[ ]---------[/]-----+----------------------------( )----|
|   |                        |                                  |
|   |   Light_On    PB_Pulse |                                  |
|   +----[ ]---------[/]-----+                                  |
```

$$Light_{n+1} = P \cdot \overline{Light_n} + Light_n \cdot \overline{P}$$

**Equivalent Structured Text**



```
IF PB_Pulse THEN
    Light_On := NOT Light_On;
END_IF;
```

**Scan trace**

| Scan | Toggle_PB | PB_Pulse | Light_On (after) | Explanation |
| --- | --- | --- | --- | --- |
| 1 | 0 | 0 | 0 | Idle |
| 2 | 1 | 1 | 1 | First press, light turns on |
| 3 | 1 | 0 | 1 | Button held, no new edge |
| 4 | 0 | 0 | 1 | Released |
| 5 | 1 | 1 | 0 | Second press, light turns off |

Without the one-shot, a button held for more than one scan would flip the light on every scan, so its final state would be unpredictable.

---

### Worked Example 3: Falling Edge as an "Event Finished" Trigger

**Requirement:** Log one event record each time an alarm condition clears.

| Tag | Description |
| --- | --- |
| `Alarm_Active` | 1 = alarm condition present |
| `Alarm_Cleared_Pulse` | One-scan pulse when the alarm clears |
| `Cleared_Events` | Integer count of cleared alarms |

```plaintext
Rung 0:
|  Alarm_Active                                  Alarm_Cleared_Pulse |
|---[N]--------------------------------------------------( )--------|

Rung 1:
|  Alarm_Cleared_Pulse                                              |
|---[ ]----------------------[ ADD  Cleared_Events + 1 -> Cleared_Events ]--|
```

Falling-edge pulses are also used for "end of cycle," "part has fully passed," and "operator released the button" logic.

---

### Worked Example 4: Edge on a Combined Condition

**Requirement:** Start a sequence once when the Start button is pressed while the machine is in Auto and healthy. Do not auto-start if the button was already held when the machine became ready.

```plaintext
|  Start_PB    Auto_Mode    Machine_OK                    Start_Pulse |
|---[P]---------[ ]-----------[ ]-----------------------------( )----|
```

Here the `[P]` contact is bit-based: only a press of `Start_PB` while `Auto_Mode` and `Machine_OK` are both TRUE produces a pulse. If a rung-based coil `(P)` were placed after all three contacts, a held Start button would also fire the pulse when `Auto_Mode` or `Machine_OK` turned TRUE. Choose the form that matches the required behavior.

---

### Worked Example 5: Change Detection and Analog Thresholds

Edge detection applies to any Boolean, including comparison results.



```
Over_Limit      := Temperature > 80.0;
Over_Rise       := Over_Limit AND NOT Over_Limit_prev;
Over_Limit_prev := Over_Limit;
```

For non-Boolean values, a "changed" pulse compares the value with a stored copy:



```
Value_Changed := (Setpoint <> Setpoint_prev);
Setpoint_prev := Setpoint;
```

A noisy analog signal near a threshold can produce repeated rising and falling edges. Add a **deadband (hysteresis)**, a different turn-on and turn-off threshold, or a short on-delay before the edge detector.

---

### Pulse Visibility and Rung Order

The pulse bit is written when the edge rung executes, and it keeps that value until the edge rung executes again in the next scan.

| Consumer Location | What It Sees |
| --- | --- |
| Rung **after** the edge rung | The new pulse, in the **same** scan |
| Rung **before** the edge rung | The previous scan's value, so it sees the pulse **one scan later** |
| Code in a **faster** task | May read the pulse bit in several executions |
| Code in a **slower** task | May miss the pulse entirely |
| HMI or communications polling | May miss the pulse unless polling is faster than the scan |

**Key Points**

- Place edge rungs before the logic that uses their pulses to keep response consistent.
- Do not share a one-scan pulse across tasks that run at different rates. Use a **latched request bit** with an explicit acknowledge that the consumer resets.
- For HMI-originated commands, handle the one-shot on the PLC side and use a latched request with handshake.

```plaintext
|  Pulse_From_Task_A                                 Request_Latched |
|---[ ]--------------------------------------------------(S)--------|

|  Ack_From_Task_B                                   Request_Latched |
|---[ ]--------------------------------------------------(R)--------|
```

---

### Detection Limits

An edge can only be detected if the signal holds its new state across at least one input sample. The minimum reliable pulse width and the maximum edge frequency depend on scan time and input filtering.

$$t_{pulse,min} \gtrsim \max(T_{filter},\; T_{scan})$$



$$f_{max} \approx \frac{1}{2\,T_{scan}}$$

Both are approximate and ideal-case values. Practical systems need margin, such as a pulse width of at least twice the scan time, because modules, filters, and network updates add delay.

| Scan Time | Input Filter | Approx. Minimum Pulse Width (without margin) | Ideal Maximum Edge Cycle Rate |
| --- | --- | --- | --- |
| 10 ms | 8 ms | 10 ms | about 50 Hz |
| 5 ms | 10 ms | 10 ms (filter-limited) | about 100 Hz (filter limits real rate) |
| 2 ms | 1 ms | 2 ms | about 250 Hz |

For fast signals (encoders, high-speed product detection), use **hardware high-speed counters**, **interrupt tasks**, or **immediate-input** features instead of ordinary scan-based edge detection. Their availability varies by platform and module.

---

### Startup, Mode Changes, and Skipped Code

| Situation | Risk | Mitigation |
| --- | --- | --- |
| First scan after power-up or Stop → Run | The stored previous state may be 0 while the input is already 1, which produces a false rising edge on scan 1 | Test the platform's first-scan behavior. If needed, gate pulses with a "not first scan" bit or pre-load the storage bit [behavior varies by platform] |
| Program download | Storage bits may be reinitialized | Clear or initialize edge-dependent actions on the first scan |
| Edge rung inside a jumped-over or uncalled routine | The storage bit is not updated, so the next execution compares against stale history | Run edge detection in code that executes every scan |
| Master-control zone FALSE | Behavior depends on platform | Place edge rungs outside zones that can be disabled |
| Forcing an input on or off | Force changes create real edges | Remove forces and clear dependent state before returning to normal operation |
| Online rung edits | Storage bit behavior may change on re-compile | Verify edge behavior after online edits |

---

### Design Best Practices

- **Use one edge instruction per storage bit.** Sharing a storage bit between two instructions corrupts both.
- **Detect an edge once, then reuse the pulse bit** in multiple rungs instead of repeating one-shots on the same signal.
- **Keep edge rungs in code that executes every scan**, not inside conditional sections.
- **Place edge rungs ahead of the logic that consumes them** for same-scan response.
- **Pick rung-based or bit-based edge detection deliberately**, based on whether the combined condition or the individual signal should trigger.
- **Debounce mechanical contacts** with the input filter or a short on-delay timer when contact bounce causes extra edges.
- **Use edges to trigger actions, and levels to hold states.** A pulse should start an action. A latched bit or sequence step should sustain it.
- **Initialize edge-related bits at startup** so the first scan cannot trigger an unintended action.
- **Name pulse bits clearly**, such as `Part_Arrived_Pulse`, and comment that they last one scan.
- **Do not use edge detection as the only means of stopping equipment for personnel protection.** Emergency stops and safety functions require certified, hard-wired safety devices or safety-rated controllers that comply with applicable standards.

---

### Common Mistakes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Counter increments many times per event | No edge detection on the counting rung | Add a rising-edge pulse in front of the action |
| Pulse never fires | Storage bit shared with another instruction, or the instruction is not executing | Give each edge instruction a unique storage bit and check that its rung executes |
| Pulse fires on download or Run entry | Previous-state memory was 0 while the signal was already 1 | Gate with a first-scan bit or follow the platform's initialization guidance |
| Event is occasionally missed | Pulse shorter than scan plus filter time | Use a longer pulse, high-speed input, or an interrupt task |
| Consumer in another task misses the pulse | One-scan pulse read by a slower task | Use a latched request with handshake |
| Pulse seems delayed by one scan | Consumer rung placed before the edge rung | Move the edge rung earlier |
| Both pulses always FALSE (in ST or custom logic) | Previous state updated before the pulse calculation | Update `X_prev` last |
| Edge triggers repeatedly on a noisy signal | Contact bounce or analog noise | Add debounce, deadband, or hysteresis |
| Edge triggers when a force is removed | Force changed the bit state | Clear forces and re-verify state before resuming |
| Toggle behaves erratically | Multiple rungs reading and writing the toggled bit in one scan | Use a single-rung exclusive-OR form |

**Online troubleshooting method**

1. Monitor the source signal and confirm it actually changes state while the program is in RUN mode.
2. Monitor the pulse bit. Because it lasts one scan, it may be hard to see, so use a latch or a counter on the pulse to prove that it fired.
3. Check the storage bit for a unique address and for any other instruction that writes it.
4. Confirm that the edge rung executes every scan (not jumped, not in an uncalled routine, task enabled).
5. Compare pulse width requirements against the scan time and input filter settings.
6. Check cross-references for every reader and writer of the pulse bit.

---

### Practice Exercises

1. Write the Boolean expressions for a rising-edge and a falling-edge pulse using a signal $X$ and its previous state $X_{prev}$, then convert them to Structured Text.
2. A sensor stays ON for 150 ms, and the PLC scan time is 5 ms. How many times does a level-triggered `ADD 1` rung increment a counter per detection? How many with a rising-edge pulse?
3. Draw a timing diagram for ten scans of a signal that is 0, 1, 1, 0, 0, 1, 0, 1, 1, 0. Mark the scans where the rising and falling pulses are TRUE.
4. Explain why a rung-based edge on `Start_PB AND Auto_Mode` behaves differently from a bit-based edge on `Start_PB` when the button is held while `Auto_Mode` turns TRUE.
5. Design a rung that logs one event when a motor stops (falling edge of `Motor_Run`) and adds the run time to a total using a move or add instruction.
6. An edge-triggered action works on the bench but fires once unexpectedly when the controller enters Run mode. Describe two possible causes and two mitigations.
7. A one-scan pulse produced in a fast task must trigger an action in a slower task. Describe a design that does not miss events.

**Exercise answer outlines**

- Exercise 1: $P = X \cdot \overline{X_{prev}}$ and $F = \overline{X} \cdot X_{prev}$. In ST, `Rising := X AND NOT X_prev; Falling := NOT X AND X_prev; X_prev := X;`
- Exercise 2: The sensor is ON for $150 / 5 = 30$ scans, so a level-triggered add runs about 30 times and an edge-triggered add runs once.
- Exercise 3: Rising pulses occur in scans 2, 6, and 8, and falling pulses occur in scans 4, 7, and 10.

---

**Conclusion**

Rising and falling edge detection converts sustained signal levels into single-scan pulses by comparing a signal's current state with its stored state from the previous scan. These pulses make it possible to count events, toggle states, trigger sequences, and log completions exactly once per transition. Reliable use depends on a unique storage bit per instruction, edge logic that executes every scan, awareness of rung order and task timing, attention to first-scan behavior, and enough pulse width relative to the scan time and input filter. For very fast signals, hardware counters or interrupt tasks replace scan-based detection, and safety functions always belong in certified hard-wired or safety-rated hardware.

**Related Topics**

- Output coils: standard, negated, set, reset, and edge-triggered
- Latch, unlatch, set, and reset coils
- `R_TRIG` and `F_TRIG` function blocks
- Counters (`CTU`, `CTD`, `CTUD`) and their built-in edge behavior
- Timers used for debouncing and pulse stretching
- Input filtering and high-speed inputs
- Interrupt tasks and event-driven programming
- First-scan and startup initialization
- Handshaking between tasks, HMI, and communications
- Sequence and state-machine design in ladder logic