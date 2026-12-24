## Bits, Bytes, Baud Rate, and Bandwidth


Four terms recur in every specification sheet, network diagram, and commissioning report in industrial communication: **bit**, **byte**, **baud rate**, and **bandwidth**. They are frequently confused, and the confusion causes real errors, such as mis-sizing a fieldbus segment, misreading a device datasheet, or expecting a link to carry more data than its physical layer can support. This reference defines each term precisely, shows how they relate mathematically, and applies them to serial links, fieldbuses, and Ethernet.

### Bits and Bytes

#### The Bit

A **bit** (binary digit) is the smallest unit of information, taking one of two values, conventionally 0 or 1. A group of $n$ bits can represent $2^n$ distinct values:

$$N_{values} = 2^n$$

| Bits | Distinct Values | Industrial Example |
| --- | --- | --- |
| 1 | 2 | Discrete input (ON/OFF), coil state |
| 8 | 256 | Single byte, ASCII character |
| 12 | 4,096 | Common ADC resolution |
| 16 | 65,536 | Modbus register, 16-bit analog value |
| 32 | 4,294,967,296 | Ethernet CRC, 32-bit float or integer |

#### The Byte

A **byte** is a group of 8 bits (formally called an *octet* in networking standards to avoid ambiguity with historical non-8-bit bytes). The byte is the smallest addressable unit in most computing and protocol contexts.

Larger units used in PLC and protocol data models:

| Term | Size | Common Name |
| --- | --- | --- |
| Byte | 8 bits | BYTE / USINT |
| Word | 16 bits | WORD / INT / UINT |
| Double word | 32 bits | DWORD / DINT / REAL |
| Long word | 64 bits | LWORD / LINT / LREAL |

The definition of "word" depends on the platform. In IEC 61131-3 PLC programming, a WORD is 16 bits, whereas in some CPU architectures a word matches the native register width (32 or 64 bits). Always confirm the convention in the relevant documentation.

#### Nibbles, Hexadecimal, and Binary Notation

A **nibble** is 4 bits, which maps exactly to one hexadecimal digit. Hexadecimal is therefore the standard compact notation for byte-oriented protocol frames.

**Example:** The byte `0xB7`.

| Representation | Value |
| --- | --- |
| Hexadecimal | `B7` |
| Binary | `1011 0111` |
| Decimal (unsigned) | 183 |
| Decimal (signed, two's complement) | −73 |

The conversion from unsigned to signed two's complement for an 8-bit value with the most significant bit set is:

$$v_{signed} = v_{unsigned} - 2^8 = 183 - 256 = -73$$

#### Bit Numbering and Byte Order

**Bit numbering** identifies positions within a byte. The **least significant bit (LSB)** has weight $2^0$ and the **most significant bit (MSB)** has weight $2^7$ in an 8-bit value.

**Byte order (endianness)** governs how a multi-byte value is arranged in memory or on the wire:

- **Big-endian**: the most significant byte is transmitted or stored first.
- **Little-endian**: the least significant byte is transmitted or stored first.

**Example:** The 32-bit value `0x12345678`.

| Order | Byte Sequence on the Wire |
| --- | --- |
| Big-endian | `12 34 56 78` |
| Little-endian | `78 56 34 12` |

Modbus transmits 16-bit registers big-endian (high byte first) but leaves the ordering of 32-bit values spanning two registers to the device vendor, which is why devices are documented with word-swap options. Network protocols in the TCP/IP suite use big-endian, called **network byte order**. EtherNet/IP and CIP use little-endian for their data encoding. These differences are a common source of integration defects, so verify the byte and word order of each device.

```python
import struct

value = 0x12345678

big    = struct.pack(">I", value)   # big-endian
little = struct.pack("<I", value)   # little-endian

print("Big-endian   :", big.hex(" "))
print("Little-endian:", little.hex(" "))

# Reinterpreting the same 4 bytes with the wrong order
wrong = struct.unpack("<I", big)[0]
print(f"Read big-endian bytes as little-endian: 0x{wrong:08X}")
```

**Output:**

```plaintext
Big-endian   : 12 34 56 78
Little-endian: 78 56 34 12
Read big-endian bytes as little-endian: 0x78563412
```

#### Units and Prefixes: Decimal versus Binary

Data rates use **decimal (SI) prefixes**, whereas memory and storage often use **binary prefixes**.

| Quantity | Decimal (SI) | Binary (IEC) |
| --- | --- | --- |
| Kilo | 1 kbit = 1,000 bits | 1 Kibit = 1,024 bits |
| Mega | 1 Mbit = 1,000,000 bits | 1 Mibit = 1,048,576 bits |
| Giga | 1 Gbit = 10⁹ bits | 1 Gibit = 2³⁰ bits |

Link speeds such as 100 Mbit/s and 1 Gbit/s are decimal. Case matters: a lowercase **b** means bit and an uppercase **B** means byte, so `Mb/s` is megabits per second while `MB/s` is megabytes per second, and the two differ by a factor of 8.

$$1 \text{ MB/s} = 8 \text{ Mbit/s}$$

### Baud Rate and Bit Rate

#### Baud Rate

The **baud rate** (symbol rate) is the number of **signal events (symbols) per second** on the medium, measured in baud (Bd). A symbol is one distinct signal state held for one signaling interval. The **symbol period** is:

$$T_s = \frac{1}{R_s}$$

where $R_s$ is the baud rate in symbols per second.

#### Bit Rate

The **bit rate** $R_b$ is the number of bits transferred per second. It relates to baud rate by the number of bits each symbol carries:

$$R_b = R_s \cdot \log_2 M$$

where $M$ is the number of distinct symbol states.

| Modulation / Coding | Levels $M$ | Bits per Symbol | Relationship |
| --- | --- | --- | --- |
| Binary NRZ (RS-232, RS-485, CAN) | 2 | 1 | $R_b = R_s$ |
| PAM-4 | 4 | 2 | $R_b = 2 R_s$ |
| PAM-5 (1000BASE-T, per pair, with coding) | 5 | about 2 net data bits after coding | see the coding note below |
| 16-QAM | 16 | 4 | $R_b = 4 R_s$ |

For binary signaling, baud rate and bit rate are numerically equal, which is why the terms are often (incorrectly) used interchangeably in serial communication. They diverge whenever a symbol encodes more than one bit, or when line coding adds overhead symbols.

#### Effect of Line Coding on Symbol Rate

Line coding affects how the symbol rate relates to the bit rate.

| Line Code | Symbols per Bit | Effect |
| --- | --- | --- |
| NRZ | 1 signal level per bit, at most one transition per bit | Symbol rate equals bit rate |
| Manchester | 2 half-bit signal levels per bit (transition every bit) | Signal transition rate is up to twice the bit rate |
| 4B/5B | 5 code bits transmitted for every 4 data bits | Line symbol rate is $1.25 \times$ the data bit rate |
| 8B/10B | 10 code bits per 8 data bits | Line rate is $1.25 \times$ the data rate |

**Example:** 100BASE-TX carries 100 Mbit/s of data using 4B/5B block coding followed by MLT-3 line coding. The line symbol rate is:

$$R_s = 100 \times \frac{5}{4} = 125 \text{ Mbaud}$$

MLT-3 then reduces the fundamental frequency of the signal to at most one quarter of the symbol rate, about 31.25 MHz, which eases cable and EMC requirements.

#### Serial Framing and Effective Data Rate

Asynchronous serial links such as RS-232 and Modbus RTU add framing bits to each byte, so the useful data rate is lower than the raw bit rate. A typical UART frame consists of:

- 1 start bit
- 5 to 8 data bits (commonly 8)
- 0 or 1 parity bit
- 1 or 2 stop bits

The number of bits per character is:

$$n_{frame} = n_{start} + n_{data} + n_{parity} + n_{stop}$$

The character rate is $R_b / n_{frame}$ characters per second, and the effective data throughput is:

$$R_{eff} = R_b \cdot \frac{n_{data}}{n_{frame}}$$

**Example:** A serial link at 9600 bit/s using 8 data bits, even parity, and 1 stop bit (8E1).

$$n_{frame} = 1 + 8 + 1 + 1 = 11 \text{ bits}$$



$$\text{Character rate} = \frac{9600}{11} \approx 872.7 \text{ characters/s}$$



$$R_{eff} = 9600 \times \frac{8}{11} \approx 6982 \text{ bit/s}$$

The link therefore delivers approximately 727 data bits of payload capacity lost per 1000 raw bits, a framing efficiency of $8/11 \approx 72.7\%$.

**Example:** Time to transmit a Modbus RTU request. A "Read Holding Registers" request (function 0x03) is 8 bytes: 1 address, 1 function code, 2 starting address, 2 quantity, 2 CRC. At 9600 baud with 11 bits per character:

$$t_{request} = \frac{8 \times 11}{9600} \approx 9.17 \text{ ms}$$

Modbus RTU also requires a silent interval of at least 3.5 character times between frames. At 9600 baud with 11 bits per character:

$$t_{3.5} = 3.5 \times \frac{11}{9600} \approx 4.01 \text{ ms}$$

For baud rates above 19200, the Modbus specification fixes the interval at 1.75 ms rather than scaling it further. Confirm this against the specification version in use.

```python
def serial_timing(baud, data_bits=8, parity_bits=1, stop_bits=1, payload_bytes=8):
    """Compute frame size, efficiency, and transmit time for an async serial link."""
    n_frame = 1 + data_bits + parity_bits + stop_bits   # +1 start bit
    char_time = n_frame / baud
    efficiency = data_bits / n_frame
    tx_time = payload_bytes * char_time
    return {
        "bits_per_char": n_frame,
        "char_time_ms": char_time * 1e3,
        "efficiency_pct": efficiency * 100,
        "effective_bps": baud * efficiency,
        "tx_time_ms": tx_time * 1e3,
        "t3_5_ms": 3.5 * char_time * 1e3,
    }

for k, v in serial_timing(9600).items():
    print(f"{k:16s} {v:10.3f}")
```

**Output:**

```plaintext
bits_per_char        11.000
char_time_ms          1.146
efficiency_pct       72.727
effective_bps      6981.818
tx_time_ms            9.167
t3_5_ms               4.010
```

#### Standard Serial Baud Rates

Common industrial serial rates include 1200, 2400, 4800, 9600, 19200, 38400, 57600, and 115200 baud. The two communicating devices must be configured to the same rate. A mismatch usually produces framing errors or garbled data because the receiver samples bits at the wrong times. Serial receivers typically tolerate a timing error of a few percent between transmitter and receiver clocks (commonly cited as roughly 3 to 5 percent for 8N1 framing, though it varies by implementation).

### Bandwidth

The word **bandwidth** has two distinct meanings that must be kept separate.

#### Analog Bandwidth (Hz)

In signal theory, bandwidth is the **width of the frequency range** a channel can pass with acceptable attenuation, measured in hertz:

$$B = f_{high} - f_{low}$$

The usual criterion for the edge of the passband is the **−3 dB point**, where the output power falls to half of the passband value. A cable, amplifier, or filter with a 100 MHz bandwidth passes signals up to about that frequency with limited loss.

Analog bandwidth is a physical property of the medium and its terminations. Twisted-pair copper cables, for example, are rated by category (Cat5e up to 100 MHz, Cat6 up to 250 MHz, Cat6A up to 500 MHz), which is what allows the signaling rates of Fast Ethernet and Gigabit Ethernet.

#### Digital Bandwidth (bit/s)

In networking, "bandwidth" is commonly used to mean the **maximum data-carrying capacity** of a link in bits per second. This is more precisely called **link capacity**, **line rate**, or **bit rate**. A "100 Mbit/s Ethernet link" has a digital bandwidth of 100 Mbit/s.

The two meanings are connected through the **Shannon–Hartley theorem**, which gives the upper limit on error-free data rate for a channel of analog bandwidth $B$ and signal-to-noise ratio $S/N$:

$$C = B \log_2\!\left(1 + \frac{S}{N}\right)$$

The **Nyquist rate** gives the maximum symbol rate through an ideal noise-free channel of bandwidth $B$:

$$R_{s,max} = 2B$$

Combining Nyquist with multilevel signaling gives the noise-free bit-rate limit:

$$R_{b,max} = 2B \log_2 M$$

**Example (Nyquist):** A noise-free channel of 3 kHz bandwidth using 4-level signaling.

$$R_{b,max} = 2 \times 3000 \times \log_2 4 = 12{,}000 \text{ bit/s}$$

**Example (Shannon):** A channel with $B = 1$ MHz and $S/N = 30$ dB. Converting to a linear ratio: $10^{30/10} = 1000$.

$$C = 10^6 \times \log_2(1001) \approx 9.97 \times 10^6 \text{ bit/s}$$

Nyquist tells us how fast symbols can be sent, and Shannon tells us how many bits can be sent reliably given noise. Real systems operate below the Shannon limit.

#### Bandwidth, Throughput, and Goodput

Three related but different quantities describe network performance:

| Term | Definition |
| --- | --- |
| **Bandwidth / line rate** | Theoretical maximum bit rate of the physical link |
| **Throughput** | Actual measured rate of data delivered across the link, including protocol overhead |
| **Goodput** | Rate of useful application-layer data delivered, excluding all headers, retransmissions, and control traffic |

The relationship is:

$$\text{Goodput} \leq \text{Throughput} \leq \text{Bandwidth}$$

#### Protocol Overhead and Ethernet Efficiency

Every frame carries overhead. For standard Ethernet, each frame includes on the wire:

| Field | Size (bytes) |
| --- | --- |
| Preamble | 7 |
| Start Frame Delimiter | 1 |
| Destination MAC | 6 |
| Source MAC | 6 |
| EtherType / Length | 2 |
| Payload | 46 – 1500 |
| Frame Check Sequence (CRC-32) | 4 |
| Interframe Gap (idle time) | 12 |

The fixed overhead per frame is $7 + 1 + 6 + 6 + 2 + 4 + 12 = 38$ bytes, and the payload ranges from 46 bytes (padded if smaller) to 1500 bytes. A frame with an 802.1Q VLAN tag adds 4 more bytes.

The link efficiency for a payload of $P$ bytes (with $P \geq 46$) is:

$$\eta = \frac{P}{P + 38}$$

**Example:** Comparing a small industrial process-data frame with a large file-transfer frame.

- Minimum payload (46 bytes): $\eta = \frac{46}{46 + 38} = \frac{46}{84} \approx 54.8\%$
- Maximum payload (1500 bytes): $\eta = \frac{1500}{1500 + 38} = \frac{1500}{1538} \approx 97.5\%$

This is significant for industrial networks, where cyclic I/O frames are typically small. A 100 Mbit/s link sending only minimum-size frames cannot deliver 100 Mbit/s of payload. The maximum frame rate at 100 Mbit/s with minimum-size frames is:

$$\text{fps}_{max} = \frac{100 \times 10^6}{84 \times 8} \approx 148{,}810 \text{ frames/s}$$

Higher-layer headers (IP, UDP or TCP, and application protocol headers) reduce the goodput further. For example, Modbus TCP encapsulates a request in a TCP segment inside an IPv4 packet, adding 20 bytes of IP header and at least 20 bytes of TCP header plus a 7-byte Modbus Application Protocol header before the function code and data.

```python
def ethernet_efficiency(payload_bytes, vlan=False):
    """Return (efficiency, frames_per_second at 100 Mbit/s, wire_bytes)."""
    payload = max(payload_bytes, 46)          # padded to the minimum
    overhead = 38 + (4 if vlan else 0)
    wire_bytes = payload + overhead
    eff = payload_bytes / wire_bytes          # useful bytes vs wire bytes
    fps = 100e6 / (wire_bytes * 8)
    return eff, fps, wire_bytes

for p in (20, 46, 256, 1500):
    eff, fps, wb = ethernet_efficiency(p)
    print(f"payload={p:5d} B  wire={wb:5d} B  efficiency={eff*100:5.1f}%  max fps={fps:10.0f}")
```

**Output:**

```plaintext
payload=   20 B  wire=   84 B  efficiency= 23.8%  max fps=    148810
payload=   46 B  wire=   84 B  efficiency= 54.8%  max fps=    148810
payload=  256 B  wire=  294 B  efficiency= 87.1%  max fps=     42517
payload= 1500 B  wire= 1538 B  efficiency= 97.5%  max fps=      8127
```

The 20-byte case shows padding: only 20 bytes are useful, but 46 payload bytes are placed on the wire, so efficiency is computed against the useful bytes.

### Putting the Four Concepts Together

```mermaid
flowchart TD
    A[Application data<br/>measured in bytes] --> B[Protocol headers and framing<br/>add overhead bits]
    B --> C[Bit stream<br/>rate = bit rate in bit/s]
    C --> D[Line coding and modulation<br/>bits mapped to symbols]
    D --> E[Symbol stream<br/>rate = baud rate in symbols/s]
    E --> F[Physical channel<br/>limited by analog bandwidth in Hz and noise]
    F --> G[Receiver recovers symbols, then bits, then bytes]
```

The chain runs as follows. The application produces **bytes**. The protocol stack wraps them in headers and framing, producing a **bit** stream at a given bit rate. Line coding converts bits to **symbols** at the **baud rate**. The physical channel, limited by its **bandwidth** in Hz and its noise, must carry those symbols with acceptable error probability. Each stage adds overhead or imposes a limit, and the achievable goodput is the cumulative result.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="Arial, Helvetica, sans-serif">
<title>Relationship of Data Units and Rates (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="16" font-weight="bold">Data Units and Rates (svg_diagram)</text>
<rect x="20" y="50" width="120" height="70" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="80" y="80" text-anchor="middle" font-size="13" font-weight="bold">Bytes</text>
<text x="80" y="100" text-anchor="middle" font-size="11">Application data</text>
<rect x="180" y="50" width="120" height="70" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="240" y="80" text-anchor="middle" font-size="13" font-weight="bold">Bits</text>
<text x="240" y="100" text-anchor="middle" font-size="11">Rate: bit/s</text>
<rect x="340" y="50" width="120" height="70" fill="#fef9c3" stroke="#854d0e" stroke-width="1.5" />
<text x="400" y="80" text-anchor="middle" font-size="13" font-weight="bold">Symbols</text>
<text x="400" y="100" text-anchor="middle" font-size="11">Rate: baud</text>
<rect x="500" y="50" width="120" height="70" fill="#fee2e2" stroke="#991b1b" stroke-width="1.5" />
<text x="560" y="80" text-anchor="middle" font-size="13" font-weight="bold">Channel</text>
<text x="560" y="100" text-anchor="middle" font-size="11">Bandwidth: Hz</text>
<line x1="140" y1="85" x2="180" y2="85" stroke="#374151" stroke-width="2" />
<line x1="300" y1="85" x2="340" y2="85" stroke="#374151" stroke-width="2" />
<line x1="460" y1="85" x2="500" y2="85" stroke="#374151" stroke-width="2" />
<text x="160" y="142" text-anchor="middle" font-size="10">x 8 + framing</text>
<text x="320" y="142" text-anchor="middle" font-size="10">line coding</text>
<text x="480" y="142" text-anchor="middle" font-size="10">modulation</text>
<text x="320" y="185" text-anchor="middle" font-size="13" font-weight="bold">Key relations</text>
<text x="320" y="210" text-anchor="middle" font-size="12">R_b = R_s · log2(M)</text>
<text x="320" y="232" text-anchor="middle" font-size="12">Nyquist: R_s,max = 2B</text>
<text x="320" y="254" text-anchor="middle" font-size="12">Shannon: C = B · log2(1 + S/N)</text>
<text x="320" y="282" text-anchor="middle" font-size="12">Goodput ≤ Throughput ≤ Bandwidth</text>
</svg>

### Worked Example: Sizing a Serial Polling Cycle

**Problem:** A Modbus RTU master polls 10 slave devices on an RS-485 bus at 19200 bit/s (8E1 framing). Each poll reads 10 holding registers (function 0x03). Estimate the minimum time for one complete polling cycle.

**Request frame:** 8 bytes (address, function, start address 2 bytes, quantity 2 bytes, CRC 2 bytes).

**Response frame:** 1 address + 1 function + 1 byte count + 20 data bytes (10 registers × 2 bytes) + 2 CRC = 25 bytes.

**Bits per character:** 11 (start + 8 data + parity + stop).

**Character time:**

$$t_{char} = \frac{11}{19200} \approx 0.573 \text{ ms}$$

**Transmission times:**

$$t_{req} = 8 \times 0.573 \approx 4.58 \text{ ms}$$



$$t_{resp} = 25 \times 0.573 \approx 14.32 \text{ ms}$$

**Silent intervals:** The Modbus specification requires at least 3.5 character times between frames when the baud rate is 19200 or lower.

$$t_{silent} = 3.5 \times 0.573 \approx 2.01 \text{ ms}$$

There is one silent interval after the request and one after the response, so two per transaction.

**Slave turnaround time:** Each slave needs processing time before replying. Assume 5 ms as an illustrative figure, since actual values vary by device and must be taken from the datasheet.

**Time per transaction:**

$$t_{trans} = 4.58 + 2.01 + 5 + 14.32 + 2.01 \approx 27.9 \text{ ms}$$

**Cycle time for 10 slaves:**

$$t_{cycle} \approx 10 \times 27.9 \approx 279 \text{ ms}$$

**Output:** The bus can be polled about 3.6 times per second. If the application requires a 100 ms update time, this configuration fails, and the options are to raise the baud rate, reduce the registers read per device, split the devices across multiple RS-485 segments, or move to a faster protocol. [Inference] The 5 ms turnaround value is an assumption, and real devices can range from under 1 ms to tens of milliseconds.

### Common Pitfalls

- **Treating baud rate and bit rate as identical.** They are equal only for binary signaling without line-code overhead.
- **Confusing Mb and MB.** A factor of 8 separates megabits and megabytes.
- **Ignoring framing overhead.** A 9600 baud serial link with 8E1 framing delivers roughly 6.98 kbit/s of payload capacity at best, before protocol headers and turnaround times.
- **Expecting line rate as usable throughput.** Ethernet with small industrial frames can have efficiency well under 60 percent at the frame level, before higher-layer overhead.
- **Mixing up analog bandwidth (Hz) and digital bandwidth (bit/s).** They are related through the modulation scheme and signal-to-noise ratio but are different quantities.
- **Byte-order mismatches** when exchanging multi-byte values between devices with different endianness or word-swap conventions.
- **Mismatched baud rate or framing parameters** between two serial devices, causing framing and parity errors.
- **Ignoring latency contributions** other than serialization time, such as turnaround delay, queuing, and processing time.

### Key Points

- A **bit** is a binary digit, and a **byte** is 8 bits. $n$ bits can represent $2^n$ values.
- **Baud rate** counts symbols per second, and **bit rate** counts bits per second, related by $R_b = R_s \log_2 M$.
- Line coding, framing bits, and protocol headers reduce the useful data rate below the raw line rate.
- **Bandwidth** means the frequency span of a channel in hertz in signal theory, and the maximum bit rate of a link in networking usage.
- Nyquist limits the symbol rate ($2B$), and Shannon limits the error-free bit rate given noise ($B \log_2(1 + S/N)$).
- Goodput is always less than or equal to throughput, which is less than or equal to the nominal bandwidth.
- Small frames are common in industrial control networks, so protocol overhead has a large effect on effective capacity.

### Conclusion

Bits and bytes describe information, baud rate describes how fast the signal changes on the medium, and bandwidth describes the capacity of the channel that carries those signals. Precise use of these terms lets an engineer convert a datasheet figure into a realistic estimate of cycle time and payload capacity, and to recognize when a link is limited by its physical layer, its framing, or its protocol overhead. Applying the relationships and calculations in this reference prevents common sizing mistakes in serial buses, fieldbuses, and industrial Ethernet networks.

### Related Topics

- Modulation and demodulation techniques (ASK, FSK, PSK, QAM)
- Line coding schemes and clock recovery
- Asynchronous versus synchronous communication
- Error detection and correction (parity, checksum, CRC, FEC)
- Latency, jitter, and determinism measurement
- Network throughput and load calculation for fieldbus and Ethernet segments
- Transmission media characteristics: attenuation, crosstalk, and cable categories
- Time-division and frequency-division multiplexing
- Modbus RTU timing and framing details
- Ethernet frame structure and industrial Ethernet payload efficiency