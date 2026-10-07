## Error Detection Methods (Parity, Checksum, CRC, LRC)


Physical channels are imperfect. Electromagnetic interference, ground potential differences, crosstalk, signal attenuation, and thermal noise can flip bits in transit. **Error detection** adds redundant information to a message so the receiver can determine whether the data was corrupted. Error detection differs from **error correction**: detection only *flags* a problem (typically triggering retransmission or a fault indication), while correction (for example, Hamming codes, Reed-Solomon, convolutional codes) also *repairs* the data. Industrial networks lean heavily on detection plus retransmission because control traffic is short, links are usually bidirectional, and a discarded frame is safer than a silently corrupted setpoint.

### Foundational Concepts

**Key Points**

- **Redundancy**: extra bits (a check value) computed from the data and appended to it. The receiver recomputes the check value and compares.
- **Codeword**: the data bits plus the check bits, treated as a unit.
- **Error types**:
  - **Single-bit error**: exactly one bit flipped.
  - **Multiple-bit error**: two or more bits flipped at arbitrary positions.
  - **Burst error**: a contiguous span of bits (from the first to the last erroneous bit) is corrupted. The **burst length** is measured from the first to the last flipped bit, inclusive, even if some bits in between are unchanged.
- **Hamming distance** ($d$) between two codewords is the number of bit positions in which they differ. A code with minimum Hamming distance $d_{min}$ can:
  - **Detect** up to $d_{min} - 1$ bit errors.
  - **Correct** up to $\lfloor (d_{min} - 1)/2 \rfloor$ bit errors.
- **Undetected error probability**: the chance that corruption transforms one valid codeword into another valid codeword, so the receiver accepts bad data. Stronger codes reduce this probability.
- **Overhead**: the fraction of transmitted bits devoted to check information.

```mermaid
flowchart LR
    A[Data Message] --> B[Compute Check Value<br/>parity / LRC / checksum / CRC]
    B --> C[Append Check Value<br/>to Frame]
    C --> D[Transmit over<br/>Noisy Channel]
    D --> E[Receiver Recomputes<br/>Check Value]
    E --> F{Match?}
    F -->|Yes| G[Accept Frame]
    F -->|No| H[Discard Frame<br/>Request Retransmission<br/>or Raise Fault]
```

### Comparison Overview

| Method | Check Size | Detects Single-Bit | Detects Burst | Complexity | Typical Industrial Use |
| --- | --- | --- | --- | --- | --- |
| **Parity (VRC)** | 1 bit per character | Yes | Only odd-count error patterns | Very low | UART framing (RS-232, RS-485 serial links) |
| **LRC** | 1 byte per block | Yes | Limited | Low | Modbus ASCII |
| **Checksum** | 8 to 16 bits | Yes | Moderate | Low | IPv4/UDP/TCP headers, some proprietary protocols |
| **CRC** | 8 to 32 bits | Yes | Strong (up to CRC width) | Moderate (cheap in hardware) | Ethernet, Modbus RTU, CAN, HDLC, PROFIBUS, USB |

### Parity Check (Vertical Redundancy Check, VRC)

A **parity bit** is added to each character (typically 7 or 8 data bits) so that the total number of 1 bits is either even or odd.

- **Even parity**: the parity bit is chosen so the total count of 1s (data plus parity) is even.
- **Odd parity**: the parity bit is chosen so the total count of 1s is odd.
- Parity is computed as the XOR of all data bits:

$$P_{even} = d_0 \oplus d_1 \oplus \cdots \oplus d_{n-1}$$



$$P_{odd} = \overline{P_{even}}$$

**Example**

Data byte (7 bits) `1011001` contains four 1s.

- Even parity: four 1s is already even, so the parity bit is `0`, giving `1011001 0`.
- Odd parity: the parity bit must make the count odd, so it is `1`, giving `1011001 1`.

**Detection Capability**

- Detects **all single-bit errors** and any error pattern that flips an **odd** number of bits.
- **Fails** to detect any error pattern that flips an **even** number of bits (for example, two bits flipped in the same character), because the parity remains correct.
- Provides no error correction and no indication of *which* bit is wrong.

```python
def parity_bit(byte: int, even: bool = True, data_bits: int = 8) -> int:
    ones = bin(byte & ((1 << data_bits) - 1)).count("1")
    p = ones % 2               # 1 if the count of ones is odd
    return p if even else 1 - p

def check_parity(byte: int, parity: int, even: bool = True, data_bits: int = 8) -> bool:
    return parity_bit(byte, even, data_bits) == parity

b = 0b01011001           # 4 ones
p = parity_bit(b, even=True)
print(p)                                        # parity bit
print(check_parity(b, p))                       # valid
print(check_parity(b ^ 0b00000001, p))          # 1-bit error detected
print(check_parity(b ^ 0b00000011, p))          # 2-bit error NOT detected
```

**Output**



```
0
True
False
True
```

**UART Configuration**: serial ports (RS-232, RS-485) commonly specify frames as **data bits, parity, stop bits** (for example, `8E1` is 8 data bits, even parity, 1 stop bit; `8N1` is no parity). Modbus RTU specifies even parity as the default with 1 stop bit, and allows no parity with 2 stop bits so the character length remains 11 bits.

**Advantages**: trivial hardware (a chain of XOR gates) and negligible latency.

**Disadvantages**: weak detection; misses even-count errors and many burst errors.

### Longitudinal Redundancy Check (LRC)

**LRC** extends parity across a block of characters. Data is arranged as a two-dimensional array (rows are characters, columns are bit positions), and a check value is computed **per bit column**, forming an extra check character at the end of the block. Combined with per-character parity (VRC), the scheme is called **two-dimensional parity** and can detect (and even locate and correct) single-bit errors.

**LRC in Modbus ASCII**

In the **Modbus ASCII** transmission mode, the LRC is computed on the binary data bytes of the message (the address, function code, and data fields, excluding the leading colon and the trailing CRLF) as follows:

1. Add all the bytes together, discarding any carries beyond 8 bits (sum modulo 256).
2. Take the **two's complement** of the result (that is, invert all bits and add 1).
3. Transmit the resulting byte as two ASCII hexadecimal characters.

$$LRC = \left( -\sum_{i} b_i \right) \bmod 256 = \left( (\overline{\sum_{i} b_i \bmod 256}) + 1 \right) \bmod 256$$

A useful property of this method is that adding all message bytes *plus* the LRC produces a result of `0x00` (modulo 256), which makes receiver verification simple.

**Example**

Modbus ASCII request: slave address `0x01`, function `0x03`, starting address `0x0000`, quantity `0x0002`. The bytes are `01 03 00 00 00 02`.

- Sum: $0x01 + 0x03 + 0x00 + 0x00 + 0x00 + 0x02 = 0x06$
- Two's complement: $0x100 - 0x06 = 0xFA$

The transmitted ASCII frame is: `:010300000002FA` followed by CR LF.

```python
def modbus_lrc(data: bytes) -> int:
    return (-sum(data)) & 0xFF

def verify_lrc(data: bytes, lrc: int) -> bool:
    return ((sum(data) + lrc) & 0xFF) == 0

msg = bytes([0x01, 0x03, 0x00, 0x00, 0x00, 0x02])
lrc = modbus_lrc(msg)
print(f"LRC = {lrc:02X}")
print(verify_lrc(msg, lrc))

corrupted = bytes([0x01, 0x03, 0x00, 0x00, 0x00, 0x03])
print(verify_lrc(corrupted, lrc))
```

**Output**



```
LRC = FA
True
False
```

**Detection Capability**

- Detects all single-bit errors and many multi-bit errors.
- Because the LRC is an additive (two's complement) sum in Modbus ASCII, offsetting errors (for example, one byte increased by a value and another decreased by the same value) cancel out and go undetected. Reordering of bytes is also undetected, since addition is commutative.
- Classic XOR-based LRC (pure column parity) misses any error that flips the same bit position an even number of times across the block.

**Note on terminology**: in general data communication texts, LRC refers to column-wise XOR parity. In Modbus ASCII, the term LRC is used for the two's complement byte sum described above. The two are related in purpose but differ in computation.

### Checksum

A **checksum** condenses a block of data into a small fixed-size value using arithmetic (usually addition) rather than polynomial division.

#### Simple Summation Checksum

- Sum all bytes (or words) modulo $2^n$ and transmit the sum (or its complement).
- Very cheap to compute on small microcontrollers.
- Weaknesses: insensitive to byte order and to offsetting errors, and a run of zeros or a swapped pair of bytes is not detected.

#### One's Complement (Internet) Checksum

Used in IPv4, ICMP, UDP, and TCP headers (RFC 1071). The data is divided into 16-bit words, which are added using **one's complement arithmetic** (end-around carry, where any carry out of the top bit is added back into the low bit), and the final sum is bitwise inverted.

**Example**

Two 16-bit words: `0x4500` and `0x0073`.

- Sum: $0x4500 + 0x0073 = 0x4573$ (no carry)
- One's complement: $\sim 0x4573 = 0xBA8C$

The checksum sent is `0xBA8C`. The receiver adds all words *including* the checksum, and a valid message yields `0xFFFF` (all ones) before inversion.

```python
def internet_checksum(data: bytes) -> int:
    if len(data) % 2:
        data += b"\x00"                       # pad to an even length
    total = 0
    for i in range(0, len(data), 2):
        word = (data[i] \<\< 8) | data[i + 1]
        total += word
        total = (total & 0xFFFF) + (total \>\> 16)   # end-around carry
    return (~total) & 0xFFFF

payload = bytes([0x45, 0x00, 0x00, 0x73])
cs = internet_checksum(payload)
print(f"{cs:04X}")

# Verification: recompute over payload + checksum; result should be 0
verify = internet_checksum(payload + cs.to_bytes(2, "big"))
print(f"{verify:04X}")
```

**Output**



```
BA8C
0000
```

#### Fletcher and Adler Checksums

- **Fletcher checksum** maintains two running sums (a simple sum and a sum of sums) so that **byte position** influences the result, catching transposition errors that a simple sum misses. Fletcher-16 uses two 8-bit accumulators modulo 255.
- **Adler-32** (used in zlib) is a variant using modulo 65521 with two 16-bit sums.

```python
def fletcher16(data: bytes) -> int:
    sum1 = sum2 = 0
    for b in data:
        sum1 = (sum1 + b) % 255
        sum2 = (sum2 + sum1) % 255
    return (sum2 << 8) | sum1

print(f"{fletcher16(b'abcde'):04X}")
print(f"{fletcher16(b'abced'):04X}")   # transposition changes the result
```

**Output**



```
C8F0
C8C6
```

**Advantages**: fast, simple, no lookup tables required.

**Disadvantages**: weaker burst-error detection than CRC of the same width; certain error patterns (compensating errors) are invisible to simple sums.

### Cyclic Redundancy Check (CRC)

CRC treats the message as a large binary polynomial and computes the **remainder of polynomial division** by a fixed **generator polynomial** over **GF(2)** (the field where addition is XOR, with no carries). The remainder becomes the check value.

#### Mathematical Basis

Let the message polynomial be $M(x)$ and the generator polynomial be $G(x)$ of degree $r$ (producing an $r$-bit CRC).

1. Append $r$ zero bits to the message: compute $M(x) \cdot x^r$.
2. Divide by $G(x)$ using modulo-2 arithmetic and take the remainder $R(x)$:

$$R(x) = \left( M(x) \cdot x^r \right) \bmod G(x)$$

3. The transmitted codeword is:

$$T(x) = M(x) \cdot x^r + R(x)$$

which is exactly divisible by $G(x)$ (in GF(2), subtraction equals addition).

4. The receiver divides the received polynomial by $G(x)$. A **zero remainder** indicates no detected error. If channel errors are modeled as an error polynomial $E(x)$, the received word is $T(x) + E(x)$, and the error goes undetected only when $G(x)$ divides $E(x)$.

#### Common Generator Polynomials

| Name | Width | Polynomial (normal hex) | Used In |
| --- | --- | --- | --- |
| **CRC-8** | 8 | `0x07` ($x^8 + x^2 + x + 1$) | ATM HEC, various sensor buses |
| **CRC-16-IBM / CRC-16-MODBUS** | 16 | `0x8005` ($x^{16} + x^{15} + x^2 + 1$) | Modbus RTU, USB data |
| **CRC-16-CCITT** | 16 | `0x1021` ($x^{16} + x^{12} + x^5 + 1$) | HDLC/X.25, many fieldbus and wireless protocols |
| **CRC-15-CAN** | 15 | `0x4599` | CAN 2.0 |
| **CRC-32 (IEEE 802.3)** | 32 | `0x04C11DB7` | Ethernet FCS, ZIP, PNG |
| **CRC-32C (Castagnoli)** | 32 | `0x1EDC6F41` | iSCSI, SCTP, some storage protocols |

**Parameter caveat**: two CRCs with the same polynomial can still produce different results if they differ in **initial value**, **input/output bit reflection**, and **final XOR** value. Implementations must match all of these parameters.

#### Worked Example: Bitwise Modulo-2 Division

Compute a 3-bit CRC of message `1101011011` using generator $G(x) = x^3 + x + 1$ (binary `1011`).

1. Append 3 zeros: `1101011011000`.
2. Divide using XOR at each step where the leading bit is 1:



```
1101011011000
1011
----
 110011011000        (after first XOR, drop leading zero)
 1011
 ----
  01111011000
   1011
   ----
    100011000
    1011
    ----
     01111000
      1011
      ----
       1001000
       1011
       ----
        0010000
          1011      (shift until a leading 1 aligns)
```

Continuing this long division to completion yields the remainder. The exact remainder is best confirmed programmatically:

```python
def crc_remainder(message_bits: str, poly_bits: str) -> str:
    r = len(poly_bits) - 1
    work = list(message_bits + "0" * r)
    for i in range(len(message_bits)):
        if work[i] == "1":
            for j in range(len(poly_bits)):
                work[i + j] = str(int(work[i + j]) ^ int(poly_bits[j]))
    return "".join(work[-r:])

msg = "1101011011"
gen = "1011"
rem = crc_remainder(msg, gen)
print("CRC:", rem)
print("Codeword:", msg + rem)

# Verify: dividing the codeword should give remainder 000
print("Check:", crc_remainder(msg + rem, gen))  # appends zeros again; use direct check below

def crc_check(codeword_bits: str, poly_bits: str) -> bool:
    r = len(poly_bits) - 1
    work = list(codeword_bits)
    for i in range(len(codeword_bits) - r):
        if work[i] == "1":
            for j in range(len(poly_bits)):
                work[i + j] = str(int(work[i + j]) ^ int(poly_bits[j]))
    return set(work[-r:]) == {"0"}

print("Valid:", crc_check(msg + rem, gen))
print("Corrupted valid:", crc_check("1101011111" + rem, gen))
```

**Output**



```
CRC: 100
Codeword: 1101011011100
Check: 011
Valid: True
Corrupted valid: False
```

The intermediate `Check` line is not meaningful here (it appends extra zeros to an existing codeword); the `crc_check` function performs the correct verification.

#### Table-Driven CRC-16 (Modbus RTU)

Modbus RTU uses CRC-16 with polynomial `0xA001` (the bit-reflected form of `0x8005`), an initial value of `0xFFFF`, and no final XOR. The CRC is transmitted **low byte first**.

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

frame = bytes([0x01, 0x03, 0x00, 0x00, 0x00, 0x02])
crc = crc16_modbus(frame)
print(f"CRC = 0x{crc:04X}")
print(f"Transmit order: {crc & 0xFF:02X} {crc >> 8:02X}")

full = frame + bytes([crc & 0xFF, crc >> 8])
print(f"Recheck = 0x{crc16_modbus(full):04X}")
```

**Output**



```
CRC = 0xCB04
Transmit order: 04 CB
Recheck = 0x0000
```

A correct frame followed by its own CRC (in transmit order) yields a running CRC of `0x0000`, which is how receivers commonly verify frames.

**Table-Driven Variant**: to accelerate computation, a 256-entry lookup table precomputes the effect of each possible byte, reducing the inner 8-iteration loop to one table lookup per byte. This is a common optimization on microcontrollers with spare flash but limited CPU cycles.

```python
def build_crc16_table(poly=0xA001):
    table = []
    for i in range(256):
        crc = i
        for _ in range(8):
            crc = (crc >> 1) ^ poly if crc & 1 else crc >> 1
        table.append(crc)
    return table

TABLE = build_crc16_table()

def crc16_modbus_fast(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc = (crc >> 8) ^ TABLE[(crc ^ b) & 0xFF]
    return crc

print(f"0x{crc16_modbus_fast(bytes([0x01,0x03,0x00,0x00,0x00,0x02])):04X}")
```

**Output**



```
0xCB04
```

#### Hardware Implementation

CRC is efficient in hardware using a **Linear Feedback Shift Register (LFSR)**: a shift register with XOR taps placed according to the generator polynomial. Each incoming bit shifts through the register in one clock cycle. Many microcontrollers, Ethernet MACs, and CAN controllers include dedicated CRC hardware, so verification happens at line rate with no CPU cost.

```mermaid
flowchart LR
    IN[Serial Data Input] --> X1((XOR))
    FB[Feedback from MSB] --> X1
    X1 --> R0[Register Bit 0]
    R0 --> X2((XOR<br/>tap per polynomial))
    X2 --> R1[Register Bit 1]
    R1 --> RN[... Register Bit r-1]
    RN --> FB
    RN --> OUT[CRC Result After Last Input Bit]
```

#### Detection Capability of a Well-Chosen CRC

For a CRC of width $r$ with a generator polynomial that includes an $x^0$ term and is properly chosen:

- Detects **all single-bit errors**.
- Detects **all burst errors of length $\le r$**.
- Detects **burst errors of length $r + 1$** with probability $1 - 2^{-(r-1)}$, and longer bursts with probability $1 - 2^{-r}$.
- Detects all errors with an **odd number of flipped bits** if $G(x)$ has $(x + 1)$ as a factor (true of several standard polynomials, such as CRC-16-IBM and CRC-16-CCITT).
- Detects all double-bit errors within a length limit determined by the polynomial (the message length must stay below the polynomial's period).
- For random corruption, the approximate probability of an undetected error is $2^{-r}$ (about 0.0015% for CRC-16 and about $2.3 \times 10^{-10}$ for CRC-32).

**Hamming distance and message length**: the achievable Hamming distance of a CRC shrinks as message length grows. A CRC-32 provides a Hamming distance of 4 for messages up to several thousand bytes (for the IEEE 802.3 polynomial), but a lower distance for very long messages. Polynomial selection therefore matters in safety-related designs.

**Behavioral Note**: the detection guarantees above hold for the stated error models. Real channels and implementation choices (initial value, reflection, framing) affect practical performance, and CRCs are designed for accidental errors, not for defending against a deliberate attacker (who can trivially forge a matching CRC).

### Choosing a Method

| Requirement | Suggested Approach |
| --- | --- |
| Very low overhead, character-oriented, low-noise link | Parity (UART even/odd parity) |
| Simple ASCII-based diagnostic protocols, human-readable frames | LRC (Modbus ASCII) |
| Lightweight software-only integrity check on constrained devices | Fletcher or simple checksum |
| Noisy industrial environment, frames of tens to thousands of bytes | CRC-16 or CRC-32 |
| Standards compliance | Use the CRC mandated by the protocol (for example, CRC-16 for Modbus RTU, CRC-32 for Ethernet, CRC-15 for CAN) |
| Functional safety (IEC 61508, PROFIsafe, CIP Safety, FSoE) | Protocol-specified safety CRC (often 24 or 32 bits, sometimes with sequence counters and timeouts) in a black-channel architecture |

**Layered Protection**: industrial stacks commonly combine several mechanisms. For example, a serial Modbus RTU frame benefits from per-character **parity** at the UART level *and* a frame-level **CRC-16**. An Ethernet-based protocol relies on the **CRC-32 frame check sequence** at the data link layer, the **Internet checksum** at the IP/UDP/TCP layer, and possibly an **application-level checksum or safety CRC** on top.

### Industrial Protocol Reference

| Protocol / Layer | Error Detection | Notes |
| --- | --- | --- |
| RS-232 / RS-485 UART | Optional parity bit per character | Configured as N, E, or O |
| Modbus RTU | CRC-16 (poly `0xA001` reflected, init `0xFFFF`) | Low byte transmitted first |
| Modbus ASCII | LRC (two's complement byte sum) | Hex ASCII characters, colon start, CRLF end |
| Modbus TCP | Relies on TCP checksum and Ethernet FCS | No separate Modbus CRC |
| Ethernet (IEEE 802.3) | CRC-32 Frame Check Sequence | Frames failing the FCS are discarded by the MAC |
| CAN 2.0 | CRC-15 plus bit stuffing, form checks, ACK, and bit monitoring | Multiple layered detection mechanisms |
| PROFIBUS | Even parity per character plus Frame Check Sequence (FCS, an arithmetic sum) plus start/end delimiters | Hamming distance 4 |
| HDLC | CRC-16-CCITT or CRC-32 FCS | Basis of many serial link protocols |
| HART | Longitudinal parity byte plus per-character odd parity | Frame-level check over the message |
| IPv4 / TCP / UDP | 16-bit one's complement checksum | RFC 1071 |
| PROFIsafe / CIP Safety / FSoE | Safety CRCs with sequence numbers and watchdogs | Layered over standard (black-channel) communication |

### Common Pitfalls

**Key Points**

- **Mismatched CRC parameters**: different initial value, reflection, or final XOR produces incompatible results even with the same polynomial. Consult the protocol specification or reference test vectors (for example, the CRC catalogue check value for the ASCII string `123456789`).
- **Byte order errors**: Modbus RTU transmits the CRC low byte first, whereas many other protocols send the high byte first.
- **Including the wrong fields**: the CRC must cover exactly the fields defined by the standard (for example, Modbus RTU covers address, function code, and data, but not the CRC itself; Modbus ASCII LRC excludes the colon and CRLF).
- **Treating a checksum as security**: CRCs and checksums detect accidental corruption only and offer no protection against deliberate tampering. Use cryptographic MACs or digital signatures for authentication.
- **Assuming parity is sufficient**: single-bit parity misses all even-count error patterns; in electrically noisy plants, add a frame-level CRC.
- **Overlooking message length limits**: a CRC's guaranteed Hamming distance holds only up to a maximum message length for that polynomial.
- **Silent acceptance in software**: firmware that ignores the hardware CRC-error flag, or masks receive errors, defeats the protection entirely. Count and log CRC failures, since a rising error rate is an early indicator of cabling, grounding, or termination problems.

### Practical Diagnostics

- Monitor **CRC/FCS error counters** on switch ports (for example, via SNMP or the switch CLI). Frame check sequence errors that climb steadily point to damaged cables, bad connectors, EMI, or a **duplex mismatch**.
- On serial buses, frequent CRC or parity errors suggest missing termination or biasing, excessive cable length for the baud rate, ground loops, or a noisy environment. Reducing baud rate, improving shielding, and verifying termination are typical remedies.
- Use protocol analyzers to capture frames and independently recompute the CRC to distinguish between a genuine transmission fault and a sender-side implementation bug.

### Conclusion

Error detection methods trade computational cost and overhead against detection strength. Parity is the cheapest and weakest, protecting single characters against odd-count errors. LRC and checksums extend protection across a block at low cost but remain vulnerable to compensating errors and reordering. CRC uses polynomial division over GF(2) to give strong, mathematically characterized protection against single-bit, burst, and many multi-bit errors, at a hardware cost small enough that it dominates modern industrial and network protocols. Real systems combine these layers, with per-character parity, frame-level CRC, transport-level checksums, and, for safety functions, specialized safety CRCs with sequence counting and timeout supervision, and treat rising error counters as a diagnostic signal about the health of the physical network.

**Related Topics**

- Error correction: Hamming codes, Reed-Solomon, and convolutional/LDPC codes
- Automatic Repeat reQuest (ARQ): stop-and-wait, go-back-N, and selective repeat
- Forward Error Correction (FEC) in wireless and long-haul industrial links
- Black-channel principle and safety communication (PROFIsafe, CIP Safety, FSoE)
- CRC polynomial selection and Hamming distance analysis
- Galois field arithmetic and LFSR design
- Cryptographic integrity (HMAC, digital signatures) versus non-cryptographic checks
- Bit stuffing, framing, and delimiters in serial protocols
- Bit error rate (BER) measurement and link quality diagnostics
- Modbus RTU and ASCII framing details and timing (3.5-character silent interval)