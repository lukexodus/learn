## LAD, FBD, SCL, and GRAPH Languages


### Overview

Siemens TIA Portal (STEP 7) implements the IEC 61131-3 programming model with four languages that cover most S7-1200 and S7-1500 work: **LAD** (Ladder Diagram), **FBD** (Function Block Diagram), **SCL** (Structured Control Language, Siemens' implementation of IEC Structured Text), and **S7-GRAPH** (a sequential control language similar to IEC Sequential Function Chart). Every block has exactly one programming language, chosen when the block is created. Blocks written in different languages can call each other freely.

| Language | IEC 61131-3 Counterpart | Paradigm | Typical Use |
| --- | --- | --- | --- |
| LAD | Ladder Diagram | Graphical, relay-style contact logic | Boolean interlocks, motor control, simple timing |
| FBD | Function Block Diagram | Graphical, logic-gate and box style | Boolean logic, signal-flow processing, reusable function boxes |
| SCL | Structured Text | Textual, Pascal-like | Math, loops, arrays, strings, state machines, data handling |
| GRAPH | Sequential Function Chart (similar concept) | Graphical step/transition sequencer | Step-by-step machine and process sequences with operating modes |

**Key Points**

- All four languages are compiled by TIA Portal into the CPU's executable code. The language affects how logic is expressed, not what the CPU can do. [Inference] Execution performance is generally comparable for equivalent logic, but this varies by CPU, firmware and instruction mix, so measure it when scan time matters.
- LAD, FBD and SCL are available on S7-1200 and S7-1500 CPUs. GRAPH is available on S7-1500 CPUs, including ET 200SP CPUs. [Unverified] Support on S7-1200 depends on the TIA Portal version and CPU firmware, so check the programming-language support table for your exact CPU.
- LAD and FBD blocks can be switched to each other. SCL and GRAPH blocks cannot be converted to another language.
- GRAPH function blocks (FBs) have a fixed, system-generated interface for operating modes, acknowledgment and diagnostics, and they require an instance data block.

---

### Language Selection

```mermaid
flowchart TD
    A["New block to write"] --> B{"Step-by-step sequence with operating modes?"}
    B -- "Yes" --> C["GRAPH"]
    B -- "No" --> D{"Math, loops, arrays, strings, or data handling?"}
    D -- "Yes" --> E["SCL"]
    D -- "No" --> F{"Boolean interlock or signal logic?"}
    F -- "Electrical or relay background" --> G["LAD"]
    F -- "Logic-gate or process background" --> H["FBD"]
```

**Key Points**

- Many projects use all four: GRAPH for the machine sequence, SCL for calculations and data handling, LAD or FBD for interlocks and device control.
- The best language is usually the one the maintenance team can read and troubleshoot online.
- Mixing is normal. A LAD network can call an SCL function that returns a scaled value, and an OB can call a GRAPH function block.

---

### LAD (Ladder Diagram)

#### Concept

LAD represents logic as a circuit between a left power rail and a right power rail. "Power flow" travels left to right. A contact passes flow when its operand condition is true. A coil at the right end stores the result of the flow.

#### Core Elements

| Element | Symbol Meaning | Behavior |
| --- | --- | --- |
| Normally open (NO) contact | `--| |--` | Passes flow when the operand is 1 |
| Normally closed (NC) contact | `--|/|--` | Passes flow when the operand is 0 |
| Output coil | `--( )--` | Writes the incoming flow state to the operand |
| Negated coil | `--(/)--` | Writes the inverse of the incoming flow |
| Set / Reset coil | `--(S)--` / `--(R)--` | Latches or clears the operand when flow is 1; keeps its state when flow is 0 |
| SET_BF / RESET_BF | Set or reset a bit field | Sets or resets multiple consecutive bits |
| SR / RS flip-flop | Boxes | Set-dominant or reset-dominant memory |
| P / N contacts | Edge detection | True for one scan on a rising or falling edge; needs a memory bit |
| P_TRIG / N_TRIG | Edge coils or boxes | Edge detection on the flow itself, with a memory bit |
| R_TRIG / F_TRIG | IEC FB boxes | Edge detection with an instance data block |
| TON / TOF / TP / TONR | IEC timers | Need an instance (single instance DB or multi-instance) |
| CTU / CTD / CTUD | IEC counters | Need an instance |
| Compare (==, <>, <, >, <=, >=) | Comparison boxes | Output is true when the comparison holds |
| MOVE, CONVERT, CALCULATE | Box instructions | Data transfer, type conversion, formula evaluation |
| JMP / JMPN / LABEL / RET | Program control | Jump or return conditionally |

#### Execution Rules

- Networks execute top to bottom within a block.
- Within a network, flow runs left to right. Parallel branches OR their flow, and series elements AND it.
- A box with **EN** and **ENO** executes only when EN is true. ENO is true when execution completed without error. Chaining ENO to the next box's EN builds a conditional chain.
- Assigning one operand with coils in more than one place (a "double assignment") is legal, but the last assignment executed in the scan wins. This is a common source of hard-to-find bugs.

(svg_diagram) The seal-in network below shows a motor start/stop circuit with a latching contact:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 230" width="760" height="230" role="img" aria-label="LAD Motor Seal-in Network (svg_diagram)">
<title>LAD Motor Seal-in Network (svg_diagram)</title>
<g fill="none" stroke="currentColor" stroke-width="2">
<line x1="40" y1="30" x2="40" y2="190" />
<line x1="720" y1="30" x2="720" y2="190" />
<line x1="40" y1="70" x2="110" y2="70" />
<line x1="110" y1="52" x2="110" y2="88" />
<line x1="130" y1="52" x2="130" y2="88" />
<line x1="130" y1="70" x2="250" y2="70" />
<line x1="70" y1="70" x2="70" y2="140" />
<line x1="70" y1="140" x2="110" y2="140" />
<line x1="110" y1="122" x2="110" y2="158" />
<line x1="130" y1="122" x2="130" y2="158" />
<line x1="130" y1="140" x2="170" y2="140" />
<line x1="170" y1="140" x2="170" y2="70" />
<line x1="250" y1="52" x2="250" y2="88" />
<line x1="270" y1="52" x2="270" y2="88" />
<line x1="246" y1="90" x2="274" y2="50" />
<line x1="270" y1="70" x2="370" y2="70" />
<line x1="370" y1="52" x2="370" y2="88" />
<line x1="390" y1="52" x2="390" y2="88" />
<line x1="366" y1="90" x2="394" y2="50" />
<line x1="390" y1="70" x2="570" y2="70" />
<path d="M 578 52 Q 566 70 578 88" />
<path d="M 602 52 Q 614 70 602 88" />
<line x1="602" y1="70" x2="720" y2="70" />
</g>
<g fill="currentColor" font-family="monospace" font-size="13" text-anchor="middle">
<text x="380" y="20" font-size="15" font-weight="bold">Network 1: Motor seal-in (svg_diagram)</text>
<text x="120" y="42">"Start_PB"</text>
<text x="260" y="42">"Stop_PB"</text>
<text x="380" y="42">"Fault"</text>
<text x="590" y="42">"Motor_Run"</text>
<text x="120" y="178">"Motor_Run"</text>
<text x="120" y="212" font-size="11">(seal-in contact)</text>
<text x="260" y="108" font-size="11">NC</text>
<text x="380" y="108" font-size="11">NC</text>
</g>
</svg>

**Example: Start/Stop with Seal-in (LAD logic in text form)**

```text
Network 1:
  ( "Start_PB" OR "Motor_Run" ) AND NOT "Stop_PB" AND NOT "Fault"  --->  "Motor_Run"
```

**Example: On-Delay Timer (LAD logic in text form)**

```text
Network 2:
  "Motor_Run" --> TON ( IN := "Motor_Run", PT := T#5S )  instance: "TON_Delay_DB"
  "TON_Delay_DB".Q --> ( ) "Conveyor_Release"
```

**Key Points**

- IEC timers and counters need instance data. Use a dedicated instance DB per timer or a multi-instance inside a function block so that function blocks stay reusable.
- Use P or N contacts with a unique memory bit per edge. Sharing one memory bit between two edge instructions corrupts both.
- Comment every network. LAD documentation lives in network titles and comments.

---

### FBD (Function Block Diagram)

#### Concept

FBD shows logic as boxes connected by signal lines, flowing left to right. Boolean logic uses AND, OR, XOR and negation circles on inputs and outputs. Function and function-block boxes sit in the same diagram. FBD and LAD share nearly the same instruction set in TIA Portal, so switching a block between the two is generally lossless.

#### Core Elements

| Element | Purpose |
| --- | --- |
| AND (&), OR (>=1), XOR (x) boxes | Boolean combination of two or more inputs |
| Negation circle | Inverts an input or output |
| Assignment (=) | Writes a signal to an operand |
| Set / Reset (S / R), SR / RS | Latching |
| Edge boxes (R_TRIG, F_TRIG, P_TRIG, N_TRIG) | Edge detection |
| Timer, counter, compare, math, move boxes | Same instruction set as LAD, drawn as boxes |
| EN / ENO | Enable input and enable output on box instructions |

**Example: The Same Seal-in Logic in FBD**

```text
                  +-----+
"Start_PB" -------| >=1 |----+
"Motor_Run" ------|     |    |      +-----+
                  +-----+    +------|  &  |
"Stop_PB"  ------o-----------------|     |-----= "Motor_Run"
"Fault"    ------o-----------------|     |
                                    +-----+
(o = negated input)
```

#### LAD and FBD Comparison

| Aspect | LAD | FBD |
| --- | --- | --- |
| Readability for electricians | Very high | Moderate |
| Readability for process and logic designers | Moderate | High |
| Large Boolean expressions | Can sprawl vertically with branches | Compact with multi-input boxes |
| Online power-flow display | Highlighted rails and contacts | Highlighted signal lines |
| Block language switching | Can be switched to FBD | Can be switched to LAD |

**Key Points**

- Pick LAD or FBD for the whole team and stay consistent in a library.
- Wide Boolean combinations (8 to 16 inputs) are cleaner in FBD. Series and parallel contact structures that mirror a wiring diagram are cleaner in LAD.

---

### SCL (Structured Control Language)

#### Concept

SCL is a high-level textual language based on IEC 61131-3 Structured Text, with syntax similar to Pascal. It is the best choice for arithmetic, loops, array and structure handling, string manipulation, state machines and data processing.

#### Syntax Fundamentals

| Topic | Syntax |
| --- | --- |
| Statement terminator | `;` |
| Assignment | `:=` |
| Local (block interface) variable | `#Name` |
| Global tag (PLC tag, DB element) | `"TagName"` or `"DB_Name".Member` |
| Absolute address | `%I0.0`, `%Q0.0`, `%MW10` |
| Line comment | `// text` |
| Block comment | `(* text *)` |
| Region (foldable section) | `REGION Name ... END_REGION` |
| Boolean operators | `AND`, `OR`, `XOR`, `NOT`, `&` |
| Comparison | `=`, `<>`, `<`, `>`, `<=`, `>=` |
| Arithmetic | `+`, `-`, `*`, `/`, `MOD`, `**` |
| Time literal | `T#5s`, `T#1m30s`, `T#200ms` |

#### Control Statements

| Statement | Form |
| --- | --- |
| Conditional | `IF ... THEN ... ELSIF ... THEN ... ELSE ... END_IF;` |
| Multi-way selection | `CASE value OF 1: ...; 2,3: ...; 4..9: ...; ELSE ...; END_CASE;` |
| Counting loop | `FOR #i := 0 TO 9 BY 1 DO ... END_FOR;` |
| Pre-test loop | `WHILE condition DO ... END_WHILE;` |
| Post-test loop | `REPEAT ... UNTIL condition END_REPEAT;` |
| Loop control | `CONTINUE;` `EXIT;` |
| Block exit | `RETURN;` |
| Jump | `GOTO label;` (use sparingly) |

#### Data Types and Conversion

SCL relies on strong typing. Typical types are BOOL, BYTE, WORD, DWORD, INT, DINT, REAL, LREAL, TIME, STRING, WSTRING, ARRAY, STRUCT and user-defined types (UDTs).

- **Implicit conversion** happens for some widening cases, such as INT to DINT or INT to REAL in expressions.
- **Explicit conversion** uses `INT_TO_REAL(...)`, `REAL_TO_INT(...)`, `TO_REAL(...)` or the `CONVERT` instruction. Explicit conversion is preferred for readability.
- **Integer division** truncates: `7 / 2` evaluates to `3` for integer operands. Convert to REAL first when a fractional result is needed.

#### Calling Other Blocks

```pascal
// Function block call with instance data block
"FB_Motor_DB"(Start := "Start_PB",
              Stop  := "Stop_PB",
              Fault := "Fault");

// Function call with return value
#scaled := "FC_ScaleAnalog"(rawValue := "AI_Tank_Level",
                            engMin   := 0.0,
                            engMax   := 100.0);
```

**Example: Motor Seal-in in SCL**

```pascal
#Motor_Run := (#Start_PB OR #Motor_Run) AND NOT #Stop_PB AND NOT #Fault;
```

This single Boolean assignment reproduces the LAD and FBD seal-in logic.

**Example: Analog Scaling Function**

For a standard analog input module, the raw value $x$ for a unipolar signal such as 4 to 20 mA spans $0$ to $27648$. The engineering value $y$ is

$$y = y_{min} + \frac{x}{27648}\,(y_{max} - y_{min})$$

```pascal
FUNCTION "FC_ScaleAnalog" : Real
VAR_INPUT
    rawValue : Int;
    engMin   : Real;
    engMax   : Real;
END_VAR
VAR_TEMP
    rawReal : Real;
END_VAR

BEGIN
    #rawReal := INT_TO_REAL(#rawValue);

    // Clamp to the nominal range
    IF #rawReal < 0.0 THEN
        #rawReal := 0.0;
    ELSIF #rawReal > 27648.0 THEN
        #rawReal := 27648.0;
    END_IF;

    #FC_ScaleAnalog := #engMin + (#rawReal / 27648.0) * (#engMax - #engMin);
END_FUNCTION
```

Clamping is a design choice. Some projects deliberately let the value exceed the nominal range so that wire-break or overrange conditions can be detected.

**Example: State Machine with CASE**

```pascal
CASE #state OF
    0:  // Idle
        #FillValve := FALSE;
        #Mixer     := FALSE;
        IF #Start AND #LevelLow THEN
            #state := 10;
        END_IF;

    10: // Filling
        #FillValve := TRUE;
        IF #LevelHigh THEN
            #FillValve := FALSE;
            #state := 20;
        END_IF;

    20: // Mixing
        #Mixer := TRUE;
        #MixTimer(IN := TRUE, PT := T#10s);
        IF #MixTimer.Q THEN
            #Mixer := FALSE;
            #MixTimer(IN := FALSE, PT := T#10s);  // reset the timer
            #state := 30;
        END_IF;

    30: // Draining
        #DrainValve := TRUE;
        IF #LevelLow THEN
            #DrainValve := FALSE;
            #state := 0;
        END_IF;

    ELSE
        #state := 0;   // recover from an illegal state
END_CASE;
```

`#MixTimer` is declared in the Static section as type `TON_TIME` (an IEC timer structure). A timer must be called every scan in which it is expected to run, and resetting it requires calling it with `IN := FALSE`.

**Example: Moving Average over an Array**

The mean of $N$ samples is

$$\bar{x} = \frac{1}{N}\sum_{i=0}^{N-1} x_i$$

```pascal
#sum := 0.0;
FOR #i := 0 TO 9 DO
    #sum := #sum + #samples[#i];
END_FOR;
#average := #sum / 10.0;
```

**Example: Rising Edge and Timer Calls**

```pascal
#startEdge(CLK := #Start_PB);       // R_TRIG instance in Static
IF #startEdge.Q THEN
    #counter := #counter + 1;
END_IF;

#delay(IN := #Motor_Run, PT := T#5s);   // TON_TIME instance in Static
#Conveyor_Release := #delay.Q;
```

#### Interface Sections of an SCL Block

| Section | Purpose |
| --- | --- |
| Input | Read-only parameters passed in |
| Output | Parameters written by the block |
| InOut | Read and write parameters passed by reference |
| Static (FB only) | Retains values between calls (stored in the instance DB) |
| Temp | Scratch values that exist only during one call |
| Constant | Named constants |
| Return (FC only) | Function return value |

**Key Points**

- Always initialize Temp variables before use. Their values are undefined at the start of each call.
- Keep loops bounded. A `WHILE` loop that never terminates can exceed the cycle monitoring time and drive the CPU into a time-fault OB or STOP. Behavior depends on the CPU configuration.
- Array index out-of-range conditions can trigger a programming error (OB 121 where configured) or set ENO low, depending on block and CPU settings. Validate indexes before use.
- Use `REGION` blocks and meaningful variable names to keep long SCL blocks navigable.
- Use `Optimized block access` (the default for new blocks) and symbolic access. Avoid absolute addressing inside SCL, except in hardware-specific code.

---

### GRAPH (S7-GRAPH Sequential Control)

#### Concept

GRAPH describes a process as a sequence of **steps** connected by **transitions**. Only the active step(s) execute their actions. A transition fires when its condition is true while the preceding step is active. The next step then becomes active and the previous one deactivates. GRAPH is well suited to machines and processes that naturally run in phases, such as filling, heating, mixing and draining.

A GRAPH block is an FB with an instance DB. TIA Portal provides a graphical **Sequencer view** for the step chain and a **Permanent instructions** view for logic that must run on every scan regardless of the active step.

#### Sequence Elements

| Element | Description |
| --- | --- |
| Step | A phase of the process. It holds actions and optional interlock and supervision conditions. |
| Transition | A condition, programmed in LAD or FBD, that must be true before advancing |
| Action | An instruction in a step. It combines an **event**, a **qualifier** and an **operand**. |
| Interlock (C) | A condition that must be satisfied while the step is active. If it is not, the step reports an interlock error. |
| Supervision (V) | A condition that must become true in time. If it does not, the step reports a supervision error. |
| Alternative branch | Several branches, of which one is chosen based on transition conditions |
| Simultaneous branch | Branches that run in parallel and synchronize before continuing |
| Jump | Redirects flow to another step, for loops and restarts |
| Permanent instructions | Logic executed every cycle, before or after the sequence |

#### Action Syntax

An action is built from an event, a qualifier and an operand:

- **Events** (names per S7-GRAPH documentation): activation or deactivation of the step, such as `S1` (step activated) and `S0` (step deactivated). Others cover supervision, interlock and acknowledgment states, such as `V1`, `L1` and `A1`. [Unverified] Confirm the full event list against your TIA Portal version.
- **Qualifiers**: `N` (assign while the step is active), `S` (set), `R` (reset), `D` (delayed), `L` (time-limited) and `CALL` (call a block).
- **Operands**: tags, DB bits and block calls.

```text
Step 2: "Fill"
  Actions:
    N   "FillValve"            // open while step active
    L   "Pump", T#20s          // pump on, limited to 20 s
    S0  R  "FillRequest"       // on exit, clear the request
  Supervision (V):  "FlowOK"   // flow must arrive in time
  Interlock (C):    "NOT EStop"
```

#### Operating Modes

A GRAPH sequence supports built-in modes that are controlled from the block interface:

| Mode | Behavior |
| --- | --- |
| Automatic | Transitions fire as soon as their conditions are met |
| Automatic or switch to next | A transition fires on its condition or by operator command (step-by-step commissioning aid) |
| Manual | The operator activates and deactivates individual steps |

#### Typical Interface Parameters

The exact parameter set is generated by TIA Portal and depends on the block's configuration and version. Typical members include inputs for initialization (`INIT_SQ`), off-switching (`OFF_SQ`), acknowledging errors (`ACK_EF`), mode selection (`SW_AUTO`, `SW_TAP`, `SW_MAN`) and step selection in manual mode (`S_SEL`, `S_ON`, `S_OFF`, `S_PREV`, `S_NEXT`). Typical outputs report the current step (`S_NO`), whether several steps are active (`S_MORE`), error status (`ERR_FLT`) and active mode (`AUTO_ON`, `TAP_ON`, `MAN_ON`). [Unverified] Verify the exact names and data types in the interface of your generated block.

```mermaid
flowchart TD
    S1["Step 1: Idle - all outputs off"] --> T1["T1: Start_PB AND LevelLow"]
    T1 --> S2["Step 2: Fill - open FillValve"]
    S2 --> T2["T2: LevelHigh"]
    T2 --> S3["Step 3: Mix - run Mixer for 10 s"]
    S3 --> T3["T3: Mixer timer elapsed"]
    T3 --> S4["Step 4: Drain - open DrainValve"]
    S4 --> T4["T4: LevelLow"]
    T4 --> S1
```

**Example: Mixing Sequence Summary**

| Step | Actions | Transition to Next |
| --- | --- | --- |
| S1 Idle | `N` DrainValve off, FillValve off, Mixer off | Start pushbutton and tank empty |
| S2 Fill | `N` FillValve open; supervision: level high within 60 s | Level high |
| S3 Mix | `N` Mixer on; `L` timer 10 s | Mix time elapsed |
| S4 Drain | `N` DrainValve open | Level low, then jump to S1 |

Calling the GRAPH block from the main program (SCL form):

```pascal
"Mixer_Seq_DB"(OFF_SQ  := FALSE,
               INIT_SQ := "Reset_Seq_PB",
               ACK_EF  := "Ack_PB",
               SW_AUTO := "Mode_Auto",
               SW_MAN  := "Mode_Manual");

"Seq_Step_No" := "Mixer_Seq_DB".S_NO;
"Seq_Fault"   := "Mixer_Seq_DB".ERR_FLT;
```

#### GRAPH Compared with an SCL State Machine

| Aspect | GRAPH | SCL CASE State Machine |
| --- | --- | --- |
| Visualization | Built-in sequencer with online step status | Text only unless a custom HMI view is built |
| Supervision and interlock | Built-in per step | Must be coded manually |
| Operating modes | Built in (auto, semi-auto, manual) | Must be designed from scratch |
| Flexibility | Constrained by the step and transition model | Unlimited |
| Parallel branches | Native | Needs several state variables |
| Version control and diffing | Graphical, harder to diff as text | Plain text, easier to diff |
| CPU support | S7-1500 and others as listed by the TIA Portal version | All S7-1200 and S7-1500 CPUs |

**Key Points**

- Use GRAPH when commissioning and operators need to see exactly which step is active and why the machine is waiting.
- Keep step actions simple. Complex calculation belongs in SCL or LAD functions that the step calls.
- Do not write the same output in several steps with `N`. Define a single owner for each output, or use set and reset actions deliberately.
- Make sure supervision times are realistic. Too short a time produces nuisance errors, and too long delays fault detection.

---

### Interworking and Block Language Switching

| Scenario | Support |
| --- | --- |
| LAD block calls an SCL function | Supported, including parameters and return values |
| SCL block calls a LAD or FBD function block | Supported with the instance DB or multi-instance |
| OB calls a GRAPH FB | Supported. The instance DB holds the sequence state. |
| Switch a block from LAD to FBD or back | Supported through the block's programming-language switch |
| Convert SCL to LAD or FBD | Not supported |
| Convert GRAPH to any other language | Not supported |

**Example: Layered Program Structure**

```text
OB1 (Main)                         (LAD or SCL)
 ├─ FB_Mixer_Seq   (GRAPH)         sequence control
 ├─ FB_Motor       (LAD/FBD)       motor start/stop, interlocks
 ├─ FC_ScaleAnalog (SCL)           analog scaling
 └─ FB_Recipe      (SCL)           array and structure handling
```

---

### Debugging and Testing

| Tool | Applicable To | Use |
| --- | --- | --- |
| Online monitoring (program status) | LAD, FBD, SCL, GRAPH | Shows live values, power flow and active steps |
| Watch tables | All | Reads or writes tags |
| Force table | All | Overrides I/O. Use with great care on live machines. |
| PLCSIM / PLCSIM Advanced | All | Offline simulation of the CPU |
| Trace and logic analyzer | All | Time-based recording of tag values |
| Cross-reference | All | Finds where a tag is read or written, which helps detect double assignments |
| Breakpoints and single stepping | SCL | Available for SCL on supported CPUs. [Unverified] Support varies by CPU family and firmware. |

---

### Common Pitfalls

| Pitfall | Language | Consequence | Remedy |
| --- | --- | --- | --- |
| Double assignment of one output | LAD, FBD, SCL | The last assignment wins, so earlier logic is ignored | Assign each output once and use the cross-reference tool |
| Shared edge-detection memory bit | LAD, FBD | Missed or false edges | One memory bit or instance per edge |
| Timer not called every scan | SCL | Timer never runs or never resets | Call timers unconditionally |
| Integer division by mistake | SCL | Truncated result | Convert to REAL before dividing |
| Unbounded loop | SCL | Cycle-time violation | Bound iterations and split work over scans |
| Uninitialized Temp variables | SCL, LAD, FBD | Random behavior | Initialize before use |
| Too many outputs driven by many steps | GRAPH | Conflicting outputs | Use one owner per output |
| Missing interlock on manual mode | GRAPH | Unsafe step activation | Add interlock (C) conditions |
| Ignoring ENO | LAD, FBD | Silent failure after an error | Check ENO or add error handling |

---

### Best Practices

- Define a coding standard that lists which language each block type uses.
- Use symbolic addressing everywhere, and use UDTs for structured data.
- Build reusable function blocks for devices such as motors, valves and PID wrappers. Store them in the project library or a global library.
- Keep each block to one job. Large monolithic blocks are hard to test in any language.
- Document network titles in LAD and FBD, region comments in SCL, and step names in GRAPH.
- Review scan time and memory use when mixing many large SCL loops or large sequences.
- Archive the project and retain the TIA Portal version and firmware versions together, because language features and behavior can differ between versions.

**Conclusion**

LAD and FBD give transparent, field-debuggable Boolean logic. SCL provides the power for calculations and data handling. GRAPH structures sequential machine behavior with built-in supervision and operating modes. Because all four coexist in a single TIA Portal project, the strongest designs assign each task to the language that expresses it most clearly. Language availability and some behaviors vary by CPU, firmware and TIA Portal version, so confirm details for your target hardware.

**Hands-On Exercises**

1. Implement the motor seal-in in LAD, switch the block to FBD, and compare the two views online.
2. Rewrite the same seal-in as a single SCL assignment and add an `R_TRIG` start edge counter.
3. Write the `FC_ScaleAnalog` function in SCL and call it from a LAD network. Test it in PLCSIM with raw values of 0, 13824 and 27648.
4. Build the four-step mixing sequence in GRAPH, then rebuild it as an SCL `CASE` state machine. Compare the debugging experience and the effort needed to add a manual mode.

**Related Topics**

- IEC 61131-3 data types, UDTs and optimized block access
- IEC timers and counters, instance data and multi-instance design
- Organization blocks, cyclic execution and cycle-time monitoring
- Function blocks and functions: interface design and library management
- S7-1500 Technology Objects (motion control, PID) called from SCL
- ProDiag and system diagnostics for GRAPH and function blocks
- PLCSIM and PLCSIM Advanced for virtual commissioning
- Safety programming (F-LAD and F-FBD) with PLC safety programs
- Version control, library versioning and project comparison in TIA Portal