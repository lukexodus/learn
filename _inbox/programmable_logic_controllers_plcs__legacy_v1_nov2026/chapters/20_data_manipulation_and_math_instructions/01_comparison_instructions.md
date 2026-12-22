## Comparison Instructions


### Overview

**Comparison instructions** evaluate the relationship between two values (or a value and a range) and produce a Boolean result: `TRUE` when the stated relationship holds, `FALSE` otherwise. They are the decision-making primitives of PLC logic. Whenever a program must ask "is the temperature above the setpoint?", "does the recipe number equal 3?", or "is the counter within its allowed range?", it uses a comparison.

Comparison instructions appear in every PLC language:

- **Ladder Diagram (LD):** a comparison box or contact acting as a rung condition that passes power flow when true.
- **Function Block Diagram (FBD):** a comparison block with two or more inputs and a Boolean output.
- **Structured Text (ST):** relational operators (`=`, `<>`, `<`, `>`, `<=`, `>=`) inside expressions.
- **Instruction List (IL):** comparison operators (`EQ`, `NE`, `LT`, `GT`, `LE`, `GE`) applied to the accumulator.

**Key Points**

- A comparison produces a Boolean result and does not modify its operands.
- The six standard relations are equal, not equal, less than, less than or equal, greater than, and greater than or equal.
- Both operands should have the same (or compatible) data type. Mixed-type comparisons may trigger implicit conversion, compile errors, or incorrect results depending on the platform.
- Floating-point equality is unreliable because of rounding. Use a tolerance (deadband) instead of exact equality.
- Comparison instructions are not latching. The result is re-evaluated every scan.
- Mnemonics, supported data types, and operand rules vary between vendors, software versions, and instruction sets. Verify against the documentation for the target controller.

---

### The Six Relational Operations

| Relation | Symbol (ST) | IEC IL / FBD Name | Common LD Mnemonics | Result is TRUE when |
| --- | --- | --- | --- | --- |
| Equal | `=` | `EQ` | `EQU`, `CMP =`, `==` | A equals B |
| Not equal | `<>` | `NE` | `NEQ`, `CMP <>` | A differs from B |
| Less than | `<` | `LT` | `LES`, `CMP <` | A is less than B |
| Less than or equal | `<=` | `LE` | `LEQ`, `CMP <=` | A is less than or equal to B |
| Greater than | `>` | `GT` | `GRT`, `CMP >` | A is greater than B |
| Greater than or equal | `>=` | `GE` | `GEQ`, `CMP >=` | A is greater than or equal to B |

Examples of vendor mnemonics (illustrative; verify per software version):

| Platform | Instruction Forms |
| --- | --- |
| IEC 61131-3 | `EQ`, `NE`, `LT`, `LE`, `GT`, `GE` functions; operators `=`, `<>`, `<`, `<=`, `>`, `>=` |
| Rockwell Studio 5000 Logix Designer | `EQU`, `NEQ`, `LES`, `LEQ`, `GRT`, `GEQ`, `CMP`, `LIM`, `MEQ` |
| Rockwell SLC 500 / MicroLogix | `EQU`, `NEQ`, `LES`, `LEQ`, `GRT`, `GEQ`, `LIM`, `MEQ` |
| Siemens TIA Portal (LAD/FBD) | Compare boxes `==`, `<>`, `>`, `<`, `>=`, `<=`; `IN_RANGE`, `OUT_RANGE` |
| Mitsubishi MELSEC | `=`, `<>`, `>`, `<=`, `<`, `>=` with data-type prefix (for example `LD=`, `LD>`, `AND<`) |
| Omron | `=`, `<>`, `<`, `<=`, `>`, `>=` and variants with data-size suffixes (for example `=`, `=L`, `=F`) |

---

### Truth Behavior and Ladder Representation

In ladder logic, a comparison instruction behaves like a contact: it passes power flow when the relation is true and blocks it otherwise.



```
(svg_diagram) Comparison Instruction in Ladder Logic
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" font-family="monospace" font-size="13">
<title>(svg_diagram) Comparison Instruction in Ladder Logic</title>
<rect x="0" y="0" width="720" height="260" fill="#ffffff" stroke="#999999" />
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold">(svg_diagram) Comparison Instruction in Ladder Logic</text>
<line x1="40" y1="60" x2="40" y2="200" stroke="#333333" stroke-width="3" />
<line x1="680" y1="60" x2="680" y2="200" stroke="#333333" stroke-width="3" />
<line x1="40" y1="100" x2="150" y2="100" stroke="#333333" stroke-width="2" />
<rect x="150" y="70" width="190" height="60" fill="#e8f0fe" stroke="#333333" />
<text x="245" y="92" text-anchor="middle" font-weight="bold">GRT (A &gt; B)</text>
<text x="245" y="110" text-anchor="middle">Source A: Tank_Level</text>
<text x="245" y="126" text-anchor="middle">Source B: 80.0</text>
<line x1="340" y1="100" x2="420" y2="100" stroke="#333333" stroke-width="2" />
<line x1="420" y1="85" x2="420" y2="115" stroke="#333333" stroke-width="2" />
<line x1="440" y1="85" x2="440" y2="115" stroke="#333333" stroke-width="2" />
<text x="430" y="76" text-anchor="middle">/ or ( )</text>
<line x1="440" y1="100" x2="560" y2="100" stroke="#333333" stroke-width="2" />
<circle cx="580" cy="100" r="18" fill="#fde8e8" stroke="#333333" />
<text x="580" y="105" text-anchor="middle">HiAlm</text>
<line x1="598" y1="100" x2="680" y2="100" stroke="#333333" stroke-width="2" />

<text x="40" y="170">Power flows through the box only while Tank_Level &gt; 80.0.</text>

<text x="40" y="190">The result is re-evaluated on every scan.</text>

<text x="40" y="226">Symbols are schematic. Instruction appearance varies by vendor.</text>

</svg>

Structured Text equivalent:

```iecst
bHighLevelAlarm := rTankLevel > 80.0;
```

The assignment stores the Boolean result in a variable, which can then be used elsewhere, exported to an HMI, or latched.

---

### Operand Types and Compatibility

#### Supported Data Types

| Data Type Family | Examples | Comparison Notes |
| --- | --- | --- |
| Boolean | `BOOL` | Equality tests are typical; ordering (`<`, `>`) is rarely meaningful and may be unsupported |
| Signed and unsigned integers | `SINT`, `INT`, `DINT`, `LINT`, `USINT`, `UINT`, `UDINT`, `ULINT` | Exact comparisons; signedness matters |
| Bit strings | `BYTE`, `WORD`, `DWORD`, `LWORD` | Compared as unsigned bit patterns in many tools; verify |
| Floating point | `REAL`, `LREAL` | Equality is unreliable; use tolerance |
| Time and date | `TIME`, `DATE`, `TIME_OF_DAY`, `DATE_AND_TIME` | Comparison by chronological value |
| Strings | `STRING`, `WSTRING` | Lexicographic or equality comparison; behavior is vendor-specific |
| Enumerations | Named values | Equality and inequality are standard; ordering depends on the platform |

#### Type Matching Rules

IEC 61131-3 comparison functions are overloaded for compatible types. Operands must normally be of the same type family. Mixing `INT` with `REAL`, or `INT` with `UINT`, may:

- be rejected at compile time,
- be accepted after implicit widening conversion, or
- silently produce a result that is wrong for certain values.

Explicit conversion makes the intent clear:

```iecst
IF INT_TO_REAL(iRawCount) > rLimit THEN
    bOverLimit := TRUE;
END_IF
```

#### Signed Versus Unsigned Pitfall

The bit pattern `16#FFFF` is $65{,}535$ as a `UINT` but $-1$ as an `INT`.

| Comparison | `INT` Interpretation | `UINT` Interpretation |
| --- | --- | --- |
| `16#FFFF > 0` | FALSE (value is -1) | TRUE (value is 65,535) |
| `16#8000 < 0` | TRUE (value is -32,768) | FALSE (value is 32,768) |

Always compare values of the same signedness, and declare variables with the correct type.

---

### Floating-Point Comparison

IEEE 754 floating-point values cannot represent most decimal fractions exactly. Accumulated rounding means that two values that are mathematically equal can differ in their last bits.

```iecst
rA := 0.1 + 0.2;
bEqual := (rA = 0.3);     // may evaluate to FALSE
```

#### Tolerance (Epsilon) Comparison

Test whether the absolute difference is within a tolerance $\varepsilon$:

$$|A - B| \le \varepsilon$$

```iecst
VAR_GLOBAL CONSTANT
    c_Epsilon : REAL := 0.001;
END_VAR

bNearlyEqual := ABS(rA - rB) <= c_Epsilon;
```

#### Choosing the Tolerance

| Approach | Formula | Use When |
| --- | --- | --- |
| Absolute tolerance | $\lvert A - B \rvert \le \varepsilon$ | Values have a known, fixed scale (for example temperature within 0.5 degrees) |
| Relative tolerance | $\lvert A - B \rvert \le \varepsilon \cdot \max(\lvert A \rvert, \lvert B \rvert)$ | Values span a wide range of magnitudes |

The tolerance should reflect measurement resolution and process requirements, not an arbitrary tiny number.

#### Special Floating-Point Values

| Value | Comparison Behavior |
| --- | --- |
| `NaN` (not a number) | Under IEEE 754, any ordered comparison with `NaN` is false, and `NaN = NaN` is false. [Inference] PLC implementations vary, so test the target controller's handling |
| `+Infinity`, `-Infinity` | Compare as expected at the extremes in IEEE-compliant implementations |
| Negative zero | $-0.0$ compares equal to $+0.0$ under IEEE 754 |

Guard against invalid values before comparison where possible, for example by checking an analog module's fault or overrange status bit.

---

### Range and Limit Comparisons

Many platforms provide a single instruction that tests whether a value lies inside or outside a range.

| Instruction | Typical Meaning |
| --- | --- |
| `LIM` (Rockwell) | TRUE when the test value lies between a low limit and a high limit (inclusive); handles the case where low is greater than high by testing outside the range |
| `IN_RANGE` (Siemens) | TRUE when the value lies between minimum and maximum |
| `OUT_RANGE` (Siemens) | TRUE when the value lies outside the range |
| Zone compare (Mitsubishi `ZCP`, Omron `ZCP`/`ZCPL`) | Sets one of three flags: below, within, above |

The equivalent expression in Structured Text:

```iecst
bInRange := (rTemp >= rLowLimit) AND (rTemp <= rHighLimit);
bOutOfRange := (rTemp < rLowLimit) OR (rTemp > rHighLimit);
```

#### Range Classification

A single value can be classified into several bands:

```iecst
IF rTemp < c_LowLow THEN
    eBand := E_Band.LowLow;
ELSIF rTemp < c_Low THEN
    eBand := E_Band.Low;
ELSIF rTemp <= c_High THEN
    eBand := E_Band.Normal;
ELSIF rTemp <= c_HighHigh THEN
    eBand := E_Band.High;
ELSE
    eBand := E_Band.HighHigh;
END_IF
```

The comparison order matters: each test assumes all earlier tests were false.

---

### Hysteresis (Deadband)

A single threshold compared against a noisy signal causes **chatter**: the result toggles rapidly as the signal fluctuates around the threshold. Hysteresis uses two thresholds, one for turning on and one for turning off.



```
(svg_diagram) Hysteresis Compared With a Single Threshold
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" font-family="monospace" font-size="12">
<title>(svg_diagram) Hysteresis Compared With a Single Threshold</title>
<rect x="0" y="0" width="720" height="330" fill="#ffffff" stroke="#999999" />
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold">(svg_diagram) Hysteresis Versus Single Threshold</text>
<line x1="60" y1="60" x2="60" y2="230" stroke="#333333" stroke-width="2" />
<line x1="60" y1="230" x2="680" y2="230" stroke="#333333" stroke-width="2" />
<text x="20" y="70">Value</text>
<text x="640" y="250">Time</text>
<line x1="60" y1="110" x2="680" y2="110" stroke="#c0392b" stroke-width="1" stroke-dasharray="6" />
<text x="440" y="104" fill="#c0392b">ON threshold (High)</text>
<line x1="60" y1="150" x2="680" y2="150" stroke="#2874a6" stroke-width="1" stroke-dasharray="6" />
<text x="440" y="168" fill="#2874a6">OFF threshold (Low)</text>
<polyline points="60,200 120,170 180,140 240,125 300,108 340,114 380,104 420,118 470,106 520,125 570,145 620,158 670,185" fill="none" stroke="#333333" stroke-width="2" />

<text x="60" y="280">Single threshold at High: output toggles near 300 to 470 as noise crosses the line.</text>

<text x="60" y="298">With hysteresis: output turns ON above High, stays ON until value falls below Low.</text>

<text x="60" y="318">The gap between thresholds (deadband) must exceed the expected noise amplitude.</text>

</svg>

Structured Text implementation:

```iecst
IF rLevel >= c_HighOn THEN
    bPumpOn := TRUE;
ELSIF rLevel <= c_LowOff THEN
    bPumpOn := FALSE;
END_IF
// Between c_LowOff and c_HighOn, bPumpOn keeps its previous value
```

The deadband is $c\_HighOn - c\_LowOff$. Choose it larger than the noise or oscillation of the signal.

---

### Comparison of Bit Patterns: Masked Equality

Some platforms offer a **masked comparison** instruction that compares only selected bits.

| Instruction | Description |
| --- | --- |
| `MEQ` (Rockwell) | TRUE when the source and compare values are equal under a mask |
| Manual equivalent | `(Value AND Mask) = (Compare AND Mask)` |

```iecst
// True when bits 0 and 3 of wStatus are set, ignoring all other bits
bBitsSet := (wStatus AND 16#0009) = 16#0009;

// True when bits 0 and 3 of wStatus match the expected pattern 16#0001
bPatternMatch := (wStatus AND 16#0009) = 16#0001;
```

Masked comparison is widely used for status words, fault registers, and packed flags.

---

### String and Time Comparisons

#### Strings

| Aspect | Typical Behavior |
| --- | --- |
| Equality | Compares length and characters; case-sensitive in most implementations |
| Ordering | Lexicographic by character code on many platforms; behavior is not uniform |
| Trailing characters | Unused capacity after the terminator is ignored |
| Encoding | `STRING` is single-byte (typically ASCII or Latin-1); `WSTRING` is wide |

```iecst
IF sCommand = 'START' THEN
    bStartRequested := TRUE;
END_IF
```

Case-insensitive comparison needs an explicit conversion (for example upper-case both operands) or a library function.

#### Time and Date

Time values compare by duration or instant.

```iecst
IF tElapsed >= T#30S THEN
    bTimeout := TRUE;
END_IF
```

Timers expose their elapsed time as a `TIME` value. Comparing a timer's elapsed time with a constant is an alternative to using the timer's `Q` output, and it allows several thresholds from one timer.

---

### Comparison in Combination With Other Logic

#### Combining Conditions

Multiple comparisons combine with Boolean operators.

```iecst
bStartPermit := (rTemp >= 60.0) AND (rPressure < 8.5) AND NOT bFault;

bAlarm := (rLevel > c_HighHigh) OR (rLevel < c_LowLow);
```

In ladder logic, series boxes form AND and parallel branches form OR.

#### Comparison Followed by Edge Detection

A comparison result is a level, not an event. To act once when a value first crosses a threshold, detect the rising edge of the result.

```iecst
VAR
    rtHigh : R_TRIG;
END_VAR

rtHigh(CLK := rTemp > 90.0);
IF rtHigh.Q THEN
    nHighEvents := nHighEvents + 1;
END_IF
```

#### Comparison With Timers (Debounce)

To avoid reacting to short spikes, require the condition to persist.

```iecst
tHighDelay(IN := rPressure > c_PressLimit, PT := T#2S);
bPressureAlarm := tHighDelay.Q;
```

---

### Practical Example: Tank Level Control With Alarm Bands

**Example**

A tank has a level transmitter scaled to engineering units (percent). The program uses comparison instructions to run a fill pump with hysteresis, generate high and low alarms with a delay, and flag an invalid sensor value.

Declarations:

```iecst
VAR_GLOBAL CONSTANT
    c_PumpOn_pct     : REAL := 30.0;   // start pump below this level
    c_PumpOff_pct    : REAL := 80.0;   // stop pump above this level
    c_HighAlarm_pct  : REAL := 90.0;
    c_LowAlarm_pct   : REAL := 15.0;
    c_SensorMin_pct  : REAL := -5.0;   // plausibility limits
    c_SensorMax_pct  : REAL := 105.0;
END_VAR

VAR
    rLevel_pct   : REAL;
    bPump        : BOOL;
    bSensorFault : BOOL;
    bHighAlarm   : BOOL;
    bLowAlarm    : BOOL;
    tHighDly     : TON;
    tLowDly      : TON;
END_VAR
```

Logic:

```iecst
// 1. Plausibility check of the measured value
bSensorFault := (rLevel_pct < c_SensorMin_pct) OR (rLevel_pct > c_SensorMax_pct);

// 2. Pump control with hysteresis (disabled on sensor fault)
IF bSensorFault THEN
    bPump := FALSE;
ELSIF rLevel_pct <= c_PumpOn_pct THEN
    bPump := TRUE;
ELSIF rLevel_pct >= c_PumpOff_pct THEN
    bPump := FALSE;
END_IF

// 3. Alarms with 3-second persistence
tHighDly(IN := (NOT bSensorFault) AND (rLevel_pct > c_HighAlarm_pct), PT := T#3S);
tLowDly (IN := (NOT bSensorFault) AND (rLevel_pct < c_LowAlarm_pct),  PT := T#3S);
bHighAlarm := tHighDly.Q;
bLowAlarm  := tLowDly.Q;
```

**Output**

| Level (%) | Sensor Fault | Pump | High Alarm | Low Alarm | Reason |
| --- | --- | --- | --- | --- | --- |
| 50 | FALSE | unchanged (held) | FALSE | FALSE | Between pump thresholds; hysteresis holds previous state |
| 28 | FALSE | TRUE | FALSE | FALSE | At or below `c_PumpOn_pct` |
| 60 | FALSE | TRUE (held) | FALSE | FALSE | Filling, between thresholds |
| 82 | FALSE | FALSE | FALSE | FALSE | At or above `c_PumpOff_pct` |
| 92 for 3 s | FALSE | FALSE | TRUE | FALSE | Above `c_HighAlarm_pct` long enough |
| 10 for 3 s | FALSE | TRUE | FALSE | TRUE | Below `c_LowAlarm_pct` long enough |
| 120 | TRUE | FALSE | FALSE | FALSE | Implausible value forces safe state |

Timing depends on scan time and task configuration. The thresholds are illustrative and not process recommendations.

---

### Comparison Instruction Behavior by Language

| Language | How Comparison Appears | Result Use |
| --- | --- | --- |
| Ladder Diagram | Comparison box in series on the rung | Passes power flow when true |
| Function Block Diagram | Block with inputs `IN1`, `IN2`, Boolean output | Wire output to other blocks |
| Structured Text | Operator inside an expression | Assign to a Boolean or use in `IF`, `WHILE`, `CASE` conditions |
| Instruction List | `GT`, `LT`, and so on after loading the first operand | Result replaces the accumulator |
| Sequential Function Chart | Comparison expressed in a transition condition | Fires the transition when true |

Instruction List example (deprecated in IEC 61131-3 Edition 3, but still found in installed systems):



```
LD   rTankLevel
GT   80.0
ST   bHighLevel
```

Extended comparison blocks in IEC 61131-3 accept more than two inputs for chained relations. For example, `GT` with three inputs tests `IN1 > IN2` AND `IN2 > IN3`, which expresses a monotonically decreasing sequence. Support varies by tool.

#### Comparison in `CASE` and Selection

`CASE` statements perform equality matching against constants or ranges, not general relational tests.

```iecst
CASE iRecipe OF
    1:        rTemp := 70.0;
    2, 3:     rTemp := 80.0;
    4..6:     rTemp := 90.0;
    ELSE      rTemp := 60.0;
END_CASE
```

For anything beyond equality and fixed ranges, use `IF ... ELSIF` with comparisons.

---

### Evaluation Order and Scan Considerations

```mermaid
flowchart TD
    A[Scan starts: input image updated] --> B[Logic executes top to bottom]
    B --> C[Comparison reads current operand values]
    C --> D{Relation true?}
    D -- Yes --> E[Result TRUE this scan]
    D -- No --> F[Result FALSE this scan]
    E --> G[Downstream logic uses result]
    F --> G
    G --> H[Later logic may change operands]
    H --> I[Output image written at end of scan]
    I --> A
```

Points to remember:

- A comparison sees the operand values **at the moment it executes**. If another instruction later in the scan changes an operand, the comparison reflects the old value until the next scan.
- Values updated by another task, an interrupt, or an asynchronous communication driver may change between two comparisons in the same scan. [Inference] To keep decisions consistent, copy such values to a local variable once per scan and compare the copy.
- Short-circuit evaluation of `AND` and `OR` in Structured Text is implementation-dependent. Do not rely on a later comparison being skipped, for example to avoid an out-of-range array index.

```iecst
// Unsafe: array access may be evaluated even if the index check fails
IF (iIdx >= 1) AND (iIdx <= 10) AND (aData[iIdx] > 100) THEN ...

// Safer: nested conditions force the order
IF (iIdx >= 1) AND (iIdx <= 10) THEN
    IF aData[iIdx] > 100 THEN
        bOver := TRUE;
    END_IF
END_IF
```

---

### Indirect and Array Comparisons

Comparing every element of an array uses a loop.

```iecst
bAnyHigh := FALSE;
FOR i := 1 TO 20 DO
    IF aTemps[i] > c_HighLimit THEN
        bAnyHigh := TRUE;
        EXIT;
    END_IF
END_FOR
```

Finding the maximum value and its index:

```iecst
rMax := aTemps[1];
iMaxIdx := 1;
FOR i := 2 TO 20 DO
    IF aTemps[i] > rMax THEN
        rMax := aTemps[i];
        iMaxIdx := i;
    END_IF
END_FOR
```

Some platforms offer array compare instructions (for example Rockwell `FAL` for file arithmetic and compare, or block compare instructions on other vendors) that compare entire blocks of memory in one operation. Support, return values, and size limits vary.

---

### Selecting the Right Comparison

| Need | Preferred Approach |
| --- | --- |
| Test an integer for an exact value | Equality (`=`) |
| Test a float against a target | Tolerance comparison, not `=` |
| Detect crossing a threshold once | Comparison plus edge detection |
| Avoid chatter around a threshold | Hysteresis (two thresholds) |
| Check value inside limits | Range instruction or two comparisons joined with `AND` |
| Check specific bits of a status word | Mask then compare |
| Decide among many constants | `CASE` (equality and fixed ranges) |
| Compare text commands | String equality, with case handling if needed |
| Require persistence | Comparison feeding a timer input |

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Exact equality on `REAL` values | Result flips unexpectedly due to rounding | Use tolerance comparison or compare scaled integers |
| Mixing signed and unsigned operands | Wrong result for values above the signed maximum or below zero | Use matching types; convert explicitly |
| Mixing `INT` and `REAL` without explicit conversion | Compile error or truncation | Convert one operand deliberately |
| Single threshold on a noisy signal | Chatter, output toggling, contactor wear | Add hysteresis or a filter or a delay |
| Using `=` where `:=` is meant | Assignment omitted; condition silently evaluated | Review code and use compiler warnings |
| Treating a comparison as latched | Output drops as soon as the condition clears | Use a latch (set/reset) or a state variable when memory is required |
| Comparing against uninitialized or stale values | Spurious true results at startup | Initialize variables; validate inputs on first scan |
| Ignoring analog fault or overrange status | Faulty readings drive control decisions | Check module diagnostics and plausibility limits |
| Off-by-one on boundary (`>` versus `>=`) | Boundary value classified in the wrong band | Define whether each limit is inclusive; test boundary values |
| Overlapping or incomplete band conditions | Gaps or double matches in classification | Use `ELSIF` chains with ordered tests |
| Relying on short-circuit evaluation | Out-of-range index access or division by zero | Use nested `IF` statements to enforce order |
| Comparing strings of different case | Command not recognized | Normalize case or use a case-insensitive function |
| Comparing `NaN` | Unpredictable or always-false results | Validate for `NaN` before comparison where the platform allows |
| Comparing values changed by another task mid-scan | Inconsistent decisions within one scan | Copy shared values once per scan |
| Comparing raw bytes or words in different byte orders | Wrong result for externally received data | Convert byte and word order before comparison |
| Hard-coded literals in comparisons | Thresholds scattered through the code | Use named constants or setpoint variables |

---

### Best Practices

**Readability**

- Name thresholds (`c_HighAlarm_pct`) instead of embedding literals.
- Put the variable on the left and the reference on the right (`rTemp > c_Limit`) consistently.
- Include engineering units in names or comments.

**Robustness**

- Apply hysteresis or delay wherever a signal is noisy or a final element is mechanical (relays, contactors, valves).
- Validate analog values for plausibility before comparing them with process limits.
- Define boundary behavior explicitly (inclusive or exclusive) and test it.
- Treat comparison results as levels. Add edge detection or latching only where the logic requires it.

**Maintainability**

- Keep setpoints that operators adjust in variables, and fixed design limits in constants.
- Use a single range or band-classification block for repeated alarm logic rather than copying comparisons.
- Document the intended relationship in a comment or description, particularly where the direction (`<` versus `>`) is easy to misread.

---

### Testing and Diagnostics

- **Boundary tests:** drive the operand to value-minus-one, exactly-at-threshold, and value-plus-one. Confirm that each produces the intended result.
- **Type tests:** include negative values, values above the signed maximum, and extreme values for the data types in use.
- **Floating-point tests:** verify behavior around the tolerance, including near-equal values that differ by rounding.
- **Noise injection:** apply a simulated noisy signal around a threshold to confirm that hysteresis or delay suppresses chatter.
- **Online monitoring:** watch operands and results simultaneously. Many tools highlight a true comparison in ladder logic.
- **Forcing and simulation:** force operand values in a simulator or test environment rather than on live equipment. Follow site safety procedures.
- **Startup tests:** verify comparison results on the first scan, after a restart, and after a download, since operands may hold initial or retained values.

**Conclusion**

Comparison instructions convert numeric, textual, and temporal data into Boolean decisions, forming the basis of alarms, interlocks, sequencing, and control. The six relational operations are simple, but correct use depends on matching data types, handling floating-point rounding with tolerances, preventing chatter with hysteresis or delays, treating results as per-scan levels rather than latched states, and defining boundary conditions explicitly. Range, masked, and zone compare instructions extend the basic set for common patterns, though mnemonics and behavior differ between vendors and versions, so confirm the details against the documentation of the target controller.

**Related Topics**

- Boolean logic, AND/OR/NOT, and combining conditions
- Edge detection (`R_TRIG`, `F_TRIG`) and one-shot instructions
- Timers and counters, including comparison of presets and accumulated values
- Limit, range, and zone compare instructions
- Floating-point representation, rounding, and tolerance design
- Analog scaling, plausibility checking, and sensor fault handling
- Hysteresis and deadband control strategies
- Bitwise logical instructions, masks, and status word handling
- `CASE` statements and state machine design
- Data type conversion and signed versus unsigned arithmetic
- String handling and text comparison functions
- Alarm management: high/low limits, delays, and priorities