## Shift and Rotate Instructions


Shift and rotate instructions move the bits of a data word or a bit array toward the most significant or least significant end. They are used for fast multiplication and division by powers of two, extracting and inserting packed bit fields, sequencing outputs (chasers and step sequencers), tracking parts through a conveyor with bit shift registers, serializing and deserializing data, and building FIFO-style bit buffers.

> Instruction names, operand order, supported data widths, carry/status-flag behavior, and the handling of signed values differ by vendor, controller family, and firmware version. Confirm details against the manufacturer's instruction reference for your exact platform.

---

### Learning Progression

We need to build this topic in order, because each layer depends on the previous one:

1. **Bits, words, and bit numbering**, because shifting means relocating bits to new positions in a fixed-width container.
2. **Binary place value**, because the arithmetic effect of a shift (multiply or divide by 2) follows directly from place value.
3. **Two's complement signed numbers**, because right-shifting negative values behaves differently depending on whether the sign bit is preserved.
4. **Execution timing (level versus edge)**, because a shift moves the data again on every scan it executes.
5. **Logical shifts** (SHL, SHR), the simplest case.
6. **Arithmetic shifts**, which preserve the sign.
7. **Rotates**, where no bits are lost.
8. **Rotates through carry**, an extra-bit variant on some platforms.
9. **Bit shift registers on arrays** (BSL, BSR, SFL, SFR, SFT) used for tracking and sequencing.
10. **Applications and pitfalls**.

---

### Prerequisites

#### Prerequisite 1: Bits, Words, and Bit Numbering

A **bit** holds 0 or 1. A **word** is typically 16 bits and a **double word** is 32 bits. Bits are numbered from the **least significant bit (LSB)**, which is bit 0, to the **most significant bit (MSB)**, which is bit 15 in a 16-bit word.

$$\text{Value} = \sum_{i=0}^{n-1} b_i \cdot 2^i$$

Hexadecimal writes 4 bits per digit. In IEC 61131-3 notation, `16#00FF` is hexadecimal 00FF and `2#1010_0101` is a binary literal.

#### Prerequisite 2: Binary Place Value

Each bit position has weight $2^i$. Moving a bit one position toward the MSB doubles its weight, and moving it one position toward the LSB halves its weight.

**Worked example (8-bit).** The value $6 = \text{2\#0000\_0110}$. Moving every bit one position left gives `2#0000_1100` = $12$, which is $6 \times 2$. Moving every bit one position right gives `2#0000_0011` = $3$, which is $6 \div 2$.

#### Prerequisite 3: Two's Complement Signed Numbers

Signed integers are stored in **two's complement**. The MSB is the sign bit. For an $n$-bit signed integer, the range is:

$$-2^{n-1} \le x \le 2^{n-1} - 1$$

For 8 bits: $-128$ to $127$. The pattern `2#1111_1100` is $-4$ because $252 - 256 = -4$. A negative number has MSB = 1.

#### Prerequisite 4: Execution Timing

An instruction on a rung with true conditions executes **every scan** (level-triggered). A one-shot (edge-triggered) element makes it execute for one scan on a false-to-true transition. A shift applied to its own result moves the data again on every execution, so edge control is essential.

**Checkpoint 1.** Before continuing, confirm you can answer:

- What is `2#0000_0101` after every bit moves one position left? *(`2#0000_1010`, which is 10)*
- What decimal value does `2#1000_0000` have as an 8-bit signed integer? *(−128)*
- If a shift instruction is on a rung that stays true for 100 scans with no one-shot, how many times does it execute? *(100)*

---

### Core Concepts

#### What Shifts and Rotates Have in Common

All of these instructions relocate bits within a fixed-width container. They differ in what happens at the ends:

| Operation | Bits leaving one end | Bits entering the other end |
| --- | --- | --- |
| Shift left (SHL) | Lost (or captured in a carry/status bit on some platforms) | 0 |
| Logical shift right (SHR) | Lost (or captured in carry) | 0 |
| Arithmetic shift right (ASR) | Lost (or captured in carry) | Copy of the sign bit |
| Rotate left (ROL) | Re-enter at the opposite end | The bits that left |
| Rotate right (ROR) | Re-enter at the opposite end | The bits that left |
| Rotate through carry (RCL, RCR) | Go into carry; old carry re-enters | Old carry value |
| Bit shift register (BSL, BSR) | Shifted out of the array end into an unload bit | A new bit supplied as an input |

#### Formal Definitions

For an $n$-bit unsigned word $X$ and shift count $k$ with $0 \le k < n$:

$$\text{SHL}(X, k) = (X \cdot 2^k) \bmod 2^n$$



$$\text{SHR}(X, k) = \left\lfloor \frac{X}{2^k} \right\rfloor$$



$$\text{ROL}(X, k) = \big( (X \ll k) \,\lor\, (X \gg (n - k)) \big) \bmod 2^n$$



$$\text{ROR}(X, k) = \big( (X \gg k) \,\lor\, (X \ll (n - k)) \big) \bmod 2^n$$

Here $\ll$ and $\gg$ denote plain logical shifts, and $\lor$ is bitwise OR.

(svg_diagram) — the raw SVG below renders natively in Markdown environments such as Obsidian.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" font-family="monospace" font-size="13">
<title>Shift and Rotate Operations on an 8-bit Value (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-weight="bold" font-family="sans-serif" fill="currentColor">Shift and Rotate Operations on an 8-bit Value (svg_diagram)</text>
<text x="20" y="58" font-family="sans-serif" fill="currentColor">Original 16#B6</text>
<rect x="200" y="40" width="34" height="26" fill="#dbeafe" stroke="#1e3a8a" /><text x="217" y="58" text-anchor="middle" fill="#111111">1</text>
<rect x="234" y="40" width="34" height="26" fill="#dbeafe" stroke="#1e3a8a" /><text x="251" y="58" text-anchor="middle" fill="#111111">0</text>
<rect x="268" y="40" width="34" height="26" fill="#dbeafe" stroke="#1e3a8a" /><text x="285" y="58" text-anchor="middle" fill="#111111">1</text>
<rect x="302" y="40" width="34" height="26" fill="#dbeafe" stroke="#1e3a8a" /><text x="319" y="58" text-anchor="middle" fill="#111111">1</text>
<rect x="336" y="40" width="34" height="26" fill="#dbeafe" stroke="#1e3a8a" /><text x="353" y="58" text-anchor="middle" fill="#111111">0</text>
<rect x="370" y="40" width="34" height="26" fill="#dbeafe" stroke="#1e3a8a" /><text x="387" y="58" text-anchor="middle" fill="#111111">1</text>
<rect x="404" y="40" width="34" height="26" fill="#dbeafe" stroke="#1e3a8a" /><text x="421" y="58" text-anchor="middle" fill="#111111">1</text>
<rect x="438" y="40" width="34" height="26" fill="#dbeafe" stroke="#1e3a8a" /><text x="455" y="58" text-anchor="middle" fill="#111111">0</text>
<text x="217" y="36" text-anchor="middle" font-size="11" fill="currentColor">b7</text>
<text x="455" y="36" text-anchor="middle" font-size="11" fill="currentColor">b0</text>
<text x="20" y="118" font-family="sans-serif" fill="currentColor">SHL by 1 = 16#6C</text>
<rect x="200" y="100" width="34" height="26" fill="#dcfce7" stroke="#14532d" /><text x="217" y="118" text-anchor="middle" fill="#111111">0</text>
<rect x="234" y="100" width="34" height="26" fill="#dcfce7" stroke="#14532d" /><text x="251" y="118" text-anchor="middle" fill="#111111">1</text>
<rect x="268" y="100" width="34" height="26" fill="#dcfce7" stroke="#14532d" /><text x="285" y="118" text-anchor="middle" fill="#111111">1</text>
<rect x="302" y="100" width="34" height="26" fill="#dcfce7" stroke="#14532d" /><text x="319" y="118" text-anchor="middle" fill="#111111">0</text>
<rect x="336" y="100" width="34" height="26" fill="#dcfce7" stroke="#14532d" /><text x="353" y="118" text-anchor="middle" fill="#111111">1</text>
<rect x="370" y="100" width="34" height="26" fill="#dcfce7" stroke="#14532d" /><text x="387" y="118" text-anchor="middle" fill="#111111">1</text>
<rect x="404" y="100" width="34" height="26" fill="#dcfce7" stroke="#14532d" /><text x="421" y="118" text-anchor="middle" fill="#111111">0</text>
<rect x="438" y="100" width="34" height="26" fill="#dcfce7" stroke="#14532d" /><text x="455" y="118" text-anchor="middle" fill="#111111">0</text>
<text x="490" y="118" font-family="sans-serif" fill="currentColor">top bit 1 lost, 0 enters at b0</text>
<text x="20" y="178" font-family="sans-serif" fill="currentColor">SHR by 1 = 16#5B</text>
<rect x="200" y="160" width="34" height="26" fill="#dcfce7" stroke="#14532d" /><text x="217" y="178" text-anchor="middle" fill="#111111">0</text>
<rect x="234" y="160" width="34" height="26" fill="#dcfce7" stroke="#14532d" /><text x="251" y="178" text-anchor="middle" fill="#111111">1</text>
<rect x="268" y="160" width="34" height="26" fill="#dcfce7" stroke="#14532d" /><text x="285" y="178" text-anchor="middle" fill="#111111">0</text>
<rect x="302" y="160" width="34" height="26" fill="#dcfce7" stroke="#14532d" /><text x="319" y="178" text-anchor="middle" fill="#111111">1</text>
<rect x="336" y="160" width="34" height="26" fill="#dcfce7" stroke="#14532d" /><text x="353" y="178" text-anchor="middle" fill="#111111">1</text>
<rect x="370" y="160" width="34" height="26" fill="#dcfce7" stroke="#14532d" /><text x="387" y="178" text-anchor="middle" fill="#111111">0</text>
<rect x="404" y="160" width="34" height="26" fill="#dcfce7" stroke="#14532d" /><text x="421" y="178" text-anchor="middle" fill="#111111">1</text>
<rect x="438" y="160" width="34" height="26" fill="#dcfce7" stroke="#14532d" /><text x="455" y="178" text-anchor="middle" fill="#111111">1</text>
<text x="490" y="178" font-family="sans-serif" fill="currentColor">bit b0 (0) lost, 0 enters at b7</text>
<text x="20" y="238" font-family="sans-serif" fill="currentColor">ROL by 1 = 16#6D</text>
<rect x="200" y="220" width="34" height="26" fill="#fef3c7" stroke="#92400e" /><text x="217" y="238" text-anchor="middle" fill="#111111">0</text>
<rect x="234" y="220" width="34" height="26" fill="#fef3c7" stroke="#92400e" /><text x="251" y="238" text-anchor="middle" fill="#111111">1</text>
<rect x="268" y="220" width="34" height="26" fill="#fef3c7" stroke="#92400e" /><text x="285" y="238" text-anchor="middle" fill="#111111">1</text>
<rect x="302" y="220" width="34" height="26" fill="#fef3c7" stroke="#92400e" /><text x="319" y="238" text-anchor="middle" fill="#111111">0</text>
<rect x="336" y="220" width="34" height="26" fill="#fef3c7" stroke="#92400e" /><text x="353" y="238" text-anchor="middle" fill="#111111">1</text>
<rect x="370" y="220" width="34" height="26" fill="#fef3c7" stroke="#92400e" /><text x="387" y="238" text-anchor="middle" fill="#111111">1</text>
<rect x="404" y="220" width="34" height="26" fill="#fef3c7" stroke="#92400e" /><text x="421" y="238" text-anchor="middle" fill="#111111">0</text>
<rect x="438" y="220" width="34" height="26" fill="#fef3c7" stroke="#92400e" /><text x="455" y="238" text-anchor="middle" fill="#111111">1</text>
<text x="490" y="238" font-family="sans-serif" fill="currentColor">old b7 (1) wraps to b0</text>
<text x="20" y="298" font-family="sans-serif" fill="currentColor">ROR by 1 = 16#5B</text>
<rect x="200" y="280" width="34" height="26" fill="#fef3c7" stroke="#92400e" /><text x="217" y="298" text-anchor="middle" fill="#111111">0</text>
<rect x="234" y="280" width="34" height="26" fill="#fef3c7" stroke="#92400e" /><text x="251" y="298" text-anchor="middle" fill="#111111">1</text>
<rect x="268" y="280" width="34" height="26" fill="#fef3c7" stroke="#92400e" /><text x="285" y="298" text-anchor="middle" fill="#111111">0</text>
<rect x="302" y="280" width="34" height="26" fill="#fef3c7" stroke="#92400e" /><text x="319" y="298" text-anchor="middle" fill="#111111">1</text>
<rect x="336" y="280" width="34" height="26" fill="#fef3c7" stroke="#92400e" /><text x="353" y="298" text-anchor="middle" fill="#111111">1</text>
<rect x="370" y="280" width="34" height="26" fill="#fef3c7" stroke="#92400e" /><text x="387" y="298" text-anchor="middle" fill="#111111">0</text>
<rect x="404" y="280" width="34" height="26" fill="#fef3c7" stroke="#92400e" /><text x="421" y="298" text-anchor="middle" fill="#111111">1</text>
<rect x="438" y="280" width="34" height="26" fill="#fef3c7" stroke="#92400e" /><text x="455" y="298" text-anchor="middle" fill="#111111">1</text>
<text x="490" y="298" font-family="sans-serif" fill="currentColor">old b0 (0) wraps to b7</text>
<text x="20" y="358" font-family="sans-serif" fill="currentColor">ASR by 1 = 16#DB</text>
<rect x="200" y="340" width="34" height="26" fill="#fee2e2" stroke="#7f1d1d" /><text x="217" y="358" text-anchor="middle" fill="#111111">1</text>
<rect x="234" y="340" width="34" height="26" fill="#fee2e2" stroke="#7f1d1d" /><text x="251" y="358" text-anchor="middle" fill="#111111">1</text>
<rect x="268" y="340" width="34" height="26" fill="#fee2e2" stroke="#7f1d1d" /><text x="285" y="358" text-anchor="middle" fill="#111111">0</text>
<rect x="302" y="340" width="34" height="26" fill="#fee2e2" stroke="#7f1d1d" /><text x="319" y="358" text-anchor="middle" fill="#111111">1</text>
<rect x="336" y="340" width="34" height="26" fill="#fee2e2" stroke="#7f1d1d" /><text x="353" y="358" text-anchor="middle" fill="#111111">1</text>
<rect x="370" y="340" width="34" height="26" fill="#fee2e2" stroke="#7f1d1d" /><text x="387" y="358" text-anchor="middle" fill="#111111">0</text>
<rect x="404" y="340" width="34" height="26" fill="#fee2e2" stroke="#7f1d1d" /><text x="421" y="358" text-anchor="middle" fill="#111111">1</text>
<rect x="438" y="340" width="34" height="26" fill="#fee2e2" stroke="#7f1d1d" /><text x="455" y="358" text-anchor="middle" fill="#111111">1</text>
<text x="490" y="358" font-family="sans-serif" fill="currentColor">sign bit (1) copied into b7 (as signed -74 becomes -37)</text>
<text x="390" y="400" text-anchor="middle" font-family="sans-serif" fill="currentColor">Source value: 16#B6 = 2#1011_0110 (unsigned 182, signed -74)</text>
</svg>

---

### Logical Shift Instructions

#### Shift Left (SHL)

Every bit moves toward the MSB by $k$ positions. The vacated low-order bits are filled with 0, and bits shifted past the MSB are discarded.

**Worked example (8-bit).** $X = \text{16\#B6} = \text{2\#1011\_0110}$:

| $k$ | Result (binary) | Hex | Unsigned value | Lost bits |
| --- | --- | --- | --- | --- |
| 0 | `1011 0110` | `B6` | 182 | none |
| 1 | `0110 1100` | `6C` | 108 | `1` |
| 2 | `1101 1000` | `D8` | 216 | `10` |
| 4 | `0110 0000` | `60` | 96 | `1011` |

Check using the formula: $\text{SHL}(182, 1) = 364 \bmod 256 = 108$. The result is not $2 \times 182$ because the top bit overflowed the 8-bit container.

#### Shift Right (SHR, Logical)

Every bit moves toward the LSB by $k$ positions. Vacated high-order bits are filled with 0.

**Worked example (8-bit).** $X = \text{16\#B6}$:

| $k$ | Result (binary) | Hex | Unsigned value |
| --- | --- | --- | --- |
| 1 | `0101 1011` | `5B` | 91 |
| 2 | `0010 1101` | `2D` | 45 |
| 4 | `0000 1011` | `0B` | 11 |

Check: $\lfloor 182 / 2 \rfloor = 91$, and $\lfloor 182 / 4 \rfloor = 45$.

#### Multiplication and Division by Powers of Two

For **unsigned** values that do not overflow:

| Shift | Effect |
| --- | --- |
| Left by $k$ | $\times 2^k$ |
| Right by $k$ | $\div 2^k$, remainder discarded (floor) |

**Worked example.** Multiply $25$ by $8$ using a shift: $25 = \text{2\#0001\_1001}$, and `SHL` by 3 gives `2#1100_1000` = $200 = 25 \times 8$.

> **Overflow check.** The result is correct only if no 1-bits are shifted out. The largest unsigned 8-bit value that survives a left shift by $k$ is $\lfloor 255 / 2^k \rfloor$. For $k = 3$, that is $31$. Shifting $40$ left by 3 would give $320 \bmod 256 = 64$, which is wrong as a product.

#### Syntax by Platform

| Platform | Instructions | Operands (typical) |
| --- | --- | --- |
| IEC 61131-3 | `SHL`, `SHR` | `IN` (bit string), `N` (number of positions) |
| Siemens TIA Portal | `SHL`, `SHR` | `IN`, `N`, `OUT`; operate on bit-string and integer types |
| Siemens STL (legacy) | `SLW`, `SRW` (word), `SLD`, `SRD` (double word) | Shift count in the accumulator or as a parameter |
| Rockwell Logix | `BSL`, `BSR` (bit arrays); word shifts via `SHL`/`SHR` where supported, or via multiply/divide by $2^k$ | [Unverified] Word-shift instruction availability varies by controller type and firmware version |
| Rockwell SLC 500 / PLC-5 | `SFL`, `SFR` (word-file shifts); `BSL`, `BSR` (bit file shifts) | See the array-based section below |
| Mitsubishi | `SHL`, `SHR` (n bits), `SFTL`, `SFTR` (bit device shifts) | `S`/`D`, `n` |
| Omron | `ASL`, `ASR` (1 bit), `SFT` (shift register), `SLD`, `SRD` (digit shift) | Word operands |
| CODESYS / TwinCAT | `SHL`, `SHR` | `IN`, `N` |

#### Structured Text Examples

```iecst
(* Multiply by 8 (unsigned, check overflow first) *)
IF Value <= 8191 THEN                       (* 65535 / 8 = 8191 for a 16-bit word *)
    Scaled := SHL(IN := Value, N := 3);
END_IF;

(* Extract the high byte of a 16-bit word *)
High_Byte := SHR(IN := Word_In, N := 8) AND 16#00FF;

(* Build a 16-bit word from two bytes *)
Word_Out := SHL(IN := WORD#High_Byte, N := 8) OR WORD#Low_Byte;
```

> Type conversion syntax (`WORD#...`, or explicit functions such as `BYTE_TO_WORD`) differs by compiler. Use the form your platform accepts.

#### Ladder Pattern (Rockwell-style notation)

```text
|--[ XIC Shift_Cmd ]--[ ONS Shift_OSR ]--[ SHL  Source: Pattern   Count: 1   Dest: Pattern ]--|
```

The one-shot (`ONS`) ensures the pattern moves exactly one position per command.

---

### Arithmetic Shift Instructions

#### Prerequisite: Why Sign Matters

In two's complement, a negative number has MSB = 1. A logical shift right inserts 0 at the MSB, so a negative number becomes positive, which breaks division. An **arithmetic shift right** copies the original sign bit into the vacated positions so the value stays negative.

#### Behavior

| Operation | Vacated bits |
| --- | --- |
| Arithmetic shift left (ASL) | Low bits filled with 0 (same as logical shift left) |
| Arithmetic shift right (ASR) | High bits filled with copies of the sign bit |

**Worked example (8-bit signed).** $X = \text{2\#1011\_0110}$, which is $-74$:

| Operation | Result (binary) | Signed value |
| --- | --- | --- |
| Logical SHR by 1 | `0101 1011` | $+91$ |
| Arithmetic ASR by 1 | `1101 1011` | $-37$ |

Check: $-74 / 2 = -37$.

#### Rounding Behavior of ASR on Negative Odd Numbers

Arithmetic shift right rounds toward negative infinity (floor), which differs from integer division that truncates toward zero on many platforms:

$$\text{ASR}(x, k) = \left\lfloor \frac{x}{2^k} \right\rfloor$$

| $x$ | $x \gg 1$ (arithmetic) | $x \div 2$ (truncating) |
| --- | --- | --- |
| $-5$ | $-3$ | $-2$ |
| $-4$ | $-2$ | $-2$ |
| $5$ | $2$ | $2$ |

The difference appears only for negative values that are not exact multiples of $2^k$. [Unverified] Integer division rounding in the platform's division instruction follows the platform's documentation; most IEC runtimes truncate toward zero.

#### Platform Notes

- Omron provides dedicated `ASL` and `ASR` (arithmetic shift left and right by 1 bit).
- Siemens `SHR` on signed integer types (such as `INT` and `DINT`) performs an arithmetic shift in the documented behavior, while on bit-string types (`WORD`, `DWORD`) it performs a logical shift. [Unverified] Verify for your CPU family and firmware, because this is a common source of mistakes.
- IEC 61131-3 defines `SHR` for bit strings. Using it on signed integers can be rejected or implementation-defined.

#### Portable Arithmetic Right Shift (Manual Sign Fill)

When a platform lacks an arithmetic shift for the data type, build one from a logical shift plus a sign-fill mask:

$$\text{ASR}_{16}(X, k) = \text{SHR}(X, k) \;\lor\; \big( \text{sign}(X) \cdot (\text{16\#FFFF} \ll (16 - k)) \big)$$

```iecst
(* Arithmetic shift right of a 16-bit WORD by K, 1 <= K <= 15 *)
Result := SHR(IN := X, N := K);
IF (X AND 16#8000) <> 0 THEN
    Result := Result OR SHL(IN := 16#FFFF, N := 16 - K);
END_IF;
```

**Worked example.** $X = \text{16\#FF38}$ ($-200$), $K = 2$:

1. $\text{SHR}(\text{16\#FF38}, 2) = \text{16\#3FCE}$
2. $\text{SHL}(\text{16\#FFFF}, 14) = \text{16\#C000}$
3. $\text{16\#3FCE} \lor \text{16\#C000} = \text{16\#FFCE}$, which is $-50$ as a signed 16-bit value, and $-200 / 4 = -50$.

---

### Rotate Instructions

#### Concept

A **rotate** treats the word as a ring. Bits that leave one end re-enter at the other end, so **no information is lost** and the original pattern returns after $n$ single-bit rotations in an $n$-bit word.

#### Behavior

| Operation | Effect |
| --- | --- |
| ROL by $k$ | Moves bits toward the MSB; the $k$ bits leaving the MSB end re-enter at the LSB end |
| ROR by $k$ | Moves bits toward the LSB; the $k$ bits leaving the LSB end re-enter at the MSB end |

**Worked example (8-bit).** $X = \text{16\#B6} = \text{2\#1011\_0110}$:

| Operation | Result (binary) | Hex |
| --- | --- | --- |
| `ROL` by 1 | `0110 1101` | `6D` |
| `ROL` by 2 | `1101 1010` | `DA` |
| `ROL` by 4 | `0110 1011` | `6B` |
| `ROR` by 1 | `0101 1011` | `5B` |
| `ROR` by 3 | `1101 0110` | `D6` |

Check of the formula for $\text{ROL}(X, 1)$:

$$\big( (\text{16\#B6} \ll 1) \,\lor\, (\text{16\#B6} \gg 7) \big) \bmod 256 = (\text{16\#16C} \lor \text{16\#01}) \bmod 256 = \text{16\#6D}$$

#### Rotation Identities

| Identity | Statement |
| --- | --- |
| Full rotation | $\text{ROL}(X, n) = X$ for an $n$-bit word |
| Inverse | $\text{ROR}(\text{ROL}(X, k), k) = X$ |
| Equivalence | $\text{ROL}(X, k) = \text{ROR}(X, n - k)$ |
| Population preserved | The number of 1-bits is unchanged by a rotate |

#### Rotate Through Carry (RCL, RCR)

Some platforms provide a rotate that treats the **carry flag** as an extra bit in the ring, making the ring $n + 1$ bits long.

| Operation | Behavior |
| --- | --- |
| `RCL` | Carry moves into bit 0; the old MSB moves into carry; others shift left |
| `RCR` | Carry moves into the MSB; the old bit 0 moves into carry; others shift right |

**Worked example (8-bit `RCL`, carry = 1).** $X = \text{2\#1011\_0110}$, carry $= 1$:

|  | Carry | Word |
| --- | --- | --- |
| Before | `1` | `1011 0110` |
| After `RCL` by 1 | `1` (old MSB) | `0110 1101` (old carry enters bit 0) |

Rotate through carry is useful for **serial shifting** of data across multiple words and for moving a single bit between a status flag and a data word. Mitsubishi provides `RCL` and `RCR`, and Siemens STL provides `RLDA` and `RRDA` (rotate the accumulator through condition code bit CC1). Platforms without a carry flag (including most IEC runtimes) need a manual implementation:

```iecst
(* Multi-word shift left by 1 across two WORDs: High:Low, bit-in comes from Carry_In *)
Carry_Out := (Low  AND 16#8000) <> 0;
Low  := SHL(IN := Low,  N := 1);
IF Carry_In THEN Low := Low OR 16#0001; END_IF;

Mid_Carry := (High AND 16#8000) <> 0;
High := SHL(IN := High, N := 1);
IF Carry_Out THEN High := High OR 16#0001; END_IF;
```

#### Syntax by Platform

| Platform | Rotate instructions |
| --- | --- |
| IEC 61131-3 | `ROL`, `ROR` (`IN`, `N`) |
| Siemens TIA Portal | `ROL`, `ROR` |
| Siemens STL (legacy) | `RLD`, `RRD` (rotate double word), `RLDA`, `RRDA` (through CC1) |
| Mitsubishi | `ROL`, `ROR`, `RCL`, `RCR` (and `DROL`, `DROR` for 32-bit) |
| Omron | `ROL`, `ROR`, `RLNC`, `RRNC` (rotate without carry) variants; family-dependent |
| Rockwell Logix | [Unverified] No standard dedicated word-rotate in some Logix versions; build from `SHL`/`SHR` and `OR`, or use a `BSL`/`BSR` array loop |
| CODESYS / TwinCAT | `ROL`, `ROR` |

#### Structured Text Example: Rotating Chaser Light

```iecst
(* Rotate one lit output left every time Step_Pulse goes TRUE *)
IF Init THEN
    Chaser := 16#0001;                          (* start with only bit 0 lit *)
ELSIF Step_Pulse_Rising THEN
    Chaser := ROL(IN := Chaser, N := 1);
END_IF;
```

**Output** (pattern across successive pulses, 8 LEDs shown)

| Pulse | `Chaser` (binary, 8 low bits) |
| --- | --- |
| Init | `0000 0001` |
| 1 | `0000 0010` |
| 2 | `0000 0100` |
| 3 | `0000 1000` |
| ... | ... |
| 7 | `1000 0000` |

On a 16-bit word, the single lit bit passes through all 16 positions and then returns to bit 0 without extra logic, which is the advantage of a rotate over a shift.

#### Rotating a Pattern a Variable Amount

When $N$ can exceed the word width, reduce it first:

$$N_{eff} = N \bmod n$$

```iecst
N_Eff := N MOD 16;                      (* for a 16-bit word *)
Result := ROL(IN := Pattern, N := N_Eff);
```

Behavior for $N \ge n$ is platform-defined ([Unverified]: some platforms mask the count, some give 0, some fault), so reducing it explicitly removes the ambiguity.

---

### Bit Shift Register Instructions (Array-Based)

#### Prerequisite: Bit Arrays

A **bit array** is a contiguous run of bits (for example 24 bits that span two and a half 16-bit words), treated as a single ordered string. Bit shift instructions operate on the whole array, not a single word, and allow the length to be set to any number of bits.

#### Purpose

A bit shift register moves every bit in the array one position per trigger and brings in one new bit at one end. The bit that leaves the other end goes to an **unload** bit. Uses include:

- **Tracking parts** along a conveyor, one bit per station
- **Sequencers** that step through lit stages
- **Delay lines** that reproduce an input pattern after a fixed number of triggers
- **Reject tracking**, where a reject decision made at an inspection station is applied downstream after $n$ shifts

#### Typical Operands

| Operand | Meaning |
| --- | --- |
| File / Array | Starting address of the bit array |
| Control | A structure holding the length, enable, unload, and done status bits |
| Bit address (source) | The bit value shifted into the array |
| Length | Number of bits in the array |

#### Rockwell Logix: BSL and BSR

| Item | `BSL` (Bit Shift Left) | `BSR` (Bit Shift Right) |
| --- | --- | --- |
| Direction | Toward higher bit numbers | Toward lower bit numbers |
| Bit shifted in | Source Bit enters at bit 0 | Source Bit enters at the highest bit (index `Length - 1`) |
| Bit shifted out | Highest bit goes to the Unload bit | Bit 0 goes to the Unload bit |
| Trigger | Executes on false-to-true transition of the rung | Same |

The Logix control structure includes the members `.EN` (enable), `.DN` (done), `.ER` (error), `.UL` (unload), and `.LEN` (length in bits). The instruction executes once on a rung transition from false to true, and the `.EN` bit is used internally to detect the edge. [Unverified] Whether the instruction needs an external one-shot in a given controller generation is documented in the instruction reference; the edge-sensitive behavior is the commonly documented behavior.

**Worked example.** `BSL` on a 6-bit array `Track`, Source Bit = 1, initial `Track = 2#001010` (bit 0 on the right):

| Trigger | Before | Action | After | Unload bit |
| --- | --- | --- | --- | --- |
| 1 | `001010` | Shift left, insert 1 | `010101` | 0 (old bit 5) |
| 2 | `010101` | Shift left, insert 0 | `101010` | 0 |
| 3 | `101010` | Shift left, insert 0 | `010100` | 1 (old bit 5) |

The unload bit at trigger 3 is 1, which is the signal that a tracked item has reached the end of the line.

#### Rockwell SLC 500 / PLC-5

- `BSL` and `BSR` take a File address (for example `#B3:1`), a Control element (for example `R6:0`), a Bit Address (the input), and a Length.
- `SFL` (File Shift Left) and `SFR` (File Shift Right) shift whole **words** in a file, not bits, and use a stack-like control element.

#### Omron: SFT

`SFT` (Shift Register) uses three inputs: a data input, a shift-clock input, and a reset input, plus a start word and end word. On each rising edge of the shift clock, every bit in the range moves one position and the data input value enters the first bit.

#### Mitsubishi: SFTL and SFTR

`SFTL` and `SFTR` shift bit devices (for example `M0` through `M15`) by $n$ positions, with a specified shift range length and shift quantity. The instruction executes on the rising edge when the `P` suffix form (`SFTLP`, `SFTRP`) is used. [Unverified] Without the `P` suffix, the instruction runs every scan the condition is true.

#### Siemens

TIA Portal has no dedicated array-level bit shift register instruction in the basic instruction set. Common approaches:

- Use `SHL`/`SHR` on a `DWORD` or `LWORD` (up to 32 or 64 positions)
- Use slice access (`%X`) with a `FOR` loop on larger arrays of `BOOL`
- Use `ARRAY OF BOOL` with `MOVE_BLK` shifting element-by-element

#### Portable Structured Text Implementation (BOOL Array)

```iecst
(* Bit shift register: shift left by one position on Shift_Rising *)
(* Track : ARRAY[0..23] OF BOOL;  index 0 receives new data, index 23 is the end *)
IF Shift_Rising THEN
    Unload_Bit := Track[23];
    FOR i := 23 TO 1 BY -1 DO
        Track[i] := Track[i - 1];
    END_FOR;
    Track[0] := Source_Bit;
END_IF;
```

The loop runs from the high end downward, so no element is overwritten before it has been read. A loop running low to high would overwrite every element with `Track[0]`.

#### Conveyor Tracking Example

**Goal:** An inspection station at position 0 flags a bad part. A reject pusher sits 8 shift positions downstream and must fire when that part arrives. One shift pulse is produced per conveyor index (one part pitch).

```iecst
IF Index_Pulse_Rising THEN
    FOR i := 23 TO 1 BY -1 DO
        Part_Track[i] := Part_Track[i - 1];
    END_FOR;
    Part_Track[0] := Bad_Part_Detected;
END_IF;

Fire_Reject := Part_Track[8];      (* arrives at the pusher after 8 index pulses *)
```

**Output** (bad part detected at index pulse 0)

| After index pulse | `Part_Track[0]` | `Part_Track[7]` | `Part_Track[8]` | `Fire_Reject` |
| --- | --- | --- | --- | --- |
| 0 (detection) | 1 | 0 | 0 | FALSE |
| 7 | 0 | 1 | 0 | FALSE |
| 8 | 0 | 0 | 1 | TRUE |
| 9 | 0 | 0 | 0 | FALSE |

> The track length and tap position must match the physical distance from the sensor to the pusher in conveyor index counts. Parts that stop on the conveyor without index pulses do not advance in the register, which is the intended behavior for a count-driven tracker. If the conveyor can slip or the tracking must be time-based, a different approach (such as an encoder with position values) is more robust.

---

### Using Shifts for Field Packing and Unpacking

#### Extract a Field

To read a field of width $w$ whose lowest bit is at position $p$:

$$\text{Field} = \text{SHR}(X, p) \land (2^w - 1)$$

**Worked example.** Extract bits 8 to 11 of $X = \text{16\#3C7E}$ ($p = 8$, $w = 4$):

1. $\text{SHR}(\text{16\#3C7E}, 8) = \text{16\#003C}$
2. Mask $= 2^4 - 1 = \text{16\#000F}$
3. $\text{16\#003C} \land \text{16\#000F} = \text{16\#000C} = 12$

#### Insert a Field

$$R = \big(X \land \lnot(M \ll p)\big) \lor \big((V \land M) \ll p\big), \quad M = 2^w - 1$$

**Worked example.** Insert $V = 5$ into bits 4 to 7 of $X = \text{16\#12AB}$ ($p = 4$, $w = 4$, $M = \text{16\#000F}$):

1. $M \ll 4 = \text{16\#00F0}$, so $\lnot(M \ll 4) = \text{16\#FF0F}$ (16-bit)
2. $X \land \text{16\#FF0F} = \text{16\#120B}$
3. $(V \land M) \ll 4 = \text{16\#0005} \ll 4 = \text{16\#0050}$
4. $R = \text{16\#120B} \lor \text{16\#0050} = \text{16\#125B}$

```iecst
Mask := 16#000F;
Pos  := 4;
X := (X AND NOT SHL(IN := Mask, N := Pos))
  OR SHL(IN := (V AND Mask), N := Pos);
```

#### Combining and Splitting Words

| Task | Expression |
| --- | --- |
| Two bytes to a word | $W = (B_{high} \ll 8) \lor B_{low}$ |
| Word to high byte | $B_{high} = (W \gg 8) \land \text{16\#FF}$ |
| Word to low byte | $B_{low} = W \land \text{16\#FF}$ |
| Two words to a double word | $D = (W_{high} \ll 16) \lor W_{low}$ |

**Worked example.** $W_{high} = \text{16\#0001}$, $W_{low} = \text{16\#86A0}$ gives $D = \text{16\#000186A0} = 100000$.

#### Byte Swap with Rotate

A byte swap of a 16-bit word (exchanging the high and low bytes) is a rotate by 8:

$$\text{Swap}(W) = \text{ROL}(W, 8)$$

**Worked example.** $W = \text{16\#1234}$, so $\text{ROL}(W, 8) = \text{16\#3412}$. This is a quick way to correct the byte order of 16-bit values received from a device with the opposite endianness. For 32-bit values, a complete byte reversal needs a combination of shifts and masks:

```iecst
Swapped := SHL(IN := D AND 16#000000FF, N := 24)
        OR SHL(IN := D AND 16#0000FF00, N := 8)
        OR SHR(IN := D AND 16#00FF0000, N := 8)
        OR SHR(IN := D AND 16#FF000000, N := 24);
```

---

### Practical Applications

#### Application 1: Fast Multiplication by a Constant

Multiply an unsigned value by 10 using shifts and addition, since $10 = 8 + 2$:

$$10X = (X \ll 3) + (X \ll 1)$$

**Worked example.** $X = 7$: $(7 \ll 3) + (7 \ll 1) = 56 + 14 = 70$.

On modern controllers the multiplication instruction is normally just as fast, so the shift form is mainly relevant on older or minimal processors, or when working purely with bit strings.

#### Application 2: Serial-to-Parallel Conversion

Receive one bit per clock and assemble a byte:

```iecst
IF Clock_Rising THEN
    Shift_Reg := SHL(IN := Shift_Reg, N := 1) OR BOOL_TO_BYTE(Data_In);
    Bit_Count := Bit_Count + 1;
    IF Bit_Count = 8 THEN
        Received_Byte := Shift_Reg;
        Byte_Ready    := TRUE;
        Bit_Count     := 0;
        Shift_Reg     := 0;
    END_IF;
END_IF;
```

**Output** (bits received MSB first: 1, 0, 1, 1, 0, 1, 1, 0)

| Clock | `Data_In` | `Shift_Reg` after (binary) |
| --- | --- | --- |
| 1 | 1 | `0000 0001` |
| 2 | 0 | `0000 0010` |
| 3 | 1 | `0000 0101` |
| 4 | 1 | `0000 1011` |
| 5 | 0 | `0001 0110` |
| 6 | 1 | `0010 1101` |
| 7 | 1 | `0101 1011` |
| 8 | 0 | `1011 0110` |

After the eighth clock, `Received_Byte = 16#B6`.

#### Application 3: Parallel-to-Serial Conversion

Transmit a byte one bit per clock, MSB first:

```iecst
IF Load THEN
    Tx_Reg := Tx_Byte;
    Tx_Count := 0;
ELSIF Clock_Rising AND (Tx_Count < 8) THEN
    Data_Out := (Tx_Reg AND 16#80) <> 0;      (* current MSB *)
    Tx_Reg   := SHL(IN := Tx_Reg, N := 1);
    Tx_Count := Tx_Count + 1;
END_IF;
```

#### Application 4: Step Sequencer

A one-hot step sequencer lights one output at a time:

```iecst
IF Reset_Seq THEN
    Step_Word := 16#0001;
ELSIF Next_Step_Rising THEN
    Step_Word := ROL(IN := Step_Word, N := 1);
END_IF;

Out_1 := (Step_Word AND 16#0001) <> 0;
Out_2 := (Step_Word AND 16#0002) <> 0;
Out_3 := (Step_Word AND 16#0004) <> 0;
```

For a sequence shorter than 16 steps, test for the wrap point and reload:

```iecst
IF (Step_Word AND 16#0040) <> 0 THEN      (* step 7 reached, restart *)
    Step_Word := 16#0001;
END_IF;
```

#### Application 5: Checking a Window of Recent Samples

A bit register can store the last 16 pass/fail results:

```iecst
IF Sample_Done_Rising THEN
    History := SHL(IN := History, N := 1) OR BOOL_TO_WORD(Sample_Pass);
END_IF;

Fail_Count := 0;
Temp := NOT History;                       (* failures are 0 bits *)
WHILE Temp <> 0 DO
    Temp := Temp AND (Temp - 1);
    Fail_Count := Fail_Count + 1;
END_WHILE;
Alarm := Fail_Count >= 3;                  (* three or more failures in the last 16 *)
```

#### Application 6: Divide by Powers of Two for Averaging

Average eight 16-bit samples without a divide instruction:

$$\text{Avg} = \frac{S}{8} = S \gg 3$$

Accumulate in a 32-bit value to avoid overflow: eight samples of up to 65535 sum to 524280, which exceeds the 16-bit range.

**Worked example.** Samples sum to $S = 4000$, so $\text{Avg} = 4000 \gg 3 = 500$.

---

### Choosing the Right Instruction

```mermaid
flowchart TD
    A["Need to move bits"] --> B{"Operate on one word or a long bit array?"}
    B -->|"Long array, tracking or sequencing"| C["Bit shift register: BSL, BSR, SFT, SFTL, or BOOL array loop"]
    B -->|"One word"| D{"Must bits that leave be kept?"}
    D -->|"Yes, wrap around"| E["ROL or ROR"]
    D -->|"Through a carry flag"| F["RCL or RCR, or manual carry logic"]
    D -->|"No, discard"| G{"Signed value being divided?"}
    G -->|"Yes, keep sign"| H["Arithmetic shift right, or manual sign fill"]
    G -->|"No, unsigned or bit string"| I["SHL or SHR"]
```

---

### Execution Control and Safe Usage

| Concern | Guidance |
| --- | --- |
| **Level versus edge execution** | Shifts and rotates whose result goes back into the same tag are non-idempotent, so they run again on every scan. Use a one-shot (`ONS`, `OSR`, `R_TRIG`, `P` suffix) unless continuous motion is intended |
| **Shift count range** | Keep $0 \le N < n$. Behavior for a count of $n$ or larger is platform-defined ([Unverified]), so limit or reduce the count with `MOD` |
| **Data type choice** | Use unsigned or bit-string types (`WORD`, `DWORD`, `BYTE`) for bit manipulation, and signed types only when arithmetic shift behavior is intended |
| **Overflow in left shifts** | Bits shifted past the MSB are lost silently. Check the input range or widen the type first (for example `UINT` to `UDINT`) |
| **Initialization** | Initialize shift registers and chaser words at first scan or on a reset, because an all-zero rotate word stays all-zero forever |
| **One-hot integrity** | A rotating one-hot pattern can become corrupt (two bits set, or none) after a noise event or a force. Add a check that the word has exactly one set bit, and reload if not |
| **Power cycle** | Non-retentive tags clear on power-up. Mark tracking registers retentive if parts remain on the conveyor across a power cycle, and confirm the retention behavior of your platform |
| **Multiple writers** | If two code sections modify the same shift word, the later write in scan order wins. Assign a single owner |

#### Idempotence Summary

| Operation | Repeated every scan gives | Safe level-triggered? |
| --- | --- | --- |
| `Dest := SHL(Source, k)` with a separate destination | Same result every scan | Yes |
| `Word := SHL(Word, k)` (same tag) | Keeps shifting; word becomes 0 after enough scans | No |
| `Word := ROL(Word, k)` (same tag) | Keeps rotating every scan | No |
| `BSL`/`BSR` with documented edge sensitivity | Shifts once per rung transition | Yes, per the documentation (verify) |

---

### Common Mistakes and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| The pattern races through all bits instantly | Shift or rotate on an unconditioned or level-triggered rung | Add a one-shot or use the `P` (pulse) instruction variant |
| Shifted result is 0 after a few scans | Same-tag shift left repeated every scan | Edge-trigger the instruction |
| Negative number becomes large positive after right shift | Logical shift used on a signed value | Use an arithmetic shift, or add manual sign fill |
| Left-shift multiplication gives a wrong product | Result exceeded the data width (overflow) | Widen the data type or check the input range before shifting |
| `ASR` of negative odd values is off by one from division | Arithmetic shift rounds toward negative infinity; division truncates toward zero | Use division when truncation toward zero is required |
| Rotate of a `DINT` behaves strangely | Signed integer type used with a bit operation | Use `DWORD`, or convert with an explicit type conversion |
| Shift by a variable count gives inconsistent results | Count is greater than or equal to the word width | Reduce with `N MOD width` and limit to the valid range |
| Bit shift register output appears at the wrong time | Length or tap position does not match the physical spacing | Recount the stations and set the length or tap accordingly |
| Tracked parts are lost after a power cycle | Shift register tag is not retentive | Make the tag retentive and verify the behavior on download and power-up |
| Chaser lights show two bits lit or none | One-hot pattern corrupted by a force, noise, or a first-scan omission | Add one-hot validation and a reload |
| Loop-based shift register copies one value into every element | Loop direction wrong (low to high) | Loop from the high index down to 1 |
| Byte-swapped data is still incorrect after `ROL 8` | The data is 32 bits wide or the word order also differs | Use the full 32-bit byte reversal or swap the word order as well |

---

### Verification and Testing Practices

1. **Test with known patterns** such as `16#0001`, `16#8000`, `16#AAAA`, and `16#FFFF` so lost, wrapped, or sign-filled bits are easy to see.
2. **Display values in binary or hexadecimal** in the online monitor so bit positions are readable.
3. **Single-step the trigger**: pulse the enabling input once, and confirm that exactly one shift occurred.
4. **Test boundaries**: shift count of 0, 1, $n - 1$, and (if the platform allows) $n$.
5. **Test negative values** if signed types can appear, to expose logical-versus-arithmetic shift differences.
6. **Verify wrap behavior**: for a rotate, confirm that $n$ single-bit rotations return the original value.
7. **Check the unload and input bits** of bit shift registers at the first and last positions.
8. **Test power-cycle and download behavior** for registers that must retain tracking data.

---

### Vendor Quick Reference

| Function | Rockwell Logix | Siemens TIA Portal | Mitsubishi | Omron | IEC ST / CODESYS |
| --- | --- | --- | --- | --- | --- |
| Shift word left | `SHL` where available, or multiply by $2^k$ | `SHL` | `SHL` | `SLD` / `ASL` (family dependent) | `SHL` |
| Shift word right | `SHR` where available, or divide by $2^k$ | `SHR` | `SHR` | `SRD` / `ASR` (family dependent) | `SHR` |
| Arithmetic shift right | Divide, or manual sign fill | `SHR` on signed types | `SAR` / `ASR` (family dependent) | `ASR` | Manual sign fill |
| Rotate left or right | Build from shifts and OR | `ROL`, `ROR` | `ROL`, `ROR` | `ROL`, `ROR` | `ROL`, `ROR` |
| Rotate through carry | Not standard | STL: `RLDA`, `RRDA` | `RCL`, `RCR` | `ROL`, `ROR` (use carry flag) | Manual |
| Bit array shift | `BSL`, `BSR` | `FOR` loop, or `SHL` on a `DWORD` / `LWORD` | `SFTL`, `SFTR` | `SFT` | `FOR` loop on BOOL array |

> Entries marked "family dependent" or "where available" differ across controller families and firmware versions. Verify the exact mnemonic and operands in the instruction reference for your controller.

---

### Review Checkpoints

**Checkpoint 2: Concept check.** Try to answer before reading the answers.

1. What is `16#3C` shifted left by 2 in an 8-bit word, and is the result equal to $60 \times 4$?
2. What is `ROR` by 4 of `16#A5` in an 8-bit word?
3. An 8-bit signed value `2#1111_1000` (−8) is shifted right by 2 using a logical shift and then using an arithmetic shift. What are the two results as signed values?
4. A chaser word starts at `16#0001`. After 5 pulses of `ROL` by 1 on a 16-bit word, what is its value?
5. A reject pusher is 6 stations downstream of an inspection sensor. Which element of a bit shift register (index 0 is the input) should drive the pusher?
6. Extract bits 4 to 7 of `16#9ABC`.

**Answers**

1. $\text{16\#3C} = \text{2\#0011\_1100}$. Shifting left by 2 gives $\text{2\#1111\_0000} = \text{16\#F0} = 240$, and $60 \times 4 = 240$, so yes (no bits were lost).
2. $\text{16\#A5} = \text{2\#1010\_0101}$. Rotating right by 4 swaps the nibbles, giving $\text{2\#0101\_1010} = \text{16\#5A}$.
3. Logical shift right by 2: `2#0011_1110` = $+62$. Arithmetic shift right by 2: `2#1111_1110` = $-2$ (which equals $-8 / 4$).
4. Each pulse doubles the value: $2^5 = 32 = \text{16\#0020}$.
5. Index 6, because a bit entered at index 0 reaches index 6 after 6 shift pulses.
6. $\text{SHR}(\text{16\#9ABC}, 4) = \text{16\#09AB}$, and $\text{16\#09AB} \land \text{16\#000F} = \text{16\#000B} = 11$.

---

**Conclusion**

Shift instructions relocate bits and discard those that leave the container, rotate instructions relocate bits while preserving them in a ring, arithmetic shifts preserve the sign of signed values, and bit shift registers apply the same idea to long bit arrays for tracking and sequencing. Reliable use depends on a few habits: edge-trigger instructions that write back to their own tag, use unsigned or bit-string types for bit manipulation, keep shift counts within the word width, check for overflow in left shifts, initialize and validate one-hot patterns, and confirm the exact instruction mnemonics and edge behavior against the vendor documentation.

**Next Steps**

- Bitwise logic instructions (AND, OR, XOR, NOT) and mask patterns
- FIFO and LIFO stack instructions
- Sequencer instructions (SQO, SQI, SQL) and drum-style control
- Masked move and bit field instructions
- Byte order, word order, and register mapping in communication data
- Retentive memory and power-cycle behavior of tracking data
- Encoder-based position tracking as an alternative to bit shift tracking
- Checksum and CRC calculations that rely on shifts and XOR