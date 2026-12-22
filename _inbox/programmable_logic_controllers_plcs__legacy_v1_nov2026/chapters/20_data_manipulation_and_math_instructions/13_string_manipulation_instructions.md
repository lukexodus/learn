## String Manipulation Instructions


### Overview

A **string** is an ordered sequence of characters stored in PLC memory, usually as ASCII (one byte per character). **String manipulation instructions** create, copy, measure, search, slice, combine, compare, and convert strings so that a PLC can handle barcodes, serial device messages, operator text, recipe names, file names, log entries, and protocol frames.

Strings differ from numeric types in several ways:

- They have a **maximum length** (capacity) fixed at declaration, and a **current length** that changes at runtime.
- They are stored in different layouts depending on the platform (length-prefixed, null-terminated, or fixed-size with padding).
- Operations on them take more scan time than numeric operations and scale with the number of characters processed.
- Most operations are position-based, and the position base (0 or 1) varies by platform.

**Key Points**

- Know the string's layout and capacity before using any instruction. Writing past the capacity either truncates silently or raises a fault, depending on the platform.
- Position numbering is 1-based in IEC 61131-3 functions (`MID`, `FIND`, `INSERT`, `DELETE`) and 0-based in many vendor instructions. Verify each one.
- Conversion between strings and numbers (`DTOS`, `STOD`, `STRING_TO_INT`, and similar) is the most common source of runtime errors. Always validate the string content before converting.
- Never assume a received string is well-formed. Check its length, terminator, and character range first.
- String instruction names and behavior vary across vendors and firmware versions. Treat the examples here as representative and confirm details in the controller's instruction reference.

### Typical Applications

| Application | Operations used |
| --- | --- |
| Barcode and 2D code parsing | `LEN`, `MID`, `FIND`, string-to-number conversion |
| Serial instrument and scale messages (RS-232/485 ASCII) | `FIND`, `MID`, `DELETE`, string-to-real conversion |
| Building outgoing commands and labels | `CONCAT`, `INSERT`, number-to-string conversion |
| Operator messages and HMI text | `CONCAT`, `LEFT`, `RIGHT`, `REPLACE` |
| Log and report lines (timestamp, ID, value) | `CONCAT`, number-to-string with formatting |
| Recipe and product name handling | `COMPARE` (equality), `UPPER`, `LOWER` |
| Protocol framing (STX, ETX, checksums) | `CONCAT`, character-code access, `XOR` over characters |
| File name generation for data logging | `CONCAT`, date/time-to-string |

### String Storage Models

```mermaid
flowchart TD
    A["String storage models"] --> B["Length-prefixed"]
    A --> C["Null-terminated"]
    A --> D["Fixed-size, space padded"]
    B --> B1["Allen-Bradley Logix 5000 STRING: LEN DINT plus DATA SINT array"]
    B --> B2["Siemens S7 STRING: max-length byte, current-length byte, characters"]
    C --> C1["CODESYS and many IEC runtimes: characters followed by NUL"]
    D --> D1["Register-based devices: ASCII packed two characters per 16-bit word"]
```

| Platform | Typical string representation | Default capacity | Notes |
| --- | --- | --- | --- |
| Allen-Bradley Logix 5000 | `STRING` structure: `.LEN` (DINT) and `.DATA` (SINT[82]) | 82 characters | Custom string types with other sizes can be defined |
| Allen-Bradley SLC 500 / MicroLogix | `ST` file element: 1 length word plus 41 words (82 characters) | 82 characters | Two characters per word, with byte order specific to the platform |
| Siemens S7-1200/1500 | `String` (max 254 characters, 2 header bytes) and `WString` (16-bit characters) | 254 characters | Default is 254 unless declared as `String[n]` |
| Siemens S7-300/400 | `STRING[n]` with the same header concept | 254 characters |  |
| CODESYS and IEC 61131-3 runtimes | `STRING[n]`, `WSTRING[n]` | 80 characters by default in many implementations | Null terminator makes the effective capacity $n$ characters plus 1 byte |
| Mitsubishi MELSEC | Character data in word devices, terminated with a null (16#00) | Depends on the model | Dedicated string instructions (such as `$MOV`, `$+`, `LEN`, `RIGHT`, `LEFT`, `MIDR`) exist on many series |
| Omron CS/CJ | ASCII in channels, with string instructions (`MOV$`, `+$`, `LEFT$`, `RIGHT$`, `MID$`, `FIND$`, `LEN$`) | Depends on the model | Verify the term for the exact CPU unit |

Treat the defaults above as typical values that can differ by firmware, software version, or project setting.

### Core Instruction Set

| Category | Function | Typical IEC name | Typical vendor equivalents |
| --- | --- | --- | --- |
| Measure | Number of characters in a string | `LEN` | `LEN`, `LEN$` |
| Copy | Move or assign a string | `:=` assignment | `MOV$`, `$MOV`, `COP`, `CPS`, `MOV` |
| Extract left | First $n$ characters | `LEFT` | `LEFT`, `LEFT$`, `MID` |
| Extract right | Last $n$ characters | `RIGHT` | `RIGHT`, `RIGHT$`, `MID` |
| Extract middle | $n$ characters starting at position $p$ | `MID` | `MID`, `MID$`, `MIDR` |
| Join | Append one string to another | `CONCAT` | `CONCAT`, `ASCII Concatenate (ACB)`, `+$` |
| Insert | Insert a string at a position | `INSERT` | `INSERT`, `INS` |
| Delete | Remove $n$ characters at a position | `DELETE` | `DELETE`, `DEL` |
| Replace | Overwrite $n$ characters at a position | `REPLACE` | `REPLACE` |
| Search | Position of the first occurrence of a substring (0 if not found in IEC) | `FIND` | `FIND`, `FIND$`, `INSTR`, `ASCII String Search (ASR)`, `ASCII Test for Buffer Line` |
| Compare | Equality and ordering | `EQ`, `NE`, `GT`, `LT` | `EQU`, `NEQ`, `CMP`, `COMPARE` |
| Case conversion | Upper or lower case | Library function | `UPPER`, `LOWER`, `UCASE`, `LCASE` |
| Convert to number | Parse digits into numeric | `STRING_TO_INT`, `STRING_TO_REAL` | `STOD`, `STOR`, `STR_TO_INT`, `VAL`, `ASCII to Integer (ASC)` |
| Convert to string | Format a number as text | `INT_TO_STRING`, `REAL_TO_STRING` | `DTOS`, `RTOS`, `INT_TO_STR`, `STR`, `ASCII to String` |
| Character code | ASCII code of a character, or a character from a code | Library or array access | Access to `.DATA[n]` on Logix, `CHR`/`ASC` on some platforms |

### Position Arithmetic

Let a string have length $L$, positions numbered from 1 (IEC convention). The functions behave as follows:

$$\text{LEFT}(S, n) = S[1 \ldots \min(n, L)]$$



$$\text{RIGHT}(S, n) = S[L - \min(n, L) + 1 \ldots L]$$



$$\text{MID}(S, n, p) = S[p \ldots \min(p + n - 1, L)]$$

The resulting length after common operations:

$$L_{concat} = L_1 + L_2$$



$$L_{insert} = L_1 + L_2 \quad (\text{if no truncation})$$



$$L_{delete} = L - \min(n, L - p + 1)$$

If the result length exceeds the capacity $C$ of the destination, truncation or an error occurs:

$$L_{stored} = \min(L_{result}, C)$$

For a null-terminated string with a byte array of size $B$, the usable characters are:

$$C = B - 1$$

For ASCII packed two characters per 16-bit word, the number of words needed for $L$ characters is:

$$N_{words} = \left\lceil \frac{L}{2} \right\rceil$$

### Operation Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 270" width="720" height="270" role="img">
<title>String Operations on "LOT-4821" (svg_diagram)</title>
<rect x="0" y="0" width="720" height="270" fill="#ffffff" stroke="#999999" />
<text x="360" y="24" text-anchor="middle" font-family="Arial" font-size="16" font-weight="bold" fill="#111111">String Operations on "LOT-4821" (svg_diagram)</text>
<text x="20" y="54" font-family="Arial" font-size="13" fill="#111111">Source string S (L = 8), positions are 1-based:</text>
<rect x="40" y="64" width="50" height="36" fill="#cde7ff" stroke="#333333" />
<rect x="90" y="64" width="50" height="36" fill="#cde7ff" stroke="#333333" />
<rect x="140" y="64" width="50" height="36" fill="#cde7ff" stroke="#333333" />
<rect x="190" y="64" width="50" height="36" fill="#ffe3b3" stroke="#333333" />
<rect x="240" y="64" width="50" height="36" fill="#d9f2d0" stroke="#333333" />
<rect x="290" y="64" width="50" height="36" fill="#d9f2d0" stroke="#333333" />
<rect x="340" y="64" width="50" height="36" fill="#d9f2d0" stroke="#333333" />
<rect x="390" y="64" width="50" height="36" fill="#d9f2d0" stroke="#333333" />
<text x="65" y="88" text-anchor="middle" font-family="Courier New" font-size="18" fill="#111111">L</text>
<text x="115" y="88" text-anchor="middle" font-family="Courier New" font-size="18" fill="#111111">O</text>
<text x="165" y="88" text-anchor="middle" font-family="Courier New" font-size="18" fill="#111111">T</text>
<text x="215" y="88" text-anchor="middle" font-family="Courier New" font-size="18" fill="#111111">-</text>
<text x="265" y="88" text-anchor="middle" font-family="Courier New" font-size="18" fill="#111111">4</text>
<text x="315" y="88" text-anchor="middle" font-family="Courier New" font-size="18" fill="#111111">8</text>
<text x="365" y="88" text-anchor="middle" font-family="Courier New" font-size="18" fill="#111111">2</text>
<text x="415" y="88" text-anchor="middle" font-family="Courier New" font-size="18" fill="#111111">1</text>
<text x="65" y="116" text-anchor="middle" font-family="Arial" font-size="11" fill="#111111">1</text>
<text x="115" y="116" text-anchor="middle" font-family="Arial" font-size="11" fill="#111111">2</text>
<text x="165" y="116" text-anchor="middle" font-family="Arial" font-size="11" fill="#111111">3</text>
<text x="215" y="116" text-anchor="middle" font-family="Arial" font-size="11" fill="#111111">4</text>
<text x="265" y="116" text-anchor="middle" font-family="Arial" font-size="11" fill="#111111">5</text>
<text x="315" y="116" text-anchor="middle" font-family="Arial" font-size="11" fill="#111111">6</text>
<text x="365" y="116" text-anchor="middle" font-family="Arial" font-size="11" fill="#111111">7</text>
<text x="415" y="116" text-anchor="middle" font-family="Arial" font-size="11" fill="#111111">8</text>
<text x="20" y="150" font-family="Courier New" font-size="13" fill="#111111">LEN(S) = 8</text>
<text x="20" y="170" font-family="Courier New" font-size="13" fill="#111111">LEFT(S, 3) = 'LOT'</text>
<text x="20" y="190" font-family="Courier New" font-size="13" fill="#111111">RIGHT(S, 4) = '4821'</text>
<text x="20" y="210" font-family="Courier New" font-size="13" fill="#111111">MID(S, 4, 5) = '4821'</text>
<text x="20" y="230" font-family="Courier New" font-size="13" fill="#111111">FIND(S, '-') = 4</text>
<text x="20" y="250" font-family="Courier New" font-size="13" fill="#111111">DELETE(S, 4, 1) = 'LOT4821' INSERT(S, 'A', 3) = 'LOAT-4821'</text>
</svg>

### Processing Flow for Received Data

```mermaid
flowchart TD
    A["Receive ASCII message into buffer"] --> B{"Length within limits?"}
    B -->|"No"| X["Reject and raise alarm"]
    B -->|"Yes"| C{"Start and end delimiters found?"}
    C -->|"No"| X
    C -->|"Yes"| D["Strip delimiters with DELETE or MID"]
    D --> E["Locate field separators with FIND"]
    E --> F["Extract each field with MID"]
    F --> G{"Field content valid?"}
    G -->|"No"| X
    G -->|"Yes"| H["Convert text to numeric"]
    H --> I["Range check and store in tags"]
```

### Example 1: Length, Extract, and Concatenate (IEC Structured Text)

**Example**

```iecst
PROGRAM PRG_StringBasics
VAR
    Source    : STRING[40] := 'LOT-4821';
    Prefix    : STRING[10];
    Number    : STRING[10];
    Combined  : STRING[40];
    Len       : INT;
    DashPos   : INT;
END_VAR

Len     := LEN(Source);                          // 8
Prefix  := LEFT(IN := Source, L := 3);           // 'LOT'
Number  := RIGHT(IN := Source, L := 4);          // '4821'
DashPos := FIND(IN1 := Source, IN2 := '-');      // 4

Combined := CONCAT(Prefix, '/');
Combined := CONCAT(Combined, Number);            // 'LOT/4821'
END_PROGRAM
```

**Output**

| Variable | Value |
| --- | --- |
| `Len` | 8 |
| `Prefix` | `LOT` |
| `Number` | `4821` |
| `DashPos` | 4 |
| `Combined` | `LOT/4821` |

Parameter names such as `IN`, `L`, `IN1`, and `IN2` follow the IEC 61131-3 standard function signatures, and some runtimes use positional-only arguments or slightly different names.

### Example 2: Parsing a Delimited Scale Message

**Scenario:** A scale sends `ST,GS,+012.34,kg` followed by carriage return and line feed. The PLC needs the status code, the weight as a REAL, and the unit.

```iecst
PROGRAM PRG_ParseScale
VAR
    Msg       : STRING[80] := 'ST,GS,+012.34,kg';
    Work      : STRING[80];
    Status    : STRING[4];
    Weight_S  : STRING[16];
    Unit_S    : STRING[8];
    Weight    : REAL;
    P         : INT;
    Valid     : BOOL;
END_VAR

Valid := FALSE;
Work  := Msg;

// Field 1: status (up to first comma)
P := FIND(Work, ',');
IF P > 1 THEN
    Status := LEFT(Work, P - 1);
    Work   := DELETE(Work, P, 1);        // remove status and its comma
    Work   := DELETE(Work, 0, 0);        // placeholder: see note below
END_IF
END_PROGRAM
```

The `DELETE` form above removes characters by position, so a clearer approach is to extract the remainder with `RIGHT`:

```iecst
PROGRAM PRG_ParseScale2
VAR
    Msg      : STRING[80] := 'ST,GS,+012.34,kg';
    Rest     : STRING[80];
    Field1   : STRING[8];
    Field2   : STRING[8];
    Field3   : STRING[16];
    Field4   : STRING[8];
    P        : INT;
    Weight   : REAL;
    Valid    : BOOL;
END_VAR

Valid := FALSE;
Rest  := Msg;

P := FIND(Rest, ',');
IF P > 0 THEN
    Field1 := LEFT(Rest, P - 1);
    Rest   := RIGHT(Rest, LEN(Rest) - P);
END_IF

P := FIND(Rest, ',');
IF P > 0 THEN
    Field2 := LEFT(Rest, P - 1);
    Rest   := RIGHT(Rest, LEN(Rest) - P);
END_IF

P := FIND(Rest, ',');
IF P > 0 THEN
    Field3 := LEFT(Rest, P - 1);
    Field4 := RIGHT(Rest, LEN(Rest) - P);
    Weight := STRING_TO_REAL(Field3);    // '+012.34' -> 12.34
    Valid  := (Field1 = 'ST');
END_IF
END_PROGRAM
```

**Output**

| Variable | Value |
| --- | --- |
| `Field1` | `ST` |
| `Field2` | `GS` |
| `Field3` | `+012.34` |
| `Field4` | `kg` |
| `Weight` | 12.34 |
| `Valid` | TRUE |

Behavior of `STRING_TO_REAL` with a leading `+` sign, leading zeros, or invalid characters is implementation-defined. Test the conversion on the target runtime and add validation before relying on it.

### Example 3: Building an Outgoing Label String (Logix 5000)

In Logix 5000, the `STRING` type stores a length in `.LEN` and characters in `.DATA`. Common string instructions are `CONCAT` (ASCII Concatenate on SLC, `CONCAT` string instruction in Logix), `MID`, `INSERT`, `DELETE`, `FIND`, `DTOS`, `STOD`, `STOR`, `RTOS`, `UPPER`, and `LOWER`.

```plaintext
// Tags:
//   Prefix       STRING   'LOT-'
//   BatchNum     DINT     4821
//   BatchStr     STRING
//   LabelText    STRING

// Rung 1: convert the number to text
DTOS(BatchNum, BatchStr);

// Rung 2: join prefix and number
CONCAT(Prefix, BatchStr, LabelText);     // 'LOT-4821'

// Rung 3: extract the last four characters
MID(LabelText, 4, 5, Lot_Digits);        // source, quantity, start position, destination
```

For `MID` in Logix 5000, the start position is 1-based, the quantity is the number of characters, and the result is stored in the destination string. Check the instruction help for your controller family and software version, because operand order and position base can differ from SLC 500 and PLC-5 string instructions.

**Output**

| Tag | Value |
| --- | --- |
| `BatchStr` | `4821` |
| `LabelText` | `LOT-4821` |
| `LabelText.LEN` | 8 |

### Example 4: Reading and Writing Characters Directly

A string can also be treated as an array of character codes when low-level access is needed, for example to compute a checksum or detect a control character. In Logix 5000, characters are stored in `StringTag.DATA[i]` as SINT values, with `0` as the first index.

```plaintext
// Compute an XOR checksum over a received string
// Msg : STRING   i : DINT   Checksum : SINT

Checksum := 0;
FOR i := 0 TO Msg.LEN - 1 DO
    Checksum := Checksum XOR Msg.DATA[i];
END_FOR
```

**Checksum math**

$$CS = \bigoplus_{i=0}^{L-1} c_i$$

where $c_i$ is the ASCII code of the character at index $i$ and $\oplus$ is bitwise exclusive-OR.

**Example result:** The string `AB` has codes 65 (16#41) and 66 (16#42), so $CS = 16\#41 \oplus 16\#42 = 16\#03$.

To write a control character into a string, assign the code into `.DATA[n]` and then update `.LEN`. Forgetting to update the length leaves the new character invisible to string instructions.

### Example 5: Number-to-String Formatting

Numeric-to-text conversion usually needs control over padding, decimal places, and sign.

```iecst
FUNCTION F_PadLeft : STRING[20]
VAR_INPUT
    Text  : STRING[20];
    Width : INT;
    Pad   : STRING[1];    // for example '0'
END_VAR
VAR
    Result : STRING[20];
END_VAR

Result := Text;
WHILE LEN(Result) < Width DO
    Result := CONCAT(Pad, Result);
END_WHILE
F_PadLeft := Result;
END_FUNCTION
```

```iecst
// Usage: build a 6-digit zero-padded serial number
Serial_S := F_PadLeft(Text := DINT_TO_STRING(Serial), Width := 6, Pad := '0');
// Serial = 47  ->  '000047'
```

The `WHILE` loop terminates because each pass adds one character and the width is bounded. Always guard against a `Width` that is larger than the declared string capacity, or the loop can run until truncation prevents the length from growing, which would produce an infinite loop on some platforms.

**Fixed-decimal real conversion**

To print a REAL with $d$ decimals using integer arithmetic (to avoid platform-specific `REAL_TO_STRING` formats):

$$I = \text{round}(R \cdot 10^{d})$$

Text is then the integer part $\lfloor I / 10^{d} \rfloor$, a decimal point, and the zero-padded remainder $I \bmod 10^{d}$.

**Example:** $R = 12.3456$, $d = 2$ gives $I = 1235$, so the text is `12.35`.

### Example 6: String Comparison and Case Handling

```iecst
// Equality (case-sensitive in most implementations)
Match := (Scanned = 'ABC123');

// Case-insensitive comparison using UPPER on both sides (library function)
Match := (UPPER(Scanned) = UPPER(Expected));
```

| Comparison | Typical rule |
| --- | --- |
| `=` / `<>` | Compare character by character and consider length |
| `<` / `>` | Compare ASCII codes from the first character, with the shorter string ordered first when it is a prefix |
| Case | ASCII codes of upper case (65–90) and lower case (97–122) differ by 32, so `'a'` is greater than `'Z'` |
| Trailing spaces | Whether `'AB'` equals `'AB '` is platform-dependent for padded strings [Inference: verify on the target runtime] |

The case difference is expressed as:

$$c_{lower} = c_{upper} + 32 = c_{upper} \vee 16\#20$$

### Example 7: Mitsubishi and Omron Style (Representative Syntax)

```plaintext
// Mitsubishi (illustrative): string move, concatenate, length
$MOV  "LOT-"  D100         // load a literal string into D100 onward
$+    "4821"  D100         // append text to the string at D100
LEN   D100    D200         // D200 = number of characters

// Omron (illustrative): string move, find, left/right
MOV$  D100  D200           // copy string
FIND$ D100  D300  D400     // search for a substring, result in D400
LEFT$ D100  #0003 D500     // first 3 characters
```

These listings show the general shape of vendor instructions. Operand order, terminators, and required string-header words depend on the PLC series and programming software, so confirm each in the reference manual.

### Handling Special and Non-Printing Characters

| Character | ASCII (decimal) | ASCII (hex) | Typical use |
| --- | --- | --- | --- |
| STX | 2 | 16#02 | Start of text in framed protocols |
| ETX | 3 | 16#03 | End of text |
| LF | 10 | 16#0A | Line feed |
| CR | 13 | 16#0D | Carriage return, common message terminator |
| Space | 32 | 16#20 | Padding |
| `0`–`9` | 48–57 | 16#30–16#39 | Digits |
| `A`–`Z` | 65–90 | 16#41–16#5A | Upper case |
| `a`–`z` | 97–122 | 16#61–16#7A | Lower case |
| NUL | 0 | 16#00 | Terminator in null-terminated strings |

Many editors do not accept control characters as literals. IEC 61131-3 defines escape forms such as `$R` (CR), `$L` (line feed), `$N` (newline), `$T` (tab), and `$$` (dollar sign), for example `'OK$R$L'`. Support for these escapes depends on the runtime. Where they are not supported, build the character by writing its code into the character array.

**Digit conversion by hand**

A single digit character converts to its numeric value, and back, by an offset of 48:

$$d = c - 48 \qquad c = d + 48$$

Parsing a decimal integer from characters $c_0 \ldots c_{L-1}$:

$$V = \sum_{i=0}^{L-1} (c_i - 48) \cdot 10^{L-1-i}$$

**Example:** `'4821'` gives $4 \cdot 10^3 + 8 \cdot 10^2 + 2 \cdot 10 + 1 = 4821$.

### Validation Pattern Before Conversion

```iecst
FUNCTION F_IsDigits : BOOL
VAR_INPUT
    Text : STRING[40];
END_VAR
VAR
    i    : INT;
    Code : BYTE;
END_VAR

F_IsDigits := (LEN(Text) > 0);
FOR i := 1 TO LEN(Text) DO
    Code := STRING_TO_BYTE(MID(Text, 1, i));     // code of character i
    IF (Code < 16#30) OR (Code > 16#39) THEN
        F_IsDigits := FALSE;
        EXIT;
    END_IF
END_FOR
END_FUNCTION
```

`STRING_TO_BYTE` on a one-character string returns the ASCII code in several IEC runtimes, but this is an implementation-specific behavior [Inference: verify on the target platform]. Direct array access (`Text[i]` in CODESYS style, or `.DATA[n]` on Logix) is an alternative.

### Performance and Memory Considerations

| Factor | Effect | Mitigation |
| --- | --- | --- |
| String instructions on long strings | Execution time grows roughly with the number of characters, $t \approx t_0 + k \cdot L$ [Inference: platform-dependent] | Use shorter string types, and run parsing only when new data arrives |
| String operations in every scan | Wastes scan time | Trigger with a one-shot or data-ready flag |
| Large string arrays | Consume significant memory (each default Logix `STRING` is about 88 bytes) | Define custom string types with the required size |
| Temporary strings | Extra copies used by intermediate steps | Reuse work tags and avoid redundant copies |
| Continuous task versus periodic task | Long string work in a fast periodic task can cause overruns | Perform string work in a lower-priority continuous task, or split across scans |

### Design Considerations and Best Practices

1. **Declare strings with the smallest sufficient capacity.** Oversized strings waste memory and slow instructions.
2. **Check lengths before every extraction.** Verify that the requested position and count fall inside the string.
3. **Trigger on events.** Run string operations on a rising edge or when a message-complete flag is set.
4. **Check the instruction status.** Many platforms provide an error bit, done bit, or ENO output. Use it to detect truncation, invalid positions, and conversion failures.
5. **Use a single parsing routine per protocol.** Centralize field positions and delimiters as named constants.
6. **Protect against partial messages.** Serial data can arrive in fragments, so wait for the full terminator before parsing.
7. **Strip or handle trailing control characters.** A leftover CR or LF will break string comparisons and numeric conversions.
8. **Do not use strings for logic that numbers can express.** Comparing integers is faster and safer than comparing text.
9. **Sanitize external input.** Treat data from barcodes, HMIs, and networks as untrusted, and range-check numeric results after conversion.
10. **Keep the language and character set in mind.** Standard STRING types are single-byte. Use `WSTRING` or platform Unicode support for non-ASCII text.
11. **Do not use general string processing in safety functions.** Safety logic should use certified safety instructions and fixed data formats.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Result is truncated | Destination capacity is too small | Increase the destination string size, or check the result length first |
| Extracted text is off by one character | Mixed 0-based and 1-based positions | Confirm the base for each instruction, and use named offsets |
| Numeric conversion returns 0 or faults | Non-numeric characters, spaces, or CR/LF in the string | Validate and strip the text before converting |
| `FIND` returns 0 | Substring not present, or case or whitespace mismatch | Test for 0 before using the position |
| String comparison fails with visually identical text | Hidden trailing characters or different lengths | Check `LEN` and print character codes |
| New character does not appear | `.LEN` was not updated after writing to `.DATA` | Update the length value |
| Garbled characters from a drive or meter | Byte order of packed characters in words (high byte first or low byte first) | Swap bytes at the interface |
| Scan time spikes | Many string operations executed each scan | Trigger on events and spread work over scans |
| Special character not recognized | Escape sequence unsupported | Write the character code directly |

### Commissioning Checklist

1. Confirm the string type, capacity, and character encoding for every string tag.
2. Test each instruction with an empty string, a 1-character string, and a maximum-length string.
3. Test boundary positions: start (1), end ($L$), and just past the end ($L + 1$).
4. Test numeric conversion with valid values, negative values, decimals, leading or trailing spaces, and invalid text.
5. Send a message with missing delimiters, extra fields, and overlong content to verify the rejection path.
6. Verify case handling and the treatment of trailing spaces on comparisons.
7. Measure scan time with the longest realistic message at the highest expected message rate.
8. Verify byte order and terminator characters with a real device.

### Practice Exercise

**Problem:** A barcode scanner delivers `PN:BX-0457;QTY:0120;LOT:A7` followed by a carriage return. Extract the part number, quantity (as an integer), and lot code. Reject the message if the quantity field contains non-digit characters or the length exceeds 60 characters.

**Solution outline:**

1. Check `LEN(Msg) <= 60` and that the string starts with `PN:`.
2. Find the first `;` at position $p_1$. The part number is `MID(Msg, p_1 - 4, 4)`, because the text `PN:` occupies positions 1–3.
3. Find `QTY:` with `FIND`. Let its position be $q$, so the quantity text starts at $q + 4$. Find the next `;` at position $p_2$, and extract `MID(Msg, p_2 - (q + 4), q + 4)`.
4. Run `F_IsDigits` on the quantity text. If TRUE, convert with `STRING_TO_INT` (result 120).
5. Find `LOT:`, at position $l$, and take the remainder with `RIGHT(Msg, LEN(Msg) - (l + 3))`.
6. Set a valid flag only when every step succeeds, and raise a parse-error alarm otherwise.

**Worked positions** for `PN:BX-0457;QTY:0120;LOT:A7` (26 characters):

| Item | Position / Value |
| --- | --- |
| First `;` ($p_1$) | 11 |
| Part number | `MID(Msg, 7, 4)` ... correct to `MID(Msg, p_1 - 7, 4)` where text starts at position 4: `BX-0457` is 7 characters starting at position 4, so `MID(Msg, 7, 4)` returns `BX-0457` |
| `QTY:` position ($q$) | 13 |
| Quantity text start | 17 |
| Second `;` ($p_2$) | 21 |
| Quantity text | `MID(Msg, 4, 17)` = `0120` |
| `LOT:` position ($l$) | 23 |
| Lot code | `RIGHT(Msg, 2)` = `A7` |

**Conclusion**

String manipulation instructions let a PLC convert between human-readable text and machine data. A small core set covers most needs: measure (`LEN`), extract (`LEFT`, `RIGHT`, `MID`), combine (`CONCAT`, `INSERT`), edit (`DELETE`, `REPLACE`), search (`FIND`), compare, and convert to and from numbers. Reliable use depends on knowing the platform's storage model, string capacity, and position base, validating every received string before conversion, handling control characters and terminators explicitly, triggering operations on events instead of every scan, and testing boundary cases such as empty, minimum, and maximum-length strings.

**Related Topics**

- ASCII instructions and serial port communication (read, write, line, buffer)
- ASCII character set, control codes, and escape sequences
- Data type conversion instructions (numeric to string and string to numeric)
- Checksum, LRC, and CRC calculation for protocol frames
- Bit packing, byte swapping, and endianness at device interfaces
- Barcode scanner and RFID integration
- Message (MSG) instructions and TCP/UDP socket communication
- Data logging, report generation, and file naming
- Array and buffer handling for received data
- WSTRING and Unicode handling
- Structured Text function block design for reusable parsers
- Scan time management for communication tasks