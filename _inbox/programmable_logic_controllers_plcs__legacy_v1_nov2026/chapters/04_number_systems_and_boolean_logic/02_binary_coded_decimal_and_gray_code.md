## Binary Coded Decimal and Gray Code


### Overview

Pure binary is the most compact way to store a number, but it is not always the most convenient or the safest. Two special-purpose codes appear repeatedly in PLC and industrial automation work:

- **Binary Coded Decimal (BCD)** stores each decimal digit in its own 4-bit group (nibble). It maps directly onto human-readable decimal digits, so it is used for thumbwheel switches, seven-segment displays, digital panel meters, legacy instruments, and operator-entered presets.
- **Gray code** (reflected binary code) is an ordering of binary values in which **only one bit changes between any two consecutive values**. It is used in **absolute encoders**, where reading a position at the instant of a transition must never produce a wildly wrong value.

Both are *encodings*: they describe how a quantity is written in bits, not the quantity itself. A word read with the wrong interpretation yields a wrong number with no error flag, which makes recognizing these codes an essential diagnostic skill.

**Key Points**

- **BCD** uses 4 bits per decimal digit, and only the bit patterns `0000` to `1001` (0 to 9) are valid. The patterns `1010` to `1111` are invalid in standard BCD.
- BCD is **not** the same as pure binary. A BCD word of `16#1952` represents the decimal value 1952, but the same word read as an unsigned integer is 6482.
- BCD is less storage-efficient than binary (a 16-bit word holds 0 to 9999 in BCD, but 0 to 65,535 in binary) and needs correction steps in arithmetic.
- **Gray code** guarantees a **single-bit change** between adjacent positions, which eliminates large read errors at transitions, and it is **not** a weighted code, so it cannot be used directly in arithmetic.
- Conversion between Gray code and binary is done with simple XOR operations.
- PLC platforms provide conversion instructions with vendor-specific names. Confirm them in the platform's instruction reference.

---

### Binary Coded Decimal (BCD)

#### Concept

BCD encodes a decimal number one digit at a time. Each digit 0 to 9 is represented by its 4-bit binary equivalent, and the nibbles are concatenated.

| Decimal digit | BCD nibble |
| --- | --- |
| 0 | 0000 |
| 1 | 0001 |
| 2 | 0010 |
| 3 | 0011 |
| 4 | 0100 |
| 5 | 0101 |
| 6 | 0110 |
| 7 | 0111 |
| 8 | 1000 |
| 9 | 1001 |
| invalid | 1010 to 1111 |

Because each nibble corresponds to exactly one hexadecimal digit, a BCD value looks like the decimal number when it is displayed in hexadecimal. This is a handy diagnostic clue: a register whose hex display reads `16#0472` and holds a thumbwheel value of 472 is almost certainly BCD.

**Example**

Encode the decimal number 4,096 as BCD, and compare it with pure binary.

**Output**

- Digit by digit: 4 → `0100`, 0 → `0000`, 9 → `1001`, 6 → `0110`
- BCD word: `0100 0000 1001 0110` = `16#4096`
- Pure binary of 4096: $2^{12}$ = `0001 0000 0000 0000` = `16#1000`

The two words are completely different bit patterns for the same decimal number.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="Arial, sans-serif" font-size="13">
<rect width="640" height="300" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Decimal 1952 in BCD vs. Pure Binary (svg_diagram)</text>
<text x="40" y="56" font-weight="bold" fill="#1565c0">BCD (4 digits, 4 bits each)</text>
<g stroke="#333333" stroke-width="1.5">
<rect x="40" y="66" width="130" height="38" fill="#e3f2fd" />
<rect x="170" y="66" width="130" height="38" fill="#e8f5e9" />
<rect x="300" y="66" width="130" height="38" fill="#fff8e1" />
<rect x="430" y="66" width="130" height="38" fill="#fce4ec" />
</g>
<g font-size="18" font-weight="bold" text-anchor="middle" fill="#111111">
<text x="105" y="92">0001</text>
<text x="235" y="92">1001</text>
<text x="365" y="92">0101</text>
<text x="495" y="92">0010</text>
</g>
<g font-size="12" text-anchor="middle" fill="#333333">
<text x="105" y="122">digit 1</text>
<text x="235" y="122">digit 9</text>
<text x="365" y="122">digit 5</text>
<text x="495" y="122">digit 2</text>
</g>
<text x="320" y="146" text-anchor="middle" fill="#1565c0">Hex view: 16#1952 (reads like the decimal number)</text>
<text x="40" y="186" font-weight="bold" fill="#c62828">Pure binary of the same value</text>
<g stroke="#333333" stroke-width="1.5">
<rect x="40" y="196" width="130" height="38" fill="#ffebee" />
<rect x="170" y="196" width="130" height="38" fill="#ffebee" />
<rect x="300" y="196" width="130" height="38" fill="#ffebee" />
<rect x="430" y="196" width="130" height="38" fill="#ffebee" />
</g>
<g font-size="18" font-weight="bold" text-anchor="middle" fill="#111111">
<text x="105" y="222">0000</text>
<text x="235" y="222">0111</text>
<text x="365" y="222">1010</text>
<text x="495" y="222">0000</text>
</g>
<text x="320" y="260" text-anchor="middle" fill="#c62828">Hex view: 16#07A0 (does not resemble the decimal number)</text>
<text x="320" y="282" text-anchor="middle" font-size="12" fill="#333333">The same 16-bit word read in the wrong code gives the wrong value (16#1952 as UINT = 6482)</text>
</svg>

#### Packed vs. Unpacked BCD

| Form | Layout | Typical Use |
| --- | --- | --- |
| **Packed BCD** | Two digits per byte (one per nibble) | PLC registers, thumbwheel inputs, most industrial devices |
| **Unpacked BCD** | One digit per byte, with the upper nibble zero (or set to a fixed code) | Some character-oriented or display interfaces |

Packed BCD is the form assumed in the rest of this reference.

#### Capacity and Efficiency

An $n$-digit BCD number uses $4n$ bits, and its largest value is $10^{n} - 1$.

| Width | BCD digits | BCD range | Pure binary (unsigned) range |
| --- | --- | --- | --- |
| 8 bits | 2 | 0 to 99 | 0 to 255 |
| 16 bits | 4 | 0 to 9,999 | 0 to 65,535 |
| 32 bits | 8 | 0 to 99,999,999 | 0 to 4,294,967,295 |

The storage efficiency compared with binary is:

$$\text{efficiency} = \frac{\log_2(10^n)}{4n} = \frac{\log_2 10}{4} \approx 0.83$$

So BCD uses roughly 20 percent more bits than pure binary to represent the same range of decimal values.

#### Converting Between BCD and Binary

**Decimal to BCD:** convert each decimal digit independently to its 4-bit pattern.

**BCD to decimal:** read each nibble as a decimal digit.

**BCD to pure binary** (digit weights of 1, 10, 100, 1000):

$$N = 1000\,d_3 + 100\,d_2 + 10\,d_1 + d_0$$

where $d_3 d_2 d_1 d_0$ are the four BCD nibbles.

**Example**

A thumbwheel switch delivers the 16-bit word `16#0837`. Convert it to an integer.

**Output**

- Nibbles: `0`, `8`, `3`, `7`
- $N = 1000\cdot0 + 100\cdot8 + 10\cdot3 + 7 = 837$
- Read as pure binary, `16#0837` would be $8\cdot256 + 3\cdot16 + 7 = 2103$, which is wrong for this device.

**Integer to BCD** uses repeated division by 10:

**Example**

Convert 2,748 to BCD.

**Output**

- 2748 ÷ 10 = 274 remainder 8 → least significant digit 8
- 274 ÷ 10 = 27 remainder 4
- 27 ÷ 10 = 2 remainder 7
- 2 ÷ 10 = 0 remainder 2
- Digits from most to least significant: 2, 7, 4, 8
- BCD: `0010 0111 0100 1000` = `16#2748`

#### Detecting Invalid BCD

A nibble greater than 9 is not a valid BCD digit. Receiving one indicates a wiring fault, a failed thumbwheel, noise, or a source that is actually pure binary.

| Word (hex) | Valid BCD? | Reason |
| --- | --- | --- |
| `16#0472` | Yes | Every nibble is 0 to 9 |
| `16#09A3` | No | The nibble `A` (1010) is invalid |
| `16#FFFF` | No | All nibbles are invalid; an unwired or faulted input often reads this way |

A common validation technique tests each nibble after masking:

```iecst
(* Check that every nibble of a 16-bit word is a valid BCD digit (0 to 9) *)
FUNCTION IsValidBcd16 : BOOL
VAR_INPUT
    Value : WORD;
END_VAR
VAR
    Nib0, Nib1, Nib2, Nib3 : WORD;
END_VAR

Nib0 := Value AND 16#000F;
Nib1 := SHR(Value, 4)  AND 16#000F;
Nib2 := SHR(Value, 8)  AND 16#000F;
Nib3 := SHR(Value, 12) AND 16#000F;

IsValidBcd16 := (Nib0 <= 9) AND (Nib1 <= 9) AND (Nib2 <= 9) AND (Nib3 <= 9);
END_FUNCTION
```

#### BCD Arithmetic

Adding two BCD numbers with an ordinary binary adder can produce invalid digits, so a **correction** is needed. When a nibble sum exceeds 9 (or produces a carry out of the nibble), add 6 ($0110_2$) to that nibble. The extra 6 skips the six unused codes `1010` to `1111`.

**Example**

Add BCD `16#27` and `16#38` (decimal 27 + 38 = 65).

**Output**

- Binary addition of the words: `16#27 + 16#38 = 16#5F`
- Low nibble `F` (15) is greater than 9, so add 6: `16#5F + 16#06 = 16#65`
- Result: BCD `16#65`, which is decimal 65.

Hardware and some PLC instructions perform this "decimal adjust" automatically. In practice, most programs avoid doing arithmetic in BCD. The usual approach is to **convert BCD to integer on input, calculate in integer or real, and convert back to BCD on output**.

```mermaid
flowchart LR
    A["BCD source: thumbwheel, display module, legacy device"] --> B["Validate every nibble is 0 to 9"]
    B -->|valid| C["Convert BCD to integer"]
    B -->|invalid| X["Raise fault flag, hold last good value"]
    C --> D["Calculate in INT, DINT, or REAL"]
    D --> E["Convert integer to BCD"]
    E --> F["BCD destination: display, drive parameter, legacy device"]
```

#### Signed and Multi-Word BCD

- BCD has no universal sign convention. Some devices use a dedicated sign bit, a separate sign flag, or the upper nibble (for example `1100` for plus, `1101` for minus in packed-decimal formats). Check the device manual.
- Values beyond four digits span multiple words, and word order varies by device, which is the same concern as with multi-register binary values.

#### BCD in PLC Programming

IEC 61131-3 defines BCD conversion functions that operate on bit-string types:

| Function (IEC style) | Direction | Example |
| --- | --- | --- |
| `WORD_BCD_TO_INT` | 16-bit BCD to integer | `WORD_BCD_TO_INT(16#1952)` → 1952 |
| `INT_TO_BCD_WORD` | Integer to 16-bit BCD | `INT_TO_BCD_WORD(1952)` → `16#1952` |
| `DWORD_BCD_TO_UDINT` and similar | 32-bit variants |  |

[Unverified] Vendors often use different names, including `BCD_TO_INT`, `FRD` / `TOD` (Mitsubishi and some others), `BCD` / `FRD` (Allen-Bradley), and `BCD_TO_I`. Confirm the exact instruction, its valid range, and its fault behavior in the platform manual. Many instructions set a math-overflow or error flag when an invalid nibble is present, and the behavior varies.

```iecst
(* Read a 4-digit thumbwheel (BCD) and write a 4-digit display (BCD) *)
PROGRAM BcdIo
VAR
    ThumbwheelIn AT %IW0  : WORD;    (* BCD from thumbwheel *)
    DisplayOut   AT %QW0  : WORD;    (* BCD to 7-segment display driver *)
    Preset       : INT;
    Count        : INT;
    BcdOk        : BOOL;
END_VAR

BcdOk := IsValidBcd16(ThumbwheelIn);

IF BcdOk THEN
    Preset := WORD_BCD_TO_INT(ThumbwheelIn);
END_IF;

DisplayOut := INT_TO_BCD_WORD(Count);
END_PROGRAM
```

#### Where BCD Appears in Automation

| Application | Why BCD Is Used |
| --- | --- |
| Thumbwheel switches | Each wheel outputs 4 bits for one decimal digit (a 4-digit set uses 16 inputs) |
| Seven-segment displays | A BCD-to-seven-segment decoder maps each nibble onto display segments |
| Digital panel meters and counters | Count and display in decimal digits |
| Legacy PLC data tables and timers | Some older platforms store timer or counter values in BCD |
| Real-time clocks (RTC) | Time and date registers are commonly stored as BCD (hours, minutes, seconds, day, month, year) |
| Some drive and instrument parameters | Operator-friendly entry and display |

**Example**

An RTC register pair returns the time as hours `16#14`, minutes `16#35`, seconds `16#59`.

**Output**

- Decoded as BCD: 14:35:59.
- Read as pure binary, `16#35` would be 53 and `16#59` would be 89, which is impossible for minutes and seconds. The presence of such values is a sign that the registers hold BCD.

#### Thumbwheel Wiring Considerations

- A 4-digit thumbwheel needs 16 digital inputs, and a common line that supplies the signal voltage to each switch.
- Many thumbwheels provide **complement (inverted) output** or an open-circuit "0" or "1" pattern, so the PLC may see the nine's complement of the digit. If values read as 9 minus the dialed digit, the device is in complement mode. Invert the bits in the program or use the device's non-complement output.
- A sinking or sourcing input must match the switch wiring. Diodes may be required in **multiplexed** thumbwheel arrangements, where a strobe output scans the digits one at a time and the PLC reads the digit nibble in turn. Multiplexing saves inputs but needs program logic synchronized to the strobe.

---

### Gray Code

#### Concept

Gray code (also called reflected binary code) arranges the binary numbers so that **two successive values differ in exactly one bit**. The code is **cyclic** in the sense that, for an $n$-bit Gray code, the last value (the highest count) also differs from the first value (zero) in a single bit.

| Decimal | Pure Binary | Gray Code | Bits changed in binary (from previous) | Bits changed in Gray |
| --- | --- | --- | --- | --- |
| 0 | 0000 | 0000 | – | – |
| 1 | 0001 | 0001 | 1 | 1 |
| 2 | 0010 | 0011 | 2 | 1 |
| 3 | 0011 | 0010 | 1 | 1 |
| 4 | 0100 | 0110 | 3 | 1 |
| 5 | 0101 | 0111 | 1 | 1 |
| 6 | 0110 | 0101 | 2 | 1 |
| 7 | 0111 | 0100 | 1 | 1 |
| 8 | 1000 | 1100 | 4 | 1 |
| 9 | 1001 | 1101 | 1 | 1 |
| 10 | 1010 | 1111 | 2 | 1 |
| 11 | 1011 | 1110 | 1 | 1 |
| 12 | 1100 | 1010 | 3 | 1 |
| 13 | 1101 | 1011 | 1 | 1 |
| 14 | 1110 | 1001 | 2 | 1 |
| 15 | 1111 | 1000 | 1 | 1 |
| 0 (wrap) | 0000 | 0000 | 4 | 1 |

In pure binary, the transition from 7 (`0111`) to 8 (`1000`) changes **all four bits at once**. In Gray code the same transition changes only one bit (`0100` to `1100`).

#### Why Single-Bit Change Matters

Physical sensors do not switch every bit at precisely the same instant, because of tolerances in the sensor spacing, edge speeds, and thresholds. Suppose a binary-coded sensor passes from position 7 to position 8 and the bits transition slightly out of sync. At that moment the reader might see `0111`, then `1111` (15), `0000`, or another intermediate pattern before it settles at `1000`. A momentary reading of 15 or 0 when the real position is 7 or 8 is a large, possibly dangerous error in a positioning system.

With Gray code only one bit changes at each boundary. At the instant of transition the reader sees either the old code or the new code, and the worst case error is **one count (one position)**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 330" width="660" height="330" font-family="Arial, sans-serif" font-size="13">
<rect width="660" height="330" fill="#ffffff" />
<text x="330" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Transition 7 to 8: Binary vs. Gray Code (svg_diagram)</text>
<text x="40" y="58" font-weight="bold" fill="#c62828">Pure binary</text>
<g stroke="#333333" stroke-width="1.5">
<rect x="40" y="68" width="120" height="40" fill="#fff8e1" />
<rect x="270" y="68" width="150" height="40" fill="#ffebee" />
<rect x="530" y="68" width="100" height="40" fill="#e8f5e9" />
</g>
<g font-size="18" font-weight="bold" text-anchor="middle" fill="#111111">
<text x="100" y="95">0111 (7)</text>
<text x="345" y="95">0000 or 1111 ?</text>
<text x="580" y="95">1000 (8)</text>
</g>
<g stroke="#333333" stroke-width="1.5" fill="none">
<line x1="160" y1="88" x2="270" y2="88" />
<line x1="420" y1="88" x2="530" y2="88" />
</g>
<text x="345" y="128" text-anchor="middle" font-size="12" fill="#c62828">All 4 bits change; skew can produce any intermediate code</text>
<text x="40" y="182" font-weight="bold" fill="#2e7d32">Gray code</text>
<g stroke="#333333" stroke-width="1.5">
<rect x="40" y="192" width="120" height="40" fill="#fff8e1" />
<rect x="270" y="192" width="150" height="40" fill="#e8f5e9" />
<rect x="530" y="192" width="100" height="40" fill="#e8f5e9" />
</g>
<g font-size="18" font-weight="bold" text-anchor="middle" fill="#111111">
<text x="100" y="219">0100 (7)</text>
<text x="345" y="219">0100 or 1100</text>
<text x="580" y="219">1100 (8)</text>
</g>
<g stroke="#333333" stroke-width="1.5" fill="none">
<line x1="160" y1="212" x2="270" y2="212" />
<line x1="420" y1="212" x2="530" y2="212" />
</g>
<text x="345" y="252" text-anchor="middle" font-size="12" fill="#2e7d32">Only 1 bit changes; the reader sees 7 or 8, never a distant value</text>
<text x="330" y="296" text-anchor="middle" font-size="12" fill="#333333">Worst-case read error at a boundary: binary = large jump, Gray = one count</text>
</svg>

#### Binary-to-Gray Conversion

The Gray code of a binary value $B$ is obtained by XOR-ing the value with itself shifted right by one bit:

$$G = B \oplus (B \gg 1)$$

Bit by bit, with $b_{n-1}$ as the MSB:

$$g_{n-1} = b_{n-1} \qquad g_i = b_{i+1} \oplus b_i \quad (i < n-1)$$

**Example**

Convert binary `1011` (decimal 11) to Gray code.

**Output**

- $g_3 = b_3 = 1$
- $g_2 = b_3 \oplus b_2 = 1 \oplus 0 = 1$
- $g_1 = b_2 \oplus b_1 = 0 \oplus 1 = 1$
- $g_0 = b_1 \oplus b_0 = 1 \oplus 1 = 0$
- Gray code: `1110`, which matches the table above.

Using the shift form: `1011 XOR 0101 = 1110`.

#### Gray-to-Binary Conversion

Each binary bit is the XOR of all Gray bits from the MSB down to that bit position:

$$b_{n-1} = g_{n-1} \qquad b_i = b_{i+1} \oplus g_i \quad (i < n-1)$$

**Example**

Convert Gray `1110` to binary.

**Output**

- $b_3 = g_3 = 1$
- $b_2 = b_3 \oplus g_2 = 1 \oplus 1 = 0$
- $b_1 = b_2 \oplus g_1 = 0 \oplus 1 = 1$
- $b_0 = b_1 \oplus g_0 = 1 \oplus 0 = 1$
- Binary: `1011` (decimal 11).

For a full 16-bit word, the conversion can be implemented as a cascade of shifted XORs:

$$B = G \oplus (G \gg 1) \oplus (G \gg 2) \oplus \dots \oplus (G \gg 15)$$

which is computed efficiently by XOR-folding with shifts of 1, 2, 4, and 8.

```mermaid
flowchart TD
    A["Gray code word G"] --> B["B = G"]
    B --> C["B = B XOR (B shifted right 1)"]
    C --> D["B = B XOR (B shifted right 2)"]
    D --> E["B = B XOR (B shifted right 4)"]
    E --> F["B = B XOR (B shifted right 8)"]
    F --> G["B is the pure binary value for a 16-bit word"]
```

```iecst
(* Gray to binary and binary to Gray for 16-bit words *)
FUNCTION GrayToBinary16 : WORD
VAR_INPUT
    Gray : WORD;
END_VAR
VAR
    B : WORD;
END_VAR

B := Gray;
B := B XOR SHR(B, 1);
B := B XOR SHR(B, 2);
B := B XOR SHR(B, 4);
B := B XOR SHR(B, 8);
GrayToBinary16 := B;
END_FUNCTION

FUNCTION BinaryToGray16 : WORD
VAR_INPUT
    Bin : WORD;
END_VAR

BinaryToGray16 := Bin XOR SHR(Bin, 1);
END_FUNCTION
```

[Unverified] `SHR` is the IEC 61131-3 shift-right function for bit-string types, but its parameter order, handling of the shift count, and the availability of a native Gray-code instruction differ between vendors. Check the platform's instruction reference.

#### Constructing Gray Code by Reflection

The "reflected" name describes a recursive construction:

1. Start with the 1-bit sequence `0, 1`.
2. To build the $(n+1)$-bit sequence, write the $n$-bit sequence, then write it again in **reverse order** below it.
3. Prefix the first half with `0` and the second half (the reflected copy) with `1`.

| Step | Sequence |
| --- | --- |
| 1-bit | 0, 1 |
| Reflect | 0, 1 | 1, 0 |
| Prefix | 00, 01, 11, 10 |
| 2-bit result | 00, 01, 11, 10 |
| 3-bit result | 000, 001, 011, 010, 110, 111, 101, 100 |

Because of the reflection, the sequence is also a **cycle**: the last code (`100` for 3 bits) differs from the first (`000`) by one bit.

#### Properties of Gray Code

| Property | Description |
| --- | --- |
| Unit distance | Adjacent values differ by exactly one bit |
| Cyclic | The last and first values also differ by one bit |
| Not weighted | Bit positions have no fixed numeric weights, so Gray values cannot be added or compared directly as numbers |
| Reflective | The sequence is a mirror image around its midpoint, apart from the MSB |
| Same range as binary | An $n$-bit Gray code covers $2^n$ distinct values |

**Important:** comparing, adding, or scaling a Gray-coded word as if it were binary gives nonsense. Convert to binary first.

#### Gray Code in Absolute Encoders

An **absolute encoder** outputs a unique code for each shaft position, so the position is known immediately at power-up with no homing. A single-turn encoder has a code disc with several concentric tracks. One track corresponds to one bit, and photodetectors (or magnetic sensors) read the tracks.

- The disc is divided into $2^n$ sectors for an $n$-bit resolution.
- Each sector has a unique pattern on the tracks, laid out in Gray code.
- Because only one track changes between sectors, a slight misalignment of the sensors produces at most a one-count error.

**Example**

A 10-bit single-turn absolute encoder.

**Output**

- Number of positions per revolution: $2^{10} = 1024$
- Angular resolution: $360^\circ / 1024 \approx 0.352^\circ$ per count
- Worst-case read error at a sector boundary: one count, or about $0.35^\circ$

**Position to angle:**

$$\theta = \frac{B}{2^{n}} \times 360^\circ$$

where $B$ is the **binary** position (after Gray-to-binary conversion) and $n$ is the number of bits.

**Example**

A 12-bit encoder outputs Gray word `16#0A5C`. Find the angle.

**Output**

- Gray `16#0A5C` = `0000 1010 0101 1100` (the upper four bits are unused for a 12-bit encoder)
- Gray-to-binary conversion by XOR cascade:
  - $b_{11}=g_{11}=1$ (for the 12-bit field `1010 0101 1100`)
  - $b_{10}=1\oplus0=1$, $b_9=1\oplus1=0$, $b_8=0\oplus0=0$
  - $b_7=0\oplus0=0$, $b_6=0\oplus1=1$, $b_5=1\oplus0=1$, $b_4=1\oplus1=0$
  - $b_3=0\oplus0=0$, $b_2=0\oplus1=1$, $b_1=1\oplus1=0$, $b_0=0\oplus0=0$
- Binary: `1100 0110 0100` = `16#C64` = $12\cdot256 + 6\cdot16 + 4 = 3172$
- Angle: $\dfrac{3172}{4096}\times360^\circ \approx 278.8^\circ$

#### Multi-Turn Encoders

Multi-turn absolute encoders add geared tracks (or a battery-backed or energy-harvesting counter) that count revolutions. The turn count is often output in binary or Gray code, and the total position combines the revolution count and the single-turn position. Combining them requires both fields to be converted to binary before use.

#### Encoder Interfaces

| Interface | Notes |
| --- | --- |
| Parallel (Gray or binary outputs) | One wire per bit, so a 12-bit encoder needs 12 inputs, plus power. Simple, but wiring heavy, and uses many PLC inputs |
| SSI (Synchronous Serial Interface) | Serial clocked readout, with Gray or binary format selectable by the device. Reduces wiring |
| BiSS | Fast open-standard serial interface |
| Fieldbus encoders (PROFIBUS, PROFINET, EtherNet/IP, CANopen) | Position is delivered as a binary process value, and the Gray conversion is done inside the encoder |

[Unverified] Whether an SSI encoder delivers binary or Gray code depends on the model and its configuration, so check the datasheet and the configuration switches.

Parallel Gray-code inputs often need filtering and care with wiring. Input filter times, cable length, and noise all matter, and it is good practice to read the word once per scan into a snapshot variable, then convert the snapshot, so that bits are not read at different instants during the scan.

```iecst
(* Read a 12-bit parallel Gray encoder, convert to binary, and compute the angle *)
PROGRAM EncoderGray
VAR
    GrayRaw AT %IW1  : WORD;     (* 12-bit Gray code in the lower bits *)
    GraySnap         : WORD;
    PosBin           : WORD;
    AngleDeg         : REAL;
END_VAR

GraySnap := GrayRaw AND 16#0FFF;           (* single snapshot, mask unused bits *)
PosBin   := GrayToBinary16(GraySnap);
AngleDeg := WORD_TO_REAL(PosBin) / 4096.0 * 360.0;
END_PROGRAM
```

#### Other Uses of Gray Code

- **Rotary and linear absolute scales** in positioning systems and machine tools.
- **Karnaugh maps** in logic design, where adjacent cells differ by one variable, which uses the same single-change principle.
- **Digital-to-analog and analog-to-digital converter** designs and clock-domain-crossing counters in hardware, where a single-bit change avoids sampling errors.
- **Sequential state machine encoding** in logic design to reduce glitches.

---

### Comparing BCD, Binary, and Gray Code

| Attribute | Pure Binary | BCD | Gray Code |
| --- | --- | --- | --- |
| Purpose | Compact storage and arithmetic | Easy decimal display and entry | Glitch-free position sensing |
| Weighted | Yes | Yes (within each digit) | No |
| Bits for 0 to 9,999 | 14 | 16 | 14 |
| Valid patterns | All $2^n$ | Only digits 0 to 9 per nibble | All $2^n$ |
| Changes between adjacent values | 1 to $n$ bits | 1 to several bits | Exactly 1 bit |
| Direct arithmetic | Yes | Needs decimal correction | No, convert first |
| Hex view resembles decimal | No | Yes | No |
| Typical device | Internal PLC data | Thumbwheel, display, RTC | Absolute encoder |

The same value, 25, in each code (8-bit field):

| Code | Bits | Hex |
| --- | --- | --- |
| Pure binary | `0001 1001` | `16#19` |
| BCD | `0010 0101` | `16#25` |
| Gray (of binary 25) | `0001 0101` | `16#15` |

**Example**

Show that decimal 25 gives three different 8-bit patterns.

**Output**

- Binary: 25 = 16 + 8 + 1 = `0001 1001`
- BCD: digits 2 and 5 = `0010 0101`
- Gray: `0001 1001 XOR 0000 1100 = 0001 0101`

Only the knowledge of the encoding tells which number the word `16#25` represents.

```mermaid
flowchart TD
    A["Raw word from device"] --> B{"What is the source?"}
    B -->|"Thumbwheel, RTC, display, legacy timer"| C["Likely BCD: validate nibbles, convert to integer"]
    B -->|"Absolute encoder, parallel or SSI"| D["Likely Gray: confirm in datasheet, convert to binary"]
    B -->|"Analog module, drive, fieldbus process value"| E["Likely binary: apply the documented data type"]
    C --> F["Use the integer in calculations"]
    D --> F
    E --> F
```

---

### Other Related Codes

| Code | Description | Use |
| --- | --- | --- |
| **Excess-3** | BCD plus 3, giving a self-complementing code | Older arithmetic hardware |
| **2421 / 5421 BCD** | Weighted decimal codes with different bit weights | Some legacy displays |
| **Biquinary** | Two-part decimal code with a built-in error check | Early calculators |
| **Johnson / twisted-ring counter** | One-bit change per step in a shift-register counter | Sequencers and decoders |
| **One-hot** | A single bit set for each state | State machines and indicator rows |
| **Parity-checked codes** | Extra bit for single-bit error detection | Serial communication |

These are mentioned for recognition. Standard PLC work mostly uses BCD, binary, and Gray code.

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| A preset entered on a thumbwheel appears as the wrong number (for example 2103 instead of 837) | BCD word treated as binary | Convert with a BCD instruction, not a plain move |
| Value shows as 9 minus the dialed digit | Thumbwheel in complement output mode | Use the non-complement output or invert in software |
| Display shows blank, dashes, or garbage digits | Invalid BCD nibble (A–F) sent to a display driver | Validate the data and clamp the range |
| Value jumps unpredictably, especially near certain positions | Gray code treated as binary, or noisy parallel inputs | Convert Gray to binary, and check the input filters and cabling |
| Position "glitches" for one scan at a boundary | Inputs sampled at different instants | Take a snapshot at one point in the scan, and check the input filter settings |
| Angle is wrong by a consistent offset | Encoder zero not set, or direction reversed | Check the zero offset, and the direction (count up or count down) setting |
| All inputs from a BCD device read 1 (`16#FFFF`) | Broken common, missing power, or an unwired device | Check supply, common terminal, and wiring |
| A BCD conversion instruction faults | Invalid nibble or an out-of-range value | Validate first, and check the instruction's fault flags |
| Time or date values read as odd numbers (for example 89 seconds) | RTC registers in BCD read as binary | Convert with a BCD instruction |

```mermaid
flowchart TD
    A["Wrong or unstable value"] --> B{"Does the hex display look like a decimal number?"}
    B -->|Yes| C["Probably BCD: convert with a BCD instruction"]
    B -->|No| D{"Is the device an absolute encoder?"}
    D -->|Yes| E{"Value glitches near boundaries or jumps?"}
    E -->|Yes| F["Check Gray conversion, snapshot, and input filters"]
    E -->|No| G["Check zero offset, direction, resolution, and scaling"]
    D -->|No| H["Check data type, byte and word order, and scaling"]
```

---

### Practice Problems

#### Problem 1: BCD Decoding

A register holds `16#2506`. Give its value as BCD and as an unsigned integer.

**Output**

- BCD: nibbles 2, 5, 0, 6 give 2506.
- Unsigned integer: $2\cdot4096 + 5\cdot256 + 0\cdot16 + 6 = 8192 + 1280 + 6 = 9478$.

#### Problem 2: Invalid BCD

Is `16#12B4` valid BCD? Explain.

**Output**

No. The nibble `B` (1011, decimal 11) is not a decimal digit. Possible causes include a binary value read as BCD, a wiring fault, or noise.

#### Problem 3: BCD Addition

Add BCD `16#46` and `16#29` with decimal correction.

**Output**

- Binary sum: `16#46 + 16#29 = 16#6F`
- Low nibble `F` exceeds 9, so add 6: `16#6F + 16#06 = 16#75`
- Result: BCD `16#75` = 75, and the check is $46 + 29 = 75$.

#### Problem 4: Binary to Gray

Convert decimal 37 to 8-bit Gray code.

**Output**

- Binary: 37 = `0010 0101`
- Shift right by 1: `0001 0010`
- XOR: `0010 0101 XOR 0001 0010 = 0011 0111`
- Gray code: `0011 0111` = `16#37`

(The Gray code `16#37` is unrelated to the decimal digits 3 and 7. It is purely a coincidence of the hex notation.)

#### Problem 5: Gray to Binary

Convert 8-bit Gray `1001 1100` to binary and decimal.

**Output**

- $b_7 = 1$
- $b_6 = 1\oplus0 = 1$
- $b_5 = 1\oplus0 = 1$
- $b_4 = 1\oplus1 = 0$
- $b_3 = 0\oplus1 = 1$
- $b_2 = 1\oplus1 = 0$
- $b_1 = 0\oplus0 = 0$
- $b_0 = 0\oplus0 = 0$
- Binary: `1110 1000` = `16#E8` = 232

#### Problem 6: Encoder Resolution

A 13-bit absolute encoder is mounted on a conveyor drive roller with a circumference of 0.5 m. What linear distance corresponds to one count, assuming direct coupling?

**Output**

- Counts per revolution: $2^{13} = 8192$
- Distance per count: $\dfrac{0.5\ \text{m}}{8192} \approx 0.061\ \text{mm}$

---

### Good Practice

1. **Identify the code first.** Read the device datasheet to learn whether a word is binary, BCD, or Gray before writing any logic.
2. **Convert at the boundary.** Convert BCD and Gray inputs to integers as soon as they enter the program, calculate in integer or real, and convert to BCD only when writing to a BCD destination.
3. **Validate BCD.** Check that every nibble is 0 to 9 before converting, and define a fallback (hold the last valid value and raise an alarm).
4. **Snapshot parallel inputs.** Copy a parallel Gray or BCD word to a work variable once per scan before using it, so that all bits come from the same instant.
5. **Mask unused bits.** Encoders with fewer bits than the word width may present undefined data in the upper bits.
6. **Document the encoding** in the I/O list and in variable comments (for example `Pos_Gray12`, `Preset_BCD4`), so that other programmers do not misinterpret the data.
7. **Prefer serial or fieldbus encoders** for new installations to reduce wiring and removal of the Gray conversion from the program, while still verifying the device configuration.
8. **Check the vendor documentation.** Instruction names, valid ranges, flag behavior, and the encoder output code vary between products and versions.

---

**Conclusion**

Binary Coded Decimal and Gray code solve two different practical problems. BCD keeps decimal digits visible in the data, which suits thumbwheels, displays, and real-time clocks, at the cost of storage efficiency and awkward arithmetic. Gray code guarantees that only one bit changes between neighboring positions, which suits absolute encoders by limiting the read error at any transition to a single count, at the cost of being non-weighted and requiring conversion before use. In both cases the bit pattern alone does not reveal the meaning. Technicians and programmers must know the source device's code, validate and convert the data at the program boundary, and compute in ordinary binary types.

**Related Topics**

- Binary, octal, decimal, and hexadecimal number systems
- Two's complement and signed number representation
- Bitwise instructions: AND, OR, XOR, shift, and rotate
- Absolute and incremental encoders, including SSI and BiSS interfaces
- Karnaugh maps and Boolean simplification
- Parity, checksums, and CRC for error detection
- Seven-segment display drivers and multiplexed displays
- Real-time clock and timestamp handling in PLCs
- Input filtering, sampling, and scan-synchronous data capture
- Fieldbus process data, byte order, and word order