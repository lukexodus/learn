## UART Frame Format: Start, Data, Parity, and Stop Bits


### Overview

A **UART** (Universal Asynchronous Receiver/Transmitter) converts parallel bytes into a serial bit stream and back. It is **asynchronous**: there is no shared clock line. Transmitter and receiver each use their own local clock, configured to the same nominal **baud rate**, and the receiver re-synchronizes on every character using a **start bit**. Each byte (or "character") is wrapped in a **frame** consisting of:

1. An idle line level (Mark, logic 1) between frames
2. One **start bit** (Space, logic 0)
3. **5 to 9 data bits**, transmitted **least significant bit (LSB) first**
4. An optional **parity bit**
5. **1, 1.5 or 2 stop bits** (Mark, logic 1)

The UART defines framing at the logic level only. The voltage representation is supplied by a separate physical layer such as TTL/CMOS, RS-232, RS-422, RS-485, a 20 mA current loop, or a USB-UART bridge. Each of these may invert or level-shift the logic signal, but the frame structure is the same.

**Key Points**

- Idle = logic 1 (Mark). Start bit = logic 0 (Space). Stop bit = logic 1 (Mark).
- Data is sent **LSB first**. Multi-byte numeric values have no inherent byte order, which the upper-layer protocol must define.
- The common notation **8N1** means 8 data bits, No parity, 1 stop bit. Others include 8E1, 8O1, 7E1, 7E2 and 8N2.
- The falling edge from idle to the start bit is the receiver's only timing reference for the frame.
- A frame of 8N1 contains 10 bits, so the maximum payload throughput is 80% of the raw bit rate.
- Parity detects single-bit errors only. It cannot correct errors and misses any even number of flipped bits.
- Baud rate tolerance between the two ends is typically limited to a few percent. Exact limits depend on the UART's sampling scheme and frame length.
- Hardware details such as oversampling factor, 9-bit mode and error flags vary by device. Check the datasheet of the specific UART.

### Frame Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 260" width="800" height="260" font-family="sans-serif" font-size="12">
<text x="400" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">UART Frame, 8E1, Sending 0x41 (svg_diagram)</text>
<g stroke="#888888" stroke-width="1" stroke-dasharray="3 4">
<line x1="100" y1="45" x2="100" y2="175" />
<line x1="150" y1="45" x2="150" y2="175" />
<line x1="200" y1="45" x2="200" y2="175" />
<line x1="250" y1="45" x2="250" y2="175" />
<line x1="300" y1="45" x2="300" y2="175" />
<line x1="350" y1="45" x2="350" y2="175" />
<line x1="400" y1="45" x2="400" y2="175" />
<line x1="450" y1="45" x2="450" y2="175" />
<line x1="500" y1="45" x2="500" y2="175" />
<line x1="550" y1="45" x2="550" y2="175" />
<line x1="600" y1="45" x2="600" y2="175" />
<line x1="650" y1="45" x2="650" y2="175" />
</g>
<path d="M40,80 L100,80 L100,150 L150,150 L150,80 L200,80 L200,150 L450,150 L450,80 L500,80 L500,150 L550,150 L550,80 L650,80 L650,80 L740,80" fill="none" stroke="#2b6cb0" stroke-width="2.5" />
<g fill="currentColor" text-anchor="middle" font-size="11">
<text x="70" y="62">Idle</text>
<text x="125" y="62">Start</text>
<text x="175" y="62">D0=1</text>
<text x="225" y="62">D1=0</text>
<text x="275" y="62">D2=0</text>
<text x="325" y="62">D3=0</text>
<text x="375" y="62">D4=0</text>
<text x="425" y="62">D5=0</text>
<text x="475" y="62">D6=1</text>
<text x="525" y="62">D7=0</text>
<text x="575" y="62">P=0</text>
<text x="625" y="62">Stop</text>
<text x="700" y="62">Idle</text>
</g>
<g fill="currentColor" font-size="11" text-anchor="end">
<text x="34" y="84">1 (Mark)</text>
<text x="34" y="154">0 (Space)</text>
</g>
<text x="400" y="205" text-anchor="middle" fill="currentColor" font-size="11">0x41 = 0100 0001. Sent LSB first: 1,0,0,0,0,0,1,0. Two 1s in the data, so even parity bit = 0.</text>
<text x="400" y="225" text-anchor="middle" fill="currentColor" font-size="11">Logic level shown (TTL polarity). RS-232 drivers invert it to negative voltage for Mark.</text>
</svg>

Note that in the drawing the data bits D0 to D7 correspond to 0x41 = binary `01000001`, with D0 = 1 and D6 = 1. The line is high between frames and goes low for the start bit.

#### Frame Timing in Bit Times

| Element | Duration | Level |
| --- | --- | --- |
| Idle | Any length ≥ 0 | 1 |
| Start bit | 1 bit time | 0 |
| Data bits | 5 to 9 bit times (8 typical) | Data value, LSB first |
| Parity bit (optional) | 1 bit time | Computed |
| Stop bit(s) | 1, 1.5 or 2 bit times | 1 |

The bit time is the inverse of the baud rate.

$$T_{\text{bit}} = \frac{1}{\text{baud}}$$

For a frame with $D$ data bits, $P \in \{0,1\}$ parity bits and $S$ stop bits, the number of bits per frame is

$$N_{\text{frame}} = 1 + D + P + S$$

### Start Bit

The start bit is a single bit time of logic 0 that marks the beginning of a character. Because the idle state is 1, a high-to-low transition signals that a frame has begun.

The receiver uses it for two purposes:

1. **Detection.** The falling edge tells the receiver that a character is arriving.
2. **Synchronization.** The receiver restarts its bit timing from that edge. It then samples each subsequent bit near its center. Any frequency difference between the two clocks accumulates only over the length of one frame and is cleared by the next start bit.

#### Mid-Bit Sampling and Oversampling

Most UARTs run an internal sampling clock at **16×** (or sometimes 8× or 4×) the baud rate. The receiver:

1. Detects the falling edge.
2. Counts 8 sampling ticks (half a bit at 16×) and re-checks that the line is still low. This validates the start bit and rejects short glitches.
3. Counts 16 ticks to the middle of each following bit and samples there. Many designs take the majority of three samples around the center for noise immunity [Unverified for a specific part, check the datasheet].

```mermaid
flowchart TD
    A[Line idle at 1] --> B{Falling edge detected?}
    B -- No --> A
    B -- Yes --> C[Wait half a bit time]
    C --> D{Line still 0?}
    D -- No --> A
    D -- Yes --> E[Valid start bit: wait one full bit time]
    E --> F[Sample data bit at mid-bit, shift into register]
    F --> G{All data bits received?}
    G -- No --> E
    G -- Yes --> H{Parity enabled?}
    H -- Yes --> I[Sample parity bit and check]
    H -- No --> J[Sample stop bit]
    I --> J
    J --> K{Stop bit = 1?}
    K -- Yes --> L[Frame OK: transfer byte to receive buffer]
    K -- No --> M[Framing error flag]
    L --> A
    M --> A
```

### Data Bits

The data field carries the payload, **LSB first**. Typical word lengths:

| Data bits | Typical use |
| --- | --- |
| 5 | Baudot teleprinter codes |
| 6 | Legacy equipment |
| 7 | ASCII text (7-bit codes), usually with parity |
| 8 | Binary data and 8-bit character sets (the dominant choice) |
| 9 | Address/data marking in multiprocessor protocols (device dependent) |

**Example: bit order**

To send the letter `K` (0x4B = `0100 1011`) the line carries the bits in this order: start 0, then D0 to D7 = 1, 1, 0, 1, 0, 0, 1, 0, then the optional parity bit and the stop bit. The LSB (`1`) goes out first, and the MSB (`0`) goes out last.

The statement "LSB first" is a property of the UART, not of the data. If a protocol needs MSB-first order (for instance some legacy devices or bit-banged protocols), the software must reverse the bits before transmission or after reception.

#### 9-Bit Mode

Some UARTs support a ninth data bit. In **multiprocessor communication** mode this bit marks a frame as an **address** (bit = 1) or **data** (bit = 0). Slaves ignore data frames until they receive their own address, which reduces interrupt load on a multidrop bus. This is a device-specific feature, and the exact behavior differs between microcontroller families.

### Parity Bit

The parity bit is an optional single-bit check placed after the data bits.

| Setting | Rule | Parity bit value |
| --- | --- | --- |
| **None (N)** | No parity bit sent | Not present |
| **Even (E)** | Total number of 1s in data plus parity is even | Makes the count even |
| **Odd (O)** | Total number of 1s in data plus parity is odd | Makes the count odd |
| **Mark (M)** | Parity bit always 1 | Fixed at 1 |
| **Space (S)** | Parity bit always 0 | Fixed at 0 |

For even parity, the parity bit is the XOR of the data bits:

$$P_{\text{even}} = d_0 \oplus d_1 \oplus \cdots \oplus d_{n-1}, \qquad P_{\text{odd}} = \overline{P_{\text{even}}}$$

**Example 1**

Data `0x41` = `01000001` contains two 1s. Even parity gives $P = 0$ (the count stays 2, which is even), and odd parity gives $P = 1$.

**Example 2**

Data `0x7F` = `01111111` contains seven 1s. Even parity gives $P = 1$ (to make eight), and odd parity gives $P = 0$.

#### Error Detection Capability

- A **single-bit error** in the data or parity bit changes the parity and is detected.
- Any **odd** number of flipped bits is detected.
- Any **even** number of flipped bits (2, 4, …) leaves the parity unchanged and is **not** detected.
- Parity cannot locate or correct an error, and it does not detect framing or baud-rate mismatches that corrupt multiple bits.

Probability of an undetected error, under the simplifying assumption of independent bit errors with probability $p$ per bit and a frame of $n$ protected bits (data plus parity), is dominated by two-bit errors:

$$P_{\text{undetected}} \approx \binom{n}{2} p^{2}$$

**Example**

For $p = 10^{-4}$ and $n = 9$, $\binom{9}{2} = 36$, so $P_{\text{undetected}} \approx 36 \times 10^{-8} = 3.6\times 10^{-7}$ per frame. Meanwhile the probability of at least one bit error is about $9 \times 10^{-4}$. Parity therefore catches the vast majority of random errors, but real links see burst errors, for which parity is weaker. Protocols that need stronger protection add a checksum or a CRC at a higher layer (for example the CRC-16 in Modbus RTU, which still frequently runs on 8E1 or 8N2 UART frames).

#### Choosing Parity

- **Even or odd parity** is used in text-oriented and legacy protocols (7E1 is common with ASCII). Some protocols mandate one of them.
- **No parity (8N1)** is the norm in modern binary protocols and when the upper layer provides a CRC.
- **Mark and space parity** are sometimes used as an additional marker or to emulate a ninth address bit in UARTs without 9-bit mode. The receiver reads the parity error flag to tell address frames from data frames, a technique that is fragile, and it varies with the hardware.
- Modbus RTU specifies **8E1** as the default and accepts 8O1 and 8N2 (when no parity is used, two stop bits keep the frame at 11 bits).

### Stop Bits

The stop bit returns the line to logic 1 and gives the receiver a defined point to check that framing is correct. It also guarantees that the next start bit produces a falling edge.

| Stop bits | Use |
| --- | --- |
| **1** | Default for most modern links |
| **1.5** | Used with 5 data bits (Baudot), a legacy teleprinter convention |
| **2** | Gives the receiver extra time to process each character, or helps with slightly mismatched clocks. Used on slow legacy equipment and in Modbus RTU when no parity is used |

If the receiver samples the stop bit and finds 0 instead of 1, it signals a **framing error**. Typical causes are a baud-rate mismatch, wrong data-bit count, line noise, or a break condition.

A longer stop period does not change the receiver's reading of the data, but it lowers throughput. The extra stop time also lets a transmitter that runs slightly faster than the receiver "wait" for the receiver to catch up. The idle level between frames is the same as the stop bit, so an additional idle gap has the same electrical effect as a longer stop bit.

### Common Frame Formats

| Format | Bits per frame | Payload efficiency (data bits ÷ frame bits) | Typical use |
| --- | --- | --- | --- |
| 8N1 | 10 | 80% | Most modern embedded and PC serial links |
| 8N2 | 11 | 72.7% | Modbus RTU without parity |
| 8E1 | 11 | 72.7% | Modbus RTU default, industrial devices |
| 8O1 | 11 | 72.7% | Alternative with odd parity |
| 7E1 | 10 | 70% | ASCII terminals and legacy instruments |
| 7E2 | 11 | 63.6% | Legacy ASCII equipment |
| 5N1.5 | 7.5 | 66.7% | Baudot teleprinter |
| 9N1 | 11 | 81.8% (9 payload bits) | Multiprocessor address/data mode |

### Throughput and Timing Calculations

**Character rate and effective data rate**

$$\text{Characters per second} = \frac{\text{baud}}{N_{\text{frame}}}$$



$$\text{Payload rate (bits/s)} = \frac{\text{baud} \times D}{N_{\text{frame}}}$$

**Example 1: 115 200 baud, 8N1**

$$N_{\text{frame}} = 10, \qquad \frac{115\,200}{10} = 11\,520\ \text{characters/s}$$



$$T_{\text{bit}} = \frac{1}{115\,200} \approx 8.68\ \mu\text{s}, \qquad T_{\text{char}} = 86.8\ \mu\text{s}$$

**Example 2: 9 600 baud, 8E1**

$$N_{\text{frame}} = 11, \qquad \frac{9600}{11} \approx 872.7\ \text{characters/s}$$



$$T_{\text{char}} = \frac{11}{9600} \approx 1.146\ \text{ms}$$

**Example 3: transferring 1 KiB (1024 bytes) at 38 400 baud, 8N1**

$$t = \frac{1024 \times 10}{38\,400} \approx 0.267\ \text{s}$$

Software overhead, inter-character gaps and protocol framing add to this, so the real transfer time is longer than the ideal figure.

### Baud Rate Accuracy and Clock Tolerance

Because there is no shared clock, a mismatch between transmitter and receiver clocks makes the receiver's sampling point drift across the frame. Sampling begins mid-start-bit and must stay within the correct bit when it reaches the **last sampled bit** (normally the stop bit).

For a frame of $N$ bits, the sampling instant of the last bit is $N - 0.5$ bit times after the start edge. A total timing error of up to $\pm 0.5$ bit time is tolerable in the ideal case, so

$$\left|\Delta\right| \times (N - 0.5) \lesssim 0.5 \quad\Rightarrow\quad \Delta_{\max} \approx \frac{0.5}{N - 0.5}$$

where $\Delta$ is the fractional difference between the two baud rates. For a 10-bit frame this gives $\Delta_{\max} \approx 0.5/9.5 \approx 5.3\%$. Real receivers lose margin to edge distortion, sampling granularity and jitter, so the practical combined error budget is usually quoted as about **±2% to ±3%** (about ±1% to ±1.5% per device if both contribute equally) [Unverified: varies by UART and oversampling].

**Example: baud-rate divisor error**

A microcontroller with a 16 MHz clock and a 16× oversampling UART uses the divisor

$$\text{divisor} = \text{round}\!\left(\frac{f_{\text{clk}}}{16 \times \text{baud}}\right)$$

For 115 200 baud: $\dfrac{16\,000\,000}{16 \times 115\,200} = 8.68 \to 9$ (rounded).

$$\text{actual baud} = \frac{16\,000\,000}{16 \times 9} \approx 111\,111, \qquad \text{error} = \frac{111\,111 - 115\,200}{115\,200} \approx -3.55\%$$

An error of about −3.5% is too large for reliable operation if the other end is exact. Common fixes are choosing a crystal with a better integer ratio (for example 14.7456 MHz, which divides evenly into standard rates), using a UART with a fractional baud rate generator, or using the double-speed (8× oversampling) mode where available.

### Special Line Conditions

#### Break

A **break** is a line held at logic 0 for longer than one full frame time (start, data, parity and stop). The receiver reads all zeros and finds a stop bit equal to 0. UARTs usually report it as a **break detect** (and often also a framing error). Uses of break include signaling attention, resetting a remote device, autobaud triggers, and (in LIN) frame synchronization. A disconnected or open line in a current loop also appears as a continuous space (break).

#### Idle and Mark

Between frames the transmitter holds the line at logic 1. A transmitter that has not been enabled, or a line with a broken connection, may float, which can cause spurious start bits unless a pull-up or fail-safe bias is present.

#### Autobaud

Some devices measure the width of a known first character (for example `0x55` or `0x0D`) to calculate the baud rate. This exploits the fact that `0x55` = `01010101` produces a regular pattern of single-bit-wide pulses after the start bit.

### Receive Errors

UARTs typically expose status flags for faulty reception.

| Error | Cause | Detection |
| --- | --- | --- |
| **Parity error** | Received parity bit disagrees with the computed parity | Parity check fails |
| **Framing error** | Stop bit sampled as 0 | Stop bit check fails |
| **Overrun error** | New character completed before the previous one was read from the receive register or FIFO | Software or DMA too slow, buffer full |
| **Break detect** | Line low for a whole frame | All-zero frame with stop bit 0 |
| **Noise error** | Samples within a bit disagree (on UARTs with multi-sample voting) | Oversampling comparison |

Firmware should read the status flags together with the data register, because reading data often clears the flags. A frame flagged with an error should be discarded or handled by the protocol's recovery path.

### Python Sketch: Frame Encoder and Decoder

This teaching model builds the bit sequence of a UART frame, including parity, and decodes it back while reporting parity and framing errors. It works at the logic level (idle = 1) and assumes ideal timing.

```python
def parity_bit(data: int, nbits: int, mode: str) -> int:
    ones = bin(data & ((1 \<\< nbits) - 1)).count("1")
    if mode == "E":
        return ones % 2            # makes total number of 1s even
    if mode == "O":
        return 1 - (ones % 2)      # makes total number of 1s odd
    if mode == "M":
        return 1
    if mode == "S":
        return 0
    raise ValueError("mode must be E, O, M or S")

def encode(data: int, nbits=8, parity="N", stop=1):
    bits = [0]                                       # start bit
    bits += [(data \>\> i) & 1 for i in range(nbits)]  # LSB first
    if parity != "N":
        bits.append(parity_bit(data, nbits, parity))
    bits += [1] * stop                               # stop bit(s)
    return bits

def decode(bits, nbits=8, parity="N", stop=1):
    if bits[0] != 0:
        raise ValueError("no start bit")
    data = sum(bits[1 + i] << i for i in range(nbits))
    pos = 1 + nbits
    parity_ok = True
    if parity != "N":
        parity_ok = bits[pos] == parity_bit(data, nbits, parity)
        pos += 1
    framing_ok = all(b == 1 for b in bits[pos:pos + stop])
    return data, parity_ok, framing_ok

for byte, fmt in [(0x41, "E"), (0x7F, "E"), (0x7F, "O"), (0x4B, "N")]:
    f = encode(byte, 8, fmt)
    print(f"0x{byte:02X} 8{fmt}1 -> {''.join(map(str, f))}")

# Corrupt one data bit to show parity detection
f = encode(0x41, 8, "E")
f[3] ^= 1
print("corrupted:", decode(f, 8, "E"))
```

**Output**

```plaintext
0x41 8E1 -> 01000001001
0x7F 8E1 -> 01111111111
0x7F 8O1 -> 01111111001
0x4B 8N1 -> 0110100101
corrupted: (69, False, True)
```

The first output line reads as: start `0`, data bits `10000010` (LSB first), parity `0`, stop `1`. Corrupting data bit D2 changes the decoded value to 0x45 (decimal 69) and the parity check fails, while the stop bit remains valid, so the framing check passes.

### Hardware and Firmware Practice

- **Configuration registers.** UART peripherals expose a line control register (data bits, parity, stop bits) and a baud-rate divisor. Both ends must be configured identically.
- **FIFOs and DMA.** Many UARTs have transmit and receive FIFOs (for example 16 bytes), and interrupts or DMA reduce overrun risk at higher baud rates.
- **Flow control.** Hardware (RTS/CTS) or software (XON/XOFF) flow control prevents buffer overruns when the receiver cannot keep up.
- **Inter-character and inter-frame gaps.** Protocols such as Modbus RTU use silent intervals measured in character times to delimit messages, so $T_{\text{char}}$ calculated from the actual frame length (10 or 11 bits) matters.
- **Level conversion.** The UART logic signal is TTL or CMOS. For RS-232, RS-485 and current loops, add the appropriate transceiver. A TTL-level adapter connected directly to RS-232 equipment can damage hardware.
- **Voltage polarity.** Check whether a converter inverts the logic. For example, RS-232 uses negative voltage for logic 1, which a line driver such as the MAX232 family converts back and forth.

### Practical Example: Diagnosing Garbled Output

A technician connects a laptop to a legacy instrument and sees garbage characters.

1. **Check the documentation.** The instrument manual says 9600 baud, 7E1. The terminal is set to 9600 8N1.
2. **Predict the symptom.** With the terminal set to 8 data bits and no parity, it treats the instrument's parity bit as the eighth data bit. For ASCII characters whose parity bit is 1 (an odd number of data 1s with even parity), the received byte has its high bit set, so those characters appear as extended-ASCII symbols while the others look normal. The output is therefore partially garbled.
3. **Fix the settings.** Set the terminal to 7E1 (or 8N1 with the parity bit stripped, if the terminal has such an option).
4. **Verify.** Characters now display correctly, and the terminal's parity error counter stays at zero.

If the baud rate were wrong as well, nearly every character would show a framing error or random symbols, because the stop bit would be sampled at the wrong instant.

**Example: confirming the format on a scope**

For the character `A` (0x41) in 7E1, the line shows: start (low), data 1 0 0 0 0 0 1 (LSB first), even-parity bit 0, then stop (high), for 10 bits in total. Measuring the width of one bit on the scope confirms the baud rate, which should equal $1/T_{\text{bit}}$.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Random or garbled characters | Baud rate mismatch | Measure the bit width on a scope and compare with the configured baud rate |
| Correct for some characters, wrong for others | Parity or data-bit mismatch (7 vs 8 bits) | Verify data bits and parity at both ends |
| Frequent framing errors | Wrong stop-bit count, baud error, noise, or break condition | Check stop bits and the baud-rate divisor error, and inspect the signal |
| Parity errors on every frame | Even/odd setting differs between devices | Match the parity mode |
| Parity errors only occasionally | Noise or marginal signal | Examine the line, termination, grounding and cable length |
| Lost characters at high baud | Overrun because software or FIFO is too slow | Enable FIFO, use DMA or interrupts, add flow control |
| Spurious characters on an idle line | Floating input, missing pull-up or fail-safe bias | Add a pull-up on TTL RX, or fail-safe biasing on RS-485 |
| Data inverted or all zeros | Polarity mismatch from a converter, or the line held in break | Check logic inversion and whether the transmitter holds the line low |
| Works at 9600, fails at 115 200 | Baud-rate divisor error, cable length or transceiver speed limit | Compute the actual baud rate error and check the transceiver specification |
| Last byte of a transmission corrupted (RS-485) | Driver disabled before the final stop bit completed | Wait for the transmit-complete flag before releasing the direction pin |

### Design Guidelines

- Use **8N1** by default for binary protocols, unless the protocol or equipment requires parity.
- Add parity or a CRC when the link is exposed to noise. For serious data integrity use a CRC or checksum at the protocol layer, as parity alone is weak.
- Select clock sources and divisors that keep the combined baud-rate error well under 2%, and verify the actual error for each baud rate used.
- Match **all four parameters** (baud rate, data bits, parity, stop bits) at both ends, and document them for every port.
- Compute $T_{\text{char}}$ from the true frame length when setting protocol timeouts and inter-frame gaps.
- Read the UART status flags and handle parity, framing and overrun errors in firmware.
- Provide defined idle levels with pull-ups or bias networks so floating lines do not generate false frames.
- Use hardware flow control or DMA when running at high baud rates with limited buffers.

### Conclusion

A UART frame wraps each character in a start bit, 5 to 9 data bits sent LSB first, an optional parity bit and one or more stop bits, with the idle line held at logic 1. The start bit's falling edge lets two independent clocks stay synchronized within each frame, mid-bit sampling provides noise tolerance, the parity bit offers basic single-bit error detection and the stop bit verifies framing and restores the idle level. Reliable operation depends on identical frame settings at both ends, a baud-rate error that stays within a few percent, and firmware that checks the status flags. The frame format is independent of the physical layer, so the same structure applies whether the UART signal drives a TTL pin, an RS-232 line, an RS-485 bus or a current loop.

**Related Topics**

- UART baud rate generation, fractional dividers and oversampling
- RS-232, RS-422 and RS-485 physical layers for UART signals
- UART FIFOs, interrupts and DMA-driven reception
- Hardware and software flow control: RTS/CTS and XON/XOFF
- Error detection codes: parity, checksums and CRC
- Modbus RTU framing and inter-frame timing
- 9-bit multiprocessor mode and address/data discrimination
- Break detection, autobaud and LIN synchronization
- Synchronous serial alternatives: SPI, I2C and USART synchronous mode
- Logic analyzer and oscilloscope decoding of UART signals