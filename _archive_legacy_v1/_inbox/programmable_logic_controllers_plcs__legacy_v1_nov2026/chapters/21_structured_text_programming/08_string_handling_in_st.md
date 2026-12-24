## String Handling


In IEC 61131-3 Structured Text (ST), a **string** is a sequence of characters used for text. Strings hold equipment names, operator messages, alarm descriptions, recipe names, barcode and RFID data, serial and TCP/IP telegrams, log lines, and file or timestamp text. The standard defines two string types:

- `STRING` holds single-byte characters.
- `WSTRING` holds wide (multi-byte) characters.

It also defines a set of **standard string functions** (`LEN`, `LEFT`, `RIGHT`, `MID`, `CONCAT`, `INSERT`, `DELETE`, `REPLACE`, `FIND`) and string comparisons.

Strings in a PLC differ from strings in desktop languages in four ways:

- Every string variable has a **fixed maximum length** set at declaration. It does not grow dynamically.
- Operations copy characters, so they cost scan time in proportion to string length.
- Text results are often cut off silently when they exceed the destination size.
- Many details depend on the platform: default lengths, character encoding, formatting of converted numbers, and parameter names of the string functions.

### Purpose and Role

Typical PLC uses of strings include:

- Operator and alarm messages shown on an HMI, built from codes and process values.
- Parsing incoming text such as `KEY=VALUE` lines, comma-separated records, and barcode content.
- Building outgoing text: ASCII protocol commands, log entries, CSV lines, report headers.
- Equipment, recipe, product, and user names stored in structures.
- Serial or Ethernet telegrams with start and end characters and checksums.
- Formatting numbers and timestamps for display or logging.

### String Data Types

#### Declaration Syntax

```iecst
<name> : STRING[(<max_length>)] [:= '<initial text>'];
<name> : WSTRING[(<max_length>)] [:= "<initial text>"];
```

The maximum length is given in parentheses in CODESYS and IEC-style notation (`STRING(40)`) and in square brackets on some platforms (`STRING[40]`, as in Siemens SCL). Many CODESYS-based IDEs accept both forms. Omitting the length selects a platform default.

| Platform | Default `STRING` max length | Maximum configurable length |
| --- | --- | --- |
| IEC 61131-3 | Implementation-defined | Implementation-defined |
| CODESYS and CODESYS-based runtimes | 80 characters | Large (limited by memory and runtime) |
| Siemens S7-1200/1500 | 254 characters | 254 characters |
| Rockwell Logix | 82 characters (tag `STRING` type) | Custom string types can define other sizes |

[Inference] These defaults are typical for current versions. Verify them for your firmware and IDE.

**Example**

```iecst
VAR
    sTag      : STRING(20)  := 'TT-101';            (* single-byte text *)
    sMsg      : STRING(80);                         (* default value: empty string *)
    sEmpty    : STRING(10)  := '';
    wsLabel   : WSTRING(20) := "Pump station";      (* wide characters, double quotes *)
    sQuote    : STRING(30)  := 'Operator$'s note';  (* $' is an escaped single quote *)
    sTwoLines : STRING(40)  := 'Line 1$R$NLine 2';  (* carriage return + newline *)
    sDollar   : STRING(10)  := 'A$$B';              (* holds the text A$B *)
END_VAR
```

#### Literals and Escape Sequences

A `STRING` literal is enclosed in **single quotes**. A `WSTRING` literal is enclosed in **double quotes**. The dollar sign introduces an escape sequence for characters that cannot be typed directly.

| Escape | Meaning | ASCII code (hex) |
| --- | --- | --- |
| `$$` | Dollar sign | 24 |
| `$'` | Single quote | 27 |
| `$L` or `$l` | Line feed | 0A |
| `$N` or `$n` | Newline | 0A (platform may map it to CR+LF) |
| `$P` or `$p` | Form feed (new page) | 0C |
| `$R` or `$r` | Carriage return | 0D |
| `$T` or `$t` | Tab | 09 |
| `$hh` | Character with hexadecimal code `hh` | for example `$41` gives `A` |

Common protocol terminators are written `'$R$N'` (CR+LF) or `'$0D$0A'`. For `WSTRING`, hexadecimal escapes use four digits (`$hhhh`). Whether a null character (`$00`) is accepted inside a literal depends on the platform.

#### Memory Layout and Size

Each platform stores strings differently. This affects memory use, byte-level access, and communications.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" font-family="Arial, sans-serif" font-size="12">
<rect x="0" y="0" width="700" height="300" fill="#ffffff" />
<text x="350" y="22" text-anchor="middle" font-weight="bold" font-size="14" fill="#111111">String Storage Layouts for the Text HELLO (svg_diagram)</text>
<text x="20" y="82" fill="#111111">CODESYS STRING(10)</text>
<rect x="190" y="60" width="40" height="34" fill="#dbeafe" stroke="#1d4ed8" />
<text x="210" y="82" text-anchor="middle" fill="#111111">H</text>
<rect x="230" y="60" width="40" height="34" fill="#dbeafe" stroke="#1d4ed8" />
<text x="250" y="82" text-anchor="middle" fill="#111111">E</text>
<rect x="270" y="60" width="40" height="34" fill="#dbeafe" stroke="#1d4ed8" />
<text x="290" y="82" text-anchor="middle" fill="#111111">L</text>
<rect x="310" y="60" width="40" height="34" fill="#dbeafe" stroke="#1d4ed8" />
<text x="330" y="82" text-anchor="middle" fill="#111111">L</text>
<rect x="350" y="60" width="40" height="34" fill="#dbeafe" stroke="#1d4ed8" />
<text x="370" y="82" text-anchor="middle" fill="#111111">O</text>
<rect x="390" y="60" width="40" height="34" fill="#fecaca" stroke="#b91c1c" />
<text x="410" y="82" text-anchor="middle" fill="#111111">NUL</text>
<rect x="430" y="60" width="40" height="34" fill="#f3f4f6" stroke="#555555" />
<text x="450" y="82" text-anchor="middle" fill="#111111">.</text>
<rect x="470" y="60" width="40" height="34" fill="#f3f4f6" stroke="#555555" />
<text x="490" y="82" text-anchor="middle" fill="#111111">.</text>
<rect x="510" y="60" width="40" height="34" fill="#f3f4f6" stroke="#555555" />
<text x="530" y="82" text-anchor="middle" fill="#111111">.</text>
<rect x="550" y="60" width="40" height="34" fill="#f3f4f6" stroke="#555555" />
<text x="570" y="82" text-anchor="middle" fill="#111111">.</text>
<rect x="590" y="60" width="40" height="34" fill="#f3f4f6" stroke="#555555" />
<text x="610" y="82" text-anchor="middle" fill="#111111">.</text>
<text x="20" y="162" fill="#111111">Siemens STRING[10]</text>
<rect x="190" y="140" width="40" height="34" fill="#fde68a" stroke="#b45309" />
<text x="210" y="162" text-anchor="middle" fill="#111111">max</text>
<rect x="230" y="140" width="40" height="34" fill="#fde68a" stroke="#b45309" />
<text x="250" y="162" text-anchor="middle" fill="#111111">len</text>
<rect x="270" y="140" width="40" height="34" fill="#dbeafe" stroke="#1d4ed8" />
<text x="290" y="162" text-anchor="middle" fill="#111111">H</text>
<rect x="310" y="140" width="40" height="34" fill="#dbeafe" stroke="#1d4ed8" />
<text x="330" y="162" text-anchor="middle" fill="#111111">E</text>
<rect x="350" y="140" width="40" height="34" fill="#dbeafe" stroke="#1d4ed8" />
<text x="370" y="162" text-anchor="middle" fill="#111111">L</text>
<rect x="390" y="140" width="40" height="34" fill="#dbeafe" stroke="#1d4ed8" />
<text x="410" y="162" text-anchor="middle" fill="#111111">L</text>
<rect x="430" y="140" width="40" height="34" fill="#dbeafe" stroke="#1d4ed8" />
<text x="450" y="162" text-anchor="middle" fill="#111111">O</text>
<rect x="470" y="140" width="40" height="34" fill="#f3f4f6" stroke="#555555" />
<text x="490" y="162" text-anchor="middle" fill="#111111">.</text>
<rect x="510" y="140" width="40" height="34" fill="#f3f4f6" stroke="#555555" />
<text x="530" y="162" text-anchor="middle" fill="#111111">.</text>
<rect x="550" y="140" width="40" height="34" fill="#f3f4f6" stroke="#555555" />
<text x="570" y="162" text-anchor="middle" fill="#111111">.</text>
<rect x="590" y="140" width="40" height="34" fill="#f3f4f6" stroke="#555555" />
<text x="610" y="162" text-anchor="middle" fill="#111111">.</text>
<rect x="630" y="140" width="40" height="34" fill="#f3f4f6" stroke="#555555" />
<text x="650" y="162" text-anchor="middle" fill="#111111">.</text>
<text x="20" y="232" fill="#111111">Rockwell STRING</text>
<rect x="190" y="210" width="100" height="34" fill="#fde68a" stroke="#b45309" />
<text x="240" y="232" text-anchor="middle" fill="#111111">LEN = 5 (DINT)</text>
<rect x="290" y="210" width="380" height="34" fill="#dbeafe" stroke="#1d4ed8" />
<text x="480" y="232" text-anchor="middle" fill="#111111">DATA[0..81] of SINT: H E L L O ...</text>
<text x="350" y="280" text-anchor="middle" fill="#111111">Headers, terminators, and unused bytes differ by platform; verify before byte-level access</text>
</svg>

Illustrative storage requirements, where $n$ is the declared maximum length in characters:

$$S_{CODESYS}(n) = n + 1 \ \text{bytes} \qquad S_{Siemens}(n) = n + 2 \ \text{bytes}$$

For `WSTRING` with two bytes per character, the same patterns scale by about a factor of two (CODESYS, for example, uses $2(n+1)$ bytes). A Rockwell `STRING` of the default 82 characters uses a 4-byte `LEN` plus the 82-byte `DATA` array, about 88 bytes after alignment. These figures are platform-dependent, so check your documentation.

**Key Points**

- The declared maximum length bounds every operation. Characters beyond it are lost.
- Positions in all standard string functions are **1-based**: the first character is position 1.
- CODESYS-based runtimes keep a null terminator after the text. Siemens keeps separate maximum-length and current-length bytes. Rockwell keeps a `LEN` field next to the character data.
- `STRING` is single-byte. Characters outside plain ASCII depend on the platform's code page. [Inference] `WSTRING` is typically UTF-16 or UCS-2 encoded, but verify this for your runtime.
- Choose a string size per use and avoid blanket maximum sizes, because every string consumes memory and copy time.

### Assignment, Length, and Truncation

Assigning one string to another copies its characters. If the source is longer than the destination's declared maximum, the extra characters are discarded. Some platforms truncate silently and others can raise an error, so behavior varies.

```iecst
VAR
    sLong  : STRING(30) := 'Conveyor 3 overload tripped';
    sShort : STRING(10);
    iLen   : INT;
END_VAR

sShort := sLong;        (* destination holds only the first 10 characters *)
iLen   := LEN(sShort);  (* 10 on typical platforms *)
```

**Output**

| Variable | Value |
| --- | --- |
| `sShort` | `'Conveyor 3'` |
| `iLen` | 10 |

`LEN` returns the current number of characters, not the declared maximum. An empty string has `LEN` of 0. To test for an empty string, compare it with `''` or test `LEN(s) = 0`.

### Standard String Functions

The following functions are defined by IEC 61131-3. In the table, `IN` is the input string and `L` and `P` are integers. All positions are 1-based.

| Function | Meaning | Example | Result |
| --- | --- | --- | --- |
| `LEN(IN)` | Number of characters | `LEN('PUMP-01')` | 7 |
| `LEFT(IN, L)` | The first `L` characters | `LEFT('PUMP-01', 4)` | `'PUMP'` |
| `RIGHT(IN, L)` | The last `L` characters | `RIGHT('PUMP-01', 2)` | `'01'` |
| `MID(IN, L, P)` | `L` characters starting at position `P` | `MID('PUMP-01', 2, 6)` | `'01'` |
| `CONCAT(IN1, IN2)` | Joins two strings | `CONCAT('PUMP', '-01')` | `'PUMP-01'` |
| `INSERT(IN1, IN2, P)` | Inserts `IN2` into `IN1` **after** position `P` | `INSERT('PUMP-01', '_X', 4)` | `'PUMP_X-01'` |
| `DELETE(IN, L, P)` | Removes `L` characters starting at position `P` | `DELETE('PUMP-01', 3, 5)` | `'PUMP'` |
| `REPLACE(IN1, IN2, L, P)` | Replaces `L` characters starting at `P` with `IN2` | `REPLACE('PUMP-01', 'XX', 2, 6)` | `'PUMP-XX'` |
| `FIND(IN1, IN2)` | Position of the first occurrence of `IN2` in `IN1`, or 0 if absent | `FIND('PUMP-01', '-')` | 5 |

**Example**

```iecst
VAR
    sText : STRING(40) := 'PUMP-01-RUNNING';
    sA, sB, sC, sD, sE, sF : STRING(40);
    iPos1, iPos2 : INT;
END_VAR

sA    := LEFT(sText, 4);                    (* 'PUMP'            *)
sB    := RIGHT(sText, 7);                   (* 'RUNNING'         *)
sC    := MID(sText, 2, 6);                  (* '01'              *)
sD    := INSERT(sText, '_X', 4);            (* 'PUMP_X-01-RUNNING' *)
sE    := DELETE(sText, 3, 5);               (* 'PUMP-RUNNING'    *)
sF    := REPLACE(sText, 'STOPPED', 7, 9);   (* 'PUMP-01-STOPPED' *)
iPos1 := FIND(sText, 'RUN');                (* 9                 *)
iPos2 := FIND(sText, 'STOP');               (* 0 = not found     *)
```

**Output**

| Variable | Value |
| --- | --- |
| `sA` | `'PUMP'` |
| `sB` | `'RUNNING'` |
| `sC` | `'01'` |
| `sD` | `'PUMP_X-01-RUNNING'` |
| `sE` | `'PUMP-RUNNING'` |
| `sF` | `'PUMP-01-STOPPED'` |
| `iPos1` | 9 |
| `iPos2` | 0 |

**Key Points**

- `INSERT` places the new text **after** the given position. Inserting at position 0 prepends, on platforms that accept 0.
- `MID` takes the **length first, then the start position**. This order differs from many other languages, and mixing it up is a frequent source of errors.
- [Inference] Out-of-range arguments are generally handled leniently: `LEFT` with `L` greater than the length returns the whole string, and `MID` starting beyond the end returns an empty string. The exact behavior (including error flags or faults) is platform-dependent, so validate arguments before the call.
- Some platforms name the formal parameters differently. CODESYS, for example, uses `STR`, `SIZE`, `LEN`, and `POS` instead of `IN`, `L`, and `P`. Use **positional** (non-formal) calls, as in the examples above, for portable code.
- Intermediate function results may be limited to a fixed size, for example 255 characters on some runtimes. This is [Unverified] for your platform, so check the documentation when handling long strings.
- `CONCAT` accepts exactly two arguments on many platforms, although the standard allows an extensible argument list. Nest calls for portability.

### String Comparison

Strings are compared character by character using the character codes. The comparison is **case-sensitive**, so `'Pump'` and `'PUMP'` are different.

| Operator | Meaning |
| --- | --- |
| `=` | Equal (same length and same characters) |
| `<>` | Not equal |
| `<`, `>`, `<=`, `>=` | Lexicographic ordering by character code (support varies by platform) |

```iecst
IF sCmd = 'START' THEN
    xStartReq := TRUE;
ELSIF sCmd = 'STOP' THEN
    xStopReq := TRUE;
ELSE
    xUnknownCmd := TRUE;
END_IF;
```

A `CASE` statement cannot select on a string, because its selector must be an integer or enumerated value. Use an `IF/ELSIF` chain for string commands, or translate the string to an enumeration once and dispatch with `CASE`.

For case-insensitive matching, convert both sides to one case first. A standard case-conversion function is not defined by IEC 61131-3. Siemens provides `UPPER_CHAR` and `UPPER_STRING`-style conversions, Rockwell provides `UPPER` and `LOWER`, and CODESYS libraries or a short user function based on character codes fill the gap. Verify the exact names for your platform.

### Concatenation and Building Text

Joining text is done with `CONCAT`. Some platforms add the `+` operator for strings (Siemens SCL supports it, for example). Because `+` is a vendor extension, `CONCAT` is the portable choice.

#### Safe Appending

A destination string that is too small cuts the result off. Check the combined length first, then append.

```mermaid
flowchart TD
    A["Need to append string B to string A"] --> B{"LEN of A + LEN of B <= destination max length?"}
    B -- "Yes" --> C["A := CONCAT(A, B)"]
    B -- "No" --> D["Set truncation flag"]
    D --> E{"Partial text acceptable?"}
    E -- "Yes" --> F["Append only the part that fits using LEFT"]
    E -- "No" --> G["Reject the append, keep A unchanged, raise diagnostic"]
    C --> H["Continue"]
    F --> H
    G --> H
```

**Example**

```iecst
FUNCTION F_AppendSafe : BOOL
VAR_INPUT
    sAdd    : STRING(80);        (* text to append *)
    iMaxLen : INT;               (* maximum length allowed for sTarget *)
END_VAR
VAR_IN_OUT
    sTarget : STRING(80);
END_VAR

IF LEN(sTarget) + LEN(sAdd) <= iMaxLen THEN
    sTarget := CONCAT(sTarget, sAdd);
    F_AppendSafe := TRUE;        (* appended in full *)
ELSE
    F_AppendSafe := FALSE;       (* caller decides how to handle overflow *)
END_IF;
END_FUNCTION
```

The function returns `FALSE` when nothing is appended, so the caller can raise a diagnostic instead of showing a cut-off message. How `VAR_IN_OUT` string parameters of different declared lengths are matched varies by platform. A shared string type (for example `TYPE T_Str80 : STRING(80); END_TYPE`) avoids length-mismatch problems.

### Converting Between Numbers and Strings

Text and numbers are separate types, so conversion functions bridge them. IEC 61131-3 names them `<TYPE>_TO_STRING` and `STRING_TO_<TYPE>`.

| Direction | Examples |
| --- | --- |
| Number to text | `INT_TO_STRING(42)` gives `'42'`; `DINT_TO_STRING(100000)` gives `'100000'`; `BOOL_TO_STRING(TRUE)` gives `'TRUE'` |
| Text to number | `STRING_TO_INT('42')` gives 42; `STRING_TO_REAL('75.5')` gives 75.5 |
| Real to text | `REAL_TO_STRING(rVal)` (output format varies; see below) |

**Key Points**

- **Formatting is platform-dependent.** `REAL_TO_STRING` may produce a fixed number of significant digits, an exponent form, or trailing digits that differ between platforms. If the display format matters, round first and convert an integer, or use a platform formatting function (for example Siemens `VAL_STRG`, which controls width and decimal places).
- **Invalid text usually converts silently.** `STRING_TO_INT('abc')` typically returns 0 without an error flag. Validate the text before converting when the source is untrusted.
- Siemens SCL provides `STRG_VAL` (text to number with format options) and `VAL_STRG` (number to text with format options). Rockwell provides `STOD`, `DTOS`, `STOR`, and `RTOS` for integer and real conversions.
- Time and date conversions (`TIME_TO_STRING`, `DT_TO_STRING`) produce platform-specific text such as `DT#2026-11-06-14:30:00`. For a predictable layout, build the text yourself from numeric parts.

**Example: building an HMI message**

```iecst
PROGRAM PRG_FaultMessage
VAR
    iPumpNo     : INT   := 2;
    diCode      : DINT  := 17;
    diCodePrev  : DINT  := 0;
    rLevel      : REAL  := 45.4;       (* percent *)
    sMsg        : STRING(80);
END_VAR

(* Rebuild the text only when the fault code changes, not on every scan *)
IF diCode <> diCodePrev THEN
    sMsg := CONCAT('Pump ', INT_TO_STRING(iPumpNo));
    sMsg := CONCAT(sMsg, ' fault, code ');
    sMsg := CONCAT(sMsg, DINT_TO_STRING(diCode));
    sMsg := CONCAT(sMsg, ' at level ');
    sMsg := CONCAT(sMsg, INT_TO_STRING(REAL_TO_INT(rLevel)));
    sMsg := CONCAT(sMsg, '%');
    diCodePrev := diCode;
END_IF;
```

**Output**

After the first scan, `sMsg` is `'Pump 2 fault, code 17 at level 45%'` (35 characters, within the 80-character limit). `REAL_TO_INT(45.4)` gives 45, because conversion to integer rounds to the nearest value.

**Example: fixed-width timestamp text**

```iecst
FUNCTION F_Pad2 : STRING(2)
VAR_INPUT
    iVal : INT;
END_VAR

IF (iVal < 0) OR (iVal > 99) THEN
    F_Pad2 := '??';                                  (* out of range marker *)
ELSIF iVal < 10 THEN
    F_Pad2 := CONCAT('0', INT_TO_STRING(iVal));      (* 7 becomes '07' *)
ELSE
    F_Pad2 := INT_TO_STRING(iVal);
END_IF;
END_FUNCTION
```

```iecst
sStamp := CONCAT(INT_TO_STRING(iYear), '-');
sStamp := CONCAT(sStamp, F_Pad2(iMonth));
sStamp := CONCAT(sStamp, '-');
sStamp := CONCAT(sStamp, F_Pad2(iDay));
sStamp := CONCAT(sStamp, ' ');
sStamp := CONCAT(sStamp, F_Pad2(iHour));
sStamp := CONCAT(sStamp, ':');
sStamp := CONCAT(sStamp, F_Pad2(iMin));
sStamp := CONCAT(sStamp, ':');
sStamp := CONCAT(sStamp, F_Pad2(iSec));
```

**Output**

With `iYear` = 2026, `iMonth` = 11, `iDay` = 6, `iHour` = 14, `iMin` = 30, and `iSec` = 5, `sStamp` is `'2026-11-06 14:30:05'` (19 characters). `sStamp` must be declared with at least `STRING(19)`.

### Parsing Text

Parsing combines `FIND` (locate a delimiter), `LEFT`, `MID`, and `RIGHT` (extract), and `DELETE` (consume processed text). Always check that `FIND` returned a position greater than 0 before using it.

**Example: `KEY=VALUE` line**

```iecst
VAR
    sLine : STRING(40) := 'SP=75.5';
    sKey  : STRING(20);
    sVal  : STRING(20);
    iEq   : INT;
    rSP   : REAL;
    xOk   : BOOL;
END_VAR

xOk := FALSE;
iEq := FIND(sLine, '=');

IF iEq > 1 THEN                                  (* '=' exists and a key precedes it *)
    sKey := LEFT(sLine, iEq - 1);                (* characters before '=' *)
    sVal := RIGHT(sLine, LEN(sLine) - iEq);      (* characters after '=' *)
    IF sKey = 'SP' THEN
        rSP := STRING_TO_REAL(sVal);
        xOk := TRUE;
    END_IF;
END_IF;
```

**Output**

| Variable | Value |
| --- | --- |
| `iEq` | 3 |
| `sKey` | `'SP'` |
| `sVal` | `'75.5'` |
| `rSP` | 75.5 |
| `xOk` | `TRUE` |

**Example: comma-separated record**

```iecst
VAR CONSTANT
    C_MAX_FIELDS : INT := 8;
END_VAR
VAR
    sRecord  : STRING(80) := '23.5,45,OK';
    sRest    : STRING(80);
    arrField : ARRAY[1..C_MAX_FIELDS] OF STRING(20);
    iField   : INT;
    iCount   : INT;
    iPos     : INT;
END_VAR

sRest  := sRecord;
iCount := 0;

FOR iField := 1 TO C_MAX_FIELDS DO
    iPos := FIND(sRest, ',');
    IF iPos > 0 THEN
        arrField[iField] := LEFT(sRest, iPos - 1);   (* text before the comma *)
        sRest := DELETE(sRest, iPos, 1);             (* remove the field and its comma *)
        iCount := iField;
    ELSE
        arrField[iField] := sRest;                   (* last field has no comma *)
        iCount := iField;
        EXIT;
    END_IF;
END_FOR;
```

**Output**

| Variable | Value |
| --- | --- |
| `arrField[1]` | `'23.5'` |
| `arrField[2]` | `'45'` |
| `arrField[3]` | `'OK'` |
| `iCount` | 3 |

The `FOR` loop caps the number of fields at `C_MAX_FIELDS`, so malformed input cannot cause an unbounded loop. If the record contains more than 8 fields, the remaining text is ignored, and the program should flag that condition. An empty field (two adjacent commas) yields an empty string for that field.

### Character-Level Access

The standard string functions treat strings as whole units. Handling individual characters (checksums, ASCII codes, byte-level protocols) needs platform-specific features:

| Platform | Typical method |
| --- | --- |
| CODESYS and TwinCAT | A pointer to the string's bytes (`ADR`), or `MEMCPY` into a `BYTE` array |
| Siemens SCL | Index access `#sText[3]` returns a `CHAR`. Conversions such as `CHAR_TO_USINT` give the code. `Strg_TO_Chars` and `Chars_TO_Strg` move text into and out of a character array. |
| Rockwell Logix | The `DATA` member of the `STRING` structure is an array of `SINT`, accessed as `sTag.DATA[i]`. Set `sTag.LEN` after writing characters manually. |

**Example: XOR checksum of a string (CODESYS-style pointer access)**

```iecst
VAR
    sMsg    : STRING(80) := 'ABC';
    pBytes  : POINTER TO ARRAY[0..80] OF BYTE;   (* STRING(80) occupies 81 bytes *)
    byXor   : BYTE;
    i       : INT;
END_VAR

pBytes := ADR(sMsg);
byXor  := 16#00;

IF LEN(sMsg) > 0 THEN
    FOR i := 0 TO LEN(sMsg) - 1 DO              (* characters start at byte offset 0 *)
        byXor := byXor XOR pBytes^[i];
    END_FOR;
END_IF;
```

**Output**

For `'ABC'` the bytes are 16#41, 16#42, and 16#43. Then 16#41 XOR 16#42 gives 16#03, and 16#03 XOR 16#43 gives 16#40, so `byXor` is 16#40.

Pointer access bypasses the runtime's type and bounds protection. Never index beyond `LEN(sMsg) - 1` (or at most the declared size), and keep the pointer declaration consistent with the string's declared length. The pointer syntax and byte layout above are CODESYS-specific. Other platforms use the methods in the table.

### Scan-Cycle and Performance Considerations

String operations copy and scan characters, so their cost grows with string length $n$. A simple model for the time of one operation is:

$$t_{op} \approx t_0 + c \cdot n$$

where $t_0$ is a fixed call overhead and $c$ is a per-character cost. Both are platform-dependent and have to be measured on the target, so treat the formula as illustrative only.

Practical consequences:

- **Build text on change, not on every scan.** The fault-message example regenerates the string only when `diCode` changes.
- **Avoid long `CONCAT` chains in every cycle.** A dozen concatenations of 80-character strings add measurable scan time.
- **Bound every loop that scans text.** Cap iterations at the declared maximum length so a corrupted string cannot stall the scan.
- **Heavy parsing can be spread across scans.** Process a fixed number of characters or fields per scan with a persistent index.
- **Large strings in function interfaces are expensive when passed by value.** Prefer `VAR_IN_OUT` for long text.
- **Communications buffers are separate from scan logic.** Receiving a telegram is usually asynchronous through a library function block. Parse it only after the block signals that complete data has arrived.

### Platform Notes

| Platform / Environment | Notes (verify against your version's documentation) |
| --- | --- |
| CODESYS and CODESYS-based runtimes | `STRING(n)` with a default of 80. `WSTRING` available. Standard functions use parameter names such as `STR`, `SIZE`, `LEN`, and `POS`. Many `*_TO_STRING` and `STRING_TO_*` conversions. Pointer access to bytes through `ADR`. |
| Beckhoff TwinCAT 3 | CODESYS-style syntax. `STRING(n)` and `WSTRING(n)`. The `Tc2_Standard` library provides `LEN`, `LEFT`, `RIGHT`, `MID`, `CONCAT`, `INSERT`, `DELETE`, `REPLACE`, `FIND`. Additional conversion and formatting functions are in the `Tc2_Utilities` library. |
| Siemens TIA Portal (SCL) | `STRING[n]` (maximum 254) and `WSTRING[n]`. `CHAR` and `WCHAR` types. Index access to single characters. The `+` operator is supported for concatenation. Dedicated functions such as `STRG_VAL`, `VAL_STRG`, `S_CONV`, `Strg_TO_Chars`, and `Chars_TO_Strg` handle formatting and conversion. |
| Rockwell Studio 5000 (Logix) | `STRING` is a structure with `LEN` and `DATA`. Custom string types with other sizes can be defined. String work is done with instructions such as `CONCAT`, `FIND`, `MID`, `INSERT`, `DELETE`, `UPPER`, `LOWER`, `STOD`, `DTOS`, `STOR`, and `RTOS`. These take source and destination tags, and parameter order differs from the IEC functions. |
| Other vendors (Omron, Mitsubishi, Schneider, etc.) | Core string types and functions are usually available. Default lengths, encoding, and conversion formats differ. |

[Inference] Many IDEs treat the IEC function names as aliases of their own implementations, but argument order and edge-case behavior can still differ. Test each function with boundary values on the target.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Destination string too short | Result is truncated, sometimes silently | Compare `LEN` sums with the destination size before appending, and size strings for the longest expected text |
| Assuming 0-based positions | Off-by-one extraction | Remember that all standard functions are 1-based |
| Swapping the `L` and `P` arguments of `MID`, `DELETE`, or `REPLACE` | Wrong text extracted or removed | Name variables clearly (`iLen`, `iStart`) and test with known input |
| Using the declared maximum instead of `LEN` | Reads or writes beyond the valid text | Use `LEN` for the current length |
| Using `FIND` without checking for 0 | Arguments such as `LEFT(s, -1)` with undefined behavior | Test `iPos > 0` before extracting |
| Assuming case-insensitive comparison | Commands such as `'start'` and `'START'` fail to match | Normalize the case or compare against an agreed spelling |
| Using `CASE` on a string | Compile error | Use `IF/ELSIF`, or map the string to an enumeration |
| Trusting `STRING_TO_INT` and `STRING_TO_REAL` | Invalid text silently becomes 0 | Validate the characters before converting |
| Depending on `REAL_TO_STRING` formatting | HMI text differs across platforms or versions | Round and convert an integer, or use a platform formatting function |
| Rebuilding long strings every scan | Increased scan time | Rebuild only on change (compare to previous values) |
| Writing characters through a pointer past the end | Memory corruption or a controller fault | Bound indexes by `LEN` and the declared size |
| Forgetting the terminator or `LEN` update after byte-level writes | Corrupt or garbled text | Set the terminator (`$00`) or the `LEN` field to match, per platform |
| Mixing `STRING` and `WSTRING` without conversion | Compile error or garbled characters | Convert explicitly (platform functions such as `STRING_TO_WSTRING` and `WSTRING_TO_STRING`) |
| Non-ASCII characters in `STRING` | Wrong glyphs on HMI or in logs | Use `WSTRING`, or agree on the code page across PLC, HMI, and external systems |
| Not handling `$00` inside received data | Text ends early on null-terminated platforms | Use byte arrays for binary data, and strings only for text |
| Ignoring byte order when packing text into 16-bit registers | Characters swapped in pairs | Document and test the byte order for the protocol (for example Modbus) |
| Case-insensitive compare via manual `+` of codes with no range check | Wrong results for non-letters | Convert only characters in the letter ranges |
| Handing very long strings by value to many functions | Repeated copy cost | Pass by reference (`VAR_IN_OUT`) |

### Best Practices

1. Declare each string with a deliberate maximum length, and define shared string types (for example `T_Str20`, `T_Str80`) so that interfaces match.
2. Check combined lengths before concatenating, and signal truncation instead of showing cut-off messages.
3. Use positional arguments for string functions, because formal parameter names differ between vendors.
4. Always test `FIND` results for 0 before using them as positions.
5. Rebuild messages only when their inputs change, and keep string work off the critical path of fast tasks.
6. Bound every loop that walks a string by the declared maximum length.
7. Validate text before converting it to numbers, and keep conversion and formatting in one helper function per format.
8. Build timestamps and fixed-width fields from numeric parts when the exact layout matters.
9. Use `WSTRING` where non-Latin characters are required, and agree on the encoding with the HMI and external systems.
10. Keep text separate from binary data. Use `BYTE` arrays for protocol frames that contain non-text bytes.
11. Pass long strings with `VAR_IN_OUT` and keep string-handling code in reusable functions and function blocks.
12. Document the protocol's terminators, byte order, and character set next to the code that builds or parses telegrams.
13. Use strings for messages and data only. Safety functions such as emergency stop must not depend on text parsing, and belong in safety-rated hardware or safety programs.

### Testing and Debugging

- **Boundary tests:** Test empty strings, a single character, a string exactly at the maximum length, and strings one character too long.
- **Function edge cases:** Call `LEFT`, `RIGHT`, `MID`, `DELETE`, and `FIND` with lengths of 0, lengths greater than `LEN`, and positions outside the string. Record what your platform returns, because behavior varies.
- **Truncation tests:** Build a message longer than its destination and confirm that the overflow path (flag, rejection, or partial append) works.
- **Parser tests:** Feed missing delimiters, doubled delimiters, trailing delimiters, extra fields, and non-numeric values.
- **Encoding checks:** Send text with special characters to the HMI and logs and confirm that they display correctly.
- **Online monitoring:** Watch both the string and its `LEN` in the IDE. Invisible characters such as `$R` or `$N` can be hard to see, so watch the character codes when a comparison fails unexpectedly.
- **Timing checks:** Measure scan or task time with and without long string operations.
- **Behavior caveat:** Pointer-based tests that write beyond a string can corrupt adjacent memory. Run them only in simulation or on an offline test controller, as behavior varies by platform.

**Conclusion**

String handling in Structured Text rests on fixed-length `STRING` and `WSTRING` variables and a small set of standard functions for measuring, slicing, joining, inserting, deleting, replacing, and searching text. The recurring rules are the same on every platform: positions are 1-based, results are limited by the declared size, conversions between numbers and text need validation and sometimes a deliberate format, and heavy string work should happen on change rather than on every scan. Memory layout, default sizes, encoding, and the exact behavior of out-of-range arguments differ between vendors, so test with boundary values on the target and prefer portable constructs such as positional calls and numeric-part formatting.

**Related Topics**

- Arrays and structures for fixed-size text fields, message tables, and alarm text libraries
- FOR, WHILE, and REPEAT loops for scanning and processing characters safely
- Calling functions and function blocks, including `VAR_IN_OUT` string parameters
- Data type conversion (`*_TO_STRING`, `STRING_TO_*`) and implicit versus explicit casting
- `CHAR`, `WCHAR`, `BYTE`, and byte-array handling for protocol frames
- Pointers, references, and `MEMCPY` for byte-level buffer processing
- ASCII protocols over serial and TCP/UDP: framing, terminators, and timeouts
- Checksums and error detection (XOR/LRC, CRC) for text telegrams
- Date and time formatting (`DATE_AND_TIME`, `TIME_OF_DAY`, `DT_TO_STRING`)
- Modbus register mapping of text and byte order handling
- HMI alarm text, multilingual messages, and `WSTRING` encoding
- File and log writing from the PLC (CSV lines, rotating logs)
- Scan-time budgeting and chunked processing of long text