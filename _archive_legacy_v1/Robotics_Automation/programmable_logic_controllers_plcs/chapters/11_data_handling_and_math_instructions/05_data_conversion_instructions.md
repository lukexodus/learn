## Data Conversion Instructions


Data conversion instructions in a Programmable Logic Controller (PLC) transform a value from one data type or numeric representation into another so that operands of different types can be combined, compared, displayed, transmitted, or stored. PLC programs constantly mix representations: analog input modules deliver raw integers, math instructions may need floating-point values, HMIs and drives often expect scaled or BCD values, and communication protocols exchange 16-bit registers that must be reassembled into 32-bit or floating-point values. Conversion instructions are the controlled, explicit way to bridge these representations.

Instruction names, mnemonics, and exact behavior (rounding, overflow handling, status flags, implicit conversion rules) vary by manufacturer, platform, and firmware version. Always verify against the instruction reference for the specific controller in use.

### Why Data Conversion Is Needed

PLC memory stores everything as bit patterns. The meaning of those bits depends on the declared data type. Conversion is required when:

- **Type mismatch:** An operation requires operands of the same type (e.g., adding an INT to a REAL).
- **Analog scaling:** Raw counts from an ADC (e.g., 0 to 32767) must become engineering units (e.g., 0.0 to 150.0 °C).
- **Display and operator interface:** Thumbwheel switches, seven-segment displays, and legacy devices use BCD or ASCII.
- **Communications:** Protocols such as Modbus transfer 16-bit words, so 32-bit integers and floats span two registers.
- **Data logging and messaging:** Numeric values are converted to strings for printing, barcode/label output, or database records.
- **Bit-level processing:** Words are split into bits or bytes, or bits are packed into words, for status handling and diagnostics.

### PLC Data Type Foundations

Before choosing a conversion, the source and destination types must be understood.

| Type (IEC 61131-3) | Size | Range (typical) | Notes |
| --- | --- | --- | --- |
| BOOL | 1 bit | 0 / 1 | Smallest unit |
| SINT | 8 bits | -128 to 127 | Signed short integer |
| USINT | 8 bits | 0 to 255 | Unsigned |
| INT | 16 bits | -32,768 to 32,767 | Signed, two's complement |
| UINT | 16 bits | 0 to 65,535 | Unsigned |
| DINT | 32 bits | -2,147,483,648 to 2,147,483,647 | Signed |
| UDINT | 32 bits | 0 to 4,294,967,295 | Unsigned |
| LINT / ULINT | 64 bits | Very large | Platform dependent |
| REAL | 32 bits | approx. ±3.4×10^38 | IEEE 754 single precision |
| LREAL | 64 bits | approx. ±1.8×10^308 | IEEE 754 double precision |
| BYTE / WORD / DWORD | 8 / 16 / 32 bits | Bit strings | No numeric meaning |
| STRING | Variable | Character sequence | ASCII/Latin-1 typically |
| TIME | 32 or 64 bits | Duration | Milliseconds typically |

**Key Points**

- Bit strings (BYTE, WORD, DWORD) carry no sign or numeric interpretation; converting between bit strings and numeric types is a reinterpretation of bits or a value conversion depending on the platform.
- Signed integers use two's complement representation.
- REAL values follow IEEE 754 and cannot represent every integer above $2^{24}$ exactly, since a 32-bit float has a 24-bit significand.

### Categories of Conversion

```mermaid
flowchart TD
    A[Data Conversion Instructions] --> B[Numeric Type Conversion]
    A --> C[Numeric Representation Conversion]
    A --> D[Bit and Word Manipulation]
    A --> E[Numeric to String and String to Numeric]
    A --> F[Scaling and Engineering Unit Conversion]
    B --> B1[INT to DINT / DINT to INT]
    B --> B2[INT to REAL / REAL to INT]
    B --> B3[Signed to Unsigned]
    C --> C1[BCD to Binary]
    C --> C2[Binary to BCD]
    C --> C3[Gray Code]
    D --> D1[Word to Bits]
    D --> D2[Bits to Word]
    D --> D3[Byte swap / Word swap]
    E --> E1[Number to ASCII String]
    E --> E2[ASCII String to Number]
    F --> F1[Linear scaling]
    F --> F2[Square root / non-linear]
```

### Implicit vs. Explicit Conversion

**Implicit conversion** happens automatically when the compiler or instruction accepts mixed operand types. Many platforms permit implicit *widening* conversions (e.g., INT to DINT or INT to REAL) because no information is lost, while *narrowing* conversions (e.g., REAL to INT, DINT to INT) generally require an explicit instruction. Some legacy platforms (for example, classic Allen-Bradley PLC-5/SLC-style file-based addressing) silently convert operands during math instructions, and the destination type dictates how the result is truncated or rounded.

**Explicit conversion** uses a named function or instruction. In IEC 61131-3 the general form is `<SOURCE>_TO_<DEST>`:



```
INT_TO_REAL(x)
REAL_TO_INT(x)
DINT_TO_INT(x)
WORD_TO_BYTE(x)
INT_TO_STRING(x)
STRING_TO_INT(x)
```

**Key Points**

- Explicit conversion documents intent and avoids platform-dependent surprises.
- Narrowing conversions can overflow or lose precision. Behavior on overflow (saturation, wrap-around, or fault flag) is platform dependent.
- Rounding behavior for REAL to integer varies: IEC 61131-3 defines rounding to nearest for standard conversion functions, while many platforms also provide separate truncate, floor, and ceiling functions.

### Integer Conversions

#### Widening (Safe)

Widening conversions preserve the value because the destination range contains the entire source range.

- INT to DINT: sign extension copies the sign bit into the upper 16 bits.
- USINT to UINT, UINT to UDINT: zero extension fills upper bits with zeros.

Sign extension example (16-bit INT -5 to 32-bit DINT):



```
INT  -5  = 1111 1111 1111 1011  (0xFFFB)
DINT -5  = 1111 1111 1111 1111 1111 1111 1111 1011  (0xFFFFFFFB)
```

#### Narrowing (Potentially Lossy)

Narrowing conversions may exceed the destination range.

- DINT to INT: values outside -32,768 to 32,767 overflow.
- INT to SINT: values outside -128 to 127 overflow.

Overflow example (behavior varies by platform; wrap-around shown):



```
DINT 40000 = 0x00009C40
INT  (lower 16 bits) = 0x9C40 = -25536  (wrap-around interpretation)
```

Because the result of an out-of-range narrowing conversion is platform dependent, robust programs clamp the value before converting:



```
IF dint_val > 32767 THEN
    int_val := 32767;
ELSIF dint_val < -32768 THEN
    int_val := -32768;
ELSE
    int_val := DINT_TO_INT(dint_val);
END_IF;
```

#### Signed and Unsigned Reinterpretation

Reading a signed INT as an unsigned UINT (or vice versa) changes the numeric value when the top bit is set:

| Bit pattern (hex) | As INT | As UINT |
| --- | --- | --- |
| 0x0000 | 0 | 0 |
| 0x7FFF | 32767 | 32767 |
| 0x8000 | -32768 | 32768 |
| 0xFFFF | -1 | 65535 |

This matters for counters, encoders, and analog raw values that can exceed 32767.

### Integer and Floating-Point Conversions

#### Integer to REAL

INT and DINT to REAL are usually straightforward. A REAL has a 24-bit significand, so DINT values with magnitude greater than $2^{24} = 16{,}777{,}216$ may lose low-order precision.

$$\text{REAL}(n) \approx n \quad \text{exact only if } |n| \le 2^{24}$$

#### REAL to Integer

Converting REAL to an integer type discards the fractional part in some fashion:

| Method | Behavior | 2.7 | -2.7 | 2.5 | 3.5 |
| --- | --- | --- | --- | --- | --- |
| Truncate (toward zero) | Drop fraction | 2 | -2 | 2 | 3 |
| Round to nearest | Nearest integer | 3 | -3 | 2 or 3* | 4 or 3* |
| Floor | Toward -∞ | 2 | -3 | 2 | 3 |
| Ceiling | Toward +∞ | 3 | -2 | 3 | 4 |

*Tie-breaking (half away from zero versus half to even, "banker's rounding") is platform dependent. Many PLC platforms use round-half-away-from-zero; IEC 61131-3 describes conversion using rounding to the nearest integer, but confirm the tie rule in the vendor manual.

**Example**

Ladder/Structured Text conversion of a temperature to a whole-degree display value:



```
(* Structured Text *)
temp_real := 72.6;
temp_int  := REAL_TO_INT(temp_real);     (* 73 with round-to-nearest *)
temp_trunc := TRUNC(temp_real);           (* 72, where a TRUNC function exists *)
```

**Output**



```
temp_int   = 73
temp_trunc = 72
```

Vendor-specific truncate and rounding functions differ in name and signature, so consult the target platform's instruction set.

### BCD Conversion

Binary-Coded Decimal (BCD) encodes each decimal digit in a 4-bit group (nibble). BCD remains common with thumbwheel switches, seven-segment displays, older drives, and legacy timers/counters.

#### BCD Encoding

Decimal 1234 in BCD:



```
Decimal digits:   1     2     3     4
BCD nibbles:    0001  0010  0011  0100
16-bit word:    0001 0010 0011 0100  = 0x1234
```

The same bit pattern 0x1234 read as a pure binary integer equals 4660 decimal. Using BCD data in binary math without conversion produces wrong results.

A valid 16-bit BCD word represents 0000 to 9999. Nibble values 0xA to 0xF are invalid BCD digits.

#### Conversion Formulas

For a 4-digit BCD word with nibbles $d_3 d_2 d_1 d_0$:

$$N = d_3 \cdot 1000 + d_2 \cdot 100 + d_1 \cdot 10 + d_0$$

Conversion from binary N to BCD, digit extraction:

$$d_0 = N \bmod 10,\quad d_1 = \lfloor N/10 \rfloor \bmod 10,\quad d_2 = \lfloor N/100 \rfloor \bmod 10,\quad d_3 = \lfloor N/1000 \rfloor \bmod 10$$

**Example**

Structured Text BCD to binary and back (manual implementation for platforms lacking a native instruction; many IEC platforms provide `BCD_TO_INT` and `INT_TO_BCD`):



```
(* BCD_WORD holds a 4-digit BCD value, e.g. 16#1234 *)
bin_val := WORD_TO_INT(SHR(bcd_word, 12) AND 16#000F) * 1000
         + WORD_TO_INT(SHR(bcd_word,  8) AND 16#000F) * 100
         + WORD_TO_INT(SHR(bcd_word,  4) AND 16#000F) * 10
         + WORD_TO_INT(bcd_word          AND 16#000F);

(* Binary to BCD *)
bcd_out := SHL(INT_TO_WORD(bin_val / 1000), 12)
        OR SHL(INT_TO_WORD((bin_val / 100) MOD 10), 8)
        OR SHL(INT_TO_WORD((bin_val / 10)  MOD 10), 4)
        OR INT_TO_WORD(bin_val MOD 10);
```

**Output**



```
bcd_word = 16#1234  ->  bin_val = 1234
bin_val  = 1234     ->  bcd_out = 16#1234
```

**Key Points**

- Validate BCD input nibbles (each must be 0 to 9) to detect wiring faults or a floating input; many platforms set a fault flag on invalid BCD.
- Signed BCD is not standardized; a separate sign bit or dedicated sign input is typically used.

### Gray Code Conversion

Gray code is a binary numbering scheme in which successive values differ by exactly one bit. Absolute rotary encoders often output Gray code to prevent glitch errors during transitions.

Binary to Gray:

$$G = B \oplus (B \gg 1)$$

Gray to binary (iterative XOR of shifted values):

$$B = G \oplus (G \gg 1) \oplus (G \gg 2) \oplus \cdots$$

| Decimal | Binary | Gray |
| --- | --- | --- |
| 0 | 000 | 000 |
| 1 | 001 | 001 |
| 2 | 010 | 011 |
| 3 | 011 | 010 |
| 4 | 100 | 110 |
| 5 | 101 | 111 |
| 6 | 110 | 101 |
| 7 | 111 | 100 |

**Example**



```
(* Gray to binary for a 16-bit word *)
bin := gray;
bin := bin XOR SHR(bin, 1);
bin := bin XOR SHR(bin, 2);
bin := bin XOR SHR(bin, 4);
bin := bin XOR SHR(bin, 8);
```

### Bit, Byte, and Word Conversions

#### Word to Bits and Bits to Word

Status words and packed I/O frequently require extracting individual bits or assembling bits into a word.

**Example**



```
(* Extract bit 5 from status_word *)
motor_running := (status_word AND 16#0020) <> 0;

(* Pack four booleans into a nibble *)
packed := BOOL_TO_WORD(b0)
       OR SHL(BOOL_TO_WORD(b1), 1)
       OR SHL(BOOL_TO_WORD(b2), 2)
       OR SHL(BOOL_TO_WORD(b3), 3);
```

**Key Points**

- Bit numbering conventions differ: bit 0 is the least significant bit on almost all platforms, but some documentation numbers bits from the most significant end.
- Many platforms support direct partial access such as `status_word.5` to read a bit without an explicit conversion instruction.

#### Combining and Splitting Words

A 32-bit DINT or DWORD is often built from two 16-bit registers (for example, from a Modbus device):



```
(* Combine high word and low word into DINT *)
dint_val := WORD_TO_DINT(hi_word) * 65536 + WORD_TO_DINT(lo_word);   (* if lo_word treated as unsigned *)

(* Split DWORD into two WORDs *)
hi_word := DWORD_TO_WORD(SHR(dw, 16));
lo_word := DWORD_TO_WORD(dw AND 16#0000FFFF);
```

Careful handling of the low word is required: if it is read as a signed INT with the top bit set, the sign extends and corrupts the combined value. Use unsigned types or masks.

#### Byte and Word Swapping (Endianness)

Devices from different vendors order multi-byte and multi-word values differently. Common Modbus 32-bit float word orders:

| Order | Register 1 | Register 2 | Name |
| --- | --- | --- | --- |
| AB CD | High word | Low word | Big-endian (word order) |
| CD AB | Low word | High word | Word-swapped (little-endian word order) |
| BA DC | Byte-swapped high | Byte-swapped low | Byte-swapped |
| DC BA | Fully reversed |  | Little-endian |

The correct order must be taken from the connected device's documentation and verified with a known test value.

### Floating-Point Reinterpretation from Registers

Two consecutive 16-bit registers can contain the bit pattern of an IEEE 754 REAL. The bits must be *reinterpreted*, not numerically converted. Vendors provide a variety of methods: a type-cast or `COPY`/`MOVE` into an overlaid structure, a union or `AT` overlay, or a dedicated instruction.

**Example**

Reading 123.45 from two registers (word order AB CD):



```
123.45 as IEEE 754 single = 0x42F6E666
Register 1 (high word) = 0x42F6
Register 2 (low word)  = 0xE666
```



```
(* Overlay approach using AT (support and syntax are vendor specific) *)
VAR
    raw_regs AT %MW100 : ARRAY[0..1] OF WORD;
    real_val AT %MD50  : REAL;   (* overlaying same memory as MW100..MW101 on some platforms *)
END_VAR
```

Numerically converting the register pair with `DWORD_TO_REAL` would instead yield 1123477094.0, which is wrong for this use.

**Key Points**

- Distinguish *value conversion* (`DINT_TO_REAL`, which converts the number) from *bit reinterpretation* (copying the raw bits into a REAL).
- Validate the result against a known test value to confirm word and byte order.

### Numeric to String Conversion

Strings are required for HMI text, log messages, label printers, and serial device commands.

Common instructions:

| Direction | Typical Function | Notes |
| --- | --- | --- |
| Integer to string | `INT_TO_STRING`, `DINT_TO_STRING` | May add no padding or formatting |
| REAL to string | `REAL_TO_STRING` | Precision and notation are platform dependent |
| String to integer | `STRING_TO_INT`, `STRING_TO_DINT` | Invalid text may yield 0 or a fault |
| String to REAL | `STRING_TO_REAL` | Decimal-point conventions may vary |
| Integer to ASCII | Vendor-specific (e.g., `ASCII`/`ASC`, `DTOS`) | Instruction names differ |

**Example**



```
msg := CONCAT('Tank level: ', REAL_TO_STRING(level_real));
msg := CONCAT(msg, ' %');
```

**Output** (formatting is platform dependent):



```
Tank level: 72.5 %
```

**Key Points**

- Formatting control (decimal places, padding, exponent notation) is not standardized in the base IEC conversion functions; vendors add formatted-conversion functions or use format strings.
- Always validate string-to-number conversions. Non-numeric input, embedded spaces, or a locale-specific decimal separator can produce unexpected results or set an error status.
- Be aware of string capacity limits; concatenation beyond the declared STRING length is truncated or generates an error depending on the platform.

### ASCII Character Conversion

ASCII conversions map between characters and their numeric codes.

- Digit character to value: subtract 48 (`'0'` = 0x30). `'7'` (0x37) minus 0x30 equals 7.
- Value to digit character: add 48.
- Uppercase letters begin at 65 (0x41), lowercase at 97 (0x61).

**Example**



```
digit_val := CHAR_TO_INT(ch) - 48;      (* '5' -> 5 *)
ch_out    := INT_TO_CHAR(digit_val + 48);
```

Function names and availability of `CHAR` types differ; some platforms operate on `BYTE` or `USINT` arrays instead.

### Time and Date Conversions

TIME, DATE, TIME_OF_DAY (TOD), and DATE_AND_TIME (DT) types can be converted to and from numeric types:



```
ms_value := TIME_TO_DINT(elapsed_time);    (* milliseconds, typically *)
timer_pt := DINT_TO_TIME(5000);            (* T#5s *)
```

**Key Points**

- The resolution of TIME (milliseconds is common, but some platforms use microseconds or nanoseconds) is implementation defined. [Inference] Verify the unit on the specific controller before relying on numeric equivalence.

### Scaling and Engineering Unit Conversion

Scaling is the most common practical conversion in PLC programs. Analog input modules produce raw counts that must map linearly to a process variable range.

#### Linear Scaling Equation

$$\text{EU} = \text{EU}_{\min} + \frac{(\text{Raw} - \text{Raw}_{\min})}{(\text{Raw}_{\max} - \text{Raw}_{\min})} \cdot (\text{EU}_{\max} - \text{EU}_{\min})$$

Where:

- $\text{Raw}$ is the raw count from the module.
- $\text{Raw}_{\min}, \text{Raw}_{\max}$ are the raw range endpoints.
- $\text{EU}_{\min}, \text{EU}_{\max}$ are the engineering unit endpoints.

Equivalent slope-intercept form:

$$\text{EU} = m \cdot \text{Raw} + b, \quad m = \frac{\text{EU}_{\max} - \text{EU}_{\min}}{\text{Raw}_{\max} - \text{Raw}_{\min}}, \quad b = \text{EU}_{\min} - m \cdot \text{Raw}_{\min}$$

#### Worked Example

A 4 to 20 mA pressure transmitter (0 to 10 bar) is connected to an analog input module that reports 6,242 to 31,208 counts for 4 to 20 mA (typical of many 16-bit modules; verify the actual count range in the module datasheet). The raw value is 18,725.

$$m = \frac{10 - 0}{31208 - 6242} = \frac{10}{24966} \approx 0.00040055$$



$$\text{EU} = 0 + 0.00040055 \cdot (18725 - 6242) \approx 5.00 \text{ bar}$$

**Example**



```
(* Structured Text scaling function *)
FUNCTION_BLOCK FB_Scale
VAR_INPUT
    raw     : INT;
    raw_min : REAL := 6242.0;
    raw_max : REAL := 31208.0;
    eu_min  : REAL := 0.0;
    eu_max  : REAL := 10.0;
END_VAR
VAR_OUTPUT
    eu      : REAL;
    fault   : BOOL;
END_VAR

fault := (raw < raw_min - 1000.0) OR (raw > raw_max + 1000.0);   (* wire-break / over-range *)

IF raw_max <> raw_min THEN
    eu := eu_min + (INT_TO_REAL(raw) - raw_min) / (raw_max - raw_min) * (eu_max - eu_min);
END_IF;
END_FUNCTION_BLOCK
```

**Output**



```
raw = 18725  ->  eu = 5.00  (bar)
```

#### Integer-Only Scaling

On processors without efficient floating-point, or where determinism is important, multiply before dividing to preserve precision:



```
(* Result in 0.1 bar units, using DINT to avoid overflow *)
eu_x10 := DINT_TO_INT( ((INT_TO_DINT(raw) - 6242) * 100) / 24966 );
```

**Key Points**

- Multiplying first and dividing last in integer math reduces truncation error, but the intermediate product must fit within the data type (use DINT for the intermediate value).
- Guard against division by zero when scaling limits are configurable.
- Clamp the output to the engineering range if over-range readings should not propagate.

#### Non-Linear Conversion

Some sensors are not linear. Differential-pressure flow transmitters produce a signal proportional to the *square* of flow, requiring a square-root extraction:

$$Q = Q_{\max} \cdot \sqrt{\frac{\Delta P}{\Delta P_{\max}}}$$

Thermocouples and RTDs may use lookup tables or polynomial linearization. Many PLCs provide dedicated scaling instructions (for example, SCP, SCL, or NORM_X/SCALE_X style blocks); their names and parameter orders differ between manufacturers.

#### Normalize and Scale Pair

Some platforms split scaling into two steps: *normalize* maps the raw input to a 0.0 to 1.0 REAL, and *scale* maps that value to an engineering range.

$$n = \frac{\text{Raw} - \text{Raw}_{\min}}{\text{Raw}_{\max} - \text{Raw}_{\min}}, \qquad \text{EU} = n \cdot (\text{EU}_{\max} - \text{EU}_{\min}) + \text{EU}_{\min}$$

This pattern is useful because a single normalized value can drive multiple outputs with different ranges.

### Analog Output Conversion

The reverse conversion turns an engineering value (or PID output percentage) into raw counts for an analog output module:

$$\text{Raw} = \text{Raw}_{\min} + \frac{\text{EU} - \text{EU}_{\min}}{\text{EU}_{\max} - \text{EU}_{\min}} \cdot (\text{Raw}_{\max} - \text{Raw}_{\min})$$

**Example**



```
(* 0-100% valve command to 0-32767 counts *)
IF cmd_pct < 0.0 THEN cmd_pct := 0.0; END_IF;
IF cmd_pct > 100.0 THEN cmd_pct := 100.0; END_IF;
ao_raw := REAL_TO_INT(cmd_pct / 100.0 * 32767.0);
```

### Vendor Instruction Examples

Mnemonics differ across platforms. The table below gives representative examples (names are typical; confirm against the current instruction reference for your exact model and firmware).

| Function | IEC 61131-3 style | Rockwell (Logix) | Siemens (TIA Portal) | Mitsubishi (MELSEC) |
| --- | --- | --- | --- | --- |
| INT to REAL | `INT_TO_REAL` | Implicit / `MOV`, `CPT` | `CONVERT` / `INT_TO_REAL` | `FLT` |
| REAL to INT | `REAL_TO_INT` | `MOV` (round), `TRN` | `ROUND`, `TRUNC`, `CONVERT` | `INT` |
| BCD to binary | `BCD_TO_INT` | `FRD` | `BCD16_TO_I` | `BIN` |
| Binary to BCD | `INT_TO_BCD` | `TOD` | `I_TO_BCD16` | `BCD` |
| Scale | Library block | `SCL`, `SCP` | `NORM_X`, `SCALE_X` | `SCL` |
| Word to bits | Bit access | Bit addressing (`.n`) | Slice access (`%X`) | `BON`, bit designation |

### Implementation Considerations

**Data type overflow.** Multiple platforms flag overflow through a status bit (for example, an overflow or carry flag); others silently wrap. [Inference] When designing portable logic, do not depend on overflow behavior; range-check explicitly.

**Precision.** REAL values carry roughly 7 significant decimal digits. Comparisons of REALs for exact equality are unreliable after conversions; compare using a tolerance:



```
IF ABS(a - b) < 0.001 THEN
    equal := TRUE;
END_IF;
```

**Scan-time cost.** Floating-point conversions and math are more expensive than integer operations on some processors, though modern controllers execute them very quickly. [Unverified] Relative timing depends on the CPU and should be measured on the target hardware if scan time is critical.

**Consistency of multi-word data.** When a 32-bit or floating-point value is transmitted as two words, the two words may be updated between reads by the sender, producing a torn value. Where the protocol or device provides a handshake or atomic block read, use it.

**Sign handling.** Always confirm whether raw analog values are signed or unsigned. A bipolar module (for example, ±10 V) uses negative counts, while a unipolar one may use the full unsigned range.

### Common Errors and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Values off by large factor (e.g., 1234 shows as 4660) | BCD data treated as binary | Convert with BCD-to-binary instruction |
| Negative values where positives expected | Signed/unsigned mismatch | Use UINT/UDINT or mask the value |
| Wrong 32-bit value from Modbus | Word or byte order mismatch | Swap words/bytes, test with a known value |
| Analog reading stuck at zero or constant | Integer division truncation | Multiply first, or use REAL |
| Scaled value slightly wrong | Wrong raw range for module | Use datasheet counts for 4 mA and 20 mA |
| Fault on conversion | Overflow or invalid BCD/string | Clamp input, validate, check status flags |
| Non-numeric string becomes 0 | Silent failure of string-to-number | Validate characters before converting |

### Best Practices

- Use the widest reasonable data type for intermediate results (DINT or REAL) and narrow only at the final step.
- Keep raw and scaled values in separate, clearly named tags (for example, `PT101_Raw` and `PT101_Bar`).
- Centralize scaling in reusable function blocks with fault outputs.
- Document units, ranges, and word order at the tag level.
- Clamp and validate inputs before narrowing conversions.
- Avoid unnecessary REAL conversions in time-critical logic.
- Test conversions at boundary values: minimum, maximum, zero, and just outside the range.

**Conclusion**

Data conversion instructions are the connective tissue of PLC programs, translating between integers, floating-point numbers, BCD, bit strings, strings, and engineering units. Correct use depends on understanding the source and destination representations, anticipating overflow and rounding behavior, and verifying vendor-specific semantics. Careful, explicit conversion with range checking prevents subtle faults in analog scaling, HMI display, and device communication.

**Related Topics**

- IEEE 754 floating-point representation and precision limits
- Analog input/output module configuration and resolution
- Scaling function blocks (SCL, SCP, NORM_X, SCALE_X)
- Endianness and register mapping in Modbus and other fieldbus protocols
- String manipulation instructions (CONCAT, LEFT, RIGHT, FIND)
- Bitwise logic and shift/rotate instructions
- Math and comparison instructions with mixed data types
- PLC data type overlays, UDTs, and structured data
- Linearization: lookup tables and polynomial approximation