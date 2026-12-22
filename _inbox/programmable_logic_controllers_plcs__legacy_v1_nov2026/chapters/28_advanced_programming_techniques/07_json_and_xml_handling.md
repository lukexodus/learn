## String Parsing and Formatting

<syllabot_broad_topic/>

### Overview

PLCs routinely exchange text with the outside world: barcode scanners, weighing indicators, serial instruments, label printers, MES and SCADA command channels, HMI alarm texts, CSV and log files, and ASCII-based protocols. **Parsing** converts incoming text into typed process values (`DINT`, `REAL`, `BOOL`, enumerations). **Formatting** converts process values into well-formed text for outgoing messages, displays, and logs.

String handling in a PLC differs from desktop programming in several ways:

- Strings are **fixed-capacity** objects. Writing more characters than the declared size usually truncates silently.
- There is no standard `printf`, `split`, `strtod`, or regular-expression engine in IEC 61131-3. You build these from a small set of primitives.
- Execution is **cyclic and deterministic**. Long loops over strings can overrun the task watchdog.
- Memory layout and capacity limits **differ by vendor**.

**Key Points**

- Treat every string from outside the PLC as untrusted: validate framing, checksum, field count, character set, and numeric range before writing to process tags.
- IEC 61131-3 string positions are **1-based**. `FIND` returns `0` when the text is not found.
- Standard `STRING_TO_*` conversions typically give no error indication on invalid input. Write validated parsers that return a success flag.
- Prefer **scaled-integer formatting** (for example, `12345` with 2 decimals becomes `123.45`) over `REAL_TO_STRING` when the output format must be deterministic.
- Run parsing and formatting on **events** (a message arrived, a log interval elapsed), not on every scan.
- Do not use strings to carry binary data. A `00h` byte terminates a null-terminated string. Use `ARRAY OF BYTE` instead.
- Code samples use IEC 61131-3 Structured Text with CODESYS-style syntax. Function names, string indexing, and pointer features vary by platform, so verify against your vendor documentation.

---

### 1. String Fundamentals

#### 1.1 Character Encoding

Classic `STRING` types hold one byte per character, normally ASCII (7-bit) or an 8-bit code page. `WSTRING` holds UTF-16 code units (two bytes per character) on platforms that support it. If UTF-8 text is stored in a `STRING`, `LEN` counts **bytes**, not visible characters, so a non-ASCII character can occupy two or more positions. Behavior varies by runtime.

| Char | Dec | Hex | Typical Use |
| --- | --- | --- | --- |
| STX | 2 | 02 | Start of frame |
| ETX | 3 | 03 | End of frame |
| EOT | 4 | 04 | End of transmission |
| ENQ | 5 | 05 | Enquiry / poll |
| ACK | 6 | 06 | Positive acknowledge |
| LF | 10 | 0A | Line feed |
| CR | 13 | 0D | Carriage return |
| NAK | 21 | 15 | Negative acknowledge |
| ESC | 27 | 1B | Escape sequences |
| Space | 32 | 20 | Padding / separator |
| `0` | 48 | 30 | First digit |
| `A` | 65 | 41 | First uppercase letter |
| `a` | 97 | 61 | First lowercase letter |

Two relationships are used constantly in manual parsing:

$$d = c - 48 \quad \text{for } 48 \le c \le 57$$



$$c_{lower} = c_{upper} + 32$$

#### 1.2 IEC 61131-3 Escape Sequences

Inside single-quoted string literals, `$` introduces an escape sequence:

| Sequence | Meaning |
| --- | --- |
| `$$` | Literal dollar sign |
| `$'` | Literal single quote |
| `$L` or `$l` | Line feed (LF) |
| `$N` or `$n` | Newline (implementation-dependent) |
| `$P` or `$p` | Form feed |
| `$R` or `$r` | Carriage return (CR) |
| `$T` or `$t` | Tab |
| `$hh` | Character with hexadecimal code `hh` (for example, `$02` for STX, `$0D` for CR) |

`'$R$N'` is the common CR+LF terminator. Many platforms also accept `'$0D$0A'`. Because `$` is the escape character, a literal dollar sign must be written as `'$$'`.

#### 1.3 Memory Layouts by Platform

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img" font-family="Arial, sans-serif" font-size="13">
<title>Typical STRING memory layouts (svg_diagram)</title>
<rect x="0" y="0" width="760" height="270" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Typical STRING Memory Layouts (svg_diagram)</text>
<text x="20" y="55" fill="#222222">CODESYS / TwinCAT STRING(80): 81 bytes (n + 1)</text>
<rect x="20" y="62" width="600" height="34" fill="#dbeafe" stroke="#1e3a8a" />
<text x="320" y="84" text-anchor="middle" fill="#222222">character data (up to 80 bytes)</text>
<rect x="620" y="62" width="60" height="34" fill="#fde68a" stroke="#92400e" />
<text x="650" y="84" text-anchor="middle" fill="#222222">00h</text>
<text x="20" y="125" fill="#222222">Siemens S7-1200/1500 STRING[n]: n + 2 bytes</text>
<rect x="20" y="132" width="70" height="34" fill="#fde68a" stroke="#92400e" />
<text x="55" y="154" text-anchor="middle" fill="#222222">max_len</text>
<rect x="90" y="132" width="70" height="34" fill="#fde68a" stroke="#92400e" />
<text x="125" y="154" text-anchor="middle" fill="#222222">act_len</text>
<rect x="160" y="132" width="520" height="34" fill="#dbeafe" stroke="#1e3a8a" />
<text x="420" y="154" text-anchor="middle" fill="#222222">character data (n bytes, length stored in header)</text>
<text x="20" y="195" fill="#222222">Rockwell Logix STRING (default): 4 + 82 = 86 bytes</text>
<rect x="20" y="202" width="130" height="34" fill="#fde68a" stroke="#92400e" />
<text x="85" y="224" text-anchor="middle" fill="#222222">LEN (DINT)</text>
<rect x="150" y="202" width="530" height="34" fill="#dbeafe" stroke="#1e3a8a" />
<text x="415" y="224" text-anchor="middle" fill="#222222">DATA (SINT[82])</text>
<text x="20" y="260" font-size="11" fill="#555555">Commonly documented defaults; verify against your platform and software version.</text>
</svg>

#### 1.4 Platform Comparison

| Aspect | CODESYS V3 | Beckhoff TwinCAT 3 | Siemens S7-1200/1500 (SCL) | Rockwell Logix 5000 |
| --- | --- | --- | --- | --- |
| Default string | `STRING(80)` | `STRING(80)` | `STRING` (max 254 chars) | `STRING` (82 chars) |
| Storage model | Null-terminated | Null-terminated, max 255 | Header with max/actual length | `LEN` + `DATA` array |
| Wide strings | `WSTRING` | `WSTRING` | `WSTRING` | Not a standard type |
| Per-character access | Pointer or `ADR` based | `s[i]` returning `BYTE`, zero-based [Unverified for all versions] | `str[i]` returning `CHAR`, 1-based | `s.DATA[i]` (`SINT`), zero-based |
| Function style | IEC functions returning values | IEC functions returning values | IEC functions returning values | Instruction style with a destination operand |
| Typical conversions | `*_TO_STRING`, `STRING_TO_*` | `*_TO_STRING`, `STRING_TO_*`, Tc2_Utilities | `VAL_STRG`, `STRG_VAL`, `S_CONV`, `Strg_TO_Chars` | `DTOS`, `RTOS`, `STOD`, `STOR` |

**Key Points**

- Differences in storage and indexing are the main reason string code is not freely portable between platforms.
- When code writes directly into a Logix `DATA` array, it must also update `LEN`. Otherwise the string appears empty or stale.

#### 1.5 Strings vs. Byte Arrays

Use a `STRING` when the content is text and you want the standard string functions. Use `ARRAY OF BYTE` (or `SINT`/`CHAR` arrays) when the content is binary, may contain `00h`, requires random access, or needs checksum computation over raw bytes. Many communication function blocks deliver data as byte arrays plus a length. Converting to a `STRING` is optional and only safe when the data is guaranteed to be printable text.

---

### 2. The Standard String Function Toolkit

IEC 61131-3 defines a small set of string functions. Everything else in this topic is built from them. All positions are 1-based.

| Function | Parameters | Result | Example | Result Value |
| --- | --- | --- | --- | --- |
| `LEN` | `IN` | Number of characters | `LEN('ABCDE')` | `5` |
| `LEFT` | `IN, L` | First `L` characters | `LEFT('ABCDE', 2)` | `'AB'` |
| `RIGHT` | `IN, L` | Last `L` characters | `RIGHT('ABCDE', 2)` | `'DE'` |
| `MID` | `IN, L, P` | `L` characters starting at position `P` | `MID('ABCDE', 3, 2)` | `'BCD'` |
| `CONCAT` | `IN1, IN2` | Concatenation | `CONCAT('AB', 'CD')` | `'ABCD'` |
| `INSERT` | `IN1, IN2, P` | Insert `IN2` after position `P` of `IN1` | `INSERT('ABCD', 'xy', 2)` | `'ABxyCD'` |
| `DELETE` | `IN, L, P` | Remove `L` characters starting at `P` | `DELETE('ABCDE', 2, 2)` | `'ADE'` |
| `REPLACE` | `IN1, IN2, L, P` | Replace `L` characters of `IN1` at `P` with `IN2` | `REPLACE('ABCDE', 'xy', 2, 2)` | `'AxyDE'` |
| `FIND` | `IN1, IN2` | Position of first `IN2` in `IN1`, or `0` | `FIND('ABCDE', 'CD')` | `3` |

String comparison operators (`=`, `<>`, `<`, `>`) compare character codes left to right. Comparison is case-sensitive.

**Key Points**

- `FIND` is case-sensitive and returns only the first occurrence. To find later occurrences, search in the remaining tail.
- Passing out-of-range lengths or positions (for example, `LEFT(s, 0)` or `MID` starting past the end) can produce an empty string, an error, or an implementation-defined result. Guard these calls explicitly with `IF` checks.
- A result longer than the destination capacity is **truncated silently** on assignment. Always size destination strings for the worst case.
- IEC ST does not guarantee short-circuit evaluation of `AND` and `OR`. Some runtimes evaluate both operands, so never write `(i <= LEN(s)) AND (MID(s,1,i) = ' ')` expecting the second operand to be skipped. Nest the conditions instead.
- Standard IEC has no `UPPER`/`LOWER`, `TRIM`, `SPLIT`, or `printf`. Vendors supply some of these as library functions (for example, Logix `UPPER`/`LOWER`). Use the examples in this document where portability matters.

**Typical type conversions** (CODESYS/TwinCAT-style names): `INT_TO_STRING`, `DINT_TO_STRING`, `REAL_TO_STRING`, `BOOL_TO_STRING`, `STRING_TO_INT`, `STRING_TO_DINT`, `STRING_TO_REAL`. On many platforms the `STRING_TO_*` functions return `0` for unparseable text without raising an error. Behavior varies by runtime, so rely on validated parsers for field data.

---

### 3. Parsing Architecture

A robust parser is a pipeline. Each stage rejects bad input as early as possible so that later stages can assume well-formed data.

```mermaid
flowchart TD
    A[Receive raw bytes] --> B[Assemble frame using terminator, length, or timeout]
    B --> C{Frame complete?}
    C -- No --> B
    C -- Yes --> D{Checksum and format valid?}
    D -- No --> X[Reject frame and increment error counter]
    D -- Yes --> E[Tokenize into fields]
    E --> F[Convert text fields to typed values]
    F --> G{Range and plausibility OK?}
    G -- No --> X
    G -- Yes --> H[Publish to process tags and set valid flag]
```

#### 3.1 Framing Strategies

| Strategy | Description | Typical Use | Risk |
| --- | --- | --- | --- |
| Terminator-delimited | Message ends with CR, LF, or CR+LF | Scales, scanners, instruments | Terminator may be missing; buffer can grow without bound |
| STX/ETX delimited | Start and end marker characters | Industrial serial protocols | Markers may occur inside payload unless escaped |
| Length-prefixed | A field states the payload length | Binary and some ASCII protocols | Corrupted length field |
| Fixed-length | Every message has the same size | Legacy devices | Loss of synchronization after dropped bytes |
| Timeout-delimited | Silence for a defined time ends the frame | Modbus RTU style framing | Sensitive to timing jitter |

#### 3.2 Validation Layers

1. **Transport:** length limits, terminator present, timeout supervision.
2. **Integrity:** checksum, LRC, or CRC verification.
3. **Syntax:** expected field count, expected prefix, allowed characters.
4. **Semantics:** numeric range, enumerations (`ST`/`US`), unit codes.
5. **Plausibility:** rate of change, cross-checks against other signals.

---

### 4. Parsing Techniques

#### 4.1 Fixed-Position Parsing

If a device always sends fixed-width fields, `MID` extracts them directly. For a telegram `A0012B0450` (field 1 is 5 chars, field 2 is 5 chars):

```pascal
sField1 := MID(sRx, 5, 1);   // 5 chars starting at position 1
sField2 := MID(sRx, 5, 6);   // 5 chars starting at position 6
```

Check `LEN(sRx)` first. Fixed-position parsing breaks as soon as a device firmware update changes field widths.

#### 4.2 Delimiter-Based Tokenizing

The following function block splits a string at a single-character delimiter. It preserves empty fields (so `a,,c` has three fields) and reports truncation if more than 8 fields are present.

**Example**

```pascal
FUNCTION_BLOCK FB_Split
VAR_INPUT
    bExecute : BOOL;                 // drive with a one-scan pulse
    sIn      : STRING(120);
    sDelim   : STRING(1) := ',';
END_VAR
VAR_OUTPUT
    bDone      : BOOL;               // TRUE for the scan in which splitting finished
    aField     : ARRAY[1..8] OF STRING(32);
    iCount     : INT;
    bTruncated : BOOL;               // more than 8 fields were present
END_VAR
VAR
    sRest : STRING(120);
    iPos  : INT;
    iRest : INT;
    i     : INT;
END_VAR

bDone := FALSE;
IF NOT bExecute THEN
    RETURN;
END_IF

FOR i := 1 TO 8 DO
    aField[i] := '';
END_FOR
iCount := 0;
iPos := 0;
bTruncated := FALSE;
sRest := sIn;

IF LEN(sIn) > 0 THEN
    WHILE iCount < 8 DO
        iCount := iCount + 1;
        iPos := FIND(sRest, sDelim);
        IF iPos = 0 THEN
            aField[iCount] := sRest;     // last field
            EXIT;
        END_IF
        IF iPos > 1 THEN
            aField[iCount] := LEFT(sRest, iPos - 1);
        END_IF
        iRest := LEN(sRest) - iPos;
        IF iRest > 0 THEN
            sRest := RIGHT(sRest, iRest);
        ELSE
            sRest := '';
        END_IF
    END_WHILE
    bTruncated := (iCount = 8) AND (iPos <> 0);
END_IF

bDone := TRUE;
```

**Output** for `sIn := 'ST,GS,+00123.45,kg'`:

| Index | Value |
| --- | --- |
| `aField[1]` | `'ST'` |
| `aField[2]` | `'GS'` |
| `aField[3]` | `'+00123.45'` |
| `aField[4]` | `'kg'` |
| `iCount` | `4` |

**Key Points**

- Each field is copied into a `STRING(32)`. Longer fields are truncated silently, so size the array elements for the longest legal field.
- The function block has no internal edge detector. This avoids a classic pitfall: an `R_TRIG` inside a function block that is only called while its input is `TRUE` never sees the input fall, so it never produces a second edge. Either call the block every scan, or (as here) drive it with a one-shot from the caller.
- A `sDelim` of length other than 1 gives implementation-dependent results. Validate it if it is configurable.

#### 4.3 Numeric Parsing

Manual conversion accumulates digits left to right:

$$v_{k+1} = 10\,v_k + d_{k+1}$$

Overflow must be checked during accumulation, not after. Using a wider accumulator (`LINT`) and checking against the target range after each digit is simple and safe.

**Trimming helper.** Instruments often pad numbers with spaces.

```pascal
FUNCTION F_Trim : STRING(80)
VAR_INPUT
    sIn : STRING(80);
END_VAR
VAR
    iStart : INT;
    iEnd   : INT;
    bGo    : BOOL;
END_VAR

iStart := 1;
iEnd := LEN(sIn);

bGo := TRUE;
WHILE bGo DO
    IF iStart > iEnd THEN
        bGo := FALSE;
    ELSIF MID(sIn, 1, iStart) = ' ' THEN
        iStart := iStart + 1;
    ELSE
        bGo := FALSE;
    END_IF
END_WHILE

bGo := TRUE;
WHILE bGo DO
    IF iEnd < iStart THEN
        bGo := FALSE;
    ELSIF MID(sIn, 1, iEnd) = ' ' THEN
        iEnd := iEnd - 1;
    ELSE
        bGo := FALSE;
    END_IF
END_WHILE

IF iEnd < iStart THEN
    F_Trim := '';
ELSE
    F_Trim := MID(sIn, iEnd - iStart + 1, iStart);
END_IF
```

The conditions are nested on purpose so that `MID` is never evaluated with an out-of-range position. To also trim tabs and line terminators, extend the comparisons with `'$T'`, `'$R'`, and `'$L'`.

**Validated integer parser.** It uses only standard functions (`FIND` against a digit table) so no character-code access is needed.

```pascal
FUNCTION F_StrToDint : BOOL          // TRUE = valid number
VAR_INPUT
    sIn : STRING(80);
END_VAR
VAR_OUTPUT
    diValue : DINT;
END_VAR
VAR
    iLen : INT;
    iPos : INT;
    iDig : INT;
    bNeg : BOOL;
    bAny : BOOL;
    lAcc : LINT;
    sCh  : STRING(1);
END_VAR

F_StrToDint := FALSE;
diValue := 0;
iLen := LEN(sIn);
iPos := 1;
lAcc := 0;
bNeg := FALSE;
bAny := FALSE;

IF iLen = 0 THEN
    RETURN;
END_IF

sCh := MID(sIn, 1, 1);
IF sCh = '-' THEN
    bNeg := TRUE;
    iPos := 2;
ELSIF sCh = '+' THEN
    iPos := 2;
END_IF

WHILE iPos <= iLen DO
    sCh := MID(sIn, 1, iPos);
    iDig := FIND('0123456789', sCh) - 1;   // -1 if not a digit
    IF iDig < 0 THEN
        RETURN;                            // invalid character
    END_IF
    lAcc := lAcc * 10 + INT_TO_LINT(iDig);
    IF lAcc > 2147483648 THEN
        RETURN;                            // out of DINT range
    END_IF
    bAny := TRUE;
    iPos := iPos + 1;
END_WHILE

IF NOT bAny THEN
    RETURN;                                // sign only
END_IF
IF bNeg THEN
    lAcc := -lAcc;
END_IF
IF (lAcc < -2147483648) OR (lAcc > 2147483647) THEN
    RETURN;
END_IF

diValue := LINT_TO_DINT(lAcc);
F_StrToDint := TRUE;
```

**Test vectors** (expected behavior of `F_StrToDint`):

| Input | Valid | Value |
| --- | --- | --- |
| `'0'` | TRUE | 0 |
| `'+12'` | TRUE | 12 |
| `'-2147483648'` | TRUE | -2147483648 |
| `'2147483647'` | TRUE | 2147483647 |
| `'2147483648'` | FALSE | 0 |
| `''` | FALSE | 0 |
| `'-'` | FALSE | 0 |
| `'12a'` | FALSE | 0 |
| `' 12'` | FALSE | 0 (trim first with `F_Trim`) |

**Decimal parser.** Real values are parsed as a scaled integer, then divided by a power of ten. This avoids repeated floating-point multiplication error.

$$x = \frac{N}{10^{p}}$$

where $N$ is the integer formed by all digits (with sign) and $p$ is the number of digits after the decimal point.

```pascal
FUNCTION F_StrToLreal : BOOL         // TRUE = valid number
VAR_INPUT
    sIn : STRING(32);
END_VAR
VAR_OUTPUT
    lrValue : LREAL;
END_VAR
VAR
    iDot    : INT;
    iFrac   : INT;
    i       : INT;
    diRaw   : DINT;
    bOk     : BOOL;
    lrDiv   : LREAL;
    sDigits : STRING(32);
END_VAR

F_StrToLreal := FALSE;
lrValue := 0.0;

iDot := FIND(sIn, '.');
IF iDot = 0 THEN
    sDigits := sIn;
    iFrac := 0;
ELSE
    iFrac := LEN(sIn) - iDot;
    IF iFrac > 0 THEN
        IF FIND(RIGHT(sIn, iFrac), '.') > 0 THEN
            RETURN;                                  // second decimal point
        END_IF
        IF iDot > 1 THEN
            sDigits := CONCAT(LEFT(sIn, iDot - 1), RIGHT(sIn, iFrac));
        ELSE
            sDigits := RIGHT(sIn, iFrac);
        END_IF
    ELSE
        IF iDot > 1 THEN
            sDigits := LEFT(sIn, iDot - 1);          // '5.' is accepted as 5
        ELSE
            RETURN;                                  // lone '.'
        END_IF
    END_IF
END_IF

bOk := F_StrToDint(sIn := sDigits, diValue => diRaw);
IF NOT bOk THEN
    RETURN;
END_IF

lrDiv := 1.0;
FOR i := 1 TO iFrac DO
    lrDiv := lrDiv * 10.0;
END_FOR

lrValue := DINT_TO_LREAL(diRaw) / lrDiv;
F_StrToLreal := TRUE;
```

| Input | Valid | Value |
| --- | --- | --- |
| `'12.5'` | TRUE | 12.5 |
| `'+00123.45'` | TRUE | 123.45 |
| `'-.5'` | TRUE | -0.5 |
| `'-0.05'` | TRUE | -0.05 |
| `'1.2.3'` | FALSE | 0.0 |
| `'1e5'` | FALSE | 0.0 (exponents are not supported) |

**Key Points**

- European instruments may send a decimal comma (`12,34`). Normalize with a replace helper (see Section 5.6) **before** tokenizing on commas, or configure the instrument to use a different field delimiter.
- This parser limits the digit count to what fits in a `DINT`. For wider ranges, accumulate into `LINT` or split into integer and fraction parts.

**Hexadecimal digit helper** for protocols that encode bytes as two ASCII hex characters:

```pascal
FUNCTION F_HexCharVal : INT          // 0..15, or -1 if invalid
VAR_INPUT
    sCh : STRING(1);
END_VAR
VAR
    iPos : INT;
END_VAR

F_HexCharVal := -1;
IF LEN(sCh) <> 1 THEN
    RETURN;
END_IF
iPos := FIND('0123456789ABCDEF', sCh);
IF iPos > 0 THEN
    F_HexCharVal := iPos - 1;
    RETURN;
END_IF
iPos := FIND('abcdef', sCh);
IF iPos > 0 THEN
    F_HexCharVal := iPos + 9;
END_IF
```

A byte from two hex characters is then $b = 16\,h_{hi} + h_{lo}$.

#### 4.4 State-Machine Parsing

When the input arrives one character at a time, or when the parse must be spread over several scans, an explicit state machine is more robust than nested string searches. The following diagram shows a decimal-number recognizer.

```mermaid
stateDiagram-v2
    [*] --> Start
    Start --> Sign: plus or minus
    Start --> IntPart: digit
    Start --> Error: any other character
    Sign --> IntPart: digit
    Sign --> Error: any other character
    IntPart --> IntPart: digit
    IntPart --> FracPart: decimal point
    IntPart --> Done: end of text
    IntPart --> Error: any other character
    FracPart --> FracPart: digit
    FracPart --> Done: end of text
    FracPart --> Error: any other character
    Done --> [*]
    Error --> [*]
```

A skeleton implementation using an enumerated state and a per-scan character budget:

```pascal
TYPE E_NumState : (Start, Sign, IntPart, FracPart, Done, Error); END_TYPE

// inside a function block with persistent state: eState, iPos, iLen, sText
iBudget := 0;
WHILE (eState <> E_NumState.Done) AND (eState <> E_NumState.Error)
      AND (iBudget < C_MAX_CHARS_PER_SCAN) DO
    iBudget := iBudget + 1;
    // classify character at iPos, update eState, accumulate digits
    // ...
    iPos := iPos + 1;
END_WHILE
```

The budget caps the work per scan and keeps the cycle time stable even for long inputs.

#### 4.5 Checksums and Integrity

For a byte sequence $b_1 \dots b_n$, an **XOR checksum** (used by NMEA-style sentences and many serial instruments) is:

$$C = b_1 \oplus b_2 \oplus \cdots \oplus b_n$$

A **two's-complement LRC** (used by Modbus ASCII) over the decoded data bytes is:

$$LRC = \left(256 - \left(\sum_{i=1}^{n} b_i \bmod 256\right)\right) \bmod 256$$

The receiver recomputes the value and compares it with the transmitted one. CRC-16 and CRC-32 are normally computed over byte arrays with a library function or a lookup table, not over strings.

**Example**: an XOR-checksummed ASCII frame of the form `$` + body + `*` + two hex digits.

```pascal
FUNCTION F_XorChecksum : BYTE
VAR_INPUT
    sIn : STRING(120);
END_VAR
VAR
    pBuf  : POINTER TO BYTE;
    i     : INT;
    iLen  : INT;
    byAcc : BYTE;
END_VAR

byAcc := 0;
iLen := LEN(sIn);
pBuf := ADR(sIn);
FOR i := 0 TO iLen - 1 DO
    byAcc := byAcc XOR pBuf[i];       // indexed pointer access: runtime-dependent
END_FOR
F_XorChecksum := byAcc;
```

```pascal
FUNCTION F_ByteToHex : STRING(2)
VAR_INPUT
    byValue : BYTE;
END_VAR
VAR
    iHi : INT;
    iLo : INT;
END_VAR

iHi := BYTE_TO_INT(SHR(byValue, 4));
iLo := BYTE_TO_INT(byValue AND 16#0F);
F_ByteToHex := CONCAT(MID('0123456789ABCDEF', 1, iHi + 1),
                      MID('0123456789ABCDEF', 1, iLo + 1));
```

```pascal
FUNCTION F_ValidFrame : BOOL         // validates '$' body '*' HH
VAR_INPUT
    sIn : STRING(120);
END_VAR
VAR
    iStar : INT;
    sBody : STRING(120);
    sHex  : STRING(2);
END_VAR

F_ValidFrame := FALSE;
IF LEFT(sIn, 1) <> '$$' THEN
    RETURN;                           // '$$' is a single literal dollar sign
END_IF
iStar := FIND(sIn, '*');
IF iStar < 3 THEN
    RETURN;                           // '*' missing or body empty
END_IF
IF LEN(sIn) < iStar + 2 THEN
    RETURN;                           // checksum digits missing
END_IF
sBody := MID(sIn, iStar - 2, 2);      // characters between '$' and '*'
sHex  := MID(sIn, 2, iStar + 1);
F_ValidFrame := (F_ByteToHex(F_XorChecksum(sBody)) = sHex);
```

**Output**: for the body `AB`, $0x41 \oplus 0x42 = 0x03$.

| Input literal | Result |
| --- | --- |
| `'$$AB*03'` | TRUE |
| `'$$AB*04'` | FALSE |
| `'AB*03'` | FALSE (no leading dollar sign) |
| `'$$*00'` | FALSE (empty body) |

The comparison is case-sensitive. If a device may send lowercase hex digits, normalize the received digits first.

Pointer indexing (`pBuf[i]`) and `ADR` are CODESYS/TwinCAT-style features. On Siemens, use character indexing or `Strg_TO_Chars`. On Logix, use the `DATA` array. Behavior varies by platform.

#### 4.6 Assembling Lines from a Stream

Serial and TCP receive blocks deliver data in arbitrary chunks. A message can arrive in several pieces, or several messages can arrive in one chunk. The line assembler below buffers incoming text, extracts one CR+LF-terminated line per scan, and protects against overflow and stalled partial lines.

```pascal
FUNCTION_BLOCK FB_LineAssembler
VAR_INPUT
    bNewData : BOOL;                  // TRUE while sChunk holds new data
    sChunk   : STRING(80);
    bReset   : BOOL;
    tTimeout : TIME := T#2S;          // discard a partial line after this time
END_VAR
VAR_OUTPUT
    bLineReady : BOOL;                // one-scan pulse
    sLine      : STRING(120);         // line without terminator
    bOverflow  : BOOL;                // one-scan pulse
    bTimeout   : BOOL;                // one-scan pulse
END_VAR
VAR
    sBuf  : STRING(240);
    rtNew : R_TRIG;
    fbTmo : TON;
    iPos  : INT;
    iRest : INT;
END_VAR

bLineReady := FALSE;
bOverflow  := FALSE;
bTimeout   := FALSE;

rtNew(CLK := bNewData);

IF bReset THEN
    sBuf := '';
END_IF

IF rtNew.Q THEN
    IF LEN(sBuf) + LEN(sChunk) > 240 THEN
        sBuf := '';                   // resynchronize: drop everything
        bOverflow := TRUE;
    ELSE
        sBuf := CONCAT(sBuf, sChunk);
    END_IF
END_IF

iPos := FIND(sBuf, '$R$N');
IF iPos > 0 THEN
    IF iPos - 1 > 120 THEN
        sLine := '';
        bOverflow := TRUE;            // line longer than output capacity
    ELSE
        IF iPos > 1 THEN
            sLine := LEFT(sBuf, iPos - 1);
        ELSE
            sLine := '';
        END_IF
        bLineReady := TRUE;
    END_IF
    iRest := LEN(sBuf) - iPos - 1;    // characters after the 2-char terminator
    IF iRest > 0 THEN
        sBuf := RIGHT(sBuf, iRest);
    ELSE
        sBuf := '';
    END_IF
END_IF

fbTmo(IN := (LEN(sBuf) > 0) AND NOT rtNew.Q, PT := tTimeout);
IF fbTmo.Q THEN
    sBuf := '';
    bTimeout := TRUE;
END_IF
```

If several complete lines are in the buffer, one line is released per scan. Call the block every scan.

**Key Points**

- Always bound the buffer and always have a timeout. Without both, a missing terminator causes either unbounded growth or a permanently stuck partial message.
- `bNewData` must come from a receive block that reports exactly one valid chunk per event. Chunks containing `00h` bytes cannot be carried in a null-terminated `STRING`.

---

### 5. Formatting Techniques

#### 5.1 Built-In Conversions and Their Limits

`INT_TO_STRING` and `DINT_TO_STRING` give a minimal decimal representation (`-5`, `42`) with no padding. `REAL_TO_STRING` and `LREAL_TO_STRING` are convenient but their output format (number of digits, exponent notation, rounding) is platform-defined and can change between library versions [Unverified for specific versions]. A `REAL` carries about 7 significant decimal digits, so very large or very precise values can print with surprising digits. For logs and message formats that downstream software parses, prefer the deterministic scaled-integer approach below.

Many platforms offer formatted conversion in libraries (for example, `VAL_STRG` on Siemens, `RTOS` on Logix, `FB_FormatString` and `*_TO_FMTSTR` functions in Beckhoff Tc2_Utilities). These are convenient but not portable. Check the exact parameters in your vendor documentation.

#### 5.2 Padding and Fixed-Point Output

```pascal
FUNCTION F_PadLeft : STRING(32)
VAR_INPUT
    sIn    : STRING(32);
    iWidth : INT;
    sPad   : STRING(1);
END_VAR
VAR
    sOut    : STRING(32);
    iTarget : INT;
END_VAR

IF LEN(sPad) <> 1 THEN
    F_PadLeft := sIn;                  // an empty pad would loop forever
    RETURN;
END_IF
sOut := sIn;
iTarget := MIN(iWidth, 32);
WHILE LEN(sOut) < iTarget DO
    sOut := CONCAT(sPad, sOut);
END_WHILE
F_PadLeft := sOut;
```

```pascal
FUNCTION F_FmtZeroPad : STRING(32)     // 7 -> '0007', -7 -> '-007' (width 4)
VAR_INPUT
    diValue : DINT;
    iWidth  : INT;
END_VAR
VAR
    sNum  : STRING(16);
    sSign : STRING(1);
END_VAR

IF diValue < 0 THEN
    sSign := '-';
    sNum := LINT_TO_STRING(ABS(DINT_TO_LINT(diValue)));
ELSE
    sSign := '';
    sNum := DINT_TO_STRING(diValue);
END_IF
F_FmtZeroPad := CONCAT(sSign, F_PadLeft(sIn := sNum, iWidth := iWidth - LEN(sSign), sPad := '0'));
```

**Fixed-point formatting from a scaled integer.** If a temperature is stored as tenths of a degree (`diScaled = 234` means 23.4), the text is produced by inserting a decimal point with `INSERT`. No floating-point rounding is involved.

```pascal
FUNCTION F_FmtFixed : STRING(32)
VAR_INPUT
    diScaled  : DINT;
    iDecimals : INT;                   // 0..9
END_VAR
VAR
    sDigits : STRING(24);
    sSign   : STRING(1);
    lAbs    : LINT;
END_VAR

lAbs := ABS(DINT_TO_LINT(diScaled));   // LINT avoids ABS overflow at DINT minimum
IF diScaled < 0 THEN
    sSign := '-';
ELSE
    sSign := '';
END_IF

sDigits := LINT_TO_STRING(lAbs);
IF iDecimals > 0 THEN
    IF LEN(sDigits) <= iDecimals THEN
        sDigits := F_PadLeft(sIn := sDigits, iWidth := iDecimals + 1, sPad := '0');
    END_IF
    sDigits := INSERT(sDigits, '.', LEN(sDigits) - iDecimals);
END_IF
F_FmtFixed := CONCAT(sSign, sDigits);
```

**Output**:

| Call | Result |
| --- | --- |
| `F_FmtFixed(12345, 2)` | `'123.45'` |
| `F_FmtFixed(5, 2)` | `'0.05'` |
| `F_FmtFixed(-5, 2)` | `'-0.05'` |
| `F_FmtFixed(42, 0)` | `'42'` |
| `F_FmtZeroPad(7, 4)` | `'0007'` |

To convert a `REAL` process value to this form, scale and round first: $N = \operatorname{round}(x \cdot 10^{p})$. Check that $|x \cdot 10^{p}|$ fits in a `DINT`.

#### 5.3 Hexadecimal and Binary Output

The `F_ByteToHex` function in Section 4.5 formats one byte as two uppercase hex digits. Multi-byte values are formatted by calling it on each byte in the wire order the receiver expects (big-endian or little-endian). Many protocols require uppercase hex. Confirm against the device specification.

#### 5.4 Timestamps

Use fixed-width ISO 8601 style timestamps for logs, since they sort lexicographically.

```pascal
FUNCTION F_FmtIsoTimestamp : STRING(24)
VAR_INPUT
    iYear  : INT;
    iMonth : INT;
    iDay   : INT;
    iHour  : INT;
    iMin   : INT;
    iSec   : INT;
END_VAR
VAR
    sOut : STRING(24);
END_VAR

sOut := F_FmtZeroPad(iYear, 4);
sOut := CONCAT(sOut, '-');
sOut := CONCAT(sOut, F_FmtZeroPad(iMonth, 2));
sOut := CONCAT(sOut, '-');
sOut := CONCAT(sOut, F_FmtZeroPad(iDay, 2));
sOut := CONCAT(sOut, 'T');
sOut := CONCAT(sOut, F_FmtZeroPad(iHour, 2));
sOut := CONCAT(sOut, ':');
sOut := CONCAT(sOut, F_FmtZeroPad(iMin, 2));
sOut := CONCAT(sOut, ':');
sOut := CONCAT(sOut, F_FmtZeroPad(iSec, 2));
F_FmtIsoTimestamp := sOut;
```

For the input 2026, 11, 8, 14, 30, 5, the result is `'2026-11-08T14:30:05'`. The integer fields typically come from the platform's system-time function block (structure and function names vary).

#### 5.5 Composing Messages

**Example**: a CSV log line and an HMI alarm text.

```pascal
FUNCTION F_BuildLogLine : STRING(120)
VAR_INPUT
    sTimestamp : STRING(24);
    diTempX10  : DINT;                 // temperature in 0.1 degC
    diSpeed    : DINT;                 // rpm
    bRun       : BOOL;
END_VAR
VAR
    sOut : STRING(120);
END_VAR

sOut := sTimestamp;
sOut := CONCAT(sOut, ',');
sOut := CONCAT(sOut, F_FmtFixed(diTempX10, 1));
sOut := CONCAT(sOut, ',');
sOut := CONCAT(sOut, DINT_TO_STRING(diSpeed));
sOut := CONCAT(sOut, ',');
IF bRun THEN
    sOut := CONCAT(sOut, '1');
ELSE
    sOut := CONCAT(sOut, '0');
END_IF
sOut := CONCAT(sOut, '$R$N');
F_BuildLogLine := sOut;
```

**Output** for `('2026-11-08T14:30:05', 234, 1450, TRUE)`:



```
2026-11-08T14:30:05,23.4,1450,1
```

followed by a CR+LF terminator.

```pascal
// Alarm text: 'Tank 3 level high: 87.5 \%'
sAlarm := CONCAT('Tank ', DINT_TO_STRING(diTankNo));
sAlarm := CONCAT(sAlarm, ' level high: ');
sAlarm := CONCAT(sAlarm, F_FmtFixed(diLevelX10, 1));
sAlarm := CONCAT(sAlarm, ' \%');
```

Build messages with a bounded number of concatenations and check the destination capacity. If the worst-case message is longer than the destination string, the tail is cut off silently.

#### 5.6 Search-and-Replace and Templates

```pascal
FUNCTION F_ReplaceAll : STRING(120)
VAR_INPUT
    sIn   : STRING(120);
    sFind : STRING(16);
    sRepl : STRING(16);
END_VAR
VAR
    sHead  : STRING(120);
    sTail  : STRING(120);
    iPos   : INT;
    iRest  : INT;
    iGuard : INT;
END_VAR

IF LEN(sFind) = 0 THEN
    F_ReplaceAll := sIn;               // nothing to search for
    RETURN;
END_IF

sTail := sIn;
sHead := '';

FOR iGuard := 1 TO 50 DO               // bounded: at most 50 replacements
    iPos := FIND(sTail, sFind);
    IF iPos = 0 THEN
        EXIT;
    END_IF
    IF iPos > 1 THEN
        sHead := CONCAT(sHead, LEFT(sTail, iPos - 1));
    END_IF
    sHead := CONCAT(sHead, sRepl);
    iRest := LEN(sTail) - iPos - LEN(sFind) + 1;
    IF iRest > 0 THEN
        sTail := RIGHT(sTail, iRest);
    ELSE
        sTail := '';
    END_IF
END_FOR

F_ReplaceAll := CONCAT(sHead, sTail);
```

Because the search always continues in the remaining tail, a replacement that contains the search text cannot cause an endless loop.

| Call | Result |
| --- | --- |
| `F_ReplaceAll('12,34', ',', '.')` | `'12.34'` |
| `F_ReplaceAll('Tank {N} high', '{N}', '3')` | `'Tank 3 high'` |

---

### 6. Complete Worked Example: Weighing Indicator Telegram

**Requirement.** A weighing indicator sends one line per measurement over a serial or TCP link:



```
ST,GS,+00123.45,kg
```

- Field 1: `ST` (stable) or `US` (unstable)
- Field 2: mode (`GS` gross, `NT` net)
- Field 3: signed decimal weight, possibly space-padded
- Field 4: unit (`kg` or `g`)

The PLC must publish the weight only if the frame is syntactically valid and the unit is known.

```pascal
FUNCTION_BLOCK FB_ScaleParser
VAR_INPUT
    bExecute  : BOOL;                  // TRUE when sTelegram holds a new line
    sTelegram : STRING(120);
END_VAR
VAR_OUTPUT
    bDone    : BOOL;                   // one-scan pulse: parse finished OK
    bError   : BOOL;                   // one-scan pulse: parse failed
    eError   : INT;                    // 0 none, 1 field count, 2 status, 3 weight, 4 unit
    bStable  : BOOL;
    bNet     : BOOL;
    lrWeight : LREAL;
    sUnit    : STRING(8);
END_VAR
VAR
    rtExec  : R_TRIG;
    fbSplit : FB_Split;
    bOk     : BOOL;
    sW      : STRING(32);
    sU      : STRING(8);
END_VAR

rtExec(CLK := bExecute);
fbSplit(bExecute := rtExec.Q, sIn := sTelegram, sDelim := ',');   // called every scan

bDone  := FALSE;
bError := FALSE;

IF fbSplit.bDone THEN
    eError := 0;
    IF fbSplit.iCount <> 4 THEN
        eError := 1;
    ELSIF (fbSplit.aField[1] <> 'ST') AND (fbSplit.aField[1] <> 'US') THEN
        eError := 2;
    ELSE
        sW := F_Trim(fbSplit.aField[3]);
        bOk := F_StrToLreal(sIn := sW, lrValue => lrWeight);
        IF NOT bOk THEN
            eError := 3;
        ELSE
            sU := F_Trim(fbSplit.aField[4]);
            IF (sU <> 'kg') AND (sU <> 'g') THEN
                eError := 4;
            ELSE
                sUnit   := sU;
                bStable := (fbSplit.aField[1] = 'ST');
                bNet    := (fbSplit.aField[2] = 'NT');
            END_IF
        END_IF
    END_IF
    bDone  := (eError = 0);
    bError := (eError <> 0);
END_IF
```

**Output**:

| Input telegram | `eError` | `bStable` | `lrWeight` | `sUnit` |
| --- | --- | --- | --- | --- |
| `ST,GS,+00123.45,kg` | 0 | TRUE | 123.45 | `kg` |
| `US,NT, 12.50,g` | 0 | FALSE | 12.5 | `g` |
| `ST,GS,+00123.45` | 1 | unchanged | unchanged | unchanged |
| `XX,GS,+00123.45,kg` | 2 | unchanged | unchanged | unchanged |
| `ST,GS,12.3.4,kg` | 3 | unchanged | 0.0 | unchanged |
| `ST,GS,+00123.45,lb` | 4 | unchanged | 123.45 | unchanged |

On error, `lrWeight` may already hold a parsed value (error 4 above). Consumers must use the value only when `bDone` was TRUE for that telegram, and typically latch it into a separate "accepted weight" tag.

**Typical integration**: receive block → `FB_LineAssembler` (`bLineReady`, `sLine`) → `FB_ScaleParser` (`bExecute := bLineReady`) → plausibility check (for example, weight within 0 to rated capacity) → process tags.

---

### 7. Command Parsing Example

For text commands such as `SET:SPEED=1200` from a SCADA or MES channel, ST has no `CASE` on strings, so use an `IF/ELSIF` chain after extracting the parts.

```pascal
// sCmd example: 'SET:SPEED=1200'
iColon := FIND(sCmd, ':');
iEq    := FIND(sCmd, '=');

IF (iColon > 1) AND (iEq > iColon + 1) AND (LEN(sCmd) > iEq) THEN
    sVerb  := LEFT(sCmd, iColon - 1);                     // 'SET'
    sKey   := MID(sCmd, iEq - iColon - 1, iColon + 1);    // 'SPEED'
    sValue := RIGHT(sCmd, LEN(sCmd) - iEq);               // '1200'

    IF sVerb = 'SET' THEN
        IF sKey = 'SPEED' THEN
            bOk := F_StrToDint(sIn := sValue, diValue => diNew);
            IF bOk AND (diNew >= 0) AND (diNew <= 3000) THEN
                diSpeedSetpoint := diNew;
                eReply := 0;                              // accepted
            ELSE
                eReply := 2;                              // bad value or out of range
            END_IF
        ELSE
            eReply := 3;                                  // unknown key
        END_IF
    ELSE
        eReply := 4;                                      // unknown verb
    END_IF
ELSE
    eReply := 1;                                          // malformed command
END_IF
```

Each branch ends in an explicit reply code, and a setpoint is changed only after both syntax and range checks pass.

---

### 8. Platform-Specific Notes

**Siemens S7-1200/1500 (SCL).** Functions use named formal parameters, and statements end with semicolons. The `STRING` header holds the maximum and actual length.

```pascal
#iPos := FIND(IN1 := #sRx, IN2 := ',');
IF #iPos > 1 THEN
    #sA := LEFT(IN := #sRx, L := #iPos - 1);
    #sB := RIGHT(IN := #sRx, L := LEN(#sRx) - #iPos);
END_IF;
```

Typical platform conversion functions include `VAL_STRG`, `STRG_VAL`, `S_CONV`, `Strg_TO_Chars`, `Chars_TO_Strg`, `ATH`, and `HTA`. Their parameter lists and format codes depend on the CPU family and TIA Portal version, so consult the instruction help.

**Rockwell Logix 5000 (Studio 5000).** String instructions are instruction-style with an explicit destination operand and are available in Structured Text, Ladder, and Function Block.

```pascal
// Illustrative only. Operand order [Unverified]: confirm against the
// Logix 5000 General Instructions Reference for your firmware.
FIND(sRx, ',', 1, iPos);
IF iPos > 1 THEN
    MID(sRx, iPos - 1, 1, sField1);
END_IF;
```

Use `COP` between a `STRING` and a `SINT` array when byte-level access is required. After writing characters directly into `DATA`, set `LEN` to match.

**CODESYS and TwinCAT.** Both follow the IEC function style used throughout this document. Pointer access (`ADR`, `POINTER TO BYTE`) provides byte-level access for checksums and fast scanning. TwinCAT additionally provides the Tc2_Utilities library with formatting helpers. Verify library names and signatures for your installed version.

---

### 9. Performance, Memory, and Determinism

- String operations cost time proportional to the string length. A character-by-character loop using `MID` may cost more than proportionally if the runtime scans from the start for each call [Inference]. Measure on the target hardware.
- As a design heuristic, keep the total string-processing time well below the task cycle time, for example:

$$T_{parse} \le 0.1 \cdot T_{cycle}$$

- Run parsing and formatting only when triggered: on a received line, a command, or a log timer. Never rebuild large messages every scan.
- Split heavy work across scans with a character budget (Section 4.4), or move it to a lower-priority task.
- Avoid string work in fast motion or interrupt-like tasks. Keep those tasks on numeric data only.
- Declare strings with the smallest capacity that covers the worst case. Large string arrays consume controller memory quickly (for example, 100 entries of `STRING(255)` is about 25 KB on a null-terminated platform).
- Avoid `STRING` return values in functions called many times per scan. Each call copies the full declared capacity on some platforms [Inference].

---

### 10. Robustness and Security

- **Bound everything.** Every loop needs a maximum iteration count, and every buffer needs a maximum size. An unexpected input must not be able to trigger a watchdog fault.
- **Reject, don't guess.** If any validation layer fails, discard the frame, count the error, and keep the last good values flagged as stale. Do not partially apply a message.
- **Range-check before use.** A syntactically valid number such as `99999` can still be physically implausible.
- **Treat network text as untrusted.** Strings arriving over OPC UA, MQTT, HTTP, or file transfer should be limited by length, character set, and allowed command list before they affect outputs or recipes.
- **Escape on output.** When text values are written into CSV or other delimited formats, a field that contains the delimiter or CR/LF can corrupt the record structure. Replace or reject such characters.
- **Keep safety functions independent of string parsing.** Text-based inputs are normally handled in the standard (non-safety) program, and safety functions should not depend on them as their sole input.
- **Plan for locale.** Decimal comma vs. decimal point, 12-hour vs. 24-hour times, and non-ASCII characters in device names are common causes of field failures.

---

### 11. Testing and Troubleshooting

Build a table of test vectors for every parser: valid cases, boundary values, empty strings, maximum-length strings, wrong delimiters, missing terminators, doubled delimiters, non-ASCII characters, and lowercase/uppercase variations. Run them in simulation or from a test routine before connecting the real device. Log the **raw rejected frame** (bounded in length) in a diagnostic string so that field failures can be diagnosed.

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Parsed value always `0` | `STRING_TO_*` used on invalid or padded text | Trim, then use a validated parser |
| Text ends abruptly | Destination `STRING` too small (silent truncation) | Size destinations for worst case; compare `LEN` before assignment |
| Off-by-one field contents | Mixing 0-based and 1-based indexing | Use 1-based `MID/FIND` consistently; document platform char indexing |
| Parser works once, never again | Edge detector inside a conditionally called block | Call the block every scan or drive it with a one-shot |
| Cycle time spikes or watchdog fault | Unbounded or long string loop | Add loop limits and a per-scan character budget |
| Frames never complete | Terminator mismatch (`$R$N` vs `$L` vs `$R`) | Capture raw bytes and confirm terminator; configure device |
| Checksum always fails | Wrong range covered, or hex case mismatch | Confirm exactly which bytes are included; normalize hex case |
| Intermittent garbage characters | Binary data in a null-terminated string | Handle as byte array with length |
| `0` in output for negative numbers | Using unsigned types or unsigned conversion | Use signed types; parse the sign explicitly |
| Infinite loop in padding or replace | Empty pad or search string | Validate `LEN` of helper arguments before looping |
| Wrong decimal value from a device | Locale decimal comma | Normalize with a replace helper or configure the device |

Useful debugging aids: watch the string together with its `LEN`, display control characters as hex (use `F_ByteToHex` per byte), and store the last N rejected frames in a small ring buffer.

---

**Conclusion**

Reliable string handling in a PLC combines a small set of IEC primitives (`LEN`, `LEFT`, `RIGHT`, `MID`, `CONCAT`, `INSERT`, `DELETE`, `REPLACE`, `FIND`) with disciplined engineering: frame assembly with bounds and timeouts, layered validation, validated numeric conversion that reports failure, deterministic scaled-integer formatting, and bounded, event-driven execution. Platform differences in storage layout, character access, and conversion libraries mean that the structure of the solution is portable while the low-level calls must be adapted and verified for each target.

**Related Topics**

- Serial communication and ASCII protocol framing (Modbus ASCII, custom request/response protocols)
- TCP/UDP socket communication and stream reassembly
- Byte arrays, pointers, and typecasting for binary protocols
- CRC calculation (CRC-16, CRC-32) and lookup-table implementations
- JSON and XML handling on PLC platforms
- Data logging to CSV files, databases, and historians
- Barcode, RFID, and vision-system integration
- HMI text lists, dynamic alarm messages, and multilingual text
- Unicode, `WSTRING`, and UTF-8 handling
- Date and time handling and time zones
- User-defined data types and structured message definitions
- Unit testing and simulation of PLC function blocks
- Error handling, diagnostics, and communication watchdogs