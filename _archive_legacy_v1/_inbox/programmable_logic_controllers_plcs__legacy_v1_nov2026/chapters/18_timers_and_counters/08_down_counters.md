## Down Counters

### Overview

A **down counter** (CTD, "Count Down") is a PLC instruction or function block that decrements an internal numeric value by one each time its count input makes a transition from FALSE to TRUE. It is typically **loaded** with a starting value (the preset) and counts toward zero, signaling when the remaining quantity is exhausted.

Where an up counter answers "how many have occurred?", a down counter answers "how many remain?". This makes it a natural fit for remaining-quantity tracking: parts left in a hopper, empty slots in a storage rack, parking spaces available, batches remaining in an order, or operations left before a tool change.

**Key Points**

- A standard down counter counts **events (edges)**, not time and not signal duration. It responds to the **rising edge** (FALSE → TRUE) of its count-down input.
- The counter must first be **loaded** with a starting value. Without a load, the current value starts at its initial state (usually 0), and the first event drives it negative.
- The **done/output bit** in the IEC definition indicates that the current value has reached zero or below: $Q = (CV \leq 0)$.
- Behavior details (initial value, load priority, underflow handling, retentivity, and the meaning of the output bit) vary by vendor, model, and firmware. Always verify against the manual for the target platform.

---

### Purpose and Typical Applications

| Application | Counted Event | Typical Action at Zero |
| --- | --- | --- |
| Component feeder or hopper | Each part dispensed | Raise a "refill hopper" alarm |
| Parking or storage capacity | Each vehicle or pallet entering (paired with an up count for exits) | Show "FULL" and close the gate |
| Order fulfillment | Each unit packed against an ordered quantity | Stop the line and print the label |
| Tool life management | Each machining cycle against a rated tool life | Request a tool change |
| Consumables tracking | Each dispense of material, such as a label or ink cartridge use | Warn the operator of low supply |
| Countdown sequences | Each step or retry attempt | Abort or escalate after the last attempt |
| Remaining batches | Each completed batch | End the production run |

---

### Operating Principle

At each execution of the counter instruction, the PLC evaluates:

1. **Load condition.** If the load input is active, the current value is set equal to the preset value.
2. **Count edge.** If the count-down input has changed from FALSE to TRUE since the previous evaluation, the current value is decremented by 1. The PLC detects the edge by storing the previous state of the input.
3. **Comparison.** The output bit is updated based on the relation between the current value and zero.

In IEC 61131-3 terms:

$$Q = (CV \leq 0)$$

where $CV$ is the current value and $Q$ is the output.

If the counter is loaded with $PV$ and then receives $n$ valid edges, the current value is:

$$CV = PV - n$$

The remaining count reaches zero when $n = PV$.

---

### Timing Behavior

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 330" width="660" height="330" role="img" font-family="sans-serif" font-size="12">
<title>Down Counter Timing Diagram (svg_diagram)</title>
<text x="330" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Down Counter Timing Diagram, PV = 3 (svg_diagram)</text>

<text x="10" y="82" fill="currentColor">CD (count)</text>

<text x="10" y="142" fill="currentColor">LD (load)</text>

<text x="10" y="202" fill="currentColor">Q (output)</text>

<text x="10" y="270" fill="currentColor">CV (value)</text>

<path d="M 80 92 H 140 V 62 H 160 V 92 H 200 V 62 H 220 V 92 H 260 V 62 H 280 V 92 H 320 V 62 H 340 V 92 H 640" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M 80 152 V 122 H 110 V 152 H 440 V 122 H 470 V 152 H 640" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M 80 212 H 260 V 182 H 440 V 212 H 640" fill="none" stroke="currentColor" stroke-width="2" />
<g stroke="currentColor" stroke-width="1.5" fill="none">
<path d="M 80 250 H 640" />
<path d="M 80 285 H 640" />
<path d="M 80 250 V 285" />
<path d="M 110 250 V 285" />
<path d="M 140 250 V 285" />
<path d="M 200 250 V 285" />
<path d="M 260 250 V 285" />
<path d="M 320 250 V 285" />
<path d="M 440 250 V 285" />
<path d="M 640 250 V 285" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="95" y="272">0</text>
<text x="125" y="272">3</text>
<text x="170" y="272">2</text>
<text x="230" y="272">1</text>
<text x="290" y="272">0</text>
<text x="380" y="272">-1</text>
<text x="540" y="272">3</text>
</g>
<g fill="currentColor" font-size="11">
<text x="266" y="176">Q rises: CV ≤ 0</text>
<text x="115" y="116">Load sets CV = PV</text>
<text x="445" y="116">Load again</text>
<text x="346" y="56">Count continues below zero</text>
<text x="80" y="310">Each rising edge of CD decrements CV by 1. LD overrides counting.</text>
</g>
</svg>

The diagram shows these behaviors:

- A load pulse sets CV to the preset (3).
- Each rising edge on CD decrements CV by 1.
- Q turns ON when CV reaches 0 (third edge after the load).
- A fourth edge still decrements CV to −1. Q stays ON because $CV \leq 0$.
- A new load restores CV to 3 and turns Q OFF.

---

### Standard Function Block: CTD (IEC 61131-3)

#### Interface

| Parameter | Direction | Data Type | Description |
| --- | --- | --- | --- |
| `CD` | Input | BOOL | Count-down input. Decrements on a rising edge |
| `LD` | Input | BOOL | Load. Sets `CV` to `PV` while TRUE |
| `PV` | Input | INT (also SINT, DINT, LINT and unsigned variants) | Preset value loaded into `CV` |
| `Q` | Output | BOOL | TRUE when `CV <= 0` |
| `CV` | Output | Same integer family as `PV` | Current counter value |

#### Evaluation Logic

```mermaid
flowchart TD
    A["Start CTD evaluation"] --> B{"LD = TRUE?"}
    B -- Yes --> C["CV := PV"]
    B -- No --> D{"CD rising edge?"}
    D -- No --> G
    D -- Yes --> E{"CV above min of data type?"}
    E -- Yes --> F["CV := CV - 1"]
    E -- No --> G
    C --> G["Q := (CV <= 0)"]
    F --> G
    G --> H["End evaluation"]
```

**Key Points**

- Load has priority over counting in the standard definition.
- In the IEC definition, the count stops at the minimum of the data type rather than wrapping. Some vendors implement wraparound with an underflow flag instead.
- The function block needs an **instance** (a named variable of type `CTD`) that stores its state, including the previous value of `CD` used for edge detection.
- The counter does not load itself on power-up unless the program or the retained initial value does so. Provide an explicit load.

---

### Platform Implementations

| Platform | Instruction | Count Input | Load/Reset Method | Output Indicator | Current Value | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| IEC 61131-3 / CODESYS | `CTD` | `CD` | `LD` input loads `PV` into `CV` | `Q` | `CV` | Q is TRUE when `CV <= 0` |
| Allen-Bradley Logix5000 | `CTD` | Rung-in condition | Load by moving a value to `.ACC` (for example with `MOV`), or use `RES` to zero it | `.DN` | `.ACC` | 32-bit `DINT`; `.UN` set on underflow |
| Allen-Bradley SLC 500 / MicroLogix | `CTD` | Rung-in condition | `MOV` into `.ACC`, or `RES` | `.DN` | `.ACC` | 16-bit signed; `.UN` on underflow |
| Siemens S7-1200/S7-1500 | `CTD` (IEC counter, uses an instance DB) | `CD` | `LD` | `Q` | `CV` | Selectable integer type; counting stops at the lower limit |
| Siemens S7-300/400 (classic STEP 7) | `S_CD` | `CD` | `S` (set) input loads `PV` | `Q` | `CV` / `CV_BCD` | Range 0–999; `Q` is TRUE when the count is greater than 0 |
| Mitsubishi FX series | Typically an up counter with a comparison, or the dedicated up/down counters (C200 and above) | Rung-in condition | `RST` and `MOV` | Counter contact or comparison result | Counter's current value register | Model-specific address ranges; verify the manual |

**Important:** The output semantics differ across platforms. The IEC `CTD` output is TRUE at zero or below, while classic Siemens `S_CD` output is TRUE while the count is greater than zero. Logic ported between platforms must be re-verified.

#### Allen-Bradley Logix5000 Details

In Logix5000, a down counter uses the same structured `COUNTER` tag as the up counter:

| Member | Meaning for CTD |
| --- | --- |
| `.PRE` | Preset value (DINT). Often used as the comparison reference or as the value to load |
| `.ACC` | Accumulated value (DINT). Decrements on each false-to-true rung transition |
| `.CD` | Count-down enable bit (follows rung state) |
| `.DN` | Done bit. In Logix5000, it is set when `.ACC >= .PRE`, the same relation used for up counters |
| `.OV` | Overflow bit (set on rollover above 2,147,483,647) |
| `.UN` | Underflow bit: set when `.ACC` decrements past −2,147,483,648 and rolls to 2,147,483,647 |

**Important:** In Logix5000, `.DN` follows `.ACC >= .PRE` for both CTU and CTD, and a CTD with a nonzero `.ACC` typically requires the programmer to define what "empty" means, usually through a comparison such as `.ACC <= 0` (an `LEQ` or `EQU` instruction). Do not assume `.DN` represents "empty" on this platform. [Inference] Many Logix5000 programs therefore use explicit comparison instructions on `.ACC` for down-count logic; confirm the done-bit behavior in the instruction reference for the specific controller and firmware.

---

### Ladder Logic Examples

#### Rockwell-Style Down Counter (Counter Tag `Hopper_Ctr`)

```text
Rung 0 - Load hopper quantity on refill
|  Hopper_Refilled
|----] [--------------------[ MOV  500  Hopper_Ctr.ACC ]--|

Rung 1 - Count parts dispensed
|  Part_Dispensed       +-----------------------+
|----] [----------------|CTD                    |
|                       | Counter   Hopper_Ctr  |
|                       | Preset        500     |
|                       | Accum         500     |
|                       +-----------------------+

Rung 2 - Hopper empty indication (explicit comparison)
|  +-------------------+          Hopper_Empty_Lamp
|--| LEQ Hopper_Ctr.ACC 0 |--------------( )-----------|
|  +-------------------+
```

#### IEC-Style Graphical Representation

```text
         +-------------+
|     CTD     |
 Part ---|CD         Q |-- Hopper_Empty
 Load ---|LD        CV |-- Parts_Remaining
    500--|PV           |
         +-------------+
```

---

### Structured Text Examples

#### Example: Hopper Monitoring with CTD

```pascal
PROGRAM HopperMonitor
VAR
    xPartDispensed   : BOOL;   // Pulse from dispense sensor
    xHopperRefilled  : BOOL;   // Pulse when operator refills hopper
    xHopperEmpty     : BOOL;   // Output: hopper is empty
    iPartsRemaining  : INT;    // Live remaining count for HMI
    fbHopperCtr      : CTD;    // Counter instance
END_VAR

fbHopperCtr(
    CD := xPartDispensed,
    LD := xHopperRefilled,
    PV := 500
);

xHopperEmpty    := fbHopperCtr.Q;
iPartsRemaining := fbHopperCtr.CV;
```

#### Example: Siemens SCL (S7-1200/1500)

```pascal
"HopperCounter_DB"(
    CD := "Part_Dispensed",
    LD := "Hopper_Refilled",
    PV := 500,
    Q  => "Hopper_Empty",
    CV => "Parts_Remaining"
);
```

#### Example: Manual Down Counter with Edge Detection (Without a CTD Block)

A down counter can be built from a subtraction and a rising-edge detector. This is useful for custom limits, a lower bound other than zero, or platforms without a suitable counter instruction.

```pascal
VAR
    xSensor    : BOOL;
    xLoad      : BOOL;
    fbEdge     : R_TRIG;
    diRemain   : DINT;
    diStartQty : DINT := 500;
END_VAR

fbEdge(CLK := xSensor);

IF xLoad THEN
    diRemain := diStartQty;
ELSIF fbEdge.Q AND (diRemain > 0) THEN
    diRemain := diRemain - 1;       // Clamp at zero
END_IF

xEmpty := (diRemain <= 0);
```

The guard `diRemain > 0` clamps the value at zero so it never goes negative. Without an edge detector, the subtraction would run on every scan while the sensor is TRUE, producing a runaway count.

---

### Worked Example: Pulse Trace

For a counter with $PV = 3$, loaded once, then receiving five count edges, then loaded again:

**Example**

| Event | CD Edge | LD | CV | Q |
| --- | --- | --- | --- | --- |
| Initial (before load) | – | 0 | 0 | 1 |
| Load | – | 1 | 3 | 0 |
| 1 | ↑ | 0 | 2 | 0 |
| 2 | ↑ | 0 | 1 | 0 |
| 3 | ↑ | 0 | 0 | 1 |
| 4 | ↑ | 0 | −1 | 1 |
| 5 | ↑ | 0 | −2 | 1 |
| Load | – | 1 | 3 | 0 |

**Output**

Before the first load, CV is 0, so Q is TRUE (since $CV \leq 0$). This is a common commissioning surprise: an unloaded CTD reports "empty". After the load, Q goes FALSE. At the third edge the current value reaches zero and Q turns ON. Further edges continue to decrement CV below zero unless the program clamps the value. Loading again restores CV to 3 and clears Q.

---

### Combining Up and Down Counting

Many applications need both directions, such as parking occupancy or buffer fill level. Two approaches exist:

| Approach | Description | When to Use |
| --- | --- | --- |
| Single CTUD block | One IEC `CTUD` instance with `CU` for entries and `CD` for exits | Preferred when the platform provides it |
| Separate CTU and CTD | Two counters with a derived difference | Platforms lacking a combined block, or when separate totals are needed |

With separate counters, the net occupancy is:

$$N_{net} = CV_{up} - CV_{down}$$

For a car park of capacity $C$, the number of free spaces is:

$$N_{free} = C - N_{net}$$



---

### Design Techniques

#### Load Strategies

| Strategy | Description | Caution |
| --- | --- | --- |
| Manual load on refill | Operator action or sensor loads the full quantity | Verify the load happens only after an actual refill |
| Recipe-driven load | HMI or recipe supplies the quantity for each job | Validate that the quantity is positive and within range |
| Load on job start | A start-of-batch pulse loads the order quantity | Use a one-shot so that the load is not held TRUE and blocks counting |
| First-scan load | Load an initial value at startup | Needed when the counter must not begin at zero after a restart |

**Load priority pitfall:** In the IEC `CTD`, the load input overrides counting. If `LD` is held TRUE, `CV` stays at `PV` and counts are ignored. Use a one-shot pulse for the load unless a held load is intentional.

#### Retentive and Non-Retentive Counts

- **Retentive:** The remaining count survives power loss or STOP-to-RUN transitions. Appropriate for hopper levels, tool life, and remaining order quantities where an interrupted job should resume.
- **Non-retentive:** The count clears or re-initializes on power-up. Appropriate only when the quantity is reloaded from a recipe at start.

Retentivity is set differently on each platform: by data memory configuration, instance DB retain settings, or counter address ranges (latched vs. non-latched).

#### Low-Level Warning Thresholds

A down counter offers more than a single "empty" event. Comparison logic on `CV` can produce staged warnings:

```pascal
xLowWarning  := (fbHopperCtr.CV <= 50) AND (fbHopperCtr.CV > 0);
xEmptyAlarm  := (fbHopperCtr.CV <= 0);
```

The percent remaining is:

$$P_{remaining} = \frac{CV}{PV} \times 100\%$$

For example, with $PV = 500$ and $CV = 50$, $P_{remaining} = 10\%$.

#### Zero-Crossing and Underflow Protection

Because standard counters can continue below zero, protect the process:

- Stop the consuming equipment when `Q` turns TRUE, rather than allowing extra events.
- Clamp the value at zero in custom logic, or block count input while `Q` is TRUE.
- Alarm on negative values, since they indicate missed refill events, double counts, or a missing load.

```pascal
fbCtr(CD := xSensor AND NOT xEmpty, LD := xLoadPulse, PV := 500);
```

[Inference] Gating the count input with the empty flag creates a feedback path, so verify that a valid event arriving at the instant of reaching zero is handled the way the process expects.

#### Cascaded Down Counters

Down counters can be chained to track hierarchical quantities, such as units remaining in a case and cases remaining on a pallet:

```pascal
fbUnitCtr(CD := xUnitPacked, LD := xCaseLoad, PV := 12);
fbCaseCtr(CD := fbUnitCtr.Q AND xCaseLoad, LD := xPalletLoad, PV := 8);
```

Use a one-shot pulse (such as the case-complete event) as the count input of the second counter so it decrements exactly once per cycle, not on every scan while the first counter's output is TRUE.

---

### Practical Limits

#### Scan-Time Limit on Input Frequency

A software counter detects an edge only when the input is seen FALSE in one scan and TRUE in a later scan. The maximum countable frequency is limited approximately by:

$$f_{max} \approx \frac{1}{2 \times (T_{scan} + t_{filter})}$$

**Example calculation:** With $T_{scan} = 8\ \text{ms}$ and $t_{filter} = 2\ \text{ms}$:

$$f_{max} \approx \frac{1}{2 \times 0.010\ \text{s}} = 50\ \text{Hz}$$

[Inference] In practice, a derating margin (commonly 2× to 5×) is applied because scan time varies and input filters add delay. The exact margin is a design choice, not a standard.

Pulses faster than this limit require a **High-Speed Counter (HSC)**, a hardware counter that counts independently of the scan cycle. Many HSCs support direction control and down-count modes.

#### Counter Range and Underflow

| Data Type | Range | Typical Behavior at Lower Limit |
| --- | --- | --- |
| 16-bit signed INT | −32,768 to 32,767 | Stops (IEC) or wraps with underflow flag (Allen-Bradley SLC/MicroLogix) |
| 32-bit signed DINT | −2,147,483,648 to 2,147,483,647 | Same pattern |
| Siemens classic S_CD | 0 to 999 | Stops at 0 |

For normal use, the value rarely approaches the lower limit; an underflow typically indicates a logic or sensor fault.

#### Program Scan Coverage

A counter instruction must execute on every scan to see each edge. If the instruction sits in a routine that is skipped (jump instructions, conditionally called subroutines, or inactive program sections), edges during the skipped scans can be missed. Place counting logic in code that always executes.

---

### Signal Quality Considerations

| Issue | Symptom | Remedy |
| --- | --- | --- |
| Contact bounce (mechanical switch) | Remaining count drops by more than 1 per actuation | Configure the input filter time, add a debounce timer, or use a solid-state sensor |
| Sensor jitter (product edges, vibration) | Double decrement on one object | Add a minimum-pulse-width timer; reposition the sensor |
| Pulse too short | Missed decrements, so the displayed quantity is higher than reality | Stretch the pulse, reduce scan time, or use an HSC |
| Electrical noise | Spurious decrements | Use shielded wiring, proper grounding, and filtered input modules |

Debounce pattern using a timer:

```pascal
fbDebounce(IN := xRawSensor, PT := T#20ms);
fbHopperCtr(CD := fbDebounce.Q, LD := xLoadPulse, PV := 500);
```

The `TON` timer (`fbDebounce`) passes the sensor signal only after it has been TRUE for 20 ms. Debouncing delays detection, so it also reduces the maximum countable frequency.

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Output is TRUE immediately after power-up or download | Counter never loaded, so `CV = 0` and `Q = (CV <= 0)` | Add an explicit load or first-scan initialization |
| Count does not decrement | Input not reaching the PLC; wrong address; load input held TRUE; counter code not executing | Watch the input bit online, check `LD`, confirm the routine is scanned |
| Count drops by many per event | No edge detection (manual subtract); bouncing sensor | Add a rising-edge detector; apply a debounce |
| Count drifts from the physical quantity | Missed or double-counted events | Check scan time, input filters, and sensor placement; add periodic physical reconciliation |
| Output never turns ON | Preset too large, load repeatedly re-applied, wrong done-bit semantics for the platform | Monitor `PV`/`CV`; check platform output definition |
| Value goes negative | Missed load, extra events, or no clamp | Add a clamp or alarm; verify the load logic |
| Remaining quantity lost after power cycle | Counter not retentive | Configure retentive memory/instance retain properties |
| Logic misbehaves after porting between platforms | Differences in done-bit and load semantics | Re-verify output definitions against vendor documentation |

---

### Best Practices

**Key Points**

- Always load the counter explicitly. Do not rely on its initial value.
- Use a descriptive name for each counter instance (`Hopper_Ctr`, `ToolLife_Ctr`) and document the counted event, starting quantity, and load source.
- Use one-shot pulses for load commands to avoid blocking counting.
- Display `CV` (remaining) and, where useful, the percentage remaining on the HMI.
- Add staged warnings (low, critical, empty) based on comparisons with `CV`.
- Stop or inhibit the consuming process when the count reaches zero, and alarm on negative values.
- Decide explicitly whether each counter should be retentive.
- Use hardware debounce or input filter settings before adding software delays.
- Reconcile the software count with physical reality at defined events (refill, job start), since missed edges cause drift.
- Treat vendor-specific semantics (output-bit definition, load method, underflow handling) as documented platform behavior, and re-verify them when porting code between brands.

---

### Practice Exercises

1. **Basic countdown.** Write a rung or function block call that loads a counter with 25, decrements it on each part removed from a magazine, and lights a lamp when the magazine is empty.
2. **Staged warnings.** For a 500-part hopper, create a "low" warning at 10% remaining and an "empty" alarm at zero. Compute the count at which the low warning triggers.
3. **Load pitfall.** A technician holds the load input TRUE permanently. Predict the counter behavior and explain why.
4. **Parking capacity.** Design a counter arrangement for a 120-space car park using one CTUD block, then using separate CTU and CTD blocks. Compute the free spaces when the net count is 87.
5. **Underflow study.** A 16-bit counter loaded with 100 starts at zero after a power cycle and then receives 10 edges. State its value and output, and describe how to prevent the problem.

---

**Conclusion**

A down counter tracks the quantity remaining by starting from a loaded preset and decrementing on each qualified event, then signaling when the quantity is exhausted. Reliable use depends on explicit loading, edge detection, load priority, retentivity, and the scan-time limit on input frequency. Platform differences in done-bit definitions, load methods, and underflow behavior must be verified against vendor documentation. Combining proper sensor conditioning, staged warnings, and a clear load strategy yields dependable remaining-quantity logic.

---

**Related Topics**

- Up Counters (CTU)
- Up/Down Counters (CTUD)
- Rising-Edge and Falling-Edge Detection (One-Shot Instructions)
- High-Speed Counters (HSC) and Direction Control
- Debounce and Input Filtering Techniques
- Retentive Memory and Power-Loss Behavior
- Comparison Instructions (EQU, GEQ, LEQ, LIM)
- Inventory and Hopper Level Monitoring
- Tool Life and Preventive Maintenance Counting
- Counter Data Display and Preset Entry on HMIs