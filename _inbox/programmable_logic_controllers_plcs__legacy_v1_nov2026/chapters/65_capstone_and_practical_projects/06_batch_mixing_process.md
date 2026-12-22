## Batch Mixing Process


### Overview and Learning Objectives

A batch mixing process combines measured quantities of two or more ingredients in a vessel, conditions them (agitation, heating), and then discharges the finished product before the next batch begins. It is a standard capstone project because it exercises every core PLC skill: discrete sequencing, analog scaling, closed-loop and on/off control, timers, interlocks, alarms, recipe handling, and operator interaction.

This reference builds a complete two-ingredient, weigh-based batch mixer with optional heating. It covers the process description, I/O design, state-machine architecture, IEC 61131-3 Structured Text code, ladder equivalents, dosing mathematics, safety layers, HMI design, testing, and commissioning.

After working through this material you should be able to:

- Translate a process description into a control narrative and a state machine.
- Design an I/O list and scale analog signals with fault detection.
- Implement a reusable weigh-dosing function block with in-flight compensation.
- Build interlocks, alarms, hold/abort/reset behavior, and a batch record.
- Test the program against a simulated plant before commissioning.

**Key Points**

- A batch process is a finite sequence with a defined start and end. A continuous process has no such sequence.
- State-machine design (one active state, explicit transitions) keeps batch logic testable and predictable.
- Dosing by weight with learned in-flight compensation is more accurate than dosing by time or by level.
- Safety-critical protection (E-stop, over-temperature, overfill) must be independent of the standard PLC program.
- Always design for abnormal paths (hold, abort, fault, power loss), not only the normal sequence.

---

### Process Description

The project is a single-vessel mixer with these equipment items:

| Tag | Equipment | Function |
| --- | --- | --- |
| T-101 | Mixing tank on load cells | Holds the batch (maximum 450 kg working capacity in this design) |
| XV-101 | On/off fill valve, Ingredient A | Admits ingredient A from supply |
| XV-102 | On/off fill valve, Ingredient B | Admits ingredient B from supply |
| M-101 | Agitator motor | Mixes contents (across-the-line or VFD) |
| E-101 | Electric immersion heater (15 kW) | Raises and maintains temperature |
| XV-103 | On/off discharge valve | Empties tank to the downstream process |
| WT-101 | Weighing transmitter (load cells) | Measures gross weight, 0–500 kg |
| TT-101 | Temperature transmitter (RTD) | Measures liquid temperature, 0–150 °C |
| LSH-101 | High-level switch | Independent overfill detection |
| LSL-101 | Low-level switch | Confirms tank empty |

Ingredient A and B are liquids supplied under pressure or by gravity from upstream sources. Flow rate is not measured directly. Quantity is determined by the change in tank weight.

---

### Control Narrative

The control narrative is the written specification of what the controller must do. Writing it first prevents the "code first, think later" failure mode.

1. **Ready check.** The operator selects a recipe. The system is *Ready* only if the E-stop circuit is healthy, all signals are valid, the tank is empty (LSL-101 active and weight at or below the empty band), the high-level switch is clear, the agitator overload is healthy, and the recipe passes validation.
2. **Start.** The operator presses Start. The active recipe is latched (a copy is taken so mid-batch edits cannot change the running batch), the scale is tared, and the batch ID is assigned.
3. **Charge A.** XV-101 opens until net weight reaches the cutoff weight (target minus learned in-flight quantity). The valve closes, a settling timer runs, and the final weight is checked against tolerance.
4. **Charge B.** XV-102 opens until the net weight reaches the actual A weight plus the B target, with the same cutoff, settle, and tolerance logic. The agitator starts automatically once the paddles are covered.
5. **Heat (optional).** If the recipe enables heating, the heater is energized (agitator running, minimum liquid cover, no over-temperature) until the temperature reaches the setpoint.
6. **Mix.** The agitator runs for the recipe mix time. The heater cycles with hysteresis to maintain temperature if heating is enabled.
7. **Discharge.** If the downstream process is ready, XV-103 opens. The agitator runs until the liquid drops below paddle cover. Discharge ends when the tank is confirmed empty (low-level switch plus weight, debounced).
8. **Complete.** The batch record is finalized. The operator presses Reset to return to Idle.
9. **Abnormal handling.** *Hold* closes valves and stops the heater but retains the sequence position, and Start resumes. *Abort* terminates the batch. Any *fault* or E-stop drives outputs to the safe state and requires a deliberate reset after the cause clears.

---

### Process Schematic

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 480" width="100%" role="img" font-family="sans-serif" font-size="12">
<title>Batch mixing process equipment schematic (svg_diagram)</title>
<text x="30" y="24" font-size="15" font-weight="bold" fill="currentColor">Batch Mixing Process: Equipment Schematic (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<rect x="30" y="45" width="110" height="50" />
<rect x="30" y="115" width="110" height="50" />
<polyline points="140,70 360,70 360,170" />
<polyline points="140,140 330,140 330,170" />
<polygon points="238,60 238,80 262,60 262,80" />
<polygon points="218,130 218,150 242,130 242,150" />
<rect x="300" y="170" width="220" height="200" />
<rect x="390" y="95" width="40" height="30" />
<line x1="410" y1="125" x2="410" y2="335" />
<line x1="375" y1="335" x2="445" y2="335" stroke-width="4" />
<rect x="330" y="350" width="160" height="8" stroke-dasharray="4 3" />
<line x1="520" y1="205" x2="544" y2="205" />
<line x1="520" y1="270" x2="544" y2="270" />
<line x1="520" y1="345" x2="544" y2="345" />
<circle cx="560" cy="205" r="16" />
<circle cx="560" cy="270" r="16" />
<circle cx="560" cy="345" r="16" />
<rect x="315" y="374" width="40" height="14" />
<rect x="465" y="374" width="40" height="14" />
<polyline points="410,370 410,440 620,440" />
<polygon points="398,388 422,388 398,412 422,412" />
<rect x="620" y="420" width="110" height="40" />
</g>
<g fill="currentColor" stroke="none">
<text x="85" y="74" text-anchor="middle">Supply A</text>
<text x="85" y="144" text-anchor="middle">Supply B</text>
<text x="250" y="52" text-anchor="middle">XV-101</text>
<text x="230" y="122" text-anchor="middle">XV-102</text>
<text x="355" y="200" text-anchor="middle">T-101</text>
<text x="355" y="218" text-anchor="middle">Mixing tank</text>
<text x="410" y="114" text-anchor="middle" font-size="11">M-101</text>
<text x="440" y="114">Agitator</text>
<text x="325" y="358" text-anchor="end" font-size="11">E-101 heater</text>
<text x="560" y="209" text-anchor="middle" font-size="10">LSH</text>
<text x="560" y="274" text-anchor="middle" font-size="10">TT</text>
<text x="560" y="349" text-anchor="middle" font-size="10">LSL</text>
<text x="584" y="209">LSH-101 high level</text>
<text x="584" y="274">TT-101 temperature</text>
<text x="584" y="349">LSL-101 tank empty</text>
<text x="355" y="404" text-anchor="end">WT-101 load cells</text>
<text x="430" y="404">XV-103</text>
<text x="675" y="444" text-anchor="middle">Downstream</text>
<text x="30" y="470" font-size="11">XV on/off valve | M motor | E heater | TT temp. transmitter | LSH/LSL level switches | WT weigh transmitter</text>
</g>
</svg>

---

### Instrumentation and I/O List

Good I/O design starts with the *fail-safe convention*: a broken wire or lost power should produce the safer reading or state.

#### Digital Inputs

| Tag | Description | Convention |
| --- | --- | --- |
| `I_EStopOK` | E-stop chain / safety relay feedback | TRUE = healthy (normally closed chain) |
| `I_StartPB` | Start / resume pushbutton | Normally open |
| `I_HoldPB` | Hold pushbutton | Normally open |
| `I_AbortPB` | Abort pushbutton | Normally open |
| `I_ResetPB` | Reset pushbutton | Normally open |
| `I_LSH_Full` | High-level switch | TRUE = liquid at high level |
| `I_LSL_Empty` | Low-level switch | TRUE = tank empty (a wire break reads "not empty", which is the cautious reading) |
| `I_AgitRunFB` | Agitator running feedback (contactor auxiliary or VFD run) | TRUE = running |
| `I_AgitOverloadOK` | Motor overload relay | TRUE = healthy |
| `I_DownstreamRdy` | Downstream permissive | TRUE = ready to receive |

#### Analog Inputs

| Tag | Description | Signal | Engineering range |
| --- | --- | --- | --- |
| `I_WT_Raw` | Weighing transmitter | 4–20 mA | 0–500 kg |
| `I_TT_Raw` | RTD temperature transmitter | 4–20 mA | 0–150 °C |

#### Digital Outputs

| Tag | Description |
| --- | --- |
| `Q_XV101_FillA` | Fill valve A solenoid |
| `Q_XV102_FillB` | Fill valve B solenoid |
| `Q_XV103_Disch` | Discharge valve solenoid |
| `Q_M101_Agit` | Agitator contactor |
| `Q_E101_Heater` | Heater contactor or solid-state relay |
| `Q_LampGreen`, `Q_LampAmber`, `Q_LampRed` | Running, held/complete, and fault/aborted indication |

Sizing note: this design needs about 10 digital inputs, 8 digital outputs, and 2 analog inputs. Platform-specific module selection varies by vendor.

---

### Control Architecture and ISA-88 Mapping

ISA-88 (IEC 61512) is the standard model for batch control. It separates *what is made* (the recipe) from *the equipment that makes it* and defines a hierarchy for both. Mapping a small project to it builds habits that scale to larger plants.

**Physical model mapping**

| ISA-88 level | This project |
| --- | --- |
| Process cell | Mixing line |
| Unit | Mixer T-101 |
| Equipment module | Dosing A, Dosing B, Agitation, Heating, Discharge |
| Control module | XV-101, XV-102, XV-103, M-101, E-101, TT-101, WT-101 |

**Procedural model mapping**

| ISA-88 level | This project |
| --- | --- |
| Procedure / Unit procedure | Make one batch |
| Operation | Charge, Condition, Discharge |
| Phase | Charge A, Charge B, Heat, Mix, Discharge |

**Recipe separation.** The `ST_Recipe` structure (parameters such as targets, temperature, and mix time) is kept apart from the sequence logic. Changing the product means changing parameters, not code.

---

### State Machine Design

A *state machine* has exactly one active state at a time, and the program changes state only through explicitly coded transitions. This makes the behavior easy to test (each transition is a test case) and easy to diagnose (the state number tells you where the process is).

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> Running: Start with ready and valid recipe
    state Running {
        [*] --> FILL_A
        FILL_A --> FILL_B: Dose A in tolerance
        FILL_B --> HEAT: Dose B ok, heating enabled
        FILL_B --> MIX: Dose B ok, no heating
        HEAT --> MIX: Temperature at setpoint
        MIX --> DISCHARGE: Mix time elapsed
    }
    Running --> COMPLETE: Tank empty confirmed
    Running --> FAULT: Fault or E-stop
    Running --> ABORTED: Operator abort
    COMPLETE --> IDLE: Reset
    FAULT --> IDLE: Reset with cause cleared
    ABORTED --> IDLE: Reset
```

**Hold as an overlay.** *Hold* is implemented as a boolean flag (`bHeld`) that pauses outputs while the current state is retained. This avoids duplicating every active state with a "held" twin. Resuming simply clears the flag.

**Design decisions**

- Entering FAULT or ABORTED leaves product in the tank. The Ready check requires an empty tank, so a manual drain procedure (or a manual mode) is required in practice.
- A hold during mixing restarts the mix timer. This is a conservative choice that guarantees the minimum mix duration.
- Faults latch. Clearing the physical cause does not automatically restart anything.

---

### Data Structures

Enumerations, structures, and constants make the code self-documenting. Enumeration syntax varies by platform. On platforms without native enumerations, use named INT constants.

```iecst
TYPE E_BatchState :
(
    IDLE      := 0,
    FILL_A    := 10,
    FILL_B    := 20,
    HEAT      := 30,
    MIX       := 40,
    DISCHARGE := 50,
    COMPLETE  := 60,
    ABORTED   := 90,
    FAULT     := 99
);
END_TYPE
```

```iecst
TYPE ST_Recipe :
STRUCT
    sName          : STRING[32];
    rTargetA_kg    : REAL;     // Ingredient A mass to add
    rTargetB_kg    : REAL;     // Ingredient B mass to add
    rTolerance_pct : REAL;     // Accepted dose error, % of each target
    bHeatEnable    : BOOL;
    rTempSP_C      : REAL;     // Temperature setpoint
    rTempBand_C    : REAL;     // Heater hysteresis band
    tMixTime       : TIME;     // Mix duration
END_STRUCT
END_TYPE
```

```iecst
TYPE ST_BatchRecord :
STRUCT
    udiBatchID   : UDINT;
    sRecipeName  : STRING[32];
    dtStart      : DATE_AND_TIME;
    dtEnd        : DATE_AND_TIME;
    rTargetA_kg  : REAL;
    rActualA_kg  : REAL;
    rTargetB_kg  : REAL;
    rActualB_kg  : REAL;
    rMaxTemp_C   : REAL;
    rEndTemp_C   : REAL;
    tMixActual   : TIME;
    wFaultCode   : WORD;
    sResult      : STRING[16];   // RUNNING, COMPLETE, ABORTED, FAULT
END_STRUCT
END_TYPE
```

```iecst
VAR_GLOBAL CONSTANT
    c_MaxBatch_kg   : REAL := 450.0;  // Maximum total batch mass
    c_EmptyBand_kg  : REAL := 2.0;    // Weight at or below this counts as empty
    c_MinAgitWt_kg  : REAL := 40.0;   // Paddle cover weight
    c_AgitHyst_kg   : REAL := 3.0;    // Hysteresis for paddle cover
    c_MinHeatWt_kg  : REAL := 60.0;   // Heater element cover weight
    c_TempMaxSP_C   : REAL := 80.0;   // Highest allowed recipe setpoint
    c_TempHiLimit_C : REAL := 90.0;   // Software over-temperature trip
END_VAR
```

---

### Analog Signal Conditioning

A 4–20 mA signal is converted by the analog input module to an integer count. The *linear scaling equation* maps counts to engineering units:

$$EU = EU_{min} + \frac{raw - raw_{min}}{raw_{max} - raw_{min}}\,(EU_{max} - EU_{min})$$

For many Siemens-style modules, 4 mA corresponds to approximately 5530 counts and 20 mA to 27648 counts. Counts differ by vendor and module configuration, so confirm them in the module datasheet.

**Example**

A weighing transmitter reports $raw = 16589$ with $raw_{min} = 5530$, $raw_{max} = 27648$, and a 0–500 kg range:

$$EU = 0 + \frac{16589 - 5530}{27648 - 5530}\times 500 = \frac{11059}{22118}\times 500 = 250.0\ \text{kg}$$

**Wire-break and over-range detection.** A raw value well below the 4 mA count indicates a broken loop. A NAMUR NE43-style convention treats currents below 3.6 mA or above 21 mA as failure. At 27648 counts for 20 mA, those limits are about 4977 and 29030 counts.

```iecst
FUNCTION F_Scale : REAL
VAR_INPUT
    iRaw    : INT;
    iRawMin : INT;
    iRawMax : INT;
    rEuMin  : REAL;
    rEuMax  : REAL;
END_VAR

F_Scale := rEuMin + (INT_TO_REAL(iRaw - iRawMin)
           / INT_TO_REAL(iRawMax - iRawMin)) * (rEuMax - rEuMin);
```

The validity check (`bScaleOK`) is used both as a Ready permissive and as a fault condition during a batch. Without it, a broken load-cell cable would read zero weight and the valve would stay open indefinitely.

---

### Dosing Algorithm

#### Why Weigh-Based Dosing With In-Flight Compensation

Dosing by weight is independent of fluid density, supply pressure, and valve wear. The one systematic error is *in-flight material*: liquid already past the valve when the close command is issued, plus the weighing delay from signal filtering and scan time. The in-flight quantity is approximately:

$$m_{inflight} \approx Q_{flow}\,(t_{scan} + t_{filter} + t_{valve})$$

where $Q_{flow}$ is the mass flow rate, $t_{scan}$ the PLC scan time, $t_{filter}$ the weighing transmitter filter delay, and $t_{valve}$ the valve closing time.

**Example:** with $Q_{flow} = 2$ kg/s, $t_{scan} = 0.01$ s, $t_{filter} = 0.2$ s, and $t_{valve} = 0.5$ s, the in-flight quantity is about $2 \times 0.71 = 1.42$ kg.

#### Cutoff Weight

The valve is commanded closed when net weight reaches the *cutoff weight*:

$$W_{cutoff} = W_{target} - m_{inflight}$$

#### Adaptive Learning

The in-flight value drifts with supply pressure, viscosity, and valve wear. After every dose, the controller measures the actual in-flight quantity as the weight gained after the close command, then updates its estimate with an exponentially weighted filter:

$$m_{inflight,new} = (1-\alpha)\,m_{inflight,old} + \alpha\,(W_{final} - W_{atclose})$$

where $\alpha$ (0 to 1) is the learning rate. A value around 0.2 to 0.3 balances responsiveness against noise sensitivity.

**Example**

Target net weight is 200.0 kg, learned in-flight is 2.2 kg, and $\alpha = 0.3$. The cutoff is $200.0 - 2.2 = 197.8$ kg. The valve closes at 197.9 kg and the weight settles at 200.4 kg, so the measured in-flight is $200.4 - 197.9 = 2.5$ kg:

$$m_{inflight,new} = 0.7 \times 2.2 + 0.3 \times 2.5 = 2.29\ \text{kg}$$

#### Absolute Targets

`FB_Dose` takes an *absolute net-weight target* instead of "amount to add." Resuming after a hold then needs no remaining-quantity bookkeeping: the block opens the valve until the absolute target is reached. For Ingredient B, the absolute target is the *actual* A weight plus the B target, which preserves the A:B ratio even when A landed slightly off target.

```mermaid
flowchart TD
    S0["Step 0: cutoff = target - in-flight"] --> Q1{"Weight at or above cutoff?"}
    Q1 -- Yes --> S20
    Q1 -- No --> S10["Step 10: valve open, monitor weight"]
    S10 --> Q2{"Weight at or above cutoff?"}
    Q2 -- "No, keep dosing" --> S10
    Q2 -- Yes --> S20["Step 20: valve closed, settle timer"]
    Q2 -- "Timeout" --> E["Step 90: error"]
    S20 --> Q3{"Settled and within tolerance?"}
    Q3 -- Yes --> D["Step 80: done, update in-flight estimate"]
    Q3 -- No --> E
```

#### Dosing Function Block

```iecst
FUNCTION_BLOCK FB_Dose
VAR_INPUT
    bExecute        : BOOL;
    bPause          : BOOL;           // Hold: close valve, keep position
    bScaleValid     : BOOL;
    bLearnEnable    : BOOL := TRUE;   // FALSE if the dose was interrupted
    rWeight_kg      : REAL;           // Current net weight
    rTargetWt_kg    : REAL;           // ABSOLUTE net weight to reach
    rInFlight_kg    : REAL;           // Learned in-flight estimate
    rTolerance_kg   : REAL;
    rAlpha          : REAL := 0.3;
    tSettle         : TIME := T#3S;
    tTimeout        : TIME := T#120S;
END_VAR
VAR_OUTPUT
    bValve          : BOOL;
    bBusy           : BOOL;
    bDone           : BOOL;
    bError          : BOOL;
    rInFlightNew_kg : REAL;
END_VAR
VAR
    iStep      : INT;
    rCutoffWt  : REAL;
    rAtCutoff  : REAL;
    fbSettle   : TON;
    fbTimeout  : TON;
END_VAR

// Reset everything when not commanded
IF NOT bExecute THEN
    iStep := 0;
    bValve := FALSE; bBusy := FALSE; bDone := FALSE; bError := FALSE;
    fbSettle(IN := FALSE, PT := tSettle);
    fbTimeout(IN := FALSE, PT := tTimeout);
    RETURN;
END_IF

// A bad scale signal aborts any dose that is still in progress
IF (NOT bScaleValid) AND (iStep < 80) THEN
    iStep := 90;
END_IF

CASE iStep OF
    0:  // Compute cutoff and decide where to start
        rCutoffWt := rTargetWt_kg - rInFlight_kg;
        rInFlightNew_kg := rInFlight_kg;
        IF rWeight_kg >= rCutoffWt THEN
            rAtCutoff := rWeight_kg;
            iStep := 20;
        ELSE
            iStep := 10;
        END_IF

    10: // Dosing: valve open (unless paused)
        IF NOT bPause THEN
            IF rWeight_kg >= rCutoffWt THEN
                rAtCutoff := rWeight_kg;
                iStep := 20;
            ELSIF fbTimeout.Q THEN
                iStep := 90;
            END_IF
        END_IF

    20: // Valve closed, wait for the in-flight material to settle
        IF fbSettle.Q THEN
            IF bLearnEnable THEN
                rInFlightNew_kg := (1.0 - rAlpha) * rInFlight_kg
                                 + rAlpha * MAX(rWeight_kg - rAtCutoff, 0.0);
            END_IF
            IF ABS(rWeight_kg - rTargetWt_kg) <= rTolerance_kg THEN
                iStep := 80;
            ELSE
                iStep := 90;
            END_IF
        END_IF

    80, 90: ;   // Latched until bExecute drops
END_CASE

bValve := (iStep = 10) AND (NOT bPause);
bBusy  := (iStep >= 10) AND (iStep < 80);
bDone  := (iStep = 80);
bError := (iStep = 90);

fbTimeout(IN := (iStep = 10) AND (NOT bPause), PT := tTimeout);
fbSettle(IN := (iStep = 20), PT := tSettle);
```

**Behavior notes** (behavior may vary by platform): the `RETURN` statement and the `MAX`/`ABS` operators are standard IEC 61131-3, but timer behavior depends on the task's cycle time. Choose a task cycle fast enough that $Q_{flow} \cdot t_{scan}$ is small relative to the dose tolerance.

---

### Main Program

The main program has five logical sections: input conditioning, fault and operator-command handling, equipment-module calls (the dosing blocks and timers), the state machine, and output mapping. Keeping outputs in a single section at the end of the scan prevents double-coil conflicts and makes the safe state easy to enforce.

#### Simulation-Independent I/O Declarations

```iecst
VAR_GLOBAL
    // Digital inputs
    I_EStopOK, I_StartPB, I_HoldPB, I_AbortPB, I_ResetPB : BOOL;
    I_LSH_Full, I_LSL_Empty                              : BOOL;
    I_AgitRunFB, I_AgitOverloadOK, I_DownstreamRdy        : BOOL;
    // Analog inputs (raw counts)
    I_WT_Raw, I_TT_Raw                                    : INT;
    // Digital outputs
    Q_XV101_FillA, Q_XV102_FillB, Q_XV103_Disch           : BOOL;
    Q_M101_Agit, Q_E101_Heater                            : BOOL;
    Q_LampGreen, Q_LampAmber, Q_LampRed                   : BOOL;
END_VAR
```

(Assume this block is declared as the global variable list `GVL_IO`.)

#### Program

```iecst
PROGRAM PRG_BatchMixer
VAR
    eState, ePrevState : E_BatchState := E_BatchState.IDLE;
    bHeld, bHeldInStep : BOOL;

    stRecipeSel : ST_Recipe;        // Selected from HMI / recipe database
    stRecipe    : ST_Recipe;        // Latched copy used by the running batch
    stRec       : ST_BatchRecord;
    udiBatchCounter : UDINT;

    rGross_kg, rNet_kg, rTare_kg, rTemp_C : REAL;
    bScaleOK, bTempOK, bRecipeValid, bReady, bActive : BOOL;
    wFaultNow, wFaultLatched : WORD;

    rtStart, rtHold, rtAbort, rtReset : R_TRIG;

    fbDoseA, fbDoseB : FB_Dose;
    rInFlightA_kg : REAL := 0.5;    // Make retentive in a real project
    rInFlightB_kg : REAL := 0.5;

    fbMix, fbHeatTO, fbEmpty, fbDischTO, fbAgitFail : TON;

    bAgitWanted, bAgitCover, bAgitCmd : BOOL;
    bHeatReq, bHeatCmd, bDischCmd     : BOOL;
    rMaxTemp_C : REAL;
END_VAR

//================ 1. INPUT CONDITIONING ================
rGross_kg := F_Scale(iRaw := GVL_IO.I_WT_Raw, iRawMin := 5530,
                     iRawMax := 27648, rEuMin := 0.0, rEuMax := 500.0);
rTemp_C   := F_Scale(iRaw := GVL_IO.I_TT_Raw, iRawMin := 5530,
                     iRawMax := 27648, rEuMin := 0.0, rEuMax := 150.0);
bScaleOK  := (GVL_IO.I_WT_Raw > 4977) AND (GVL_IO.I_WT_Raw < 29030);
bTempOK   := (GVL_IO.I_TT_Raw > 4977) AND (GVL_IO.I_TT_Raw < 29030);
rNet_kg   := rGross_kg - rTare_kg;

rtStart(CLK := GVL_IO.I_StartPB);
rtHold(CLK  := GVL_IO.I_HoldPB);
rtAbort(CLK := GVL_IO.I_AbortPB);
rtReset(CLK := GVL_IO.I_ResetPB);

bActive := (eState = E_BatchState.FILL_A) OR (eState = E_BatchState.FILL_B)
        OR (eState = E_BatchState.HEAT)   OR (eState = E_BatchState.MIX)
        OR (eState = E_BatchState.DISCHARGE);

bRecipeValid := (stRecipeSel.rTargetA_kg > 0.0)
    AND (stRecipeSel.rTargetB_kg > 0.0)
    AND ((stRecipeSel.rTargetA_kg + stRecipeSel.rTargetB_kg) <= c_MaxBatch_kg)
    AND (stRecipeSel.rTolerance_pct > 0.0)
    AND (stRecipeSel.tMixTime > T#0S)
    AND (stRecipeSel.rTempSP_C <= c_TempMaxSP_C)
    AND ((NOT stRecipeSel.bHeatEnable)
         OR ((stRecipeSel.rTargetA_kg + stRecipeSel.rTargetB_kg) >= c_MinHeatWt_kg));

//================ 2. FAULTS, HOLD, ABORT ================
fbAgitFail(IN := GVL_IO.Q_M101_Agit AND (NOT GVL_IO.I_AgitRunFB), PT := T#5S);

wFaultNow := 16#0000;
IF NOT bScaleOK                  THEN wFaultNow := wFaultNow OR 16#0001; END_IF
IF NOT bTempOK                   THEN wFaultNow := wFaultNow OR 16#0002; END_IF
IF GVL_IO.I_LSH_Full             THEN wFaultNow := wFaultNow OR 16#0004; END_IF
IF NOT GVL_IO.I_AgitOverloadOK   THEN wFaultNow := wFaultNow OR 16#0008; END_IF
IF rTemp_C > c_TempHiLimit_C     THEN wFaultNow := wFaultNow OR 16#0010; END_IF
IF fbAgitFail.Q                  THEN wFaultNow := wFaultNow OR 16#0020; END_IF
IF NOT GVL_IO.I_EStopOK          THEN wFaultNow := wFaultNow OR 16#0040; END_IF

IF bActive AND (wFaultNow <> 16#0000) THEN
    wFaultLatched := wFaultLatched OR wFaultNow;
    eState := E_BatchState.FAULT;
END_IF

IF bActive AND rtAbort.Q THEN
    eState := E_BatchState.ABORTED;
    stRec.sResult := 'ABORTED';
END_IF

IF bActive AND rtHold.Q THEN
    bHeld := TRUE;
END_IF
IF bHeld AND rtStart.Q AND (wFaultNow = 16#0000) THEN
    bHeld := FALSE;                       // Start resumes a held batch
END_IF
IF NOT bActive THEN
    bHeld := FALSE;
END_IF

IF eState <> ePrevState THEN              // New step: clear the "held" mark
    bHeldInStep := FALSE;
    ePrevState  := eState;
END_IF
IF bHeld THEN bHeldInStep := TRUE; END_IF

IF bActive AND (rTemp_C > rMaxTemp_C) THEN
    rMaxTemp_C := rTemp_C;
END_IF

//================ 3. EQUIPMENT MODULES (called every scan) ================
fbDoseA(bExecute      := (eState = E_BatchState.FILL_A),
        bPause        := bHeld,
        bScaleValid   := bScaleOK,
        bLearnEnable  := NOT bHeldInStep,
        rWeight_kg    := rNet_kg,
        rTargetWt_kg  := stRecipe.rTargetA_kg,
        rInFlight_kg  := rInFlightA_kg,
        rTolerance_kg := stRecipe.rTolerance_pct / 100.0 * stRecipe.rTargetA_kg,
        rAlpha := 0.3, tSettle := T#3S, tTimeout := T#300S);

fbDoseB(bExecute      := (eState = E_BatchState.FILL_B),
        bPause        := bHeld,
        bScaleValid   := bScaleOK,
        bLearnEnable  := NOT bHeldInStep,
        rWeight_kg    := rNet_kg,
        rTargetWt_kg  := stRec.rActualA_kg + stRecipe.rTargetB_kg,
        rInFlight_kg  := rInFlightB_kg,
        rTolerance_kg := stRecipe.rTolerance_pct / 100.0 * stRecipe.rTargetB_kg,
        rAlpha := 0.3, tSettle := T#3S, tTimeout := T#300S);

fbHeatTO(IN := (eState = E_BatchState.HEAT) AND (NOT bHeld), PT := T#90M);
fbMix(IN := (eState = E_BatchState.MIX) AND (NOT bHeld) AND GVL_IO.I_AgitRunFB,
      PT := stRecipe.tMixTime);
fbEmpty(IN := (eState = E_BatchState.DISCHARGE) AND GVL_IO.I_LSL_Empty
              AND (rNet_kg <= c_EmptyBand_kg), PT := T#5S);
fbDischTO(IN := (eState = E_BatchState.DISCHARGE) AND (NOT bHeld)
                AND GVL_IO.I_DownstreamRdy, PT := T#10M);

// Heater request with hysteresis (active only in HEAT and MIX)
IF ((eState = E_BatchState.HEAT) OR (eState = E_BatchState.MIX))
   AND stRecipe.bHeatEnable THEN
    IF rTemp_C >= stRecipe.rTempSP_C THEN
        bHeatReq := FALSE;
    ELSIF rTemp_C <= (stRecipe.rTempSP_C - stRecipe.rTempBand_C) THEN
        bHeatReq := TRUE;
    END_IF
ELSIF (eState <> E_BatchState.FILL_B) THEN
    bHeatReq := FALSE;
END_IF

//================ 4. STATE MACHINE ================
CASE eState OF

E_BatchState.IDLE:
    bReady := GVL_IO.I_EStopOK AND bScaleOK AND bTempOK
              AND GVL_IO.I_AgitOverloadOK
              AND GVL_IO.I_LSL_Empty AND (NOT GVL_IO.I_LSH_Full)
              AND (rGross_kg <= c_EmptyBand_kg);
    IF rtStart.Q AND bReady AND bRecipeValid THEN
        stRecipe := stRecipeSel;                     // Latch recipe
        rTare_kg := rGross_kg;                       // Tare on the empty tank
        udiBatchCounter := udiBatchCounter + 1;
        stRec.udiBatchID  := udiBatchCounter;
        stRec.sRecipeName := stRecipeSel.sName;
        stRec.rTargetA_kg := stRecipeSel.rTargetA_kg;
        stRec.rTargetB_kg := stRecipeSel.rTargetB_kg;
        stRec.rActualA_kg := 0.0;
        stRec.rActualB_kg := 0.0;
        stRec.sResult     := 'RUNNING';
        // stRec.dtStart := <platform real-time clock function>
        rMaxTemp_C := rTemp_C;
        wFaultLatched := 16#0000;
        eState := E_BatchState.FILL_A;
    END_IF

E_BatchState.FILL_A:
    IF fbDoseA.bDone THEN
        rInFlightA_kg     := fbDoseA.rInFlightNew_kg;
        stRec.rActualA_kg := rNet_kg;
        eState := E_BatchState.FILL_B;
    ELSIF fbDoseA.bError THEN
        wFaultLatched := wFaultLatched OR 16#0080;
        eState := E_BatchState.FAULT;
    END_IF

E_BatchState.FILL_B:
    IF fbDoseB.bDone THEN
        rInFlightB_kg     := fbDoseB.rInFlightNew_kg;
        stRec.rActualB_kg := rNet_kg - stRec.rActualA_kg;
        IF stRecipe.bHeatEnable THEN
            bHeatReq := (rTemp_C < stRecipe.rTempSP_C);
            eState := E_BatchState.HEAT;
        ELSE
            eState := E_BatchState.MIX;
        END_IF
    ELSIF fbDoseB.bError THEN
        wFaultLatched := wFaultLatched OR 16#0100;
        eState := E_BatchState.FAULT;
    END_IF

E_BatchState.HEAT:
    IF rTemp_C >= stRecipe.rTempSP_C THEN
        eState := E_BatchState.MIX;
    ELSIF fbHeatTO.Q THEN
        wFaultLatched := wFaultLatched OR 16#0200;
        eState := E_BatchState.FAULT;
    END_IF

E_BatchState.MIX:
    IF fbMix.Q THEN
        stRec.tMixActual := stRecipe.tMixTime;
        stRec.rEndTemp_C := rTemp_C;
        eState := E_BatchState.DISCHARGE;
    END_IF

E_BatchState.DISCHARGE:
    IF fbEmpty.Q THEN
        stRec.rMaxTemp_C := rMaxTemp_C;
        stRec.sResult    := 'COMPLETE';
        // stRec.dtEnd := <platform real-time clock function>
        eState := E_BatchState.COMPLETE;
    ELSIF fbDischTO.Q THEN
        wFaultLatched := wFaultLatched OR 16#0400;
        eState := E_BatchState.FAULT;
    END_IF

E_BatchState.COMPLETE:
    IF rtReset.Q THEN
        eState := E_BatchState.IDLE;
    END_IF

E_BatchState.ABORTED:
    IF rtReset.Q AND GVL_IO.I_EStopOK THEN
        eState := E_BatchState.IDLE;
    END_IF

E_BatchState.FAULT:
    stRec.sResult   := 'FAULT';
    stRec.wFaultCode := wFaultLatched;
    IF rtReset.Q AND (wFaultNow = 16#0000) THEN
        wFaultLatched := 16#0000;
        eState := E_BatchState.IDLE;
    END_IF

END_CASE

//================ 5. EQUIPMENT COMMANDS AND OUTPUT MAPPING ================
bAgitWanted := (eState = E_BatchState.FILL_B) OR (eState = E_BatchState.HEAT)
            OR (eState = E_BatchState.MIX)    OR (eState = E_BatchState.DISCHARGE);

IF rNet_kg >= (c_MinAgitWt_kg + c_AgitHyst_kg) THEN
    bAgitCover := TRUE;
ELSIF rNet_kg < c_MinAgitWt_kg THEN
    bAgitCover := FALSE;                     // Prevent dry-running the paddles
END_IF

bAgitCmd  := bAgitWanted AND bAgitCover AND GVL_IO.I_AgitOverloadOK;   // Runs during hold
bHeatCmd  := bHeatReq AND (NOT bHeld) AND bAgitCmd AND GVL_IO.I_AgitRunFB
             AND (rNet_kg >= c_MinHeatWt_kg) AND (rTemp_C < c_TempHiLimit_C);
bDischCmd := (eState = E_BatchState.DISCHARGE) AND (NOT bHeld)
             AND GVL_IO.I_DownstreamRdy;

GVL_IO.Q_XV101_FillA := fbDoseA.bValve AND GVL_IO.I_EStopOK;
GVL_IO.Q_XV102_FillB := fbDoseB.bValve AND GVL_IO.I_EStopOK;
GVL_IO.Q_XV103_Disch := bDischCmd      AND GVL_IO.I_EStopOK;
GVL_IO.Q_M101_Agit   := bAgitCmd       AND GVL_IO.I_EStopOK;
GVL_IO.Q_E101_Heater := bHeatCmd       AND GVL_IO.I_EStopOK;

GVL_IO.Q_LampGreen := bActive AND (NOT bHeld);
GVL_IO.Q_LampAmber := bHeld OR (eState = E_BatchState.COMPLETE);
GVL_IO.Q_LampRed   := (eState = E_BatchState.FAULT) OR (eState = E_BatchState.ABORTED);
```

#### Design Rationale

- **Fault check before equipment-module calls.** When a fault moves the state to FAULT, the dosing blocks see `bExecute = FALSE` in the same scan and drop their valve outputs immediately.
- **Function blocks are called every scan, outside the CASE statement.** Calling an instance only inside its active state would leave stale internal state (for example `iStep = 80`) and cause the next batch to see an instantly "done" dose.
- **Hysteresis latches** on the heater and on paddle cover prevent output chatter near thresholds.
- **Recipe latch.** The running batch uses `stRecipe` (a copy). Edits to `stRecipeSel` during a batch affect only the next batch.
- **Absolute-weight design** makes hold/resume trivially correct.

---

### Ladder Logic Equivalents

The same interlock logic can be expressed in ladder diagram (LD). Most plants program the sequence in Structured Text or SFC, while LD is commonly used for simple permissive chains like these. Each rung below shows a normally open contact `] [`, a normally closed contact `]/[`, and an output coil `( )`:

```plaintext
Rung 1: Agitator output
| I_EStopOK   bAgitWanted   bAgitCover   I_AgitOverloadOK     Q_M101_Agit |
|--] [-----------] [-----------] [-----------] [------------------( )----|

Rung 2: Heater output
| I_EStopOK   bHeatReq   bHeld   Q_M101_Agit   I_AgitRunFB      Q_E101_Heater |
|--] [---------] [-------]/[-------] [-----------] [-----------------( )-----|

Rung 3: Discharge valve
| I_EStopOK   eState=DISCHARGE   bHeld   I_DownstreamRdy        Q_XV103_Disch |
|--] [------------] [-----------]/[-------] [----------------------( )--------|

Rung 4: Paddle-cover latch (hysteresis)
| rNet >= (Min + Hyst)                                           bAgitCover |
|--------[ >= ]-------------------------------------------------( S )------|
| rNet < Min                                                     bAgitCover |
|--------[ < ]--------------------------------------------------( R )------|
```

#### SFC Alternative

Sequential Function Chart (SFC), the IEC 61131-3 graphical language of steps and transitions, maps directly onto the state diagram: each state becomes a *step* with associated actions, and each transition condition becomes an SFC *transition*.

| SFC step | Action (qualifier N = while active) | Transition to next step |
| --- | --- | --- |
| S_FILL_A | Open XV-101 until cutoff | Dose A done |
| S_FILL_B | Open XV-102 until cutoff | Dose B done |
| S_HEAT | Heater on with hysteresis | Temperature at setpoint |
| S_MIX | Agitator on, mix timer | Timer elapsed |
| S_DISCHARGE | Open XV-103 | Tank empty confirmed |

---

### Interlocks, Alarms, and Safety

#### Software Interlocks

| Interlock | Condition | Purpose |
| --- | --- | --- |
| Start permissive | Ready check (E-stop, signals, empty tank, no overload) | Prevents starting into an unsafe state |
| Agitator cover | Net weight at or above `c_MinAgitWt_kg` | Prevents dry running |
| Heater cover | Net weight at or above `c_MinHeatWt_kg`, agitator running | Prevents element burn-out and local boiling |
| Discharge permissive | Downstream ready | Prevents spilling product |
| Valve exclusivity | Fill valves open only in their own state | Prevents cross-contamination or overfill |

#### Fault and Alarm Table

| Code | Condition | Suggested priority | Action |
| --- | --- | --- | --- |
| 0x0001 | Weight signal invalid | High | Fault, all outputs off |
| 0x0002 | Temperature signal invalid | High | Fault, all outputs off |
| 0x0004 | High-level switch active | Critical | Fault, valves closed |
| 0x0008 | Agitator overload | High | Fault |
| 0x0010 | Over-temperature (software) | Critical | Fault, heater off |
| 0x0020 | Agitator fail to run | High | Fault |
| 0x0040 | E-stop | Critical | Fault, outputs off |
| 0x0080 | Dose A timeout or out of tolerance | Medium | Fault |
| 0x0100 | Dose B timeout or out of tolerance | Medium | Fault |
| 0x0200 | Heat-up timeout | Medium | Fault |
| 0x0400 | Discharge timeout | Medium | Fault |

Fault codes are bit masks, so several simultaneous causes can be shown at once. The first-out cause is the one the HMI should highlight (consider also logging a timestamp per bit).

#### Independent Protection Layers

The PLC program above is a *basic process control* layer. It must not be the only protection against hazards to people, equipment, or the environment.

- **E-stop:** wire through a safety relay or safety PLC that removes power from the valve, motor, and heater circuits, independent of the standard PLC. The PLC input `I_EStopOK` only informs the program.
- **Over-temperature:** install a hardwired high-limit thermostat in series with the heater contactor coil.
- **Overfill:** use an independent high-high level device or a mechanical overflow path.
- **Standards:** safety-function design is governed by standards such as IEC 61511 (process industry), IEC 62061 and ISO 13849 (machinery), and the applicable local regulations. The required integrity level comes from a documented risk assessment. Requirements vary by jurisdiction and application.

---

### Heating Control

#### On/Off Control With Hysteresis

The program uses a simple *bang-bang* controller with hysteresis. The heater turns on at $T \le SP - band$ and off at $T \ge SP$. This is adequate for slow thermal processes and avoids rapid contactor cycling.

#### Heat-Up Time Estimate

The ideal (loss-free) heat-up time follows from the energy balance:

$$t_{heat} = \frac{m\,c_p\,\Delta T}{P_{heater}}$$

where $m$ is the batch mass, $c_p$ the specific heat capacity, $\Delta T$ the required temperature rise, and $P_{heater}$ the heater power.

**Example**

A 300 kg water-like batch ($c_p \approx 4.18$ kJ/kg·K) is heated from 20 °C to 60 °C ($\Delta T = 40$ K) with a 15 kW heater:

$$t_{heat} = \frac{300 \times 4.18 \times 40}{15} = 3344\ \text{s} \approx 55.7\ \text{min}$$

Heat losses and agitator heat input change this result. The 90-minute heat-up timeout in the code leaves margin for losses, but the right value should be confirmed during commissioning with real product [Inference].

#### Upgrade Path

For tight temperature control, replace the hysteresis logic with a PID controller driving a time-proportioned output (the output is a duty cycle over a fixed period, for example 10 s) or a thyristor-based power controller. Sensor placement matters: a sensor near the heater reads high, and a sensor in a dead zone reads low.

---

### Mixing Considerations

- **Mixing time** is usually set empirically, by sampling for uniformity during commissioning.
- In the turbulent regime, the dimensionless mixing time $N\theta_m$ (agitator speed times blend time) is approximately constant for a given tank and impeller geometry. Doubling agitator speed roughly halves the blend time.
- The impeller Reynolds number $Re = \rho N D^2 / \mu$ (density $\rho$, speed $N$ in rev/s, impeller diameter $D$, viscosity $\mu$) indicates the flow regime. Viscous products may need a different impeller type or longer mixing.
- A VFD provides speed control, soft start, and the ability to run a slow speed during filling and a fast speed during mixing.
- Mix timing should only count while the agitator is confirmed running (the `I_AgitRunFB` condition in the `fbMix` timer).

---

### Batch Records and Traceability

A *batch record* documents what was made, how much of each ingredient was used, and whether the process stayed within limits. It supports quality assurance and regulatory traceability in regulated industries such as food, pharma, and chemicals.

Minimum record content: batch ID, recipe name, start and end timestamps, target and actual quantities, maximum and end temperature, mix time, result, and fault code.

Implementation options, in rising order of capability:

1. A ring buffer (array of `ST_BatchRecord`) in PLC memory, retained across power cycles.
2. Write to a CSV file or data log on PLC storage (platform dependent).
3. Transfer to a historian, SCADA database, or MES via OPC UA or SQL.

Timestamps rely on the PLC real-time clock, which should be synchronized (for example via NTP) so that records from different machines correlate.

---

### HMI and SCADA Design

#### Screens

| Screen | Content |
| --- | --- |
| Overview | Animated tank, valves, agitator, heater, live weight and temperature, state name |
| Recipe | Select, view, and edit recipe parameters (with user-level access control) |
| Batch control | Start, Hold, Abort, Reset buttons, step progress, elapsed times |
| Alarms | Active alarm list with timestamps, acknowledgement |
| Trends | Weight and temperature pens, setpoint, valve states |
| Manual / maintenance | Individual equipment test (interlocked, privilege-protected) |

#### Design Guidelines

- Use color sparingly and consistently: reserve red for critical alarms, and use gray for inactive equipment.
- Show the *reason* a batch is not ready (a list of unmet permissives) so the operator does not have to guess.
- Display in-flight values, actual versus target doses, and out-of-tolerance indicators.
- Follow an alarm-management philosophy such as ISA-18.2 (alarm rationalization, priorities, and avoiding alarm floods).
- Never place safety functions behind an HMI-only button.

---

### Simulation and Testing

Testing against a simulated plant model exposes logic errors before any hardware is connected. The following program models flow, in-flight material from valve closing delay, heating with losses, and discharge.

```iecst
PROGRAM PRG_PlantSim
VAR
    rDt_s        : REAL := 0.01;          // Set to the actual task cycle time
    rSimGross_kg : REAL := 0.0;
    rSimTemp_C   : REAL := 20.0;
    fbValveA, fbValveB : TOF;             // Closing delay models in-flight
    fbAgitDly          : TON;
    rFlowA_kgps  : REAL := 2.0;
    rFlowB_kgps  : REAL := 1.5;
    rFlowOut_kgps: REAL := 3.0;
    rHeaterkW    : REAL := 15.0;
    rCp_kJkgK    : REAL := 4.18;
    rLossK       : REAL := 0.0005;        // Simple loss coefficient (1/s)
END_VAR

fbValveA(IN := GVL_IO.Q_XV101_FillA, PT := T#500MS);
fbValveB(IN := GVL_IO.Q_XV102_FillB, PT := T#500MS);
fbAgitDly(IN := GVL_IO.Q_M101_Agit,  PT := T#1S);

IF fbValveA.Q THEN rSimGross_kg := rSimGross_kg + rFlowA_kgps * rDt_s; END_IF
IF fbValveB.Q THEN rSimGross_kg := rSimGross_kg + rFlowB_kgps * rDt_s; END_IF
IF GVL_IO.Q_XV103_Disch THEN rSimGross_kg := rSimGross_kg - rFlowOut_kgps * rDt_s; END_IF
IF rSimGross_kg < 0.0 THEN rSimGross_kg := 0.0; END_IF

IF rSimGross_kg > 1.0 THEN
    IF GVL_IO.Q_E101_Heater THEN
        rSimTemp_C := rSimTemp_C + (rHeaterkW / (rSimGross_kg * rCp_kJkgK)) * rDt_s;
    END_IF
    rSimTemp_C := rSimTemp_C - rLossK * (rSimTemp_C - 20.0) * rDt_s;
END_IF

GVL_IO.I_WT_Raw := REAL_TO_INT(5530.0 + (rSimGross_kg / 500.0) * 22118.0);
GVL_IO.I_TT_Raw := REAL_TO_INT(5530.0 + (rSimTemp_C / 150.0) * 22118.0);
GVL_IO.I_LSL_Empty := (rSimGross_kg < 1.0);
GVL_IO.I_LSH_Full  := (rSimGross_kg >= 480.0);
GVL_IO.I_AgitRunFB := fbAgitDly.Q;
GVL_IO.I_EStopOK := TRUE;
GVL_IO.I_AgitOverloadOK := TRUE;
GVL_IO.I_DownstreamRdy := TRUE;
```

Disable or remove the simulation program before connecting real I/O, because it writes to input variables.

#### Test Case Matrix

| ID | Scenario | Expected result |
| --- | --- | --- |
| TC-01 | Normal batch, heating disabled | Sequence runs FILL_A, FILL_B, MIX, DISCHARGE, COMPLETE; record shows doses within tolerance |
| TC-02 | Normal batch, heating enabled | HEAT state entered, temperature reaches setpoint, then MIX |
| TC-03 | Start with non-empty tank | Start rejected; Ready is FALSE |
| TC-04 | Invalid recipe (A + B above capacity) | Start rejected |
| TC-05 | Hold during FILL_A, then resume | Valve closes immediately; after resume the dose reaches the same absolute target; in-flight learning suppressed |
| TC-06 | Hold during MIX | Heater off, agitator keeps running, mix timer restarts after resume |
| TC-07 | Abort during FILL_B | Valves closed, state ABORTED, red lamp |
| TC-08 | Weight signal wire break during dosing | Fault 0x0001, valve closes within one scan |
| TC-09 | E-stop opens during discharge | Outputs de-energize; fault latched; reset blocked until E-stop is healthy |
| TC-10 | Valve fails to deliver (flow blocked) | Dose timeout, fault 0x0080 |
| TC-11 | High-level switch trips during FILL_B | Fault 0x0004, valves closed |
| TC-12 | Agitator feedback lost | Fault 0x0020 after 5 s |
| TC-13 | Downstream not ready | Discharge waits; no timeout while waiting |
| TC-14 | Recipe edited during batch | Running batch unaffected (latched copy) |
| TC-15 | Power cycle mid-batch | See the power-loss note below |

**Power-loss behavior.** Because state variables are not retentive in this design, a power cycle returns to IDLE with the tank non-empty, so the Ready check blocks a new start and a manual drain is required. Making the state retentive and resuming automatically is possible but is a deliberate process-safety decision, since valves and heaters must never restart unexpectedly after an outage.

---

### Commissioning Procedure

1. **Pre-power checks:** verify wiring against drawings, field device tags, and fuse ratings; confirm E-stop and thermostat hardwired circuits independently of the PLC.
2. **I/O checkout:** force each output and confirm the field device responds; move each input device and confirm the correct tag changes.
3. **Analog verification:** inject known signals (or use calibrated weights and a reference thermometer) and check scaling at the low, mid, and high points.
4. **Scale calibration:** zero the empty tank, then place calibrated test weights and confirm linearity and repeatability. Ensure piping connections do not load the load cells.
5. **Dry (water) run:** run complete batches with water at reduced quantities, checking every state transition.
6. **Dose tuning:** run several A and B doses; confirm that the learned in-flight value converges and the error falls inside tolerance. Set the settle time longer than the longest observed post-closure weight movement.
7. **Thermal validation:** record heat-up time and overshoot; adjust hysteresis and timeout.
8. **Mix validation:** confirm uniformity by sampling at several mix times.
9. **Abnormal-condition tests:** execute TC-05 through TC-15 with real equipment where safe.
10. **Documentation:** archive the final program, parameter set, calibration records, and test results.

---

### Troubleshooting

| Symptom | Likely causes | What to check |
| --- | --- | --- |
| Doses consistently over target | In-flight estimate too small, slow valve, filter delay | Learned in-flight value, valve closing time, weighing filter setting |
| Doses vary randomly | Supply pressure fluctuation, vibration on scale, electrical noise | Weight signal stability, mechanical connections to the tank |
| Weight drifts with temperature | Load-cell thermal effects, piping stress | Scale zero at operating temperature, flexible couplings |
| Dose timeout | Supply valve not opening, empty supply, blocked line | Valve feedback, supply pressure, strainer |
| Heater never switches on | Missing permissive (agitator feedback, weight cover) | The heater rung conditions, `I_AgitRunFB`, net weight |
| Heater chatters | Hysteresis band too small, sensor noise | Band setting, filtering |
| Discharge never finishes | LSL not seeing empty, residual product, tare drift | Low-level switch, empty band, scale zero |
| Spurious scale faults | Loose terminal, shield grounding | Raw count at 4 mA and at idle, wiring |

---

### Extensions

- **Third ingredient or more:** generalize `FB_Dose` calls into an array of dosing channels driven by a recipe table.
- **Coarse/fine dosing:** use a fast valve for bulk flow and a restricted dribble valve near the target to improve accuracy.
- **Flow meters:** add a flow transmitter per ingredient for cross-checking weight-based dosing.
- **Recipe management:** store many recipes in a database with versioning, approvals, and audit trails.
- **Cleaning in place (CIP):** add a cleaning sequence between batches or product changeovers.
- **Higher-level integration:** publish batch data and status via OPC UA or MQTT to SCADA, historian, or MES. Network security (segmentation, authentication) is part of this design.
- **Predictive maintenance:** trend the learned in-flight value and dose times; a gradual change can indicate valve wear.
- **Safety PLC:** move E-stop, over-temperature, and overfill functions to a certified safety controller.

---

### Common Pitfalls

- Using time-based filling instead of weight-based dosing, which makes accuracy depend on flow stability.
- Calling function blocks only inside their active CASE branch, leaving stale latched state.
- Forgetting a timeout on every wait condition, so a failed device hangs the process.
- Using the same variable as the output of multiple logic sections, causing double-coil behavior.
- Letting recipe edits take effect mid-batch.
- Omitting signal-validity checks, so a wire break appears as a legitimate zero.
- Making the heater permissive depend only on software without a hardwired thermostat.
- Treating a fault reset as automatic instead of requiring a deliberate operator action.
- Ignoring recovery paths: aborted and faulted batches leave product in the tank.

---

**Conclusion**

A batch mixing controller combines sequencing, measurement, interlocking, and data handling in one compact design. The key architectural choices are a clear control narrative, a state machine with explicit abnormal-state handling, a reusable weigh-dosing block with learned in-flight compensation, centralized output mapping with a safe-state override, and layered protection that does not depend on the standard PLC program. Validated against a simulated plant first and then commissioned with calibrated instruments, this design forms a solid foundation for larger batch systems built on ISA-88 principles.

**Related Topics**

- ISA-88 (IEC 61512) batch control: recipes, phases, and equipment modules
- Sequential Function Chart (SFC) programming for batch sequences
- PID temperature control and time-proportioned outputs
- VFD-driven agitation and speed profiles
- Load-cell and weighing-system calibration
- Alarm management (ISA-18.2) and HMI design (ISA-101)
- Safety instrumented systems and safety PLCs (IEC 61511, ISO 13849)
- OPC UA, MQTT, and historian integration for batch data
- Cleaning-in-place (CIP) sequences
- Recipe management and electronic batch records