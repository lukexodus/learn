## Converting Written Descriptions into Ladder Logic


### Overview

Most PLC programs begin as prose: a control narrative, a functional specification, a verbal request from an operator, or a paragraph on a drawing. **Converting a written description into ladder logic** is the disciplined process of reading that prose, removing ambiguity, identifying the inputs, outputs, states, and timing it implies, and translating each requirement into rungs that can be tested against the original text.

The skill is less about knowing instructions and more about **analysis**: finding the hidden conditions, deciding what must be remembered between scans, and deciding what happens when something goes wrong. Natural language is full of implied behavior ("the pump runs until the tank is full") that must be made explicit before the controller can execute it.

This reference covers:

- A repeatable step-by-step translation method.
- A vocabulary mapping from English phrases to ladder constructs.
- Extracting I/O, states, and timing from a narrative.
- Resolving ambiguity and writing a clarified requirement list.
- Choosing between combinational logic, seal-in/latch memory, timers, counters, and state machines.
- Fully worked examples from simple to multi-step.
- Traceability, testing, and verification against the original text.
- Common translation errors and a review checklist.

**Key Points**

- Never start by drawing rungs. Start by **decomposing the text** into atomic, testable requirements, each with a condition, an action, and a defined failure behavior.
- Every verb in the narrative maps to an **action** (an output, a timer, a counter, a state change). Every conditional word ("if", "when", "while", "until", "after", "unless", "only") maps to a **condition** with specific scan behavior.
- Distinguish **level** conditions (true for as long as something holds) from **event** conditions (something *happens*). Events need one-shot edge detection, and levels use ordinary contacts.
- Distinguish **momentary** signals from things that must be **remembered**. Whatever the text says "stays on", "continues", or "remains" until some later event requires memory (a seal-in or a latch).
- Written descriptions almost always omit **fault, stop, startup, and power-loss** behavior. The programmer must find and resolve these gaps with the author of the specification rather than invent them silently.
- Translate into a layered structure (inputs, permissives, commands, faults, outputs) and keep one coil per bit, so the result is testable.
- Keep a **traceability table** that links each sentence of the original text to the rung(s) that implement it.
- Behavior details (edge instruction semantics, timer bit names, scan order effects) vary by platform. Verify them against your controller's documentation.
- Standard ladder logic is not a safety function. Requirements involving emergency stops, guards, or hazard protection should be implemented with safety-rated hardware or a safety controller per the applicable standards and the site's risk assessment.

### Prerequisite Refreshers

- **Scan cycle:** The PLC repeatedly reads inputs into an image, executes rungs top to bottom and left to right, then writes outputs. Contacts read the value a bit holds at the moment their rung is evaluated.
- **Seal-in (latching) circuit:** A rung in which an output's own contact is in parallel with the start condition so the output holds ON after the start condition is released.
- **One-shot (rising-edge) instruction:** A contact-like instruction (`ONS`, `OSR`, `R_TRIG`, `PLS`, `DIFU`) that passes power for exactly one scan when its input goes from false to true.
- **TON / TOF:** On-delay and off-delay timers. A `TON` times while its rung is true and sets its done bit after the preset elapses. A `TOF` keeps its output true for the preset time after its rung goes false.
- **State machine (sequencer):** A structure in which an integer or set of bits records the current step, with defined transitions between steps.

### Notation Used

```text
--[ X ]--          Normally open contact (XIC, examine if closed)
--[/X ]--          Normally closed contact (XIO, examine if open)
--( Y )--          Output coil (OTE)
--(L Y)--          Latch coil (OTL, set)
--(U Y)--          Unlatch coil (OTU, reset)
--[ONS M]--        One-shot rising edge with storage bit M
--( TON T PRE=t )--  On-delay timer
--( CTU C PRE=n )--  Up counter
--( RES X )--      Reset instruction
--( MOV v D )--    Move value v to destination D
--[ EQU A B ]--    Compare A = B (also NEQ, GEQ, LEQ)
```

### The Translation Process

The method below works for a single sentence or an entire control narrative.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 250" width="780" height="250" role="img" aria-label="Translation workflow (svg_diagram)">
<title>Translation Workflow (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-family="monospace" font-size="15" fill="currentColor">Translation Workflow (svg_diagram)</text>
<g fill="none" stroke="currentColor" stroke-width="2">
<rect x="10" y="50" width="110" height="70" rx="6" />
<rect x="140" y="50" width="110" height="70" rx="6" />
<rect x="270" y="50" width="110" height="70" rx="6" />
<rect x="400" y="50" width="110" height="70" rx="6" />
<rect x="530" y="50" width="110" height="70" rx="6" />
<rect x="660" y="50" width="110" height="70" rx="6" />
<rect x="270" y="160" width="240" height="60" rx="6" />
</g>
<g stroke="currentColor" stroke-width="2" fill="none" marker-end="url(#arw)">
<line x1="120" y1="85" x2="138" y2="85" />
<line x1="250" y1="85" x2="268" y2="85" />
<line x1="380" y1="85" x2="398" y2="85" />
<line x1="510" y1="85" x2="528" y2="85" />
<line x1="640" y1="85" x2="658" y2="85" />
<path d="M 715 120 L 715 190 L 512 190" />
<path d="M 270 190 L 65 190 L 65 122" />
</g>
<g font-family="monospace" font-size="11" fill="currentColor" text-anchor="middle">
<text x="65" y="80" font-weight="bold">1. Read</text>
<text x="65" y="97">underline verbs</text>
<text x="65" y="110">and conditions</text>
<text x="195" y="80" font-weight="bold">2. List I/O</text>
<text x="195" y="97">inputs, outputs,</text>
<text x="195" y="110">internal bits</text>
<text x="325" y="80" font-weight="bold">3. Clarify</text>
<text x="325" y="97">ambiguity, gaps,</text>
<text x="325" y="110">failure modes</text>
<text x="455" y="80" font-weight="bold">4. Classify</text>
<text x="455" y="97">level, event,</text>
<text x="455" y="110">memory, time</text>
<text x="585" y="80" font-weight="bold">5. Draft</text>
<text x="585" y="97">layered rungs,</text>
<text x="585" y="110">one coil per bit</text>
<text x="715" y="80" font-weight="bold">6. Verify</text>
<text x="715" y="97">trace each line</text>
<text x="715" y="110">to a test</text>
<text x="390" y="195" font-weight="bold">Iterate: gaps found in testing return to step 1 or 3</text>
</g>
</svg>

#### Step 1: Read and Mark Up the Text

Read the entire description once without writing logic. Then mark:

- **Nouns:** devices and signals (pump, switch, tank, door).
- **Verbs:** actions (start, stop, open, count, alarm).
- **Conditionals:** `if`, `when`, `while`, `until`, `unless`, `only if`, `after`, `before`, `then`.
- **Quantities and times:** `5 seconds`, `three parts`, `above 80 percent`.
- **Sequence words:** `first`, `next`, `then`, `finally`, `once complete`.
- **Memory words:** `remains`, `stays`, `continues`, `until reset`, `latched`.
- **Failure words:** `fault`, `trip`, `if it fails`, `emergency`, `manual`.

#### Step 2: Build the I/O and Internal Bit List

From the marked-up text, list every **input** (what the controller senses), every **output** (what it drives), and every **internal bit** (memory the logic needs).

| Category | Example | Notes |
| --- | --- | --- |
| Discrete input | `Start_PB`, `Stop_PB`, `Level_High_Sw` | Record wiring state (NC or NO) and polarity |
| Analog input | `Tank_Lvl_Raw` | Record range and engineering units |
| Discrete output | `Pump_Contactor`, `Alarm_Horn` | One coil per output |
| Command bit | `Pump_Run_Cmd` | Logic's request, separate from the physical output |
| Permissive bit | `Pump_Permit` | Collected allowing conditions |
| Timer / counter | `Fill_Tmr`, `Part_Cnt` | Record preset and basis |
| State / step | `State` | Integer step register for sequences |
| Fault / alarm bit | `Fault_NoFB` | Latched or qualified conditions |

#### Step 3: Identify Ambiguities and Gaps

Natural language hides decisions. For every sentence, ask the following questions and record the answers in a **clarified requirements list**.

| Question | Why it matters |
| --- | --- |
| What is the **starting state** at power-up? | Determines initialization and retentivity |
| What **stops** this action, and what takes priority if start and stop occur together? | Determines dominance |
| Is the trigger a **level** or an **event**? | Determines whether a one-shot is needed |
| What if the **sensor fails** or reads nonsense? | Determines fault handling and safe state |
| What if the **action never completes** (valve sticks)? | Determines timeouts |
| Does the action **restart automatically** after a fault or power loss? | Determines restart inhibit |
| What are the **exact numbers** (times, levels, counts, deadband)? | Determines presets and setpoints |
| Which device is the **authority** when manual and automatic conflict? | Determines mode logic |
| What does **"stop"** mean (immediate, controlled ramp, run-on)? | Determines timer and sequence behavior |
| What should the **operator see** (lamps, messages, alarms)? | Determines annunciation logic |

Where the author of the text is available, ask them. Where they are not, record the assumption explicitly and flag it for review. Silent assumptions are a leading cause of commissioning surprises.

#### Step 4: Classify Each Requirement

Classify every requirement into one of the following categories. The category selects the ladder construct.

| Category | Textual clue | Ladder construct |
| --- | --- | --- |
| Pure combinational | "when A and B", "if A or B" while true | Series and parallel contacts into a coil |
| Momentary to sustained (memory) | "stays on until", "remains running" | Seal-in or set/reset |
| One-time event | "each time", "when pressed", "on arrival" | One-shot edge pulse |
| Delay | "after 5 seconds", "wait", "allow time to" | `TON` |
| Hold after removal | "continues for 30 s after" | `TOF` or timer-based run-on |
| Fixed-length pulse | "for 2 seconds" | `TP` or latch plus `TON` |
| Counting | "after 12 items", "every third" | `CTU`, `CTD`, modulo count |
| Comparison | "above 80 percent", "below 20 psi" | `GEQ`, `LEQ`, hysteresis |
| Ordered steps | "first... then... finally" | State machine |
| Alternation | "alternate between", "take turns" | Toggle or index rotation |
| Mode selection | "manual", "auto", "local", "remote" | Mode bits, combined command |
| Abnormal handling | "if", "fault", "alarm" | Latched fault, alarm logic |

#### Step 5: Draft in Layers

Write the ladder in the order the data flows:

1. **Input conditioning:** debounce, edge pulses, scaling, quality checks.
2. **Permissives and interlocks:** all conditions that must be true to allow an action.
3. **Control patterns:** seal-ins, timers, counters, sequencers.
4. **Faults and alarms:** latch, acknowledge, reset.
5. **Output mapping:** one rung per physical output, placed last.

This ordering makes producers precede consumers (avoiding one-scan lag) and enforces one coil per bit.

#### Step 6: Verify Against the Text

For each sentence, write at least one test case with an expected result, then execute it by simulation, forcing, or a hand-drawn scan table. Record the result in a traceability table (shown later).

### Phrase-to-Ladder Vocabulary

The table below maps common phrases to the constructs they usually require. Treat it as a starting point and confirm with the clarified requirements.

| Phrase in the text | Typical meaning | Ladder translation |
| --- | --- | --- |
| "A **and** B" | Both required | Contacts in **series** |
| "A **or** B" | Either sufficient | Contacts in **parallel** |
| "**not** A" / "when A is off" | Inverse condition | Normally closed contact `[/A]` |
| "**unless** A" | Blocked by A | Series `[/A]` |
| "**only if** A" | A required | Series `[ A ]` |
| "**while** A" | Level condition | Contact `[ A ]` directly feeding the action |
| "**when** A **occurs**" / "each time A" | Event | One-shot on A |
| "**until** B" | Remembered, ended by B | Seal-in with `[/B]`, or set with B as reset |
| "**stays on**" / "remains" | Memory | Seal-in or `OTL` |
| "**after** t seconds" | Delay from a condition | `TON` with preset t |
| "**for** t seconds" | Fixed duration | `TP`, or latch plus `TON` that clears it |
| "**continues** for t after A stops" | Off-delay | `TOF` |
| "**every** n-th" | Modulo count | Counter with preset n, self-reset |
| "**at least**" / "**no less than**" | Greater-or-equal | `GEQ` |
| "**more than**" | Strictly greater | `GRT` |
| "**at most**" / "**no more than**" | Less-or-equal | `LEQ` |
| "**between** x and y" | Range | `GEQ x` series `LEQ y`, or limit test |
| "**first**... **then**..." | Sequence | State machine steps |
| "**simultaneously**" | Same scan | Same state or same rung conditions |
| "**alternately**" | Take turns | Toggle or index rotation |
| "**reset**" | Clear memory | `OTU`, `RES`, or reset condition in seal-in |
| "**if it fails to**... **within** t" | Timeout | `TON` on step active AND NOT done, then fault |
| "**manual override**" | Operator authority | Mode logic with defined priority |
| "**emergency stop**" | Hazard response | Hardwired or safety-rated function, monitored by PLC |

#### Word-Level Pitfalls

| Phrase | Ambiguity | Resolve by asking |
| --- | --- | --- |
| "until the tank is full" | Which sensor, and does it re-trigger when level drops? | Define start and stop levels (hysteresis) |
| "when the button is pressed" | Edge (once) or level (while held)? | Define pulse versus momentary behavior |
| "after the door closes" | Start timing at closure or at latch confirmation? | Name the exact signal |
| "stop the motor" | Immediate, coast, or controlled ramp? | Define stop type |
| "alarm" | Horn only, lamp, latched, acknowledgeable? | Define annunciation and reset |
| "a few seconds" | No number | Obtain a specific preset and its basis |
| "normally" | Which state is normal for NC/NO? | Record wiring state |
| "both" | Same time, or either order? | Define sequence or window |

### Boolean Translation Basics

Any combinational requirement can be written as a Boolean expression and then mapped to ladder.

$$Out = (A \lor B) \land C \land \lnot D$$

```text
     +--[ A ]--+
 ----+         +--[ C ]--[/D ]--( Out )--
     +--[ B ]--+
```

A seal-in is the same expression with the output fed back:

$$Run_{n+1} = (Start \lor Run_n) \land Stop\_OK$$

For multiple outputs sharing conditions, compute the shared condition once into an intermediate bit and reuse it, instead of repeating long rungs.

### Worked Example 1: Simple Start/Stop

**Written description**

> "The conveyor motor starts when the operator presses the green button and keeps running until the operator presses the red button. The motor must not run if the overload has tripped. The green lamp shows when the motor is running."

**Step 1 and 2: marked-up I/O**

| Name | Type | Notes |
| --- | --- | --- |
| `Start_PB` | Input | Green button, normally open |
| `Stop_PB_OK` | Input | Red button, wired normally closed (true = not pressed) |
| `OL_OK` | Input | Overload contact, true = healthy |
| `Conv_Run_Cmd` | Internal | Run command |
| `Conv_Contactor` | Output | Motor starter coil |
| `Run_Lamp` | Output | Green lamp |

**Step 3: clarified requirements**

| ID | Requirement |
| --- | --- |
| R1 | Pressing `Start_PB` starts the motor if no stop and no overload. |
| R2 | The motor remains running after Start is released (memory). |
| R3 | Pressing Stop or an overload trip stops the motor. |
| R4 | Stop dominates if Start and Stop are pressed together. |
| R5 | After an overload trip clears, the motor does **not** restart without a new Start. |
| R6 | The lamp follows the run command. |
| Assumption | Power loss leaves the motor off, and it restarts only from a new Start. |

**Step 5: ladder**

```text
 Rung 1 - Run command (seal-in, stop-dominant)    [R1, R2, R3, R4, R5]

     +--[ Start_PB ]----+
 ----+                  +--[ Stop_PB_OK ]--[ OL_OK ]--( Conv_Run_Cmd )--
     +--[ Conv_Run_Cmd ]+

 Rung 2 - Output mapping

 --[ Conv_Run_Cmd ]------------------------------------( Conv_Contactor )--

 Rung 3 - Lamp                                     [R6]

 --[ Conv_Run_Cmd ]------------------------------------( Run_Lamp )--
```

**Output (verification trace)**

| Test | Start_PB | Stop_PB_OK | OL_OK | Conv_Run_Cmd | Requirement checked |
| --- | --- | --- | --- | --- | --- |
| 1 | 0 | 1 | 1 | 0 | Idle |
| 2 | 1 | 1 | 1 | 1 | R1 |
| 3 | 0 | 1 | 1 | 1 | R2 (sealed) |
| 4 | 0 | 0 | 1 | 0 | R3 (stop) |
| 5 | 1 | 0 | 1 | 0 | R4 (stop dominant) |
| 6 | 0 | 1 | 0 | 0 | R3 (overload) |
| 7 | 0 | 1 | 1 | 0 | R5 (no auto restart) |

### Worked Example 2: Conditions, Time, and Fault

**Written description**

> "When the tank level is low, the fill valve opens and stays open until the tank is full. If the tank is not full within 2 minutes of the valve opening, close the valve and sound the horn. The horn stays on until the operator presses acknowledge. The fill cannot restart until the operator presses reset."

**Step 2: I/O**

| Name | Type | Notes |
| --- | --- | --- |
| `Level_Low_Sw` | Input | True when level is at or below low point |
| `Level_High_Sw` | Input | True when level reaches full point |
| `Ack_PB` | Input | Acknowledge pushbutton |
| `Reset_PB` | Input | Reset pushbutton |
| `Fill_Req` | Internal | Fill request with hysteresis |
| `Fill_Tmr` | Timer | 120 s timeout |
| `Fault_FillTO` | Internal | Latched fill-timeout fault |
| `Horn_Unack` | Internal | Horn active until acknowledged |
| `Fill_Valve` | Output | Fill valve solenoid |
| `Horn` | Output | Horn |

**Step 3: clarified requirements**

| ID | Requirement |
| --- | --- |
| R1 | Level low starts a fill request. |
| R2 | The request holds (memory) until the level high switch is true (hysteresis, preventing rapid cycling). |
| R3 | The valve is open while the request is active and no fault is latched. |
| R4 | If the request has been active for 120 s without reaching full, latch a fill-timeout fault. |
| R5 | The fault closes the valve and starts the horn. |
| R6 | Acknowledge silences the horn but does not clear the fault. |
| R7 | Reset clears the fault only if the cause has cleared (not still timing out). |
| R8 | The fault inhibits further fills until reset. |
| Assumption | Reset requires a fresh press (one-shot), so a held button cannot mask a recurring fault. |

**Step 5: ladder**

```text
 Rung 1 - Edge pulses for operator buttons (input layer)

 --[ Ack_PB ]--[ONS ONS_Ack]----------------------------( Ack_Pulse )--
 --[ Reset_PB ]--[ONS ONS_Rst]--------------------------( Reset_Pulse )--

 Rung 2 - Fill request with hysteresis (seal-in)          [R1, R2]

     +--[ Level_Low_Sw ]--+
 ----+                    +--[/Level_High_Sw ]--( Fill_Req )--
     +--[ Fill_Req ]------+

 Rung 3 - Fill timeout timer                              [R4]

 --[ Fill_Req ]--[/Level_High_Sw ]----------------------( TON Fill_Tmr  PRE=120s )--

 Rung 4 - Latch the fault                                 [R4]

 --[ Fill_Tmr.DN ]--------------------------------------(L Fault_FillTO )--

 Rung 5 - Reset only on a fresh pulse and cause cleared   [R7]

 --[ Reset_Pulse ]--[/Fill_Tmr.DN ]---------------------(U Fault_FillTO )--

 Rung 6 - Horn request set on fault, cleared on acknowledge   [R5, R6]

 --[ Fault_FillTO ]--[ONS ONS_Horn]---------------------(L Horn_Unack )--
 --[ Ack_Pulse ]----------------------------------------(U Horn_Unack )--

 Rung 7 - Output mapping: valve (fault inhibits fill)     [R3, R5, R8]

 --[ Fill_Req ]--[/Fault_FillTO ]-----------------------( Fill_Valve )--

 Rung 8 - Output mapping: horn

 --[ Horn_Unack ]--------------------------------------( Horn )--
```

**Design notes:**

- The timer (Rung 3) and its done bit reset when the level high switch becomes true or the request drops, so a normal fill cannot trip the timeout.
- Rung 5 requires `/Fill_Tmr.DN`. Because `Fault_FillTO` closes the valve but `Fill_Req` is still true, the timer remains done until the request ends or the level high switch reads true. [Inference] In practice the specification should state how the operator clears the cause (for example, by checking the supply and the level switch). One option is to also unseal `Fill_Req` when the fault latches, so the timer resets and the fault can be cleared. This choice should be confirmed with the specification's author.
- `Horn_Unack` is set once on the rising edge of the fault (using a one-shot), so acknowledging silences the horn even though the fault remains latched.
- The valve rung contains `/Fault_FillTO`, so restart is inhibited until reset (R8).

**Output (scenario trace)**

| Time | Event | Fill_Req | Fill_Tmr.DN | Fault_FillTO | Fill_Valve | Horn |
| --- | --- | --- | --- | --- | --- | --- |
| 0 s | Level low | 1 | 0 | 0 | 1 | 0 |
| 60 s | Still filling | 1 | 0 | 0 | 1 | 0 |
| 120 s | Not full, timer done | 1 | 1 | 1 | 0 | 1 |
| 125 s | Operator acknowledges | 1 | 1 | 1 | 0 | 0 |
| later | Cause fixed, level high reached, reset pressed | 0 | 0 | 0 | 0 | 0 |

### Worked Example 3: A Multi-Step Sequence

**Written description**

> "To start a batch, the operator presses Start when the tank is empty and the lid is closed. The inlet valve opens until the tank is full. Then the mixer runs for 30 seconds. After mixing, the drain valve opens until the tank is empty. Then the cycle ends and the system waits for the next Start. If any step takes too long or the lid opens during the cycle, stop everything and alarm until reset."

**Recognizing a sequence.** The words *first, then, after, until, then the cycle ends* describe ordered steps with outputs that depend on the step. This pattern suits a **state machine** rather than a chain of unrelated seal-ins.

**State table**

| State | Name | Entry | Actions | Exit | Timeout |
| --- | --- | --- | --- | --- | --- |
| 0 | Idle | Reset, or cycle complete | All off | Start pulse AND empty AND lid closed | n/a |
| 10 | Fill | From Idle | Inlet valve open | Tank full | 120 s |
| 20 | Mix | Tank full | Mixer on, mix timer | Timer done (30 s) | 45 s |
| 30 | Drain | Mix complete | Drain valve open | Tank empty | 120 s |
| 99 | Fault | Any fault or lid open | All off, alarm | Reset AND cause cleared | n/a |

**State diagram**

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Fill : Start pulse and Empty and Lid_Closed
    Fill --> Mix : Tank_Full
    Mix --> Drain : Mix_Tmr_Done
    Drain --> Idle : Tank_Empty
    Fill --> Fault : Timeout or Lid_Open
    Mix --> Fault : Timeout or Lid_Open
    Drain --> Fault : Timeout or Lid_Open
    Fault --> Idle : Reset pulse and Cause_Cleared
```

**Ladder (integer-state implementation)**

```text
 --- Section 1: Input conditioning ---

 Rung 1
 --[ Start_PB ]--[ONS ONS_Start]---------------------------( Start_Pulse )--
 --[ Reset_PB ]--[ONS ONS_Reset]---------------------------( Reset_Pulse )--

 --- Section 2: Fault detection (any active step) ---

 Rung 2 - Step timeout timer (resets whenever State changes)
 --[ NEQ State 0 ]--[ NEQ State 99 ]-----------------------( TON Step_Tmr  PRE=120s )--

 Rung 3 - Fault condition
     +--[ Step_Tmr.DN ]---------------------------+
 ----+                                            +--( Fault_Cond )--
     +--[/Lid_Closed ]--[ NEQ State 0 ]-----------+

 --- Section 3: Transitions (highest state first to avoid cascading) ---

 Rung 4 - Fault reset
 --[ EQU State 99 ]--[ Reset_Pulse ]--[/Fault_Cond ]------( MOV 0 State )--

 Rung 5 - Drain to Idle
 --[ EQU State 30 ]--[ Tank_Empty ]-------------------------( MOV 0 State )--

 Rung 6 - Mix to Drain
 --[ EQU State 20 ]--[ Mix_Tmr.DN ]-------------------------( MOV 30 State )--

 Rung 7 - Fill to Mix
 --[ EQU State 10 ]--[ Tank_Full ]--------------------------( MOV 20 State )--

 Rung 8 - Idle to Fill
 --[ EQU State 0 ]--[ Start_Pulse ]--[ Tank_Empty ]--[ Lid_Closed ]--( MOV 10 State )--

 Rung 9 - Any active step to Fault (placed last, so fault wins in the scan)
 --[ Fault_Cond ]--[ NEQ State 99 ]-------------------------( MOV 99 State )--

 --- Section 4: Actions (outputs depend only on State) ---

 Rung 10 --[ EQU State 10 ]---------------------------------( Inlet_Valve )--
 Rung 11 --[ EQU State 20 ]---------------------------------( Mixer )--
 Rung 12 --[ EQU State 20 ]---------------------------------( TON Mix_Tmr  PRE=30s )--
 Rung 13 --[ EQU State 30 ]---------------------------------( Drain_Valve )--
 Rung 14 --[ EQU State 99 ]---------------------------------( Alarm_Horn )--
```

**Design notes:**

- Transitions are placed from the highest state number to the lowest, so a single scan can advance the state only once, even if several exit conditions are already true. The fault transition is last so a fault overrides an ordinary transition in the same scan.
- `Step_Tmr` resets whenever its rung goes false. Because the state changes between steps, the rung should be conditioned so the timer restarts at each step. [Inference] On many platforms the timer does not restart when `State` changes from one non-zero value to another, because the rung stays true throughout. Use one timer per step, or reset the timer on a state change using a one-shot on each transition, and verify the behavior on your platform.
- Outputs are driven only by the state, so a single state check controls each device and there is no possibility of two steps energizing one output.
- The Fault state turns every action off because no action rung is true in state 99.

**Output (cycle trace)**

| Event | State after | Active outputs |
| --- | --- | --- |
| Power up | 0 | none |
| Start pressed, tank empty, lid closed | 10 | Inlet_Valve |
| Tank_Full | 20 | Mixer, Mix_Tmr running |
| Mix_Tmr.DN after 30 s | 30 | Drain_Valve |
| Tank_Empty | 0 | none |
| Lid opens during Mix | 99 | Alarm_Horn |
| Lid closed, Reset pressed | 0 | none |

### Worked Example 4: Counting and Batching

**Written description**

> "Count boxes passing the photo-eye. When 12 boxes have passed, stop the infeed conveyor and turn on the 'batch ready' light until the operator presses Release. Then start counting again."

**Analysis:**

- "Count boxes passing" is an **event** (each box breaks the beam), so an edge pulse is needed.
- "When 12 boxes have passed" is a **counter preset**.
- "Stop the infeed" is an action that depends on the batch-complete condition.
- "Until the operator presses Release" is **memory** ended by an operator event.
- "Then start counting again" implies a **counter reset** upon release.

```text
 Rung 1 - Debounce and edge-detect the photo-eye

 --[ Eye_Blocked ]-------------------------------------( TON Eye_Deb  PRE=20ms )--
 --[ Eye_Deb.DN ]--[ONS ONS_Eye]-----------------------( Box_Pulse )--

 Rung 2 - Count boxes (counting disabled while batch is waiting)

 --[ Box_Pulse ]--[/Batch_Ready ]----------------------( CTU Box_Cnt  PRE=12 )--

 Rung 3 - Batch complete memory (latched until released)

 --[ Box_Cnt.DN ]--------------------------------------(L Batch_Ready )--

 Rung 4 - Release (fresh pulse) clears the batch flag and resets the count

 --[ Release_Pulse ]--[ Batch_Ready ]------------------(U Batch_Ready )--
 --[ Release_Pulse ]--[ Batch_Ready ]------------------( RES Box_Cnt )--

 Rung 5 - Infeed conveyor runs unless a batch is waiting

 --[ Infeed_Enable ]--[/Batch_Ready ]------------------( Infeed_Conv )--

 Rung 6 - Batch ready lamp

 --[ Batch_Ready ]-------------------------------------( Batch_Lamp )--
```

**Notes:** The text does not say what happens to boxes already on the conveyor when the infeed stops, so those boxes are likely to pass the eye during the wait. Rung 2 ignores them while `Batch_Ready` is true, but the specification must say whether they should be counted toward the next batch. This is the kind of omission that the clarification step exists to catch. Counter input edge-handling varies by platform, so confirm whether a separate one-shot is redundant.

### Worked Example 5: Alternating and Time-Based Behavior

**Written description**

> "Two pumps share the duty. Each time the tank demand ends, the other pump becomes the lead pump for the next demand. If the lead pump has a fault, the other pump runs instead."

**Analysis:** "Each time demand ends" is a **falling edge** event. "The other pump becomes the lead" is a **toggle**. "If the lead pump has a fault" is a **failover permissive**.

```text
 Rung 1 - Falling edge of demand (cycle complete)

 --[/Demand ]--[ONS ONS_DemEnd]------------------------( Demand_End )--

 Rung 2 - Toggle the lead flag (XOR feedback)

     +--[ Demand_End ]--[/Lead2 ]--+
|                             |
 ----+                             +---------------------( Lead2 )--
|                             |
     +--[/Demand_End ]--[ Lead2 ]--+

 Rung 3 - Pump 1 selected

            +--[/Lead2 ]--------+
 -----------+                   +--[/P1_Fault ]--------( P1_Sel )--
            +--[ P2_Fault ]-----+

 Rung 4 - Pump 2 selected

            +--[ Lead2 ]--------+
 -----------+                   +--[/P2_Fault ]--------( P2_Sel )--
            +--[ P1_Fault ]-----+

 Rung 5 - Pump commands

 --[ Demand ]--[ P1_Sel ]-------------------------------( P1_Run_Cmd )--
 --[ Demand ]--[ P2_Sel ]-------------------------------( P2_Run_Cmd )--
```

The Boolean selections are:

$$P1\_Sel = (\lnot Lead2 \lor P2\_Fault) \land \lnot P1\_Fault$$



$$P2\_Sel = (Lead2 \lor P1\_Fault) \land \lnot P2\_Fault$$

If both pumps fault, both selections go false and no pump runs. The text is silent on this case, so the programmer must ask for the required alarm and response.

### Handling Common Natural-Language Patterns

#### "Until" Statements

"Run until X" means the action starts on some trigger, is remembered, and ends on X.

```text
     +--[ Trigger ]--+
 ----+               +--[/X ]--( Action )--
     +--[ Action ]---+
```

Decide what happens if the trigger is still true when X occurs. In the rung above, the action cannot restart while `X` is true. If the trigger is a level that stays true, the action will restart as soon as `X` drops, which may or may not be desired. Using an edge pulse as the trigger removes this ambiguity.

#### "After" Statements

"Do B after A" is either a **delay** (fixed time after A begins), a **sequence** (B starts when A completes), or both. Ask whether the start of B depends on A's elapsed time or A's completion signal.

#### "While" Statements

"Do B while A" is a level relationship: B follows A with no memory. A direct rung is sufficient.

#### "Whenever" and "Each Time" Statements

These signal events. A level contact would repeat the action every scan, so use a one-shot (or a counter or latch triggered by it).

#### "If... then... otherwise" Statements

Express as two mutually exclusive rungs, or as a single rung and its complement.

```text
 Rung 1 --[ Cond ]---------------( Action_A )--
 Rung 2 --[/Cond ]---------------( Action_B )--
```

#### "Both... must" and "Either... may" Statements

"Both" maps to series contacts, "either" to parallel contacts. If the statement involves two events rather than two levels ("both buttons pressed"), clarify whether they must be pressed at the same time, within a time window, or in any order.

#### Two-Hand Controls and Safety Phrases

Text such as "both buttons must be pressed together to start the press" or "the guard must be closed" describes a protective function. These must be implemented with safety-rated hardware or a safety controller. The standard ladder logic may monitor the status, but should not be the only protection.

### Traceability Matrix

A traceability table links each sentence of the source text to the implementing rungs and the test that verifies it. It exposes untested statements and rungs with no justification.

| Req ID | Source text | Rung(s) | Test | Result |
| --- | --- | --- | --- | --- |
| R1 | "starts when the operator presses the green button" | 1 | T2 | Pass |
| R2 | "keeps running until the operator presses the red button" | 1 | T3, T4 | Pass |
| R3 | "must not run if the overload has tripped" | 1 | T6 | Pass |
| R5 | (clarified) "no restart after overload clears" | 1 | T7 | Pass |
| R6 | "green lamp shows when running" | 3 | T2 | Pass |

Rungs that cannot be linked to any requirement are either missing documentation or unneeded logic. Requirements with no rungs are gaps.

### Clarified Requirements Template

```text
REQ ID     : R<n>
SOURCE     : <quote or reference from the original text>
CONDITION  : <what must be true, level or event>
ACTION     : <what the system does>
MEMORY     : <what is remembered, and what clears it>
TIMING     : <delay, duration, or timeout, with units and basis>
FAILURE    : <what happens on sensor fault, timeout, or loss of power>
PRIORITY   : <what wins in a conflict>
STARTUP    : <initial state and restart behavior>
TEST       : <input sequence and expected result>
STATUS     : <confirmed with author, or assumption to review>
```

### Testing the Translation

1. **Write tests before or alongside the logic.** Each requirement gets at least one normal-case and one abnormal-case test.
2. **Trace by hand** with a scan table for any rung involving latches, one-shots, or timers.
3. **Simulate** the program with a PLC simulator or by forcing inputs, and observe outputs and internal bits.
4. **Test boundaries:** exactly at a setpoint, one count short of a preset, button pressed during a transition.
5. **Test simultaneous events:** start and stop together, set and reset together, two requests in one scan.
6. **Test abnormal behavior:** sensor failure, timeouts, power cycle, mode change while running.
7. **Read the result back to the author** in plain language and confirm that it matches the intent.

The timing of detection matters for short events. A signal must last longer than the scan time plus input filter time to be seen reliably:

$$t_{signal} > t_{scan} + t_{filter}$$

### Common Mistakes in Translation

| Mistake | Consequence | Remedy |
| --- | --- | --- |
| Drawing rungs before analyzing the text | Missing conditions, rework | Decompose first, then draft |
| Using a level where an event is needed | Action repeats every scan, or toggles wildly | Insert a one-shot |
| Forgetting memory for "stays on" or "until" | Output drops when the trigger is released | Seal-in or set/reset |
| Ignoring stop, fault, and power-up behavior | Unsafe or unpredictable startup | Add failure and initialization requirements |
| Silent assumptions about numbers or priorities | Surprises at commissioning | Record and confirm each assumption |
| Treating a sequence as unrelated seal-ins | Overlapping steps, hard to debug | Use a state machine |
| Two coils for one output | Last rung wins, behavior unpredictable | One coil per bit, combine conditions |
| Consumers placed above producers | One-scan lag and inconsistent behavior | Layered order, producers first |
| Hard-coded numbers with no basis | Cannot be validated or tuned | Name constants and record their source |
| No timeout on waiting steps | Sequence hangs silently | Add step timeouts and a fault state |
| Reset that clears an active fault | Recurring fault masked | Require cause cleared and a fresh pulse |
| Translating a safety statement into ordinary logic | Inadequate protection | Use safety-rated hardware or a safety controller |
| No traceability | Unverified or unjustified logic | Maintain a requirement-to-rung table |

### Review Checklist

1. Has every sentence of the source text been split into atomic requirements with IDs?
2. Is each input and output listed, including wiring polarity and units?
3. Has each requirement been classified as level, event, memory, time, count, or sequence?
4. Are power-up, stop, fault, timeout, and restart behaviors defined for each function?
5. Is priority defined where two conditions can conflict (start and stop, set and reset, manual and auto)?
6. Do all event-driven requirements use one-shots, each with a unique storage bit?
7. Is every "stays on" or "until" requirement backed by explicit memory with a defined reset?
8. Do all numeric values have a documented source and unit?
9. Is any multi-step behavior implemented as a state machine with timeouts and a fault state?
10. Does each output bit have exactly one writer, in the output layer?
11. Are rungs ordered so producers precede consumers?
12. Does every requirement have at least one test, and has the test been run?
13. Are assumptions flagged and confirmed with the specification's author?
14. Are safety-related statements implemented with safety-rated means, and is this documented?
15. Do rung comments cite the requirement IDs they implement?

### Practice Exercises

1. Convert this text to ladder logic using the full process: *"The ventilation fan turns on when the temperature switch closes and stays on for at least 5 minutes after the switch opens again."* List the clarified requirements, identify the timer type, and build the traceability table.
2. A specification says *"Press the button to open the door and press it again to close it."* Identify why the phrase needs an edge and a toggle, then write the rungs and a scan table for three presses.
3. Rewrite the sentence *"Sound the alarm if the pressure is too high for a while"* into a precise requirement by listing every missing number and decision, then convert it into ladder logic with hysteresis, a qualifying timer, and acknowledge logic.
4. Take Worked Example 3 and add the requirement that the mixer must show running feedback within 3 seconds of starting, or the batch faults. Extend the state table and the ladder.
5. Given the text *"Both operators must press their buttons within half a second of each other to start the press,"* explain why this should not be implemented in standard ladder alone, and describe what the PLC's role should be.
6. Build a phrase-to-ladder cheat sheet of your own for ten phrases that appear in your plant's specifications, including the questions you would ask the author for each.
7. Review a colleague's ladder program against its original text, produce a traceability matrix, and list rungs with no requirement and requirements with no rung.

**Conclusion**

Converting written descriptions into ladder logic is a process of **analysis before drawing**: separate the text into atomic requirements, identify levels versus events, find every place where memory, time, counting, or sequence is implied, and settle the failure, startup, and priority behavior the text leaves out. A consistent vocabulary mapping, a clarified requirements list, a layered ladder structure with one coil per bit, and a traceability matrix tied to tests produce logic that can be verified against the original wording. Where requirements involve hazards, the translation must move beyond standard ladder logic to safety-rated hardware or a safety controller.

**Related Topics**

- Control narratives and functional specifications
- Seal-in, set/reset dominance, and interlocking patterns
- Rising-edge and falling-edge detection instructions
- Timer and counter instruction behavior across vendors
- Sequencer and state-machine design patterns
- Toggle and alternating logic
- Hysteresis and analog comparison logic
- Alarm handling, acknowledge, and fault reset patterns
- Rung comments and documentation
- Traceability matrices, FAT, and SAT test planning
- Sequential Function Chart and Structured Text equivalents
- Functional safety and safety PLC programming