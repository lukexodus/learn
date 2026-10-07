## Comparison Instructions


### Overview

A **comparison instruction** is a PLC instruction that evaluates a relationship between two values (or a value and a range) and produces a Boolean result: **true** (logic 1) or **false** (logic 0). Comparison instructions are the primary mechanism for turning numeric data (analog readings, counters, timers, recipe values, setpoints) into discrete logic conditions that can drive rungs, outputs, alarms, and sequence steps.

Comparison instructions are "input-type" (conditional) instructions in ladder logic: they behave like a contact. If the comparison is true, the rung continues to have power flow; if false, power flow stops.

**Key Points**

- Output is Boolean: true or false.
- They are evaluated every scan when the rung is scanned (they are not edge-triggered by default).
- Both operands must be compatible data types (or be converted first).
- They never modify the operands; they only evaluate them.
- Syntax and mnemonics vary by vendor (Allen-Bradley, Siemens, Mitsubishi, CODESYS/IEC 61131-3, Omron, etc.). Behavior may vary by platform and firmware version.

---

### Standard Comparison Operators

| Operation | Ladder Mnemonic (Allen-Bradley) | IEC 61131-3 ST Operator | Siemens LAD/FBD | Meaning |
| --- | --- | --- | --- | --- |
| Equal | EQU | `=` | `==` | A equals B |
| Not equal | NEQ | `<>` | `<>` | A does not equal B |
| Less than | LES | `<` | `<` | A is less than B |
| Less than or equal | LEQ | `<=` | `<=` | A is less than or equal to B |
| Greater than | GRT | `>` | `>` | A is greater than B |
| Greater than or equal | GEQ | `>=` | `>=` | A is greater than or equal to B |

Mathematical definitions for source values $A$ (Source A) and $B$ (Source B):

$$\text{EQU}: \; Q = (A = B) \qquad \text{NEQ}: \; Q = (A \neq B)$$



$$\text{LES}: \; Q = (A < B) \qquad \text{LEQ}: \; Q = (A \leq B)$$



$$\text{GRT}: \; Q = (A > B) \qquad \text{GEQ}: \; Q = (A \geq B)$$



---

### Ladder Representation

Comparison instructions appear as boxed blocks placed in series or parallel with other contacts.

```plaintext
Rung 0: Start pump when tank level is below 30 %

     +-----[ LES ]----------+
|  Source A: Level_PV  |                     Pump_Run
-----+  Source B: 30.0      +---------------------( )-----
     +----------------------+
```

```plaintext
Rung 1: Alarm when temperature is greater than or equal to 85.0

     +-----[ GEQ ]-------------+
|  Source A: Temp_PV      |                  High_Temp_Alarm
-----+  Source B: 85.0         +------------------( )-----
     +-------------------------+
```

**Series (AND) and parallel (OR) combinations**

```plaintext
AND: Motor runs only if speed > 100 AND speed < 1500

-----[GRT Speed 100]----[LES Speed 1500]-----( Motor_OK )

OR: Fault if pressure < 10 OR pressure > 90

--+--[LES Press 10]--+--( Pressure_Fault )
|                   |
  +--[GRT Press 90]--+
```

---

### Comparison Flow (Mermaid)

```mermaid
flowchart TD
    A[Rung scanned] --> B[Read Source A and Source B]
    B --> C{Data types compatible?}
    C -- No --> D[Convert or reject at compile time]
    C -- Yes --> E{Evaluate relation A op B}
    E -- True --> F[Rung condition true, power flows]
    E -- False --> G[Rung condition false, power stops]
    F --> H[Downstream instructions execute]
    G --> I[Downstream outputs de-energize or are skipped]
```

---

### Range and Limit Comparison Instructions

#### Limit Test (LIM)

The **Limit Test** instruction (Allen-Bradley `LIM`) checks whether a **Test** value lies within a range defined by a **Low Limit** and **High Limit**.

- If Low Limit ≤ High Limit: true when $\text{Low} \leq \text{Test} \leq \text{High}$.
- If Low Limit > High Limit: true when the Test value is **outside** the range, i.e. $\text{Test} \geq \text{Low}$ **or** $\text{Test} \leq \text{High}$ (the range "wraps").

$$Q =
\begin{cases}
(\text{Low} \leq \text{Test} \leq \text{High}) & \text{if } \text{Low} \leq \text{High} \\
(\text{Test} \geq \text{Low}) \lor (\text{Test} \leq \text{High}) & \text{if } \text{Low} > \text{High}
\end{cases}$$

```plaintext
     +-----[ LIM ]-----------+
|  Low Limit:  60.0     |                     Temp_In_Range
-----+  Test:       Temp_PV  +---------------------( )-----
|  High Limit: 80.0     |
     +-----------------------+
```

#### Siemens IN_RANGE / OUT_RANGE

Siemens S7-1200/1500 provide `IN_RANGE` (true when MIN ≤ VAL ≤ MAX) and `OUT_RANGE` (true when VAL < MIN or VAL > MAX).

#### Mask Compare for Equal (MEQ)

`MEQ` compares two values **only in the bit positions enabled by a mask**.

$$Q = ((\text{Source} \land \text{Mask}) = (\text{Compare} \land \text{Mask}))$$

**Example**

- Source = `2#1011_0110`, Mask = `2#1111_0000`, Compare = `2#1011_0000`
- Source AND Mask = `2#1011_0000`; Compare AND Mask = `2#1011_0000`
- Result: **true** (the upper nibble matches; lower nibble is ignored).

MEQ is useful for testing status words, packed I/O, and bit fields without unpacking them.

---

### Compare Instruction (CMP) and Expression-Based Comparison

Allen-Bradley `CMP` accepts a **text expression** rather than two fixed sources, allowing compound comparisons in a single instruction.

```plaintext
     +-----[ CMP ]---------------------------------------+
|  Expression: (Level > 20.0) AND (Level < 80.0)    |----( Level_OK )
     +---------------------------------------------------+
```

**Key Points**

- CMP can combine arithmetic, comparison, and logical operators.
- Long expressions consume more scan time than simple compare blocks. [Inference] Impact is usually small but should be measured on time-critical tasks.

---

### Structured Text (IEC 61131-3) Examples

```pascal
(* Simple comparisons *)
Pump_Run := Level_PV < 30.0;
High_Temp_Alarm := Temp_PV >= 85.0;

(* Range check *)
In_Range := (Temp_PV >= 60.0) AND (Temp_PV <= 80.0);

(* Conditional logic *)
IF Speed_PV > Speed_SP THEN
    Reduce_Speed := TRUE;
ELSIF Speed_PV < Speed_SP THEN
    Increase_Speed := TRUE;
ELSE
    Reduce_Speed := FALSE;
    Increase_Speed := FALSE;
END_IF;
```

IEC 61131-3 standard function blocks/functions also exist for comparison: `GT`, `GE`, `EQ`, `LE`, `LT`, `NE`. These are **extensible** for `GT`, `GE`, `EQ`, `LE`, `LT` (e.g., `GT(A, B, C)` is true when $A > B > C$), while `NE` takes exactly two inputs.

---

### Data Types and Compatibility

| Data Type | Comparison Notes |
| --- | --- |
| BOOL | Typically compared with `=` / `<>` only |
| INT / DINT / SINT / LINT | Exact integer comparison, safe for `=` |
| UINT / UDINT | Unsigned; beware mixing with signed types |
| REAL / LREAL (floating point) | Avoid exact equality (see below) |
| TIME | Comparable in IEC 61131-3 (e.g., `T1 > T#5s`) |
| STRING | Supported by many platforms via string comparison functions (behavior varies) |
| Arrays / UDTs | Generally must be compared element by element |

**Signed vs. unsigned pitfall**

Comparing an `INT` (signed 16-bit, range −32768 to 32767) with a `UINT` (0 to 65535) directly can produce unexpected results if the platform performs implicit conversion. Convert explicitly to a common type (e.g., `DINT`) before comparing.

---

### Floating-Point Comparison Pitfalls

Floating-point numbers (IEEE 754) store approximations, so **exact equality (`EQU` / `=`) between REAL values is unreliable**.

**Example**

Accumulating `0.1` ten times in a REAL may not equal exactly `1.0`.

**Recommended practice: tolerance (epsilon) comparison**

$$|A - B| < \varepsilon$$

```pascal
(* Epsilon-based equality *)
Is_Equal := ABS(Value_A - Value_B) < 0.001;
```

Choose $\varepsilon$ based on the resolution and noise of the measurement, not an arbitrary constant.

**NaN and infinity**

- Comparisons involving NaN (Not-a-Number) typically evaluate false for `=`, `<`, `>`, etc., and may evaluate true for `<>` per IEEE 754. PLC-specific handling varies; consult the platform manual. [Unverified for specific PLC families]

---

### Hysteresis (Deadband) Comparison

A single threshold on a noisy analog signal causes **chattering**: the output rapidly toggles as the value crosses the setpoint. Use two thresholds (hysteresis).

$$\text{Output} =
\begin{cases}
1 & \text{if } PV \geq SP_{high} \\
0 & \text{if } PV \leq SP_{low} \\
\text{unchanged} & \text{otherwise}
\end{cases}$$

```plaintext
Rung: Fan ON at >= 75, OFF at <= 70

     [GEQ Temp 75.0]                                   Fan_Run
--+--------------------------+-------------------------( )--
|                          |
|   Fan_Run                |
  +--------| |---------------+
       (seal-in)

     [LEQ Temp 70.0] placed in series as an NC break:
```

A clearer Structured Text version:

```pascal
IF Temp_PV >= 75.0 THEN
    Fan_Run := TRUE;
ELSIF Temp_PV <= 70.0 THEN
    Fan_Run := FALSE;
END_IF;
(* Between 70 and 75 the previous state is held *)
```

```mermaid
stateDiagram-v2
    [*] --> FanOff
    FanOff --> FanOn: Temp >= 75
    FanOn --> FanOff: Temp <= 70
    FanOn --> FanOn: 70 < Temp < 75
    FanOff --> FanOff: 70 < Temp < 75
```

---

### Vendor Notes

#### Allen-Bradley (Studio 5000 / RSLogix)

- Instructions: `EQU`, `NEQ`, `LES`, `LEQ`, `GRT`, `GEQ`, `LIM`, `MEQ`, `CMP`.
- Source A and Source B may be tags or constants; mixed data types are converted by the controller, but explicit conversion is recommended.

#### Siemens (TIA Portal)

- LAD/FBD compare blocks: `==`, `<>`, `>`, `<`, `>=`, `<=` with a selectable data type in the block's drop-down.
- Additional: `IN_RANGE`, `OUT_RANGE`, `OK` (checks for valid real number), `NOT_OK`.

#### Mitsubishi (GX Works)

- Instructions such as `LD=`, `LD<>`, `LD>`, `LD<`, `LD<=`, `LD>=` (contact-type compares), plus `AND=` / `OR=` variants for series/parallel use.

#### Omron (CX-Programmer / Sysmac Studio)

- Symbol compare instructions such as `=`, `<>`, `<`, `<=`, `>`, `>=`, and `CMP` (which writes results to condition flags).
- `CMP` in Omron sets arithmetic flags (`>`, `=`, `<`) rather than acting as a direct contact; behavior differs from Allen-Bradley `CMP`.

#### CODESYS

- Full IEC 61131-3 operators in ST, LD, FBD; comparison function blocks (`GT`, `LT`, etc.) available in LD/FBD.

---

### Practical Application Examples

#### Example 1: Tank Level Control with Alarms

```pascal
(* Level in percent *)
Low_Low_Alarm  := Level_PV < 10.0;
Low_Alarm      := Level_PV < 20.0;
High_Alarm     := Level_PV > 85.0;
High_High_Alarm:= Level_PV > 95.0;

(* Inlet valve control with hysteresis *)
IF Level_PV <= 30.0 THEN
    Inlet_Valve := TRUE;
ELSIF Level_PV >= 80.0 THEN
    Inlet_Valve := FALSE;
END_IF;
```

#### Example 2: Batch Counting

```pascal
(* Compare counter accumulated value to preset *)
Batch_Complete := Counter.ACC >= Batch_Size;

IF Batch_Complete THEN
    Conveyor_Run := FALSE;
    Reset_Counter := TRUE;
END_IF;
```

#### Example 3: Sequencer Step Selection

```pascal
CASE Step OF
    0: (* Idle *)
        IF Start_PB AND Level_PV > 20.0 THEN
            Step := 10;
        END_IF;
    10: (* Fill *)
        Fill_Valve := TRUE;
        IF Level_PV >= 80.0 THEN
            Fill_Valve := FALSE;
            Step := 20;
        END_IF;
    20: (* Heat *)
        Heater := Temp_PV < Temp_SP;
        IF Temp_PV >= Temp_SP THEN
            Step := 30;
        END_IF;
END_CASE;
```

#### Example 4: Detecting Sensor Out-of-Range (Analog Fault)

A 4–20 mA input scaled to raw counts 6400–32000 (typical for some analog modules; verify against your module's datasheet):

```pascal
Wire_Break := Raw_Input < 5900;   (* below 4 mA minus tolerance *)
Over_Range := Raw_Input > 32500;  (* above 20 mA plus tolerance *)
Signal_Valid := NOT Wire_Break AND NOT Over_Range;
```

**Output**

| Raw_Input | Wire_Break | Over_Range | Signal_Valid |
| --- | --- | --- | --- |
| 4000 | TRUE | FALSE | FALSE |
| 12000 | FALSE | FALSE | TRUE |
| 32700 | FALSE | TRUE | FALSE |

---

### Scan Behavior and Timing

- A comparison is re-evaluated each scan the rung executes; the result reflects the values at that instant.
- If the compared value changes mid-scan (e.g., updated by an interrupt or asynchronous task), different rungs in the same scan may see different values. [Inference] Copying the value to a local tag at the start of the scan gives a consistent snapshot; this depends on the controller's task model.
- Comparison results are **level-sensitive**. To trigger a one-shot action when the comparison becomes true, combine with a one-shot rising (`ONS`/`R_TRIG`) instruction.

```pascal
Level_Low_Cond := Level_PV < 20.0;
Level_Low_Trig(CLK := Level_Low_Cond);   (* R_TRIG instance *)
IF Level_Low_Trig.Q THEN
    Log_Event := TRUE;   (* fires once per transition *)
END_IF;
```

---

### Common Mistakes and Troubleshooting

| Problem | Cause | Remedy |
| --- | --- | --- |
| Output flickers near setpoint | No hysteresis; noisy signal | Add deadband or filter the analog input |
| `EQU` on REAL never true | Floating-point representation | Use tolerance comparison |
| Wrong result comparing INT and UINT | Implicit sign conversion | Convert to a common wider type |
| Comparison always false | Wrong data type or unscaled analog value | Verify scaling (raw counts vs. engineering units) |
| Range check behaves inverted | `LIM` low > high wraps the range | Ensure Low ≤ High unless wrap is intended |
| Alarm triggers on power-up | Uninitialized tag equals 0 | Add a validity/initialization check |
| Unexpected result with timers | Comparing `.ACC` (ms) to a seconds-based constant | Match units or use TIME types |

---

### Best Practices

- Compare in **engineering units** where possible, and keep setpoints in named tags rather than hard-coded constants to ease maintenance.
- Use **hysteresis** for any threshold applied to a continuously varying signal.
- Avoid **exact equality on REAL** values.
- Document the meaning and units of every threshold.
- Validate analog signals (range/fault checks) before using them in control comparisons.
- Prefer `GEQ`/`LEQ` over `EQU` for counters and accumulators, since a value can skip past an exact number between scans.
- Keep compound conditions readable; break long `CMP` expressions into separate named intermediate Boolean tags.

$$\text{Robust check: } \; Q = (PV \geq SP) \;\; \text{rather than} \;\; Q = (PV = SP)$$



---

**Conclusion**

Comparison instructions convert numeric data into Boolean conditions and form the foundation of decision-making in PLC programs: alarms, sequencing, setpoint control, and counting. Reliable use requires attention to data types, floating-point behavior, scan timing, and hysteresis, along with awareness that mnemonics and edge-case behavior differ between vendors.

**Related Topics**

- Limit and range instructions (LIM, IN_RANGE, OUT_RANGE) in depth
- Mask compare and bit-field testing (MEQ)
- Floating-point representation (IEEE 754) in PLCs
- Data type conversion instructions (INT_TO_REAL, DINT_TO_REAL)
- One-shot (edge detection) instructions
- Analog input scaling and signal validation
- Hysteresis and deadband design
- Move and copy instructions
- Sequencers and state machines
- Alarm management and ISA-18.2 concepts