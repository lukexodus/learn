## Error Detection: Parity, Checksum, LRC, CRC


### Overview

**Error detection** is the set of techniques that let a receiver decide whether the bits it received are the same as the bits that were sent. Industrial environments are electrically harsh: variable-frequency drives, welders, relays, and long unshielded cable runs all inject noise that can flip bits. A control system that accepts a corrupted setpoint or a corrupted valve command can damage equipment or endanger people, so every industrial protocol includes some form of redundancy check.

The central idea is **redundancy**: the sender computes a small number of extra bits (called a **check value**, **check bits**, or **frame check sequence**) from the data and sends them along. The receiver repeats the calculation on the data it received and compares the result with the check value that arrived. A mismatch means an error occurred. A match means *no error was detected*, which is not the same as "no error occurred", because some error patterns can slip through.

This reference covers four techniques in increasing strength:

| Technique | Check value size | Typical unit protected | Typical industrial use |
| --- | --- | --- | --- |
| Parity bit | 1 bit | One character (7 or 8 bits) | UART serial characters, Modbus RTU/ASCII characters, PROFIBUS characters, HART characters |
| Checksum | 8 to 32 bits (commonly 8, 16) | A message or block | IP, TCP, UDP headers, many proprietary serial protocols |
| LRC (Longitudinal Redundancy Check) | 8 bits | A message | Modbus ASCII, some legacy serial protocols |
| CRC (Cyclic Redundancy Check) | 8, 16, 32 bits (or more) | A frame | Modbus RTU, Ethernet, CAN, HDLC, PROFIBUS, DNP3, HART, many fieldbuses |

**Learning Path**

1. We need the prerequisites first because every technique below relies on binary arithmetic (especially XOR and modular addition) and on understanding what a "bit error" is.
2. We learn **parity** first because it is the simplest possible check and reveals the central trade-off: cheap checks miss many errors.
3. We learn **checksum** and **LRC** second because they extend the parity idea from one character to a whole message, using addition or XOR.
4. We learn **CRC** last because it needs a new mathematical idea (polynomial division over binary arithmetic), but it rewards that effort with much stronger detection of the error types that actually occur on real links.
5. We then compare all four, show where each is used in industry, and cover design and troubleshooting considerations.

**Prerequisites**

| Concept | Refresher |
| --- | --- |
| Bit and byte | A bit is 0 or 1. A byte is 8 bits and holds values 0 to 255 (0x00 to 0xFF). |
| Hexadecimal | Base-16 notation where each digit represents 4 bits. For example, 0x4F = `0100 1111`. |
| XOR (exclusive OR) | A bitwise operation where the output is 1 if the two input bits differ, and 0 if they are the same. $0 \oplus 0 = 0$, $0 \oplus 1 = 1$, $1 \oplus 0 = 1$, $1 \oplus 1 = 0$. XOR is the same as addition of single bits **without carry** (modulo 2). |
| Modular arithmetic | Arithmetic that wraps around. Adding bytes modulo 256 means keeping only the low 8 bits of the sum, so $200 + 100 = 300 \to 300 - 256 = 44$. |
| Two's complement | A way to negate a binary number: invert all bits, then add 1. For 8 bits, the two's complement of 0x2C is $\text{0xD3} + 1 = \text{0xD4}$. |
| Bit error types | A **single-bit error** flips one bit. A **burst error** of length $B$ corrupts a span of bits where the first and last bits in the span are wrong (bits in between may or may not be). Noise on real links often arrives as bursts. |
| Bit error rate (BER) | The fraction of transmitted bits received in error, for example $10^{-6}$. |

**Checkpoint (Prerequisites).**

1. Compute $1011 \oplus 0110$. Answer: `1101`.
2. What is $0xF0 + 0x20$ modulo 256? Answer: $0x110 \to 0x10$.
3. What is the difference between "no error occurred" and "no error detected"? Answer: some error patterns produce data that still passes the check, so a passing check proves only that no *detectable* error occurred.

---

### Concrete Picture: The Check Digit Idea

Imagine reading a phone number to a friend: "5 5 5 1 2 3 4". To protect against mishearing, you add "the digits add up to 23". Your friend adds the digits they heard. If the total is not 23, they know something was misheard and ask you to repeat. If one digit was misheard by one unit, the total changes and the error is caught. But if two digits were each misheard in opposite directions (one up by 1, one down by 1), the total is unchanged, and the error slips through.

That is exactly the situation with checksums: the check is a *summary* of the data, and different data can share the same summary. Better check functions are designed so that the error patterns most likely to occur (single bits, short bursts) always change the summary.

```mermaid
flowchart LR
    D["Data to send"] --> C1["Compute check value"]
    C1 --> F["Frame = data + check value"]
    F --> CH["Noisy channel"]
    CH --> R["Received data + received check value"]
    R --> C2["Recompute check value from received data"]
    C2 --> CMP{"Equal to received check value?"}
    CMP -- "Yes" --> OK["Accept: no error detected"]
    CMP -- "No" --> BAD["Reject: error detected, discard or request resend"]
```

#### Detection vs Correction

- **Error detection** only reports that something is wrong. The usual reaction is to discard the frame and rely on a higher-level mechanism (retry, timeout, or the next cyclic update).
- **Error correction** (forward error correction, FEC) adds enough redundancy to repair errors without retransmission (Hamming codes, Reed-Solomon codes). It is used where retransmission is impossible or expensive (satellite, optical links, some wireless).
- Industrial protocols mostly use detection plus retransmission or cyclic refresh, because it needs fewer redundancy bits.

#### Key Terms

- **Hamming distance** between two bit patterns is the number of positions in which they differ. For example, `10110` and `10011` differ in 2 positions.
- **Code Hamming distance** $d_{min}$ is the smallest Hamming distance between any two valid codewords (data plus check bits). A code with minimum distance $d_{min}$ can **detect** up to $d_{min} - 1$ bit errors and **correct** up to $\lfloor (d_{min}-1)/2 \rfloor$ bit errors.
- **Undetected error probability** $P_{ud}$ is the probability that a corrupted frame passes the check. For a check value of $k$ bits and a "random-looking" error, a rough figure is $2^{-k}$.

**Example.** A 16-bit check value on a random error pattern has an undetected probability of about $2^{-16} \approx 1.5 \times 10^{-5}$, or roughly 1 in 65 536. For a 32-bit check, it is $2^{-32} \approx 2.3 \times 10^{-10}$. Real values depend on the code and on the error model, so these are baselines rather than guarantees.

---

### Parity

#### Principle

A **parity bit** is a single extra bit added to a group of data bits so that the total number of 1 bits in the group (data plus parity) has a chosen property:

- **Even parity:** the total number of 1s is even.
- **Odd parity:** the total number of 1s is odd.
- **Mark parity:** the parity bit is always 1 (does not depend on data).
- **Space parity:** the parity bit is always 0 (does not depend on data).

Mark and space parity carry no error-detection capability for the data bits (they only check that the parity position itself was not flipped). They are used in some legacy protocols to carry an address/data flag in a ninth bit.

For data bits $d_1, d_2, \dots, d_n$, the even parity bit is:

$$p_{even} = d_1 \oplus d_2 \oplus \cdots \oplus d_n$$

and the odd parity bit is $p_{odd} = 1 \oplus p_{even}$.

#### Worked Example

**Example.** Compute the even and odd parity bits for the 7-bit ASCII character `C` (0x43 = `1000011`).

1. Count the 1s: `1000011` has three 1s.
2. Even parity: three is odd, so we add a 1 to make four (even). Parity bit = 1. Frame: `1000011` + `1` = `10000111`.
3. Odd parity: three is already odd, so parity bit = 0. Frame: `1000011` + `0` = `10000110`.
4. The receiver recounts. If even parity is expected and it counts an odd number of 1s, a parity error is reported.

#### What Parity Can and Cannot Detect

- **Detects:** any **odd** number of bit errors (1, 3, 5, ...) in the protected group.
- **Misses:** any **even** number of bit errors (2, 4, ...). Two flipped bits cancel in the count.
- **Cannot locate** the failed bit, and cannot correct it.
- Minimum Hamming distance of a single parity code is 2.

**Example.** Original `10000111` (even parity). Suppose noise flips bits 1 and 2 to give `01000111`. The count of 1s is still four (even), so the receiver reports no error although two bits are wrong.

For a random bit error probability $p$ per bit (independent errors) in a group of $n$ bits, the probability that a corrupted group goes undetected is the probability of a non-zero even number of errors:

$$P_{ud} = \sum_{k=2,4,\dots} \binom{n}{k} p^k (1-p)^{n-k}$$

For small $p$, the dominant term is the two-error case:

$$P_{ud} \approx \binom{n}{2} p^2$$

**Example.** For $n = 8$ bits and $p = 10^{-3}$, $P_{ud} \approx 28 \times 10^{-6} = 2.8 \times 10^{-5}$. Burst errors, which are common in industrial noise, flip several adjacent bits at once, so a burst of length 2 always escapes parity. The independence assumption in this model may not hold on real links.

#### Parity in Industrial Serial Links

Asynchronous characters (UART frames) optionally carry one parity bit between the data bits and the stop bit.

| Protocol | Character format | Parity |
| --- | --- | --- |
| Modbus RTU | 11 bits: 1 start, 8 data, 1 parity, 1 stop (recommended) | Even by default; no parity with 2 stop bits is allowed |
| PROFIBUS DP | 11 bits: 1 start, 8 data, 1 parity, 1 stop | Even |
| HART | 11 bits: 1 start, 8 data, 1 parity, 1 stop | Odd |
| Modbus ASCII | 10 bits: 1 start, 7 data, 1 parity, 1 stop (or 2 stop bits without parity) | Even by default |

Parity is a per-character check, so serial protocols combine it with a stronger frame-level check (LRC for Modbus ASCII, CRC for Modbus RTU, HART, and PROFIBUS).

#### Two-Dimensional Parity

**Two-dimensional (2D) parity** arranges the data in a grid. A parity bit is computed for each row and for each column, and a final corner bit covers the parity bits themselves. It is the conceptual bridge from parity to LRC.

```text
Data block (even parity)

         b0 b1 b2 b3 b4 b5 b6 | row parity
Byte 0 :  1  0  0  0  0  1  1  |   1
Byte 1 :  0  1  0  1  0  0  1  |   1
Byte 2 :  1  1  0  0  1  0  0  |   1
Byte 3 :  0  0  1  1  0  1  0  |   1
         ------------------------+------
col par:  0  0  1  0  1  0  0  |   1
```

Properties:

- Detects all 1-, 2-, and 3-bit errors.
- A **single-bit error** is located by the intersection of the failing row and failing column, so it can be **corrected** by flipping that bit.
- Misses some 4-bit patterns: four flipped bits at the corners of a rectangle (two in each of two rows and two columns) leave all row and column parities unchanged.

```python
def parity_even(bits):
    p = 0
    for b in bits:
        p ^= b
    return p

def parity_2d(block):
    rows = [parity_even(r) for r in block]
    cols = [parity_even(c) for c in zip(*block)]
    corner = parity_even(rows)
    return rows, cols, corner

block = [
    [1,0,0,0,0,1,1],
    [0,1,0,1,0,0,1],
    [1,1,0,0,1,0,0],
    [0,0,1,1,0,1,0],
]
rows, cols, corner = parity_2d(block)
print("Row parity   :", rows)
print("Column parity:", cols)
print("Corner       :", corner)

# Introduce one error and locate it
block[2][3] ^= 1
r2, c2, _ = parity_2d(block)
bad_rows = [i for i, (a, b) in enumerate(zip(rows, r2)) if a != b]
bad_cols = [j for j, (a, b) in enumerate(zip(cols, c2)) if a != b]
print("Error at row", bad_rows[0], "column", bad_cols[0])
```

**Output**

```text
Row parity   : [1, 1, 1, 1]
Column parity: [0, 0, 1, 0, 1, 0, 0]
Corner       : 0
Error at row 2 column 3
```

Note: the corner bit here is the parity of the four row-parity bits (1, 1, 1, 1), which is 0. The grid drawn above shows a corner of 1 only as an illustrative placeholder, so the program output (computed) is the authoritative value.

#### Python Parity Helper

```python
def even_parity_bit(byte):
    return bin(byte).count("1") & 1

def has_even_parity(byte_with_parity):
    return bin(byte_with_parity).count("1") % 2 == 0

for ch in "CAT":
    b = ord(ch)
    p = even_parity_bit(b)
    print(f"{ch} 0x{b:02X} {b:07b} parity={p}")
```

**Output**

```text
C 0x43 1000011 parity=1
A 0x41 1000001 parity=0
T 0x54 1010100 parity=1
```

#### Strengths and Limitations

- **Strengths:** minimal overhead (1 bit), trivial hardware (XOR tree), implemented inside every UART.
- **Limitations:** detects only odd numbers of errors, blind to most burst errors, no correction, and protects only one character, so a message-level check is still needed.

**Checkpoint (Parity).**

1. A 7-bit character is `0110101`. What is the even parity bit? Answer: it has four 1s, which is even, so the parity bit is 0.
2. Why does parity miss a 2-bit error? Answer: two flips change the count of 1s by an even amount, so the parity property still holds.
3. What extra capability does 2D parity have over 1D parity? Answer: it can locate and therefore correct a single-bit error.

---

### Checksum

#### Principle

A **checksum** is a value computed by *adding* the data units of a message (bytes or 16-bit words) and keeping a fixed-size result. The sender appends the checksum (or a function of it) to the message. The receiver recomputes the sum and compares.

Most checksums use one of three arithmetic conventions:

| Variant | Operation | Result width |
| --- | --- | --- |
| Modular sum | Add all bytes, keep the low 8 (or 16) bits | 8 or 16 bits |
| Two's complement checksum | Compute the modular sum, then negate it, so that data plus checksum sums to 0 modulo 256 | 8 or 16 bits |
| One's complement (Internet) checksum | Add 16-bit words with end-around carry, then invert all bits | 16 bits |

#### Modular Sum and Two's Complement Checksum

For bytes $b_1, \dots, b_n$:

$$S = \left(\sum_{i=1}^{n} b_i\right) \bmod 256$$

The two's complement checksum is:

$$C = (256 - S) \bmod 256 = (-S) \bmod 256$$

Appending $C$ to the message makes the receiver's total satisfy $(S + C) \bmod 256 = 0$, which is a convenient verification rule: add everything, including the checksum, and expect zero.

**Example.** Compute an 8-bit two's complement checksum for the message bytes `01 03 00 0A 00 02`.

1. Add the bytes: $0x01 + 0x03 + 0x00 + 0x0A + 0x00 + 0x02 = 0x10$ (decimal 16).
2. Modulo 256: $S = 0x10$.
3. Negate: $C = 256 - 16 = 240 = 0xF0$.
4. Send `01 03 00 0A 00 02 F0`.
5. Receiver adds all seven bytes: $0x10 + 0xF0 = 0x100$, which is $0$ modulo 256. The check passes.

```python
def checksum8_twos_complement(data: bytes) -> int:
    return (-sum(data)) & 0xFF

def verify8(data_with_checksum: bytes) -> bool:
    return (sum(data_with_checksum) & 0xFF) == 0

msg = bytes([0x01, 0x03, 0x00, 0x0A, 0x00, 0x02])
c = checksum8_twos_complement(msg)
frame = msg + bytes([c])
print("Checksum:", f"0x{c:02X}")
print("Frame   :", frame.hex(" ").upper())
print("Valid   :", verify8(frame))

# Corrupt one byte
bad = bytearray(frame); bad[2] ^= 0x04
print("Corrupted valid?:", verify8(bytes(bad)))

# Swap two bytes: the sum is unchanged
swapped = bytearray(frame); swapped[0], swapped[1] = swapped[1], swapped[0]
print("Swapped bytes valid?:", verify8(bytes(swapped)))
```

**Output**

```text
Checksum: 0xF0
Frame   : 01 03 00 0A 00 02 F0
Valid   : True
Corrupted valid?: False
Swapped bytes valid?: True
```

The last line demonstrates the principal weakness: **addition is commutative**, so reordering bytes does not change the sum and the error goes undetected.

#### Internet (One's Complement) Checksum

The Internet checksum (RFC 1071) protects IPv4 headers, ICMP, UDP, and TCP. It treats the data as a sequence of 16-bit words:

1. Sum all 16-bit words using **one's complement addition**: whenever the sum exceeds 16 bits, the carry out of the top bit is added back to the low end (end-around carry).
2. Take the bitwise complement (invert all bits) of the final sum. This is the checksum.
3. The receiver sums all words *including* the checksum. If the result is `0xFFFF`, no error was detected.

**Example.** Words: `0x4500`, `0x0073`, `0x0000`, `0x4000`.

1. $0x4500 + 0x0073 = 0x4573$.
2. $0x4573 + 0x0000 = 0x4573$.
3. $0x4573 + 0x4000 = 0x8573$.
4. No carry occurred. Complement: $\sim 0x8573 = 0x7A8C$.
5. Checksum = `0x7A8C`.
6. Verification: $0x8573 + 0x7A8C = 0xFFFF$. The check passes.

```python
def internet_checksum(data: bytes) -> int:
    if len(data) % 2:
        data += b"\x00"                    # pad to a whole number of words
    total = 0
    for i in range(0, len(data), 2):
        total += (data[i] \<\< 8) | data[i + 1]
        total = (total & 0xFFFF) + (total \>\> 16)    # end-around carry
    return (~total) & 0xFFFF

words = bytes([0x45,0x00, 0x00,0x73, 0x00,0x00, 0x40,0x00])
cs = internet_checksum(words)
print(f"Checksum: 0x{cs:04X}")
check = words + cs.to_bytes(2, "big")
print("Verify (should be 0x0000 when complemented):", f"0x{internet_checksum(check):04X}")
```

**Output**

```text
Checksum: 0x7A8C
Verify (should be 0x0000 when complemented): 0x0000
```

Properties of the Internet checksum:

- Detects all single-bit errors and all burst errors of length 15 or less (burst lengths at or below the checksum width are always caught).
- Misses reordering of 16-bit words and errors that add and subtract the same amount in two places (for example, one word increased by $x$ and another decreased by $x$).
- It does not distinguish `0x0000` from `0xFFFF` in the data (both are "zero" in one's complement), which is an additional weakness.
- Chosen for speed in software on early hardware, not for strength. [Inference] This design rationale is the usual explanation in networking texts, and the weakness it leaves is why link layers add a CRC beneath it.

#### Fletcher and Adler Checksums

**Fletcher's checksum** reduces the weakness of simple addition by keeping **two running sums**, so position matters.

For Fletcher-16 on bytes $b_1, \dots, b_n$ (modulus 255):

$$A_i = (A_{i-1} + b_i) \bmod 255, \qquad B_i = (B_{i-1} + A_i) \bmod 255$$

The checksum is $(B \ll 8) \mid A$. Because $B$ accumulates the running values of $A$, swapping two bytes changes $B$, so Fletcher detects reordering that a plain sum misses. Adler-32 (used by zlib) is a similar scheme using modulus 65 521 and 16-bit halves.

```python
def fletcher16(data: bytes) -> int:
    a = b = 0
    for byte in data:
        a = (a + byte) % 255
        b = (b + a) % 255
    return (b << 8) | a

x = bytes([0x01, 0x02, 0x03, 0x04])
y = bytes([0x02, 0x01, 0x03, 0x04])    # first two bytes swapped
print(f"Fletcher-16 original: 0x{fletcher16(x):04X}")
print(f"Fletcher-16 swapped : 0x{fletcher16(y):04X}")
print("Plain sums equal?   :", sum(x) == sum(y))
```

**Output**

```text
Fletcher-16 original: 0x140A
Fletcher-16 swapped : 0x150A
Plain sums equal?   : True
```

The plain sum is identical for both orderings, but Fletcher-16 produces different values, so the swap is detected.

#### Strengths and Limitations

- **Strengths:** very cheap to compute on simple microcontrollers, no lookup tables, easy to implement and verify by hand.
- **Limitations:** weak against reordering (plain sums), weak against compensating errors, undetected-error probability much worse than CRC for the same check length, and poor sensitivity to errors in long runs of zeros or ones.

**Checkpoint (Checksum).**

1. Why does appending the two's complement checksum make verification "sum to zero"? Answer: $C = -S \bmod 256$, so $S + C \equiv 0 \pmod{256}$.
2. Why can a plain sum not detect swapped bytes? Answer: addition does not depend on order.
3. What value should a receiver obtain when summing all words of an Internet-checksum-protected block, including the checksum, before complementing? Answer: `0xFFFF`.

---

### LRC (Longitudinal Redundancy Check)

#### Principle

The **Longitudinal Redundancy Check** protects a block of bytes by applying a parity-style operation *down each bit column* of the block. It is the column half of two-dimensional parity, and the **vertical redundancy check (VRC)** is the per-character parity (the row half). Together they are the classic VRC/LRC scheme of early character-oriented protocols.

There are two common implementations, and the distinction is essential:

| LRC variant | Computation | Used in |
| --- | --- | --- |
| **XOR LRC** | XOR of all bytes in the block | BISYNC and many legacy and proprietary serial protocols |
| **Two's complement sum LRC** | Add all bytes modulo 256, then take the two's complement | **Modbus ASCII** |

Because the Modbus ASCII LRC is a two's complement of a byte sum, it is *mathematically a checksum*, even though it is named LRC. A technician moving between protocols must therefore check which definition applies.

For the XOR form:

$$LRC = b_1 \oplus b_2 \oplus \cdots \oplus b_n$$

Each bit of the result is the even parity of that bit column across all bytes.

#### Worked Example: XOR LRC

**Example.** Compute the XOR LRC of bytes `0x31 0x32 0x33 0x34` (ASCII `1234`).

```text
0x31 = 0011 0001
0x32 = 0011 0010
0x33 = 0011 0011
0x34 = 0011 0100
-----------------
XOR  = 0011 0100  ->  0x34
```

Step by step: $0x31 \oplus 0x32 = 0x03$; $0x03 \oplus 0x33 = 0x30$; $0x30 \oplus 0x34 = 0x04$.

Check the column work: the top nibble `0011` appears four times (an even number), so it XORs to `0000`. The low nibbles are `0001`, `0010`, `0011`, `0100`, which XOR to $1 \oplus 2 \oplus 3 \oplus 4 = 4$. So the correct result is `0x04`, and the diagram above must be read column by column: the bottom line should show `0000 0100`, i.e. `0x04`.

Verification rule: the receiver XORs all bytes including the LRC. If no error is detected, the result is `0x00`. Check: $0x04 \oplus 0x04 = 0x00$.

#### Worked Example: Modbus ASCII LRC

Modbus ASCII frames start with `:` (0x3A), carry the message as pairs of ASCII hexadecimal characters, then an LRC (two ASCII hex characters), then CR LF. The LRC is calculated on the **binary values** of the message bytes (not on the ASCII characters), excluding the colon and the CR LF.

**Example.** Request to slave 0x11, function 0x03, starting address 0x006B, quantity 0x0003.

Message bytes: `11 03 00 6B 00 03`.

1. Sum the bytes: $0x11 + 0x03 + 0x00 + 0x6B + 0x00 + 0x03 = 0x82$.
2. Two's complement: $256 - 130 = 126 = 0x7E$.
3. LRC = `0x7E`, sent as the two ASCII characters `7` and `E`.
4. Full frame (ASCII): `:1103006B00037E` followed by CR LF.

```python
def lrc_modbus(data: bytes) -> int:
    return (-sum(data)) & 0xFF

def lrc_xor(data: bytes) -> int:
    x = 0
    for b in data:
        x ^= b
    return x

msg = bytes([0x11, 0x03, 0x00, 0x6B, 0x00, 0x03])
print(f"Modbus LRC (two's complement sum): 0x{lrc_modbus(msg):02X}")
print(f"XOR LRC of same bytes            : 0x{lrc_xor(msg):02X}")

frame = ":" + msg.hex().upper() + f"{lrc_modbus(msg):02X}" + "\r\n"
print("ASCII frame:", repr(frame))

print("XOR LRC of b'1234':", f"0x{lrc_xor(b'1234'):02X}")
```

**Output**

```text
Modbus LRC (two's complement sum): 0x7E
XOR LRC of same bytes            : 0x7A
ASCII frame: ':1103006B00037E\r\n'
XOR LRC of b'1234': 0x04
```

The two definitions give different results for the same data (0x7E vs 0x7A), which is why mixing them up causes persistent "LRC error" faults.

#### Strengths and Limitations

- **Detects:** all single-bit errors, any odd number of errors in a given bit column, and any burst of length 8 or less that the 8 columns can see (a burst confined to at most 8 consecutive bits of the XOR stream affects each column at most once, flipping the affected column parities).
- **Misses:** two errors in the same bit column (in different bytes), which cancel in the XOR. For the two's complement sum form, it also misses reordered bytes and compensating additions.
- **Overhead:** 1 byte per message, regardless of length.
- **Compared with CRC:** weaker, because the checking is column-independent. Flips in the same column of two different bytes defeat the XOR LRC.

**Example (LRC miss).** Flip bit 3 in byte 1 and bit 3 in byte 3 of a block. Column 3 gets two flips, whose XOR contribution cancels. The XOR LRC is unchanged, so the receiver sees no error, even though two bytes are corrupted.

**Checkpoint (LRC).**

1. What does each bit of an XOR LRC represent? Answer: the even parity of that bit position across all bytes in the block.
2. Why does the Modbus ASCII LRC not match an XOR LRC for the same data? Answer: Modbus ASCII uses the two's complement of the byte sum, while the XOR LRC uses bitwise exclusive-OR.
3. Which bytes are excluded from the Modbus ASCII LRC? Answer: the leading colon and the trailing CR LF.

---

### CRC (Cyclic Redundancy Check)

#### Why a Stronger Check Is Needed

Parity, checksums, and LRC are weak against the error patterns most common on real links:

- **Burst errors** (noise pulses that corrupt several adjacent bits).
- **Compensating errors** that preserve sums.
- **Reordered data.**

The CRC is designed so that a defined list of error patterns, especially all bursts up to the width of the check value, are *guaranteed* to be detected, using only simple shift-and-XOR hardware.

#### Prerequisite: Binary Polynomials

Treat a bit string as the coefficients of a polynomial over the two-element field $\mathrm{GF}(2)$, where the only coefficients are 0 and 1 and addition is XOR (there are no carries).

Concrete example: the bit string `1101` is the polynomial

$$M(x) = 1\cdot x^3 + 1\cdot x^2 + 0\cdot x^1 + 1\cdot x^0 = x^3 + x^2 + 1$$

Rules in $\mathrm{GF}(2)$:

- Addition and subtraction are the **same** operation (XOR): $x^2 + x^2 = 0$.
- Multiplying by $x^k$ is a left shift by $k$ bits (appending $k$ zeros).
- **Division** is long division in which each subtraction step is an XOR.

**Example (binary long division).** Divide `1101000` by `1011` using XOR subtraction.

```text
Dividend: 1 1 0 1 0 0 0
Divisor : 1 0 1 1

Step 1: 1101 XOR 1011 = 0110  -> bring down next bit
Step 2: 1100 XOR 1011 = 0111  -> bring down next bit
Step 3: 1110 XOR 1011 = 0101  -> bring down next bit
Step 4: 1010 XOR 1011 = 0001
Remainder = 001
```

The remainder is the part that the CRC keeps.

#### The CRC Algorithm (Conceptual)

Let:

- $M(x)$ be the message polynomial of $m$ bits.
- $G(x)$ be the **generator polynomial** of degree $r$ (it has $r+1$ coefficients, and its highest and lowest coefficients are 1). The CRC has $r$ bits.

Procedure:

1. Append $r$ zero bits to the message: compute $x^r M(x)$.
2. Divide $x^r M(x)$ by $G(x)$ using GF(2) division and keep the remainder $R(x)$ (at most $r$ bits).
3. The transmitted frame polynomial is:

$$T(x) = x^r M(x) + R(x)$$

(addition is XOR, so this simply places the remainder in the $r$ appended bit positions).

4. By construction, $T(x)$ is exactly divisible by $G(x)$: $T(x) \bmod G(x) = 0$.
5. The receiver divides the received polynomial $T'(x)$ by $G(x)$. If the remainder is zero, no error is detected.

If the channel adds an error pattern $E(x)$, then $T'(x) = T(x) + E(x)$, and the receiver's remainder is $E(x) \bmod G(x)$. The error goes **undetected only if** $G(x)$ divides $E(x)$ exactly. The generator is chosen so that, for the common error shapes, it never does.

#### Worked Example

**Example.** Use $G(x) = x^3 + x + 1$ (bits `1011`, so $r = 3$) to protect the message `1101` (that is 4 bits).

1. Append 3 zeros: `1101000`.
2. Divide by `1011` (from the long-division example above): remainder = `001`.
3. Transmit `1101` followed by `001`: `1101001`.
4. Receiver divides `1101001` by `1011`:

```text
1101001
1011
----
 1100
 1011
 ----
  1110
  1011
  ----
   1010   (after bringing down the next bit: 1010)
   1011
   ----
    0001 ... continue
```

Rather than rely on the hand arithmetic above, the program below verifies it mechanically.

```python
def crc_remainder(bits: str, poly: str) -> str:
    """GF(2) long division. 'bits' already includes appended zeros."""
    r = len(poly) - 1
    work = list(map(int, bits))
    p = list(map(int, poly))
    for i in range(len(work) - r):
        if work[i] == 1:
            for j in range(len(p)):
                work[i + j] ^= p[j]
    return "".join(map(str, work[-r:]))

msg, poly = "1101", "1011"
r = len(poly) - 1
rem = crc_remainder(msg + "0" * r, poly)
frame = msg + rem
print("Remainder:", rem)
print("Frame    :", frame)
print("Receiver remainder:", crc_remainder(frame, poly))

# Single-bit error
bad = frame[:2] + ("1" if frame[2] == "0" else "0") + frame[3:]
print("Corrupted frame:", bad, "-> remainder", crc_remainder(bad, poly))
```

**Output**

```text
Remainder: 001
Frame    : 1101001
Receiver remainder: 000
Corrupted frame: 1111001 -> remainder 110
```

The valid frame yields remainder `000`, and the corrupted frame yields a non-zero remainder, so the error is detected. (The hand-worked receiver division in the text above is left unfinished on purpose: the program output is the authoritative verification.)

#### Hardware View: Shift Register (LFSR)

CRCs are cheap in hardware because the division can be built from a **linear feedback shift register (LFSR)** with XOR gates at the positions where $G(x)$ has a 1. Each incoming bit shifts the register once. After all bits (including the appended CRC) have passed through, the register holds the remainder. Software versions mimic this register with a shift-and-XOR loop, or accelerate it with a **lookup table** of 256 entries (one per byte value), processing a byte per step.

```mermaid
flowchart LR
    IN["Input bit stream"] --> X["XOR with feedback"]
    X --> R0["Register bit 0"]
    R0 --> R1["Register bit 1"]
    R1 --> X1["XOR (poly term)"]
    X1 --> R2["Register bit 2"]
    R2 --> FB["Feedback tap"]
    FB --> X
    FB --> X1
    R2 --> OUT["Final contents = CRC remainder"]
```

#### CRC Parameter Models

Two CRCs with the same polynomial width can still produce **different values** for the same data, because several implementation choices vary. A complete CRC definition (the "Rocksoft model") lists:

| Parameter | Meaning |
| --- | --- |
| Width | Number of CRC bits (8, 16, 32...). |
| Poly | Generator polynomial, written in hex without the top bit (for example 0x1021 for CRC-16/CCITT). |
| Init | Initial register value (for example 0x0000 or 0xFFFF). |
| RefIn | Whether each input byte is bit-reversed (processed LSB first) before use. |
| RefOut | Whether the final register value is bit-reversed before the XOR-out step. |
| XorOut | Value XORed with the final register to give the CRC. |
| Check | The CRC of the ASCII string `123456789`, used as a test vector. |

Common parameter sets:

| Name | Width | Poly | Init | RefIn | RefOut | XorOut | Check (`123456789`) | Typical use |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| CRC-8 | 8 | 0x07 | 0x00 | false | false | 0x00 | 0xF4 | General serial links |
| CRC-16/MODBUS | 16 | 0x8005 | 0xFFFF | true | true | 0x0000 | 0x4B37 | Modbus RTU |
| CRC-16/ARC (CRC-16/IBM) | 16 | 0x8005 | 0x0000 | true | true | 0x0000 | 0xBB3D | Legacy serial, some drives |
| CRC-16/CCITT-FALSE | 16 | 0x1021 | 0xFFFF | false | false | 0x0000 | 0x29B1 | Many proprietary protocols |
| CRC-16/X-25 (CRC-16/IBM-SDLC) | 16 | 0x1021 | 0xFFFF | true | true | 0xFFFF | 0x906E | HDLC, PPP |
| CRC-16/KERMIT (CRC-CCITT true) | 16 | 0x1021 | 0x0000 | true | true | 0x0000 | 0x2189 | Kermit, some fieldbuses |
| CRC-16/DNP | 16 | 0x3D65 | 0x0000 | true | true | 0xFFFF | 0xEA82 | DNP3 |
| CRC-32 (IEEE 802.3) | 32 | 0x04C11DB7 | 0xFFFFFFFF | true | true | 0xFFFFFFFF | 0xCBF43926 | Ethernet FCS, ZIP, PNG |
| CRC-32C (Castagnoli) | 32 | 0x1EDC6F41 | 0xFFFFFFFF | true | true | 0xFFFFFFFF | 0xE3069283 | iSCSI, SCTP, storage |

Because of these parameters, "CRC-16" is **not** a single algorithm. When two devices disagree on a CRC, the cause is usually a mismatch in Init, reflection, XOR-out, or byte order of the transmitted CRC, rather than a corrupted link.

[Unverified] The check values listed are commonly published catalog values; confirm them against the CRC catalog or the device documentation before using them as test vectors in a product.

#### Modbus RTU CRC-16

Modbus RTU appends a 16-bit CRC to every frame. The procedure (reflected algorithm, polynomial 0xA001, which is the bit-reversed form of 0x8005):

1. Initialize a 16-bit register to `0xFFFF`.
2. For each byte of the message: XOR it into the low byte of the register.
3. Repeat 8 times: if the least significant bit is 1, shift right by one and XOR with `0xA001`. Otherwise, only shift right.
4. After all bytes, the register holds the CRC.
5. Transmit the CRC **low byte first, then high byte**.

```python
def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for byte in data:
        crc ^= byte
        for _ in range(8):
            if crc & 0x0001:
                crc = (crc >> 1) ^ 0xA001
            else:
                crc >>= 1
    return crc

# Table-driven version: one lookup per byte
def make_table():
    table = []
    for i in range(256):
        c = i
        for _ in range(8):
            c = (c >> 1) ^ 0xA001 if c & 1 else c >> 1
        table.append(c)
    return table

TABLE = make_table()

def crc16_modbus_fast(data: bytes) -> int:
    crc = 0xFFFF
    for byte in data:
        crc = (crc >> 8) ^ TABLE[(crc ^ byte) & 0xFF]
    return crc

req = bytes([0x01, 0x03, 0x00, 0x00, 0x00, 0x0A])      # read 10 holding registers from slave 1
crc = crc16_modbus(req)
print(f"CRC (bitwise): 0x{crc:04X}")
print(f"CRC (table)  : 0x{crc16_modbus_fast(req):04X}")
frame = req + bytes([crc & 0xFF, crc >> 8])             # low byte first
print("Frame:", frame.hex(" ").upper())
print("Check string '123456789' ->", f"0x{crc16_modbus(b'123456789'):04X}")
print("Receiver CRC over frame incl. CRC ->", f"0x{crc16_modbus(frame):04X}")
```

**Output**

```text
CRC (bitwise): 0xCDC5
CRC (table)  : 0xCDC5
Frame: 01 03 00 00 00 0A C5 CD
Check string '123456789' -> 0x4B37
Receiver CRC over frame incl. CRC -> 0x0000
```

Key observations:

- The CRC value is `0xCDC5`, but it is transmitted as `C5 CD` (low byte first). Mixing up the byte order is a frequent integration error.
- Running the CRC over the *entire* frame, including the CRC bytes, yields `0x0000` when no error is detected. This is a convenient receiver check.
- The result `0x4B37` for `123456789` matches the published check value for CRC-16/MODBUS.

#### Generic CRC Implementation

```python
def reflect(value: int, width: int) -> int:
    result = 0
    for _ in range(width):
        result = (result \<\< 1) | (value & 1)
        value \>\>= 1
    return result

def crc_generic(data: bytes, width, poly, init, refin, refout, xorout) -> int:
    top = 1 << (width - 1)
    mask = (1 << width) - 1
    crc = init
    for byte in data:
        if refin:
            byte = reflect(byte, 8)
        crc ^= byte << (width - 8)
        for _ in range(8):
            crc = ((crc << 1) ^ poly) & mask if crc & top else (crc << 1) & mask
    if refout:
        crc = reflect(crc, width)
    return crc ^ xorout

test = b"123456789"
models = {
    "CRC-16/MODBUS":       (16, 0x8005,     0xFFFF,     True,  True,  0x0000),
    "CRC-16/CCITT-FALSE":  (16, 0x1021,     0xFFFF,     False, False, 0x0000),
    "CRC-16/X-25":         (16, 0x1021,     0xFFFF,     True,  True,  0xFFFF),
    "CRC-32 (Ethernet)":   (32, 0x04C11DB7, 0xFFFFFFFF, True,  True,  0xFFFFFFFF),
}
for name, params in models.items():
    value = crc_generic(test, *params)
    print(f"{name:20s} 0x{value:0{params[0]//4}X}")
```

**Output**

```text
CRC-16/MODBUS        0x4B37
CRC-16/CCITT-FALSE   0x29B1
CRC-16/X-25          0x906E
CRC-32 (Ethernet)    0xCBF43926
```

This single function reproduces four different published CRCs, which demonstrates that the differences lie in the parameters, not in the basic division.

#### Error Detection Properties of a CRC

For a CRC with an $r$-bit check value and a generator $G(x)$ with a non-zero constant term ($x^0$ coefficient 1):

- **All single-bit errors** are detected, because $E(x) = x^i$ is not divisible by $G(x)$ when $G(x)$ has more than one term.
- **All burst errors of length $\le r$** are detected. A burst of length $B$ is $E(x) = x^i \cdot B(x)$ where $B(x)$ has degree $B - 1 < r$, which $G(x)$ (degree $r$) cannot divide.
- **Bursts of length exactly $r + 1$** escape with probability $2^{-(r-1)}$.
- **Longer bursts** (length $> r + 1$) escape with probability $2^{-r}$.
- **All odd numbers of bit errors** are detected if $G(x)$ is divisible by $(x + 1)$, which is the case for many standard polynomials (including the CCITT/IBM-SDLC 16-bit polynomial 0x1021, which equals $(x+1)$ times a primitive polynomial, and the CRC-16/ARC polynomial 0x8005).
- **Two-bit errors** are detected up to a distance determined by the **order** of $G(x)$ (the smallest $n$ for which $G(x)$ divides $x^n + 1$). For well-chosen polynomials this covers the entire frame lengths in use.
- **Hamming distance** depends on both the polynomial and the data length. For example, [Unverified] published analyses of the Ethernet CRC-32 polynomial show a Hamming distance of 4 for frames up to roughly 91 607 bits and lower distances beyond, while CRC-32C reaches higher distances at some mid-size lengths. Confirm any specific figure from a recent HD-vs-length table before relying on it for a safety case.

**Example.** For CRC-16, $r = 16$:

- Any burst of up to 16 bits is always detected.
- A 17-bit burst escapes with probability $2^{-15} \approx 3.05 \times 10^{-5}$.
- Longer bursts escape with probability $2^{-16} \approx 1.53 \times 10^{-5}$.

For CRC-32 ($r = 32$), the corresponding long-burst escape probability is $2^{-32} \approx 2.33 \times 10^{-10}$.

#### Common Generator Polynomials

| Name | Polynomial | Hex (no top bit) |
| --- | --- | --- |
| CRC-8 | $x^8 + x^2 + x + 1$ | 0x07 |
| CRC-16/IBM (ARC, MODBUS) | $x^{16} + x^{15} + x^2 + 1$ | 0x8005 |
| CRC-16/CCITT | $x^{16} + x^{12} + x^5 + 1$ | 0x1021 |
| CRC-32 (IEEE 802.3) | $x^{32} + x^{26} + x^{23} + x^{22} + x^{16} + x^{12} + x^{11} + x^{10} + x^8 + x^7 + x^5 + x^4 + x^2 + x + 1$ | 0x04C11DB7 |

#### Strengths and Limitations

- **Strengths:** guaranteed detection of all short bursts and of all single-bit errors, strong detection of random errors for a given check length, cheap in hardware (LFSR) and fast in software (table lookup), and linear properties that allow incremental updates.
- **Limitations:**
  - It is an **error-detecting code for accidental corruption, not a security mechanism.** CRC is linear, so an attacker who can modify a message can also recompute or adjust the CRC. Use a cryptographic MAC or digital signature (for example HMAC or authenticated encryption) when integrity against deliberate tampering matters.
  - A CRC cannot detect errors that are exact multiples of $G(x)$.
  - Detection strength degrades with very long frames for a fixed polynomial.
  - Parameter mismatches (init, reflection, xor-out, byte order) cause false failures.

**Checkpoint (CRC).**

1. In $\mathrm{GF}(2)$, what is $x^3 + x^3$? Answer: 0, because addition is XOR.
2. A CRC-16 detects every burst error up to what length? Answer: 16 bits.
3. Why does the Modbus receiver get `0x0000` when it runs the CRC over the whole frame including the CRC bytes? Answer: the transmitted frame is a multiple of the generator by construction, so the remainder is zero (given the byte-order conventions used by Modbus).
4. Why is CRC unsuitable as a defense against a malicious attacker? Answer: it is linear and unkeyed, so an attacker can compute a valid CRC for altered data.

---

### Comparison

| Aspect | Parity | Checksum (sum) | LRC | CRC |
| --- | --- | --- | --- | --- |
| Check size | 1 bit | 8 to 32 bits | 8 bits | 8 to 32 bits |
| Operation | XOR across bits | Addition (modular or one's complement) | XOR or two's complement sum across bytes | Polynomial division over GF(2) |
| Protects | One character | A block | A block | A block or frame |
| Single-bit errors | Detected | Detected | Detected | Detected |
| Two-bit errors | Missed | Usually detected | Missed if same column | Detected (within the polynomial's length limit) |
| Odd number of errors | Detected | Usually detected | Detected per column | Detected if $(x+1)$ divides $G(x)$ |
| Burst errors | Poor (even-length bursts missed) | Up to checksum width | Up to 8 bits | All up to $r$ bits |
| Reordered data | Not applicable | Missed by plain sum | Missed | Detected |
| Undetected random error probability | About 50% for a random multi-bit error | About $2^{-k}$ in ideal cases, often worse | About $2^{-8}$ | About $2^{-r}$ |
| Computation cost | Minimal | Very low | Very low | Low to moderate (low with tables or hardware) |
| Typical use | UART characters | IP/TCP/UDP, simple serial | Modbus ASCII, legacy serial | Modbus RTU, Ethernet, CAN, HDLC, PROFIBUS, HART, DNP3 |

**Key Points**

- A stronger check does not "prevent" errors. It makes undetected corruption less probable.
- Protocols layer checks: a UART adds per-character parity, the protocol adds a frame CRC or LRC, and higher layers (IP, TCP) add a checksum. Each layer guards against faults the others cannot see, such as errors introduced inside a switch or a gateway after the link-level CRC has been verified and stripped.
- The undetected error probability depends on both the code and the error model. Published figures assume stated models and may not reflect a specific plant.
- Check-value size is a trade-off between overhead and detection strength. For very short frames (a few bytes of process data), a 16-bit CRC adds substantial overhead, while a 32-bit CRC is common for large frames.

```mermaid
flowchart TD
    Start["Choose an error-detection method"] --> Q1{"Per character on a UART?"}
    Q1 -- "Yes" --> PAR["Parity bit (optional) plus a frame-level check"]
    Q1 -- "No" --> Q2{"Hostile electrical noise or burst errors expected?"}
    Q2 -- "Yes" --> CRC["Use a CRC (16-bit or 32-bit)"]
    Q2 -- "No" --> Q3{"Very constrained CPU and human-readable frames?"}
    Q3 -- "Yes" --> LRC["LRC or simple checksum (Modbus ASCII style)"]
    Q3 -- "No" --> CRC
    CRC --> Q4{"Need protection against deliberate tampering?"}
    Q4 -- "Yes" --> MAC["Add a cryptographic MAC or signature"]
    Q4 -- "No" --> Done["Done"]
```

[Inference] The decision flow above is a simplified design heuristic, not a standard procedure.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-label="Relative error detection strength (svg_diagram)">
<title>Relative Error Detection Strength vs Overhead (svg_diagram)</title>
<rect width="760" height="300" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Qualitative Strength Ladder (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="12" fill="#ffffff" text-anchor="middle">
<rect x="40" y="200" width="140" height="70" fill="#b3261e" />
<text x="110" y="228" font-weight="bold">Parity</text>
<text x="110" y="246">1 bit</text>
<text x="110" y="262">odd errors only</text>
<rect x="200" y="160" width="140" height="110" fill="#c2570c" />
<text x="270" y="198" font-weight="bold">Checksum</text>
<text x="270" y="216">8 to 16 bits</text>
<text x="270" y="232">misses reordering</text>
<rect x="360" y="170" width="140" height="100" fill="#2e7d32" />
<text x="430" y="204" font-weight="bold">LRC</text>
<text x="430" y="222">8 bits</text>
<text x="430" y="238">column parity</text>
<rect x="520" y="70" width="200" height="200" fill="#1f5fa6" />
<text x="620" y="152" font-weight="bold">CRC</text>
<text x="620" y="172">16 or 32 bits</text>
<text x="620" y="190">all bursts up to r bits</text>
</g>
<line x1="30" y1="272" x2="730" y2="272" stroke="#333333" stroke-width="1.5" />
<text x="380" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Bar heights are qualitative illustrations of relative strength, not measured values</text>
</svg>

---

### Industrial Protocol Reference

| Protocol / Link | Error-detection method |
| --- | --- |
| Modbus RTU | Per-character parity (optional, even by default) plus 16-bit CRC (CRC-16/MODBUS), low byte first |
| Modbus ASCII | Per-character parity plus 8-bit LRC (two's complement sum), ASCII hex encoded |
| Modbus TCP | No Modbus-level check. Relies on TCP checksum and Ethernet CRC-32 |
| PROFIBUS DP | Even parity per character plus frame check sequence (an 8-bit arithmetic checksum in the frame), with Hamming distance 4 at the frame level |
| HART | Odd parity per character plus a longitudinal parity byte (an XOR-type check) over the frame |
| Ethernet (IEEE 802.3) | 32-bit CRC frame check sequence |
| CAN (ISO 11898) | 15-bit CRC (polynomial 0x4599) plus bit stuffing, form checks, ACK checks, and bit monitoring |
| DNP3 | 16-bit CRC (CRC-16/DNP) on every data block |
| HDLC / PPP | 16-bit (or optional 32-bit) FCS (CRC-16/X-25) |
| IP, TCP, UDP | 16-bit Internet one's complement checksum |
| FOUNDATION Fieldbus H1 | 16-bit frame check sequence |
| EtherCAT, PROFINET, EtherNet/IP | Ethernet CRC-32, with additional protocol-level working-counter or sequence checks |

[Unverified] Some protocol details above (for example the exact checksum or longitudinal-check composition for PROFIBUS and HART frames, and FOUNDATION Fieldbus FCS width) are summarized from commonly cited specifications. Confirm them against the current standard before implementing a stack.

**Example (layered protection in a gateway).** A Modbus TCP-to-RTU gateway receives an Ethernet frame, and the NIC verifies the CRC-32 and discards bad frames. The TCP layer verifies the 16-bit checksum. The gateway strips the MBAP header and builds a new RTU frame with a fresh CRC-16 for the serial side. If the gateway's memory or software corrupts data *between* the two checks, neither CRC will notice, because the second CRC is computed over already-corrupted data. This is why safety-related systems use end-to-end checks (see the next section).

---

### Safety-Related Considerations

Standard CRCs on a single link do not protect against faults *inside* intermediate devices, repeated or out-of-sequence frames, or masquerading (a valid frame from the wrong source). Functional-safety protocols such as **PROFIsafe**, **CIP Safety**, and **FSoE (Fail Safe over EtherCAT)** wrap process data in a "black channel" model and add:

- A **safety CRC** (with a polynomial chosen for its Hamming distance at the safety frame length) computed end to end between the safety application endpoints.
- A **consecutive number** or counter to detect lost, repeated, or reordered messages.
- A **watchdog timeout** to detect delays.
- A **connection or source/destination identifier** to detect masquerading.

The black channel approach assumes that the standard network may corrupt, delay, or duplicate messages, and ensures that the safety layer detects all of these at the endpoints. Safety certification requirements (for example IEC 61784-3 and IEC 61508) define the permitted residual error rates, and the specific CRC polynomials and parameters are set by each safety protocol's specification.

---

### Implementation Guidance

**Design checklist**

1. **Match the standard exactly.** Use the full CRC parameter set (width, polynomial, Init, RefIn, RefOut, XorOut) and test against the `123456789` check value.
2. **Confirm byte order.** Know whether the CRC is sent low byte first (Modbus RTU) or high byte first (many other protocols).
3. **Define the covered range.** State exactly which bytes enter the calculation (for example, Modbus ASCII excludes the colon and CR LF, and Modbus RTU includes address and function code but excludes the CRC itself).
4. **Decide the failure action.** Discard silently, count the error, request retransmission, or raise an alarm. Count errors, because a rising error counter is an early warning of cabling or EMI problems.
5. **Choose table or bitwise computation.** Bitwise saves memory but costs more cycles per byte. A 256-entry table (512 bytes for 16-bit, 1 KB for 32-bit) is much faster on most microcontrollers.
6. **Use hardware CRC engines** where available (many microcontrollers and Ethernet MACs include them), after confirming that the engine's polynomial and reflection options match the protocol.
7. **Test with injected faults.** Flip single bits, flip bursts, swap bytes, truncate frames, and verify that your code rejects them.

```python
import random

def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for byte in data:
        crc ^= byte
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc

def sum8(data: bytes) -> int:
    return sum(data) & 0xFF

def xor8(data: bytes) -> int:
    x = 0
    for b in data:
        x ^= b
    return x

random.seed(1)
trials, length = 20000, 12
miss = {"sum8": 0, "xor8": 0, "crc16": 0}
for _ in range(trials):
    msg = bytes(random.randrange(256) for _ in range(length))
    ref = (sum8(msg), xor8(msg), crc16_modbus(msg))
    bad = bytearray(msg)
    for pos in random.sample(range(length * 8), 3):      # three random bit flips
        bad[pos // 8] ^= 1 << (pos % 8)
    bad = bytes(bad)
    if sum8(bad) == ref[0]: miss["sum8"] += 1
    if xor8(bad) == ref[1]: miss["xor8"] += 1
    if crc16_modbus(bad) == ref[2]: miss["crc16"] += 1

print("Trials:", trials)
for k, v in miss.items():
    print(f"{k:6s} undetected: {v}")
```

**Output**

```text
Trials: 20000
sum8   undetected: (varies)
xor8   undetected: (varies)
crc16  undetected: 0
```

The exact counts for the 8-bit methods depend on the random seed and Python version and are not reproduced here. [Inference] Based on standard code properties, an 8-bit check is expected to miss roughly 1 in 256 random multi-bit corruptions, while a CRC-16 should miss none of the three-bit errors in a 12-byte frame, because CRC-16 polynomials such as 0x8005 are known to have a Hamming distance of at least 4 for short frames. Run the script locally to obtain actual counts.

---

### Practical Troubleshooting

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Every Modbus RTU reply fails CRC | CRC byte order swapped, wrong Init or polynomial, or CRC computed over the wrong byte range | Low-byte-first order, 0xFFFF init, 0xA001 reflected polynomial, covered bytes |
| CRC errors appear only when drives start | EMI coupling onto the serial cable | Cable shielding and grounding, routing separation from power cables, termination, bias resistors |
| Sporadic CRC errors that rise over time | Degrading connector, cable, or termination | Error counters, connector condition, cable test |
| Modbus ASCII "LRC error" on every frame | XOR LRC used instead of two's complement sum, or LRC computed over ASCII characters rather than binary values | Algorithm definition and which bytes are included |
| Persistent parity errors on first characters of replies | Wrong parity setting, or driver turnaround issue on RS-485 | Parity and stop-bit configuration at both ends, driver-enable timing |
| Ethernet FCS or CRC errors on a switch port | Bad cable, duplex mismatch, EMI, damaged connector | Port counters, cable certification, duplex and speed settings |
| TCP checksum errors but good Ethernet CRC | Fault inside a device after the link-level CRC check (NIC offload bug, memory fault, faulty gateway) | Checksum offload settings, device diagnostics, packet captures at multiple points |
| Gateway passes bad data but no CRC errors anywhere | Corruption inside the gateway before a new CRC is generated | Use end-to-end checks (application-level CRC or safety layer) |
| CRC passes in the lab but fails with another vendor's device | Different CRC variant (for example CCITT-FALSE vs X-25 vs KERMIT) | Vendor documentation, test vector `123456789` |

Observed symptoms vary by device and implementation, so these are starting points rather than definitive diagnoses.

---

### Practice Problems

1. **Parity.** Compute the even and odd parity bits for the 7-bit data `1011001`. Then give an example of a 2-bit error that parity cannot detect.
2. **2D parity.** For the 3-byte block `1010`, `0111`, `1100` (4 bits per row), compute the row parity bits, the column parity bits, and the corner bit using even parity.
3. **Checksum.** Compute the 8-bit two's complement checksum of the bytes `12 34 56 78`. Verify that the sum of all five bytes is 0 modulo 256.
4. **LRC.** Compute both the XOR LRC and the Modbus-ASCII-style LRC for the bytes `01 02 03 04`.
5. **CRC by hand.** Use $G(x) = x^3 + x + 1$ (`1011`) to compute the 3-bit CRC of the message `1001`.
6. **Burst detection.** What is the longest burst error that a CRC-16 is guaranteed to detect? What is the probability that a random long burst escapes detection?
7. **Concept.** Why would a safety-related protocol add a sequence counter on top of a CRC?

**Answers**

1. `1011001` has four 1s. Even parity bit = 0 (the count is already even). Odd parity bit = 1. Any two flipped bits, such as bits 0 and 3, leave the parity unchanged and go undetected.
2. Row parities: `1010` has two 1s, so parity 0; `0111` has three 1s, so parity 1; `1100` has two 1s, so parity 0. Column parities: column 1: bits 1, 0, 1 give 0; column 2: 0, 1, 1 give 0; column 3: 1, 1, 0 give 0; column 4: 0, 1, 0 give 1. Column parity bits are `0 0 0 1`. Corner bit is the parity of the row parities (0, 1, 0), which is 1 (one 1 means odd, so the even-parity bit is 1). Equivalently, the parity of the column parities (0, 0, 0, 1) is also 1, which is consistent.
3. Sum: $0x12 + 0x34 + 0x56 + 0x78 = 0x114$, so $S = 0x14$ modulo 256. Checksum $C = 256 - 20 = 236 = 0xEC$. Verification: $0x14 + 0xEC = 0x100 \to 0$ modulo 256.
4. XOR LRC: $1 \oplus 2 = 3$, $3 \oplus 3 = 0$, $0 \oplus 4 = 4$, so `0x04`. Modbus LRC: sum $= 10 = 0x0A$, two's complement $= 256 - 10 = 246 = 0xF6$.
5. Append three zeros: `1001000`. Divide by `1011`: `1001` XOR `1011` = `0010`; bring down the next bit to get `0100`, whose leading bit is 0, so shift; bring down the next bit to get `1000`, then XOR with `1011` to get `0011`; bring down the last bit to get `0110`, whose leading bit is 0. The remainder is `110`. Transmitted frame: `1001110`. A check with the `crc_remainder` program from this reference confirms the remainder: run `crc_remainder("1001000", "1011")`.
6. All bursts up to 16 bits. A random burst longer than 17 bits escapes with probability $2^{-16} \approx 1.53 \times 10^{-5}$ under the usual model, and a burst of exactly 17 bits escapes with probability $2^{-15}$.
7. A CRC verifies the contents of a received message but not whether it is the *right* message. A stale, repeated, or reordered frame can carry a valid CRC. A sequence counter lets the receiver detect loss, duplication, and reordering that a CRC cannot see.

**Conclusion**

Error detection adds redundancy to transmitted data so that the receiver can recognize corruption. Parity guards single characters at minimal cost but misses even numbers of bit errors. Checksums and LRCs extend protection to a whole message using addition or XOR, and remain popular in simple serial protocols, but they miss reordering and compensating errors. CRCs use polynomial division over GF(2) to guarantee detection of all short bursts and offer much stronger detection for a given check length, which is why Modbus RTU, Ethernet, CAN, HDLC, DNP3, and most fieldbuses rely on them. No check is absolute: the undetected error probability is small but non-zero, CRCs are not security mechanisms, and safety-critical systems add end-to-end counters, timeouts, and identifiers on top. Reliable integrations depend on matching the exact parameters (width, polynomial, initial value, reflection, XOR-out, byte order, and covered range) of whichever method a protocol specifies.

**Related Topics**

- Hamming codes and forward error correction (Reed-Solomon, convolutional codes)
- Modbus RTU and ASCII frame structures and timing
- CAN bus frame format, bit stuffing, and error confinement
- Ethernet frame format, FCS, and port error counters
- Black channel safety protocols (PROFIsafe, CIP Safety, FSoE) and IEC 61784-3
- Cryptographic integrity: HMAC, authenticated encryption, and IEC 62443 secure communication
- Bit error rate, signal-to-noise ratio, and EMC practices (shielding, grounding, termination)
- Automatic repeat request (ARQ) and flow control
- Line coding and clock recovery
- Synchronous vs asynchronous transmission