## Bits, Bytes, Baud, and Symbol Rate

### Overview

Industrial networks describe link speed with four related units: the **bit**, the **byte**, the **baud**, and the **symbol rate**. The bit and byte measure information. The baud and symbol rate measure how fast the physical signal changes on the wire. Confusing them causes misconfigured serial links, wrong timing calculations, and incorrect bandwidth expectations for fieldbuses and industrial Ethernet.

This reference covers:

- Definitions and units for bits, bytes, and symbols
- The relationship $R_b = R_s \log_2 M$ and its coded variants
- Bit and byte ordering on the wire
- UART character framing and baud-rate accuracy
- Bandwidth limits (Nyquist and Shannon)
- The difference between raw rate, throughput, and goodput
- A survey of real industrial PHYs: Modbus RTU, PROFIBUS, CAN, HART, IO-Link, industrial Ethernet, Single Pair Ethernet, and IEEE 802.15.4

---

### The Bit

#### Logical Bit vs Physical Representation

A **bit** (binary digit) is the smallest unit of information, taking the value 0 or 1. On a communication medium a bit is carried by a physical quantity:

| Medium / PHY | Physical representation of 0 / 1 |
| --- | --- |
| RS-485 (Modbus RTU, PROFIBUS DP) | Differential voltage polarity between A and B lines |
| RS-232 | Voltage level relative to ground (inverted logic: negative voltage = 1) |
| CAN | Recessive (1) vs dominant (0) differential state |
| HART (Bell 202 FSK) | 1200 Hz tone = 1, 2200 Hz tone = 0 |
| Optical fiber | Light on/off or intensity levels |

The logical bit and its physical encoding are separate concepts. Many PHYs map one logical bit to several signal elements, or several bits to one signal element.

#### Bit Time and Bit Rate

The **bit time** $T_b$ is the nominal duration allocated to one bit. The **bit rate** $R_b$ is its reciprocal:

$$R_b = \frac{1}{T_b}$$

| Bit rate | Bit time |
| --- | --- |
| 1,200 bit/s (HART) | 833.3 µs |
| 9,600 bit/s | 104.17 µs |
| 31,250 bit/s (PROFIBUS PA, FOUNDATION Fieldbus H1) | 32 µs |
| 38,400 bit/s (IO-Link COM2) | 26.04 µs |
| 115,200 bit/s | 8.68 µs |
| 1 Mbit/s (classical CAN maximum) | 1 µs |
| 12 Mbit/s (PROFIBUS DP maximum) | 83.33 ns |
| 100 Mbit/s (Fast Ethernet) | 10 ns |
| 1 Gbit/s | 1 ns |

#### Units and Prefix Conventions

- Data communication uses **decimal** prefixes: 1 kbit/s = 1,000 bit/s and 1 Mbit/s = 1,000,000 bit/s.
- Memory sizes sometimes use binary prefixes (KiB, MiB = powers of 1024).
- Lowercase **b** means bit and uppercase **B** means byte. "100 Mbit/s" is not "100 MB/s".
- An ideal 100 Mbit/s link carries at most 12.5 MB/s of raw bits. Real payload throughput is lower because of framing overhead.

---

### The Byte

#### Octets, Nibbles, and Words

A **byte** is conventionally 8 bits. Standards documents often use **octet** for an unambiguous 8-bit unit, since historical computers used other byte sizes.

| Term | Size | Example |
| --- | --- | --- |
| Bit | 1 bit | `1` |
| Nibble | 4 bits | `0xA` |
| Byte / octet | 8 bits | `0xA5` |
| Word (protocol-dependent) | 16 bits in Modbus and PLC contexts; 32 bits in some CPU contexts | `0x1234` |
| Double word | 32 bits (two Modbus registers) | `0x42F6E666` |

Always check the word size a given protocol or vendor means by "word".

#### Bit Numbering and Transmission Order

Two independent conventions apply:

1. **Bit numbering in documentation**: bit 0 is usually the least significant bit (LSB) and bit 7 the most significant bit (MSB) of a byte. Some documents number bits the other way.
2. **Transmission order on the wire**: which bit is sent first.

| Interface | Bit order within a byte on the wire |
| --- | --- |
| UART / RS-232 / RS-485 (Modbus RTU, PROFIBUS, HART, IO-Link) | LSB first |
| Ethernet (each octet) | LSB first |
| CAN (identifier, DLC, data field) | MSB first |
| SPI, I²C (typical) | MSB first |

Ethernet adds a second layer: multi-byte fields such as the EtherType and IP addresses are sent in big-endian "network byte order", while the bits inside each octet are sent LSB first.

#### Byte Order (Endianness)

For values wider than 8 bits, **endianness** defines which byte is transmitted or stored first.

- **Big-endian**: most significant byte first. Modbus defines 16-bit registers as big-endian, so register value `0x1234` is transmitted as `0x12` then `0x34`.
- **Little-endian**: least significant byte first. This is common in CPU memory (x86, most ARM configurations) and in some CAN signal layouts (Intel format in DBC files).

Modbus does not standardize how 32-bit or 64-bit values map to consecutive registers. Word order is device-specific, so always check the vendor's register map.

**Example**

IEEE 754 single-precision float `123.45` has the bit pattern `0x42F6E666`:

| Layout name | Register 1 | Register 2 |
| --- | --- | --- |
| ABCD (big-endian, word order high-first) | `0x42F6` | `0xE666` |
| CDAB (word-swapped) | `0xE666` | `0x42F6` |
| BADC (byte-swapped within words) | `0xF642` | `0x66E6` |
| DCBA (fully little-endian) | `0x66E6` | `0xF642` |

If a master reads `0xE666 0x42F6` and decodes it as ABCD, it gets a meaningless value (about −2.7×10²² under IEEE 754 interpretation), not 123.45. The correct choice is [Unverified] for any specific device until its documentation is checked.

---

### Symbols, Baud, and Symbol Rate

#### Definitions

- **Symbol** (signal element): a distinct waveform state, such as a voltage level, tone frequency, or phase/amplitude pair, that is held for one **symbol period** $T_s$ and then replaced by the next symbol.
- **Symbol rate** $R_s = 1/T_s$ is the number of symbols per second.
- **Baud** (Bd) is the unit of symbol rate: 1 Bd = 1 symbol per second. The unit honors Émile Baudot. "Baud per second" is therefore incorrect.
- **Modulation alphabet size** $M$ is the number of distinct symbols available.

#### The Fundamental Relationship

For uncoded signaling, where every symbol carries data independently:

$$R_b = R_s \cdot \log_2 M$$

where $\log_2 M$ is the number of bits per symbol. When line or channel coding adds redundancy, define the **code rate** $r$ as information bits per coded bit. The average information carried per symbol is then:

$$R_b = R_s \cdot \log_2 M \cdot r$$

Equivalently, $R_s = R_b / \bar{b}$, where $\bar{b}$ is the average information bits per symbol.

#### Binary Signaling: Baud Equals Bit Rate

If $M = 2$ with no redundancy (two levels such as NRZ, or two tones in binary FSK), then $\log_2 M = 1$ and baud equals bit/s. This is why serial port settings often say "baud rate" for what is numerically a bit rate. The equality holds only for binary signaling.

Examples:

- Modbus RTU at 9600 baud over RS-485: 9,600 symbols/s, 9,600 bit/s.
- HART at 1200 Bd: binary FSK, 1,200 bit/s.
- IO-Link COM2 at 38.4 kBd: 38,400 bit/s.

#### Multi-Level and Coded Signaling

Once a PHY uses more than two levels or coding, symbol rate and bit rate diverge.

**Multi-level example:** 4 levels (4-PAM) give $\log_2 4 = 2$ bits per symbol. At 1 MBd this carries 2 Mbit/s.

**Coded example (100BASE-TX):**

1. The MAC sends data at 100 Mbit/s.
2. 4B5B coding maps each 4-bit group to a 5-bit code group, so $r = 4/5 = 0.8$ and the coded stream runs at 125 Mbit/s.
3. MLT-3 line coding then transmits those coded bits at 125 MBd. The three voltage levels shape the spectrum by using transitions to represent 1s. They do not add information.

$$R_b = 125\ \text{MBd} \times 1 \times 0.8 = 100\ \text{Mbit/s}$$

**Multi-pair example (1000BASE-T):** each of the four wire pairs runs at 125 MBd using 5-level PAM (PAM-5). The data portion carries 2 bits per symbol per pair, and the extra level supports coding and error correction.

$$R_b = 125\ \text{MBd} \times 2\ \text{bit/symbol} \times 4\ \text{pairs} = 1000\ \text{Mbit/s}$$

**Single Pair Ethernet example:**

- 10BASE-T1L (IEEE 802.3cg) runs at 7.5 MBd with 3-level PAM-3 and 4B3T mapping (4 bits per 3 ternary symbols). That gives $7.5 \times 4/3 = 10$ Mbit/s.
- 100BASE-T1 runs at about 66.67 MBd with PAM-3 and 3 bits per 2 symbols. That gives 66.67 × 1.5 = 100 Mbit/s.
- 1000BASE-T1 runs at 750 MBd, with an effective ≈1.33 data bits per symbol after coding and error correction.

#### Manchester Coding and the Half-Bit Ambiguity

Manchester (biphase) coding encodes each bit as a mid-bit transition, which embeds the clock in the signal. It is used by 10BASE-T, PROFIBUS PA, and FOUNDATION Fieldbus H1 (31.25 kbit/s).

An illustrative polarity convention (1 = high-to-low mid-bit transition; standards differ on polarity) shows the two views of the signal:

| Bit | 1 | 0 | 1 | 1 | 0 | 0 | 1 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| NRZ level (one element per bit) | H | L | H | H | L | L | H |
| Manchester half-bit levels (two elements per bit) | HL | LH | HL | HL | LH | LH | HL |

Whether Manchester is described as having a "baud rate" equal to the bit rate or to twice the bit rate depends on whether a symbol is defined as the whole bit cell or the half-bit signal element. At 10 Mbit/s there are 10 M bit cells/s and 20 M half-bit elements/s. When comparing figures from different sources, check which definition is being used.

#### Chips, Chip Rate, and Spreading

Some PHYs add a further layer below the symbol. In IEEE 802.15.4 at 2.4 GHz (the PHY used by WirelessHART and ISA100.11a):

- Data is grouped into 4-bit symbols, giving 16 possible symbols.
- Each symbol is mapped to a 32-chip pseudo-noise sequence.
- The chip rate is 2 Mchip/s, so the symbol rate is $2{,}000{,}000 / 32 = 62.5$ ksymbol/s.
- Bit rate: $62.5\ \text{ksymbol/s} \times 4\ \text{bit/symbol} = 250$ kbit/s.

Here the word "symbol" means a 4-bit data group, and the over-the-air modulation runs at the higher chip rate. Always check how a standard defines "symbol".

---

### Signal Chain From Bytes to Waveform

```mermaid
flowchart TD
    A["Application data: bytes / octets"] --> B["Link-layer framing: start/parity/stop bits or header, CRC, delimiters"]
    B --> C["Bit stream at gross bit rate Rb"]
    C --> D["Line / channel coding: NRZ, Manchester, 4B5B, 4B3T, FEC"]
    D --> E["Symbol stream at symbol rate Rs, in baud"]
    E --> F["Pulse shaping / modulation: PAM, MLT-3, FSK, O-QPSK"]
    F --> G["Physical waveform on copper, fiber, or RF"]
    G --> H["Receiver: clock recovery, sampling, decoding"]
    H --> I["Recovered bits and bytes"]
```

Each stage can change the rate. Framing adds overhead bits, coding may expand the bit count, and modulation sets how many bits each symbol carries.

---

### Asynchronous Serial Framing (UART)

Fieldbuses built on UART-style serial links (Modbus RTU, PROFIBUS DP, HART, IO-Link) send each byte inside a **character frame** that adds timing and error-detection bits. The line idles at logic 1 (mark). A transition to 0 (the **start bit**) tells the receiver to begin sampling.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 270" width="820" height="270" role="img" font-family="monospace" font-size="13">
<title>UART 8E1 Frame Carrying 0xA5 (svg_diagram)</title>
<text x="410" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">UART 8E1 Frame Carrying 0xA5, LSB First (svg_diagram)</text>
<line x1="90" y1="50" x2="146" y2="50" stroke="currentColor" stroke-width="1.5" />
<line x1="90" y1="45" x2="90" y2="55" stroke="currentColor" stroke-width="1.5" />
<line x1="146" y1="45" x2="146" y2="55" stroke="currentColor" stroke-width="1.5" />
<text x="118" y="44" text-anchor="middle" fill="currentColor">T_b</text>
<g stroke="currentColor" stroke-opacity="0.3" stroke-dasharray="4 4" stroke-width="1">
<line x1="90" y1="58" x2="90" y2="165" />
<line x1="146" y1="58" x2="146" y2="165" />
<line x1="202" y1="58" x2="202" y2="165" />
<line x1="258" y1="58" x2="258" y2="165" />
<line x1="314" y1="58" x2="314" y2="165" />
<line x1="370" y1="58" x2="370" y2="165" />
<line x1="426" y1="58" x2="426" y2="165" />
<line x1="482" y1="58" x2="482" y2="165" />
<line x1="538" y1="58" x2="538" y2="165" />
<line x1="594" y1="58" x2="594" y2="165" />
<line x1="650" y1="58" x2="650" y2="165" />
<line x1="706" y1="58" x2="706" y2="165" />
</g>
<path d="M30 80 H90 V150 H146 V80 H202 V150 H258 V80 H314 V150 H426 V80 H482 V150 H538 V80 H594 V150 H650 V80 H770" fill="none" stroke="currentColor" stroke-width="3" />
<text x="12" y="84" fill="currentColor">1</text>
<text x="12" y="154" fill="currentColor">0</text>
<text x="40" y="70" font-size="11" fill="currentColor">idle</text>
<g text-anchor="middle" fill="currentColor">
<text x="118" y="185">Start</text>
<text x="174" y="185">D0</text>
<text x="230" y="185">D1</text>
<text x="286" y="185">D2</text>
<text x="342" y="185">D3</text>
<text x="398" y="185">D4</text>
<text x="454" y="185">D5</text>
<text x="510" y="185">D6</text>
<text x="566" y="185">D7</text>
<text x="622" y="185">P</text>
<text x="678" y="185">Stop</text>
<text x="118" y="205">0</text>
<text x="174" y="205">1</text>
<text x="230" y="205">0</text>
<text x="286" y="205">1</text>
<text x="342" y="205">0</text>
<text x="398" y="205">0</text>
<text x="454" y="205">1</text>
<text x="510" y="205">0</text>
<text x="566" y="205">1</text>
<text x="622" y="205">0</text>
<text x="678" y="205">1</text>
</g>
<line x1="90" y1="232" x2="706" y2="232" stroke="currentColor" stroke-width="1.5" />
<line x1="90" y1="227" x2="90" y2="237" stroke="currentColor" stroke-width="1.5" />
<line x1="706" y1="227" x2="706" y2="237" stroke="currentColor" stroke-width="1.5" />
<text x="398" y="256" text-anchor="middle" fill="currentColor">1 character = 11 bit times = 11 / baud seconds</text>
</svg>

The byte `0xA5` is `1010 0101` in binary. It is transmitted LSB first as D0 to D7 = 1,0,1,0,0,1,0,1. The data contains four 1s, so even parity sets P = 0.

**Common frame formats**

| Format | Start | Data | Parity | Stop | Bits per character | Data efficiency |
| --- | --- | --- | --- | --- | --- | --- |
| 8N1 (typical PC serial) | 1 | 8 | 0 | 1 | 10 | 80.0% |
| 8E1 (Modbus RTU default, PROFIBUS, IO-Link) | 1 | 8 | 1 | 1 | 11 | 72.7% |
| 8N2 (Modbus RTU no-parity option) | 1 | 8 | 0 | 2 | 11 | 72.7% |
| HART (odd parity) | 1 | 8 | 1 | 1 | 11 | 72.7% |

The character time is:

$$T_{char} = \frac{N_{frame}}{R_{baud}}$$

For an 11-bit frame at 9600 Bd, $T_{char} = 11/9600 = 1.1458$ ms. At 38,400 Bd (IO-Link COM2) it is 286.5 µs. At 1,200 Bd (HART) it is 9.167 ms.

---

### Baud Rate Accuracy and Divisors

#### Timing Tolerance

An asynchronous receiver resynchronizes only at each start-bit edge and then samples at bit centers using its own clock. With a frame of $N$ bits, the center of the final (stop) bit is $(N - 0.5)\,T_b$ after the start edge. A relative clock mismatch $\varepsilon$ between transmitter and receiver must keep that sample inside the bit:

$$(N - 0.5)\cdot \varepsilon \cdot T_b < 0.5\, T_b \quad\Rightarrow\quad \varepsilon < \frac{0.5}{N - 0.5}$$

- For $N = 10$ (8N1): $\varepsilon < 5.26\%$.
- For $N = 11$ (8E1): $\varepsilon < 4.76\%$.

These are theoretical limits for the *combined* transmitter-receiver mismatch. Edge jitter, sample quantization, and line distortion consume part of the margin, so designs commonly target a combined error of about 2% or less [Inference: a widely used engineering rule of thumb, not a universal standard requirement].

#### Baud Rate Generator Divisors

Most UART peripherals derive the baud rate from the peripheral clock with an integer divisor:

$$R_{baud} = \frac{f_{clk}}{16 \times D}$$

where $D$ is an integer divisor and 16 is the typical oversampling factor. Behavior varies by microcontroller family, and some parts support fractional dividers or 8× oversampling.

Crystals such as 1.8432 MHz and 11.0592 MHz are popular because they divide to standard baud rates exactly. For example, 11.0592 MHz / (16 × 6) = 115,200.

**Example**

```python
def uart_divisor(f_clk, target, oversample=16):
    div = round(f_clk / (oversample * target))
    actual = f_clk / (oversample * div)
    err = (actual - target) / target * 100
    return div, actual, err

for f in (11.0592e6, 16e6, 8e6):
    div, actual, err = uart_divisor(f, 115200)
    print(f"f_clk={f/1e6:>8.4f} MHz  divisor={div}  actual={actual:.1f} baud  error={err:+.2f}%")
```

**Output**



```
f_clk=11.0592 MHz  divisor=6  actual=115200.0 baud  error=+0.00%
f_clk= 16.0000 MHz  divisor=9  actual=111111.1 baud  error=-3.55%
f_clk=  8.0000 MHz  divisor=4  actual=125000.0 baud  error=+8.51%
```

The 16 MHz case sits within the theoretical 4.76% limit but leaves little margin once the other device's own error is added. The 8 MHz case exceeds the limit, so framing errors are expected at that setting. Padding it with a better clock source, a fractional baud generator, or a lower baud rate resolves the problem.

---

### Bandwidth Limits: Nyquist and Shannon

The symbol rate, not the bit rate, determines how much channel bandwidth a signal needs.

**Nyquist limit.** For an ideal noiseless low-pass channel of bandwidth $B$ Hz, the maximum symbol rate without intersymbol interference is:

$$R_s^{max} = 2B$$

so the maximum bit rate with $M$ levels is:

$$R_b^{max} = 2B \log_2 M$$

**Shannon capacity.** For a noisy channel with signal-to-noise ratio $\mathrm{SNR}$ (linear ratio), capacity is bounded by:

$$C = B \log_2\left(1 + \mathrm{SNR}\right)$$

**Spectral efficiency** is $\eta = R_b / B$ in bit/s/Hz.

**Example**

1000BASE-T runs 125 MBd per pair. The Nyquist minimum bandwidth is $125/2 = 62.5$ MHz, which fits within the 100 MHz rating of Category 5e cabling. By using five levels and four pairs in parallel, the PHY reaches 1 Gbit/s without needing more than 100 MHz of cable bandwidth. Raising $M$ trades bandwidth for noise margin, since closer-spaced levels are harder to distinguish.

---

### Raw Rate vs Throughput vs Goodput

| Term | Meaning |
| --- | --- |
| **Gross bit rate** | All bits per second on the medium, including start/stop bits, preambles, headers, and CRC |
| **Net bit rate** | Gross rate minus physical-layer coding overhead (such as the 4B5B expansion) |
| **Throughput** | Bits per second actually delivered over a path, usually measured at one protocol layer |
| **Goodput** | Application-useful data per second, excluding all headers, retransmissions, and inter-frame gaps |

#### Modbus RTU Transaction Timing

Modbus RTU frames are delimited by silent intervals of at least 3.5 character times ($t_{3.5}$). For baud rates above 19,200 the specification fixes $t_{3.5}$ at 1.75 ms. A "Read Holding Registers" exchange for 10 registers consists of:

- Request: 8 bytes (address 1, function 1, start address 2, quantity 2, CRC 2)
- Response: $5 + 2n = 25$ bytes for $n = 10$ registers (address 1, function 1, byte count 1, data 20, CRC 2)

**Example**

```python
def char_time_us(baud, bits_per_char=11):
    return bits_per_char / baud * 1e6

def modbus_read_regs(baud, n_regs, bits_per_char=11, turnaround_us=0.0):
    t_char = char_time_us(baud, bits_per_char)
    req = 8 * t_char
    rsp = (5 + 2 * n_regs) * t_char
    t35 = 1750.0 if baud > 19200 else 3.5 * t_char
    total = req + rsp + 2 * t35 + turnaround_us
    goodput = 16 * n_regs / (total * 1e-6)
    return t_char, req, rsp, t35, total, goodput

for baud in (9600, 115200):
    t_char, req, rsp, t35, total, gp = modbus_read_regs(baud, 10)
    print(f"baud={baud}  t_char={t_char:.2f} us  request={req:.2f} us  "
          f"response={rsp:.2f} us  t3.5={t35:.2f} us  total={total:.2f} us  "
          f"goodput={gp:.1f} bit/s ({gp/baud*100:.1f}% of line rate)")
```

**Output**



```
baud=9600  t_char=1145.83 us  request=9166.67 us  response=28645.83 us  t3.5=4010.42 us  total=45833.33 us  goodput=3490.9 bit/s (36.4% of line rate)
baud=115200  t_char=95.49 us  request=763.89 us  response=2387.15 us  t3.5=1750.00 us  total=6651.04 us  goodput=24055.9 bit/s (20.9% of line rate)
```

These figures assume zero slave processing time. Real devices add turnaround delay, so actual goodput is lower. The results show that raising the baud rate 12× improved goodput only about 6.9× because fixed overhead, here the 1.75 ms gaps, becomes dominant at high speeds.

#### Ethernet Frame Efficiency

On the wire, a 100 Mbit/s Ethernet frame carries 8 bytes of preamble and start delimiter, 14 bytes of header, payload, 4 bytes of FCS, and 12 bytes of inter-frame gap:

- Minimum payload (46 bytes): wire cost = 8 + 14 + 46 + 4 + 12 = 84 bytes = 672 bits, giving 46 / 84 = 54.8% payload efficiency and a maximum of about 148,810 frames/s.
- Maximum payload (1500 bytes): wire cost = 1538 bytes, giving 1500 / 1538 = 97.5% payload efficiency.

Small cyclic process-data frames are therefore far less efficient than bulk transfers. This is one reason some industrial Ethernet protocols pack multiple devices' data into one frame.

#### CAN Frame Efficiency

A classical CAN standard-format data frame with 8 data bytes contains:

- SOF 1, identifier 11, RTR 1, IDE 1, r0 1, DLC 4, data 64, CRC 15, CRC delimiter 1, ACK 1, ACK delimiter 1, EOF 7 = **108 bits** before stuffing.
- CAN inserts a stuff bit after five consecutive identical bits across the 98 bits from SOF through CRC, adding up to 24 bits in the worst case.
- At 500 kbit/s: 108 bits = 216 µs unstuffed, up to 132 bits = 264 µs worst case, plus a 3-bit intermission (6 µs).
- Data efficiency is 64 / 108 = 59.3% before stuffing.

The CAN bit time is built from time quanta ($t_q$):

$$T_b = (1 + T_{seg1} + T_{seg2})\cdot t_q, \qquad t_q = \frac{BRP}{f_{clk}}$$

For example, with $f_{clk} = 16$ MHz and $BRP = 2$, $t_q = 125$ ns. A 16-quanta bit time gives $T_b = 2\ \mu s$, so the bit rate is 500 kbit/s. Sampling after 14 quanta places the sample point at 87.5% of the bit.

---

### Industrial Protocol Survey

| Protocol / PHY | Bit rate | Symbol / signaling rate | Line coding / modulation | Bits per symbol |
| --- | --- | --- | --- | --- |
| Modbus RTU (RS-485 UART) | 1.2 to 115.2 kbit/s typical | Equal to bit rate (baud) | NRZ, 8E1 or 8N2 | 1 |
| PROFIBUS DP (RS-485) | 9.6 kbit/s to 12 Mbit/s | Equal to bit rate | NRZ, 11-bit UART characters | 1 |
| PROFIBUS PA / FOUNDATION Fieldbus H1 | 31.25 kbit/s | 31.25 kBd (bit-cell definition) | Manchester | 1 (two half-bit elements) |
| HART | 1200 bit/s | 1200 Bd | Bell 202 binary FSK | 1 |
| IO-Link | 4.8 / 38.4 / 230.4 kbit/s (COM1 / COM2 / COM3) | Equal to bit rate | NRZ UART, 11-bit frame | 1 |
| CAN (Classical) / DeviceNet | 125 / 250 / 500 kbit/s; up to 1 Mbit/s | Equal to bit rate | NRZ with bit stuffing | 1 |
| CAN FD | Arbitration phase ≤ 1 Mbit/s; data phase commonly 2 to 8 Mbit/s (hardware dependent) | Equal to bit rate in each phase | NRZ with bit stuffing | 1 |
| 10BASE-T | 10 Mbit/s | 10 M bit cells/s (20 M half-bit elements/s) | Manchester | 1 |
| 100BASE-TX (PROFINET, EtherNet/IP, EtherCAT) | 100 Mbit/s | 125 MBd | 4B5B + MLT-3 | 0.8 |
| 1000BASE-T | 1 Gbit/s | 125 MBd per pair, 4 pairs | PAM-5 with coding | 2 per pair (8 across four pairs) |
| 10BASE-T1L (Single Pair Ethernet) | 10 Mbit/s | 7.5 MBd | PAM-3, 4B3T | ≈1.33 |
| 100BASE-T1 | 100 Mbit/s | ≈66.67 MBd | PAM-3 | 1.5 |
| IEEE 802.15.4 2.4 GHz (WirelessHART, ISA100.11a) | 250 kbit/s | 62.5 ksymbol/s (2 Mchip/s) | O-QPSK with 32-chip spreading | 4 |

Exact capabilities depend on standard revision, device, and implementation. Check the relevant specification for any design decision.

---

### Practical Measurement and Troubleshooting

**Measuring the baud rate.** On a scope or logic analyzer, find the shortest pulse on the line (a single 1 bit between zeros, or the start bit). Then $\text{baud} \approx 1 / T_{shortest}$. A measured 104 µs gives about 9,615 Bd, consistent with 9600.

**Auto-baud.** Some devices measure the start-bit width of a known pattern (such as `0x55`, which alternates 0 and 1 every bit) to infer the baud rate.

| Symptom | Likely cause |
| --- | --- |
| Garbled characters, constant framing errors | Baud rate mismatch between master and slave |
| Occasional errors only on certain byte values | Small baud error eating into the sampling margin; errors appear on patterns that accumulate drift |
| Valid data bits but frequent parity errors | Parity setting mismatch (none/even/odd) or wrong data bit count (7 vs 8) |
| Stop-bit framing errors with correct baud | 1 vs 2 stop-bit mismatch; some devices tolerate it, others do not |
| Works on short cable, fails on long cable | Intersymbol interference from cable capacitance, missing termination, or reflections |
| Slave occasionally ignores requests | Master violates the $t_{3.5}$ inter-frame gap (software timers on a loaded OS) |
| Word values nonsensical though the link is healthy | Endianness or word-order mismatch, not a PHY problem |

### Common Pitfalls

- Treating baud and bit/s as always interchangeable. They match only for binary signaling.
- Forgetting UART overhead. 9600 baud with an 11-bit frame yields about 872.7 data bytes per second at best, not 1200.
- Ignoring inter-frame gaps and turnaround time when estimating polling cycle times.
- Using "MB/s" and "Mbit/s" interchangeably.
- Assuming 32-bit register order is universal across vendors.
- Comparing Manchester-coded signaling rates without checking whether the quoted figure counts bit cells or half-bit elements.
- Setting a baud rate the clock cannot generate accurately and assuming the nominal value is exact.

---

**Key Points**

- A **bit** is the unit of information; a **byte** (octet) is 8 bits; a **symbol** is the unit of signal change.
- **Baud** is symbols per second. $R_b = R_s \log_2 M$, adjusted by the code rate when coding adds redundancy.
- In binary NRZ links such as Modbus RTU, PROFIBUS DP, and CAN, baud and bit rate are numerically equal, but this is a special case.
- UART frames add overhead (start, parity, stop), so 8E1 delivers 8 data bits per 11 line bits.
- Baud-rate error between two UARTs must stay under about 4.76% (8E1) to 5.26% (8N1) in theory. Aim well below that in practice.
- Symbol rate, not bit rate, sets the required channel bandwidth (Nyquist: $R_s \le 2B$).
- Gross rate, throughput, and goodput differ. Inter-frame gaps, headers, CRCs, and encoding all reduce usable data rate.
- Bit order on the wire (LSB-first for UART and Ethernet octets, MSB-first for CAN) and byte/word order (big-endian Modbus registers, vendor-specific 32-bit layouts) are separate concerns from baud rate.

**Conclusion**

Bits and bytes describe information, while baud and symbol rate describe the physical signaling used to carry it. In simple RS-485 serial links the two coincide numerically, which hides the distinction. In industrial Ethernet, Single Pair Ethernet, and wireless PHYs, line codes and multi-level modulation separate them. Correct configuration and performance estimation require tracking the whole chain: payload bytes, framing overhead, coding expansion, symbol rate, and finally bandwidth. Matching baud, frame format, and byte order on both ends of a link prevents the most common commissioning problems.

**Related Topics**

- Line coding schemes: NRZ, NRZI, Manchester, 4B5B, MLT-3, PAM-3, PAM-5
- RS-232, RS-422, and RS-485 electrical characteristics and termination
- Synchronous vs asynchronous serial communication and clock recovery
- Error detection: parity, checksum, LRC, CRC-16, and CRC-32
- Modulation techniques: ASK, FSK, PSK, QAM, and O-QPSK
- Channel capacity, signal-to-noise ratio, and eye diagrams
- Industrial Ethernet determinism, cycle times, and frame efficiency
- CAN bit timing, synchronization, and bit stuffing in detail
- Endianness handling and register mapping across PLC and device vendors