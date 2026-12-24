## Sequencer and Drum Instructions


### Overview

A **sequencer** (also called a **drum** or **drum controller**) is a PLC instruction, or a program pattern, that steps through a table of stored output patterns, one row per **step**. The PLC moves each row to an output word when the sequencer advances. It replaces a long chain of latch/unlatch rungs or interlocked contacts with one instruction and one data table.

The name comes from the **mechanical drum controller**, a rotating cylinder with pegs or cams. Each peg position closes a switch, so each angular position of the drum switches a fixed combination of outputs on and off. A sequencer is the software equivalent. The drum's **angle** becomes a **step number**, the **pegs** become **bits in a table**, and the **motor** that turns the drum becomes the **advance condition** (a time, an event, or a count).

**Key Points**

- A sequencer stores a **table of output patterns** (one word per step) and a **position pointer** that selects the active row.
- A **mask** limits which bits of the destination word the sequencer is allowed to change.
- The advance is **edge-triggered** on most platforms. The pointer moves on a FALSE → TRUE transition of the instruction's rung condition, not while the rung stays TRUE.
- Three advance styles exist: **time-based** (timed drum), **event-based** (each step waits for an input condition), and **count/position-based** (outputs switch at positions of a cam or encoder, an electronic cam).
- Sequencer and drum instructions are **not part of IEC 61131-3**. Instruction names, parameters, status bits, and wrap behavior are vendor-specific and may vary by model and firmware. Always verify against the manual for the target controller.

---

### Where Sequencers Fit

| Application | Advance Style | Typical Table Content |
| --- | --- | --- |
| Traffic or signal light control | Timed | Lamp patterns with a duration per step |
| Batch processes (fill, mix, heat, drain) | Event + timer | Valve, pump, and agitator patterns |
| Washing and cleaning cycles (CIP, parts washers) | Timed or event | Valve and pump combinations per phase |
| Packaging machine cycles | Event or machine angle | Clamp, feeder, and sealer outputs |
| Palletizing and stacking patterns | Event or count | Axis or gripper commands per move |
| Stepper-style positioning with fixed points | Event | Position or output pattern per move |
| Rotary cam replacement (cutters, gluers, fillers) | Count/position | ON and OFF angles per output |
| Test and burn-in sequences | Timed | Load and stimulus patterns |

---

### Core Concepts

| Term | Meaning |
| --- | --- |
| **Step** | One row of the table, one output pattern |
| **Position (POS)** | The index of the currently active step |
| **Length (LEN)** | The number of steps in the cycle |
| **Step 0** | A start-up or idle position on many platforms. It is usually not part of the repeating cycle |
| **Pattern word** | A 16-bit or 32-bit value whose bits are the output states for that step |
| **Mask** | A bit word. A mask bit of 1 means the sequencer may change that destination bit. A mask bit of 0 means the destination bit is left alone |
| **Destination (Dest)** | The word that receives the pattern (usually an output word or an internal word that is later mapped to outputs) |
| **Advance condition** | The event that moves the position pointer |
| **Wrap** | What happens after the last step: restart at step 1, return to step 0, or stop |

#### The Drum Table

The table below is the data model that all sequencer and drum instructions share. Rows are steps and columns are output bits.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 300" width="580" height="300" role="img" font-family="sans-serif" font-size="12">
<title>Drum Table Pattern for a Six-Step Batch Sequence (svg_diagram)</title>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Drum Table: Six Steps by Eight Outputs (svg_diagram)</text>
<g fill="currentColor" text-anchor="middle" font-size="11">
<text x="124" y="52">O0</text>
<text x="172" y="52">O1</text>
<text x="220" y="52">O2</text>
<text x="268" y="52">O3</text>
<text x="316" y="52">O4</text>
<text x="364" y="52">O5</text>
<text x="412" y="52">O6</text>
<text x="460" y="52">O7</text>
<text x="520" y="52">Word</text>
</g>
<g fill="currentColor" fill-opacity="0.35" stroke="none">
<rect x="101" y="61" width="46" height="28" />
<rect x="437" y="61" width="46" height="28" />
<rect x="149" y="91" width="46" height="28" />
<rect x="437" y="91" width="46" height="28" />
<rect x="197" y="121" width="46" height="28" />
<rect x="437" y="121" width="46" height="28" />
<rect x="197" y="151" width="46" height="28" />
<rect x="245" y="151" width="46" height="28" />
<rect x="437" y="151" width="46" height="28" />
<rect x="293" y="181" width="46" height="28" />
<rect x="341" y="181" width="46" height="28" />
<rect x="437" y="181" width="46" height="28" />
<rect x="293" y="211" width="46" height="28" />
<rect x="389" y="211" width="46" height="28" />
<rect x="437" y="211" width="46" height="28" />
</g>
<g stroke="currentColor" stroke-width="1" fill="none">
<path d="M 100 60 H 484" />
<path d="M 100 90 H 484" />
<path d="M 100 120 H 484" />
<path d="M 100 150 H 484" />
<path d="M 100 180 H 484" />
<path d="M 100 210 H 484" />
<path d="M 100 240 H 484" />
<path d="M 100 60 V 240" />
<path d="M 148 60 V 240" />
<path d="M 196 60 V 240" />
<path d="M 244 60 V 240" />
<path d="M 292 60 V 240" />
<path d="M 340 60 V 240" />
<path d="M 388 60 V 240" />
<path d="M 436 60 V 240" />
<path d="M 484 60 V 240" />
</g>
<g fill="currentColor" font-size="11">
<text x="20" y="80">Step 1</text>
<text x="20" y="110">Step 2</text>
<text x="20" y="140">Step 3</text>
<text x="20" y="170">Step 4</text>
<text x="20" y="200">Step 5</text>
<text x="20" y="230">Step 6</text>
<text x="496" y="80">0x81</text>
<text x="496" y="110">0x82</text>
<text x="496" y="140">0x84</text>
<text x="496" y="170">0x8C</text>
<text x="496" y="200">0xB0</text>
<text x="496" y="230">0xD0</text>
<text x="20" y="266">Shaded cell = bit is 1 (output ON). Reading across a row gives one pattern word.</text>
<text x="20" y="284">Each advance moves the next row through the mask to the destination word.</text>
</g>
</svg>

---

### Advance Styles

| Style | Advance Trigger | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Timed drum** | A timer expires for the current step (often with a per-step duration table) | Simple, predictable, easy to tune | Blind to process state. Continues even if the process did not respond |
| **Event drum** | An input condition for the current step becomes true | Follows the real process, self-pacing | Needs a per-step condition table and fault handling for stuck steps |
| **Event + dwell** | An input condition is true and a minimum time has elapsed | Filters noise, supports mixing and heating holds | More logic and more tables |
| **Count/position drum (electronic cam)** | An encoder or high-speed counter value falls within a per-output window | Replaces mechanical cam switches, adjustable on the fly | Needs high-speed counting and latency compensation |
| **Manual/jog advance** | A pushbutton or HMI command | Commissioning and maintenance | Must be interlocked so that production cannot be skipped by accident |

---

### Allen-Bradley Sequencer Instructions

Allen-Bradley (Rockwell Automation) names its instructions **SQO**, **SQI**, and **SQL**. The SLC 500, MicroLogix, and PLC-5 families also provide **SQC** (sequencer compare). They are the most widely taught sequencer instructions. This section describes the Logix5000 form (ControlLogix/CompactLogix) and notes the common differences from the older families.

| Instruction | Name | Role |
| --- | --- | --- |
| `SQO` | Sequencer Output | Steps through the array and moves each step, through a mask, to a destination word |
| `SQI` | Sequencer Input | Compares an input word with the current step through a mask. The rung is true when they match |
| `SQL` | Sequencer Load | Loads a source word into the array at the current position (teach or record mode) |
| `SQC` (SLC 500, MicroLogix, PLC-5) | Sequencer Compare | Compares an input word with the current step and sets a found bit when they match |

#### SQO Parameters (Logix5000)

| Parameter | Description |
| --- | --- |
| Array | The first element of the pattern array (usually `DINT`) |
| Mask | Value or tag that selects which destination bits may change |
| Dest | The destination word |
| Control | A `CONTROL` structure holding the position, length, and status bits |
| Length | The number of steps |
| Position | The current step (initial value, usually 0) |

#### CONTROL Structure Members Used by Sequencers

| Member | Meaning |
| --- | --- |
| `.LEN` | Number of steps in the sequence |
| `.POS` | Current step position |
| `.EN` | Enable. Follows the state of the rung |
| `.DN` | Done. Set when the last step of the sequence is reached or transferred (details vary by family) |
| `.ER` | Error. Set when the length or position is invalid (for example, a negative length, or a position that is out of range) |

#### SQO Operation

On each FALSE → TRUE transition of the rung, SQO increments the position and moves the step's pattern word through the mask to the destination. The destination update is:

$$Dest_{new} = \left( Dest_{old} \wedge \lnot Mask \right) \vee \left( Array[POS] \wedge Mask \right)$$

Where the mask bit is 1, the destination bit takes the step's value. Where the mask bit is 0, the destination bit keeps its old value. The mask allows several sequencers (or a sequencer plus ordinary rungs) to share one output word.

```mermaid
flowchart TD
    A["Rung scanned"] --> B{"Rung false to true?"}
    B -- No --> C["Hold POS and Dest"]
    B -- Yes --> D{"POS at LEN?"}
    D -- Yes --> E["POS := 1 (wrap)"]
    D -- No --> F["POS := POS + 1"]
    E --> G["Dest := (Dest AND NOT Mask) OR (Array at POS AND Mask)"]
    F --> G
    G --> H{"POS = LEN?"}
    H -- Yes --> I["Set DN"]
    H -- No --> J["DN not set"]
    I --> K["End"]
    J --> K
    C --> K
```

**Important:** The exact handling of step 0, the wrap to step 1, the timing of `.DN`, and the length convention (whether the array must hold `LEN` or `LEN + 1` elements) differ between Logix5000, SLC 500/MicroLogix, and PLC-5, and can vary by firmware. [Inference] A common convention is that step 0 holds the start-up pattern and the repeating cycle runs from step 1 to `LEN`. Verify the array size and wrap behavior in the instruction reference for the specific controller and write a simulation test before commissioning.

#### SQI Operation

SQI is an **input-type** (conditional) instruction. The rung stays TRUE when the masked source equals the masked array element at the current position:

$$\left( Source \wedge Mask \right) = \left( Array[POS] \wedge Mask \right)$$

A sequencer pairs an SQO (which sets the outputs for step $n$) with an SQI that checks whether the inputs match the expected state for step $n$. The step advances only when the process has reached the expected state. This is how an event drum is built on Allen-Bradley platforms.

#### SQL Operation

SQL stores a source word into the array at the current position, then increments the position, each time its rung goes FALSE → TRUE. It is used for **teach mode**: an operator runs the machine manually to each desired state, presses "Record", and SQL captures the live I/O state as the next step. The finished table can then be played back by an SQO.

---

### Worked Example 1: Event Drum for a Batch Process

**Example**

A mixing tank has the following eight outputs and four inputs.

| Output Bit | Device | Input Bit | Device |
| --- | --- | --- | --- |
| O0 | Fill valve A | I0 | Level A reached |
| O1 | Fill valve B | I1 | Level B reached |
| O2 | Agitator | I2 | Temperature OK |
| O3 | Heater | I3 | Tank empty |
| O4 | Drain valve |  |  |
| O5 | Transfer pump |  |  |
| O6 | Rinse valve |  |  |
| O7 | Cycle-active lamp |  |  |

**Pattern Table (output word, bits O7 to O0)**

| Step | Phase | Output Pattern (binary) | Hex | Expected Inputs I3..I0 on Completion | Hex | Dwell |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | Idle | 0000 0000 | 0x00 | – | – | – |
| 1 | Fill A | 1000 0001 | 0x81 | 0001 | 0x1 | 0 s |
| 2 | Fill B | 1000 0010 | 0x82 | 0011 | 0x3 | 0 s |
| 3 | Mix | 1000 0100 | 0x84 | 0011 | 0x3 | 30 s |
| 4 | Heat and mix | 1000 1100 | 0x8C | 0111 | 0x7 | 60 s |
| 5 | Drain and transfer | 1011 0000 | 0xB0 | 1100 | 0xC | 0 s |
| 6 | Rinse and drain | 1101 0000 | 0xD0 | 1100 | 0xC | 20 s |

**Output**

At step 4 the outputs are agitator (O2), heater (O3), and cycle lamp (O7). With a mask of `16#00FF`, the destination word is set to `16#008C`. With a mask of `16#007F`, bit 7 would be left unchanged so that other logic could control the lamp.

The step is considered **complete** when the input pattern matches the expected state and the dwell time has elapsed.

#### Process Flow

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> FillA: Start
    FillA --> FillB: Level A reached
    FillB --> Mix: Level B reached
    Mix --> Heat: 30 s dwell elapsed
    Heat --> Drain: Temp OK and 60 s dwell
    Drain --> Rinse: Tank empty
    Rinse --> Idle: 20 s dwell elapsed
```

#### Rockwell-Style Ladder (Logix5000)

```text
Rung 0 - Event check: do inputs match the expected state for this step?
|  Seq_Run
|----] [---+-----------------------------------------------+
|          |  SQI                                          |
|          |  Array    Seq_Expect[0]                       |
|          |  Mask     16#000F                             |
|          |  Source   Plant_Inputs                        |
|          |  Control  Seq_InCtl                           |
|          |  Length   6                                   |
|          |  Position Seq_Ctl.POS                         |
|          +-----------------------------------------( )-- Step_Event_OK

Rung 1 - Dwell timer (restarts on every step change)
|  Step_Event_OK    Step_Settle.DN(NC)          +---------------------------+
|----] [---------------]/[-------------------|TON                         |
|                                             | Timer    Step_Dwell        |
|                                             | Preset   Seq_Dwell[Seq_Ctl.POS] |
|                                             +---------------------------+

Rung 2 - Advance sequencer (edge on false-to-true)
|  Step_Dwell.DN      Seq_Run
|----] [-----------------] [------------------+---------------------------+
|                                              |SQO                        |
|                                              | Array    Seq_Pattern[0]   |
|                                              | Mask     16#00FF          |
|                                              | Dest     Tank_Outputs     |
|                                              | Control  Seq_Ctl          |
|                                              | Length   6                |
|                                              | Position 0                |
|                                              +---------------------------+

Rung 3 - Restart the dwell timer after each advance
|  Seq_Ctl.EN
|----] [-----------------------------------[ OTU / reset via RES Step_Dwell ]--|

Rung 4 - Sequence reset
|  Seq_Reset
|----] [-----------------------------------( RES Seq_Ctl )------------------|
```

The ladder above is a conceptual pattern. [Inference] In Logix5000, SQI may reference the same control tag as SQO or its own control tag with a position copied from the SQO, and the exact operand conventions can differ by version. Check the instruction help for the target controller.

**Design notes on the example**

- The array `Seq_Pattern` is a `DINT` array whose elements hold the patterns above (`Seq_Pattern[0]` = 0x00 and so on). `Seq_Expect` holds the expected-input values, and `Seq_Dwell` holds the dwell times.
- Steps 2 and 3 expect the same input pattern (`0x3`). Without the dwell timer being **restarted on every step change**, the SQO rung would remain TRUE across steps and the sequencer would stall, because no FALSE → TRUE edge occurs. Always provide a rung gap or a restart of the dwell timer.
- A start pushbutton moves the sequence from step 0 to step 1 through its own edge, and `RES Seq_Ctl` returns to step 0.

---

### Worked Example 2: Timed Drum for Signal Lights

**Example**

A simple two-way intersection light uses six outputs and six timed steps.

| Output Bit | Lamp |
| --- | --- |
| O0 | North-south green |
| O1 | North-south yellow |
| O2 | North-south red |
| O3 | East-west green |
| O4 | East-west yellow |
| O5 | East-west red |

| Step | Description | Pattern (O5..O0) | Hex | Duration |
| --- | --- | --- | --- | --- |
| 1 | NS green, EW red | 10 0001 | 0x21 | 30 s |
| 2 | NS yellow, EW red | 10 0010 | 0x22 | 4 s |
| 3 | All red | 10 0100 | 0x24 | 2 s |
| 4 | EW green, NS red | 00 1100 | 0x0C | 30 s |
| 5 | EW yellow, NS red | 01 0100 | 0x14 | 4 s |
| 6 | All red | 10 0100 | 0x24 | 2 s |

The cycle time is the sum of the step durations:

$$T_{cycle} = \sum_{i=1}^{N} t_i = 30 + 4 + 2 + 30 + 4 + 2 = 72\ \text{s}$$

The fraction of the cycle that output $k$ is ON, where $S_k$ is the set of steps in which the output is ON:

$$D_k = \frac{1}{T_{cycle}} \sum_{i \in S_k} t_i$$

**Output**

North-south green (O0) is ON only in step 1, so $D_{O0} = 30 / 72 \approx 41.7\%$. The all-red clearance (steps 3 and 6) occupies $4 / 72 \approx 5.6\%$ of the cycle.

**Important:** This example illustrates the technique only. Real traffic signals require conflict monitors, safety-rated or certified hardware, and compliance with local traffic engineering standards. A sequencer table alone is not a safety function.

---

### Drum Instructions on Other Platforms

| Platform | Facility | Notes |
| --- | --- | --- |
| Allen-Bradley Logix5000 | `SQO`, `SQI`, `SQL` | `CONTROL` structure, array-based tables |
| Allen-Bradley SLC 500, MicroLogix, PLC-5 | `SQO`, `SQI`, `SQC`, `SQL` | File-based addressing (for example, `#N7:0`). Word length is 16 bits. Step 0 convention applies |
| AutomationDirect DirectLOGIC (DL05/DL06/DL205/DL405) | Drum instructions (timed drum, event drum, and masked variants, for example `DRUM`, `EDRUM`, `MDRMD`, `MDRMW`) | [Unverified] Names and limits (such as the number of steps and outputs per drum) vary by CPU model. Confirm in the instruction reference |
| Mitsubishi FX series | `ABSD` (absolute drum sequencer) and `INCD` (incremental drum sequencer) | Counter-driven. A counter's current value is compared with table entries to switch outputs (ABSD uses ON/OFF values per output, INCD steps through table values). Verify operand layout and model support in the programming manual |
| Siemens S7-1200/S7-1500 | No dedicated sequencer instruction | Implement with arrays in a data block and indirect addressing, or use S7-GRAPH (where available) for step chains |
| IEC 61131-3 / CODESYS | None in the standard | Build with arrays and `CASE`, or use Sequential Function Chart (SFC) |

**Important:** Concepts transfer between platforms, but the details differ. These differences include advance trigger (edge vs. level vs. counter), step 0 behavior, wrap behavior, mask availability, output handling when the sequencer stops, and whether the table is a data table, an array, or instruction operands. Logic ported from one platform to another must be re-verified.

---

### Generic Sequencer in Structured Text

When a platform has no sequencer instruction, or the application needs special behavior, a function block built from an array, an index, and a mask reproduces the standard behavior and makes every rule explicit.

#### Reusable Function Block

```pascal
FUNCTION_BLOCK FB_DrumSeq
VAR_INPUT
    xAdvance    : BOOL;     // Rising edge advances one step
    xReset      : BOOL;     // Returns to step 0
    iLength     : INT;      // Number of steps (1..31)
    wMask       : WORD;     // 1 = this bit may be changed
    xWrapToZero : BOOL;     // TRUE: after last step return to 0; FALSE: wrap to step 1
END_VAR
VAR_IN_OUT
    aPattern    : ARRAY[0..31] OF WORD;
END_VAR
VAR_OUTPUT
    iPos        : INT;      // Current step
    xAtLast     : BOOL;     // TRUE while at the last step
    xStepped    : BOOL;     // One-scan pulse after the position changes
    xCycleDone  : BOOL;     // One-scan pulse when the cycle wraps
    xError      : BOOL;     // Invalid length or position
    wOut        : WORD;     // Masked destination word
END_VAR
VAR
    fbEdge      : R_TRIG;
END_VAR

fbEdge(CLK := xAdvance);

xStepped   := FALSE;
xCycleDone := FALSE;

xError := (iLength < 1) OR (iLength > 31) OR (iPos < 0) OR (iPos > iLength);

IF xReset THEN
    iPos    := 0;
    xAtLast := FALSE;
ELSIF (NOT xError) AND fbEdge.Q THEN
    IF iPos >= iLength THEN
        xCycleDone := TRUE;
        IF xWrapToZero THEN
            iPos := 0;
        ELSE
            iPos := 1;
        END_IF
    ELSE
        iPos := iPos + 1;
    END_IF
    xStepped := TRUE;
    xAtLast  := (iPos = iLength);
END_IF

IF NOT xError THEN
    // Masked update: only mask bits are changed
    wOut := (wOut AND NOT wMask) OR (aPattern[iPos] AND wMask);
END_IF
END_FUNCTION_BLOCK
```

**Key Points**

- The `R_TRIG` inside the block makes the advance edge-triggered, as in the standard sequencer instructions.
- `xError` blocks the update when the length or position is invalid. This mirrors the error bit on commercial instructions.
- Unlike a classic SQO, which transfers data only when it advances, this block refreshes the destination from the current step every call. Because the mask protects the other bits, the result is equivalent for the masked bits and also recovers automatically after a mode change.
- Array bounds of an `IN_OUT` parameter must match the caller's array type. Adjust the constant 31 to the maximum table size.

#### Application: Event Drum with Dwell and Watchdog

```pascal
PROGRAM BatchSequence
VAR
    fbSeq        : FB_DrumSeq;
    fbDwell      : TON;
    fbWatchdog   : TON;

    aPattern     : ARRAY[0..31] OF WORD :=
        [16#0000, 16#0081, 16#0082, 16#0084, 16#008C, 16#00B0, 16#00D0];
    aExpect      : ARRAY[0..31] OF WORD :=
        [16#0000, 16#0001, 16#0003, 16#0003, 16#0007, 16#000C, 16#000C];
    aDwell       : ARRAY[0..31] OF TIME :=
        [T#0s, T#0s, T#0s, T#30s, T#60s, T#0s, T#20s];
    aTimeout     : ARRAY[0..31] OF TIME :=
        [T#0s, T#120s, T#120s, T#60s, T#300s, T#180s, T#60s];

    wInputs      : WORD;
    wOutputs     : WORD;
    xStartPB     : BOOL;
    xReset       : BOOL;
    xRun         : BOOL;
    xEventOK     : BOOL;
    xAdvanceCmd  : BOOL;
    xStepFault   : BOOL;
END_VAR

// Pack inputs into a word (bit 0 = Level A, bit 1 = Level B, bit 2 = Temp OK, bit 3 = Tank empty)
wInputs.0 := xLevelA;
wInputs.1 := xLevelB;
wInputs.2 := xTempOK;
wInputs.3 := xTankEmpty;

// Does the process match the expected state for the current step?
xEventOK := ((wInputs AND 16#000F) = (aExpect[fbSeq.iPos] AND 16#000F));

// Dwell timer: restarts after every step change
fbDwell(
    IN := xRun AND (fbSeq.iPos >= 1) AND xEventOK AND (NOT fbSeq.xStepped),
    PT := aDwell[fbSeq.iPos]
);

// Advance: dwell complete, or start pushbutton at idle
xAdvanceCmd := fbDwell.Q OR ((fbSeq.iPos = 0) AND xStartPB AND xRun);

// Step watchdog: fault if a step takes too long
fbWatchdog(
    IN := xRun AND (fbSeq.iPos >= 1) AND (NOT fbSeq.xStepped),
    PT := aTimeout[fbSeq.iPos]
);
xStepFault := fbWatchdog.Q;

fbSeq(
    xAdvance    := xAdvanceCmd,
    xReset      := xReset OR xStepFault OR (NOT xRun),
    iLength     := 6,
    wMask       := 16#00FF,
    xWrapToZero := TRUE,
    aPattern    := aPattern
);

wOutputs := fbSeq.wOut;

xFillValveA := wOutputs.0;
xFillValveB := wOutputs.1;
xAgitator   := wOutputs.2;
xHeater     := wOutputs.3;
xDrainValve := wOutputs.4;
xTransferP  := wOutputs.5;
xRinseValve := wOutputs.6;
xCycleLamp  := wOutputs.7;
```

**How the timing works**

1. In the scan where the dwell timer reaches its preset, `fbDwell.Q` rises. The block advances and `xStepped` goes TRUE.
2. In the next scan, `xStepped` forces the dwell timer's `IN` to FALSE. The timer resets, its `Q` falls, and the advance input produces a clean falling edge.
3. In the following scan, the timer starts timing for the new step. A step therefore lasts at least two scans plus its dwell time. A dwell of `T#0s` means the step completes as soon as its event condition is TRUE.

[Inference] The behavior of a timer with `PT := T#0s` (output follows input immediately) matches the typical IEC `TON` definition, but verify it on the target runtime.

**Output safety policy:** A reset or watchdog fault returns the position to step 0, whose pattern is all off. Decide explicitly for each process whether "all outputs off" is a safe state. Some processes (for example, agitator stop with product inside, or a heater already ON) need a different fail-safe state or a sequence for an orderly shutdown.

---

### Electronic Cam (Position-Based Drum)

A count- or angle-based drum replaces mechanical cam limit switches. Each output has an **ON angle** and an **OFF angle** around a revolution. The program (or a high-speed counter's compare function) turns the output ON when the machine angle lies inside the window.

#### Angle from an Encoder Count

For an encoder with $CPR$ counts per revolution (pulses per revolution times the quadrature multiplier), and a counter value $N$:

$$\theta = \frac{N \bmod CPR}{CPR} \times 360^\circ$$

#### Window Test, Including Wrap Through 0°

| Window Type | Condition for Output ON |
| --- | --- |
| $\theta_{on} < \theta_{off}$ | $\theta_{on} \leq \theta < \theta_{off}$ |
| $\theta_{on} > \theta_{off}$ (window crosses 0° or 360°) | $\theta \geq \theta_{on}$ **or** $\theta < \theta_{off}$ |

#### Lead Compensation for Actuator Delay

An actuator needs time $t_{delay}$ to respond. At shaft speed $n$ (RPM), the angular speed is:

$$\omega = 6\,n\ \ \text{degrees per second}$$

and the switching angles are advanced by:

$$\theta_{lead} = \omega \, t_{delay} = 6\,n\,t_{delay}$$

**Example:** $n = 120\ \text{RPM}$ and $t_{delay} = 20\ \text{ms}$ give $\theta_{lead} = 6 \times 120 \times 0.020 = 14.4^\circ$.

#### Structured Text Implementation

```pascal
FUNCTION F_CamWindow : BOOL
VAR_INPUT
    rTheta : REAL;    // Current angle, 0..360
    rOn    : REAL;    // ON angle, 0..360
    rOff   : REAL;    // OFF angle, 0..360
END_VAR

IF rOn < rOff THEN
    F_CamWindow := (rTheta >= rOn) AND (rTheta < rOff);
ELSE
    F_CamWindow := (rTheta >= rOn) OR (rTheta < rOff);
END_IF
END_FUNCTION
```

```pascal
// Per execution (periodic task)
diCountNow  := diCountRaw;                                   // One snapshot per cycle
rTheta      := (DINT_TO_REAL(diCountNow MOD diCpr) / DINT_TO_REAL(diCpr)) * 360.0;

rLead       := 6.0 * rSpeedRpm * rDelayS;                    // Degrees of lead

FOR i := 0 TO 7 DO
    rOnAdj  := aOnAngle[i]  - rLead;
    rOffAdj := aOffAngle[i] - rLead;
    // Normalize to 0..360
    IF rOnAdj  < 0.0 THEN rOnAdj  := rOnAdj  + 360.0; END_IF
    IF rOffAdj < 0.0 THEN rOffAdj := rOffAdj + 360.0; END_IF
    aCamOut[i] := F_CamWindow(rTheta, rOnAdj, rOffAdj);
END_FOR
```

**Important:** A software-evaluated cam is limited by the task period. At speed $v$, the position uncertainty from a task period $T_{task}$ is about $v \times T_{task}$. For time-critical outputs, use the hardware compare and direct-output features of a high-speed counter. [Inference] The software cam is appropriate for slow machines or non-critical outputs.

---

### Sequencer vs. Other Control Structures

| Criterion | Sequencer/Drum | `CASE` State Machine | Sequential Function Chart (SFC) |
| --- | --- | --- | --- |
| Best for | Fixed patterns of many outputs per step | Irregular logic, branching, special conditions | Parallel branches, step-and-transition documentation |
| Data-driven (edit by table) | Yes | No (logic in code) | No |
| Branching and jumps | Awkward (move the position pointer) | Natural | Natural |
| Parallel sequences | Needs several instances | Needs several state machines | Native |
| Documentation by pattern table | Excellent | Moderate | Excellent (graphical) |
| Runtime editing of recipes | Easy | Hard | Hard |
| Risk of hidden stalls | Edge-triggered advance, repeated conditions | Missing transition | Missing transition |

**Guidance**

- Use a sequencer when the process is a **fixed linear series of output patterns** and tables are edited by operators or recipes.
- Use a state machine or SFC when the process branches, loops with conditions, or has many exceptions.
- Combine them: a state machine decides **which recipe table** runs, and the sequencer executes it.

---

### Design Techniques

#### Start-Up, Reset, and Position Management

| Technique | Description | Caution |
| --- | --- | --- |
| Idle at step 0 | Step 0 holds a safe or "all off" pattern | Make sure that the pattern really is a safe state for the process |
| Controlled reset | Reset the position (`RES` on a control tag, or a write of 0) only under defined conditions | Resetting mid-cycle can leave product, pressure, or motion in an unknown state |
| Position retention | Keep the position through a power loss | The process state may no longer match the stored step. Validate the inputs against the expected pattern on start-up before resuming |
| Jump (skip) | Write a new value to `.POS` to branch | Keep the value in range. An out-of-range position sets the error bit on commercial instructions |
| Recipe selection | Copy a recipe table into the active array when idle | Never overwrite the active table during a running cycle |

#### Preventing Stalls and Double Steps

| Problem | Cause | Remedy |
| --- | --- | --- |
| Sequence stops advancing | The rung driving the advance stays TRUE across steps, so no FALSE → TRUE edge occurs | Restart the dwell timer on each step change, or provide a one-scan gap |
| Two steps in one scan | The next step's condition is already TRUE | Add a minimum-dwell timer or a one-scan lockout after each advance |
| Skipped step | A noisy input briefly matches the condition | Use a short on-delay on the event condition, or the dwell timer |

#### Fault Handling

- Add a **step watchdog** (a timeout per step) so a stuck sensor or valve leads to an alarm and a defined shutdown, not an infinite wait.
- Provide **manual, hold, and abort** modes. In hold, freeze the position and outputs. In abort, run a defined shutdown sequence.
- Treat `.ER` (or `xError`) as an alarm. It means the table length or position is invalid.
- Display the **step number and step name** on the HMI. Operators and technicians need to see where the sequence is waiting and why.

#### Table Layout and Memory

For a table with $N$ steps and $m$ parallel word columns (patterns, expected inputs, dwell times, timeouts), the memory is:

$$M = (N + 1) \times m \times s$$

where $s$ is the size of each word in bytes and the extra row is step 0.

**Example:** $N = 20$, $m = 4$ columns, 4-byte `DINT`/`TIME` entries gives $M = 21 \times 4 \times 4 = 336$ bytes.

---

### Using the Mask Effectively

| Use of the Mask | Mask Value | Effect |
| --- | --- | --- |
| Sequencer owns the full word | `16#FFFF` | All 16 bits come from the table |
| Sequencer owns the low byte only | `16#00FF` | Upper byte stays under other logic |
| Share one word between two sequencers | `16#00FF` and `16#FF00` | Each sequencer changes only its own half |
| Exclude a manual-override bit | `16#7FFF` | Bit 15 is never changed by the sequencer |
| Use as a step-input compare filter (SQI/SQC) | Selects which inputs matter | Bits with mask 0 are ignored in the comparison |

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Sequencer never moves | Advance rung never goes FALSE → TRUE; rung held TRUE; sequencer disabled | Watch the rung state and the enable bit online. Look for latched advance logic |
| Sequencer stalls at one step | Event condition never true; wrong expected pattern or mask; stuck sensor | Compare the masked inputs with the masked expected value for that step |
| Steps skip too fast | Next step's condition already TRUE; no minimum dwell | Add a dwell timer that restarts on step change |
| Wrong outputs energized | Wrong bit mapping between the destination word and physical outputs; wrong hex value | Convert each table word to binary and compare with the output map |
| Other outputs in the word change | Mask too wide, or another routine also writes the word | Narrow the mask; keep a single writer per bit |
| Error bit set | Length zero or negative; position out of range; array too short | Check `.LEN`, `.POS`, and the array size |
| Sequencer restarts at the wrong step after power loss | Position retention not as expected | Review retentive memory settings and add a start-up validation |
| Behavior differs after porting to another platform | Different step 0, wrap, done bit, or edge semantics | Re-verify against the new vendor's manual and re-test |
| Timed sequence drifts from its target duration | Timer resolution, scan time, or per-step overhead | Measure the total cycle time and compare with $T_{cycle}$ |
| Position changes by itself | Another rung writes `.POS` | Cross-reference all writers to the control tag |

---

### Best Practices

**Key Points**

- Keep the pattern tables, expected-input tables, and timing tables **in one place**, with a comment describing every step.
- Name each step. Store the step names in a string array so the HMI can show "Step 4: Heat and mix".
- Use the **mask** deliberately, and assign one writer per output bit.
- Make advance conditions **edge-safe**. Ensure that the advance rung returns to FALSE between steps.
- Add a **watchdog** timer per step and a defined fault response.
- Define the **step 0 pattern** as a safe state, and decide what happens to a running process on reset or power loss.
- Provide **manual step, hold, and abort** modes for commissioning and recovery, and interlock them so they cannot bypass safety.
- Keep **interlocks and safety functions outside the sequencer**. A table in memory is not a protective device. Hardwired or safety-rated logic must stop unsafe actions even if the table is wrong.
- Validate recipe or table edits (range check, step count, mask) before they become active.
- Use **SQL (teach mode)** or a record function to capture patterns from the real machine, then review them in the table.
- Simulate full cycles, including wrap, reset, and out-of-range positions, before commissioning.
- Treat vendor-specific semantics (step 0, wrap, done bit timing, error handling) as documented platform behavior and re-verify them when porting.

---

### Practice Exercises

1. **Mask arithmetic.** A destination word holds `16#F5`. A sequencer with mask `16#0F` transfers the pattern `16#0A`. Calculate the new destination value.
2. **Duty cycle.** For the signal-light drum in Worked Example 2, compute the percentage of the cycle that the east-west red lamp (O5) is ON.
3. **Pattern table.** Build a 5-step table for a conveyor line with outputs: infeed (O0), diverter (O1), stacker (O2), lamp (O3). Write the binary and hex words.
4. **Stall analysis.** An event drum has two consecutive steps that expect the same input pattern. Explain why an edge-triggered sequencer would stall, and propose two remedies.
5. **Lead angle.** A cutter must fire with a 15 ms actuator delay on a shaft turning at 300 RPM. Compute the lead angle, and state the adjusted ON angle if the nominal ON angle is 10°.
6. **Window wrap.** An output must be ON from 340° to 25° on a rotary table. Write the window test and evaluate it for $\theta = 355^\circ$, $10^\circ$, and $100^\circ$.
7. **Memory sizing.** Compute the memory needed for a 40-step table with four 4-byte columns.
8. **Fault design.** Describe a step-watchdog and recovery strategy for a heating step in which the temperature never reaches the setpoint.

**Example (Exercise 1 Solution)**

$$Dest_{new} = (16\#F5 \wedge \lnot 16\#0F) \vee (16\#0A \wedge 16\#0F) = 16\#F0 \vee 16\#0A = 16\#FA$$

**Example (Exercise 2 Solution)**

East-west red is ON in steps 1, 2, and 3 (30 + 4 + 2 = 36 s) out of 72 s, so $D_{O5} = 36 / 72 = 50\%$.

**Example (Exercise 5 Solution)**

$$\theta_{lead} = 6 \times 300 \times 0.015 = 27^\circ$$

The adjusted ON angle is $10^\circ - 27^\circ = -17^\circ$, which normalizes to $343^\circ$. The window then wraps through 0°, so the wrap form of the window test must be used.

**Example (Exercise 6 Solution)**

Since $\theta_{on} = 340^\circ > \theta_{off} = 25^\circ$, the output is ON when $\theta \geq 340^\circ$ or $\theta < 25^\circ$. At $355^\circ$ the output is ON, at $10^\circ$ it is ON, and at $100^\circ$ it is OFF.

---

**Conclusion**

Sequencer and drum instructions turn a repeating series of output patterns into a table that is stepped by time, process events, or machine position. A well-built sequencer has clear tables, a deliberate mask, an edge-safe advance, a safe step 0, a per-step watchdog, and visible step status for operators. Instruction names and details (step 0, wrap, done-bit timing, error handling, edge semantics) differ across vendors and must be verified in the controller's documentation. Where no instruction exists, the same behavior can be built from arrays, an index, and a masked update. Sequencer tables must never replace independent interlocks and safety functions.

---

**Related Topics**

- Timers (TON, TOF, RTO) and Per-Step Timing
- Counters and Counter-Driven Steps
- High-Speed Counters and Compare Outputs
- Rising-Edge and Falling-Edge Detection (One-Shot Instructions)
- Indirect Addressing and Array Handling in PLCs
- Bit Masking and Word Manipulation (AND, OR, XOR, MOV with Mask)
- State Machines and `CASE` Structures
- Sequential Function Chart (SFC) and S7-GRAPH
- Recipe Management and HMI Table Editing
- Machine Modes (Auto, Manual, Hold, Abort) and Fault Handling
- Electronic Cams and Motion Profiles