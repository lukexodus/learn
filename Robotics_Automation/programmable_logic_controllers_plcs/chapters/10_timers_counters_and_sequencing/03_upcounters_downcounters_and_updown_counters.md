## Up-Counters, Down-Counters, and Up/Down Counters


A **counter** is a PLC instruction that tallies discrete events, such as parts passing a sensor, cycles completed, or pulses received, and sets a Boolean output when a count reaches a preset value. IEC 61131-3 standardizes three counter function blocks: `CTU` (count up), `CTD` (count down), and `CTUD` (count up/down). Vendors provide equivalents with different names and structures: Rockwell `CTU`/`CTD` (with a `COUNTER` structure and separate `RES` instruction), Siemens classic `S_CU`/`S_CD`/`S_CUD` and IEC-style `CTU`/`CTD`/`CTUD` in TIA Portal, and numbered counter devices on Mitsubishi and Omron controllers.

**Important note:** The behavior described follows the IEC 61131-3 model. Data types, count ranges, reset precedence, edge handling, and retentive behavior differ between vendors, so behavior may vary by vendor, runtime, and firmware. Verify against the documentation of the target platform.

### Counter Fundamentals

| Term | Meaning |
| --- | --- |
| `CU` | Count-up input; the counter increments on a **rising edge** |
| `CD` | Count-down input; the counter decrements on a **rising edge** |
| `R` | Reset input (`CTU`, `CTUD`); forces `CV` to zero |
| `LD` | Load input (`CTD`, `CTUD`); forces `CV` to `PV` |
| `PV` | Preset value (integer) |
| `CV` | Current value (integer) |
| `Q` | Output (`CTU`, `CTD`) |
| `QU` / `QD` | Up output and down output (`CTUD`) |
| Instance | Each counter needs its own function block instance holding its count and edge history |

**Key Points**

- Counters are **edge-triggered**: the count changes only on a FALSE-to-TRUE transition of `CU` or `CD`, not while the input remains TRUE.
- Each instance stores its own count and previous input state; instances must not be shared between unrelated counting tasks.
- Counting is limited to the scan: an input pulse shorter than one scan can be missed. For fast signals, use hardware high-speed counter inputs.
- IEC counters are typically declared with data type `INT` for `PV` and `CV`, though `DINT`, `UINT`, and `LINT` variants exist on many platforms [Unverified: available types vary by vendor].

### Edge Detection Underlying Counters

A counter increments when it detects a rising edge on its count input. Internally this is equivalent to:

$$edge_k = CU_k \wedge \overline{CU_{k-1}}$$

where $k$ is the scan index. The count update for an up-counter is:

$$CV_{k+1} = CV_k + edge_k$$



```
===MERMAID_DIAGRAM===
flowchart TD
    A[Each scan] --> B{Rising edge on CU?}
    B -- Yes --> C[CV = CV + 1]
    B -- No --> D[CV unchanged]
    C --> E{CV >= PV?}
    D --> E
    E -- Yes --> F[Q = 1]
    E -- No --> G[Q = 0]
```

### Up-Counter (CTU)

#### Behavior

1. On a rising edge of `CU`, `CV` increases by one (if not at its maximum).
2. When `CV >= PV`, `Q` becomes TRUE.
3. `Q` stays TRUE while `CV >= PV`; the counter typically continues counting beyond `PV` until it reaches its data type limit.
4. When `R` is TRUE, `CV` is set to zero and `Q` goes FALSE. Reset has priority over counting.

Output definition:

$$Q_{CTU} = (CV \ge PV)$$

Reset behavior:

$$R = 1 \Rightarrow CV = 0$$

#### Timing Diagram (Text Form)



```
CU  : __/‾\__/‾\__/‾\__/‾\__/‾\_________
CV  : 0  1     2     3     4     5
Q   : ______________________/‾‾‾‾‾‾‾‾‾‾‾   (PV = 4... Q on when CV reaches 4)
R   : ____________________________/‾\___
                                   CV->0, Q->0
```

Corrected reading with `PV` = 4: `Q` goes TRUE on the fourth rising edge (when `CV` = 4) and stays TRUE, even as `CV` goes to 5, until `R` clears it.

#### Structured Text Example



```
VAR
    Part_Sensor  : BOOL;
    Reset_PB     : BOOL;
    Box_Counter  : CTU;
    Box_Full     : BOOL;
    Parts_In_Box : INT;
END_VAR

Box_Counter(CU := Part_Sensor, R := Reset_PB, PV := 12);
Box_Full     := Box_Counter.Q;
Parts_In_Box := Box_Counter.CV;
```

The counter counts parts; `Box_Full` turns ON after 12 parts.

#### Ladder Representation (Text Form)



```
|--[ Part_Sensor ]---------------[ CTU  Box_Counter  PV:=12 ]--|
|--[ Reset_PB ]------------------[ R ]--------------------------|
|--[ Box_Counter.Q ]-----------------------( Box_Full )---------|
```

#### Instruction List Example



```
CAL   Box_Counter(CU := Part_Sensor, R := Reset_PB, PV := 12)
LD    Box_Counter.Q
ST    Box_Full
```

### Down-Counter (CTD)

#### Behavior

1. When `LD` is TRUE, `CV` is loaded with `PV` (the counter is initialized to its starting value).
2. On each rising edge of `CD`, `CV` decreases by one (if not at its minimum).
3. When `CV <= 0`, `Q` becomes TRUE.
4. `Q` stays TRUE until `LD` reloads `CV` to a positive `PV`.

Output definition:

$$Q_{CTD} = (CV \le 0)$$

Load behavior:

$$LD = 1 \Rightarrow CV = PV$$

The update on a rising edge of `CD` is:

$$CV_{k+1} = CV_k - edge_k$$

#### Structured Text Example



```
VAR
    Item_Removed : BOOL;
    Load_Stock   : BOOL;
    Stock_Ctr    : CTD;
    Stock_Empty  : BOOL;
    Items_Left   : INT;
END_VAR

Stock_Ctr(CD := Item_Removed, LD := Load_Stock, PV := 50);
Stock_Empty := Stock_Ctr.Q;
Items_Left  := Stock_Ctr.CV;
```

Pulsing `Load_Stock` sets `Items_Left` to 50; each removal decrements it, and `Stock_Empty` turns TRUE at zero.



```
===MERMAID_DIAGRAM===
stateDiagram-v2
    [*] --> Loaded: LD = 1 (CV = PV)
    Loaded --> Counting: CD rising edge
    Counting --> Counting: CD rising edge (CV > 0)
    Counting --> Empty: CV reaches 0 (Q = 1)
    Empty --> Loaded: LD = 1
    Counting --> Loaded: LD = 1
```

### Up/Down Counter (CTUD)

#### Behavior

The up/down counter combines both directions in one instance:

1. A rising edge on `CU` increments `CV`.
2. A rising edge on `CD` decrements `CV`.
3. `R` forces `CV` to zero; `LD` forces `CV` to `PV`.
4. `QU` is TRUE when `CV >= PV`; `QD` is TRUE when `CV <= 0`.
5. If `CU` and `CD` have simultaneous rising edges, the net effect is typically no change, though platform behavior may differ [Unverified: simultaneous-edge handling varies by vendor].
6. If `R` and `LD` are both TRUE, priority varies by platform [Unverified: in the IEC model, reset takes priority].

Output definitions:

$$QU = (CV \ge PV)$$



$$QD = (CV \le 0)$$

The update per scan:

$$CV_{k+1} = CV_k + edge_{CU,k} - edge_{CD,k}$$

#### Structured Text Example: Parking Lot Occupancy



```
VAR
    Entry_Sensor : BOOL;
    Exit_Sensor  : BOOL;
    Reset_Cmd    : BOOL;
    Lot_Counter  : CTUD;
    Lot_Full     : BOOL;
    Lot_Empty    : BOOL;
    Cars_Inside  : INT;
END_VAR

Lot_Counter(CU := Entry_Sensor, CD := Exit_Sensor,
            R := Reset_Cmd, LD := FALSE, PV := 100);
Lot_Full    := Lot_Counter.QU;
Lot_Empty   := Lot_Counter.QD;
Cars_Inside := Lot_Counter.CV;
```

**Output**

| Event | `CV` | `QU` (full) | `QD` (empty) |
| --- | --- | --- | --- |
| Start (reset) | 0 | 0 | 1 |
| 3 cars enter | 3 | 0 | 0 |
| 1 car exits | 2 | 0 | 0 |
| 98 more enter | 100 | 1 | 0 |
| 1 car exits | 99 | 0 | 0 |
| Reset | 0 | 0 | 1 |

### Comparison of Counter Types

| Feature | `CTU` | `CTD` | `CTUD` |
| --- | --- | --- | --- |
| Direction | Up | Down | Both |
| Count inputs | `CU` | `CD` | `CU`, `CD` |
| Reset / load | `R` clears to 0 | `LD` loads `PV` | `R` clears, `LD` loads |
| Output(s) | `Q` when `CV >= PV` | `Q` when `CV <= 0` | `QU`, `QD` |
| Typical uses | Batch counts, cycle counts | Remaining stock, countdown | Occupancy, inventory, position tracking |

### Vendor Notes

#### Rockwell (Allen-Bradley)

Rockwell counters use a `COUNTER` structure with `.PRE`, `.ACC`, `.CU`, `.CD`, `.DN`, `.OV`, and `.UN`.

| Member | Meaning |
| --- | --- |
| `.PRE` | Preset value |
| `.ACC` | Accumulated (current) value |
| `.CU` / `.CD` | Count-up and count-down enable bits (reflect rung state) |
| `.DN` | Done bit, TRUE when `.ACC >= .PRE` |
| `.OV` | Overflow bit, set when counting up past the upper limit |
| `.UN` | Underflow bit, set when counting down past the lower limit |

Rockwell provides `CTU` and `CTD` as separate instructions that may share the same counter tag to produce up/down behavior, and a `RES` instruction resets the tag. Reset is by instruction, not an input pin [Unverified: exact behavior varies by controller family and software version].



```
|--[ Entry_Sensor ]--[ CTU  Lot_Ctr  PRE:=100 ]--|
|--[ Exit_Sensor ]---[ CTD  Lot_Ctr ]------------|
|--[ Reset_Cmd ]-----[ RES  Lot_Ctr ]------------|
```

#### Siemens

- Classic S5-style counters `S_CU`, `S_CD`, and `S_CUD` use a counter number (`C1`, `C2`) and a limited range (0 to 999).
- IEC-style `CTU`, `CTD`, and `CTUD` in TIA Portal use instance data blocks and support types such as `INT`, `DINT`, and `UINT` [Unverified: available types depend on the CPU family and software version].

Classic STL example:



```
      A    I0.0
      CU   C1            // Count up on rising edge
      A    I0.1
      L    C#10
      S    C1            // Set preset
      A    I0.2
      R    C1            // Reset
      L    C1
      T    MW20          // Read current value
      A    C1
      =    Q4.0          // C1 output is TRUE while count is non-zero
```

Note that in classic Siemens counters the bit output `C1` is TRUE while the count is **not zero**, which differs from the IEC `CTU` output definition. Comparison instructions against a preset are used to reproduce the IEC behavior.

### Worked Example 1: Batch Counting with Automatic Reset

Requirement: count 24 bottles, trigger a case-packer, then start a new count automatically.



```
VAR
    Bottle_Sensor : BOOL;
    Bottle_Ctr    : CTU;
    Case_Ready    : BOOL;
    Auto_Reset    : BOOL;
    Pack_Done     : BOOL;
END_VAR

Bottle_Ctr(CU := Bottle_Sensor, R := Auto_Reset, PV := 24);
Case_Ready := Bottle_Ctr.Q;
Auto_Reset := Pack_Done;
```

`Pack_Done` comes from the case-packer. When it pulses, the counter resets and counting restarts. If `Bottle_Sensor` can pulse while `Q` is TRUE and before reset, extra bottles are counted beyond `PV` and can be lost unless the logic is designed to preserve the remainder.

To preserve overflow counts, reset to the remainder rather than zero:



```
IF Pack_Done THEN
    Carry := Bottle_Ctr.CV - 24;
    (* Reload a counter or offset variable with Carry *)
END_IF;
```

Implementation of remainder handling depends on whether the platform allows writing the counter's `CV` directly [Unverified: writable `CV` varies by vendor].

### Worked Example 2: Countdown of Remaining Production

Requirement: produce 500 units, display remaining, and stop when done.



```
Remaining_Ctr(CD := Unit_Produced, LD := Start_Order, PV := 500);
Order_Complete := Remaining_Ctr.Q;
Units_Remaining := Remaining_Ctr.CV;
Production_Enable := Order_Active AND NOT Order_Complete;
```

`Start_Order` loads 500. Each produced unit decrements the count. Production is disabled at zero.

### Worked Example 3: Counting Sequence Steps in a Loop

Requirement: repeat a sequence three times before proceeding.



```
Loop_Ctr(CU := Cycle_End_Pulse, R := New_Job, PV := 3);
Sequence_Continue := NOT Loop_Ctr.Q;
Proceed_To_Next   := Loop_Ctr.Q;
```

`Cycle_End_Pulse` must be a single-scan pulse (for example from an `R_TRIG` on the last step's done signal) so that each cycle is counted once.

### Worked Example 4: Two-Way Conveyor Buffer with Alarms



```
Buffer_Ctr(CU := Item_In, CD := Item_Out, R := Clear_Buffer,
           LD := FALSE, PV := 40);

Buffer_Full_Alarm  := Buffer_Ctr.QU;
Buffer_Empty_Flag  := Buffer_Ctr.QD;
Buffer_Level_Pct   := INT_TO_REAL(Buffer_Ctr.CV) / 40.0 * 100.0;
```

The count tracks items inside the buffer, and the percentage output feeds an HMI.

### Counting Range and Overflow

| Aspect | Typical behavior (varies by vendor) |
| --- | --- |
| `INT` upper limit | 32767; counting up beyond it saturates at the limit (IEC model) or wraps (some platforms) |
| `INT` lower limit | -32768; counting down beyond it saturates or wraps |
| Rockwell `.OV` / `.UN` | Set when the accumulated value wraps past its limits |
| `PV` greater than range | Output can never turn TRUE |

For counts beyond 32767, use `DINT` or `LINT` counters where available, or chain counters in a "carry" arrangement.

### Retentive Memory Considerations

- Counter values are lost at power loss or STOP/RUN transitions unless the instance is declared in retentive memory.
- Production totals and inventory counts usually require retentive storage; loop and cycle counters usually do not.
- Retentive values can become stale after a program download or hardware fault, so define a reset or verification procedure [Unverified: download behavior varies by platform].
- Retentive memory areas are limited in size; declare only the counters that need to survive restarts.

### Counting Fast Signals

| Method | Suitable rate |
| --- | --- |
| Software counter (`CTU`) | Limited by scan time; pulses shorter than one scan can be lost |
| Interrupt-driven counting | Higher rates; depends on the platform |
| Hardware high-speed counter (HSC) | kHz to MHz, independent of scan time |

The rule of thumb for reliable software counting is that the input must remain in each state for at least one full scan:

$$T_{pulse,min} > T_{scan}$$

with margin for input filter delay. For example, a scan time of 10 ms limits reliable counting to well below 50 Hz [Unverified: actual limit depends on scan variability and input filter settings].

### Design Guidelines

- Use a unique counter instance for each counting task.
- Drive `CU` and `CD` from clean, debounced signals; consider a `TON` filter on noisy sensors.
- Ensure every counter has a defined reset or load event, including power-up and fault recovery.
- Choose the data type for the largest count that can occur, with margin.
- Generate one-scan pulses for counting internal events; avoid feeding a level signal that toggles multiple times per event.
- Do not rely on `Q` alone for critical decisions; consider also checking `CV` against limits.
- Make presets configurable (recipe or HMI) rather than hard-coded where they may change.
- Call counters unconditionally every scan so that edge history remains valid.
- Document what each count represents and its units.

### Common Pitfalls

- **Level instead of edge assumption**: expecting the count to increase continuously while `CU` is held TRUE.
- **Missed pulses**: fast inputs or long scan times skip events.
- **Sensor bounce**: mechanical contact bounce produces extra counts without filtering.
- **No reset path**: a `CTU` output stays TRUE after reaching `PV`.
- **Shared instances**: using one counter in several unrelated places corrupts the count.
- **Conditional calls**: calling a counter inside an `IF` block causes missed edges or a false edge on re-entry.
- **Reset and load conflict**: `R` and `LD` simultaneously TRUE gives platform-dependent results.
- **Inconsistent output semantics**: assuming Siemens classic counter bits behave like IEC `Q`.
- **Overflow and wrap**: counts exceeding the data type range.
- **Retentive assumptions**: expecting counts to persist through restarts without retentive declaration.
- **Lost items on automatic reset**: resetting to zero while new events are arriving discards counts.

**Conclusion**

Counters track discrete events by responding to rising edges of their count inputs. `CTU` counts up from zero and signals when the preset is reached, `CTD` counts down from a loaded preset and signals at zero, and `CTUD` combines both directions for occupancy, inventory, and buffer tracking. Reliable use depends on clean edge-triggered inputs, one instance per count, clear reset and load events, an appropriate data type, defined retentive behavior, and awareness of scan-time limits for fast signals. Vendor structures, output semantics, and reset methods differ, so counter behavior should always be verified on the target platform.

### Related Topics

- On-delay, off-delay, and retentive timers
- Edge detection with `R_TRIG` and `F_TRIG`
- High-speed counters and encoder interfaces
- Combining timers and counters for rate and frequency measurement
- Retentive memory declarations and restart behavior
- Sequencing with counters and step programs
- HMI presentation and alarming of counter values