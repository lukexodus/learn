## Strings and Wide Strings


### Overview

A **string** is an ordered sequence of characters stored in PLC memory. IEC 61131-3 defines two string families:

- **`STRING`**: a sequence of single-byte characters (`CHAR`), typically ASCII or an 8-bit code page such as ISO 8859-1 or Windows-1252.
- **`WSTRING`**: a sequence of wide characters (`WCHAR`), typically 16-bit code units encoded as UCS-2 or UTF-16, so it can represent many non-Latin scripts.

Edition 3 of the standard also defines the single-character types **`CHAR`** and **`WCHAR`**. Strings are used for operator messages, alarm text, recipe and product names, barcode and RFID data, serial device protocols (such as scanners, printers, and weigh scales), file and log lines, JSON/XML/CSV payloads, and HMI text exchange.

Unlike integers and reals, a string has **variable logical length inside a fixed-size memory allocation**. Most defects with strings come from this: buffer overflow, truncation, missing terminators, and encoding mismatches.

**Key Points**

- A string variable has a **declared maximum length** (capacity) and a **current length** (the number of characters presently in use).
- The memory layout (length header, null terminator, or both), default capacity, maximum capacity, and encoding are **implementation-defined**. They differ by vendor, model, and firmware. Always verify against the target platform's documentation.
- String positions in the IEC standard functions are **1-based**: the first character is position 1.
- `STRING` is not safe for arbitrary Unicode text. Use `WSTRING` (or UTF-8 carried in byte arrays) when non-Latin characters are required.
- Strings are comparatively slow and memory-hungry. Avoid heavy string processing in fast cyclic tasks.

---

### Declaration and Literals

#### Declaration syntax

```iecst
VAR
    sName    : STRING;            (* default capacity, platform-defined *)
    sMsg     : STRING[40];        (* capacity of 40 characters (Siemens, Rockwell-style bracket syntax varies) *)
    sCode    : STRING(20);        (* capacity of 20 characters (CODESYS/IEC parenthesis syntax) *)
    wsText   : WSTRING(40);       (* wide string, 40 characters *)
    cLetter  : CHAR;              (* single character, Edition 3 *)
    wcLetter : WCHAR;             (* single wide character, Edition 3 *)
END_VAR
```

The bracket form `STRING[n]` is used by Siemens and some other platforms. The parenthesis form `STRING(n)` is used by IEC-oriented platforms such as CODESYS and TwinCAT. Some platforms accept both.

#### Literals

| Type | Literal form | Example |
| --- | --- | --- |
| `STRING` | Single quotes | `'Pump 1 running'` |
| `WSTRING` | Double quotes | `"Pumpe 1 läuft"` |
| `CHAR` | Single-quoted, one character | `'A'` |
| `WCHAR` | Double-quoted, one character | `"Ä"` |

Typed literals such as `STRING#'text'` and `WSTRING#"text"` are also defined.

**Escape sequences.** Inside literals, a dollar sign (`$`) introduces an escape sequence.

| Sequence | Meaning | Code |
| --- | --- | --- |
| `$$` | Dollar sign | 16#24 |
| `$'` | Single quote | 16#27 |
| `$L` or `$l` | Line feed | 16#0A |
| `$N` or `$n` | New line (CR+LF or LF, implementation-defined) |  |
| `$P` or `$p` | Form feed (new page) | 16#0C |
| `$R` or `$r` | Carriage return | 16#0D |
| `$T` or `$t` | Tab | 16#09 |
| `$XX` | Character with hexadecimal code XX (two hex digits) | `$41` = `'A'` |

**Example**

```iecst
sLine := 'Temp: 25.0 C$R$L';        (* ends with CR and LF *)
sQuote := 'Operator says $'Stop$'';  (* contains single quotes *)
sCost := 'Price: $$12';              (* literal dollar sign *)
```

For `WSTRING`, a four-hex-digit form `$XXXX` is used for 16-bit codes (for example, `''$00C4"` is `Ä`).

---

### Memory Layout

The physical storage of a string differs by platform. Four models are common.

| Model | Description | Typical platforms |
| --- | --- | --- |
| Null-terminated | Characters followed by a `0` byte. Length is found by scanning. | CODESYS-based, TwinCAT (`STRING(n)` uses $n+1$ bytes) |
| Length-header | A header stores the maximum and current length, followed by the characters. | Siemens S7 `STRING` (2-byte header) |
| Structure with length and data array | A `LEN` field plus a `DATA` array. | Rockwell Logix `STRING` tag type |
| Counted characters in word file | Characters packed two per 16-bit word. | Rockwell legacy `ST` file, Omron and Mitsubishi word-based text |

#### Siemens S7 `STRING`

An S7 `STRING[n]` occupies $n + 2$ bytes:

| Byte | Content |
| --- | --- |
| 0 | Maximum length $n$ (as declared) |
| 1 | Actual (current) length |
| 2 to $n+1$ | Character data |

The default `STRING` is `STRING[254]`, so it occupies 256 bytes. The maximum capacity is 254 characters.

**Example**

`STRING[10]` containing `'ABC'`:

| Byte index | 0 | 1 | 2 | 3 | 4 | 5 to 11 |
| --- | --- | --- | --- | --- | --- | --- |
| Hex | `0A` | `03` | `41` | `42` | `43` | unused (content undefined) |

The storage size formula is:

$$S_{S7} = n + 2 \text{ bytes}$$

A Siemens `WSTRING[n]` uses a 4-byte header (two 16-bit words for max and current length) followed by 2 bytes per character:

$$S_{S7,W} = 4 + 2n \text{ bytes}$$

#### CODESYS and TwinCAT (null-terminated)

`STRING(n)` reserves $n + 1$ bytes: $n$ characters plus a terminating `0`. The default size is commonly 80 characters (81 bytes). `WSTRING(n)` reserves $2(n + 1)$ bytes.

$$S_{CODESYS} = n + 1 \text{ bytes}, \qquad S_{CODESYS,W} = 2(n + 1) \text{ bytes}$$

**Example**

`STRING(10)` containing `'ABC'`:

| Byte index | 0 | 1 | 2 | 3 | 4 to 10 |
| --- | --- | --- | --- | --- | --- |
| Hex | `41` | `42` | `43` | `00` | unused |

#### Rockwell Logix `STRING`

The default `STRING` tag type is a structure:

| Member | Type | Meaning |
| --- | --- | --- |
| `LEN` | `DINT` | Current number of characters |
| `DATA` | `SINT[82]` | Character storage |

Default capacity is 82 characters (88 bytes in total with the 4-byte `LEN` and padding). Custom string types with other capacities can be created as user-defined string data types. Logix has no native `WSTRING`. Unicode handling typically uses byte arrays and application logic. [Inference] Newer firmware or other product lines may add features, so check the specific platform manual.

**Key Points**

- Because layouts differ, never pass a raw string between platforms without converting length headers or terminators.
- Memory overlays, unions, or byte-array views of strings are platform-dependent and should be isolated in one conversion function.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 290" width="800" height="290" font-family="Arial, sans-serif" font-size="13">
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold">String Memory Layouts for 'ABC' (svg_diagram)</text>
<text x="20" y="62" font-weight="bold">Null-terminated</text>
<g stroke="#2b5d9b" fill="#e8f1fb">
<rect x="200" y="45" width="60" height="30" /><rect x="260" y="45" width="60" height="30" />
<rect x="320" y="45" width="60" height="30" />
</g>
<rect x="380" y="45" width="60" height="30" fill="#fbe9e7" stroke="#c0392b" />
<g stroke="#999" fill="#fafafa">
<rect x="440" y="45" width="60" height="30" /><rect x="500" y="45" width="60" height="30" />
</g>
<text x="230" y="65" text-anchor="middle">'A'</text><text x="290" y="65" text-anchor="middle">'B'</text>
<text x="350" y="65" text-anchor="middle">'C'</text><text x="410" y="65" text-anchor="middle">00</text>
<text x="470" y="65" text-anchor="middle">?</text><text x="530" y="65" text-anchor="middle">?</text>
<text x="20" y="152" font-weight="bold">Length-header (S7)</text>
<rect x="200" y="135" width="60" height="30" fill="#fff4e0" stroke="#b36b00" />
<rect x="260" y="135" width="60" height="30" fill="#fff4e0" stroke="#b36b00" />
<g stroke="#2b5d9b" fill="#e8f1fb">
<rect x="320" y="135" width="60" height="30" /><rect x="380" y="135" width="60" height="30" />
<rect x="440" y="135" width="60" height="30" />
</g>
<g stroke="#999" fill="#fafafa">
<rect x="500" y="135" width="60" height="30" /><rect x="560" y="135" width="60" height="30" />
</g>
<text x="230" y="155" text-anchor="middle">Max</text><text x="290" y="155" text-anchor="middle">Len=3</text>
<text x="350" y="155" text-anchor="middle">'A'</text><text x="410" y="155" text-anchor="middle">'B'</text>
<text x="470" y="155" text-anchor="middle">'C'</text><text x="530" y="155" text-anchor="middle">?</text>
<text x="590" y="155" text-anchor="middle">?</text>
<text x="20" y="242" font-weight="bold">Wide (2 bytes/char)</text>
<g stroke="#8a2f8a" fill="#f6e8f6">
<rect x="200" y="225" width="90" height="30" /><rect x="290" y="225" width="90" height="30" />
<rect x="380" y="225" width="90" height="30" />
</g>
<rect x="470" y="225" width="90" height="30" fill="#fbe9e7" stroke="#c0392b" />
<text x="245" y="245" text-anchor="middle">0041</text><text x="335" y="245" text-anchor="middle">0042</text>
<text x="425" y="245" text-anchor="middle">0043</text><text x="515" y="245" text-anchor="middle">0000</text>
</svg>

---

### Character Encoding

An **encoding** maps character codes to symbols. The choice determines which characters can be stored and how many bytes each takes.

| Encoding | Bytes per character | Coverage | Notes |
| --- | --- | --- | --- |
| ASCII | 1 (7 bits used) | Codes 0 to 127: basic Latin letters, digits, punctuation, control codes | Universal subset |
| ISO 8859-1 (Latin-1) | 1 | ASCII plus Western European accented letters | Often used for `STRING` on controllers |
| Windows-1252 | 1 | Similar to Latin-1 with extra printable characters in 0x80 to 0x9F | Common on Windows-based runtimes |
| UCS-2 | 2 | Basic Multilingual Plane (BMP) only | Fixed-width |
| UTF-16 | 2 or 4 (surrogate pairs) | All Unicode | Used by `WSTRING` on many platforms |
| UTF-8 | 1 to 4 | All Unicode, ASCII-compatible | Common in JSON, MQTT, OPC UA, and web protocols |

**Key Points**

- A `STRING` containing UTF-8 bytes is possible on many platforms, but the controller's length counts **bytes**, not characters. `'é'` encoded in UTF-8 takes 2 bytes.
- Standard string functions (`LEN`, `LEFT`, `MID`) on UTF-8 data in a `STRING` operate on bytes and can split a multi-byte character. [Inference] This produces invalid text.
- If the `WSTRING` implementation is UCS-2, characters outside the BMP (such as many emoji) cannot be represented. If it is UTF-16, they take two code units, and `LEN` counts code units. [Inference] Platform behavior varies.
- HMIs and SCADA systems may expect a particular encoding. Mismatches cause garbled characters (for example, `Ã©` instead of `é`).

**Example: bytes needed**

Text `"Größe"` (5 characters):

| Encoding | Bytes | Explanation |
| --- | --- | --- |
| Latin-1 | 5 | One byte per character |
| UTF-8 | 7 | `ö` and `ß` each take 2 bytes |
| UTF-16 | 10 | 2 bytes per character |

The storage requirement for $c$ characters in a fixed-width encoding of $w$ bytes per character plus a terminator or header of $h$ bytes is:

$$S = c \cdot w + h$$



---

### Standard String Functions

IEC 61131-3 defines these functions for `STRING` (and equivalent `WSTRING` forms, which operate on wide characters). Positions are 1-based.

| Function | Purpose | Example | Result |
| --- | --- | --- | --- |
| `LEN(IN)` | Current length | `LEN('Pump')` | 4 |
| `LEFT(IN, L)` | Leftmost $L$ characters | `LEFT('Motor01', 5)` | `'Motor'` |
| `RIGHT(IN, L)` | Rightmost $L$ characters | `RIGHT('Motor01', 2)` | `'01'` |
| `MID(IN, L, P)` | $L$ characters starting at position $P$ | `MID('Motor01', 2, 6)` | `'01'` |
| `CONCAT(IN1, IN2, ...)` | Join strings | `CONCAT('Pump', '1')` | `'Pump1'` |
| `INSERT(IN1, IN2, P)` | Insert IN2 after position $P$ in IN1 | `INSERT('ABEF', 'CD', 2)` | `'ABCDEF'` |
| `DELETE(IN, L, P)` | Delete $L$ characters starting at $P$ | `DELETE('ABCDEF', 2, 3)` | `'ADEF'` |
| `REPLACE(IN1, IN2, L, P)` | Replace $L$ characters at $P$ with IN2 | `REPLACE('ABCDEF', 'XY', 2, 3)` | `'ABXYEF'` |
| `FIND(IN1, IN2)` | Position of first occurrence of IN2 in IN1 (0 if not found) | `FIND('ABCDEF', 'CD')` | 3 |

Comparison operators (`=`, `<>`, `<`, `>`, `<=`, `>=`) work on strings and compare character codes lexicographically. Comparison is **case-sensitive** and depends on the encoding's code values. Many platforms stop at the current length for comparison.

**Example: argument order caution**

`MID` and `REPLACE` take the length before the position in the IEC standard (`MID(IN, L, P)`). Several vendor-specific functions use the opposite order. Siemens `MID(IN, L, P)` follows IEC. Rockwell instructions such as `MID` use different parameter naming. Always check the manual.

**Output: working through `MID('Motor01', 2, 6)`**

| Position | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Character | M | o | t | o | r | 0 | 1 |

Starting at position 6 and taking 2 characters gives `'01'`.

**Behavior at the boundaries**

| Condition | Typical behavior |
| --- | --- |
| `LEFT(IN, L)` with $L >$ `LEN(IN)` | Returns the whole string |
| `MID` starting past the end | Returns an empty string |
| Result longer than the destination capacity | Truncated, or an error is raised, depending on the platform |
| `P` less than 1 | Platform-dependent: error or treated as 1 |

[Inference] Truncation versus error on overflow is implementation-defined. On some controllers an overflow sets an error flag or faults the CPU. Always check capacities first.

---

### Conversion Between Strings and Other Types

#### Numeric to string

| Platform | Typical function |
| --- | --- |
| IEC 61131-3 | `INT_TO_STRING`, `DINT_TO_STRING`, `REAL_TO_STRING`, `TIME_TO_STRING`, and so on |
| Siemens S7-1200/1500 | `Strg_TO_Chars`, `Chars_TO_Strg`, `S_CONV`, `STRG_VAL`, `VAL_STRG` |
| Rockwell Logix | `DTOS` (DINT to string), `RTOS` (REAL to string), `STOD`, `STOR` |

`REAL_TO_STRING` formatting is implementation-specific. It may use scientific notation, a fixed or variable number of decimals, and a locale-dependent decimal separator. [Inference] Do not assume `REAL_TO_STRING(0.1)` yields `'0.1'`.

**Example**

```iecst
sText := INT_TO_STRING(1234);                    (* '1234' *)
sTime := TIME_TO_STRING(T#1h30m);                (* e.g. 'T#1h30m' (format varies) *)
```

#### String to numeric

```iecst
Value := STRING_TO_INT('4721');                  (* 4721 *)
Fraction := STRING_TO_REAL('3.14');              (* 3.14 *)
```

Behavior with invalid text such as `'12abc'` or an empty string is implementation-defined. It may return 0, return a partial parse, or raise an error. Validate before converting.

```iecst
(* Validate that a string holds only digits (and optionally a leading minus) *)
FUNCTION IsIntegerText : BOOL
VAR_INPUT
    S : STRING(20);
END_VAR
VAR
    i, n  : INT;
    code  : BYTE;
END_VAR

n := LEN(S);
IsIntegerText := (n > 0);

FOR i := 1 TO n DO
    code := STRING_TO_BYTE(MID(S, 1, i));       (* platform-specific char-code access *)
    IF NOT ((code >= 48) AND (code <= 57)) THEN
        IF NOT ((i = 1) AND (code = 45) AND (n > 1)) THEN
            IsIntegerText := FALSE;
            RETURN;
        END_IF
    END_IF
END_FOR
END_FUNCTION
```

`STRING_TO_BYTE` on a single-character string is used here as a placeholder for obtaining the character code. Some platforms offer `CHAR_TO_BYTE`, `ASC`, direct byte-array access, or similar functions. [Inference] Use the platform's documented method.

#### Between `STRING` and `WSTRING`

| Direction | Function (typical) | Risk |
| --- | --- | --- |
| `STRING` to `WSTRING` | `STRING_TO_WSTRING` | Depends on the source code page. Non-ASCII bytes may map incorrectly. |
| `WSTRING` to `STRING` | `WSTRING_TO_STRING` | Characters not representable in the target code page are lost or replaced (often with `?`). |

#### Between strings and byte arrays

Serial and network protocols exchange raw bytes. A conversion copies characters between a `STRING` and an `ARRAY OF BYTE` (or `CHAR`).

```iecst
(* CODESYS-style: copy string bytes into a byte array without the terminator *)
Len := LEN(sMsg);
MemCpy(ADR(abTx), ADR(sMsg), Len);
```

Siemens `Strg_TO_Chars` and `Chars_TO_Strg` perform the equivalent job with attention to the length header. Because the layouts differ, the copy must account for the header or terminator on each platform.

---

### Capacity, Truncation, and Overflow

**Key Points**

- Every string has a fixed capacity set at declaration.
- Assigning or concatenating a longer result than the destination holds either truncates, sets an error, or can corrupt adjacent memory if the runtime does not check. [Inference] Most IEC runtimes truncate safely, but low-level memory-copy functions do not check.

**Required destination capacity** for a concatenation of strings with lengths $L_1, L_2, \dots, L_k$:

$$C_{required} = \sum_{i=1}^{k} L_i$$

A safe pattern checks the capacity before building the result.

```iecst
IF (LEN(sFirst) + LEN(sSecond)) <= 40 THEN       (* destination is STRING[40] *)
    sResult := CONCAT(sFirst, sSecond);
    Truncated := FALSE;
ELSE
    sResult := CONCAT(LEFT(sFirst, 40 - LEN(sSecond)), sSecond);   (* deliberate truncation *)
    Truncated := TRUE;
END_IF
```

**Example**

Destination `STRING[10]`, `sFirst := 'Conveyor'` (8), `sSecond := '12'` (2):

| Case | Required | Capacity | Result |
| --- | --- | --- | --- |
| `CONCAT('Conveyor', '12')` | 10 | 10 | `'Conveyor12'` |
| `CONCAT('Conveyor', '123')` | 11 | 10 | Truncated to `'Conveyor12'` (or error), depending on platform |

**Dynamic storage.** Fixed capacities waste memory when strings are mostly short. For 1,000 `STRING[254]` tags on S7, the cost is:

$$1000 \times 256 = 256{,}000 \text{ bytes}$$

Choose capacities according to realistic maximum lengths.

---

### Building Messages and Formatting

#### Concatenation with numbers

```iecst
sMsg := CONCAT('Tank level: ', REAL_TO_STRING(Level));
sMsg := CONCAT(sMsg, ' %');
```

Some platforms support a formatting function (for example, a `sprintf`-style function in CODESYS libraries or `Format`-style functions in the vendor library). Use it when available because it reduces error-prone concatenation.

#### Fixed-width and padded fields

Fixed-width records, labels, and serial protocols often need padded numbers:

```iecst
(* Left-pad a non-negative integer to 5 digits with zeros *)
sNum := DINT_TO_STRING(Count);
WHILE LEN(sNum) < 5 DO
    sNum := CONCAT('0', sNum);
END_WHILE
```

**Output**

| `Count` | `sNum` |
| --- | --- |
| 7 | `'00007'` |
| 482 | `'00482'` |
| 12345 | `'12345'` |

Guard the loop with a maximum iteration count in production code so an unexpected value cannot cause an unbounded scan.

#### Decimal formatting of real values

To print a `REAL` with a fixed number of decimals without relying on a vendor formatter, scale to an integer:

$$N = \text{round}(x \times 10^{d})$$

then insert the decimal point $d$ places from the right.

```iecst
(* Format a REAL with 2 decimals, non-negative values only *)
Scaled  := REAL_TO_DINT(Value * 100.0);          (* assumes rounding conversion *)
sInt    := DINT_TO_STRING(Scaled / 100);
sFrac   := DINT_TO_STRING(Scaled MOD 100);
IF LEN(sFrac) < 2 THEN sFrac := CONCAT('0', sFrac); END_IF
sOut    := CONCAT(CONCAT(sInt, '.'), sFrac);
```

For `Value = 12.5`: `Scaled = 1250`, `sInt = '12'`, `sFrac = '50'`, `sOut = '12.50'`. [Inference] Negative values, rounding mode, and overflow of `REAL_TO_DINT` need extra handling.

---

### Parsing and Tokenizing

Device responses frequently arrive as delimited text. A typical weigh-scale reply might be `'ST,GS, 12.50,kg$R$L'`. The parsing steps are: locate delimiters with `FIND`, extract fields with `MID`, then convert.

```iecst
(* Split 'A,B,C' style text into up to 8 fields *)
FUNCTION_BLOCK FB_SplitCsv
VAR_INPUT
    Source : STRING(120);
    Delim  : STRING(1) := ',';
END_VAR
VAR_OUTPUT
    Fields : ARRAY[1..8] OF STRING(30);
    Count  : INT;
END_VAR
VAR
    rest   : STRING(120);
    p      : INT;
END_VAR

rest  := Source;
Count := 0;

WHILE (LEN(rest) > 0) AND (Count < 8) DO
    p := FIND(rest, Delim);
    Count := Count + 1;
    IF p = 0 THEN
        Fields[Count] := rest;                       (* last field *)
        rest := '';
    ELSE
        Fields[Count] := LEFT(rest, p - 1);
        rest := DELETE(rest, p, 1);                  (* remove delimiter *)
        rest := RIGHT(rest, LEN(rest) - p + 1);      (* keep text after the delimiter *)
    END_IF
END_WHILE
END_FUNCTION_BLOCK
```

The `DELETE` and `RIGHT` pair here removes the delimiter and then keeps the remainder. A simpler equivalent is `rest := RIGHT(rest, LEN(rest) - p);`. Check each step against the platform's function semantics.

**Output**

For `Source = 'ST,GS,12.50,kg'`:

| Index | `Fields[i]` |
| --- | --- |
| 1 | `'ST'` |
| 2 | `'GS'` |
| 3 | `'12.50'` |
| 4 | `'kg'` |

`Count` is 4.

#### Trimming and cleaning

Device strings often carry trailing CR/LF, spaces, or null characters. Trim before comparing or converting.

```iecst
(* Remove trailing CR, LF, and space characters *)
WHILE (LEN(s) > 0) AND ( (RIGHT(s, 1) = '$R') OR (RIGHT(s, 1) = '$L') OR (RIGHT(s, 1) = ' ') ) DO
    s := LEFT(s, LEN(s) - 1);
END_WHILE
```

#### Case conversion

IEC 61131-3 does not standardize `UPPER_CASE` and `LOWER_CASE` functions. Many platforms provide them (for example, `UPPER_CASE` in Siemens libraries, `TO_UPPER`-style functions in others). Where absent, convert by character code: ASCII lowercase `a` to `z` (97 to 122) differ from uppercase `A` to `Z` (65 to 90) by 32.

$$code_{upper} = code_{lower} - 32 \quad (97 \le code_{lower} \le 122)$$

This arithmetic is valid for ASCII only and does not handle accented letters.

---

### Comparison and Sorting

- Comparisons are lexicographic by character code and typically **case-sensitive**: `'Z' < 'a'` is TRUE in ASCII because 90 < 97.
- Numeric strings do not sort numerically: `'10' < '9'` is TRUE because `'1'` (49) is less than `'9'` (57).
- Trailing characters count: `'ABC'` and `'ABC '` are not equal.
- An empty string `''` has length 0 and compares less than any non-empty string.

**Example**

| Expression | Result |
| --- | --- |
| `'ABC' = 'ABC'` | TRUE |
| `'ABC' = 'abc'` | FALSE |
| `'10' < '9'` | TRUE |
| `'' < 'A'` | TRUE |
| `'AB' < 'ABC'` | TRUE |

When comparing user-entered codes, normalize first (trim and convert case) so spurious differences do not cause failed matches.

---

### Wide Strings in Practice

**When to use `WSTRING`**

- Operator text in languages needing non-Latin scripts (Cyrillic, Greek, Chinese, Japanese, Korean, Arabic, Hebrew).
- Exchange with Unicode-based systems (OPC UA `String` is UTF-8, but many HMI and Windows runtimes use UTF-16 internally).
- Multilingual alarm texts or recipe names.

**Considerations**

- Memory doubles: 2 bytes per character plus header or terminator.
- Function availability varies. Not every platform supports every string function for `WSTRING`.
- Literals use double quotes (`"text"`) in IEC syntax.
- Source file encoding matters: the engineering tool must save and download the project with a Unicode-capable encoding so literal text is not corrupted.
- Many PLC platforms have **no `WSTRING` at all** (for example, classic Rockwell Logix tags). Multilingual text is then usually handled in the HMI using language tables, with the PLC sending only numeric message IDs.

**Message ID pattern**

Sending a numeric ID is often more robust than sending text from the PLC:

```iecst
(* PLC side: send a code, HMI looks up localized text *)
AlarmCode := 1042;
```

This avoids encoding issues, reduces memory, shortens communication frames, and lets the HMI present translations without a PLC program change.

**Example: bytes in a communication frame**

An alarm text of 20 characters:

| Representation | Bytes |
| --- | --- |
| `STRING` (Latin-1) | 20 (plus header or terminator) |
| `WSTRING` (UTF-16) | 40 (plus header or terminator) |
| Numeric message ID (`UINT`) | 2 |

---

### Data Exchange Considerations

When strings cross a boundary (PLC to PLC, HMI, SCADA, database, barcode scanner, printer, OPC UA, MQTT, Modbus), agree on:

1. **Encoding** (ASCII, Latin-1, UTF-8, UTF-16)
2. **Length convention** (null terminator, length header, fixed width padded with spaces or zeros, or delimiter such as CR/LF)
3. **Maximum length** at each end
4. **Byte order** for `WSTRING` (UTF-16 big-endian versus little-endian)
5. **Padding rule** for fixed-width fields
6. **Character set restrictions** (for example, protocols that allow only printable ASCII)

#### Modbus text registers

A 16-bit holding register holds two characters. Devices differ in which character goes in the high byte. For the text `'AB'`:

| Convention | Register value |
| --- | --- |
| First character in high byte | `16#4142` |
| First character in low byte | `16#4241` |

**Example: packing text into registers**

The register count needed for $L$ characters is:

$$N_{reg} = \left\lceil \frac{L}{2} \right\rceil$$

For `'HELLO'` ($L = 5$): $N_{reg} = 3$ registers. With high-byte-first order:

| Register | Characters | Value |
| --- | --- | --- |
| 1 | `'HE'` | `16#4845` |
| 2 | `'LL'` | `16#4C4C` |
| 3 | `'O'` plus padding `00` | `16#4F00` |

#### S7 versus null-terminated exchange

Copying a Siemens `STRING` (with its 2-byte header) directly into a CODESYS `STRING` shifts the characters by 2 bytes and misses the terminator, producing garbled output. Convert through a byte array of the character data, then rebuild the header or terminator on the receiving side.

#### Serial protocol framing

Instrument protocols often wrap text: a start character (`STX`, 16#02), the payload, a checksum, and an end character (`ETX`, 16#03) or CR/LF. Build the frame with escape codes:

```iecst
sFrame := CONCAT('$02', CONCAT(sPayload, '$03'));    (* STX payload ETX *)
```

---

### Parsing Flow

```mermaid
flowchart TD
    A[Receive raw bytes] --> B[Copy into byte buffer with length check]
    B --> C[Convert to STRING with explicit length]
    C --> D[Trim CR/LF/space/null]
    D --> E{Length within expected range?}
    E -- No --> F[Reject frame, count error]
    E -- Yes --> G[Locate delimiters with FIND]
    G --> H[Extract fields with MID / LEFT / RIGHT]
    H --> I{Field text valid for numeric conversion?}
    I -- No --> F
    I -- Yes --> J[Convert with STRING_TO_REAL / STRING_TO_INT]
    J --> K[Range-check value and publish]
```

---

### Performance and Resource Considerations

- String operations copy memory and loop over characters, so cost grows with length. Concatenating in a loop is $O(n^2)$ in total copied characters if each step copies the entire result.
- Avoid string functions in fast cyclic tasks or every scan. Trigger them on events (rising edge of a request, a new message).
- Use **fixed-size byte arrays** and index-based processing for high-throughput parsing.
- Preallocate string variables with suitable capacity instead of using the maximum default for many tags.
- On controllers without a hardware floating-point unit, `REAL_TO_STRING` and `STRING_TO_REAL` can be especially slow. [Inference] Measure scan time impact on the target.
- Online monitoring of long strings in engineering tools or HMIs may be truncated in the display even when the variable holds the full text.

**Example: cost of repeated concatenation**

Appending a 10-character piece to a result 20 times copies up to:

$$\sum_{k=1}^{20} 10k = 10 \cdot \frac{20 \cdot 21}{2} = 2100 \text{ characters}$$

instead of 200 if the pieces were written directly into a buffer at known offsets.

---

### Worked Example: Barcode Parser

**Problem.** A barcode scanner sends `'P=ABC123;Q=0042;L=B7$R$L'`. Extract the part number `P`, the quantity `Q` (as an integer), and the location `L`. Reject frames that are too long or missing fields.

```iecst
FUNCTION_BLOCK FB_BarcodeParse
VAR_INPUT
    Raw : STRING(60);
END_VAR
VAR_OUTPUT
    PartNo   : STRING(12);
    Qty      : INT;
    Location : STRING(6);
    Valid    : BOOL;
END_VAR
VAR
    s        : STRING(60);
    pP, pQ, pL, pSemi1, pSemi2 : INT;
    sQty     : STRING(8);
END_VAR

Valid := FALSE;
s := Raw;

(* Trim trailing CR/LF *)
WHILE (LEN(s) > 0) AND ((RIGHT(s, 1) = '$R') OR (RIGHT(s, 1) = '$L')) DO
    s := LEFT(s, LEN(s) - 1);
END_WHILE

IF (LEN(s) = 0) OR (LEN(s) > 50) THEN RETURN; END_IF

pP := FIND(s, 'P=');
pQ := FIND(s, ';Q=');
pL := FIND(s, ';L=');

IF (pP = 0) OR (pQ = 0) OR (pL = 0) OR (NOT ((pP < pQ) AND (pQ < pL))) THEN
    RETURN;
END_IF

PartNo   := MID(s, pQ - (pP + 2), pP + 2);                       (* characters after 'P=' up to ';Q=' *)
sQty     := MID(s, pL - (pQ + 3), pQ + 3);                       (* characters after ';Q=' up to ';L=' *)
Location := RIGHT(s, LEN(s) - (pL + 2));                         (* characters after ';L=' *)

IF IsIntegerText(sQty) THEN
    Qty   := STRING_TO_INT(sQty);
    Valid := (LEN(PartNo) > 0) AND (LEN(Location) > 0) AND (Qty >= 0);
END_IF
END_FUNCTION_BLOCK
```

**Output**

For `Raw = 'P=ABC123;Q=0042;L=B7$R$L'`:

| Intermediate | Value |
| --- | --- |
| After trimming | `'P=ABC123;Q=0042;L=B7'` |
| `pP`, `pQ`, `pL` | 1, 9, 16 |
| `PartNo` | `'ABC123'` |
| `sQty` | `'0042'` |
| `Qty` | 42 |
| `Location` | `'B7'` |
| `Valid` | TRUE |

Position check: `'P=ABC123'` occupies positions 1 to 8, so `;Q=` begins at position 9. `;Q=0042` occupies positions 9 to 15, so `;L=` begins at 16. `PartNo` takes $9 - (1 + 2) = 6$ characters starting at position 3, and `sQty` takes $16 - (9 + 3) = 4$ characters starting at position 12. `Location` takes $20 - (16 + 2) = 2$ characters.

---

### Testing Strategies

1. **Empty and single-character strings**, including `''`.
2. **Capacity boundary:** strings of exactly the maximum length, and one character beyond it.
3. **Special characters:** CR, LF, tab, null bytes, quotes, and the dollar sign.
4. **Encoding tests:** accented letters, symbols outside Latin-1, and (where supported) surrogate pairs. Verify round-trip through HMI, database, and back.
5. **Malformed input:** missing delimiters, extra delimiters, non-numeric fields, leading and trailing whitespace.
6. **Off-by-one checks:** verify 1-based positions in `MID`, `FIND`, `INSERT`, `DELETE`, and `REPLACE`.
7. **Cross-platform exchange:** send a known string (for example, `'ABC'`) and inspect the raw bytes on the receiving side to confirm the header, terminator, and byte order.
8. **Performance:** measure scan time with maximum-length strings and worst-case parsing.

---

### Common Pitfalls

- Treating string positions as 0-based when the standard functions are 1-based.
- Declaring a destination too small and losing text silently (or faulting the CPU) on concatenation.
- Forgetting that the default string size can be large (for example, 254 characters on Siemens) and consuming memory unnecessarily.
- Assuming `LEN` counts characters when the content is UTF-8 in a `STRING` (it counts bytes).
- Mixing up the argument order of `MID`, `INSERT`, `DELETE`, and `REPLACE` between IEC and vendor versions.
- Comparing strings with different case or stray trailing CR/LF or spaces.
- Using `STRING_TO_INT` or `STRING_TO_REAL` on unvalidated text.
- Copying strings across platforms without adjusting for length headers or null terminators.
- Assuming `REAL_TO_STRING` produces a particular number format or decimal separator.
- Using `STRING` for non-Latin text, producing garbled characters on HMIs.
- Placing heavy string processing inside a fast cyclic task.
- Overlooking byte order in Modbus text registers and in UTF-16 data.
- Writing a string longer than a communication frame allows, and truncating the frame.

---

### Best Practices Checklist

- Declare string capacities explicitly based on realistic maximum lengths.
- Check lengths before concatenation, copy, and insertion, and expose a "truncated" or "error" flag.
- Pick one encoding for each interface, and document it along with the length convention, padding, and byte order.
- Use numeric message IDs and HMI language tables for multilingual text when possible, and use `WSTRING` only where the platform and interface support it.
- Trim and normalize incoming text (CR/LF, spaces, nulls, case) before comparison or conversion.
- Validate text before numeric conversion, and range-check the converted values.
- Isolate raw-memory and byte-array conversions in a single, documented function block per platform.
- Trigger string work on events rather than every scan, and keep string-handling code out of fast tasks.
- Test boundary lengths, special characters, malformed frames, and cross-system round trips.
- Verify the platform's string layout, default and maximum sizes, function argument order, encoding behavior, and overflow handling in the manufacturer's documentation, since these differ by vendor, model, and firmware.

---

**Conclusion**

Strings and wide strings let PLC programs handle human-readable text and text-based protocols, but they sit on top of fixed-size memory, implementation-specific layouts, and encoding choices that are easy to get wrong. Reliable use depends on declaring appropriate capacities, respecting 1-based positions and platform-specific function semantics, choosing and documenting encodings, validating and normalizing text before conversion, and handling truncation and overflow deliberately. Where multilingual text or high throughput is required, numeric message IDs, `WSTRING`, or byte-array processing can be better choices. Each design should be verified against the target controller's documentation.

**Related Topics**

- `CHAR` and `WCHAR` single-character types and character codes
- ASCII, Unicode, UTF-8, and UTF-16 encodings
- Byte arrays, unions, and memory overlays
- Serial communication and ASCII protocols (Modbus ASCII, scanners, printers)
- BCD encoding and number-to-text conversion
- Endianness and word order in industrial protocols
- JSON, XML, and CSV handling on PLCs
- HMI text lists, alarm messages, and multilingual projects
- Arrays and structures containing strings
- Checksums and frame validation (LRC, CRC) for text protocols