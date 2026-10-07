## PLC Data Types: BOOL, INT, DINT, REAL, STRING


### Overview

A **data type** defines how a block of PLC memory is interpreted: how many bits it occupies, what range of values it can hold, and which operations are valid on it. Every variable, tag, or memory address in a Programmable Logic Controller (PLC) program has a data type, whether declared explicitly (IEC 61131-3 environments such as CODESYS, TwinCAT, and Siemens TIA Portal) or implied by the address or file (legacy platforms).

This reference covers five of the most widely used elementary data types defined by **IEC 61131-3**:

| Type | Purpose | Typical size | Typical use |
| --- | --- | --- | --- |
| `BOOL` | Single true/false state | 1 bit (often occupies 1 byte or more in memory) | Sensors, switches, coils, flags |
| `INT` | 16-bit signed integer | 16 bits | Raw analog counts, small counters, setpoints |
| `DINT` | 32-bit signed integer | 32 bits | Large counters, totals, timestamps, positions |
| `REAL` | 32-bit floating-point number | 32 bits | Engineering units, PID values, math |
| `STRING` | Sequence of characters | 1 byte per character plus overhead (platform-dependent) | Messages, recipe names, barcodes, HMI text |

Sizes, default lengths, and storage layout vary by manufacturer, model, and firmware. Always consult the target platform's documentation.

**Key Points**

- Choosing the correct type controls memory use, numeric range, precision, and execution behavior.
- Mixing types without explicit conversion is either rejected by the compiler (strict IEC 61131-3 systems) or silently converted (some legacy platforms).
- Overflow, truncation, and rounding are frequent sources of field bugs.
- Data type choice affects communication: fieldbuses transfer 16-bit words, so 32-bit and string types span multiple registers.

---

### Type Hierarchy Overview

```mermaid
flowchart TD
    A[IEC 61131-3 Elementary Data Types] --> B[Boolean]
    A --> C[Integer]
    A --> D[Real]
    A --> E[Character / String]
    A --> F[Bit-string]
    A --> G[Time and Date]
    B --> B1[BOOL]
    C --> C1[SINT / INT / DINT / LINT]
    C --> C2[USINT / UINT / UDINT / ULINT]
    D --> D1[REAL / LREAL]
    E --> E1[STRING / WSTRING]
    F --> F1[BYTE / WORD / DWORD / LWORD]
    G --> G1[TIME / DATE / TOD / DT]
```

---

### BOOL

#### Definition

`BOOL` holds a single Boolean value: `FALSE` (0) or `TRUE` (1). It is the fundamental type for discrete logic and maps directly to contacts, coils, and digital I/O points.

#### Properties

| Property | Value |
| --- | --- |
| Logical size | 1 bit |
| Valid values | `FALSE` (0), `TRUE` (1) |
| Default (initial) value | `FALSE` |
| Literals | `FALSE`, `TRUE`, `BOOL#0`, `BOOL#1` |

#### Storage Considerations

Although a `BOOL` carries 1 bit of information, its **physical storage** depends on the platform:

- Some controllers pack bits (8 per byte) for I/O and bit-addressable memory areas.
- Many IEC 61131-3 runtimes allocate a full byte per declared `BOOL` variable for speed and alignment [Inference: exact allocation is runtime-specific].
- In structures, alignment and padding rules may cause a `BOOL` to consume more space than expected.

Arrays of `BOOL` and packed bit-strings (`BYTE`, `WORD`) are different constructs; a `WORD` holds 16 individually addressable bits.

#### Operations

| Operation | Operators / functions |
| --- | --- |
| Logical | `AND`, `OR`, `XOR`, `NOT` |
| Comparison | `=`, `<>` |
| Set/Reset | `S`, `R` coils; `SR`, `RS` function blocks |
| Edge detection | `R_TRIG`, `F_TRIG` |

#### Structured Text Example

```pascal
VAR
    bStartPB    : BOOL;          // Start pushbutton
    bStopPB     : BOOL := TRUE;  // Stop pushbutton (NC wiring, TRUE = healthy)
    bMotorRun   : BOOL;
END_VAR

bMotorRun := (bStartPB OR bMotorRun) AND bStopPB;
```

**Output:** `bMotorRun` latches TRUE after `bStartPB` is pressed and remains TRUE until `bStopPB` becomes FALSE.

#### Conversions

```pascal
iValue := BOOL_TO_INT(bFlag);    // FALSE -> 0, TRUE -> 1
bFlag  := INT_TO_BOOL(iValue);   // 0 -> FALSE, non-zero -> TRUE
```

Conversion function names and semantics for non-zero values follow IEC 61131-3 but should be verified on the specific platform.

---

### INT

#### Definition

`INT` is a **16-bit signed integer** stored in two's complement form. It is the traditional workhorse type for analog input counts, small counters, and general-purpose whole-number values.

#### Properties

| Property | Value |
| --- | --- |
| Size | 16 bits (2 bytes) |
| Range | $-2^{15}$ to $2^{15}-1$, i.e., −32,768 to +32,767 |
| Default value | 0 |
| Literals | `123`, `-45`, `INT#100`, `16#7FFF` (hex, within range) |

The value of a two's complement number with bit pattern $b_{15}b_{14}\ldots b_0$ is:

$$N = -b_{15} \cdot 2^{15} + \sum_{i=0}^{14} b_i \cdot 2^i$$

**Example:** `16#FFFE` (binary `1111 1111 1111 1110`):

$$N = -32768 + (16384 + 8192 + 4096 + 2048 + 1024 + 512 + 256 + 128 + 64 + 32 + 16 + 8 + 4 + 2) = -32768 + 32766 = -2$$

#### Related Integer Types

| Type | Bits | Signed | Range |
| --- | --- | --- | --- |
| `SINT` | 8 | Yes | −128 to 127 |
| `INT` | 16 | Yes | −32,768 to 32,767 |
| `DINT` | 32 | Yes | −2,147,483,648 to 2,147,483,647 |
| `LINT` | 64 | Yes | $-2^{63}$ to $2^{63}-1$ |
| `USINT` | 8 | No | 0 to 255 |
| `UINT` | 16 | No | 0 to 65,535 |
| `UDINT` | 32 | No | 0 to 4,294,967,295 |
| `ULINT` | 64 | No | 0 to $2^{64}-1$ |

Availability of the 64-bit and 8-bit types varies by platform.

#### Overflow Behavior

Arithmetic that exceeds the representable range does not raise an error on many controllers; the result **wraps around** (modular arithmetic) or sets an overflow status flag, depending on the platform [Inference: behavior is platform-specific, and some runtimes fault or saturate instead].

**Example (wraparound):**

```pascal
VAR
    iCount : INT := 32767;
END_VAR

iCount := iCount + 1;   // Result on a wrapping platform: -32768
```

**Binary explanation:**



```
32767 = 0111 1111 1111 1111
+    1
      = 1000 0000 0000 0000  = -32768 (two's complement)
```

#### Integer Division and MOD

Division of integers **truncates toward zero** in IEC 61131-3 (the fractional part is discarded, not rounded). `MOD` returns the remainder.

| Expression | Result |
| --- | --- |
| `7 / 2` | 3 |
| `-7 / 2` | -3 |
| `7 MOD 2` | 1 |

**Common pitfall:** integer division loses precision in scaling math.

```pascal
// Poor: division first truncates to zero for any iRaw < 27648
iScaled := (iRaw / 27648) * 100;   // Almost always 0 (or 100 at full scale)

// Better: multiply first, use a wider type to avoid overflow
dScaled := (INT_TO_DINT(iRaw) * 100) / 27648;
```

#### Typical Uses

- Raw analog input counts (for example, 0–27648 or 0–32767 depending on the module)
- Recipe step numbers, state-machine state variables
- Small counters and indexes
- Register values exchanged over Modbus (16-bit words)

---

### DINT

#### Definition

`DINT` (double integer) is a **32-bit signed integer** in two's complement form. It is used whenever 16 bits are insufficient.

#### Properties

| Property | Value |
| --- | --- |
| Size | 32 bits (4 bytes) |
| Range | −2,147,483,648 to +2,147,483,647 |
| Default value | 0 |
| Literals | `100000`, `DINT#-5000`, `16#0001_86A0` |

$$\text{Range} = \left[-2^{31},\; 2^{31}-1\right]$$

#### Storage in 16-bit Systems

Because many platforms and protocols organize memory in 16-bit words, a `DINT` occupies **two consecutive words**. The order in which the two words are arranged (word order) and the byte order within each word differ among devices.

**Example:** the value `100000` = `16#000186A0`

| Word/byte arrangement | Register 1 | Register 2 |
| --- | --- | --- |
| High word first (AB CD) | `16#0001` | `16#86A0` |
| Low word first (CD AB) | `16#86A0` | `16#0001` |

Confirm the device's documented ordering with a known test value before deploying.

#### Combining Two INT/WORD Registers into a DINT

```pascal
FUNCTION WordsToDint : DINT
VAR_INPUT
    wHigh : WORD;
    wLow  : WORD;
END_VAR
VAR
    dwTemp : DWORD;
END_VAR

dwTemp := SHL(WORD_TO_DWORD(wHigh), 16) OR WORD_TO_DWORD(wLow);
WordsToDint := DWORD_TO_DINT(dwTemp);
END_FUNCTION
```

For `wHigh = 16#0001` and `wLow = 16#86A0`, the result is `100000`.

#### Why Use DINT

| Scenario | Reason |
| --- | --- |
| Totalizers (flow, energy, production counts) | Values exceed 32,767 quickly |
| Encoder positions | High-resolution counts |
| Millisecond timers and timestamps | 32,767 ms is only about 32.8 seconds |
| Intermediate math on INT operands | Prevents overflow in multiplication |

**Overflow-safe multiplication example:**

```pascal
VAR
    iA, iB : INT := 30000;
    dProduct : DINT;
END_VAR

// Wrong: INT * INT may overflow before assignment on some platforms
// dProduct := iA * iB;

// Right: widen first
dProduct := INT_TO_DINT(iA) * INT_TO_DINT(iB);   // 900,000,000
```

**Output:** `dProduct` = 900000000, which fits in a `DINT` (maximum 2,147,483,647).

#### Operations Common to INT and DINT

| Category | Operators / functions |
| --- | --- |
| Arithmetic | `+`, `-`, `*`, `/`, `MOD`, `ABS`, `MIN`, `MAX`, `LIMIT` |
| Comparison | `<`, `>`, `<=`, `>=`, `=`, `<>` |
| Bitwise (on bit-string types) | `AND`, `OR`, `XOR`, `NOT`, `SHL`, `SHR`, `ROL`, `ROR` |
| Conversion | `INT_TO_DINT`, `DINT_TO_INT`, `DINT_TO_REAL`, and others |

Narrowing conversions such as `DINT_TO_INT` can lose data when the value is out of the target range. Range-check first.

```pascal
IF (dValue >= -32768) AND (dValue <= 32767) THEN
    iValue := DINT_TO_INT(dValue);
ELSE
    bConversionFault := TRUE;
END_IF;
```

---

### REAL

#### Definition

`REAL` is a **32-bit single-precision floating-point** number conforming to IEEE 754 on IEC 61131-3 platforms. It stores fractional and very large or very small values. `LREAL` is the 64-bit double-precision counterpart.

#### Properties

| Property | Value |
| --- | --- |
| Size | 32 bits (4 bytes) |
| Approx. range | ±1.18 × 10⁻³⁸ to ±3.40 × 10³⁸ |
| Precision | About 6–7 significant decimal digits (24 bits) |
| Default value | 0.0 |
| Literals | `3.14`, `-0.5`, `1.5E3`, `REAL#2.0` |

**Bit layout:** 1 sign bit, 8 exponent bits (bias 127), 23 fraction bits.

$$N = (-1)^S \times (1 + F) \times 2^{E-127}$$

#### Precision Limitations

Most decimal fractions cannot be represented exactly in binary. For example, `0.1` is stored as approximately `0.100000001490116`. Consequences:

- Direct equality tests on computed values are unreliable; compare with a tolerance.
- Adding a small value to a large accumulated `REAL` can lose the increment.
- Integers above $2^{24} = 16{,}777{,}216$ cannot all be represented exactly.

```pascal
// Tolerance-based comparison
bEqual := ABS(rA - rB) < 0.0001;
```

#### Special Values

`REAL` can encode ±∞ and NaN (Not a Number). Operations such as division by zero or `SQRT` of a negative may produce these values or raise a math fault, depending on the platform. Validate values before using them in control algorithms.

#### Typical Uses

- Engineering-unit values (temperature, pressure, flow, level)
- PID controller inputs, outputs, and gains
- Scaling and calibration math
- Trigonometric and other math functions

#### Analog Scaling Example

Linear scaling from raw counts to engineering units:

$$y = y_{\min} + \frac{x - x_{\min}}{x_{\max} - x_{\min}} \times (y_{\max} - y_{\min})$$

```pascal
VAR
    iRawCounts : INT := 13824;       // Raw analog value
    rPressure  : REAL;               // psi
END_VAR

rPressure := (INT_TO_REAL(iRawCounts) / 27648.0) * 150.0;
```

**Output:** For `iRawCounts = 13824` with a 0–27648 count range mapped to 0–150 psi, `rPressure` = 75.0. The 27648 full-scale count is typical of some Siemens analog modules; other vendors use different ranges.

#### Conversion from REAL to Integer

| Function | Behavior |
| --- | --- |
| `REAL_TO_INT` / `REAL_TO_DINT` | Rounds to nearest (tie-handling varies by platform) |
| `TRUNC` | Truncates toward zero |

| Input | `REAL_TO_INT` | `TRUNC` |
| --- | --- | --- |
| 2.7 | 3 | 2 |
| -2.7 | -3 | -2 |
| 2.5 | 2 or 3 (platform-dependent) | 2 |

Out-of-range conversions (for example, 40000.0 to `INT`) produce undefined or faulting behavior on many platforms. Range-check before converting.

---

### STRING

#### Definition

`STRING` stores a sequence of single-byte characters (typically ASCII or an ISO 8859 code page, depending on the platform). `WSTRING` stores wide characters (typically UTF-16) for internationalized text where supported.

#### Properties

| Property | Value |
| --- | --- |
| Element | One character = 1 byte (`STRING`) |
| Default maximum length | 80 characters in many IEC 61131-3 runtimes; other platforms differ |
| Declared length | `STRING[n]` sets the maximum number of characters (syntax varies) |
| Default value | Empty string `''` |
| Literals | `'Hello'` (single quotes) |
| Termination | Null-terminated in some runtimes; length-prefixed in others |

#### Memory Layout

Storage differs among vendors:

| Platform style | Typical layout |
| --- | --- |
| CODESYS-style | Characters followed by a terminating `0` byte; allocates `n + 1` bytes for `STRING[n]` |
| Siemens S7 (`String[n]`) | 2 header bytes (maximum length, current length) followed by `n` character bytes |
| Allen-Bradley Logix `STRING` | 4-byte `LEN` (DINT) followed by a fixed 82-byte `DATA` array by default |

These layouts are examples of common conventions; verify against the specific platform.

**Illustration of a null-terminated `STRING[10]` holding `'PLC'`:**



```
Index:  0    1    2    3    4    5    6    7    8    9   10
Byte:  'P'  'L'  'C'  0x00 ...  (remaining bytes unused)
Hex:   50   4C   43   00
```

#### Basic String Functions

| Function | Purpose | Example |
| --- | --- | --- |
| `LEN(s)` | Number of characters | `LEN('PLC')` → 3 |
| `CONCAT(a, b)` | Join strings | `CONCAT('Tank', '01')` → `'Tank01'` |
| `LEFT(s, n)` | First n characters | `LEFT('Motor1', 5)` → `'Motor'` |
| `RIGHT(s, n)` | Last n characters | `RIGHT('Motor1', 1)` → `'1'` |
| `MID(s, n, p)` | n characters starting at position p | `MID('ABCDEF', 3, 2)` → `'BCD'` |
| `FIND(s1, s2)` | Position of s2 within s1 (0 if not found) | `FIND('ABCDEF', 'CD')` → 3 |
| `INSERT(s1, s2, p)` | Insert s2 into s1 after position p |  |
| `DELETE(s, n, p)` | Remove n characters starting at p |  |
| `REPLACE(s1, s2, n, p)` | Replace n characters at p with s2 |  |

Positions in IEC 61131-3 standard functions are 1-based. Some vendor implementations use different function names or 0-based indexing.

#### Structured Text Example

```pascal
VAR
    sPrefix  : STRING[20] := 'Batch-';
    sSuffix  : STRING[10];
    sLabel   : STRING[40];
    iBatchNo : INT := 142;
END_VAR

sSuffix := INT_TO_STRING(iBatchNo);
sLabel  := CONCAT(sPrefix, sSuffix);
```

**Output:** `sLabel` = `'Batch-142'`.

#### Conversions Between Numeric Types and STRING

| Direction | Typical function | Notes |
| --- | --- | --- |
| Number to text | `INT_TO_STRING`, `DINT_TO_STRING`, `REAL_TO_STRING` | `REAL_TO_STRING` formatting (digits, notation) varies by platform |
| Text to number | `STRING_TO_INT`, `STRING_TO_DINT`, `STRING_TO_REAL` | Invalid text yields 0 or a fault depending on the platform |

Always validate string content before conversion (for example, from HMI input or a barcode scanner).

#### Common Hazards

1. **Truncation:** Assigning a longer string to a shorter declared `STRING[n]` silently truncates the extra characters on most runtimes.
2. **Buffer overrun:** In pointer-based or low-level code, writing beyond the declared length can corrupt adjacent memory. Prefer built-in string functions.
3. **Scan-time cost:** String operations are comparatively slow and can consume noticeable scan time when executed every cycle on large strings. Trigger them on events (edge or state change) rather than continuously.
4. **Code page issues:** Non-ASCII characters (accents, non-Latin scripts) may not display correctly in `STRING`; use `WSTRING` where supported.
5. **Communication packing:** Two characters are packed into each 16-bit register in Modbus-style transfers, and the character order within the word (high byte first or low byte first) varies by device.

**Packing example:** the string `'AB'` occupies one word.

| Byte order in word | Register value |
| --- | --- |
| High byte first | `16#4142` (`'A'` = 0x41, `'B'` = 0x42) |
| Low byte first (swapped) | `16#4241` |

#### Typical Uses

- Alarm and event messages
- Recipe and product names
- Barcode and RFID tag data
- Serial device communication (command and response frames)
- Operator prompts and HMI text fields

---

### Comparative Summary

| Attribute | `BOOL` | `INT` | `DINT` | `REAL` | `STRING` |
| --- | --- | --- | --- | --- | --- |
| Bit width | 1 | 16 | 32 | 32 | 8 per character |
| Numeric? | Logical | Whole numbers | Whole numbers | Fractional | No |
| Range / capacity | 0 or 1 | ±32,767 | ±2.1 × 10⁹ | ±3.4 × 10³⁸ | Up to declared length |
| Exact for integers? | Yes | Yes | Yes | Up to 16,777,216 | Not applicable |
| Precision | Exact | Exact | Exact | ~7 digits | Not applicable |
| Fieldbus words | Bit inside a word | 1 | 2 | 2 | ½ per character |
| Relative execution speed | Fastest | Fast | Fast | Slower on CPUs without a hardware FPU | Slowest |
| Typical default value | `FALSE` | 0 | 0 | 0.0 | `''` |

Relative speed depends heavily on the CPU architecture; values above are general tendencies [Inference: not benchmarked for any specific controller].

---

### Selecting the Right Data Type

```mermaid
flowchart TD
    A[What is the value?] --> B{Two states only?}
    B -- Yes --> C[BOOL]
    B -- No --> D{Text or characters?}
    D -- Yes --> E[STRING]
    D -- No --> F{Fractional values needed?}
    F -- Yes --> G[REAL / LREAL]
    F -- No --> H{Fits in -32768..32767?}
    H -- Yes --> I[INT]
    H -- No --> J[DINT or LINT]
```

**Guidelines:**

1. Use `BOOL` for anything with exactly two states.
2. Use `INT` for raw analog counts and small values; use `DINT` for anything that may exceed 32,767 or that results from multiplication of `INT` values.
3. Use `REAL` for engineering-unit values and control math; use `LREAL` for long accumulations or high precision when the platform supports it.
4. Use `DINT` (or scaled integers) rather than `REAL` for counters and totals that must remain exact.
5. Use `STRING` only for human-readable or protocol text, and set explicit lengths that match the actual need.

---

### Type Conversion Rules and Pitfalls

**Implicit vs. explicit conversion:** Strict IEC 61131-3 environments require **explicit** conversion functions between different types (for example, `INT_TO_REAL`). Some platforms perform **implicit** widening conversions (such as `INT` to `DINT` or `INT` to `REAL`) automatically. Do not rely on implicit behavior when portability matters.

| Conversion | Risk |
| --- | --- |
| `INT` → `DINT` | Safe (widening), sign preserved |
| `DINT` → `INT` | Data loss if outside ±32,767 |
| `DINT` → `REAL` | Precision loss above 16,777,216 |
| `REAL` → `INT` / `DINT` | Rounding vs. truncation; out-of-range behavior |
| `BOOL` → `INT` | `FALSE` = 0, `TRUE` = 1 |
| `INT` → `BOOL` | Non-zero handling is platform-dependent |
| Number → `STRING` | Format and length vary |
| `STRING` → number | Invalid input handling varies |

**Worked example: precision loss in `DINT_TO_REAL`.**

```pascal
VAR
    dBig  : DINT := 16777217;
    rBig  : REAL;
    dBack : DINT;
END_VAR

rBig  := DINT_TO_REAL(dBig);   // 16777216.0 (nearest representable REAL)
dBack := REAL_TO_DINT(rBig);   // 16777216, not the original 16777217
```

**Output:** `dBack` = 16777216. The last unit is lost because a `REAL` has only 24 bits of effective precision.

---

### Data Types in Memory: Alignment and Communication

**Word-oriented memory:**

| Type | 16-bit words used |
| --- | --- |
| `BOOL` | Shares a word with 15 other bits (bit-addressed) or uses a whole word/byte when declared standalone |
| `INT` | 1 |
| `DINT` | 2 |
| `REAL` | 2 |
| `STRING[n]` | About (n + overhead) / 2, rounded up |

**Structure padding:** Compilers may insert padding bytes so that multi-byte members start on even (or 4-byte) boundaries. Mixed-type structures exchanged with other systems require agreement on layout.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 230" width="660" height="230" font-family="monospace" font-size="12">
<text x="330" y="22" text-anchor="middle" font-weight="bold">Data Type Footprint in 16-bit Words (svg_diagram)</text>

<text x="20" y="62">INT</text>

<rect x="100" y="45" width="80" height="26" fill="`#b6d4f4`" stroke="#333" />

<text x="140" y="63" text-anchor="middle">W0</text>

<text x="20" y="102">DINT</text>

<rect x="100" y="85" width="80" height="26" fill="`#b6f4c6`" stroke="#333" />

<rect x="180" y="85" width="80" height="26" fill="`#b6f4c6`" stroke="#333" />

<text x="140" y="103" text-anchor="middle">W0</text>

<text x="220" y="103" text-anchor="middle">W1</text>

<text x="20" y="142">REAL</text>

<rect x="100" y="125" width="80" height="26" fill="`#f4e0b6`" stroke="#333" />

<rect x="180" y="125" width="80" height="26" fill="`#f4e0b6`" stroke="#333" />

<text x="140" y="143" text-anchor="middle">W0</text>

<text x="220" y="143" text-anchor="middle">W1</text>

<text x="20" y="182">STRING</text>

<rect x="100" y="165" width="80" height="26" fill="`#f4b6b6`" stroke="#333" />

<rect x="180" y="165" width="80" height="26" fill="`#f4b6b6`" stroke="#333" />

<rect x="260" y="165" width="80" height="26" fill="`#f4b6b6`" stroke="#333" />

<text x="140" y="183" text-anchor="middle">'AB'</text>

<text x="220" y="183" text-anchor="middle">'CD'</text>

<text x="300" y="183" text-anchor="middle">'E' 0</text>

<text x="330" y="215" text-anchor="middle" font-size="11">Two characters are packed per word; layout varies by platform</text>

</svg>

---

### Declaring and Using the Types Together

A practical example combining all five types in a small tank monitoring routine:

```pascal
PROGRAM TankMonitor
VAR
    // BOOL
    bPumpRunning   : BOOL;
    bHighLevelAlm  : BOOL;

    // INT
    iLevelRaw      : INT;                 // Raw analog counts (0..27648)

    // DINT
    dRunTimeSec    : DINT;                // Cumulative run time in seconds

    // REAL
    rLevelPct      : REAL;                // Level in percent
    rHighLimit     : REAL := 90.0;        // Alarm threshold in percent

    // STRING
    sStatusMsg     : STRING[40];
END_VAR

// Scale raw counts to percent (0..27648 -> 0..100)
rLevelPct := (INT_TO_REAL(iLevelRaw) / 27648.0) * 100.0;

// Compare with a REAL threshold
bHighLevelAlm := rLevelPct >= rHighLimit;

// Status message
IF bHighLevelAlm THEN
    sStatusMsg := 'HIGH LEVEL ALARM';
ELSIF bPumpRunning THEN
    sStatusMsg := 'PUMP RUNNING';
ELSE
    sStatusMsg := 'IDLE';
END_IF;
```

Run-time accumulation (executed once per second by a timer pulse, for example):

```pascal
IF bOneSecondPulse AND bPumpRunning THEN
    dRunTimeSec := dRunTimeSec + 1;    // DINT avoids overflow for ~68 years
END_IF;
```

**Output:** For `iLevelRaw = 25000`, `rLevelPct` ≈ 90.42, so `bHighLevelAlm` becomes TRUE and `sStatusMsg` = `'HIGH LEVEL ALARM'`.

---

### Best Practices

1. **Match the type to the data.** Do not use `REAL` for counters or `INT` for values that can grow beyond range.
2. **Widen before multiplying.** Convert `INT` operands to `DINT` (or `REAL`) before multiplication to prevent overflow.
3. **Multiply before dividing in integer scaling,** and use a wider type for the intermediate product.
4. **Range-check narrowing conversions** (`DINT_TO_INT`, `REAL_TO_INT`).
5. **Never test computed `REAL` values for equality;** use a tolerance.
6. **Size `STRING` variables deliberately.** Excess length wastes memory; insufficient length truncates data.
7. **Limit string processing in the cyclic scan.** Execute on events or in slower tasks.
8. **Document units and ranges** in variable comments (for example, `rLevelPct : REAL; // 0.0 to 100.0 %`).
9. **Use naming prefixes** such as `b`, `i`, `d`, `r`, `s` to make types visible in code (a convention, not a requirement).
10. **Verify byte and word order** for every multi-word value exchanged with external devices.
11. **Initialize variables explicitly** where a nonzero start value matters, since default initialization and retentive behavior vary by platform.

---

### Common Mistakes

| Mistake | Consequence | Fix |
| --- | --- | --- |
| Storing a totalizer in `INT` | Wraps at 32,767 | Use `DINT` (or `LINT`/`LREAL`) |
| `REAL` accumulator that stagnates | Small increments lost at large magnitude | Use `LREAL` or integer accumulation |
| Integer division before scaling | Result truncated to 0 | Multiply first, or use `REAL` |
| `DINT_TO_INT` on large values | Silent wraparound or fault | Range-check first |
| Comparing `REAL` with `=` | Intermittent mismatches | Tolerance comparison |
| Long string assigned to short `STRING` | Truncation | Size strings appropriately |
| Ignoring word order on `DINT`/`REAL` over Modbus | Wildly incorrect values | Test with known values, swap words as needed |
| Assuming `BOOL` occupies exactly 1 bit in memory | Layout mismatches in structures | Check platform storage rules |

---

**Conclusion**

`BOOL`, `INT`, `DINT`, `REAL`, and `STRING` cover the great majority of variables in everyday PLC programs. Each represents a deliberate trade-off among range, precision, memory footprint, and processing cost. Selecting the appropriate type, converting explicitly, guarding against overflow and truncation, and understanding how each type is stored and transmitted are essential skills for reliable PLC programming. Exact sizes, defaults, string layouts, conversion behavior, and overflow handling are platform-dependent, so always confirm details against the documentation for the specific controller and programming environment.

**Related Topics**

- Bit-string types: `BYTE`, `WORD`, `DWORD`, `LWORD`
- Unsigned integer types: `USINT`, `UINT`, `UDINT`, `ULINT`
- `LREAL` and double-precision arithmetic
- `TIME`, `DATE`, `TIME_OF_DAY`, and `DATE_AND_TIME` data types
- Derived data types: arrays, structures (`STRUCT`), enumerations, and user-defined types (UDTs)
- Two's complement and signed integer representation
- Floating-point real number representation (IEEE 754)
- Endianness, word order, and Modbus register mapping
- Analog signal scaling and normalization
- Retentive vs. non-retentive variables and memory areas
- Type conversion functions in IEC 61131-3
- Pointers, references, and address-based access