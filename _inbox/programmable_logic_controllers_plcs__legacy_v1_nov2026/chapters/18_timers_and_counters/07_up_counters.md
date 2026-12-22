## Up Counters

### Overview

An **up counter** (CTU, "Count Up") is a PLC instruction or function block that increments an internal numeric value by one each time its count input makes a transition from FALSE to TRUE. It compares the accumulated value against a programmed **preset value** and sets a **done/output bit** once the preset is reached or exceeded.

Up counters turn discrete events into numbers. Those events can be parts passing a sensor, bottles entering a carton, machine cycles completed, or alarms triggered. The numbers then drive decisions such as stopping a conveyor, triggering a diverter, scheduling maintenance, or closing a batch.

**Key Points**

- A counter counts **events (edges)**, not time and not the duration of a signal.
- Standard counters respond only to the **rising edge** (FALSE → TRUE) of the count input. Holding the input TRUE does not keep incrementing the count.
- The **current value** (accumulator) and the **preset value** are separate quantities. The output is usually a comparison of the two.
- A dedicated **reset** is required to return the count to zero. The counter does not reset itself when the preset is reached.
- Behavior details (overflow, reset priority, retentivity) vary by vendor, model, and firmware. Always verify against the manual for the target platform.

---

### Purpose and Typical Applications

| Application | Counted Event | Typical Preset Action |
| --- | --- | --- |
| Bottle/carton packing | Each bottle passing a photoelectric sensor | Release full carton, reset |
| Palletizing | Each case delivered to a pallet station | Signal pallet complete |
| Batch production | Each completed batch cycle | Stop line after N batches |
| Preventive maintenance | Machine cycles (strokes, starts) | Raise a service-due alarm |
| Quality control | Rejected parts | Alarm when reject count exceeds a threshold |
| Inventory/throughput | Items passing a gate | Report total production |
| Sequencing | Steps or repetitions in a recipe | Advance to the next sequence step |

---

### Operating Principle

At each execution of the counter instruction, the PLC evaluates:

1. **Reset condition.** If the reset input is active, the current value is cleared to 0 (and, on some platforms, the status bits are cleared too).
2. **Count edge.** If the count input has changed from FALSE to TRUE since the previous evaluation, the current value is incremented by 1. The PLC detects this by storing the previous state of the input in memory.
3. **Comparison.** The done/output bit is updated based on the relation between the current value and the preset.

In IEC 61131-3 terms, the output is:

$$Q = (CV \geq PV)$$

where $CV$ is the current value, $PV$ is the preset value, and $Q$ is the output.

Because the instruction detects edges between consecutive evaluations, the count input must be **FALSE in one evaluation and TRUE in the next** for a count to register. This leads to the scan-time limits described later.

---

### Timing Behavior

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 330" width="660" height="330" role="img" font-family="sans-serif" font-size="12">
<title>Up Counter Timing Diagram (svg_diagram)</title>
<text x="330" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Up Counter Timing Diagram, PV = 3 (svg_diagram)</text>

<text x="10" y="82" fill="currentColor">CU (count)</text>

<text x="10" y="142" fill="currentColor">R (reset)</text>

<text x="10" y="202" fill="currentColor">Q (output)</text>

<text x="10" y="270" fill="currentColor">CV (value)</text>

<path d="M 80 92 H 110 V 62 H 130 V 92 H 170 V 62 H 190 V 92 H 230 V 62 H 250 V 92 H 290 V 62 H 310 V 92 H 450 V 62 H 470 V 92 H 640" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M 80 152 H 380 V 122 H 410 V 152 H 640" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M 80 212 H 230 V 182 H 380 V 212 H 640" fill="none" stroke="currentColor" stroke-width="2" />
<g stroke="currentColor" stroke-width="1.5" fill="none">
<path d="M 80 250 H 640" />
<path d="M 80 285 H 640" />
<path d="M 80 250 V 285" />
<path d="M 110 250 V 285" />
<path d="M 170 250 V 285" />
<path d="M 230 250 V 285" />
<path d="M 290 250 V 285" />
<path d="M 380 250 V 285" />
<path d="M 450 250 V 285" />
<path d="M 640 250 V 285" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="95" y="272">0</text>
<text x="140" y="272">1</text>
<text x="200" y="272">2</text>
<text x="260" y="272">3</text>
<text x="335" y="272">4</text>
<text x="415" y="272">0</text>
<text x="545" y="272">1</text>
</g>
<g fill="currentColor" font-size="11">
<text x="236" y="176">Q rises: CV ≥ PV</text>
<text x="385" y="116">Reset clears CV and Q</text>
<text x="296" y="56">Count continues past PV</text>
<text x="80" y="310">Each rising edge of CU increments CV by 1. R overrides counting.</text>
</g>
</svg>

The diagram shows these behaviors:

- Each rising edge on CU increments CV by 1.
- Q turns ON at the third pulse, when $CV = PV = 3$.
- The fourth pulse still increments CV to 4. Q stays ON because $CV \geq PV$.
- Activating R forces CV to 0 and Q to OFF.
- After the reset is released, counting resumes from 0.

---

### Standard Function Block: CTU (IEC 61131-3)

#### Interface

| Parameter | Direction | Data Type | Description |
| --- | --- | --- | --- |
| `CU` | Input | BOOL | Count-up input. Increments on a rising edge |
| `R` | Input | BOOL | Reset. Sets `CV` to 0 while TRUE |
| `PV` | Input | INT (also SINT, DINT, LINT and unsigned variants) | Preset value |
| `Q` | Output | BOOL | TRUE when `CV >= PV` |
| `CV` | Output | Same integer family as `PV` | Current counter value |

#### Evaluation Logic

```mermaid
flowchart TD
    A["Start CTU evaluation"] --> B{"R = TRUE?"}
    B -- Yes --> C["CV := 0"]
    B -- No --> D{"CU rising edge?"}
    D -- No --> G
    D -- Yes --> E{"CV below max of data type?"}
    E -- Yes --> F["CV := CV + 1"]
    E -- No --> G
    C --> G["Q := (CV >= PV)"]
    F --> G
    G --> H["End evaluation"]
```

**Key Points**

- Reset has priority over counting in the standard definition.
- In the IEC definition, the count stops at the maximum of the data type rather than wrapping. Some vendors implement wraparound with an overflow flag instead (see the platform table below).
- The function block needs an **instance** (a named variable of type `CTU`) that stores its state, including the previous value of `CU` used for edge detection.

---

### Platform Implementations

| Platform | Instruction | Count Input | Reset Method | Done Indicator | Current Value | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| IEC 61131-3 / CODESYS | `CTU` | `CU` | `R` input | `Q` | `CV` | Range depends on the data type of `PV` |
| Allen-Bradley Logix5000 (ControlLogix/CompactLogix) | `CTU` | Rung-in condition | Separate `RES` instruction with the same tag | `.DN` | `.ACC` | 32-bit `DINT`; `.OV` set on overflow; `.PRE` is the preset |
| Allen-Bradley SLC 500 / MicroLogix | `CTU` | Rung-in condition | `RES` instruction | `.DN` | `.ACC` | 16-bit signed (−32,768 to 32,767); `.OV` on overflow |
| Siemens S7-1200/S7-1500 | `CTU` (IEC counter, uses an instance DB) | `CU` | `R` | `Q` | `CV` | Selectable integer type; counting stops at the type's upper limit |
| Siemens S7-300/400 (classic STEP 7) | `S_CU` | `CU` | `R` | `Q` | `CV` / `CV_BCD` | Range 0–999; `Q` is TRUE when the count is greater than 0, not when it reaches `PV` |
| Mitsubishi FX series | `OUT Cn Kx` | Rung-in condition | `RST Cn` | Counter contact `Cn` | Counter's current value register | 16-bit counters range 0–32,767; model-specific address ranges |

**Important:** The differences in the "Done" semantics matter. Siemens classic `S_CU` and IEC `CTU` have different output definitions, so ported logic must be re-verified. Counter address ranges, retentive areas, and overflow handling also vary by model and firmware.

#### Allen-Bradley Logix5000 Details

In Logix5000, a counter is a structured tag of type `COUNTER` with these members:

| Member | Meaning |
| --- | --- |
| `.PRE` | Preset value (DINT) |
| `.ACC` | Accumulated value (DINT) |
| `.CU` | Count-up enable bit (follows rung state) |
| `.CD` | Count-down enable bit (used by CTD) |
| `.DN` | Done: set when `.ACC >= .PRE` |
| `.OV` | Overflow: set when `.ACC` rolls over from 2,147,483,647 to −2,147,483,648 |
| `.UN` | Underflow: set when `.ACC` rolls under from −2,147,483,648 to 2,147,483,647 |

The `CTU` instruction increments `.ACC` on each false-to-true rung transition. To clear the counter, a `RES` instruction referencing the same tag resets `.ACC` to 0 and clears the status bits.

---

### Ladder Logic Examples

#### Rockwell-Style Counter (Counter Tag `Bottle_Ctr`)

```text
Rung 0 - Count bottles
|  Bottle_Sensor        +-----------------------+
|----] [----------------|CTU                    |
|                       | Counter   Bottle_Ctr  |
|                       | Preset         12     |
|                       | Accum           0     |
|                       +-----------------------+

Rung 1 - Reset when carton leaves
|  Carton_Released
|----] [------------------------------( RES Bottle_Ctr )--|

Rung 2 - Full carton output
|  Bottle_Ctr.DN                      Carton_Full_Lamp
|----] [------------------------------------( )-----------|
```

#### IEC-Style Graphical Representation

```text
         +-------------+
|     CTU     |
 Sensor--|CU         Q |-- Carton_Full
 Reset --|R         CV |-- Bottle_Count
     12--|PV           |
         +-------------+
```

---

### Structured Text Examples

#### Example: Carton Packing with CTU

```pascal
PROGRAM CartonPacking
VAR
    xBottleSensor    : BOOL;   // Photoelectric sensor input
    xCartonReleased  : BOOL;   // Pulse when full carton leaves station
    xManualReset     : BOOL;   // Operator reset button
    xCartonFull      : BOOL;   // Output: carton is complete
    iBottleCount     : INT;    // Live count for HMI
    fbBottleCtr      : CTU;    // Counter instance
END_VAR

fbBottleCtr(
    CU := xBottleSensor,
    R  := xCartonReleased OR xManualReset,
    PV := 12
);

xCartonFull  := fbBottleCtr.Q;
iBottleCount := fbBottleCtr.CV;
```

#### Example: Siemens SCL (S7-1200/1500)

```pascal
"BottleCounter_DB"(
    CU := "Bottle_Sensor",
    R  := "Carton_Released" OR "Manual_Reset",
    PV := 12,
    Q  => "Carton_Full",
    CV => "Bottle_Count"
);
```

#### Example: Manual Counter with Edge Detection (Without a CTU Block)

A counter can be built from an addition and a rising-edge detector. This is useful for custom limits, 32/64-bit counts, or platforms without a suitable counter instruction.

```pascal
VAR
    xSensor   : BOOL;
    xReset    : BOOL;
    fbEdge    : R_TRIG;
    diCount   : DINT;
END_VAR

fbEdge(CLK := xSensor);

IF xReset THEN
    diCount := 0;
ELSIF fbEdge.Q AND (diCount < 2147483647) THEN
    diCount := diCount + 1;
END_IF
```

The `diCount < 2147483647` guard prevents overflow. Without an edge detector, an addition would execute on every scan while the sensor is TRUE, producing a runaway count.

---

### Mitsubishi FX-Style Instruction List Example

```text
LD   X000        // Bottle sensor
OUT  C0 K12      // Count up to 12
LD   X001        // Carton released
RST  C0          // Reset counter
LD   C0          // Counter contact (ON at preset)
OUT  Y000        // Carton full lamp
```

**Note:** On FX-series 16-bit counters, counting generally stops at the set value, unlike IEC `CTU`, which continues past `PV`. Verify against the manual for the specific model. Latched (battery-backed) and non-latched counter ranges also differ by model.

---

### Worked Example: Pulse Trace

For a counter with $PV = 3$, with reset applied after the fifth event:

**Example**

| Event # | Sensor Edge | Reset | CV | Q |
| --- | --- | --- | --- | --- |
| Initial | – | 0 | 0 | 0 |
| 1 | ↑ | 0 | 1 | 0 |
| 2 | ↑ | 0 | 2 | 0 |
| 3 | ↑ | 0 | 3 | 1 |
| 4 | ↑ | 0 | 4 | 1 |
| 5 | ↑ | 0 | 5 | 1 |
| Reset | – | 1 | 0 | 0 |
| 6 | ↑ | 0 | 1 | 0 |

**Output**

At the third edge the output turns ON. It stays ON through the fourth and fifth edges because the comparison is $CV \geq PV$. The reset forces both CV and Q to zero, and counting restarts at 1.

---

### Design Techniques

#### Reset Strategies

| Strategy | Description | Caution |
| --- | --- | --- |
| Manual reset | Operator pushbutton clears the counter | Add a confirmation or interlock if the count has production value |
| Process-complete reset | Reset when a downstream event confirms the cycle finished (e.g., carton left the station) | Preferred for batch counting because the done bit stays ON long enough for other logic to act |
| Self-reset on done bit | Use the done bit to reset the same counter | The done bit may be ON for less than one scan, so downstream logic may miss it. Latch the result first |
| First-scan reset | Clear counters at startup | Needed only when the count should not survive a power cycle or mode change |

**Self-reset pitfall:** If `Counter.DN` resets the same counter in the same scan, the output lasts at most one scan on many platforms. Capture the event with a latch or one-shot:

```pascal
IF fbBottleCtr.Q THEN
    xCartonFullLatch := TRUE;      // Latch for downstream use
END_IF

// Reset the counter only after the downstream action acknowledges
fbBottleCtr.R := xCartonFullLatch AND xCartonAck;
```

#### Retentive and Non-Retentive Counts

- **Retentive:** The current value survives power loss or STOP-to-RUN transitions. Appropriate for production totals and maintenance cycle counts.
- **Non-retentive:** The count clears on power-up. Appropriate for per-cycle batch counts.

Retentivity is set differently on each platform: by data memory configuration, instance DB retain settings, or counter address ranges (latched vs. non-latched).

#### Runtime Preset Changes

The preset can be changed during operation, for example from an HMI recipe. Consider:

- If the new preset is **less than or equal to** the current value, the done bit turns ON immediately on the next evaluation.
- If the new preset is greater, the done bit turns OFF on the next evaluation (on platforms where the output is a live comparison).
- Validate preset entries (range checks) before applying them.

#### Cascaded Counters

Counters can be chained so one counter's output feeds another's count input, forming multi-level counts such as bottles → cartons → pallets:

```pascal
fbBottleCtr(CU := xBottleSensor, R := xCartonReleased, PV := 12);
fbCartonCtr(CU := xCartonReleased, R := xPalletReleased, PV := 8);

xPalletFull := fbCartonCtr.Q;
```

Total items per pallet:

$$N_{total} = PV_{bottle} \times PV_{carton} = 12 \times 8 = 96$$

Use a one-shot pulse (such as `xCartonReleased`) as the count input for the second counter, so it increments exactly once per cycle, not on each scan the done bit is TRUE.

#### Counting Within a Range

To act on a count window (for example, "between 5 and 10"), compare the current value instead of relying on the done bit:

```pascal
xInWindow := (fbCtr.CV >= 5) AND (fbCtr.CV <= 10);
```

---

### Practical Limits

#### Scan-Time Limit on Input Frequency

A software counter detects an edge only when the input is seen FALSE in one scan and TRUE in a later scan. For both states to be reliably observed, each must last at least one scan time ($T_{scan}$), plus any input filter delay ($t_{filter}$). Therefore, the period of the fastest countable pulse train is at least $2 \times (T_{scan} + t_{filter})$ in the simplest worst case:

$$f_{max} \approx \frac{1}{2 \times (T_{scan} + t_{filter})}$$

**Example calculation:** With $T_{scan} = 10\ \text{ms}$ and $t_{filter} = 0$:

$$f_{max} \approx \frac{1}{2 \times 0.010\ \text{s}} = 50\ \text{Hz}$$

[Inference] In practice, a derating margin (commonly 2× to 5×) is applied because scan time varies and input filters add delay. The exact margin is a design choice, not a standard.

Pulses faster than this limit require a **High-Speed Counter (HSC)**, a hardware counter built into certain CPU inputs or special modules that counts independently of the scan cycle. Sensors producing kHz-range pulses (encoders, flow meters, tachometers) generally require HSC inputs.

#### Counter Range and Overflow

| Data Type | Range | Typical Behavior at Limit |
| --- | --- | --- |
| 16-bit signed INT | −32,768 to 32,767 | Stops (IEC) or wraps with overflow flag (Allen-Bradley SLC/MicroLogix) |
| 32-bit signed DINT | −2,147,483,648 to 2,147,483,647 | Same pattern |
| Siemens classic S_CU | 0 to 999 | Stops at 999 |

For totals that may exceed the range (for example, lifetime production counts), use a 32-bit or 64-bit counter, or add a carry into a second counter (a "rollover count").

#### Program Scan Coverage

A counter instruction must execute on every scan to see each edge. If the instruction sits in a routine that is skipped (jump instructions, conditionally called subroutines, or inactive program sections), edges occurring during the skipped scans can be missed. Place counting logic in code that is always executed.

---

### Signal Quality Considerations

| Issue | Symptom | Remedy |
| --- | --- | --- |
| Contact bounce (mechanical switch) | Count increments by more than 1 per actuation | Configure the input filter time, add a debounce timer, or use a solid-state sensor |
| Sensor jitter (product edges, vibration) | Double counts on one object | Add a small on-delay or minimum-pulse-width timer; reposition the sensor |
| Pulse too short | Missed counts | Increase the pulse width (stretch with external hardware), reduce scan time, or use an HSC |
| Electrical noise | Spurious counts | Use shielded wiring, proper grounding, and filtered input modules |
| Sensor "blind spots" (gaps between products too small) | Adjacent products merge into one pulse | Use a faster sensor or a narrower sensing beam |

Debounce pattern using a timer:

```pascal
fbDebounce(IN := xRawSensor, PT := T#20ms);
fbBottleCtr(CU := fbDebounce.Q, R := xReset, PV := 12);
```

The `TON` timer (`fbDebounce`) passes the sensor signal only after it has been TRUE for 20 ms. Debouncing delays detection, so it also reduces the maximum countable frequency.

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Count does not increment | Input not reaching the PLC; wrong address; counter code not executing | Verify the input LED, watch the input bit online, confirm the routine is scanned |
| Count increments by many per event | No edge detection (manual add); bouncing sensor | Add a rising-edge detector; apply a debounce |
| Count misses events | Pulses faster than scan or filter capability | Check scan time and input filter settings; consider an HSC |
| Done bit never turns ON | Preset too large, wrong preset units, reset active continuously | Monitor `PV`/`CV`; check that the reset input is not stuck TRUE |
| Done bit flickers | Self-reset on the done bit | Latch the event or reset after acknowledgement |
| Count lost after power cycle | Counter not retentive | Configure retentive memory/instance retain properties |
| Unexpected count after download or mode change | Counter state initialized or preserved based on download settings | Review initial values and first-scan logic |
| Count goes negative or wraps | Overflow of a 16-bit counter | Use a wider data type or a rollover mechanism |

---

### Best Practices

**Key Points**

- Use a descriptive name for each counter instance (`Bottle_Ctr`, `Reject_Ctr`) and document the counted event, preset, and reset source.
- Keep reset logic in **one place** so that it is easy to audit.
- Display `CV` and `PV` on the HMI so operators can see progress and diagnose faults.
- Guard against presets of zero or negative values where the process depends on a meaningful count.
- Use hardware debounce or input filter settings before adding software delays.
- Match counter size to the maximum expected count, including lifetime totals.
- Decide explicitly whether each counter should be retentive.
- Simulate pulse trains (forced inputs or a test routine) during commissioning to confirm preset, reset, and overflow behavior.
- Treat vendor-specific semantics (done-bit definition, stop-at-preset vs. continue, overflow handling) as documented platform behavior, and re-verify them when porting code between brands.

---

### Practice Exercises

1. **Basic count.** Write a ladder rung that counts a proximity sensor and turns on an output when 20 parts have passed. Add a reset pushbutton.
2. **Carton and pallet.** Cascade two counters so that 10 bottles fill a carton and 6 cartons fill a pallet. Determine total bottles per pallet.
3. **Debounce.** Add a 15 ms debounce before the counter input and calculate how it changes the maximum counting frequency for a 5 ms scan time.
4. **Preset change.** An HMI changes the preset from 12 to 8 while the current count is 10. Predict the done bit behavior and explain why.
5. **Overflow study.** Estimate how long a 16-bit signed counter incrementing at 2 Hz takes to reach 32,767. (Answer: $32{,}767 / 2 \approx 16{,}384\ \text{s} \approx 4.55\ \text{hours}$.)

---

**Conclusion**

An up counter converts discrete events into a running total and compares it to a preset to trigger actions. Reliable counting depends on understanding edge detection, reset priority, data-type limits, retentivity, and the scan-time constraints on input frequency. Platform differences in done-bit definitions, overflow behavior, and reset mechanisms must be verified against vendor documentation. Combining proper sensor conditioning, a clean reset strategy, and appropriate counter sizing yields dependable counting logic.

---

**Related Topics**

- Down Counters (CTD)
- Up/Down Counters (CTUD)
- Rising-Edge and Falling-Edge Detection (One-Shot Instructions)
- High-Speed Counters (HSC) and Quadrature Encoder Inputs
- Debounce and Input Filtering Techniques
- Retentive Memory and Power-Loss Behavior
- Timer and Counter Combinations (Rate and Frequency Measurement)
- Comparison Instructions (EQU, GEQ, LES, LIM)
- Batch Counting and Production Totalization
- Counter Data Display and Preset Entry on HMIs