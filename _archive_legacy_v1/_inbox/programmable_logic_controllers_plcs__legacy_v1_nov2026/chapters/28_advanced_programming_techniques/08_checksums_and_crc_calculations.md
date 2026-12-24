## Checksums and CRC Calculations


### Overview

PLCs exchange data over serial links, fieldbuses, Ethernet-based protocols, removable media, and non-volatile memory. Every one of these paths can corrupt data through electrical noise, timing faults, faulty cabling, partial writes, or firmware defects. **Error-detecting codes** add a small amount of redundant information (a *check value*) to a block of data so that the receiver can detect most accidental corruption.

This topic covers the main families of check values used in PLC work:

- **Parity bits** (single-bit redundancy per character)
- **Sum-based checks** (arithmetic sum, two's-complement sum, Fletcher, Adler)
- **XOR checks** (longitudinal redundancy as used in ASCII sentences)
- **LRC** (Modbus ASCII)
- **CRC** (Cyclic Redundancy Check: Modbus RTU CRC-16, CRC-CCITT, CRC-32, and others)

**Key Points**

- A checksum or CRC detects **accidental** corruption. It does **not** provide authentication or protection against deliberate tampering, because an attacker can recompute the check value. Use cryptographic message authentication (for example, HMAC) or secured protocol layers where security matters.
- Detection is probabilistic. No code detects every possible error pattern, and the guarantees depend on the polynomial, the width, and the message length.
- A CRC is a polynomial division over $GF(2)$ and is far stronger than a plain sum or XOR for burst errors.
- A CRC algorithm is fully specified only by its **parameter set**: width, polynomial, initial value, input reflection, output reflection, and final XOR. Two "CRC-16" implementations with different parameters are not interchangeable.
- CRC should be computed over **byte arrays**, not `STRING` variables, because binary data can contain `00h` bytes that terminate null-terminated strings.
- Byte order of the transmitted check value (low byte first or high byte first) is a frequent source of interoperability failures.
- Code samples use IEC 61131-3 Structured Text in CODESYS-style syntax. Pointer and library features vary by platform, so verify against your vendor documentation.

---

### 1. Error Detection Fundamentals

#### 1.1 Error Models

| Error Type | Description | Typical Cause |
| --- | --- | --- |
| Single-bit error | One bit flipped | Isolated noise spike |
| Burst error | A contiguous run of corrupted bits | EMI, contact bounce, line glitches |
| Multiple random errors | Several independent bit flips | Poor signal quality |
| Byte loss or insertion | Byte(s) dropped or added | UART overrun, framing loss |
| Byte swap or reordering | Bytes in wrong order | Endianness faults, software defects |
| Truncation | Message ends early | Timeout, buffer limit |

#### 1.2 Hamming Distance and Detection Capability

The **Hamming distance** $d$ of a code is the minimum number of bit positions in which any two valid codewords differ. A code with minimum distance $d$ can detect up to

$$t_{detect} = d - 1$$

bit errors, and can correct up to

$$t_{correct} = \left\lfloor \frac{d-1}{2} \right\rfloor$$

bit errors. Checksums and CRCs used in PLC protocols are normally used for **detection only**. Recovery is by retransmission, rejection of the frame, or fallback to a safe state.

#### 1.3 Probability of Undetected Error

For an $n$-bit check value and random corruption, a simple approximation of the chance that a corrupted message still produces a matching check value is

$$P_{undetected} \approx 2^{-n}$$

| Check Width | Approx. Undetected Probability (random corruption) |
| --- | --- |
| 1 bit (parity) | 0.5 |
| 8 bits | $2^{-8} \approx 0.0039$ |
| 16 bits | $2^{-16} \approx 1.5\times10^{-5}$ |
| 32 bits | $2^{-32} \approx 2.3\times10^{-10}$ |

This is a model for uniformly random corruption. Real channels produce structured errors (bursts), and the guaranteed detection properties of a particular CRC polynomial are what make it preferable to a plain sum of the same width.

#### 1.4 Where Error Detection Is Layered

```mermaid
flowchart TD
    A[Application data] --> B[Application-level check: record CRC, LRC, XOR]
    B --> C[Protocol framing: Modbus RTU CRC, Ethernet FCS, fieldbus CRC]
    C --> D[Physical layer: line coding, parity per character]
    D --> E[Medium: cable, radio, backplane]
    E --> F[Receiver verifies each layer in reverse order]
    F --> G{All checks pass?}
    G -- Yes --> H[Accept data]
    G -- No --> I[Discard frame, count error, retry or fall back to safe state]
```

Layers are complementary. A valid Ethernet frame check does not guarantee that the application payload is correct, because corruption can occur inside a gateway or in memory after the frame check has been verified.

---

### 2. Parity Checks

A **parity bit** makes the number of `1` bits in a character even (even parity) or odd (odd parity). UART-based serial links often use 7E1, 8E1, 8O1, or 8N1 character formats.

For data bits $b_1 \dots b_n$, the even-parity bit is

$$p_{even} = b_1 \oplus b_2 \oplus \cdots \oplus b_n$$

**Properties**

- Detects any **odd** number of flipped bits within the character.
- Misses any **even** number of flipped bits.
- Provides no location information.

**Example**: the byte `16#47` (`0100 0111`) contains four `1` bits, so even parity is `0` and odd parity is `1`.

```pascal
FUNCTION F_ParityEven : BOOL           // TRUE = parity bit must be 1 for even parity
VAR_INPUT
    byIn : BYTE;
END_VAR
VAR
    byTmp : BYTE;
END_VAR

byTmp := byIn XOR SHR(byIn, 4);
byTmp := byTmp XOR SHR(byTmp, 2);
byTmp := byTmp XOR SHR(byTmp, 1);
F_ParityEven := (byTmp AND 16#01) = 16#01;
```

The folding technique halves the width on each step: bits 7..4 are XORed into bits 3..0, then bits 3..2 into 1..0, then bit 1 into bit 0. Bit 0 then holds the XOR of all eight bits.

**Key Points**

- UART parity is normally generated and checked by the communication hardware. The PLC program only configures the character format. Software parity is needed when parity is carried inside the application data or on bit-banged links.
- When two devices disagree on the parity setting, every character may be rejected or every second character may fail.

---

### 3. Sum-Based Checksums

#### 3.1 Simple Modular Sum

The **8-bit modular sum** adds all bytes and keeps the low 8 bits:

$$S = \left(\sum_{i=1}^{n} b_i\right) \bmod 256$$

The **two's-complement checksum** transmits the value that makes the total sum of data plus checksum equal to zero modulo 256:

$$C = (256 - S) \bmod 256$$

The receiver sums all bytes **including** the checksum byte. A result of `0` means the frame is consistent.

**Weaknesses of plain sums**

- Byte order is not checked: swapping two bytes gives the same sum.
- Inserting or removing `00h` bytes does not change the sum.
- Two compensating errors (one byte up by one, another down by one) cancel.
- Burst-error detection is weak compared with a CRC.

**Example**

```pascal
FUNCTION F_Sum8 : BYTE
VAR_INPUT
    pData : POINTER TO BYTE;
    uiLen : UINT;
END_VAR
VAR
    i     : UINT;
    udAcc : UDINT;
END_VAR

udAcc := 0;
IF (pData <> 0) AND (uiLen > 0) THEN
    FOR i := 0 TO uiLen - 1 DO
        udAcc := udAcc + pData[i];     // indexed pointer access: runtime-dependent syntax
    END_FOR
END_IF
F_Sum8 := UDINT_TO_BYTE(udAcc AND 16#FF);
```

```pascal
FUNCTION F_Twos8 : BYTE
VAR_INPUT
    pData : POINTER TO BYTE;
    uiLen : UINT;
END_VAR

F_Twos8 := UDINT_TO_BYTE((256 - BYTE_TO_UDINT(F_Sum8(pData, uiLen))) AND 16#FF);
```

**Output** for the data bytes `16#01 16#02 16#03`:

| Quantity | Value |
| --- | --- |
| Sum $S$ | `16#06` |
| Two's-complement checksum $C$ | `16#FA` |
| Verification: $6 + \text{FA} = 100_{16}$, low byte | `16#00` (valid) |

#### 3.2 Fletcher Checksums

The **Fletcher-16** checksum keeps two running sums that depend on byte position, which makes it sensitive to reordering. With one's-complement arithmetic modulo 255:

$$s_1 = \left(s_1 + b_i\right) \bmod 255$$



$$s_2 = \left(s_2 + s_1\right) \bmod 255$$

The 16-bit result is $(s_2 \ll 8) \,|\, s_1$. Both sums start at 0.

```pascal
FUNCTION F_Fletcher16 : WORD
VAR_INPUT
    pData : POINTER TO BYTE;
    uiLen : UINT;
END_VAR
VAR
    i  : UINT;
    s1 : UINT := 0;
    s2 : UINT := 0;
END_VAR

s1 := 0;
s2 := 0;
IF (pData <> 0) AND (uiLen > 0) THEN
    FOR i := 0 TO uiLen - 1 DO
        s1 := (s1 + pData[i]) MOD 255;
        s2 := (s2 + s1) MOD 255;
    END_FOR
END_IF
F_Fletcher16 := SHL(UINT_TO_WORD(s2), 8) OR UINT_TO_WORD(s1);
```

**Output** for the ASCII text `abcde` (bytes `61 62 63 64 65`): the commonly published Fletcher-16 value is `16#C8F0`. Cross-check against a reference implementation, because variants differ.

**Key Points**

- Fletcher is stronger than a plain sum and cheaper than a CRC on small processors. It is used in some embedded protocols and file formats.
- Adler-32 is a related checksum that uses modulus 65521 and appears in zlib. It is weak for very short messages.

---

### 4. XOR and LRC Checks

#### 4.1 Longitudinal XOR

An **XOR checksum** (also called a block check character, BCC) is the bitwise XOR of all bytes in the covered range:

$$C = b_1 \oplus b_2 \oplus \cdots \oplus b_n$$

It is used by NMEA-0183 sentences, many ASCII instrument protocols, and some barcode and RFID reader telegrams. Its properties:

- Detects any odd number of flipped bits in the same bit column across the message.
- Misses two errors in the same bit position of two different bytes.
- Does not detect byte reordering.

```pascal
FUNCTION F_Xor8 : BYTE
VAR_INPUT
    pData : POINTER TO BYTE;
    uiLen : UINT;
END_VAR
VAR
    i     : UINT;
    byAcc : BYTE;
END_VAR

byAcc := 0;
IF (pData <> 0) AND (uiLen > 0) THEN
    FOR i := 0 TO uiLen - 1 DO
        byAcc := byAcc XOR pData[i];
    END_FOR
END_IF
F_Xor8 := byAcc;
```

**Example**: for the ASCII body `AB` (`16#41 16#42`), $0x41 \oplus 0x42 = 0x03$.

When the XOR value is sent as two ASCII hex characters (for example, `*03`), the receiver must convert the two characters back to a byte or convert its computed byte to two characters and compare as text. Case (`0A` vs `0a`) must match the protocol specification.

#### 4.2 Modbus ASCII LRC

Modbus ASCII transmits each data byte as two ASCII hex characters between a leading colon and a trailing CR+LF. The **LRC** is computed over the **decoded binary bytes** (not the ASCII characters) as

$$LRC = \left(256 - \left(\sum_{i=1}^{n} b_i \bmod 256\right)\right) \bmod 256$$

This is identical to the two's-complement checksum of Section 3.1 applied to the address, function code, and data bytes (excluding the colon, the LRC itself, and CR+LF).

**Example**: a request with address `01`, function `03`, start address `0000`, quantity `0001`.

| Byte | Hex |
| --- | --- |
| Address | `01` |
| Function | `03` |
| Start address high | `00` |
| Start address low | `00` |
| Quantity high | `00` |
| Quantity low | `01` |
| Sum | `05` |
| LRC | `FB` |

The frame is `:010300000001FB` followed by CR+LF.

**Key Points**

- A very common error is to compute the LRC over the ASCII text characters instead of the decoded bytes.
- The sum must be reduced modulo 256 before negation. Use an unsigned accumulator wider than 8 bits to avoid unintended wrap-around behavior in intermediate steps.

---

### 5. Cyclic Redundancy Check (CRC)

#### 5.1 Mathematical Foundation

A CRC treats the message as the coefficients of a polynomial $M(x)$ over $GF(2)$, where addition is XOR and there are no carries. Choose a **generator polynomial** $G(x)$ of degree $w$ (the CRC width). The check value is the remainder of the shifted message divided by $G(x)$:

$$R(x) = \left(M(x)\cdot x^{w}\right) \bmod G(x)$$

The transmitted codeword is

$$T(x) = M(x)\cdot x^{w} + R(x)$$

which is exactly divisible by $G(x)$. The receiver divides the received polynomial by $G(x)$ and accepts the frame if the remainder is zero (or equals a known residue constant, depending on the algorithm variant).

For example, the polynomial of the Modbus CRC-16 (CRC-16/ARC family) is

$$G(x) = x^{16} + x^{15} + x^{2} + 1$$

whose normal-form hexadecimal representation is `16#8005`. Its bit-reversed form is `16#A001`, which is the constant used in the reflected software implementation.

#### 5.2 Why CRCs Work Well

A CRC of width $w$ with a suitable generator polynomial guarantees detection of:

- All single-bit errors (if $G(x)$ has more than one term).
- All burst errors of length $\le w$.
- A fraction of $1 - 2^{-w}$ of longer bursts (for random burst patterns).
- Any odd number of errors, when $(x+1)$ is a factor of $G(x)$.
- Double-bit errors up to a message length that depends on the polynomial.

The detection guarantees for multi-bit errors depend on the polynomial and the message length. Published polynomial studies tabulate the **maximum message length** for which a given Hamming distance is guaranteed. Standard polynomials in widely used protocols are selected from such analyses, but check the protocol specification instead of choosing a polynomial on your own.

#### 5.3 The Parameter Model (Rocksoft Model)

Every CRC variant is described by six parameters. If two devices disagree on **any** parameter, their results differ.

| Parameter | Meaning |
| --- | --- |
| Width | Number of bits in the CRC (8, 16, 32, ...) |
| Poly | Generator polynomial in normal form (leading $x^w$ term omitted) |
| Init | Initial value of the shift register |
| RefIn | Whether input bytes are processed least-significant-bit first |
| RefOut | Whether the final register is bit-reversed before the final XOR |
| XorOut | Value XORed with the register to produce the final check |

Additionally, the **check value** published for each catalog entry is the CRC of the ASCII string `123456789`, which makes a convenient self-test.

#### 5.4 Common CRC Variants

| Name | Width | Poly | Init | RefIn | RefOut | XorOut | Check (`123456789`) | Typical Use |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| CRC-8 | 8 | `07` | `00` | No | No | `00` | `F4` | SMBus, simple links |
| CRC-16/MODBUS | 16 | `8005` | `FFFF` | Yes | Yes | `0000` | `4B37` | Modbus RTU |
| CRC-16/ARC | 16 | `8005` | `0000` | Yes | Yes | `0000` | `BB3D` | Legacy serial formats |
| CRC-16/CCITT-FALSE | 16 | `1021` | `FFFF` | No | No | `0000` | `29B1` | Various serial and memory protocols |
| CRC-16/XMODEM | 16 | `1021` | `0000` | No | No | `0000` | `31C3` | XMODEM file transfer |
| CRC-16/KERMIT | 16 | `1021` | `0000` | Yes | Yes | `0000` | `2189` | Kermit, some industrial devices |
| CRC-16/X-25 | 16 | `1021` | `FFFF` | Yes | Yes | `FFFF` | `906E` | HDLC framing |
| CRC-16/DNP | 16 | `3D65` | `0000` | Yes | Yes | `FFFF` | `EA82` | DNP3 |
| CRC-32 (ISO-HDLC) | 32 | `04C11DB7` | `FFFFFFFF` | Yes | Yes | `FFFFFFFF` | `CBF43926` | Ethernet FCS, ZIP, PNG |
| CRC-32C (Castagnoli) | 32 | `1EDC6F41` | `FFFFFFFF` | Yes | Yes | `FFFFFFFF` | `E3069283` | iSCSI, storage, some modern protocols |

Check values above follow the commonly published CRC catalogs. Verify each against your implementation using the `123456789` self-test, and consult the target protocol specification for the exact parameters.

**Key Points**

- "CRC-CCITT" is ambiguous in practice. Different products use CCITT-FALSE, XMODEM, Kermit, or X-25. Always confirm init value, reflection, and final XOR.
- A CRC with initial value `0000` fails to detect leading zero bytes in the message. Initial values of all ones address this weakness.

#### 5.5 Bit-by-Bit Algorithm

The bitwise algorithm is the clearest and the smallest in code size. It processes each message bit with a shift and conditional XOR.

```mermaid
flowchart TD
    A[Set CRC register to Init value] --> B[Take next data byte]
    B --> C[XOR byte into low byte of CRC register]
    C --> D[Repeat 8 times]
    D --> E{Least significant bit of CRC = 1?}
    E -- Yes --> F[Shift CRC right by 1, then XOR with reflected polynomial]
    E -- No --> G[Shift CRC right by 1]
    F --> H{8 shifts done?}
    G --> H
    H -- No --> D
    H -- Yes --> I{More bytes?}
    I -- Yes --> B
    I -- No --> J[Apply XorOut, result is CRC]
```

**Example**: CRC-16/MODBUS (reflected form, polynomial constant `16#A001`, initial value `16#FFFF`).

```pascal
FUNCTION F_Crc16Modbus : WORD
VAR_INPUT
    pData : POINTER TO BYTE;
    uiLen : UINT;
END_VAR
VAR
    i    : UINT;
    j    : USINT;
    wCrc : WORD;
END_VAR

wCrc := 16#FFFF;
IF (pData <> 0) AND (uiLen > 0) THEN
    FOR i := 0 TO uiLen - 1 DO
        wCrc := wCrc XOR BYTE_TO_WORD(pData[i]);
        FOR j := 1 TO 8 DO
            IF (wCrc AND 16#0001) <> 0 THEN
                wCrc := SHR(wCrc, 1) XOR 16#A001;
            ELSE
                wCrc := SHR(wCrc, 1);
            END_IF
        END_FOR
    END_FOR
END_IF
F_Crc16Modbus := wCrc;
```

**Output**: for the Modbus RTU request bytes `01 03 00 00 00 01`, the CRC is `16#0A84`... see byte-order note below for the correct wire representation.

The Modbus RTU specification transmits the CRC **low byte first**. A well-known test request, `01 03 00 00 00 01`, is followed on the wire by `84 0A`. That corresponds to the computed 16-bit value `16#0A84` (high byte `0A`, low byte `84`).

| Step | Value |
| --- | --- |
| Computed `wCrc` | `16#0A84` |
| First CRC byte transmitted (low byte) | `16#84` |
| Second CRC byte transmitted (high byte) | `16#0A` |

Self-test: the CRC-16/MODBUS of the ASCII bytes `123456789` is `16#4B37`.

**Appending and verifying a CRC in a frame**

```pascal
// Append (aFrame is ARRAY OF BYTE, iLen = number of data bytes before the CRC)
wCrc := F_Crc16Modbus(ADR(aFrame), iLen);
aFrame[iLen]     := WORD_TO_BYTE(wCrc AND 16#00FF);   // low byte first
aFrame[iLen + 1] := WORD_TO_BYTE(SHR(wCrc, 8));       // high byte second

// Verify (iTotal = data bytes + 2 CRC bytes)
wCalc := F_Crc16Modbus(ADR(aFrame), iTotal - 2);
wRecv := SHL(BYTE_TO_WORD(aFrame[iTotal - 1]), 8) OR BYTE_TO_WORD(aFrame[iTotal - 2]);
bValid := (wCalc = wRecv);
```

**Residue property.** If the CRC is calculated over the data plus the correctly appended CRC bytes (low byte first, for Modbus), the result is `16#0000` for Modbus CRC-16. This allows a one-pass check: `F_Crc16Modbus(ADR(aFrame), iTotal) = 0`. The residue property depends on algorithm parameters and is not true for every CRC variant, particularly those with a nonzero final XOR or different transmission byte order.

#### 5.6 Table-Driven Algorithm

A table-driven algorithm precomputes the effect of each byte value on the CRC register, replacing eight shift-and-XOR steps with one table lookup per byte. For a 16-bit CRC using a 256-entry table:

$$crc \leftarrow (crc \gg 8) \oplus T[(crc \oplus b) \,\&\, 0xFF]$$

where $T[k]$ is the register value after shifting byte value $k$ through the bitwise algorithm.

**Table generation** (computed once at startup or declared as a constant array):

```pascal
FUNCTION_BLOCK FB_Crc16Table
VAR_INPUT
    bInit : BOOL;                       // pulse to build the table
END_VAR
VAR_OUTPUT
    bReady : BOOL;
END_VAR
VAR
    aTable : ARRAY[0..255] OF WORD;
    n      : INT;
    k      : USINT;
    wTmp   : WORD;
END_VAR

IF bInit THEN
    FOR n := 0 TO 255 DO
        wTmp := INT_TO_WORD(n);
        FOR k := 1 TO 8 DO
            IF (wTmp AND 16#0001) <> 0 THEN
                wTmp := SHR(wTmp, 1) XOR 16#A001;
            ELSE
                wTmp := SHR(wTmp, 1);
            END_IF
        END_FOR
        aTable[n] := wTmp;
    END_FOR
    bReady := TRUE;
END_IF
```

**Lookup computation**:

```pascal
wCrc := 16#FFFF;
FOR i := 0 TO uiLen - 1 DO
    iIdx := WORD_TO_INT((wCrc XOR BYTE_TO_WORD(pData[i])) AND 16#00FF);
    wCrc := SHR(wCrc, 8) XOR aTable[iIdx];
END_FOR
```

| Method | Per-byte work | Memory | Best for |
| --- | --- | --- | --- |
| Bitwise | 8 shift/test/XOR steps | None | Small programs, short frames, rare checks |
| Table (256 entries) | 1 lookup, 1 shift, 2 XOR | 512 bytes for 16-bit, 1 KB for 32-bit | Frequent checks, long blocks |
| Nibble table (16 entries) | 2 lookups | 32 bytes (16-bit) | Compromise on memory-limited targets |
| Hardware or library | Vendor-defined | Vendor-defined | Preferred when available |

The relative speed advantage of the table method depends on the CPU and runtime and should be measured on the target controller [Inference].

#### 5.7 CRC-32 (Reflected, Bitwise)

```pascal
FUNCTION F_Crc32 : UDINT
VAR_INPUT
    pData : POINTER TO BYTE;
    uiLen : UINT;
END_VAR
VAR
    i      : UINT;
    j      : USINT;
    udCrc  : UDINT;
END_VAR

udCrc := 16#FFFFFFFF;
IF (pData <> 0) AND (uiLen > 0) THEN
    FOR i := 0 TO uiLen - 1 DO
        udCrc := udCrc XOR BYTE_TO_UDINT(pData[i]);
        FOR j := 1 TO 8 DO
            IF (udCrc AND 16#00000001) <> 0 THEN
                udCrc := SHR(udCrc, 1) XOR 16#EDB88320;    // reflected 04C11DB7
            ELSE
                udCrc := SHR(udCrc, 1);
            END_IF
        END_FOR
    END_FOR
END_IF
F_Crc32 := udCrc XOR 16#FFFFFFFF;
```

Self-test: the CRC-32 of `123456789` is `16#CBF43926`. To obtain CRC-32C, replace the constant with the reflected Castagnoli polynomial `16#82F63B78`; the self-test value is `16#E3069283`.

#### 5.8 CRC-16/CCITT-FALSE (Non-Reflected, MSB First)

Protocols using the non-reflected form shift left and test the most significant bit.

```pascal
FUNCTION F_Crc16CcittFalse : WORD
VAR_INPUT
    pData : POINTER TO BYTE;
    uiLen : UINT;
END_VAR
VAR
    i    : UINT;
    j    : USINT;
    wCrc : WORD;
END_VAR

wCrc := 16#FFFF;
IF (pData <> 0) AND (uiLen > 0) THEN
    FOR i := 0 TO uiLen - 1 DO
        wCrc := wCrc XOR SHL(BYTE_TO_WORD(pData[i]), 8);
        FOR j := 1 TO 8 DO
            IF (wCrc AND 16#8000) <> 0 THEN
                wCrc := SHL(wCrc, 1) XOR 16#1021;
            ELSE
                wCrc := SHL(wCrc, 1);
            END_IF
        END_FOR
    END_FOR
END_IF
F_Crc16CcittFalse := wCrc;
```

Self-test: the result for `123456789` is `16#29B1`. Setting the initial value to `16#0000` yields CRC-16/XMODEM (`16#31C3`).

#### 5.9 Incremental (Streaming) CRC

When a message arrives in chunks, or a large block is processed over several scans, keep the **running register** and finalize once at the end.

```pascal
FUNCTION_BLOCK FB_Crc16ModbusStream
VAR_INPUT
    bReset  : BOOL;                     // start a new message
    pChunk  : POINTER TO BYTE;
    uiLen   : UINT;
    bAdd    : BOOL;                     // pulse to process the chunk
END_VAR
VAR_OUTPUT
    wCrc : WORD := 16#FFFF;             // valid at any time as the CRC of data so far
END_VAR
VAR
    i  : UINT;
    j  : USINT;
    rt : R_TRIG;
END_VAR

rt(CLK := bAdd);

IF bReset THEN
    wCrc := 16#FFFF;
END_IF

IF rt.Q AND (pChunk <> 0) AND (uiLen > 0) THEN
    FOR i := 0 TO uiLen - 1 DO
        wCrc := wCrc XOR BYTE_TO_WORD(pChunk[i]);
        FOR j := 1 TO 8 DO
            IF (wCrc AND 16#0001) <> 0 THEN
                wCrc := SHR(wCrc, 1) XOR 16#A001;
            ELSE
                wCrc := SHR(wCrc, 1);
            END_IF
        END_FOR
    END_FOR
END_IF
```

For CRC-16/MODBUS no final XOR is applied, so `wCrc` is directly the check value after the last chunk. For CRC-32 and other variants with a final XOR, keep the raw register and apply the final XOR only when reading the result.

**Per-scan budgeting.** The number of bytes processed per scan can be limited to keep cycle time stable. Using a conservative cost model:

$$T_{scan\_CRC} \approx N_{bytes} \cdot t_{byte}$$

where $t_{byte}$ is the measured per-byte time of the algorithm on the target CPU. Choose $N_{bytes}$ so that $T_{scan\_CRC}$ is a small fraction of the task cycle time.

---

### 6. Applying Checks in PLC Applications

#### 6.1 Serial Protocol Frame Verification

```mermaid
sequenceDiagram
    participant D as Device
    participant P as PLC
    D->>P: Frame bytes (data + CRC low + CRC high)
    P->>P: Check minimum length and maximum length
    P->>P: Compute CRC over data bytes only
    P->>P: Compare with received CRC (correct byte order)
    alt CRC matches
        P->>P: Parse fields, range-check, publish values
    else CRC mismatch
        P->>P: Discard frame, increment error counter
        P->>D: Request retransmission or wait for next cycle
    end
```

A typical receive procedure:

1. Assemble a complete frame by length, terminator, or inter-character timeout.
2. Verify frame length bounds before reading any CRC bytes.
3. Compute the check over exactly the bytes the specification covers (for example, excluding start and end markers).
4. Compare using the specified byte order.
5. Only after the check passes, parse and use the payload.

#### 6.2 Protecting Recipes, Parameters, and Retentive Data

Store a CRC with any block of configuration data held in retentive memory, battery-backed RAM, or files (recipes, calibration tables, device configuration). On power-up or load:

1. Recompute the CRC of the stored block.
2. Compare it with the stored CRC.
3. If they differ, reject the block and load defaults or a backup copy, raise an alarm, and prevent start-up with unverified data where the process requires it.

```pascal
TYPE ST_Recipe :
STRUCT
    uiVersion   : UINT;
    diSetpoint  : DINT;
    diRampRate  : DINT;
    tHold       : TIME;
    wCrc        : WORD;                 // last member: covers all preceding bytes
END_STRUCT
END_TYPE
```

```pascal
// Seal
wCalc := F_Crc16Modbus(ADR(stRecipe), SIZEOF(stRecipe) - SIZEOF(stRecipe.wCrc));
stRecipe.wCrc := wCalc;

// Check
wCalc := F_Crc16Modbus(ADR(stRecipe), SIZEOF(stRecipe) - SIZEOF(stRecipe.wCrc));
bRecipeValid := (wCalc = stRecipe.wCrc);
```

**Key Points**

- Structures may contain **padding bytes** whose contents are undefined. Use a packed or explicitly aligned layout (or fill the structure completely) so that the CRC covers deterministic bytes. Padding handling depends on the compiler and platform.
- Include a **version** field inside the covered range, so a layout change is detected as a mismatch rather than interpreted incorrectly.
- Never let the CRC field cover itself. Compute over all other bytes, then store the result.

#### 6.3 Program and Configuration Integrity Monitoring

Some applications calculate a CRC over a block of critical constants, a lookup table, or a configuration area at start-up and periodically during operation, then compare it with a stored reference. A mismatch indicates unintended modification or memory corruption. This is a supervisory diagnostic and is not a substitute for the controller's built-in memory protection, for access control, or for a safety-rated integrity mechanism.

For long areas, run the calculation incrementally (Section 5.9), a few hundred bytes per scan, and compare once the whole area has been covered.

#### 6.4 Fieldbus and Safety Context

Industrial networks carry their own error detection:

| Layer or Protocol | Check Used |
| --- | --- |
| Ethernet (IEEE 802.3) | 32-bit frame check sequence (CRC-32) |
| Modbus RTU | CRC-16/MODBUS |
| Modbus ASCII | LRC |
| PROFIBUS DP | Frame check sequence and parity at the data link layer |
| CAN | 15-bit CRC in each frame |
| DNP3 | CRC-16/DNP per data block |
| Safety protocols (PROFIsafe, CIP Safety, FSoE) | Safety-specific CRCs with additional sequence numbering, time stamps, and codenames |

Standard application-level CRCs are **not safety measures**. Safety communication protocols use defined polynomials, sequence counters, timeout supervision, and connection identifiers, and they must be implemented with certified safety function blocks according to the applicable standards (for example, IEC 61508 and IEC 62061 or ISO 13849). Do not implement safety data exchange using custom checksum code.

---

### 7. Selecting an Algorithm

| Requirement | Suitable Choice | Rationale |
| --- | --- | --- |
| Interoperate with a defined protocol | The exact algorithm in the specification | Parameters must match exactly |
| Detect typing or short ASCII errors | XOR or two's-complement sum | Simple, cheap |
| General serial frames of up to a few hundred bytes | CRC-16 | Good burst detection, small size |
| Large files, logs, or memory blocks | CRC-32 or CRC-32C | Lower undetected-error probability for long data |
| Very constrained processors, low reliability needs | Fletcher-16 or sum | Low cost |
| Defense against deliberate tampering | HMAC or digital signature | CRCs are easy to forge |
| Memory protection (hardware-level) | ECC memory | Detects and corrects bit errors in hardware |

---

### 8. Testing and Validation

#### 8.1 Known-Answer Tests

Run every implementation against published test vectors before using it in production.

| Algorithm | Input | Expected |
| --- | --- | --- |
| XOR-8 | `41 42` | `03` |
| Two's-complement sum | `01 02 03` | `FA` |
| LRC | `01 03 00 00 00 01` | `FB` |
| CRC-16/MODBUS | `123456789` | `4B37` |
| CRC-16/MODBUS | `01 03 00 00 00 01` | `0A84` (wire order `84 0A`) |
| CRC-16/CCITT-FALSE | `123456789` | `29B1` |
| CRC-32 | `123456789` | `CBF43926` |
| CRC-32C | `123456789` | `E3069283` |

Build the string `123456789` as a byte array: `[16#31, 16#32, 16#33, 16#34, 16#35, 16#36, 16#37, 16#38, 16#39]`.

```pascal
VAR CONSTANT
    aTest : ARRAY[0..8] OF BYTE := [16#31, 16#32, 16#33, 16#34, 16#35,
                                    16#36, 16#37, 16#38, 16#39];
END_VAR

bSelfTestOk := (F_Crc16Modbus(ADR(aTest), 9) = 16#4B37)
           AND (F_Crc16CcittFalse(ADR(aTest), 9) = 16#29B1)
           AND (F_Crc32(ADR(aTest), 9) = 16#CBF43926);
```

#### 8.2 Fault-Injection Tests

For each protocol parser, create test frames with deliberately corrupted content and verify that every one is rejected:

- Flip a single bit in each byte position.
- Swap two adjacent bytes.
- Remove the last byte, and add an extra byte.
- Set the CRC bytes in the wrong order.
- Send an empty payload and a maximum-length payload.
- Send all-zero and all-`FF` payloads.

Record the counters for accepted frames, CRC failures, length failures, and timeouts so that communication quality can be trended.

#### 8.3 Comparing Against an Independent Implementation

When a device and the PLC disagree, capture the raw bytes with a serial or network analyzer and compute the CRC independently (using a catalog tool or a short script). Then compare the following in turn: covered range, initial value, reflection, final XOR, and transmitted byte order.

---

### 9. Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Every frame fails CRC | Wrong algorithm variant (init, reflection, final XOR) | Run the `123456789` self-test and compare with the device specification |
| Every frame fails, CRC value looks "swapped" | Byte order of CRC reversed | Swap low and high byte on compare or transmit |
| Intermittent failures only | Real line noise, grounding or termination problems | Check shielding, termination, baud rate, and cable length; trend error counters |
| CRC passes in simulation but fails on hardware | Padding bytes in structure, or different endianness | Use packed layouts and explicit byte serialization |
| CRC differs when computed over a `STRING` | Trailing null or length confusion | Compute over a byte array with an explicit length |
| Failure only on long frames | Length variable overflow (`BYTE` or `USINT` limit) | Use `UINT` for lengths and loop counters |
| Always-zero or always-constant result | Pointer is null, or length is zero | Validate pointer and length before the calculation |
| Cycle-time spikes during CRC | Large block processed in a single scan | Process incrementally with a per-scan byte budget |
| Check passes but data is wrong | Check covers the wrong range, or corruption happens after verification | Verify covered range and re-check data at later pipeline stages |
| Valid data rejected after firmware update | Frame layout changed but covered range did not | Include version fields and update the covered range together with the layout |

---

**Conclusion**

Checksums and CRCs give PLC programs a low-cost way to detect accidental data corruption in communication frames, stored recipes, and critical configuration areas. Simple parity, XOR, and sum checks are adequate for short ASCII telegrams and legacy instruments, while CRC-16 and CRC-32 provide much stronger burst-error detection and are standard in Modbus RTU, Ethernet, and many fieldbuses. Correct results depend on matching the full parameter set (width, polynomial, initial value, reflection, final XOR) and the transmitted byte order, validating implementations with known-answer tests, computing over byte arrays with explicit lengths, and bounding the work done per scan. These checks detect accidental errors only; security against tampering and functional safety each require dedicated mechanisms.

**Related Topics**

- Modbus RTU and Modbus ASCII framing and diagnostics
- Byte arrays, pointers, and endianness handling
- Bit manipulation and shift/rotate operations
- String parsing and formatting for ASCII protocols
- Hamming codes, ECC memory, and forward error correction
- Safety communication protocols (PROFIsafe, CIP Safety, FSoE)
- Cryptographic hashes, HMAC, and authenticated communication in industrial networks
- Retentive memory management and recipe handling
- Data logging and file integrity
- Fieldbus diagnostics and network error counters
- Unit testing and simulation of PLC function blocks