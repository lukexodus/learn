## String Handling Instructions


String handling instructions let a Programmable Logic Controller (PLC) create, inspect, modify, compare, convert, and transmit text data. A **string** is an ordered sequence of characters (usually 8-bit ASCII or Latin-1, and on some platforms UTF-16 in a separate `WSTRING` type) stored together with a length value or a terminator. Strings appear in PLC programs wherever text meets control logic: barcode and RFID reads, label and marking printers, serial devices (scales, scanners, meters), operator messages and alarm text, recipe and product names, log records, protocol payloads (ASCII Modbus, TCP/UDP text messages, HTTP-style commands), and file or database records.

Instruction names, parameters, string capacity, character indexing, and error behavior vary by manufacturer, platform, and firmware version. Always verify against the instruction reference for the specific controller in use.

### String Fundamentals

#### Data Types

| Type | Description | Notes |
| --- | --- | --- |
| `STRING` | Single-byte character string | IEC 61131-3 default character type; default maximum length is implementation defined (commonly 80 characters in IEC/CODESYS-style systems) |
| `STRING[n]` | String with declared maximum length n | Length declaration syntax varies |
| `WSTRING` | Wide (two-byte) character string | Used for Unicode text on platforms that support it |
| `CHAR` / `WCHAR` | Single character | Available on some platforms |
| `ARRAY OF BYTE` / `USINT` | Raw character buffer | Used for serial and network I/O where no length field exists |

#### Internal Representation

Two common storage models exist:

1. **Length-prefixed:** A length field (current length) is stored alongside the character data. Rockwell Logix `STRING` tags use a `LEN` member (DINT) and a `DATA` array (82 SINT by default). Siemens S7 `STRING` stores a maximum-length byte and a current-length byte before the characters.
2. **Null-terminated:** The string ends at the first 0x00 byte, as in many CODESYS-based systems. [Unverified] Whether the terminator or a length field governs the end of the string depends on the platform.

The memory used by a string is approximately:

$$M = n_{max} + h$$

where $n_{max}$ is the declared maximum character capacity and $h$ is header overhead (for example, 2 bytes on Siemens S7, 4 bytes for the length plus the data array on Logix).

**Key Points**

- **Capacity** is the declared maximum; **length** is the number of characters currently held. Operations that exceed capacity are truncated or produce an error depending on the platform.
- Character positions are usually counted from 1 in IEC string functions (`MID`, `FIND`, `INSERT`, `DELETE`), while array-style access to a character buffer is usually 0-based. Confirm the index base before writing position-dependent logic.
- Declaring oversized strings wastes memory and increases scan time for copy and compare operations.

### Categories of String Instructions

```mermaid
flowchart TD
    A[String Handling Instructions] --> B[Assignment and Copy]
    A --> C[Length and Measurement]
    A --> D[Extraction]
    A --> E[Modification]
    A --> F[Search]
    A --> G[Comparison]
    A --> H[Conversion]
    A --> I[Communication Formatting]
    B --> B1[Move / Assign]
    B --> B2[Clear]
    C --> C1[LEN]
    D --> D1[LEFT]
    D --> D2[RIGHT]
    D --> D3[MID]
    E --> E1[CONCAT]
    E --> E2[INSERT]
    E --> E3[DELETE]
    E --> E4[REPLACE]
    E --> E5[Case change]
    F --> F1[FIND]
    G --> G1[EQ / NE / LT / GT]
    H --> H1[Number to string]
    H --> H2[String to number]
    H --> H3[ASCII / hex conversion]
    I --> I1[Delimiters and framing]
    I --> I2[Checksums]
    I --> I3[Parsing / tokenizing]
```

### Assignment, Copy, and Clear

Assigning one string to another copies the characters and the length. If the source is longer than the destination capacity, the excess characters are usually truncated. Some platforms report an error or set a status bit instead.

**Example**



```
VAR
    part_name : STRING[20];
    label_txt : STRING[40];
END_VAR

part_name := 'Bracket-A12';
label_txt := part_name;         (* copy *)
label_txt := '';                (* clear: empty string, length 0 *)
```

**Output**



```
part_name = 'Bracket-A12'   (length 11)
label_txt = ''               (length 0)
```

**Key Points**

- A string literal is enclosed in single quotes in IEC 61131-3 (`'text'`). Double-quoted literals denote `WSTRING`. Other platforms use different quoting; verify.
- Special characters use the `$` escape in IEC syntax: `$N` (newline), `$R` (carriage return), `$T` (tab), `$L` (line feed), `$$` (dollar sign), `$'` (single quote). Two hex digits after `$` denote a character by code, for example `$0D`.
- Clearing by setting the length to zero may leave old characters in memory on length-prefixed systems; assign an empty string or use the platform's clear function when data must not leak into later operations.

### Length Measurement

`LEN(IN)` returns the number of characters currently in the string.

$$\text{LEN}(s) = \text{number of characters in } s$$

**Example**



```
n := LEN('Conveyor 3');     (* 10, including the space *)
```

**Key Points**

- The length counts characters actually present, not the declared capacity.
- For strings read from external devices, always check `LEN` before extracting fixed-position fields, to avoid reading beyond the received data.

### Extraction Functions

| Function | Purpose | Signature (IEC style) |
| --- | --- | --- |
| `LEFT` | First L characters | `LEFT(IN, L)` |
| `RIGHT` | Last L characters | `RIGHT(IN, L)` |
| `MID` | L characters starting at position P | `MID(IN, L, P)` |

**Example**



```
s := 'LOT2026-0451-A';
a := LEFT(s, 3);          (* 'LOT' *)
b := RIGHT(s, 1);         (* 'A' *)
c := MID(s, 4, 4);        (* '2026' : 4 characters starting at position 4 *)
d := MID(s, 4, 9);        (* '0451'  : 4 characters starting at position 9 *)
```

**Output**



```
a = 'LOT'
b = 'A'
c = '2026'
d = '0451'
```

**Key Points**

- IEC `MID` takes the length first and the start position second. Other vendors reverse or rename the parameters (for example, start then length); check the documentation.
- Requesting more characters than are available generally returns the available characters; requesting a start position beyond the end returns an empty string. [Unverified] Edge-case behavior is platform dependent.
- Fixed-position extraction is fragile if the incoming format may vary. Prefer delimiter-based parsing (see below) for variable-length fields.

### Modification Functions

| Function | Purpose | Signature (IEC style) |
| --- | --- | --- |
| `CONCAT` | Join two strings | `CONCAT(IN1, IN2)` |
| `INSERT` | Insert IN2 into IN1 after position P | `INSERT(IN1, IN2, P)` |
| `DELETE` | Remove L characters starting at position P | `DELETE(IN, L, P)` |
| `REPLACE` | Replace L characters at position P with IN2 | `REPLACE(IN1, IN2, L, P)` |

**Example**



```
s := 'Tank';
s := CONCAT(s, '-01');                 (* 'Tank-01' *)
s := INSERT(s, 'A', 4);                (* 'TankA-01' : inserted after position 4 *)
s := DELETE(s, 1, 5);                  (* 'Tank-01'  : removed 1 char at position 5 *)
s := REPLACE(s, 'B', 2, 3);            (* replaces 2 chars at position 3 with 'B' -> 'TaB-01' *)
```

**Output**



```
CONCAT  -> 'Tank-01'
INSERT  -> 'TankA-01'
DELETE  -> 'Tank-01'
REPLACE -> 'TaB-01'
```

**Key Points**

- Many vendors provide a plain concatenation operator or a multi-argument concatenate instruction (for example, Logix `CONCAT` instruction with source A, source B, and destination, or Siemens `CONCAT` with two inputs). Concatenating many pieces often requires chaining calls.
- If the result exceeds the destination capacity, the result is truncated or an error is flagged. Size destination strings for the worst case.
- Building strings in place (for example, `s := CONCAT(s, x)` on every scan) can quickly fill the capacity and grow scan time. Build message text on demand (on an event), not continuously.

### Search Functions

`FIND(IN1, IN2)` returns the position of the first occurrence of IN2 within IN1, or 0 if it is not found (IEC convention with 1-based positions). Vendors provide similar instructions (for example, Logix `FIND`, Siemens `FIND`, Mitsubishi `INSTR`-style functions).

**Example**



```
s := 'A1,B2,C3';
p := FIND(s, ',');         (* 3 *)
q := FIND(s, 'C');         (* 7 *)
r := FIND(s, 'Z');         (* 0, not found *)
```

**Key Points**

- Search is normally case sensitive. To search without case sensitivity, convert both strings to the same case first.
- To find later occurrences, search in the remaining substring and add the offset:

$$p_{abs} = p_{rel} + \text{offset}$$

### Comparison

Comparison operators (`=`, `<>`, `<`, `>`, `<=`, `>=`) or vendor compare instructions (`EQU`, `NEQ`, `LES`, `GRT` with strings on Logix, `EQ_STRING` on Siemens) compare strings character by character using character codes.

**Key Points**

- Two strings are equal only if they have the same length and the same characters, including spaces. Trailing spaces or a stray carriage return from a device cause mismatches even when the visible text looks identical.
- Ordering uses character codes (for example, ASCII), so uppercase letters (65 to 90) sort before lowercase letters (97 to 122). `'Zebra' < 'apple'` is true under ASCII ordering.
- Strip whitespace and control characters from received data before comparing.

**Example**



```
(* Remove trailing CR/LF from a received string *)
WHILE (LEN(rx) > 0) AND ((RIGHT(rx, 1) = '$R') OR (RIGHT(rx, 1) = '$L')) DO
    rx := DELETE(rx, 1, LEN(rx));
END_WHILE;
```

### Character Codes and ASCII

Character handling uses numeric codes. The most useful ASCII ranges follow.

| Range (decimal) | Hex | Characters |
| --- | --- | --- |
| 0 to 31, 127 | 00 to 1F, 7F | Control characters (NUL, STX=2, ETX=3, LF=10, CR=13, ...) |
| 32 | 20 | Space |
| 48 to 57 | 30 to 39 | Digits `0` to `9` |
| 65 to 90 | 41 to 5A | Uppercase `A` to `Z` |
| 97 to 122 | 61 to 7A | Lowercase `a` to `z` |

**Digit conversions**

$$\text{value} = \text{code} - 48, \qquad \text{code} = \text{value} + 48 \quad (0 \le \text{value} \le 9)$$

**Case conversion** for letters: the difference between lower and upper case is 32 (bit 5).

$$\text{upper} = \text{lower} - 32, \qquad \text{lower} = \text{upper} + 32$$

**Example**



```
(* Convert a character to uppercase using its code *)
c := code_of_char;                       (* e.g., 100 for 'd' *)
IF (c >= 97) AND (c <= 122) THEN
    c := c - 32;                         (* 68 = 'D' *)
END_IF;
```

Many platforms supply built-in `UPPER` / `LOWER` (Siemens `UPPER_STRING`-style, CODESYS library functions, Logix `UPPER` and `LOWER`) so custom code is only needed when they are absent.

### Numeric and String Conversion

#### Number to String

| Direction | Typical functions | Notes |
| --- | --- | --- |
| Integer to string | `INT_TO_STRING`, `DINT_TO_STRING`, Logix `DTOS` | Usually no padding or thousands separators |
| REAL to string | `REAL_TO_STRING`, Logix `RTOS`, Siemens `REAL_TO_STRING` via `Strg_TO_Chars` family or `VAL_STRG` | Precision and notation (fixed or exponent) vary |
| Time/date to string | `TIME_TO_STRING`, `DT_TO_STRING` | Format is implementation defined |

#### String to Number

| Direction | Typical functions | Notes |
| --- | --- | --- |
| String to integer | `STRING_TO_INT`, `STOD` on Logix | Non-numeric text may yield 0 or set an error |
| String to REAL | `STRING_TO_REAL`, `STOR` on Logix | Decimal separator must match the platform's expectation |

**Example**



```
msg := CONCAT('Level = ', REAL_TO_STRING(level));
msg := CONCAT(msg, ' m');

qty := STRING_TO_INT('125');       (* 125 *)
```

**Output** (numeric formatting is platform dependent)



```
msg = 'Level = 3.75 m'
qty = 125
```

**Key Points**

- Validate that a string contains only valid numeric characters before converting; unvalidated conversion of noisy device text silently produces 0 on some platforms.
- For controlled formatting (fixed decimals, leading zeros, right alignment), build the text manually or use a vendor-supplied formatting function.
- Signed values contain a leading `-` or `+`; decimal values contain a single decimal point. Reject strings with multiple points or embedded spaces.

#### Manual Number Parsing

**Example (Structured Text, unsigned integer from digits)**



```
value := 0;
valid := TRUE;
FOR i := 1 TO LEN(s) DO
    c := BYTE_TO_INT(STRING_TO_BYTE(MID(s, 1, i)));   (* code of character i; conversion function is platform dependent *)
    IF (c >= 48) AND (c <= 57) THEN
        value := value * 10 + (c - 48);
    ELSE
        valid := FALSE;
        EXIT;
    END_IF;
END_FOR;
```

The accumulation implements:

$$V_k = 10\,V_{k-1} + d_k$$

For `'472'`: $V_1 = 4$, $V_2 = 47$, $V_3 = 472$.

Guard against overflow of the destination integer type for long digit strings.

#### Number to String, Manual Fixed-Width Formatting

**Example (Zero-padded 5-digit counter)**



```
txt := DINT_TO_STRING(counter);
WHILE LEN(txt) < 5 DO
    txt := CONCAT('0', txt);
END_WHILE;
```

**Output**



```
counter = 42  ->  txt = '00042'
```

### Hexadecimal Conversion

Converting between numeric values and hex text is common for protocol frames and diagnostics.

Nibble to ASCII hex:

$$\text{char} = \begin{cases} n + 48 & 0 \le n \le 9 \\ n + 55 & 10 \le n \le 15 \end{cases}$$

**Example**



```
(* Byte 16#3F to two ASCII characters '3' and 'F' *)
hi := SHR(b, 4) AND 16#0F;      (* 3 *)
lo := b AND 16#0F;              (* 15 *)
(* hi + 48 = 51 ('3'); lo + 55 = 70 ('F') *)
```

Many platforms provide built-in hex conversions such as `WORD_TO_HEX` or Logix `DTOS` with format options. Check for availability before hand coding.

### Parsing Delimited Data

Devices commonly send fields separated by a delimiter such as a comma, semicolon, space, or tab. A tokenizer extracts fields one at a time by locating the delimiter with `FIND` and slicing with `LEFT` and `DELETE` or `MID`.

**Example**

Scale output: `'ST,GS, 12.34,kg'`



```
work := rx;
FOR field := 0 TO 3 DO
    p := FIND(work, ',');
    IF p > 0 THEN
        token[field] := LEFT(work, p - 1);
        work := DELETE(work, p, 1);           (* remove token and comma: DELETE(work, p, 1) removes 1 char at p *)
        work := MID(work, LEN(work), p);      (* platform-dependent slicing; see note *)
    ELSE
        token[field] := work;
        EXIT;
    END_IF;
END_FOR;
```

To avoid ambiguity in string slicing arguments, a clearer approach is to keep a running start position `pos` and slice with `MID`:



```
pos := 1;
FOR field := 0 TO 3 DO
    rest := MID(rx, LEN(rx) - pos + 1, pos);      (* remaining text from pos *)
    p := FIND(rest, ',');
    IF p > 0 THEN
        token[field] := LEFT(rest, p - 1);
        pos := pos + p;                            (* skip token and delimiter *)
    ELSE
        token[field] := rest;
        EXIT;
    END_IF;
END_FOR;
```

**Output**



```
token[0] = 'ST'
token[1] = 'GS'
token[2] = '  12.34'
token[3] = 'kg'
```

The numeric token needs whitespace removed before `STRING_TO_REAL`.

**Key Points**

- Bound every parsing loop with a maximum number of iterations to avoid excessive scan time on malformed input.
- Handle missing fields, extra fields, and empty fields (adjacent delimiters).
- Some platforms provide dedicated split or token instructions (for example, in libraries such as CODESYS string utilities); the behavior differs.

### Serial and Network Text Communication

#### Message Framing

Text protocols mark the boundaries of a message using a start character, an end character, a length, or a timeout.

| Framing method | Description | Example |
| --- | --- | --- |
| Terminator | Message ends with a defined character or pair | CR (`$0D`), CR+LF (`$0D$0A`) |
| Start/end delimiters | Message begins with STX and ends with ETX | `STX ... ETX` (codes 2 and 3) |
| Fixed length | Every message has the same size | 20-byte record |
| Length field | A header states the payload length | Length byte followed by data |
| Timeout | Gap in reception marks the end | Idle time of a few character times |

```mermaid
flowchart LR
    D[Device] --> RX[Receive buffer]
    RX --> FR{Complete frame?}
    FR -- No --> RX
    FR -- Yes --> VL[Validate length and checksum]
    VL --> PA[Parse fields]
    PA --> CV[Convert to numbers]
    CV --> AP[Application logic]
    AP --> TX[Format reply string]
    TX --> D
```

#### Receiving Strings

Serial and TCP receive instructions typically place raw bytes in a buffer (byte array or string) and report the received length. Robust receive logic:

1. Append the received bytes to an accumulating buffer.
2. Search the buffer for the terminator.
3. When found, extract the message, remove it from the buffer, and process it.
4. On buffer-full or timeout without a terminator, discard and raise a fault.

**Example**



```
(* Structured Text: accumulate and frame on CR *)
rx_buf := CONCAT(rx_buf, new_chunk);
p := FIND(rx_buf, '$R');
IF p > 0 THEN
    message := LEFT(rx_buf, p - 1);
    rx_buf  := DELETE(rx_buf, p, 1);      (* remove the message and its terminator, size and slicing adjusted per platform *)
    msg_ready := TRUE;
ELSIF LEN(rx_buf) > 70 THEN
    rx_buf := '';                          (* overflow protection *)
    rx_fault := TRUE;
END_IF;
```

**Key Points**

- A message may arrive split across several receive events, or two messages may arrive in one chunk. Accumulate and frame; do not assume one receive equals one message.
- Handle embedded control characters and 8-bit characters according to the device protocol.
- Set the string capacity above the largest expected message plus margin.

#### Transmitting Strings

Build the full message in a string, append the terminator, then hand it to the send instruction.

**Example**



```
cmd := CONCAT('SET,', INT_TO_STRING(speed));
cmd := CONCAT(cmd, '$R$L');        (* CR+LF *)
```

#### Checksums

Text protocols often append a checksum. Two common types:

**XOR (LRC-style) checksum:**

$$C = B_1 \oplus B_2 \oplus \dots \oplus B_n$$

**Sum checksum (modulo 256):**

$$C = \left(\sum_{i=1}^{n} B_i\right) \bmod 256$$

**Example**



```
chk := 0;
FOR i := 1 TO LEN(payload) DO
    chk := chk XOR char_code(payload, i);      (* char_code: platform-specific way to read the byte at position i *)
END_FOR;
```

Then convert `chk` to two hex characters for the message tail. Which characters are included in the checksum (start character, terminator) and whether the sum is inverted or two's-complemented are defined by the device protocol.

### Character-Level Access

Individual characters can be read or written as bytes when the platform allows it:

- **Logix:** `STRING.DATA[i]` (SINT array, 0-based) with `STRING.LEN` maintained by the program.
- **Siemens:** Character access such as `myString[i]` (1-based) in SCL, subject to type and version support.
- **CODESYS-style:** Cast the string to a byte array pointer, or use `MEMCPY` and library functions.

**Key Points**

- When writing characters directly, update the length field on length-prefixed platforms; otherwise the new characters are ignored.
- Writing beyond capacity corrupts adjacent memory. Bound the index by the declared capacity.
- Use string functions in preference to raw byte writes whenever possible.

### Case Conversion, Trimming, and Cleaning

| Task | Approach |
| --- | --- |
| Upper/lower case | Built-in `UPPER`/`LOWER` or code subtraction of 32 for letters |
| Trim leading spaces | Loop: while `LEFT(s, 1) = ' '` delete first character |
| Trim trailing spaces | Loop: while `RIGHT(s, 1) = ' '` delete last character |
| Remove control characters | Scan and delete characters with codes below 32 |
| Replace character | `FIND` + `REPLACE` in a bounded loop |

**Example (Trim leading spaces)**



```
WHILE (LEN(s) > 0) AND (LEFT(s, 1) = ' ') DO
    s := DELETE(s, 1, 1);
END_WHILE;
```

### Formatted Message Construction

Operator and label text is normally built from static text and process values.

**Example**



```
msg := 'Batch ';
msg := CONCAT(msg, batch_id);
msg := CONCAT(msg, ' : ');
msg := CONCAT(msg, REAL_TO_STRING(temp));
msg := CONCAT(msg, ' C');
```

**Output**



```
msg = 'Batch B-0451 : 72.5 C'
```

**Key Points**

- Rebuild messages only when a value changes or an event occurs. Continuous concatenation each scan consumes scan time.
- Separate message text from logic by using a message table (an array of strings indexed by code) for alarms and status text; this also simplifies language switching.
- HMI/SCADA systems often handle text lookup and formatting themselves. Prefer HMI text libraries for large message sets when available.

### Performance and Scan-Time Considerations

- String operations touch every character. Copy, compare, and concatenate cost grows roughly linearly with length:

$$T \approx T_0 + k\cdot L$$

where $L$ is the string length and $k$ is a per-character cost. [Unverified] The values of $T_0$ and $k$ depend on the CPU and firmware; measure on the target controller.

- Process long strings or many strings across multiple scans, using a state machine and an index.
- Avoid unbounded `WHILE` loops on external data; use bounded `FOR` loops with `EXIT`.
- Use the smallest string capacity that fits the worst case.
- Some controllers execute string instructions in a background or lower-priority context, so results may not be available in the same scan. [Unverified] Check whether instructions are synchronous or asynchronous on the platform (for example, whether a `DONE` bit must be tested).

### Vendor Instruction Examples

Mnemonics differ across platforms. The table gives representative examples; confirm against the current reference for the exact model and firmware.

| Function | IEC 61131-3 style | Rockwell (Logix) | Siemens (TIA Portal, S7-1200/1500) | Mitsubishi (MELSEC iQ-R/Q) |
| --- | --- | --- | --- | --- |
| Length | `LEN` | `.LEN` member | `LEN` | `LEN`/`LENGTH`-style |
| Left / Right / Mid | `LEFT`, `RIGHT`, `MID` | `MID` (extract) | `LEFT`, `RIGHT`, `MID` | `LEFT`, `RIGHT`, `MID` |
| Concatenate | `CONCAT` | `CONCAT` | `CONCAT` | `$+` |
| Insert / Delete | `INSERT`, `DELETE` | `INS`, `DEL` | `INSERT`, `DELETE` | `INSERT`, `DELETE` |
| Replace | `REPLACE` | Combination of `DEL`+`INS` | `REPLACE` | Combination |
| Find | `FIND` | `FIND` | `FIND` | `INSTR` |
| Compare | `=`, `<>`, `<`, `>` | `EQU`, `NEQ`, `LES`, `GRT` | `EQ_STRING`, `NE_STRING`, or operators | `$=`, `$<>` |
| Case conversion | Library | `UPPER`, `LOWER` | `UPPER_STRING`-style / `UPPER` | Library |
| Integer to string | `INT_TO_STRING` | `DTOS` | `I_TO_STRG`-style / `DINT_TO_STRING` | `BINDA`, `DBINDA` |
| REAL to string | `REAL_TO_STRING` | `RTOS` | `REAL_TO_STRING` / `VAL_STRG` | `ESTR` |
| String to integer | `STRING_TO_INT` | `STOD` | `STRG_VAL` / `STRING_TO_DINT` | `DBINDA` inverse: `DBIN`/`INT` |
| String to REAL | `STRING_TO_REAL` | `STOR` | `STRG_VAL` / `STRING_TO_REAL` | `EVAL` |

[Unverified] Instruction names are representative; several are version specific and some Siemens and Mitsubishi entries are approximations that should be confirmed in the current manuals.

### Common Errors and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Strings that look identical compare unequal | Trailing spaces, CR/LF, or case differences | Trim and normalize both strings before comparing |
| Text truncated | Destination capacity too small | Increase capacity; check the length of results |
| Wrong field extracted | Off-by-one in position or wrong index base (0 vs. 1) | Confirm index convention; test with known strings |
| Number conversion returns 0 | Non-numeric characters, whitespace, or wrong decimal separator | Validate and clean the string; check locale settings |
| Garbled characters | Baud/parity mismatch, wrong encoding, or unprinted control characters | Verify port settings and encoding (ASCII vs. UTF-8/UTF-16) |
| Message split or merged | Receive not framed | Accumulate in a buffer and frame on terminator |
| Old text appears after shorter message | Length not updated or buffer not cleared | Update length or clear the string first |
| Major fault on string function | Index or length parameter out of range | Range-check parameters before calling |
| Long scan time or watchdog fault | Excessive string processing in one scan | Time-slice, shorten strings, run on event only |
| Checksum errors | Wrong bytes included, wrong algorithm, or wrong hex case | Match the device protocol exactly; test with a captured frame |
| Special characters displayed incorrectly | Escape sequences misused (`$` syntax) | Use the correct escape codes for the platform |

### Best Practices

- Declare string capacity to fit the worst-case message with a modest margin, no larger.
- Check `LEN` and validate parameters before extraction or conversion.
- Trim and normalize incoming device text before comparing or converting.
- Frame incoming messages with a terminator or length, and guard against buffer overflow with a timeout and a maximum length.
- Trigger message construction and transmission from one-shot events, not continuous rungs.
- Keep message text in tables or HMI libraries instead of scattering literals through the logic.
- Wrap common tasks (parsing a frame, computing a checksum, formatting a number) in reusable function blocks with fault outputs.
- Avoid unbounded loops on external data; bound every loop.
- Document the character encoding, terminator, index base, and field layout for each protocol.
- Test with empty strings, maximum-length strings, missing delimiters, non-numeric fields, and rapid consecutive messages.

**Conclusion**

String handling instructions give PLC programs the means to build, dissect, compare, and convert text for interfacing with barcode readers, printers, instruments, networks, and operators. Reliable string logic depends on understanding string capacity and length, the index base of each function, ASCII character codes, and the conversion rules between text and numbers. Framing and validating received messages, bounding loops and buffer sizes, and confirming vendor-specific syntax and edge-case behavior prevent the truncation, mismatch, and scan-time faults common in string processing.

**Related Topics**

- Data conversion instructions (numeric, BCD, ASCII, and hex)
- Array and table manipulation
- Serial communication instructions and port configuration
- TCP/UDP socket messaging and message instructions
- ASCII protocols and framing (STX/ETX, CR/LF)
- Checksums and error detection (LRC, CRC)
- Barcode and RFID reader interfacing
- HMI text lists, alarm messages, and multilingual text
- Data logging and file/database record formatting
- Unicode and `WSTRING` handling