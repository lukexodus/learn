## Bitwise Logic Instructions


Bitwise logic instructions apply Boolean operations (AND, OR, XOR, NOT) to every bit position of one or more data words simultaneously. They are used to mask or isolate bits, set and clear individual flags, toggle outputs, detect changed bits, build and decode packed status or control words, compute checksums, and manipulate raw communication data.

> Instruction names, operand order, supported data widths, and status-flag behavior differ by vendor, controller family, and firmware version. Confirm details against the manufacturer's instruction reference for your exact platform.

---

### Learning Progression

We need to build this topic in order, because each layer depends on the previous one:

1. **Binary and hexadecimal notation**, because bitwise instructions act on individual bits, and hexadecimal is the practical way to write bit patterns.
2. **Single-bit Boolean logic and truth tables**, because a bitwise instruction is the same Boolean operation repeated for every bit position.
3. **Bitwise versus Boolean (rung) logic**, because the same names (AND, OR, NOT) mean different things on a rung and on a word.
4. **The four core operations**: AND, OR, XOR, NOT.
5. **Masking patterns**: isolate, set, clear, toggle, and test bits.
6. **Shifts and rotates** (closely related bit-level operations).
7. **Applications**: flags, change detection, parity, checksums, and packed data.
8. **Pitfalls**: data width, sign handling, operator precedence, and scan behavior.

---

### Prerequisites

#### Prerequisite 1: Bits, Bit Numbering, and Hexadecimal

A **bit** holds 0 or 1. A **word** is typically 16 bits and a **double word** is 32 bits. Bits are numbered from the **least significant bit (LSB)**, which is bit 0, up to the **most significant bit (MSB)**, which is bit 15 for a 16-bit word.

$$\text{Value} = \sum_{i=0}^{n-1} b_i \cdot 2^i$$

**Hexadecimal** writes 4 bits per digit, which makes bit patterns readable. In IEC 61131-3 notation, `16#00FF` means hexadecimal 00FF, and `2#1010_0101` means a binary literal.

| Hex digit | Binary | Hex digit | Binary |
| --- | --- | --- | --- |
| 0 | 0000 | 8 | 1000 |
| 1 | 0001 | 9 | 1001 |
| 2 | 0010 | A | 1010 |
| 3 | 0011 | B | 1011 |
| 4 | 0100 | C | 1100 |
| 5 | 0101 | D | 1101 |
| 6 | 0110 | E | 1110 |
| 7 | 0111 | F | 1111 |

**Worked example.** `16#A5` equals `2#1010_0101`, so bits 7, 5, 2, and 0 are set:

$$2^7 + 2^5 + 2^2 + 2^0 = 128 + 32 + 4 + 1 = 165$$

#### Prerequisite 2: Single-Bit Truth Tables

Each bitwise operation is defined by a truth table for one bit position. Let $A$ and $B$ be input bits.

| $A$ | $B$ | AND ($A \land B$) | OR ($A \lor B$) | XOR ($A \oplus B$) | NOT $A$ ($\lnot A$) |
| --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 | 1 |
| 0 | 1 | 0 | 1 | 1 | 1 |
| 1 | 0 | 0 | 1 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 |

**Memory aids**

- AND is 1 only when both inputs are 1.
- OR is 1 when at least one input is 1.
- XOR is 1 when the inputs differ.
- NOT inverts the bit.

#### Prerequisite 3: Bitwise Logic Versus Rung Logic

| Aspect | Rung (Boolean) logic | Bitwise instruction |
| --- | --- | --- |
| Operates on | Single BOOL contacts and coils | Every bit of a WORD or DWORD at once |
| Result | One true or false power-flow state | A new word, one result bit per bit position |
| Example | Two contacts in series | `AND` instruction with two source words |
| Execution | Evaluated as part of rung state | Executes when the rung is true (every scan unless edge-triggered) |

A series pair of contacts on a rung is a Boolean AND of two single bits. The `AND` instruction applies that same function to 16 or 32 bit pairs in one operation.

#### Prerequisite 4: Execution Timing

An instruction placed on a rung with true conditions runs **every scan** (level-triggered). A one-shot (edge-triggered) element makes it run for only one scan on a false-to-true transition. This matters for bitwise operations such as XOR toggles, which flip the data again on every scan if not edge-triggered.

**Checkpoint 1.** Before continuing, confirm you can answer:

- What is `16#F0` in binary? *(`2#1111_0000`)*
- What is the result of $1 \oplus 1$? *(0)*
- Which bit number is the LSB of a 16-bit word? *(Bit 0)*

---

### Core Concepts

#### The Four Core Operations

A bitwise operation takes one or two source words and produces a destination word. The Boolean function is applied independently to each bit position $i$:

$$R_i = A_i \;\text{op}\; B_i \quad \text{for } i = 0, 1, \ldots, n-1$$

| Operation | Symbol | Function on each bit | Typical purpose |
| --- | --- | --- | --- |
| AND | $\land$ | 1 only if both are 1 | Mask (isolate or clear bits) |
| OR | $\lor$ | 1 if either is 1 | Set bits |
| XOR | $\oplus$ | 1 if bits differ | Toggle bits, compare words |
| NOT | $\lnot$ | Inverts each bit | Complement a word or mask |

#### Worked Example of All Four

Let $A = \text{16\#F0F0}$ and $B = \text{16\#FF00}$.

|  | Binary (16-bit) | Hex |
| --- | --- | --- |
| $A$ | `1111 0000 1111 0000` | `F0F0` |
| $B$ | `1111 1111 0000 0000` | `FF00` |
| $A \land B$ | `1111 0000 0000 0000` | `F000` |
| $A \lor B$ | `1111 1111 1111 0000` | `FFF0` |
| $A \oplus B$ | `0000 1111 1111 0000` | `0FF0` |
| $\lnot A$ | `0000 1111 0000 1111` | `0F0F` |

(svg_diagram) — the raw SVG below renders natively in Markdown environments such as Obsidian.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="monospace" font-size="13">
<title>Bitwise Operations on 8-bit Values (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-weight="bold" font-family="sans-serif" fill="currentColor">Bitwise Operations on 8-bit Values (svg_diagram)</text>
<text x="20" y="60" font-family="sans-serif" fill="currentColor">Bit position</text>
<text x="170" y="60" fill="currentColor">7</text><text x="210" y="60" fill="currentColor">6</text><text x="250" y="60" fill="currentColor">5</text><text x="290" y="60" fill="currentColor">4</text>
<text x="330" y="60" fill="currentColor">3</text><text x="370" y="60" fill="currentColor">2</text><text x="410" y="60" fill="currentColor">1</text><text x="450" y="60" fill="currentColor">0</text>
<text x="20" y="95" font-family="sans-serif" fill="currentColor">A = 16#CA</text>
<rect x="160" y="75" width="30" height="28" fill="#dbeafe" stroke="#1e3a8a" /><text x="175" y="94" text-anchor="middle" fill="#111111">1</text>
<rect x="200" y="75" width="30" height="28" fill="#dbeafe" stroke="#1e3a8a" /><text x="215" y="94" text-anchor="middle" fill="#111111">1</text>
<rect x="240" y="75" width="30" height="28" fill="#dbeafe" stroke="#1e3a8a" /><text x="255" y="94" text-anchor="middle" fill="#111111">0</text>
<rect x="280" y="75" width="30" height="28" fill="#dbeafe" stroke="#1e3a8a" /><text x="295" y="94" text-anchor="middle" fill="#111111">0</text>
<rect x="320" y="75" width="30" height="28" fill="#dbeafe" stroke="#1e3a8a" /><text x="335" y="94" text-anchor="middle" fill="#111111">1</text>
<rect x="360" y="75" width="30" height="28" fill="#dbeafe" stroke="#1e3a8a" /><text x="375" y="94" text-anchor="middle" fill="#111111">0</text>
<rect x="400" y="75" width="30" height="28" fill="#dbeafe" stroke="#1e3a8a" /><text x="415" y="94" text-anchor="middle" fill="#111111">1</text>
<rect x="440" y="75" width="30" height="28" fill="#dbeafe" stroke="#1e3a8a" /><text x="455" y="94" text-anchor="middle" fill="#111111">0</text>
<text x="20" y="135" font-family="sans-serif" fill="currentColor">B = 16#0F</text>
<rect x="160" y="115" width="30" height="28" fill="#fef3c7" stroke="#92400e" /><text x="175" y="134" text-anchor="middle" fill="#111111">0</text>
<rect x="200" y="115" width="30" height="28" fill="#fef3c7" stroke="#92400e" /><text x="215" y="134" text-anchor="middle" fill="#111111">0</text>
<rect x="240" y="115" width="30" height="28" fill="#fef3c7" stroke="#92400e" /><text x="255" y="134" text-anchor="middle" fill="#111111">0</text>
<rect x="280" y="115" width="30" height="28" fill="#fef3c7" stroke="#92400e" /><text x="295" y="134" text-anchor="middle" fill="#111111">0</text>
<rect x="320" y="115" width="30" height="28" fill="#fef3c7" stroke="#92400e" /><text x="335" y="134" text-anchor="middle" fill="#111111">1</text>
<rect x="360" y="115" width="30" height="28" fill="#fef3c7" stroke="#92400e" /><text x="375" y="134" text-anchor="middle" fill="#111111">1</text>
<rect x="400" y="115" width="30" height="28" fill="#fef3c7" stroke="#92400e" /><text x="415" y="134" text-anchor="middle" fill="#111111">1</text>
<rect x="440" y="115" width="30" height="28" fill="#fef3c7" stroke="#92400e" /><text x="455" y="134" text-anchor="middle" fill="#111111">1</text>
<text x="20" y="185" font-family="sans-serif" fill="currentColor">A AND B = 16#0A</text>
<rect x="160" y="165" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="175" y="184" text-anchor="middle" fill="#111111">0</text>
<rect x="200" y="165" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="215" y="184" text-anchor="middle" fill="#111111">0</text>
<rect x="240" y="165" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="255" y="184" text-anchor="middle" fill="#111111">0</text>
<rect x="280" y="165" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="295" y="184" text-anchor="middle" fill="#111111">0</text>
<rect x="320" y="165" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="335" y="184" text-anchor="middle" fill="#111111">1</text>
<rect x="360" y="165" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="375" y="184" text-anchor="middle" fill="#111111">0</text>
<rect x="400" y="165" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="415" y="184" text-anchor="middle" fill="#111111">1</text>
<rect x="440" y="165" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="455" y="184" text-anchor="middle" fill="#111111">0</text>
<text x="20" y="235" font-family="sans-serif" fill="currentColor">A OR B = 16#CF</text>
<rect x="160" y="215" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="175" y="234" text-anchor="middle" fill="#111111">1</text>
<rect x="200" y="215" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="215" y="234" text-anchor="middle" fill="#111111">1</text>
<rect x="240" y="215" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="255" y="234" text-anchor="middle" fill="#111111">0</text>
<rect x="280" y="215" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="295" y="234" text-anchor="middle" fill="#111111">0</text>
<rect x="320" y="215" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="335" y="234" text-anchor="middle" fill="#111111">1</text>
<rect x="360" y="215" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="375" y="234" text-anchor="middle" fill="#111111">1</text>
<rect x="400" y="215" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="415" y="234" text-anchor="middle" fill="#111111">1</text>
<rect x="440" y="215" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="455" y="234" text-anchor="middle" fill="#111111">1</text>
<text x="20" y="285" font-family="sans-serif" fill="currentColor">A XOR B = 16#C5</text>
<rect x="160" y="265" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="175" y="284" text-anchor="middle" fill="#111111">1</text>
<rect x="200" y="265" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="215" y="284" text-anchor="middle" fill="#111111">1</text>
<rect x="240" y="265" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="255" y="284" text-anchor="middle" fill="#111111">0</text>
<rect x="280" y="265" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="295" y="284" text-anchor="middle" fill="#111111">0</text>
<rect x="320" y="265" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="335" y="284" text-anchor="middle" fill="#111111">0</text>
<rect x="360" y="265" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="375" y="284" text-anchor="middle" fill="#111111">1</text>
<rect x="400" y="265" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="415" y="284" text-anchor="middle" fill="#111111">0</text>
<rect x="440" y="265" width="30" height="28" fill="#dcfce7" stroke="#14532d" /><text x="455" y="284" text-anchor="middle" fill="#111111">1</text>
</svg>

---

### Instruction Syntax by Platform

| Platform | AND | OR | XOR | NOT | Notes |
| --- | --- | --- | --- | --- | --- |
| Rockwell Logix (Studio 5000) | `AND` | `OR` | `XOR` | `NOT` | Operands: Source A, Source B, Dest (`NOT` has one source). Also available inside `CPT` as `AND`, `OR`, `XOR`, `NOT` operators |
| Rockwell SLC 500 / PLC-5 | `AND` | `OR` | `XOR` | `NOT` | 16-bit integer words (N files, B files) |
| Siemens TIA Portal (S7-1200/1500) | `AND` (word-type) | `OR` | `XOR` | `INV` (Invert) | Operands are bit strings such as BYTE, WORD, DWORD; the same graphical boxes also serve single-BOOL logic depending on operand type |
| Siemens STL (legacy S7-300/400) | `AW`, `AD` | `OW`, `OD` | `XOW`, `XOD` | `INVI`, `INVD` | Operate on the accumulator (word and double word forms) |
| Mitsubishi | `WAND`, `WOR`, `WXOR`, `WXNR` | (as listed) | (as listed) | `CML` (complement move) | 16-bit forms; `DAND`, `DOR`, `DXOR` for 32-bit |
| Omron | `ANDW`, `ORW`, `XORW`, `XNRW` | (as listed) | (as listed) | `COM` | Word forms; `ANDL`, `ORWL`, `XORL` for double word |
| IEC 61131-3 Structured Text | `AND` or `&` | `OR` | `XOR` | `NOT` | Applied to BOOL gives Boolean logic; applied to BYTE, WORD, DWORD, LWORD gives bitwise logic |

#### Ladder Pattern (Rockwell-style notation)

```text
|--[ XIC Mask_Enable ]--[ AND  Source A: Input_Word   Source B: 16#00FF   Dest: Low_Byte_Only ]--|
```

#### Structured Text Equivalent

```iecst
IF Mask_Enable THEN
    Low_Byte_Only := Input_Word AND 16#00FF;
END_IF;
```

> In IEC 61131-3 Structured Text, the type of the operands decides the meaning. `AND` on two `BOOL` values is a Boolean operation, while `AND` on two `WORD` values is bitwise. Some compilers also allow bitwise operators on integer types such as `INT` or `DINT`. [Unverified] Whether bitwise operators on signed integers are accepted without conversion is implementation-dependent; check your compiler.

---

### Masking Patterns

A **mask** is a constant (or variable) word whose 1-bits select which bit positions an operation affects. The five standard patterns follow. In each, $M$ is the mask, $X$ is the target word, and bit positions with $M_i = 1$ are the ones being targeted.

| Goal | Operation | Formula | Why it works |
| --- | --- | --- | --- |
| **Isolate** (keep selected bits, zero the rest) | AND with mask | $R = X \land M$ | $x \land 1 = x$ and $x \land 0 = 0$ |
| **Clear** (force selected bits to 0) | AND with inverted mask | $R = X \land \lnot M$ | $x \land 0 = 0$ at selected positions; $x \land 1 = x$ elsewhere |
| **Set** (force selected bits to 1) | OR with mask | $R = X \lor M$ | $x \lor 1 = 1$ and $x \lor 0 = x$ |
| **Toggle** (flip selected bits) | XOR with mask | $R = X \oplus M$ | $x \oplus 1 = \lnot x$ and $x \oplus 0 = x$ |
| **Test** (is any selected bit set) | AND with mask, compare to 0 | $(X \land M) \ne 0$ | The result is nonzero if any selected bit is 1 |

#### Worked Examples

Let $X = \text{16\#B6}$ (`2#1011_0110`) and $M = \text{16\#0F}$ (`2#0000_1111`).

| Operation | Computation | Result |
| --- | --- | --- |
| Isolate low nibble | `1011 0110` AND `0000 1111` | `0000 0110` = `16#06` |
| Clear low nibble | `1011 0110` AND `1111 0000` | `1011 0000` = `16#B0` |
| Set low nibble | `1011 0110` OR `0000 1111` | `1011 1111` = `16#BF` |
| Toggle low nibble | `1011 0110` XOR `0000 1111` | `1011 1001` = `16#B9` |

**Test example.** To test whether bit 2 of $X$ is set, use $M = 2^2 = \text{16\#04}$:

$$X \land M = \text{16\#B6} \land \text{16\#04} = \text{16\#04} \ne 0 \Rightarrow \text{bit 2 is set}$$

#### Building a Single-Bit Mask

The mask for bit $n$ is:

$$M_n = 2^n$$

| Bit $n$ | Mask (hex, 16-bit) |
| --- | --- |
| 0 | `16#0001` |
| 3 | `16#0008` |
| 7 | `16#0080` |
| 15 | `16#8000` |

In Structured Text, `SHL(IN := 1, N := n)` produces the same mask for a variable bit number.

#### Structured Text Pattern Set

```iecst
(* Isolate bits 4 to 7 (the high nibble of the low byte) *)
Field := (Control_Word AND 16#00F0);

(* Isolate and right-justify that field *)
Field_Value := SHR(IN := (Control_Word AND 16#00F0), N := 4);

(* Set bit 3 *)
Control_Word := Control_Word OR 16#0008;

(* Clear bit 3 *)
Control_Word := Control_Word AND NOT 16#0008;
(* equivalent: Control_Word AND 16#FFF7 for a 16-bit word *)

(* Toggle bit 3 (use an edge trigger!) *)
Control_Word := Control_Word XOR 16#0008;

(* Test bit 3 *)
Bit3_Is_Set := (Control_Word AND 16#0008) <> 0;
```

> **Operator precedence.** In many IEC languages, comparison operators bind more loosely than `AND`, but some other languages (for example C) differ. Use parentheses around bitwise expressions before comparing, as shown above, to avoid precedence mistakes.

#### Replacing a Field (Clear Then Set)

To write a new value into a bit field without disturbing other bits, clear the field and OR in the new value:

$$R = (X \land \lnot M) \lor (V \land M)$$

**Worked example.** Replace bits 4 to 7 of $X = \text{16\#12AB}$ with $V = \text{16\#0070}$, using $M = \text{16\#00F0}$:

1. $X \land \lnot M = \text{16\#12AB} \land \text{16\#FF0F} = \text{16\#120B}$
2. $V \land M = \text{16\#0070} \land \text{16\#00F0} = \text{16\#0070}$
3. $R = \text{16\#120B} \lor \text{16\#0070} = \text{16\#127B}$

This is the same function performed by a masked move instruction (for example the Rockwell `MVM`).

---

### The NOT (Invert) Instruction

NOT complements every bit. For an $n$-bit word:

$$\lnot X = 2^n - 1 - X \quad \text{(for unsigned interpretation)}$$

**Worked example (16-bit).** $\lnot \text{16\#00FF} = \text{16\#FF00}$, and in unsigned terms $65535 - 255 = 65280 = \text{16\#FF00}$.

#### Signed Interpretation

Under two's complement for a signed INT, $\lnot X = -X - 1$. For $X = 5$, $\lnot X = -6$.

> **Pitfall.** NOT is a bitwise complement, not an arithmetic negation. To negate a value arithmetically, use `NEG` or `-X`. Mixing the two produces off-by-one results.

#### Building an Inverted Mask

To clear bits selected by $M$, the inverted mask $\lnot M$ is needed. Because the width matters, write inverted masks with the correct number of hex digits (for a 16-bit word, $\lnot \text{16\#0008} = \text{16\#FFF7}$), or let the compiler compute it with `NOT` on a typed constant.

---

### XOR Applications

XOR has several properties that make it useful:

| Property | Statement |
| --- | --- |
| Self-inverse | $X \oplus M \oplus M = X$ |
| Identity | $X \oplus 0 = X$ |
| Self-cancel | $X \oplus X = 0$ |
| Commutative and associative | Order of operands does not matter |

#### Change Detection

XOR of the current and previous scan values yields 1 exactly in the bit positions that changed:

$$\text{Changed} = \text{Current} \oplus \text{Previous}$$

**Worked example.** `Previous = 16#0F`, `Current = 16#1D`:

|  | Binary | Hex |
| --- | --- | --- |
| Previous | `0000 1111` | `0F` |
| Current | `0001 1101` | `1D` |
| Changed | `0001 0010` | `12` |

Bits 4 and 1 changed. To separate rising from falling transitions:

$$\text{Rising} = \text{Changed} \land \text{Current}, \qquad \text{Falling} = \text{Changed} \land \text{Previous}$$

```iecst
Changed := Current_Word XOR Previous_Word;
Rising  := Changed AND Current_Word;
Falling := Changed AND Previous_Word;
Previous_Word := Current_Word;     (* update last, after use *)
```

**Output** (using the values above)

| Tag | Value |
| --- | --- |
| `Changed` | `16#12` |
| `Rising` | `16#10` (bit 4 turned on) |
| `Falling` | `16#02` (bit 1 turned off) |

This pattern replaces 16 separate one-shot instructions with three word operations. It is useful for logging alarm-bit transitions from a packed alarm word.

#### Word Comparison

$X \oplus Y = 0$ if and only if $X = Y$. XOR with a mask can also compare only selected bits:

```iecst
Match := ((Word_A XOR Word_B) AND Compare_Mask) = 0;
```

#### Parity

**Even parity** makes the total count of 1-bits (data plus parity bit) even. The parity bit is the XOR of all data bits:

$$P = b_0 \oplus b_1 \oplus \cdots \oplus b_{n-1}$$

**Worked example.** $X = \text{16\#B6} = \text{2\#1011\_0110}$ has five 1-bits, so $P = 1$ (odd count gives a parity bit of 1 to make the total even). One compact method folds the byte with XOR:

```iecst
Fold := Data_Byte XOR SHR(IN := Data_Byte, N := 4);
Fold := Fold      XOR SHR(IN := Fold,      N := 2);
Fold := Fold      XOR SHR(IN := Fold,      N := 1);
Parity_Bit := (Fold AND 16#01) <> 0;    (* TRUE means an odd number of 1-bits *)
```

Tracing the fold for $\text{16\#B6}$:

| Step | Value (binary) |
| --- | --- |
| `Data_Byte` | `1011 0110` |
| After XOR with shift 4 | `1011 0110` XOR `0000 1011` = `1011 1101` |
| After XOR with shift 2 | `1011 1101` XOR `0010 1111` = `1001 0010` |
| After XOR with shift 1 | `1001 0010` XOR `0100 1001` = `1101 1011` |

The LSB of the final value is 1, so the byte has an odd number of 1-bits, which matches five set bits.

#### Simple Longitudinal Checksum (XOR/LRC-Style)

Many serial protocols use a block check character formed by XOR-ing all message bytes:

$$\text{BCC} = B_0 \oplus B_1 \oplus \cdots \oplus B_{k-1}$$

```iecst
BCC := 16#00;
FOR i := 0 TO Msg_Length - 1 DO
    BCC := BCC XOR Msg[i];
END_FOR;
```

**Worked example.** Message bytes `16#02`, `16#41`, `16#42`, `16#03`:

| Step | Computation | Result |
| --- | --- | --- |
| Start |  | `00` |
| XOR `02` | `00` XOR `02` | `02` |
| XOR `41` | `02` XOR `41` | `43` |
| XOR `42` | `43` XOR `42` | `01` |
| XOR `03` | `01` XOR `03` | `02` |

BCC = `16#02`. The exact byte range included (for example whether start and end characters are covered) is defined by each protocol, so follow the device's specification.

#### Toggle (Flip-Flop) With an Edge Trigger

XOR with a mask flips a bit each time it executes. Without an edge trigger it flips every scan:

```iecst
IF Toggle_PB_Rising THEN
    Run_Flags := Run_Flags XOR 16#0001;
END_IF;
```

> The signal `Toggle_PB_Rising` must be a one-scan pulse (for example from `R_TRIG` or a one-shot) so the bit flips once per press.

---

### Shift and Rotate Operations

Shifts and rotates move the bits of a word left or right. They are closely related to bitwise logic and are commonly used together with masks.

#### Definitions

| Operation | Behavior |
| --- | --- |
| **Shift left** (SHL) | Bits move toward the MSB; vacated low bits fill with 0; bits moved past the MSB are lost |
| **Logical shift right** (SHR) | Bits move toward the LSB; vacated high bits fill with 0 |
| **Arithmetic shift right** | Like logical shift right but copies the sign bit into the vacated high bits (on platforms and types that provide it) |
| **Rotate left** (ROL) | Like shift left, but bits leaving the MSB re-enter at the LSB |
| **Rotate right** (ROR) | Like shift right, but bits leaving the LSB re-enter at the MSB |

#### Arithmetic Effect

Shifting left by $k$ positions multiplies an unsigned value by $2^k$ (if no bits are lost). Shifting right by $k$ divides by $2^k$ and discards the remainder:

$$\text{SHL}(X, k) = X \cdot 2^k \bmod 2^n, \qquad \text{SHR}(X, k) = \lfloor X / 2^k \rfloor$$

**Worked example (8-bit).** $X = \text{16\#B6}$:

| Operation | Result (binary) | Hex |
| --- | --- | --- |
| `SHL(X, 1)` | `0110 1100` (top bit lost) | `6C` |
| `SHR(X, 1)` | `0101 1011` | `5B` |
| `ROL(X, 1)` | `0110 1101` (top bit re-enters at bit 0) | `6D` |
| `ROR(X, 1)` | `0101 1011` (bit 0 was 0, so rotates in 0) | `5B` |

#### Platform Instructions

| Platform | Shift or rotate instructions |
| --- | --- |
| Rockwell Logix | `BSL` and `BSR` (bit shift on arrays), `SHL` and `SHR` (in `CPT`-style expressions on newer firmware); rotate through array or `COP` patterns [Unverified: exact word-shift instruction availability varies by controller and firmware] |
| Rockwell SLC / PLC-5 | `BSL`, `BSR`, `SFL`, `SFR` (shift on bit files and word files) |
| Siemens TIA Portal | `SHL`, `SHR`, `ROL`, `ROR` |
| Mitsubishi | `SFTL`, `SFTR` (device shift), `ROL`, `ROR`, `RCL`, `RCR`, `SHL`, `SHR` |
| Omron | `SFT`, `SFTR`, `ASL`, `ASR`, `ROL`, `ROR`, `SLD`, `SRD` |
| IEC 61131-3 | `SHL`, `SHR`, `ROL`, `ROR` (standard functions on bit-string types) |

#### Shift-and-Mask: Extracting a Bit Field

To read a field starting at bit position $p$ with width $w$:

$$\text{Field} = \text{SHR}(X, p) \land (2^w - 1)$$

**Worked example.** Extract bits 8 to 11 (position 8, width 4) of $X = \text{16\#3C7E}$:

1. $\text{SHR}(X, 8) = \text{16\#003C}$
2. $2^4 - 1 = \text{16\#000F}$
3. $\text{16\#003C} \land \text{16\#000F} = \text{16\#000C} = 12$

```iecst
Field := SHR(IN := X, N := 8) AND 16#000F;
```

#### Shift-and-Mask: Inserting a Bit Field

$$R = (X \land \lnot (M \ll p)) \lor ((V \land M) \ll p)$$

where $M = 2^w - 1$.

```iecst
Mask  := 16#000F;
Pos   := 8;
Ctrl_Word := (Ctrl_Word AND NOT SHL(IN := Mask, N := Pos))
          OR SHL(IN := (New_Value AND Mask), N := Pos);
```

---

### Data Width and Sign Considerations

| Issue | Description | Remedy |
| --- | --- | --- |
| **Width mismatch** | A 16-bit mask applied to a 32-bit value affects only bits the mask spans; `NOT 16#0008` computed in 32 bits gives `16#FFFFFFF7` | Use masks typed to the same width as the target |
| **Sign extension** | Moving a negative INT into a DINT sets the upper 16 bits to 1 on most platforms, so a subsequent bitwise AND with a 32-bit mask can keep unexpected upper bits | Mask the result (for example `AND 16#0000FFFF`) after widening, or use unsigned or bit-string types (WORD, DWORD) |
| **Signed shift** | A right shift of a negative signed integer may be arithmetic (sign-filling) or logical, depending on platform and type | Use unsigned or bit-string types for bit manipulation |
| **Constants in hex** | Decimal constants like `32768` are awkward for bit masks and may not fit a signed INT | Write masks in hexadecimal and verify the type of the constant |

**Worked sign-extension example.** INT value $-2$ is `16#FFFE`. Widened to DINT it is `16#FFFFFFFE`.

$$\text{16\#FFFFFFFE} \land \text{16\#0000FFFF} = \text{16\#0000FFFE} = 65534$$

Without the mask, the upper 16 bits (all 1s from sign extension) remain, which can break a comparison or a packed-data decode.

---

### Practical Applications

#### Application 1: Packed Status Word From Many Flags

Instead of sending 16 BOOL tags to an HMI or a remote device, pack them in one WORD:

```iecst
Status_Word := 0;
IF Pump_Run     THEN Status_Word := Status_Word OR 16#0001; END_IF;
IF Valve_Open   THEN Status_Word := Status_Word OR 16#0002; END_IF;
IF High_Level   THEN Status_Word := Status_Word OR 16#0004; END_IF;
IF Fault_Active THEN Status_Word := Status_Word OR 16#0008; END_IF;
```

**Output** (`Pump_Run` TRUE, `Valve_Open` FALSE, `High_Level` TRUE, `Fault_Active` TRUE)

$$1 + 4 + 8 = 13 = \text{16\#000D}$$

#### Application 2: Decoding a Command Word From a Higher-Level System

A master writes a command word. The PLC acts on bits independently:

| Bit | Meaning |
| --- | --- |
| 0 | Start request |
| 1 | Stop request |
| 2 | Reset faults |
| 8 to 11 | Recipe number (4-bit field) |

```iecst
Start_Req  := (Cmd_Word AND 16#0001) <> 0;
Stop_Req   := (Cmd_Word AND 16#0002) <> 0;
Reset_Req  := (Cmd_Word AND 16#0004) <> 0;
Recipe_Num := SHR(IN := Cmd_Word, N := 8) AND 16#000F;
```

**Output** (`Cmd_Word = 16#0A05`)

| Tag | Value |
| --- | --- |
| `Start_Req` | TRUE |
| `Stop_Req` | FALSE |
| `Reset_Req` | TRUE |
| `Recipe_Num` | 10 |

#### Application 3: Interlock Check With Masks

Verify that all required permissive bits are set before starting, regardless of other bits:

$$\text{All\_OK} = ((\text{Permissives} \land M) = M)$$

```iecst
Required_Mask := 16#001D;     (* bits 0, 2, 3, 4 required *)
All_OK := (Permissives AND Required_Mask) = Required_Mask;
```

**Output**

| `Permissives` | `Permissives AND 16#001D` | `All_OK` |
| --- | --- | --- |
| `16#003F` | `16#001D` | TRUE |
| `16#0019` | `16#0019` | FALSE (bit 2 missing) |

#### Application 4: Selective Alarm Acknowledge (Clearing Latched Bits)

Clear only the alarm bits that the operator acknowledged and that are no longer active:

$$\text{Latched}_{new} = \text{Latched} \land \lnot(\text{Ack} \land \lnot \text{Active})$$

```iecst
Clearable := Ack_Word AND NOT Active_Word;
Latched_Word := Latched_Word AND NOT Clearable;
```

**Worked example.**

| Word | Value |
| --- | --- |
| `Latched_Word` | `16#00F3` |
| `Ack_Word` | `16#0033` |
| `Active_Word` | `16#0011` |
| `Clearable` = `Ack` AND NOT `Active` | `16#0022` |
| `Latched_Word` after | `16#00D1` |

Bits 1 and 5 were acknowledged and inactive, so they cleared. Bits 0 and 4 were acknowledged but still active, so they remained latched.

#### Application 5: Output Image Forcing With Override Masks

Combine automatic and manual outputs using a manual-override mask:

$$\text{Out} = (\text{Auto} \land \lnot M_{man}) \lor (\text{Manual} \land M_{man})$$

For each bit, the manual value is used where $M_{man} = 1$, and the automatic value is used elsewhere.

**Worked example.** `Auto = 16#00FF`, `Manual = 16#0A0A`, `M_man = 16#0F00`:

1. $\text{Auto} \land \lnot M_{man} = \text{16\#00FF} \land \text{16\#F0FF} = \text{16\#00FF}$
2. $\text{Manual} \land M_{man} = \text{16\#0A0A} \land \text{16\#0F00} = \text{16\#0A00}$
3. $\text{Out} = \text{16\#00FF} \lor \text{16\#0A00} = \text{16\#0AFF}$

#### Application 6: Counting Set Bits (Population Count)

Count how many alarms are active in a 16-bit word:

```iecst
Count := 0;
Temp  := Alarm_Word;
WHILE Temp <> 0 DO
    Temp  := Temp AND (Temp - 1);     (* clears the lowest set bit *)
    Count := Count + 1;
END_WHILE;
```

The expression $T \land (T - 1)$ clears the lowest 1-bit, so the loop runs once per set bit. For `Alarm_Word = 16#0B04`:

| Iteration | `Temp` before | `Temp - 1` | `Temp AND (Temp - 1)` |
| --- | --- | --- | --- |
| 1 | `0B04` | `0B03` | `0B00` |
| 2 | `0B00` | `0AFF` | `0A00` |
| 3 | `0A00` | `09FF` | `0800` |
| 4 | `0800` | `07FF` | `0000` |

`Count = 4`. The subtraction in this loop requires a type that permits arithmetic (such as `UINT` or `DINT`); with a pure bit-string `WORD`, convert first on strictly typed platforms.

---

### Choosing the Right Operation

```mermaid
flowchart TD
    A["Need to manipulate bits in a word"] --> B{"What is the goal?"}
    B -->|"Read selected bits"| C["AND with mask, then compare to 0 or shift right"]
    B -->|"Force bits to 1"| D["OR with mask"]
    B -->|"Force bits to 0"| E["AND with inverted mask"]
    B -->|"Flip bits"| F["XOR with mask, using an edge trigger"]
    B -->|"Detect changes between two words"| G["XOR current with previous"]
    B -->|"Compare two words for equality"| H["XOR, then test result = 0"]
    B -->|"Invert every bit"| I["NOT"]
    B -->|"Replace a bit field"| J["Clear field with AND NOT mask, then OR new value"]
    B -->|"Move a field to or from bit 0"| K["Shift, then mask"]
```

---

### Execution Control and Safe Usage

| Concern | Guidance |
| --- | --- |
| **Level versus edge execution** | `OR` and `AND` on a constant mask are idempotent (repeating them gives the same result), so continuous execution is usually safe. `XOR`, shifts, and rotates are not idempotent, so they need a one-shot or edge trigger |
| **Multiple writers** | If two code sections modify the same word, the later write in scan order wins and can undo the other section's bit changes. Assign each bit or each word to one owner |
| **Read-modify-write races** | A bitwise update reads the whole word, changes bits, and writes the word back. If a communication write or another task changes a different bit in that word between read and write, that change can be lost. [Inference] The risk is highest across task or communication boundaries; avoid by giving each source its own word |
| **Output words** | Writing a whole word to an output image overrides bit-level logic that controls individual outputs. Document word-level output writes and keep one owner per output |
| **Documentation** | Define every bit of a packed word (name, meaning, active state) in a data dictionary or UDT |

#### Idempotent Versus Non-Idempotent Operations

| Operation | Repeated every scan gives | Safe level-triggered? |
| --- | --- | --- |
| `Word AND Mask` (result to separate destination) | Same result | Yes |
| `Word OR Mask` | Same result after first execution | Yes |
| `Word AND NOT Mask` | Same result after first execution | Yes |
| `Word XOR Mask` (result back to same word) | Alternates every scan | No |
| `SHL`, `SHR`, `ROL`, `ROR` (result back to same word) | Keeps shifting every scan | No |

---

### Common Mistakes and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| A bit flickers on and off every scan | `XOR` toggle executes continuously | Add a one-shot or `R_TRIG` before the XOR |
| Upper bits are unexpectedly set after widening | Sign extension from a negative INT | Mask with `AND 16#0000FFFF` or use WORD and DWORD types |
| Clearing a bit also clears other bits | Inverted mask built with the wrong width | Use `NOT` on a typed constant, or write the full-width hex value |
| Comparison always gives the wrong result | Missing parentheses (operator precedence) | Parenthesize bitwise subexpressions |
| `AND` result is always 0 | Mask or data is in decimal and not the bits intended | Write masks in hexadecimal and verify bit numbers |
| Bit changes are lost | Two writers or a read-modify-write race on the same word | Separate words per writer; use one owner |
| Rung-level `AND` gives a Boolean when a word was expected | Operands are BOOL, not WORD | Declare operands as BYTE, WORD, or DWORD |
| NOT gives off-by-one compared to negation | Complement used where arithmetic negation was needed | Use `NEG` or `-X` for negation |
| Parity or checksum disagrees with the device | Different byte range, initial value, or algorithm | Match the device specification exactly (range, seed, polynomial) |
| Shift results differ between platforms | Arithmetic versus logical right shift on signed values | Use unsigned or bit-string types |
| Compiler rejects a bitwise operation | Operand types are signed integers or mismatched sizes | Convert to WORD or DWORD with explicit conversion functions |

---

### Verification and Testing Practices

1. **Test with known bit patterns** such as `16#AAAA`, `16#5555`, `16#0000`, and `16#FFFF`, so any wrong bit position or width is easy to see.
2. **Test boundaries**: bit 0, the highest bit (bit 15 or 31), and adjacent bits around any field.
3. **Display values in hexadecimal or binary** in the online monitor so bit patterns are readable.
4. **Check the effect on neighbors**: after a set or clear, confirm that all other bits remained unchanged.
5. **Test toggles and shifts for edge behavior**: hold the enabling condition true for several scans and confirm that the operation runs only once.
6. **Test with negative values** if signed types can appear, to expose sign-extension problems.
7. **Cross-check the checksum or parity** against a reference calculation or a known-good device before field deployment.

---

### Vendor Quick Reference

| Function | Rockwell Logix | Siemens TIA Portal | Mitsubishi | Omron | IEC ST / CODESYS |
| --- | --- | --- | --- | --- | --- |
| AND | `AND` | `AND` | `WAND` | `ANDW` | `AND` |
| OR | `OR` | `OR` | `WOR` | `ORW` | `OR` |
| XOR | `XOR` | `XOR` | `WXOR` | `XORW` | `XOR` |
| NOT | `NOT` | `INV` | `CML` | `COM` | `NOT` |
| Shift left or right | `BSL`, `BSR` (array), `SHL`, `SHR` where available | `SHL`, `SHR` | `SHL`, `SHR`, `SFTL`, `SFTR` | `ASL`, `ASR`, `SFT` | `SHL`, `SHR` |
| Rotate | Varies by version | `ROL`, `ROR` | `ROL`, `ROR` | `ROL`, `ROR` | `ROL`, `ROR` |
| Masked move | `MVM` | Slice access or AND/OR pattern | AND/OR pattern | AND/OR pattern | AND/OR pattern |

---

### Review Checkpoints

**Checkpoint 2: Concept check.** Try to answer before reading the answers.

1. What mask and operation set bit 6 of a 16-bit word without changing other bits?
2. What is `16#A5` XOR `16#FF`?
3. What is `NOT 16#00F0` in a 16-bit word?
4. Why does a toggle written as `Flags := Flags XOR 16#0001` on an unconditioned rung flicker?
5. `Cmd = 16#3A5C`. Extract the 4-bit field in bits 4 to 7.
6. `Previous = 16#00AA`, `Current = 16#00A3`. Which bits turned on, and which turned off?

**Answers**

1. OR with $2^6 = \text{16\#0040}$.
2. $\text{16\#A5} \oplus \text{16\#FF}$ inverts all 8 bits, giving $\text{16\#5A}$.
3. $\text{16\#FF0F}$.
4. XOR flips the bit every time it executes, and an unconditioned rung executes every scan, so the bit alternates each scan. Use a one-shot or `R_TRIG`.
5. $\text{SHR}(\text{16\#3A5C}, 4) = \text{16\#03A5}$, and $\text{16\#03A5} \land \text{16\#000F} = \text{16\#0005} = 5$.
6. $\text{Changed} = \text{16\#AA} \oplus \text{16\#A3} = \text{16\#09}$ (bits 3 and 0). $\text{Rising} = \text{16\#09} \land \text{16\#A3} = \text{16\#01}$ (bit 0 turned on). $\text{Falling} = \text{16\#09} \land \text{16\#AA} = \text{16\#08}$ (bit 3 turned off).

---

**Conclusion**

Bitwise logic instructions apply AND, OR, XOR, and NOT to every bit position of a word in a single operation, and the four mask patterns (isolate, set, clear, toggle) cover most practical needs. Reliable use depends on a few habits: write masks in hexadecimal at the correct data width, use edge triggers for non-idempotent operations such as XOR toggles and shifts, avoid multiple writers to one word, parenthesize bitwise expressions before comparing, and use unsigned or bit-string types to avoid sign-extension surprises.

**Next Steps**

- Shift, rotate, and bit shift register instructions (BSL, BSR, SHL, SHR)
- Masked move and bit field instructions
- Data type conversion and sign extension
- Boolean logic and bit-level instructions in ladder diagrams
- Alarm word design and alarm latching patterns
- Communication data packing, byte order, and register mapping
- Checksum and CRC calculation for serial protocols
- User-defined data types (UDTs) and structured bit fields