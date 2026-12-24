## ASCII and Character Encoding

Character encoding defines how letters, digits, punctuation, and control signals are represented as numbers, and therefore as bits, bytes, and register contents. A PLC exchanges text with barcode scanners, weigh scales, label printers, serial instruments, HMIs, SCADA systems, MES databases, and protocols such as Modbus ASCII, so every one of these links depends on both sides agreeing on the same encoding. ASCII (American Standard Code for Information Interchange) is the foundation, and Unicode encodings such as UTF-8 and UTF-16 extend it for modern systems.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Character | An abstract unit of text, such as `A`, `7`, or `°` |
| Code point | The number assigned to a character in a character set (for example, 65 for `A`) |
| Character set | A mapping of characters to code points |
| Encoding | The rule for storing code points as bytes (for example, UTF-8) |
| Code unit | The smallest storage unit of an encoding (8 bits for UTF-8, 16 bits for UTF-16) |
| Control character | A non-printing code that signals an action or protocol event (CR, LF, STX, ETX, and others) |
| Code page | A numbered 8-bit mapping that assigns characters to codes 128–255 |

**Number base refresher:** A byte contains 8 bits and is usually written as two hexadecimal digits. For example, $0x41 = 0100\ 0001_2 = 65_{10}$. BCD (Binary-Coded Decimal) stores each decimal digit in a 4-bit nibble. ASCII text stores each digit as a full byte whose code is the digit plus 48.

### The ASCII Standard

ASCII is a 7-bit code defining $2^7 = 128$ code points (0–127). On 8-bit hardware, the eighth bit (b7) is either 0 or used as a parity bit.

| Range (decimal) | Range (hex) | Category |
| --- | --- | --- |
| 0–31 | 00–1F | Control characters |
| 32 | 20 | Space |
| 33–126 | 21–7E | Printable symbols, digits, letters |
| 127 | 7F | DEL (control) |

#### Control Characters

| Dec | Hex | Abbr. | Name | Typical PLC or protocol relevance |
| --- | --- | --- | --- | --- |
| 0 | 00 | NUL | Null | String terminator in null-terminated strings; padding |
| 1 | 01 | SOH | Start of Heading | Header start in some framed protocols |
| 2 | 02 | STX | Start of Text | Common frame start marker |
| 3 | 03 | ETX | End of Text | Common frame end marker |
| 4 | 04 | EOT | End of Transmission | Session end |
| 5 | 05 | ENQ | Enquiry | Poll or request |
| 6 | 06 | ACK | Acknowledge | Positive handshake |
| 7 | 07 | BEL | Bell | Audible alert on terminals |
| 8 | 08 | BS | Backspace | Terminal editing |
| 9 | 09 | HT | Horizontal Tab | Field separator in text exports |
| 10 | 0A | LF | Line Feed | Line terminator (Unix-style or half of CR LF) |
| 11 | 0B | VT | Vertical Tab | Rare |
| 12 | 0C | FF | Form Feed | Printer page eject |
| 13 | 0D | CR | Carriage Return | Most common message terminator in instruments |
| 14 | 0E | SO | Shift Out | Rare |
| 15 | 0F | SI | Shift In | Rare |
| 16 | 10 | DLE | Data Link Escape | Escaping control codes in binary-safe framing |
| 17 | 11 | DC1 | Device Control 1 (XON) | Software flow control: resume sending |
| 18 | 12 | DC2 | Device Control 2 | Device-specific |
| 19 | 13 | DC3 | Device Control 3 (XOFF) | Software flow control: pause sending |
| 20 | 14 | DC4 | Device Control 4 | Device-specific |
| 21 | 15 | NAK | Negative Acknowledge | Negative handshake |
| 22 | 16 | SYN | Synchronous Idle | Character sync in some protocols |
| 23 | 17 | ETB | End of Transmission Block | Multi-block message end |
| 24 | 18 | CAN | Cancel | Abort current message |
| 25 | 19 | EM | End of Medium | Rare |
| 26 | 1A | SUB | Substitute | Replaces an invalid character |
| 27 | 1B | ESC | Escape | Prefix for printer or terminal command sequences |
| 28 | 1C | FS | File Separator | Delimiter hierarchy |
| 29 | 1D | GS | Group Separator | Delimiter hierarchy |
| 30 | 1E | RS | Record Separator | Delimiter hierarchy |
| 31 | 1F | US | Unit Separator | Delimiter hierarchy |
| 127 | 7F | DEL | Delete | Rare |

#### Printable Characters

| Range (hex) | Contents |
| --- | --- |
| 20 | Space |
| 21–2F | `! " # $ % & ' ( ) * + , - . /` |
| 30–39 | Digits `0`–`9` |
| 3A–40 | `: ; < = > ? @` |
| 41–5A | Uppercase `A`–`Z` |
| 5B–60 | `[ \ ] ^ _` and the grave accent (0x60) |
| 61–7A | Lowercase `a`–`z` |
| 7B–7E | `{ } ~` and the vertical bar (0x7C) |

#### Useful Bit Patterns

The ASCII table is arranged so that common conversions are simple arithmetic or bit operations.

- Digit to character: $c = d + 48$ (that is, `d + 16#30`)
- Character to digit: $d = c - 48$
- Hex digit `A`–`F` to value: $d = c - 55$
- Hex digit `a`–`f` to value: $d = c - 87$
- Lowercase from uppercase: $c_{lower} = c_{upper} + 32$. Bit b5 (0x20) is the case bit: `AND 16#DF` forces uppercase and `OR 16#20` forces lowercase, for letters only.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" role="img">
<title>ASCII Character Bit Layout (svg_diagram)</title>
<rect width="640" height="260" fill="#ffffff" />
<text x="320" y="28" text-anchor="middle" font-family="monospace" font-size="16" font-weight="bold" fill="#111111">Bit Layout of ASCII 'A' = 0x41 (svg_diagram)</text>
<g font-family="monospace" fill="#111111" text-anchor="middle">
<text x="73" y="48" font-size="12">b7</text>
<text x="143" y="48" font-size="12">b6</text>
<text x="213" y="48" font-size="12">b5</text>
<text x="283" y="48" font-size="12">b4</text>
<text x="353" y="48" font-size="12">b3</text>
<text x="423" y="48" font-size="12">b2</text>
<text x="493" y="48" font-size="12">b1</text>
<text x="563" y="48" font-size="12">b0</text>
</g>
<rect x="40" y="54" width="66" height="50" fill="#e0e0e0" stroke="#333333" stroke-width="2" />
<rect x="110" y="54" width="66" height="50" fill="#cfe2ff" stroke="#333333" stroke-width="2" />
<rect x="180" y="54" width="66" height="50" fill="#ffe5b4" stroke="#cc6600" stroke-width="3" />
<rect x="250" y="54" width="66" height="50" fill="#cfe2ff" stroke="#333333" stroke-width="2" />
<rect x="320" y="54" width="66" height="50" fill="#d4edda" stroke="#333333" stroke-width="2" />
<rect x="390" y="54" width="66" height="50" fill="#d4edda" stroke="#333333" stroke-width="2" />
<rect x="460" y="54" width="66" height="50" fill="#d4edda" stroke="#333333" stroke-width="2" />
<rect x="530" y="54" width="66" height="50" fill="#d4edda" stroke="#333333" stroke-width="2" />
<g font-family="monospace" font-size="26" font-weight="bold" fill="#111111" text-anchor="middle">
<text x="73" y="88">0</text>
<text x="143" y="88">1</text>
<text x="213" y="88">0</text>
<text x="283" y="88">0</text>
<text x="353" y="88">0</text>
<text x="423" y="88">0</text>
<text x="493" y="88">0</text>
<text x="563" y="88">1</text>
</g>
<line x1="40" y1="116" x2="106" y2="116" stroke="#555555" stroke-width="2" />
<line x1="110" y1="116" x2="316" y2="116" stroke="#555555" stroke-width="2" />
<line x1="320" y1="116" x2="596" y2="116" stroke="#555555" stroke-width="2" />
<g font-family="monospace" font-size="11" fill="#111111" text-anchor="middle">
<text x="73" y="134">unused</text>
<text x="73" y="148">/parity</text>
<text x="213" y="134">b6-b4 = 100</text>
<text x="213" y="148">column 4 (0x4_)</text>
<text x="213" y="162">uppercase block</text>
<text x="458" y="134">b3-b0 = 0001</text>
<text x="458" y="148">row 1 (0x_1)</text>
<text x="458" y="162">first letter of block</text>
</g>
<g font-family="monospace" font-size="12" fill="#111111">
<text x="40" y="196">b5 (orange) is the case bit: 0 = uppercase 'A' (0x41), 1 = lowercase 'a' (0x61)</text>
<text x="40" y="216">Digits occupy column 3 (0x30-0x39); uppercase 0x41-0x5A; lowercase 0x61-0x7A</text>
<text x="40" y="236">0x41 = 0100 0001 binary = 65 decimal</text>
</g>
</svg>

**Example:** Encode the tag `PLC-01` as ASCII.

| Character | P | L | C | - | 0 | 1 |
| --- | --- | --- | --- | --- | --- | --- |
| Hex | 50 | 4C | 43 | 2D | 30 | 31 |

**Output:** Bytes `50 4C 43 2D 30 31`. Packed two characters per 16-bit register, high byte first, this becomes registers `0x504C`, `0x432D`, `0x3031`.

### Parity and the Eighth Bit

Serial links often carry 7 ASCII data bits plus a parity bit for error detection. For even parity, the parity bit makes the total number of 1 bits even:

$$p = b_0 \oplus b_1 \oplus b_2 \oplus b_3 \oplus b_4 \oplus b_5 \oplus b_6$$

**Example:**

- `A` = 0x41 = `1000001` has two 1 bits, so the even-parity bit is 0 and the transmitted byte is 0x41.
- `C` = 0x43 = `1000011` has three 1 bits, so the even-parity bit is 1 and the transmitted byte is 0xC3.

If a receiver does not strip or ignore the parity bit, characters like `C` arrive as 0xC3 and string comparisons fail. A mismatch between 7E1 and 8N1 settings can also produce framing or parity errors.

### Extended ASCII and Code Pages

"Extended ASCII" is an informal term for 8-bit encodings whose first 128 codes match ASCII and whose upper half (128–255) varies by code page. It is not a single standard.

| Character | ISO 8859-1 (Latin-1) | Windows-1252 | CP437 (legacy DOS) |
| --- | --- | --- | --- |
| `é` | 0xE9 | 0xE9 | 0x82 |
| `°` | 0xB0 | 0xB0 | 0xF8 |
| `€` | not defined (0x80 is a control code) | 0x80 | not defined |

The same byte can mean different characters on different devices. Never assume bytes above 0x7F are portable unless both ends document the code page.

### Unicode and UTF Encodings

Unicode assigns code points in the range U+0000 to U+10FFFF. The first 128 code points (U+0000–U+007F) are identical to ASCII.

| Encoding | Code unit | Bytes per character | ASCII-compatible | Typical PLC-domain use |
| --- | --- | --- | --- | --- |
| ASCII | 7 bits (in an 8-bit byte) | 1 | Yes | Serial protocols, barcodes, instruments |
| ISO 8859-1 | 8 bits | 1 | Yes | Legacy Western European text |
| Windows-1252 | 8 bits | 1 | Yes | Windows-based engineering tools |
| UTF-8 | 8 bits | 1–4 | Yes | OPC UA, MQTT/JSON, web interfaces, databases |
| UTF-16 | 16 bits | 2 or 4 | No | WSTRING, HMI text |
| UTF-32 | 32 bits | 4 | No | Rare |

#### UTF-8 Byte Patterns

| Code point range | Bytes | Bit pattern |
| --- | --- | --- |
| U+0000–U+007F | 1 | `0xxxxxxx` |
| U+0080–U+07FF | 2 | `110xxxxx 10xxxxxx` |
| U+0800–U+FFFF | 3 | `1110xxxx 10xxxxxx 10xxxxxx` |
| U+10000–U+10FFFF | 4 | `11110xxx 10xxxxxx 10xxxxxx 10xxxxxx` |

**Example:**

| Character | Code point | UTF-8 bytes | UTF-16 |
| --- | --- | --- | --- |
| `A` | U+0041 | 41 | 0041 |
| `é` | U+00E9 | C3 A9 | 00E9 |
| `°` | U+00B0 | C2 B0 | 00B0 |
| `€` | U+20AC | E2 82 AC | 20AC |

UTF-16 uses a byte order (endianness) that must match between sender and receiver. UTF-8 has no byte-order issue. A byte order mark (BOM) may precede text files and is generally unnecessary for UTF-8.

#### Mojibake (Misinterpreted Encodings)

When UTF-8 bytes are read as a single-byte code page, multi-byte characters appear as garbage.

| Original | UTF-8 bytes | Misread as |
| --- | --- | --- |
| `é` | C3 A9 | `Ã©` (Latin-1 or Windows-1252) |
| `°` | C2 B0 | `Â°` (Latin-1 or Windows-1252) |
| `€` | E2 82 AC | `â‚¬` (Windows-1252) |

### PLC Text Data Types

IEC 61131-3 provides text types for single-byte and wide characters.

| Type | Description |
| --- | --- |
| CHAR | Single character, typically 8 bits (introduced as a distinct type in IEC 61131-3 Edition 3) |
| WCHAR | Wide character, typically 16 bits |
| STRING | Sequence of single-byte characters |
| WSTRING | Sequence of wide characters |

The exact character set a runtime applies to STRING and WSTRING (ISO 8859-1, a Windows code page, UCS-2, or UTF-16) is implementation-defined in practice [Unverified; confirm in the vendor manual].

#### Literals and Escapes

IEC 61131-3 uses single quotes for STRING literals and double quotes for WSTRING literals, with the dollar sign as the escape character.

| Escape | Meaning |
| --- | --- |
| `$N` or `$n` | Newline |
| `$R` or `$r` | Carriage return (0x0D) |
| `$L` or `$l` | Line feed (0x0A) |
| `$T` or `$t` | Tab |
| `$P` or `$p` | Page (form feed) |
| `$$` | Literal dollar sign |
| `$'` | Literal single quote |
| `$hh` | Character with the given hexadecimal code, for example `$0D` |

#### Typical Memory Layouts

Layouts below are typical; behavior may vary by vendor, model, and firmware.

| Platform | Representation | Notes |
| --- | --- | --- |
| CODESYS-based runtimes | `STRING(n)` uses n+1 bytes, null-terminated, default length 80 | `WSTRING` uses 2 bytes per character plus terminator |
| Siemens S7 family | `STRING[n]` has a 2-byte header (maximum length, current length) followed by n bytes, with n up to 254 | `WSTRING` (model and firmware dependent) has a 4-byte header and 2 bytes per character |
| Rockwell Logix | `STRING` is a `DINT` LEN field plus `SINT[82]` DATA by default | Custom string lengths can be defined |
| Modbus devices | Two characters per 16-bit register | Byte order inside the register is device-specific |

For a string of $n$ single-byte characters stored two per 16-bit register:

$$\text{registers} = \lceil n / 2 \rceil$$

A UTF-8 string stored in a `STRING[n]` holds n bytes, not n characters. Accented characters consume 2 or more bytes each, so capacity planning must count bytes.

**Example:** The string `HELLO` packed high byte first, padded with NUL:

| Register | Bytes | Value |
| --- | --- | --- |
| 0 | `H` `E` | 0x4845 |
| 1 | `L` `L` | 0x4C4C |
| 2 | `O` NUL | 0x4F00 |

A device that uses low byte first would present the same text as 0x4548, 0x4C4C, 0x004F.

### Serial Communication with ASCII

#### Frame Structure and Timing

An asynchronous serial character is framed as: 1 start bit + data bits + optional parity bit + stop bit(s). The character rate is:

$$\text{chars/s} = \frac{\text{baud}}{N_{\text{frame bits}}}$$

At 9600 baud with 8N1 framing (10 bits per character), the rate is 960 characters per second, or about 1.04 ms per character. A 20-character message takes about $20 \times 1.0417 \approx 20.8$ ms.

#### Common Message Framing Methods

| Method | Description | Example |
| --- | --- | --- |
| Terminator-based | Message ends with CR, LF, or CR LF | `25.7` followed by CR |
| STX/ETX delimited | Start and end control characters surround the payload | STX `DATA` ETX BCC |
| Fixed length | Every message has a known size | 16 bytes always |
| Length-prefixed | A length field precedes the payload | Binary protocols |

Software flow control uses XOFF (0x13) to pause the sender and XON (0x11) to resume it. Binary data containing these byte values is unsafe on links with XON/XOFF enabled.

#### BCC (Block Check Character)

A common BCC is the XOR of all bytes in a defined range. Which bytes are covered (after STX, through ETX, and so on) is protocol-specific.

**Example:** BCC over `ABC`: $0x41 \oplus 0x42 = 0x03$, then $0x03 \oplus 0x43 = 0x40$ (the character `@`).

#### Modbus ASCII

Modbus ASCII sends each binary byte as two ASCII hexadecimal characters (uppercase).

| Field | Content |
| --- | --- |
| Start | `:` (0x3A) |
| Body | Address, function code, data, each byte as two hex characters |
| LRC | Longitudinal redundancy check, two hex characters |
| End | CR LF (0x0D 0x0A) |

The LRC is the two's complement of the 8-bit sum of the body bytes (excluding the colon, LRC, and CR LF):

$$LRC = (256 - (\textstyle\sum \text{bytes} \bmod 256)) \bmod 256$$

**Example:** Read one holding register at address 0 from slave 1. Body bytes: `01 03 00 00 00 01`. The sum is 0x05, so $LRC = 256 - 5 = 251 = 0xFB$.

**Output:** The ASCII frame is `:010300000001FB` followed by CR LF, which is 17 characters. At 9600 baud with 7E1 framing (10 bits per character) it takes $17 \times 10 / 9600 \approx 17.7$ ms. The equivalent Modbus RTU frame is 8 bytes (including a 2-byte CRC) and takes about $8 \times 11 / 9600 \approx 9.2$ ms at 8E1. Modbus ASCII therefore needs roughly twice the line time.

#### Receive State Machine for STX/ETX Frames

```mermaid
flowchart TD
    A(["Idle: wait for STX (0x02)"]) -->|"STX received"| B["Receive data: store byte, update BCC"]
    B -->|"data byte"| B
    B -->|"STX again"| B
    B -->|"buffer full"| E["Overflow: discard frame"]
    B -->|"ETX (0x03)"| C["Wait for BCC byte"]
    C -->|"BCC matches"| D["Frame valid: set FrameReady"]
    C -->|"BCC mismatch"| F["Frame error: discard frame"]
    D --> A
    E --> A
    F --> A
```

### Programming Examples (Structured Text)

Function names and string handling differ between vendors; the following examples use portable byte-array logic and common IEC 61131-3 constructs. Syntax may need adaptation to the target IDE.

#### ASCII Digit Validation and Conversion

```iecst
FUNCTION AsciiDigitToInt : INT
VAR_INPUT
    ch : BYTE;
END_VAR

IF (ch >= 16#30) AND (ch <= 16#39) THEN
    AsciiDigitToInt := BYTE_TO_INT(ch) - 48;
ELSE
    AsciiDigitToInt := -1;   // not a digit
END_IF;
END_FUNCTION
```

#### Parse a Signed ASCII Integer from a Byte Buffer

```iecst
FUNCTION_BLOCK FB_AsciiToDint
VAR_INPUT
    Execute : BOOL;
    Len     : INT;                      // number of valid bytes in Buf
END_VAR
VAR_IN_OUT
    Buf : ARRAY[0..15] OF BYTE;
END_VAR
VAR_OUTPUT
    Value : DINT;
    Valid : BOOL;
END_VAR
VAR
    i     : INT;
    start : INT;
    neg   : BOOL;
    acc   : DINT;
END_VAR

IF Execute THEN
    Valid := FALSE;
    acc   := 0;
    neg   := FALSE;
    start := 0;

    IF (Len > 0) AND (Len <= 16) THEN
        IF Buf[0] = 16#2D THEN            // '-'
            neg := TRUE;
            start := 1;
        ELSIF Buf[0] = 16#2B THEN         // '+'
            start := 1;
        END_IF;

        Valid := (Len > start);

        FOR i := start TO Len - 1 DO
            IF (Buf[i] >= 16#30) AND (Buf[i] <= 16#39) THEN
                acc := acc * 10 + INT_TO_DINT(BYTE_TO_INT(Buf[i]) - 48);
            ELSE
                Valid := FALSE;
                EXIT;
            END_IF;
        END_FOR;
    END_IF;

    IF Valid THEN
        IF neg THEN
            Value := -acc;
        ELSE
            Value := acc;
        END_IF;
    ELSE
        Value := 0;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

This sketch does not detect arithmetic overflow for values beyond the `DINT` range; add a range check for production use.

#### Hexadecimal ASCII Encoding (for Modbus ASCII)

```iecst
FUNCTION NibbleToAscii : BYTE
VAR_INPUT
    Nibble : BYTE;
END_VAR
VAR
    n : USINT;
END_VAR

n := BYTE_TO_USINT(Nibble AND 16#0F);
IF n < 10 THEN
    NibbleToAscii := USINT_TO_BYTE(n + 16#30);   // '0'..'9'
ELSE
    NibbleToAscii := USINT_TO_BYTE(n + 16#37);   // 'A'..'F' (uppercase)
END_IF;
END_FUNCTION
```

Usage for a data byte `b` written at position `k` of a transmit buffer:

```iecst
txBuf[k]     := NibbleToAscii(SHR(b, 4));   // high nibble
txBuf[k + 1] := NibbleToAscii(b);           // low nibble
```

#### LRC Calculation

```iecst
FUNCTION CalcLRC : BYTE
VAR_INPUT
    Len : INT;                              // keep Len <= 253
END_VAR
VAR_IN_OUT
    Data : ARRAY[0..252] OF BYTE;
END_VAR
VAR
    i   : INT;
    sum : UINT;
END_VAR

sum := 0;
FOR i := 0 TO Len - 1 DO
    sum := sum + BYTE_TO_UINT(Data[i]);
END_FOR;
sum := sum MOD 256;
CalcLRC := UINT_TO_BYTE((256 - sum) MOD 256);
END_FUNCTION
```

#### Upper-Case Conversion

```iecst
FUNCTION ToUpperAscii : BYTE
VAR_INPUT
    c : BYTE;
END_VAR

IF (c >= 16#61) AND (c <= 16#7A) THEN
    ToUpperAscii := c AND 16#DF;            // clear case bit (b5)
ELSE
    ToUpperAscii := c;                      // leave non-letters untouched
END_IF;
END_FUNCTION
```

#### STX/ETX Frame Receiver with BCC

```iecst
FUNCTION_BLOCK FB_StxEtxFramer
VAR_INPUT
    NewByte   : BYTE;
    ByteValid : BOOL;                       // TRUE for one scan per received byte
END_VAR
VAR_OUTPUT
    FrameReady : BOOL;
    FrameLen   : INT;
    Overflow   : BOOL;
    BccError   : BOOL;
END_VAR
VAR_IN_OUT
    Frame : ARRAY[0..63] OF BYTE;
END_VAR
VAR
    state : INT := 0;                       // 0 idle, 1 data, 2 wait BCC
    idx   : INT := 0;
    bcc   : BYTE := 0;
END_VAR

FrameReady := FALSE;
Overflow   := FALSE;
BccError   := FALSE;

IF ByteValid THEN
    CASE state OF
        0:  // Idle: wait for STX
            IF NewByte = 16#02 THEN
                idx := 0;
                bcc := 0;
                state := 1;
            END_IF;

        1:  // Collect payload until ETX
            IF NewByte = 16#03 THEN
                bcc := bcc XOR NewByte;     // BCC covers bytes after STX through ETX
                FrameLen := idx;
                state := 2;
            ELSIF NewByte = 16#02 THEN      // resynchronize on a new STX
                idx := 0;
                bcc := 0;
            ELSIF idx > 63 THEN
                Overflow := TRUE;
                state := 0;
            ELSE
                Frame[idx] := NewByte;
                idx := idx + 1;
                bcc := bcc XOR NewByte;
            END_IF;

        2:  // Compare received BCC
            BccError   := (NewByte <> bcc);
            FrameReady := NOT BccError;
            state := 0;
    END_CASE;
END_IF;
END_FUNCTION_BLOCK
```

#### Building and Parsing Text with Standard String Functions

```iecst
VAR
    sCmd   : STRING(40);
    sReply : STRING(80);   // for example 'OK,25.7' after the terminator is removed
    sValue : STRING(16);
    iPos   : INT;
    rTemp  : REAL;
END_VAR

// Build a command terminated by CR LF
sCmd := CONCAT('READ,CH', INT_TO_STRING(3));
sCmd := CONCAT(sCmd, '$R$L');

// Parse the reply: FIND returns 0 when the substring is not found
iPos := FIND(sReply, ',');
IF iPos > 0 THEN
    sValue := RIGHT(sReply, LEN(sReply) - iPos);   // '25.7'
    rTemp  := STRING_TO_REAL(sValue);
END_IF;
```

Conversion function names (`INT_TO_STRING`, `STRING_TO_REAL`, and vendor equivalents) vary by platform. Decimal-separator handling in string-to-number conversion can also differ [Unverified; test on the target runtime].

### Interfacing Considerations

- **Barcode scanners and RFID readers:** Usually send the decoded text followed by a terminator (often CR or CR LF). Strip the terminator before comparing against recipe or part numbers.
- **Weigh scales and instruments:** Typically send ASCII lines such as `ST,GS,+001.234kg` followed by CR LF. Formats are vendor-specific and may include signs, units, and status flags.
- **Label printers:** Command languages are ASCII-based, so control characters (ESC, CR, LF) must be embedded exactly as documented.
- **OPC UA:** The String type is UTF-8 encoded in the binary encoding, so values containing non-ASCII characters can exceed one byte per character.
- **MQTT/JSON payloads:** JSON text is normally UTF-8, which is relevant when mapping PLC strings to cloud or MES systems.
- **HMI and SCADA:** Multilingual alarm and label text normally requires wide-character (Unicode) support on both the HMI and the text tags.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Garbled accented characters (`Ã©`) | UTF-8 data read as Latin-1 or Windows-1252 | Encoding settings on both ends |
| Comparisons against known strings fail | Hidden CR, LF, or NUL characters in the received string | Log the raw bytes in hex |
| First character missing or extra | Off-by-one indexing (strings may be 0-based or 1-based by platform) | Vendor documentation on string indexing |
| Characters swapped in pairs | Byte order within 16-bit registers | Swap high and low bytes |
| Garbage on every other character | Parity or data-bit mismatch (7E1 vs 8N1) | Port settings on both devices |
| Truncated text | `STRING[n]` too short, or UTF-8 multi-byte characters counted as one | Declared length in bytes |
| Numeric conversion fails | Decimal comma instead of point, units attached, leading spaces | Pre-process the string before conversion |
| Message never completes | Terminator mismatch (CR vs CR LF), or XON/XOFF consuming data bytes | Terminator configuration; flow control settings |
| Binary data corrupted | Software flow control or 7-bit mode stripping bit 7 | Use 8 data bits and no software flow control for binary payloads |

### Best Practices

- Document the encoding, terminator, byte order, and field lengths for every text interface.
- Validate every received message: check length, framing, checksum, and character ranges before using the data.
- Use binary-safe handling (byte arrays) for protocol parsing and convert to STRING only after validation.
- Keep PLC-side text to ASCII where possible, and use WSTRING or UTF-8-aware handling only where multilingual text is required.
- Size string buffers in bytes with margin for terminators and headers.
- Avoid heavy string operations in fast cyclic tasks, since execution time depends on the platform and string length.
- Log raw hexadecimal bytes during commissioning to separate encoding issues from logic errors.

**Key Points**

- ASCII defines 128 codes: 33 control characters (0–31 and 127) and 95 printable characters (32–126).
- Digits are `0x30`–`0x39`, uppercase letters `0x41`–`0x5A`, lowercase letters `0x61`–`0x7A`, and bit b5 toggles letter case.
- Codes 128–255 vary by code page, so they are not portable between devices.
- UTF-8 is ASCII-compatible and uses 1–4 bytes per character, while UTF-16 uses 2 or 4 bytes and is not ASCII-compatible.
- PLC text types (`STRING`, `WSTRING`, `CHAR`, `WCHAR`) differ in memory layout and encoding between vendors.
- Serial text protocols rely on control characters (STX, ETX, CR, LF) and checksums (BCC, LRC), and Modbus ASCII roughly doubles line time compared with Modbus RTU.
- Most field problems trace back to mismatched encoding, terminators, byte order, or serial settings, and logging raw hex bytes is the fastest diagnostic.

**Conclusion**

ASCII and character encoding connect PLC logic to the devices and systems that exchange text. Understanding the ASCII table, control characters, parity, code pages, and the UTF encodings lets you design reliable framing, parsing, and conversion routines, and diagnose communication faults quickly.

**Related Topics**

- Binary, Hexadecimal, and BCD Number Systems
- IEC 61131-3 String Functions and Data Types
- Serial Communication Standards (RS-232, RS-485)
- Modbus RTU and Modbus ASCII Framing
- Checksums and CRC Algorithms (BCC, LRC, CRC-16)
- Byte Order and Word Swapping
- OPC UA Data Types and Encoding
- HMI Multilingual Text Management
- Barcode and RFID Integration