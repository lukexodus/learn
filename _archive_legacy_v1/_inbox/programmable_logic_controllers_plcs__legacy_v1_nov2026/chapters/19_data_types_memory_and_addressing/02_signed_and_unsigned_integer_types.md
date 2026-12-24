## Signed and Unsigned Integer Types

### Overview

Integer types store whole numbers in a fixed number of bits. In PLC programming, every integer variable is either **signed** (it can represent negative values, zero, and positive values) or **unsigned** (it represents only zero and positive values). The choice determines the numeric range, the way arithmetic overflow behaves, how comparisons and conversions work, and how data is exchanged with drives, HMIs, SCADA systems, and other controllers.

IEC 61131-3 defines a family of integer types by width (8, 16, 32, and 64 bits) and signedness. Vendors add their own names, address syntax, and behavioral details, so the exact semantics should always be verified against the target platform's documentation.

**Key Points**

- A **signed integer** uses one bit pattern interpretation (almost universally **two's complement**) in which the most significant bit (MSB) acts as the sign indicator.
- An **unsigned integer** uses all bits for magnitude, so its positive range is twice as large as the signed positive range at the same width.
- The same bit pattern can mean different numbers depending on the declared type. `16#FFFF` is 65,535 as a `UINT` and -1 as an `INT`.
- Bit-string types (`BYTE`, `WORD`, `DWORD`, `LWORD`) hold bit patterns without a numeric sign interpretation and are meant for masking and shifting, not arithmetic.
- Overflow behavior (wrap, saturate, or fault) is platform- and instruction-specific.

---

### IEC 61131-3 Integer Types

| Width | Signed type | Signed range | Unsigned type | Unsigned range |
| --- | --- | --- | --- | --- |
| 8 bits | `SINT` | -128 to 127 | `USINT` | 0 to 255 |
| 16 bits | `INT` | -32,768 to 32,767 | `UINT` | 0 to 65,535 |
| 32 bits | `DINT` | -2,147,483,648 to 2,147,483,647 | `UDINT` | 0 to 4,294,967,295 |
| 64 bits | `LINT` | $-2^{63}$ to $2^{63}-1$ | `ULINT` | 0 to $2^{64}-1$ |

For an $N$-bit integer, the number of distinct values is:

$$V = 2^{N}$$

The unsigned range is:

$$0 \le x \le 2^{N} - 1$$

The signed (two's complement) range is:

$$-2^{N-1} \le x \le 2^{N-1} - 1$$

Notice the asymmetry in the signed range: there is one more negative value than positive values, because zero occupies one of the non-negative patterns.

**Example**

For $N = 16$:

$$2^{16} = 65536 \text{ values}, \qquad \text{unsigned: } 0 \text{ to } 65535, \qquad \text{signed: } -32768 \text{ to } 32767$$

**Vendor naming notes**

| Platform family | Typical integer types | Notes |
| --- | --- | --- |
| CODESYS-based, Beckhoff TwinCAT | `SINT`, `USINT`, `INT`, `UINT`, `DINT`, `UDINT`, `LINT`, `ULINT` | Follows IEC 61131-3 closely. 64-bit support depends on target. |
| Siemens S7-1200/1500 | `SInt`, `USInt`, `Int`, `UInt`, `DInt`, `UDInt`, `LInt`, `ULInt` | `LInt`/`ULInt` are available on S7-1500 and newer firmware. S7-300/400 offer `INT` and `DINT` only (signed). |
| Rockwell Logix (ControlLogix, CompactLogix) | `SINT`, `INT`, `DINT`, `LINT` (signed only) | Unsigned types are not native tag types in classic Logix. Unsigned handling is done by other means, such as using a wider signed type. Newer firmware versions may add features, so verify. |
| Rockwell legacy (SLC 500, MicroLogix, PLC-5) | `N` file (16-bit signed), `L` file (32-bit signed) | Unsigned interpretation is typically done in logic. |
| Mitsubishi MELSEC | 16-bit and 32-bit words, signed or unsigned by instruction | Many instructions operate on signed data, and some provide unsigned variants. |
| Omron | `INT`, `UINT`, `DINT`, `UDINT`, `LINT`, `ULINT` (NJ/NX series) | CP/CJ series treat words by instruction (signed or unsigned binary, or BCD). |

---

### Binary Representation

#### Unsigned representation

An unsigned $N$-bit integer with bits $b_{N-1} \dots b_1 b_0$ has value:

$$x = \sum_{i=0}^{N-1} b_i \, 2^{i}$$

**Example**

The 8-bit pattern `2#1011_0101`:

$$x = 128 + 32 + 16 + 4 + 1 = 181$$

#### Two's complement (signed) representation

In two's complement, the MSB carries a negative weight:

$$x = -b_{N-1}\,2^{N-1} + \sum_{i=0}^{N-2} b_i \, 2^{i}$$

**Example**

The same 8-bit pattern `2#1011_0101` read as a `SINT`:

$$x = -128 + 32 + 16 + 4 + 1 = -75$$

#### Negating a value

To negate a two's complement number, invert all bits and add 1:

$$-x = \lnot x + 1$$

**Example**

Negate +5 as an 8-bit value:

| Step | Bit pattern | Value |
| --- | --- | --- |
| Start | `2#0000_0101` | +5 |
| Invert | `2#1111_1010` |  |
| Add 1 | `2#1111_1011` | -5 |

Check: $-128 + 64 + 32 + 16 + 8 + 2 + 1 = -5$.

#### Other signed representations

Two's complement is used by essentially all PLC platforms. Sign-magnitude and one's complement exist historically and in some device protocols. [Inference] When reading a raw word from an unusual device, check the device manual for the numeric encoding before assuming two's complement.

#### Bit pattern comparison (8-bit examples)

| Bit pattern | Hex | As `USINT` | As `SINT` |
| --- | --- | --- | --- |
| `2#0000_0000` | `16#00` | 0 | 0 |
| `2#0000_0001` | `16#01` | 1 | 1 |
| `2#0111_1111` | `16#7F` | 127 | 127 |
| `2#1000_0000` | `16#80` | 128 | -128 |
| `2#1000_0001` | `16#81` | 129 | -127 |
| `2#1111_1110` | `16#FE` | 254 | -2 |
| `2#1111_1111` | `16#FF` | 255 | -1 |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" font-family="Arial, sans-serif" font-size="13">
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">16-bit Number Circle: INT vs UINT (svg_diagram)</text>
<line x1="40" y1="90" x2="740" y2="90" stroke="#333" stroke-width="2" />
<text x="40" y="75" font-weight="bold">UINT</text>
<line x1="40" y1="84" x2="40" y2="96" stroke="#333" stroke-width="2" />
<line x1="390" y1="84" x2="390" y2="96" stroke="#333" stroke-width="2" />
<line x1="740" y1="84" x2="740" y2="96" stroke="#333" stroke-width="2" />
<text x="40" y="115" text-anchor="middle">0</text>
<text x="390" y="115" text-anchor="middle">32,768</text>
<text x="740" y="115" text-anchor="middle">65,535</text>
<line x1="40" y1="200" x2="740" y2="200" stroke="#333" stroke-width="2" />
<text x="40" y="185" font-weight="bold">INT</text>
<line x1="40" y1="194" x2="40" y2="206" stroke="#333" stroke-width="2" />
<line x1="390" y1="194" x2="390" y2="206" stroke="#333" stroke-width="2" />
<line x1="740" y1="194" x2="740" y2="206" stroke="#333" stroke-width="2" />
<text x="40" y="225" text-anchor="middle">-32,768</text>
<text x="390" y="225" text-anchor="middle">0</text>
<text x="740" y="225" text-anchor="middle">32,767</text>
<rect x="40" y="130" width="350" height="22" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="215" y="146" text-anchor="middle">Same bit patterns 16#0000 to 16#7FFF (INT: 0..32767)</text>
<rect x="390" y="130" width="350" height="22" fill="#fff4e0" stroke="#b36b00" />
<text x="565" y="146" text-anchor="middle">Bit patterns 16#8000 to 16#FFFF (INT: negative)</text>
<text x="390" y="275" text-anchor="middle" font-size="12">Patterns 16#8000 to 16#FFFF are 32,768..65,535 as UINT but -32,768..-1 as INT.</text>
</svg>

---

### Choosing Between Signed and Unsigned

| Use signed when | Use unsigned when |
| --- | --- |
| The quantity can be negative (temperature, position relative to a reference, error or deviation, velocity direction, differences) | The quantity is inherently non-negative (event counts, part counts, element indexes, sizes, lengths, IDs) |
| Results of subtraction may go below zero | You need the full positive range of the width (for example, up to 65,535 in 16 bits) |
| You exchange data with a device that defines a signed register | The interface or protocol defines the field as unsigned |
| The platform only supports signed types (for example, classic Logix integer tags) | You are performing bit manipulation (prefer `BYTE`/`WORD`/`DWORD` bit strings) |

**Guidelines**

- Match the signedness defined by the external interface (device register map, protocol field definition).
- Use unsigned types for array indexes and counts only when subtraction cannot produce a negative intermediate. Otherwise a "negative" result wraps to a large positive number.
- Where the controller's native word size is 32 bits (for example, Logix `DINT`), using the native type is typically more efficient than smaller types. [Inference] The performance difference varies by CPU and compiler.
- Avoid mixing signed and unsigned operands in the same expression unless you convert explicitly.

---

### Overflow and Underflow

**Overflow** occurs when an operation produces a result above the maximum representable value. **Underflow** (for integers, often also called negative overflow) occurs when the result is below the minimum. The three common outcomes are:

| Behavior | Description |
| --- | --- |
| Wraparound (modular arithmetic) | The result is taken modulo $2^{N}$. |
| Saturation | The result is clamped to the minimum or maximum. |
| Fault or status flag | The instruction raises an overflow bit or a program error. |

Wraparound for an unsigned type is:

$$x_{result} = (a + b) \bmod 2^{N}$$

**Example: 16-bit wraparound**

| Operation | Type | Result (wrap) |
| --- | --- | --- |
| 65,535 + 1 | `UINT` | 0 |
| 0 - 1 | `UINT` | 65,535 |
| 32,767 + 1 | `INT` | -32,768 |
| -32,768 - 1 | `INT` | 32,767 |

For a signed type, the same modulo behavior applies at the bit level, and the result is then reinterpreted as two's complement.

[Inference] Many controllers set an overflow or carry status bit rather than faulting, and some function blocks (such as certain scaling blocks) saturate. IEC 61131-3 states that the result of an overflow is implementation dependent. Check the target documentation.

**Signed overflow detection.** For addition of two signed values $a$ and $b$ with result $r$, overflow occurred if $a$ and $b$ have the same sign and $r$ has a different sign.

```iecst
(* Detect INT addition overflow using a wider type *)
Wide := INT_TO_DINT(A) + INT_TO_DINT(B);
IF (Wide > 32767) OR (Wide < -32768) THEN
    OverflowFlag := TRUE;
    Result := SEL(Wide > 0, -32768, 32767);   (* saturate *)
ELSE
    OverflowFlag := FALSE;
    Result := DINT_TO_INT(Wide);
END_IF
```

**Example: counter rollover**

A 16-bit unsigned totalizer incrementing once per second wraps after:

$$t_{wrap} = 65536 \text{ s} \approx 18.2 \text{ hours}$$

A 32-bit unsigned counter incrementing at 1 kHz wraps after:

$$t_{wrap} = \frac{2^{32}}{1000} \text{ s} \approx 4{,}294{,}967 \text{ s} \approx 49.7 \text{ days}$$

**Output**

| Counter | Rate | Time to wrap |
| --- | --- | --- |
| `UINT` (16-bit) | 1 Hz | about 18.2 hours |
| `UINT` (16-bit) | 100 Hz | about 10.9 minutes |
| `UDINT` (32-bit) | 1 kHz | about 49.7 days |
| `DINT` (32-bit signed) | 1 kHz | about 24.9 days |
| `ULINT` (64-bit) | 1 MHz | about 584,942 years |

Free-running counters that must work across rollover should use **difference arithmetic with wraparound** so intervals remain correct:

```iecst
(* Elapsed ticks across a possible rollover of a UDINT free-running counter *)
Elapsed := Now - Previous;      (* unsigned subtraction wraps correctly *)
Previous := Now;
```

For unsigned types of the same width, `Now - Previous` yields the correct elapsed count even if `Now` wrapped past zero, as long as the true elapsed interval is less than $2^{N}$.

---

### Type Conversion

Conversions between integer types are a frequent source of defects. They fall into three categories.

#### 1. Widening conversion (to a larger width)

| From | To | Behavior |
| --- | --- | --- |
| Signed | Wider signed | **Sign extension**: the sign bit is copied into the new upper bits, preserving the value. |
| Unsigned | Wider (signed or unsigned) | **Zero extension**: upper bits are filled with zeros, preserving the value. |
| Signed negative | Wider unsigned | Value is not preserved. The result is a large positive number (platform dependent). |

**Example**

`INT` -2 is `16#FFFE`. Widened to `DINT` by sign extension it becomes `16#FFFF_FFFE` (-2). Converting `UINT` 65,534 (also `16#FFFE`) to `UDINT` by zero extension gives `16#0000_FFFE` (65,534).

#### 2. Narrowing conversion (to a smaller width)

Upper bits are discarded or the conversion errors, depending on the platform. The value is preserved only if it lies within the target range.

**Example**

| Source value (`DINT`) | Target (`INT`) result if truncated |
| --- | --- |
| 1,000 | 1,000 |
| 40,000 | -25,536 (bit pattern `16#9C40` read as signed) |
| -40,000 | 25,536 |

Verification for 40,000: $40000 - 65536 = -25536$.

Always range-check before narrowing:

```iecst
IF (Source >= -32768) AND (Source <= 32767) THEN
    Target := DINT_TO_INT(Source);
    ConvOk := TRUE;
ELSE
    ConvOk := FALSE;     (* out of range: reject or saturate *)
END_IF
```

#### 3. Signed/unsigned reinterpretation (same width)

The bit pattern is unchanged but its meaning changes.

| Source | Target | Behavior |
| --- | --- | --- |
| `INT` -1 | `UINT` | 65,535 (same bits `16#FFFF`) |
| `UINT` 40,000 | `INT` | -25,536 |

[Inference] Some compilers raise a warning or error for implicit signed/unsigned conversions, while others convert silently. IEC 61131-3 requires explicit conversion functions in strict implementations (for example, `UINT_TO_INT`).

**Example**

```iecst
(* Read a 16-bit register defined as signed by the device *)
RawWord  : WORD;      (* from fieldbus *)
Signed16 : INT;

Signed16 := WORD_TO_INT(RawWord);   (* reinterpret bits as two's complement *)
```

For `RawWord = 16#FF38`:

$$\text{signed value} = 65336 - 65536 = -200$$

**Output**

| `RawWord` | As `UINT` | As `INT` |
| --- | --- | --- |
| `16#0000` | 0 | 0 |
| `16#00C8` | 200 | 200 |
| `16#7FFF` | 32,767 | 32,767 |
| `16#8000` | 32,768 | -32,768 |
| `16#FF38` | 65,336 | -200 |
| `16#FFFF` | 65,535 | -1 |

#### Integer to floating point

A 32-bit `REAL` has a 24-bit significand, so integers with magnitude above $2^{24} = 16{,}777{,}216$ may not be represented exactly. A 64-bit `LREAL` has a 53-bit significand and represents all 32-bit integers exactly.

**Example**

`DINT` 16,777,217 converted to `REAL` becomes 16,777,216 (the nearest representable value).

---

### Arithmetic Behavior

#### Integer division

Integer division discards the fractional part. IEC 61131-3 specifies truncation toward zero.

| Expression | Result |
| --- | --- |
| `7 / 2` | 3 |
| `-7 / 2` | -3 |
| `7 MOD 2` | 1 |
| `-7 MOD 2` | -1 (sign follows the dividend under truncation semantics) |

[Inference] The sign of the `MOD` result for negative operands varies by platform. Test or consult documentation before relying on it.

Division by zero is a runtime error on many controllers and can fault the CPU. Always guard divisors:

```iecst
IF Divisor <> 0 THEN
    Quotient := Dividend / Divisor;
ELSE
    Quotient := 0;
    DivByZeroAlarm := TRUE;
END_IF
```

#### The absolute value edge case

For a signed type, the most negative value has no positive counterpart. `ABS(-32768)` for a 16-bit `INT` cannot be represented as +32,768, so the result is typically still -32,768 or an overflow indication.

#### Intermediate precision

The product of two $N$-bit integers can need up to $2N$ bits. Perform the multiplication in a wider type before dividing:

$$E = \frac{R \times S}{D}$$

**Example: scaling**

Scale raw value $R = 20{,}000$ from range 0 to 27,648 into 0 to 1,000:

```iecst
(* Wrong: INT intermediate overflows (20000 * 1000 = 20,000,000) *)
Eng_Bad  := (Raw * 1000) / 27648;

(* Correct: widen first *)
Eng_Good := DINT_TO_INT( (INT_TO_DINT(Raw) * 1000) / 27648 );
```

The correct result is $\lfloor 20{,}000{,}000 / 27{,}648 \rfloor = 723$.

**Output**

| Raw | Correct `Eng` |
| --- | --- |
| 0 | 0 |
| 13,824 | 500 |
| 20,000 | 723 |
| 27,648 | 1000 |

#### Rounding

Integer division truncates. To round to nearest for positive values, add half the divisor first:

$$q_{rounded} = \left\lfloor \frac{a + \lfloor d/2 \rfloor}{d} \right\rfloor$$

#### Mixed-type expressions

When a signed and an unsigned operand appear together, platform rules decide the result type. A common hazard in text languages is that a negative signed value is converted to unsigned before comparison, so `-1 < 1` can evaluate to FALSE.

**Example**

```iecst
(* Hazard: A is INT, B is UINT. The comparison may convert A to unsigned. *)
IF A < B THEN ... END_IF

(* Safer: convert both to a common wider signed type *)
IF INT_TO_DINT(A) < UINT_TO_DINT(B) THEN ... END_IF
```

Widening both to `DINT` is safe here because `DINT` can represent every `INT` and every `UINT` value.

---

### Bit Operations and Shifts on Signed Values

Bitwise operations (`AND`, `OR`, `XOR`, `NOT`) are defined on bit-string types. Applying them to signed numeric types is permitted on some platforms and restricted on others. Prefer `WORD`/`DWORD` for masks.

**Shift behavior**

| Operation | Behavior |
| --- | --- |
| Logical shift left (`SHL`) | Shifts bits left, filling the low bits with 0. Equivalent to multiplying by $2^{n}$ if no bits are lost. |
| Logical shift right (`SHR`) | Shifts bits right, filling the high bits with 0. |
| Arithmetic shift right | Shifts right while replicating the sign bit. Preserves the sign of negative numbers. Not offered on every platform. |

IEC 61131-3 `SHR` is a logical shift on bit-string types. [Inference] On some platforms, shifting a signed integer right fills with the sign bit (arithmetic shift), on others with zeros. Verify before using shifts to divide negative numbers.

**Example**

`INT` -8 is `16#FFF8`.

| Operation | Result |
| --- | --- |
| Logical shift right by 1 (`16#FFF8` to `16#7FFC`) | 32,764 |
| Arithmetic shift right by 1 (`16#FFFC`) | -4 |

---

### Number Formats in Literals

| Form | Example | Meaning |
| --- | --- | --- |
| Typed decimal literal | `INT#-200`, `UINT#40000` | Value with an explicit type |
| Hex literal | `16#FF38` | Bit pattern, typed as a bit string unless converted |
| Binary literal | `2#1111_1111_0011_1000` | Bit pattern |
| Untyped decimal literal | `-200` | Type inferred from context |

Underscores in literals are allowed by IEC 61131-3 as separators for readability.

[Inference] Writing `16#FF38` into an `INT` variable may be rejected or may be accepted as a pattern depending on the compiler. A typed conversion or an explicit `WORD_TO_INT` is the portable approach.

---

### Data Exchange Considerations

When data crosses a system boundary, both sides must agree on:

1. **Width** (16, 32, or 64 bits)
2. **Signedness** (signed or unsigned)
3. **Byte order and word order** (see the multi-byte addressing and endianness topics)
4. **Scaling** (for example, tenths, hundredths, or engineering units per count)
5. **Offsets** (some devices add an offset to avoid negative values)

**Example: signed value over Modbus**

A temperature of -12.5 degrees C is reported as a 16-bit holding register with a scale factor of 10, signed. The register value is `-125`, which is transmitted as `16#FF83`.

$$65536 - 125 = 65411 = 16\text{\#FF83}$$

If the receiver treats the register as unsigned, it reads 65,411 and reports 6,541.1 degrees C. Correct handling:

```iecst
Temperature_C := INT_TO_REAL(WORD_TO_INT(HoldingReg)) / 10.0;
```

**Output**

| Register (hex) | Read as `UINT` | Read as `INT` | Temperature (scale 10, signed) |
| --- | --- | --- | --- |
| `16#00EB` | 235 | 235 | 23.5 |
| `16#0000` | 0 | 0 | 0.0 |
| `16#FF83` | 65,411 | -125 | -12.5 |
| `16#FC18` | 64,536 | -1,000 | -100.0 |

**Unsigned data in signed-only platforms.** On controllers that only offer signed integers, a 16-bit unsigned value up to 65,535 can be carried safely by storing it in a 32-bit signed type:

```iecst
(* Convert an unsigned 16-bit raw value, held in an INT tag, to its true unsigned magnitude *)
IF RawInt < 0 THEN
    TrueValue := RawInt + 65536;     (* DINT result *)
ELSE
    TrueValue := RawInt;
END_IF
```

Here `RawInt` is promoted to a `DINT` for the addition. The same result can be produced by masking: `TrueValue := RawInt AND 16#0000FFFF` after widening to a bit-string type.

---

### Conceptual Flow: Selecting the Integer Type

```mermaid
flowchart TD
    A[Define the quantity] --> B{Can the value be negative or can a subtraction go below zero?}
    B -- Yes --> C[Use a signed type: SINT / INT / DINT / LINT]
    B -- No --> D{Does the interface or platform require signed?}
    D -- Yes --> C
    D -- No --> E[Use an unsigned type: USINT / UINT / UDINT / ULINT]
    C --> F{Maximum magnitude within range?}
    E --> F
    F -- No --> G[Move to the next wider type]
    F -- Yes --> H{Intermediate results exceed range?}
    G --> F
    H -- Yes --> I[Perform math in a wider type or REAL, then convert back with range check]
    H -- No --> J[Use the chosen type; document range and units]
```

---

### Common Pitfalls

- Treating `16#FFFF` as 65,535 when the device defines the register as signed, or the reverse.
- Letting an unsigned counter underflow when subtracting a larger value from a smaller one, producing a huge positive number instead of a negative.
- Overflowing an `INT` intermediate during scaling by multiplying before widening.
- Narrowing a `DINT` to an `INT` without a range check.
- Comparing signed and unsigned operands directly, which can convert a negative number to a large positive one.
- Assuming `ABS` and unary negation are safe for the most negative value.
- Using a 16-bit counter for a high-rate or long-running total and being surprised by rollover.
- Assuming integer division rounds instead of truncating toward zero, and assuming `MOD` of negative operands behaves identically across platforms.
- Relying on right-shift to divide negative values without checking whether it is a logical or arithmetic shift.
- Converting large integers to `REAL` and losing precision above $2^{24}$.
- Assuming the platform supports unsigned types (classic Logix integer tags are signed only).

---

### Best Practices Checklist

- Choose the signedness that matches the physical quantity and the external interface definition.
- Use the platform's native word size for frequently used variables where performance matters, and verify the benefit on the target.
- Use wider types (or `REAL`/`LREAL`) for intermediate calculations, then range-check before narrowing.
- Use explicit conversion functions (`INT_TO_DINT`, `WORD_TO_INT`, and so on) instead of relying on implicit conversion.
- Use unsigned difference arithmetic for free-running counters and timestamps.
- Guard divisors against zero and handle the most negative value in `ABS` and negation.
- Document the range, units, scale, signedness, and byte/word order of every variable on an external interface.
- Test boundary values: minimum, maximum, zero, minus one, and one beyond each limit.
- Verify overflow, `MOD`, shift, and conversion behavior in the target vendor's documentation, since these vary by platform and firmware.

---

**Conclusion**

Signed and unsigned integer types determine how a fixed number of bits is interpreted as a number. Signed types use two's complement to cover negative and positive values, while unsigned types devote every bit to magnitude and double the positive range. Correct use requires matching the type to the quantity and the external interface, understanding overflow and wraparound, converting between widths and signedness explicitly, and doing intermediate math in a wide enough type. Because overflow handling, `MOD` semantics, shift behavior, and unsigned support differ across vendors, each design should be validated against the target controller's documentation.

**Related Topics**

- Two's complement arithmetic and sign extension
- IEEE 754 floating-point types (`REAL`, `LREAL`) and precision limits
- Bit-string types (`BYTE`, `WORD`, `DWORD`, `LWORD`) and masking
- Analog value scaling and normalization
- Counters, free-running timestamps, and rollover handling
- Endianness and word order in Modbus and industrial Ethernet
- BCD encoding and conversion
- Math instructions, overflow flags, and error handling
- Arrays, indexes, and range checking
- Structures and memory alignment