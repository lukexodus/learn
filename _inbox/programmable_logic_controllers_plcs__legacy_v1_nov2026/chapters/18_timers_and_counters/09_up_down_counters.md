## Up Down Counters

### Overview

An **up/down counter** (CTUD, "Count Up/Down") is a PLC instruction or function block that combines the behavior of an up counter (CTU) and a down counter (CTD) in a single instance. It increments an internal numeric value on each rising edge of its count-up input and decrements it on each rising edge of its count-down input. The result is a **net count** that tracks the balance between two opposing event streams.

Up/down counters are used wherever a quantity is both added to and removed from: vehicles entering and leaving a car park, items entering and leaving a buffer conveyor, containers filling and emptying a storage rack, or people entering and leaving a room.

**Key Points**

- A single CTUD instance handles **two count inputs** (up and down) and maintains one shared current value.
- Both inputs are **edge-triggered**: only a FALSE → TRUE transition registers a count. Holding an input TRUE does not keep counting.
- The IEC 61131-3 CTUD provides **two outputs**: `QU` (upper limit reached, $CV \geq PV$) and `QD` (lower limit reached, $CV \leq 0$).
- The block has **two overriding inputs**: reset (`R`) sets `CV` to 0, and load (`LD`) sets `CV` to `PV`.
- Behavior details (simultaneous count edges, reset/load priority, overflow handling, output definitions, retentivity) vary by vendor, model, and firmware. Always verify against the manual for the target platform.

---

### Purpose and Typical Applications

| Application | Up Event | Down Event | Typical Action |
| --- | --- | --- | --- |
| Car park occupancy | Vehicle enters | Vehicle exits | "FULL" sign at upper limit; "EMPTY" indication at zero |
| Buffer/accumulator conveyor | Item enters buffer | Item leaves buffer | Stop infeed when full; stop outfeed when empty |
| Storage rack or silo slots | Pallet stored | Pallet retrieved | Block storage requests when full |
| Room or area occupancy | Person enters | Person exits | Alarm when maximum occupancy is exceeded |
| Fill/drain tracking | Container filled | Container dispensed | Report net inventory |
| Positioning with simple pulse sensors | Forward pulse | Reverse pulse | Track position in pulse units |
| Batch balancing | Parts produced | Parts rejected or removed | Report net good parts |

---

### Operating Principle

At each execution of the counter instruction, the PLC evaluates:

1. **Reset/Load condition.** If reset is active, the current value is cleared to 0. If load is active, the current value is set to the preset.
2. **Count-up edge.** If the count-up input has changed from FALSE to TRUE since the previous evaluation, the current value is incremented by 1.
3. **Count-down edge.** If the count-down input has changed from FALSE to TRUE since the previous evaluation, the current value is decremented by 1.
4. **Output update.** The upper-limit and lower-limit outputs are updated from the current value.

In IEC 61131-3 terms:

$$QU = (CV \geq PV)$$



$$QD = (CV \leq 0)$$

If the counter starts at $CV_0$ and receives $n_{up}$ valid up edges and $n_{down}$ valid down edges, then:

$$CV = CV_0 + n_{up} - n_{down}$$

**Simultaneous edges:** If both count inputs produce a rising edge in the same evaluation, the standard IEC definition produces no net change, since the increment and decrement cancel. [Inference] Some platforms may handle this case differently (for example, processing one direction first or with a distinct priority). Verify the vendor's documented behavior before relying on it.

---

### Timing Behavior

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 390" width="700" height="390" role="img" font-family="sans-serif" font-size="12">
<title>Up/Down Counter Timing Diagram (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Up/Down Counter Timing Diagram, PV = 3 (svg_diagram)</text>

<text x="10" y="82" fill="currentColor">CU (up)</text>

<text x="10" y="142" fill="currentColor">CD (down)</text>

<text x="10" y="202" fill="currentColor">QU (upper)</text>

<text x="10" y="262" fill="currentColor">QD (lower)</text>

<text x="10" y="330" fill="currentColor">CV (value)</text>

<path d="M 90 92 H 130 V 62 H 150 V 92 H 190 V 62 H 210 V 92 H 250 V 62 H 270 V 92 H 670" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M 90 152 H 330 V 122 H 350 V 152 H 390 V 122 H 410 V 152 H 450 V 122 H 470 V 152 H 510 V 122 H 530 V 152 H 670" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M 90 212 H 250 V 182 H 330 V 212 H 670" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M 90 272 V 242 H 130 V 272 H 410 V 242 H 530 V 272 H 670" fill="none" stroke="currentColor" stroke-width="2" />
<g stroke="currentColor" stroke-width="1.5" fill="none">
<path d="M 90 310 H 670" />
<path d="M 90 345 H 670" />
<path d="M 90 310 V 345" />
<path d="M 130 310 V 345" />
<path d="M 190 310 V 345" />
<path d="M 250 310 V 345" />
<path d="M 330 310 V 345" />
<path d="M 390 310 V 345" />
<path d="M 450 310 V 345" />
<path d="M 510 310 V 345" />
<path d="M 670 310 V 345" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="110" y="332">0</text>
<text x="160" y="332">1</text>
<text x="220" y="332">2</text>
<text x="290" y="332">3</text>
<text x="360" y="332">2</text>
<text x="420" y="332">1</text>
<text x="480" y="332">0</text>
<text x="590" y="332">0</text>
</g>
<g fill="currentColor" font-size="11">
<text x="255" y="176">QU ON at CV ≥ 3</text>
<text x="415" y="236">QD ON at CV ≤ 0</text>
<text x="95" y="236">QD ON (CV = 0 initially)</text>
<text x="90" y="372">Each rising edge of CU adds 1; each rising edge of CD subtracts 1.</text>
</g>
</svg>

The diagram shows these behaviors:

- Initially $CV = 0$, so `QD` is ON (lower limit).
- The first up edge raises $CV$ to 1 and `QD` turns OFF.
- After the third up edge, $CV = 3 = PV$, so `QU` turns ON.
- The first down edge lowers $CV$ to 2 and `QU` turns OFF.
- Further down edges bring $CV$ back to 0, where `QD` turns ON again.

---

### Standard Function Block: CTUD (IEC 61131-3)

#### Interface

| Parameter | Direction | Data Type | Description |
| --- | --- | --- | --- |
| `CU` | Input | BOOL | Count-up input. Increments on a rising edge |
| `CD` | Input | BOOL | Count-down input. Decrements on a rising edge |
| `R` | Input | BOOL | Reset. Sets `CV` to 0 while TRUE |
| `LD` | Input | BOOL | Load. Sets `CV` to `PV` while TRUE |
| `PV` | Input | INT (also SINT, DINT, LINT and unsigned variants) | Preset value (upper limit and load value) |
| `QU` | Output | BOOL | TRUE when `CV >= PV` |
| `QD` | Output | BOOL | TRUE when `CV <= 0` |
| `CV` | Output | Same integer family as `PV` | Current counter value |

#### Evaluation Logic

```mermaid
flowchart TD
    A["Start CTUD evaluation"] --> B{"R = TRUE?"}
    B -- Yes --> C["CV := 0"]
    B -- No --> D{"LD = TRUE?"}
    D -- Yes --> E["CV := PV"]
    D -- No --> F{"CU rising edge AND CV below max?"}
    F -- Yes --> G["CV := CV + 1"]
    F -- No --> H{"CD rising edge AND CV above min?"}
    G --> H
    H -- Yes --> I["CV := CV - 1"]
    H -- No --> J
    C --> J["QU := (CV >= PV); QD := (CV <= 0)"]
    E --> J
    I --> J
    J --> K["End evaluation"]
```

**Key Points**

- Reset has priority over load, and both have priority over counting in the standard definition.
- In the IEC definition, the count stops at the limits of the data type rather than wrapping. Some vendors implement wraparound with overflow and underflow flags instead.
- The function block needs an **instance** (a named variable of type `CTUD`) that stores its state, including the previous values of `CU` and `CD` used for edge detection.
- `PV` serves two roles: it is the value loaded by `LD` and the threshold compared for `QU`.
- The count is not limited by `PV`. The value can continue above `PV` or below 0 unless the program blocks further edges.

---

### Platform Implementations

| Platform | Instruction | Count Inputs | Reset/Load Method | Outputs | Current Value | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| IEC 61131-3 / CODESYS | `CTUD` | `CU`, `CD` | `R` and `LD` inputs | `QU`, `QD` | `CV` | `QU` is `CV >= PV`; `QD` is `CV <= 0` |
| Allen-Bradley Logix5000 | `CTU` and `CTD` instructions sharing one counter tag | Two rungs referencing the same tag | `RES` instruction | `.DN` | `.ACC` | No single CTUD block; see details below |
| Allen-Bradley SLC 500 / MicroLogix | `CTU` and `CTD` sharing one counter address | Two rungs referencing the same address | `RES` instruction | `.DN` | `.ACC` | 16-bit signed; `.OV` and `.UN` flags |
| Siemens S7-1200/S7-1500 | `CTUD` (IEC counter, uses an instance DB) | `CU`, `CD` | `R`, `LD` | `QU`, `QD` | `CV` | Selectable integer type |
| Siemens S7-300/400 (classic STEP 7) | `S_CUD` | `CU`, `CD` | `R` (reset), `S` (set, loads `PV`) | `Q` | `CV` / `CV_BCD` | Range 0–999; `Q` is TRUE when the count is greater than 0 |
| Mitsubishi FX series | Bidirectional counters (for example the C200 range) | Rung-in condition, with direction set by special relays M8200 and up | `RST` | Counter contact | Counter's current value register | Direction is selected through a flag, not a second input; verify the manual for the model |

**Important:** Output semantics differ. IEC `CTUD` offers two outputs (`QU`, `QD`), classic Siemens `S_CUD` provides a single output meaning "count greater than zero", and Allen-Bradley platforms rely on one `.DN` bit with explicit comparisons for the lower limit. Logic ported between platforms must be re-verified.

#### Allen-Bradley Logix5000 Details

In Logix5000, an up/down counter is built by using one `COUNTER` tag in both a `CTU` and a `CTD` instruction on separate rungs:

| Member | Meaning |
| --- | --- |
| `.PRE` | Preset value (DINT) |
| `.ACC` | Accumulated value (DINT). Incremented by the CTU rung and decremented by the CTD rung |
| `.CU` | Count-up enable bit (follows the CTU rung state) |
| `.CD` | Count-down enable bit (follows the CTD rung state) |
| `.DN` | Done: set when `.ACC >= .PRE` |
| `.OV` | Overflow: set when `.ACC` rolls over from 2,147,483,647 to −2,147,483,648 |
| `.UN` | Underflow: set when `.ACC` rolls under from −2,147,483,648 to 2,147,483,647 |

Because only `.DN` exists for the upper limit, a "lower limit" or "empty" condition must be generated with a comparison instruction (for example `LEQ Counter.ACC 0`). `RES` clears `.ACC` and the status bits.

---

### Ladder Logic Examples

#### Rockwell-Style Up/Down Counter (Counter Tag `Lot_Ctr`)

```text
Rung 0 - Count vehicles entering
|  Entry_Sensor         +-----------------------+
|----] [----------------|CTU                    |
|                       | Counter   Lot_Ctr     |
|                       | Preset        120     |
|                       | Accum           0     |
|                       +-----------------------+

Rung 1 - Count vehicles leaving (same counter tag)
|  Exit_Sensor          +-----------------------+
|----] [----------------|CTD                    |
|                       | Counter   Lot_Ctr     |
|                       | Preset        120     |
|                       | Accum           0     |
|                       +-----------------------+

Rung 2 - Lot full output
|  Lot_Ctr.DN                         Lot_Full_Sign
|----] [------------------------------------( )-----------|

Rung 3 - Lot empty output (explicit comparison)
|  +---------------------+            Lot_Empty_Lamp
|--| LEQ Lot_Ctr.ACC 0   |--------------------( )-------|
|  +---------------------+

Rung 4 - Operator reset
|  Manual_Reset
|----] [------------------------------( RES Lot_Ctr )--|
```

#### IEC-Style Graphical Representation

```text
         +-------------+
|    CTUD     |
 Entry --|CU         QU|-- Lot_Full
 Exit ---|CD         QD|-- Lot_Empty
 Reset --|R         CV |-- Occupied_Count
 Load ---|LD           |
     120-|PV           |
         +-------------+
```

---

### Structured Text Examples

#### Example: Car Park Occupancy with CTUD

```pascal
PROGRAM CarParkOccupancy
VAR
    xEntrySensor   : BOOL;   // Entry gate loop sensor
    xExitSensor    : BOOL;   // Exit gate loop sensor
    xManualReset   : BOOL;   // Supervisor reset (lot known empty)
    xLotFull       : BOOL;   // Output: no spaces left
    xLotEmpty      : BOOL;   // Output: no vehicles inside
    iOccupied      : INT;    // Live count for HMI
    iFreeSpaces    : INT;    // Derived value for sign display
    fbLotCtr       : CTUD;   // Counter instance
END_VAR

fbLotCtr(
    CU := xEntrySensor,
    CD := xExitSensor,
    R  := xManualReset,
    LD := FALSE,
    PV := 120
);

xLotFull    := fbLotCtr.QU;
xLotEmpty   := fbLotCtr.QD;
iOccupied   := fbLotCtr.CV;
iFreeSpaces := 120 - fbLotCtr.CV;
```

#### Example: Siemens SCL (S7-1200/1500)

```pascal
"LotCounter_DB"(
    CU := "Entry_Sensor",
    CD := "Exit_Sensor",
    R  := "Manual_Reset",
    LD := FALSE,
    PV := 120,
    QU => "Lot_Full",
    QD => "Lot_Empty",
    CV => "Occupied_Count"
);
```

#### Example: Manual Up/Down Counter with Edge Detection and Limits

A counter can be built from two rising-edge detectors and bounded arithmetic. This is useful for custom limits, clamping, or platforms without a suitable counter instruction.

```pascal
VAR
    xUpSensor    : BOOL;
    xDownSensor  : BOOL;
    xReset       : BOOL;
    fbEdgeUp     : R_TRIG;
    fbEdgeDown   : R_TRIG;
    diCount      : DINT;
    diMax        : DINT := 120;
END_VAR

fbEdgeUp(CLK := xUpSensor);
fbEdgeDown(CLK := xDownSensor);

IF xReset THEN
    diCount := 0;
ELSE
    IF fbEdgeUp.Q AND (diCount < diMax) THEN
        diCount := diCount + 1;      // Clamp at upper limit
    END_IF
    IF fbEdgeDown.Q AND (diCount > 0) THEN
        diCount := diCount - 1;      // Clamp at lower limit
    END_IF
END_IF

xFull  := (diCount >= diMax);
xEmpty := (diCount <= 0);
```

The clamps keep the count within 0 to `diMax`. Without edge detectors, the arithmetic would run on every scan while a sensor is TRUE, producing a runaway count.

---

### Mitsubishi FX-Style Example

```text
LD   X000        // Count input (entry/exit pulse)
OUT  C200 K120   // Bidirectional counter, preset 120
LD   X002        // Direction selection: ON = count down
OUT  M8200       // Special relay sets the direction for C200
LD   X001        // Reset
RST  C200
LD   C200        // Counter contact
OUT  Y000        // Lot full lamp
```

**Note:** In FX-series bidirectional counters, a single count input is used and a dedicated special relay (M8200 for C200, M8201 for C201, and so on) selects the direction. The counter contact behavior at the preset varies by model. [Inference] Because the direction is a state and not a second edge input, entry and exit pulses arriving close together require careful sequencing of the direction flag. Verify in the model's programming manual.

---

### Worked Example: Pulse Trace

For a counter with $PV = 3$, starting at zero, receiving a mixed sequence of up and down events, then a reset:

**Example**

| Event | Edge | CV | QU | QD |
| --- | --- | --- | --- | --- |
| Initial | – | 0 | 0 | 1 |
| 1 | CU ↑ | 1 | 0 | 0 |
| 2 | CU ↑ | 2 | 0 | 0 |
| 3 | CU ↑ | 3 | 1 | 0 |
| 4 | CU ↑ | 4 | 1 | 0 |
| 5 | CD ↑ | 3 | 1 | 0 |
| 6 | CD ↑ | 2 | 0 | 0 |
| 7 | CD ↑ | 1 | 0 | 0 |
| 8 | CD ↑ | 0 | 0 | 1 |
| 9 | CD ↑ | −1 | 0 | 1 |
| Reset | – | 0 | 0 | 1 |

**Output**

`QU` turns ON at the third up edge and remains ON while $CV \geq 3$, including at $CV = 4$. After two down edges the value falls below the preset and `QU` turns OFF. `QD` is ON whenever $CV \leq 0$, including the initial state and the underflow case ($CV = -1$). The ninth event shows that a standard CTUD continues below zero unless the program prevents it. The reset forces $CV$ to 0.

---

### Design Techniques

#### Reset and Load Strategies

| Strategy | Description | Caution |
| --- | --- | --- |
| Manual reset | Supervisor pushbutton clears the counter when the area is known to be empty | Protect with a key switch or permission level, since resetting during live operation corrupts the count |
| Load to full | `LD` sets $CV = PV$ when the area is known to be full | Use a one-shot pulse so that the load is not held TRUE and blocks counting |
| Sensor-based re-synchronization | Reset or load when a physical sensor confirms empty or full | Preferred for self-correcting systems, since counting drift is eliminated at known states |
| First-scan initialization | Reset or load at startup if the count should not carry over | Needed only when the count must not survive a power cycle |

**Load/reset priority pitfall:** In the IEC `CTUD`, reset and load override counting. If `R` or `LD` is held TRUE, counts are ignored and `CV` stays fixed.

#### Direction Sensing with Two Sensors

When a single doorway or lane handles both directions, two sensors placed in sequence determine the direction of travel. Counting only on a valid sequence rejects partial entries and noise.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> A_First: Sensor A rising edge
    Idle --> B_First: Sensor B rising edge
    A_First --> CountUp: Sensor B rising edge
    B_First --> CountDown: Sensor A rising edge
    A_First --> Idle: Timeout
    B_First --> Idle: Timeout
    CountUp --> Idle: Both sensors clear
    CountDown --> Idle: Both sensors clear
```

A valid sequence A → B generates one up pulse, and B → A generates one down pulse. The pulse (not the held sensor state) is then fed to `CU` or `CD`. A timeout returns the sequence to idle to reject incomplete passes.

```pascal
// One-shot count pulses produced by the sequence logic
xCountUpPulse   := (eState = CountUp)   AND xFirstScanInState;
xCountDownPulse := (eState = CountDown) AND xFirstScanInState;

fbCtr(CU := xCountUpPulse, CD := xCountDownPulse, R := xReset, LD := FALSE, PV := 120);
```

#### Limit Handling

Because a standard CTUD does not clamp, protect the process at both limits:

- Stop the infeed (for example, close the entry gate) when `QU` turns TRUE.
- Stop the outfeed or raise a warning when `QD` turns TRUE with an exit event still arriving.
- Alarm on $CV < 0$ or $CV > PV$ when the process physically cannot exceed those limits, since they indicate missed or double-counted events.

```pascal
xOverCount  := (fbLotCtr.CV > 120);
xUnderCount := (fbLotCtr.CV < 0);
xCountFault := xOverCount OR xUnderCount;
```

#### Percent Full and Staged Warnings

$$P_{full} = \frac{CV}{PV} \times 100\%$$

For example, with $PV = 120$ and $CV = 108$, $P_{full} = 90\%$.

```pascal
xNearlyFull := (fbLotCtr.CV >= 108) AND (fbLotCtr.CV < 120);
xFull       := (fbLotCtr.CV >= 120);
```

#### Retentive and Non-Retentive Counts

- **Retentive:** The net count survives power loss or STOP-to-RUN transitions. Appropriate for occupancy, inventory, and buffer levels where the physical contents remain after a power loss.
- **Non-retentive:** The count clears or re-initializes on power-up. Appropriate when contents are known to be empty or are re-established by a re-synchronization sequence.

Retentivity is set differently on each platform: by data memory configuration, instance DB retain settings, or counter address ranges (latched vs. non-latched).

#### Separate Counters vs. a Single CTUD

| Approach | Advantages | Disadvantages |
| --- | --- | --- |
| Single CTUD | One instance, built-in `QU` and `QD`, simple net count | Gross totals (total in, total out) are not available separately |
| Separate CTU and CTD | Gross totals for reporting; net by subtraction | Two instances to reset and keep synchronized |

With separate counters:

$$N_{net} = CV_{up} - CV_{down}$$



---

### Practical Limits

#### Scan-Time Limit on Input Frequency

A software counter detects an edge only when the input is seen FALSE in one scan and TRUE in a later scan. The maximum countable frequency on each input is limited approximately by:

$$f_{max} \approx \frac{1}{2 \times (T_{scan} + t_{filter})}$$

**Example calculation:** With $T_{scan} = 5\ \text{ms}$ and $t_{filter} = 5\ \text{ms}$:

$$f_{max} \approx \frac{1}{2 \times 0.010\ \text{s}} = 50\ \text{Hz}$$

[Inference] In practice, a derating margin (commonly 2× to 5×) is applied because scan time varies and input filters add delay. The exact margin is a design choice, not a standard.

Faster pulse trains, such as quadrature encoders with direction, require a **High-Speed Counter (HSC)**, a hardware counter that counts independently of the scan cycle and often supports up/down and quadrature modes.

#### Counter Range and Limits

| Data Type | Range | Typical Behavior at Limit |
| --- | --- | --- |
| 16-bit signed INT | −32,768 to 32,767 | Stops (IEC) or wraps with flags (Allen-Bradley SLC/MicroLogix) |
| 32-bit signed DINT | −2,147,483,648 to 2,147,483,647 | Same pattern |
| Siemens classic S_CUD | 0 to 999 | Stops at 0 and 999 |

For normal applications, values rarely approach these limits. Reaching them usually indicates a logic or sensor fault.

#### Program Scan Coverage

Both counting inputs must be evaluated on every scan. If the counter instruction is in a routine that is skipped (jump instructions, conditionally called subroutines, or inactive program sections), edges occurring during the skipped scans are missed. On Allen-Bradley platforms, the CTU and CTD rungs that share a tag must both always execute.

---

### Signal Quality Considerations

| Issue | Symptom | Remedy |
| --- | --- | --- |
| Contact bounce (mechanical switch) | Count changes by more than 1 per actuation | Configure the input filter time, add a debounce timer, or use a solid-state sensor |
| Sensor jitter (vehicle or product edges, vibration) | Double counts on one object | Add a minimum-pulse-width timer; reposition the sensor |
| Pulse too short | Missed counts in either direction | Stretch the pulse, reduce scan time, or use an HSC |
| Electrical noise | Spurious counts | Use shielded wiring, proper grounding, and filtered input modules |
| Direction ambiguity (object stops or reverses mid-passage) | Entry counted without matching exit, or reverse | Use two-sensor direction sequencing with a timeout |
| Asymmetric errors | Net count drifts steadily positive or negative | Check each sensor independently; compare against periodic physical reconciliation |

Debounce pattern using timers on both inputs:

```pascal
fbDebounceUp(IN := xRawEntry, PT := T#20ms);
fbDebounceDown(IN := xRawExit, PT := T#20ms);
fbLotCtr(CU := fbDebounceUp.Q, CD := fbDebounceDown.Q, R := xReset, LD := FALSE, PV := 120);
```

Debouncing delays detection, so it also reduces the maximum countable frequency.

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Count does not change | Inputs not reaching the PLC; wrong addresses; reset or load held TRUE; counter code not executing | Watch input bits online, check `R` and `LD`, confirm the routine is scanned |
| Count changes by many per event | No edge detection (manual arithmetic); bouncing sensor | Add rising-edge detectors; apply a debounce |
| Net count drifts over time | Missed or double-counted events on one side | Check each sensor, scan time, and filter settings; add periodic physical reconciliation |
| Count goes negative | Missed up events or extra down events; counter not initialized to match reality | Add alarm and clamp; re-synchronize at a known state |
| Count exceeds the capacity | Missed exit events or extra entry events | Add alarm; re-synchronize at a known state |
| `QD` TRUE immediately after power-up or download | Counter at zero (`CV <= 0`) | This is normal for a cleared counter; add an explicit initialization if the physical contents are not empty |
| Both inputs fire together with no net change | Simultaneous edges cancel in the standard definition | Verify vendor behavior; stagger or sequence the signals if both events are genuine |
| Count lost after power cycle | Counter not retentive | Configure retentive memory/instance retain properties |
| Logic misbehaves after porting between platforms | Differences in output definitions, single vs. dual outputs, and reset/load semantics | Re-verify against vendor documentation |

---

### Best Practices

**Key Points**

- Use a descriptive name for each counter instance (`Lot_Ctr`, `Buffer_Ctr`) and document the up event, down event, preset, and reset/load source.
- Keep reset and load logic in **one place** so that it is easy to audit.
- Re-synchronize with physical reality at known states (empty, full) to cancel accumulated drift.
- Treat `CV < 0` and `CV > PV` as fault indicators when the process cannot physically reach them.
- Use one-shot pulses for load commands to avoid blocking counting.
- Display `CV`, free capacity, and percent full on the HMI.
- Use two-sensor direction sequencing where a single opening carries traffic in both directions.
- Decide explicitly whether each counter should be retentive.
- Use hardware debounce or input filter settings before adding software delays.
- Match counter size to the maximum expected count.
- Treat vendor-specific semantics (output definitions, simultaneous-edge handling, overflow behavior) as documented platform behavior, and re-verify them when porting code between brands.

---

### Practice Exercises

1. **Basic up/down.** Write a CTUD call or an Allen-Bradley CTU/CTD pair that tracks parts on a buffer conveyor with a capacity of 30. Turn on a "buffer full" lamp at capacity and a "buffer empty" lamp at zero.
2. **Staged warnings.** For a 120-space lot, create a "nearly full" warning at 90% and a "full" alarm at 100%. Compute the count at which the warning triggers.
3. **Drift analysis.** An entry sensor misses 1 in 200 vehicles while the exit sensor is accurate. Estimate the count error after 1,000 vehicles and describe how to correct it.
4. **Simultaneous edges.** Both `CU` and `CD` rise in the same scan with $CV = 5$. State the result under the standard IEC definition, and explain why a vendor manual must be checked.
5. **Direction sequencing.** Sketch the state machine for a two-sensor doorway that counts entries and exits only on valid sequences, with a 2-second timeout for incomplete passes.
6. **Load pitfall.** A technician holds `LD` TRUE permanently. Predict the counter behavior and explain why.

---

**Conclusion**

An up/down counter maintains a net count by incrementing on one event stream and decrementing on another, comparing the result against an upper limit and a lower limit. Reliable use depends on edge detection, reset and load priority, correct handling of limits, direction sensing, retentivity, and the scan-time constraints on input frequency. Platform differences in outputs, single-block vs. paired-instruction implementations, and simultaneous-edge handling must be verified against vendor documentation. Combining proper sensor conditioning, periodic re-synchronization, and fault detection on out-of-range values yields dependable balance-tracking logic.

---

**Related Topics**

- Up Counters (CTU)
- Down Counters (CTD)
- Rising-Edge and Falling-Edge Detection (One-Shot Instructions)
- High-Speed Counters (HSC) and Quadrature Encoder Inputs
- Debounce and Input Filtering Techniques
- Retentive Memory and Power-Loss Behavior
- Comparison Instructions (EQU, GEQ, LEQ, LIM)
- Occupancy and Capacity Monitoring
- Buffer and Accumulator Conveyor Control
- Counter Data Display and Preset Entry on HMIs