## Synchronous vs Asynchronous Transmission


### Overview

**Synchronous and asynchronous transmission** are two strategies for letting a receiver know *when* to sample the incoming signal and *where* each unit of data begins and ends. The choice affects efficiency, timing tolerance, hardware cost, and the maximum practical speed of a link. In industrial networks it appears in every layer of the stack: from RS-232/RS-485 serial lines connecting PLCs and drives, to Ethernet-based fieldbuses, to clock-distributed telecom carriers on leased lines.

**Learning Path**

1. We need the prerequisites first because both techniques are answers to one underlying problem: the receiver has its own clock, which never exactly matches the sender's clock.
2. We learn asynchronous transmission first because it solves the problem in the most visible way (marking every character with start and stop bits), so the problem and the solution are easy to see together.
3. We learn synchronous transmission second because it solves the same problem more efficiently, but requires new ideas (frames, preambles, clock recovery, and transparency).
4. We compare them last, once both mechanisms are concrete.

**Prerequisites**

| Concept | Refresher |
| --- | --- |
| Bit | A single binary value, 0 or 1. |
| Bit rate | Number of bits sent per second (bit/s). |
| Baud (symbol rate) | Number of signal changes (symbols) per second. For simple two-level signaling, baud equals bit rate. |
| Bit time | Duration of one bit: $T_b = 1/R$, where $R$ is the bit rate. At 9600 bit/s, $T_b \approx 104.17\ \mu s$. |
| Clock | An oscillator that ticks at a fixed rate and determines when a device sends or samples bits. |
| Sampling | Reading the line level at a chosen instant. The best instant is the middle of a bit time, where the level is most stable. |
| Line idle | The state of the line when nobody is sending. |
| Frame | A group of bits sent as one unit with a defined beginning and end. |

**Checkpoint (Prerequisites).**

1. What is the bit time at 115 200 bit/s? Answer: $1/115200 \approx 8.68\ \mu s$.
2. Why sample in the middle of a bit time rather than at its edge? Answer: signal levels change at the edges, so the middle is the most stable and least affected by timing error.

---

### The Core Problem: Clock Mismatch

#### A Concrete Picture

Imagine two people tapping out a message on a table. The sender taps at 10 taps per second by their own watch. The listener counts taps using a different watch that runs 1% fast. After 100 taps, the listener has drifted by a full tap and is now counting the wrong tap as the 100th. This accumulated error is the central difficulty.

#### Technical Statement

No two oscillators have exactly the same frequency. Crystal oscillators are typically specified in **parts per million (ppm)**, meaning a fractional frequency error. A $\pm 50$ ppm crystal may be off by $50 \times 10^{-6}$ of its nominal frequency.

If the sender and receiver clocks differ by a relative error $\epsilon$, then after $n$ bit times the receiver's sampling point has drifted by:

$$\Delta t = n\,\epsilon\,T_b$$

Expressed as a fraction of one bit time, the drift is $n\epsilon$. Correct sampling is lost once this drift exceeds about half a bit time (the sampling point moves out of the stable middle region and past the bit boundary), so the number of bits that can be received without resynchronization is limited by:

$$n_{max} \approx \frac{0.5}{\epsilon}$$

**Example.** Two devices with crystals at $\pm 50$ ppm each can differ by up to 100 ppm in the worst case, so $\epsilon = 100 \times 10^{-6} = 10^{-4}$.

$$n_{max} \approx \frac{0.5}{10^{-4}} = 5000 \text{ bits}$$

In theory, a receiver could go about 5000 bits without resynchronization. Real receivers have additional error sources such as edge jitter, noise, and signal distortion, so practical limits are much lower. [Inference] The usable margin in a real link depends on the transceiver and cable quality, so the figure above is a theoretical ceiling rather than a design value.

The two techniques differ in how they cope:

- **Asynchronous:** resynchronize frequently, at the start of every short character.
- **Synchronous:** keep the receiver's clock locked to the sender's, either through a separate clock line or by recovering the clock from the data signal itself.

```mermaid
flowchart TD
    P["Problem: sender and receiver clocks differ"] --> A["Asynchronous"]
    P --> S["Synchronous"]
    A --> A1["Resync at every character"]
    A1 --> A2["Start bit and stop bit(s)"]
    S --> S1["Keep clocks locked"]
    S1 --> S2["Separate clock line"]
    S1 --> S3["Clock recovered from data"]
    S3 --> S4["Line coding and PLL"]
    S --> S5["Mark frame boundaries"]
    S5 --> S6["Sync characters or flags"]
```

---

### Asynchronous Transmission

#### Principle

In asynchronous transmission, data is sent as individual **characters** (typically 5 to 8 data bits), with no shared clock and no fixed timing relationship *between* characters. The line idles at a defined level between characters. Each character carries its own framing, so the receiver can resynchronize at the start of every character.

"Asynchronous" means there is no continuous clock synchronization between sender and receiver. The two sides must still agree beforehand on the bit rate and character format, and each uses its own local clock for the duration of one character.

#### Character Frame Structure

A standard asynchronous character (as used by UART-based serial links) contains:

1. **Idle state:** the line rests at logic 1 (called the **mark** state in RS-232 terminology).
2. **Start bit:** a single 0 bit (the **space** state). The transition from idle (1) to 0 tells the receiver that a character is beginning.
3. **Data bits:** 5, 6, 7, or 8 bits, sent **least significant bit (LSB) first**.
4. **Optional parity bit:** an error-detection bit (even, odd, mark, or space parity, or none).
5. **Stop bit(s):** 1, 1.5, or 2 bits at logic 1. These return the line to idle and guarantee that the next start bit produces a 1-to-0 edge.

Abbreviated formats are written as data-parity-stop. For example, **8N1** means 8 data bits, no parity, 1 stop bit. **7E1** means 7 data bits, even parity, 1 stop bit.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" width="760" height="260" role="img" aria-label="Asynchronous 8N1 character frame (svg_diagram)">
<title>Asynchronous 8N1 Character Frame (svg_diagram)</title>
<rect width="760" height="260" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Asynchronous 8N1 Frame, Byte 0x41 ('A') (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">
<text x="85" y="58">Idle</text>
<text x="145" y="58" fill="#b3261e" font-weight="bold">Start</text>
<text x="205" y="58">D0</text>
<text x="265" y="58">D1</text>
<text x="325" y="58">D2</text>
<text x="385" y="58">D3</text>
<text x="445" y="58">D4</text>
<text x="505" y="58">D5</text>
<text x="565" y="58">D6</text>
<text x="625" y="58">D7</text>
<text x="685" y="58" fill="#2e7d32" font-weight="bold">Stop</text>
<text x="85" y="76" fill="#444444">1</text>
<text x="145" y="76" fill="#b3261e">0</text>
<text x="205" y="76" fill="#1f5fa6">1</text>
<text x="265" y="76" fill="#1f5fa6">0</text>
<text x="325" y="76" fill="#1f5fa6">0</text>
<text x="385" y="76" fill="#1f5fa6">0</text>
<text x="445" y="76" fill="#1f5fa6">0</text>
<text x="505" y="76" fill="#1f5fa6">0</text>
<text x="565" y="76" fill="#1f5fa6">1</text>
<text x="625" y="76" fill="#1f5fa6">0</text>
<text x="685" y="76" fill="#2e7d32">1</text>
</g>
<g stroke="#cccccc" stroke-width="1" stroke-dasharray="3 3">
<line x1="115" y1="84" x2="115" y2="190" />
<line x1="175" y1="84" x2="175" y2="190" />
<line x1="235" y1="84" x2="235" y2="190" />
<line x1="295" y1="84" x2="295" y2="190" />
<line x1="355" y1="84" x2="355" y2="190" />
<line x1="415" y1="84" x2="415" y2="190" />
<line x1="475" y1="84" x2="475" y2="190" />
<line x1="535" y1="84" x2="535" y2="190" />
<line x1="595" y1="84" x2="595" y2="190" />
<line x1="655" y1="84" x2="655" y2="190" />
<line x1="715" y1="84" x2="715" y2="190" />
</g>
<polyline fill="none" stroke="#1f5fa6" stroke-width="3" points="55,100 115,100 115,170 175,170 175,100 235,100 235,170 355,170 355,170 535,170 535,170 595,170 595,100 655,100 655,170 655,170 715,170 715,100 745,100" />
<text x="40" y="104" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">1</text>
<text x="40" y="174" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">0</text>
<g stroke="#c2570c" stroke-width="2">
<line x1="145" y1="178" x2="145" y2="196" />
</g>
<text x="145" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c2570c">Sample at mid-bit</text>
<text x="380" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Data 0x41 = 01000001, sent LSB first: 1,0,0,0,0,0,1,0</text>
</svg>

Note: in the waveform above the line is high at idle, drops to 0 for the start bit, then follows the data bits LSB first, and returns high for the stop bit. Consecutive bits with the same value show as an unbroken level.

#### Receiver Operation

A UART receiver typically oversamples the line at 16 times the bit rate (a common but not universal choice):

1. Wait for the line to fall from 1 to 0 (start-bit edge).
2. Count 8 oversample ticks (half a bit time) and verify that the line is still 0. This rejects short noise glitches.
3. From that point, sample once every 16 ticks (one bit time), which places each sample near the middle of its bit.
4. After the data bits (and parity bit if present), check that the stop bit is 1. If it is 0, report a **framing error**.
5. Return to idle detection.

Because resynchronization occurs at the start bit of every character, the clock error only accumulates over one character, about 10 bit times, not thousands.

#### Timing Tolerance

For an 8N1 frame (10 bits total: 1 start, 8 data, 1 stop), the receiver samples the last bit (the stop bit) at nominal time $9.5\,T_b$ after the start-bit edge. A relative clock error $\epsilon$ shifts this sample time by $9.5\,\epsilon\,T_b$. To remain within the stop bit (a worst-case drift limit of $0.5\,T_b$):

$$9.5\,\epsilon \le 0.5 \quad\Rightarrow\quad \epsilon \le \frac{0.5}{9.5} \approx 5.3\%$$

This is the idealized tolerance for a clean signal. Practical designs budget well below this, often a few percent, to leave margin for edge distortion and sampling jitter. [Inference] Typical vendor guidance of around 2% to 3% total mismatch reflects such margin, but the exact figure varies by device and should be checked against the datasheet.

**Example.** A microcontroller UART generates 115 200 bit/s from a 16 MHz clock by integer division. The divisor is $16\,000\,000 / (16 \times 115\,200) = 8.68$, which rounds to 9. The actual rate is:

$$\frac{16\,000\,000}{16 \times 9} = 111\,111 \text{ bit/s}$$

Baud error:

$$\frac{111\,111 - 115\,200}{115\,200} \approx -3.55\%$$

This exceeds a comfortable margin, so communication at this setting may produce framing errors, especially against a device with an error in the opposite direction. This is why firmware designers choose crystal frequencies such as 11.0592 MHz or 18.432 MHz, which divide evenly into standard baud rates.

#### Efficiency

Overhead per character in an 8N1 frame is 2 bits out of 10, so:

$$\eta = \frac{\text{data bits}}{\text{total bits per character}} = \frac{8}{10} = 80\%$$

With parity and 2 stop bits (8E2), the frame is 12 bits and:

$$\eta = \frac{8}{12} \approx 66.7\%$$

The effective throughput for a given line rate $R$ is $R \times \eta$. At 9600 bit/s with 8N1, the maximum payload rate is $9600 \times 0.8 = 7680$ bit/s, which is 960 bytes/s.

Additional idle time between characters (gaps) reduces throughput further.

#### Worked Example: Encoding and Decoding a Frame

**Example.** Send the ASCII character `A` (0x41 = `01000001`) using 8N1.

1. Write the bits MSB to LSB: `0 1 0 0 0 0 0 1`.
2. Reverse for LSB-first order: `1 0 0 0 0 0 1 0`.
3. Add start bit (0) at the front and stop bit (1) at the end:

```text
Idle  Start  D0 D1 D2 D3 D4 D5 D6 D7  Stop  Idle
 1      0     1  0  0  0  0  0  1  0    1     1
```

Transmission time at 9600 bit/s: $10 \times 104.17\ \mu s \approx 1.04$ ms per character.

#### Simulating an Asynchronous Frame

**Example.** The following Python sketch builds and decodes an 8N1 or 8E1 frame.

```python
def parity_bit(byte, kind):
    ones = bin(byte).count("1")
    if kind == "even":
        return ones % 2          # makes total number of ones even
    if kind == "odd":
        return 1 - (ones % 2)    # makes total number of ones odd
    raise ValueError("kind must be 'even' or 'odd'")

def encode(byte, parity=None, stop_bits=1):
    bits = [0]                                        # start bit
    bits += [(byte >> i) & 1 for i in range(8)]       # LSB first
    if parity:
        bits.append(parity_bit(byte, parity))
    bits += [1] * stop_bits                           # stop bit(s)
    return bits

def decode(bits, parity=None):
    if bits[0] != 0:
        raise ValueError("No start bit")
    byte = sum(b << i for i, b in enumerate(bits[1:9]))
    idx = 9
    if parity:
        if bits[idx] != parity_bit(byte, parity):
            raise ValueError("Parity error")
        idx += 1
    if bits[idx] != 1:
        raise ValueError("Framing error")
    return byte

frame = encode(0x41, parity="even")
print("Frame:", frame)
print("Decoded:", hex(decode(frame, parity="even")))

bad = frame.copy()
bad[3] ^= 1                  # flip one data bit
try:
    decode(bad, parity="even")
except ValueError as e:
    print("Error detected:", e)
```

**Output**

```text
Frame: [0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 1]
Decoded: 0x41
Error detected: Parity error
```

Here 0x41 has two 1-bits, so the even parity bit is 0. Flipping one data bit changes the count of ones to an odd number, which the receiver detects.

#### Error Conditions on Asynchronous Receivers

| Error | Meaning | Typical cause |
| --- | --- | --- |
| Framing error | Stop bit was read as 0 instead of 1 | Baud rate mismatch, wrong format (for example 7 vs 8 data bits), noise, or line break |
| Parity error | Parity bit does not match the data | Bit corrupted by noise, or parity setting mismatch |
| Overrun error | A new character arrived before the previous one was read from the receive register | Software too slow, no FIFO or flow control |
| Break condition | Line held at 0 longer than a full character time | Deliberate break signal, cable fault, or disconnected transmitter on some interfaces |

#### Where Asynchronous Transmission Appears in Industry

- **RS-232, RS-422, RS-485 serial ports** on PLCs, drives, meters, and instruments.
- **Modbus RTU.** Frames are made of asynchronous characters (commonly 8E1 or 8N2; the Modbus specification recommends even parity with 1 stop bit and accepts no parity with 2 stop bits). A frame ends when the line is silent for at least 3.5 character times, so Modbus RTU uses *inter-character timing* to delimit messages on top of asynchronous characters.
- **PROFIBUS DP/FMS** physical layer: UART characters of 11 bits (1 start, 8 data, 1 even parity, 1 stop).
- **HART** over 4–20 mA: 11-bit characters (1 start, 8 data, 1 odd parity, 1 stop) at 1200 bit/s.
- **DMX512 and many legacy ASCII protocols** (for example NMEA 0183 GPS sentences at 4800 bit/s).

**Example (Modbus RTU silent interval).** At 9600 bit/s with 11-bit characters, one character takes $11 \times 104.17\ \mu s \approx 1.146$ ms. The 3.5-character silent interval is:

$$3.5 \times 1.146 \approx 4.01 \text{ ms}$$

For baud rates above 19 200 bit/s, the Modbus serial line specification recommends fixed values (1.75 ms for the inter-frame delay) instead of computing from character times. This avoids burdening devices with tight timing at high speeds.

#### Strengths and Limitations

- **Strengths:** simple, inexpensive hardware; no shared clock needed; tolerates irregular data (for example keyboard input or sporadic sensor replies); easy to troubleshoot with a serial terminal.
- **Limitations:** 20% or more overhead; low practical speed (commonly up to about 115 kbit/s on RS-232, a few Mbit/s on RS-485 with suitable drivers); each character is checked at most by a single parity bit; accumulation of timing error limits character length.

**Checkpoint (Asynchronous).**

1. Why must the stop bit be 1? Answer: it returns the line to the idle level, so the next start bit creates a guaranteed 1-to-0 edge for resynchronization.
2. Compute the efficiency of a 7E2 frame. Answer: 1 start + 7 data + 1 parity + 2 stop = 11 bits, so $\eta = 7/11 \approx 63.6\%$.
3. Why does clock error matter less in asynchronous transmission than in a long continuous bit stream? Answer: the receiver resynchronizes at every start bit, so error accumulates over only about 10 bit times.

---

### Synchronous Transmission

#### Principle

In synchronous transmission, data is sent as a continuous stream of bits (organized in **frames** or **blocks**) with no start and stop bits around each character. The receiver's sampling clock is kept in step with the transmitter's clock for the entire frame. Because the overhead of framing is paid once per frame rather than once per character, efficiency is much higher for large blocks.

Two questions must be answered:

1. **Bit synchronization:** how does the receiver know *when* to sample each bit?
2. **Frame synchronization:** how does the receiver know *where* a frame starts and ends, and where the character or byte boundaries fall?

#### Bit Synchronization Methods

**Method 1: Separate clock line.** The transmitter sends a clock signal on its own wire. The receiver samples data on a defined clock edge. This is simple and robust over short distances. Examples include SPI, I²C (SCL), and the synchronous modes of RS-422 and V.35 interfaces. Over long cables the clock and data can arrive skewed relative to one another, which limits distance and speed.

**Method 2: Embedded clock (self-clocking line codes).** The clock is encoded into the data signal itself, so only one signal path is needed. The receiver recovers the clock using a **phase-locked loop (PLL)**, a circuit that adjusts a local oscillator to align with the edges in the incoming signal. For this to work, the signal must have frequent transitions.

| Line code | How it ensures transitions | Used in |
| --- | --- | --- |
| Manchester | A transition in the middle of every bit | 10BASE-T Ethernet, IEEE 802.3 at 10 Mbit/s; FOUNDATION Fieldbus H1 and PROFIBUS PA (31.25 kbit/s) |
| Differential Manchester | Mid-bit transition always; a transition at the start of the bit signals a 0 | Token Ring |
| NRZI with bit stuffing | A transition for each 0 (or 1, depending on convention); a stuffed bit forces a transition after a run of identical bits | USB, HDLC (zero insertion), CAN |
| 4B/5B + MLT-3 or NRZI | Block coding limits the number of consecutive zeros | 100BASE-TX, 100BASE-FX |
| 8b/10b | Block coding limits run length to 5 and keeps DC balance | Gigabit Ethernet (1000BASE-X), many serial links |
| 64b/66b | Two-bit sync header plus scrambling | 10 Gigabit Ethernet |

**Example (Manchester).** In IEEE 802.3 Manchester coding, a 0 is sent as a high-to-low transition in the middle of the bit and a 1 as low-to-high (IEEE 802.3 convention; other conventions such as G. E. Thomas use the opposite). Because there is always a mid-bit transition, a receiver can extract the clock regardless of the data. The cost is that the signaling rate (baud) is twice the bit rate, so 10 Mbit/s data needs 20 Mbaud on the wire in terms of transitions, and the required bandwidth is higher.

**Why a PLL needs transitions.** A PLL compares the phase of its local clock to the incoming edges and nudges its frequency to reduce the difference. Long runs without edges give it nothing to compare against, so its clock drifts. The relation $n_{max} \approx 0.5/\epsilon$ from earlier gives the rough limit on how long a run of identical bits can be tolerated without any correction.

#### Frame Synchronization Methods

**Method 1: Character-oriented (byte-oriented) protocols.** The frame is made of whole characters and begins with one or more special **SYN** characters (for example ASCII 0x16). Control characters such as STX (start of text) and ETX (end of text) delimit the payload. Example protocols: IBM BISYNC (Binary Synchronous Communication), and some early industrial protocols.

*Problem: transparency.* If the payload happens to contain a bit pattern identical to a control character, the receiver would misinterpret it. **Character stuffing** (also called byte stuffing) fixes this by inserting an escape character (DLE) before any control-looking byte in the data.

**Method 2: Bit-oriented protocols.** The frame is delimited by a special **flag** pattern, `01111110` (0x7E), and the payload is treated as a plain stream of bits. Example protocols: HDLC, SDLC, PPP (in HDLC-like framing), and LAPB. To avoid the flag pattern appearing inside the payload, the transmitter applies **bit stuffing** (zero insertion): after five consecutive 1 bits in the data, it inserts a 0. The receiver removes any 0 that follows five consecutive 1 bits.

**Example (bit stuffing).** Payload bits: `0111111011111100`

1. Scan for runs of five 1s. The first run `11111` (positions 2–6) is followed by a 1, so a 0 is inserted after those five bits.
2. Continue scanning after the inserted 0. The next run of five 1s occurs later; insert another 0.

```python
def bit_stuff(bits):
    out, ones = [], 0
    for b in bits:
        out.append(b)
        ones = ones + 1 if b == 1 else 0
        if ones == 5:
            out.append(0)       # stuffed bit
            ones = 0
    return out

def bit_unstuff(bits):
    out, ones, i = [], 0, 0
    while i < len(bits):
        b = bits[i]
        out.append(b)
        ones = ones + 1 if b == 1 else 0
        if ones == 5:
            i += 1              # skip the stuffed 0
            ones = 0
        i += 1
    return out

data    = [0,1,1,1,1,1,1,0,1,1,1,1,1,1,0,0]
stuffed = bit_stuff(data)
print("Original:", "".join(map(str, data)))
print("Stuffed :", "".join(map(str, stuffed)))
print("Restored:", "".join(map(str, bit_unstuff(stuffed))))
print("Round trip OK:", bit_unstuff(stuffed) == data)
```

**Output**

```text
Original: 0111111011111100
Stuffed : 01111101011111010 0
Restored: 0111111011111100
Round trip OK: True
```

Note: the "Stuffed" line above is shown with the spaces removed in actual program output. The stuffed string is `011111010111110100`: 16 original bits plus 2 inserted zeros equals 18 bits. The receiver restores the original 16 bits exactly.

**Method 3: Byte-count (length-field) framing.** A header field gives the length of the payload, so the receiver knows where the frame ends. Used in DDCMP (Digital Data Communications Message Protocol) and in the length fields of many industrial protocols. If the length field is corrupted, the receiver loses synchronization, so a checksum or CRC and a resynchronization rule are needed.

**Method 4: Physical-layer coding violations.** Special symbols that cannot occur in normal data mark frame boundaries. For example, in 4B/5B coding there are control symbols (such as J/K for start-of-stream and T/R for end-of-stream) that are not part of the 16 data symbols; Manchester coding with deliberate missing transitions, as used in some fieldbus start and end delimiters, works the same way.

**Method 5: Preamble and start frame delimiter (SFD).** A fixed alternating pattern lets the receiver's PLL lock its clock before the real data begins. A distinct delimiter pattern then marks the start of the frame.

**Example (Ethernet frame start).** An IEEE 802.3 frame begins with a 7-byte **preamble** of `10101010` repeated, followed by a 1-byte **SFD** of `10101011`. The alternating pattern gives the receiver 56 bit times of regular transitions to lock its clock. The final pair `11` at the end of the SFD announces that the destination address starts in the next bit. Then the frame carries destination and source MAC addresses, a type or length field, payload (46 to 1500 bytes), and a 4-byte frame check sequence (a CRC-32).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 210" width="760" height="210" role="img" aria-label="Synchronous HDLC frame structure (svg_diagram)">
<title>Synchronous HDLC Frame Structure (svg_diagram)</title>
<rect width="760" height="210" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Bit-Oriented Synchronous Frame (HDLC) (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="12" text-anchor="middle">
<rect x="30" y="50" width="90" height="56" fill="#b3261e" />
<text x="75" y="76" fill="#ffffff" font-weight="bold">Flag</text>
<text x="75" y="94" fill="#ffffff">01111110</text>
<rect x="120" y="50" width="90" height="56" fill="#c2570c" />
<text x="165" y="76" fill="#ffffff" font-weight="bold">Address</text>
<text x="165" y="94" fill="#ffffff">8 bits</text>
<rect x="210" y="50" width="90" height="56" fill="#2e7d32" />
<text x="255" y="76" fill="#ffffff" font-weight="bold">Control</text>
<text x="255" y="94" fill="#ffffff">8 bits</text>
<rect x="300" y="50" width="220" height="56" fill="#1f5fa6" />
<text x="410" y="76" fill="#ffffff" font-weight="bold">Information (payload)</text>
<text x="410" y="94" fill="#ffffff">variable, bit-stuffed</text>
<rect x="520" y="50" width="100" height="56" fill="#6a1b9a" />
<text x="570" y="76" fill="#ffffff" font-weight="bold">FCS</text>
<text x="570" y="94" fill="#ffffff">16 bits (CRC)</text>
<rect x="620" y="50" width="90" height="56" fill="#b3261e" />
<text x="665" y="76" fill="#ffffff" font-weight="bold">Flag</text>
<text x="665" y="94" fill="#ffffff">01111110</text>
</g>
<line x1="30" y1="130" x2="710" y2="130" stroke="#333333" stroke-width="1.5" />
<text x="370" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Overhead is paid once per frame; payload is a continuous bit stream</text>
<text x="370" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Zero insertion after five consecutive 1s keeps the flag unique</text>
<text x="370" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#666666">Basic frame format shown; field sizes can be extended in some HDLC modes</text>
</svg>

#### Idle and Fill Between Frames

Synchronous links do not simply go silent between frames, because the receiver's PLL would lose lock. Instead the transmitter sends **fill characters**: continuous flags (`01111110`) in HDLC, SYN characters in BISYNC, or idle symbols in block-coded links (for example the idle ordered sets in Gigabit Ethernet, or interframe gap with idle signaling). This keeps the receiver synchronized and ready.

#### Efficiency

For a frame with $H$ bits of overhead (flags, header, trailer) and $L$ payload bits:

$$\eta = \frac{L}{L + H}$$

**Example.** An HDLC frame has 48 bits of fixed overhead (two 8-bit flags, 8-bit address, 8-bit control, 16-bit FCS) and carries 1000 bytes of payload (8000 bits), ignoring stuffing:

$$\eta = \frac{8000}{8000 + 48} \approx 99.4\%$$

Compare with asynchronous 8N1 at 80%. For a short payload of 8 bytes (64 bits):

$$\eta = \frac{64}{64 + 48} \approx 57.1\%$$

So synchronous transmission wins when frames are long, while for very short messages its overhead can exceed that of asynchronous characters. The overhead ratio for Ethernet likewise improves with payload size: a minimum 46-byte payload gives

$$\frac{46}{8 + 14 + 46 + 4 + 12} = \frac{46}{84} \approx 54.8\%$$

(counting 8 bytes of preamble and SFD, 14 bytes of header, 4 bytes of frame check sequence, and the 12-byte interframe gap), while a 1500-byte payload gives

$$\frac{1500}{8 + 14 + 1500 + 4 + 12} = \frac{1500}{1538} \approx 97.5\%.$$

Industrial control traffic often consists of very small messages (a few bytes of process data), so protocol designers use techniques such as collecting many devices' data in one frame (EtherCAT), or cyclic exchange of compact telegrams, to improve efficiency.

#### Synchronous Transmission in Industry

- **Ethernet-based fieldbuses** (PROFINET, EtherNet/IP, EtherCAT, POWERLINK, Modbus TCP) use the Ethernet physical layer, which is synchronous with preamble and embedded-clock line coding.
- **FOUNDATION Fieldbus H1 and PROFIBUS PA** use Manchester-coded 31.25 kbit/s signaling with a preamble, start delimiter, and end delimiter.
- **CAN** is classed as synchronous at the bit level, in the sense that nodes resynchronize on recessive-to-dominant edges and use bit stuffing (after five identical bits a complementary bit is inserted), even though each frame is short. [Inference] This is a hybrid case that textbooks sometimes classify differently, so the label depends on the definition used.
- **HDLC-based links**, such as leased-line serial connections using DDS/T1/E1 and some SCADA radio and X.25 links.
- **SPI** (separate clock line) for sensor and ADC interfaces inside devices, and **I²C** with a shared clock line.
- **SDH/PDH telecom carriers** supporting remote-site backhaul, where clock distribution is a network-wide design concern.

#### Strengths and Limitations

- **Strengths:** high efficiency for large frames; supports high data rates (megabits to gigabits per second); stronger error detection (CRC) over a whole frame; deterministic bit timing.
- **Limitations:** more complex hardware (PLL, frame detection, CRC engines); a receiver that loses synchronization loses the whole frame until it re-acquires; requires fill between frames; clock distribution or clock recovery adds design effort; overhead can be high for very short messages.

**Checkpoint (Synchronous).**

1. Why does HDLC use bit stuffing? Answer: so the flag pattern `01111110` cannot appear inside the payload, which lets the receiver identify frame boundaries without ambiguity.
2. What is the purpose of the Ethernet preamble? Answer: it supplies alternating transitions that let the receiver's PLL lock onto the transmitter's clock before data starts.
3. Why does a synchronous link send fill instead of staying silent between frames? Answer: continuous signaling keeps the receiver's clock recovery locked.

---

### Isochronous Transmission

A third term often appears alongside the first two. **Isochronous** transmission guarantees that data is delivered at regular, fixed time intervals, which suits audio, video, and motion control where timing matters as much as content. Isochronous systems build on synchronous transport by adding a shared time base and scheduled access.

**Example.** PROFINET IRT reserves a repeating isochronous phase in each cycle for motion-control data, and USB reserves bandwidth in each 1 ms frame (or 125 µs microframe at high speed) for isochronous endpoints. Cycle time and jitter limits depend on the product and configuration.

---

### Comparison

| Aspect | Asynchronous | Synchronous |
| --- | --- | --- |
| Timing relation between sender and receiver | Independent clocks, agreed bit rate | Locked clocks (separate line or recovered) |
| Data unit | Single character (5 to 8 bits) | Frame or block (tens to thousands of bytes) |
| Framing | Start and stop bits per character | Preamble, flags, or SYN characters per frame |
| Gaps between units | Arbitrary | Fill or idle signaling (continuous timing) |
| Overhead | 20% to 40% typical | Small per frame (depends on frame size) |
| Clock handling | Resync at every start bit | PLL or shared clock throughout |
| Error detection | Parity per character, framing check | CRC per frame |
| Typical speed | Up to about 115 kbit/s (RS-232) to a few Mbit/s (RS-485) | Kilobits to many gigabits per second |
| Hardware complexity | Low (UART) | Higher (PLL, framer, CRC) |
| Best suited to | Sporadic, low-volume data and simple devices | Continuous, high-volume, or deterministic data |
| Examples | RS-232/485, Modbus RTU, HART, PROFIBUS DP characters | Ethernet, HDLC, SPI, T1/E1, FF H1 |

**Key Points**

- Asynchronous transmission **resynchronizes per character** using start and stop bits.
- Synchronous transmission **keeps clocks aligned across the whole frame** and marks frame boundaries with flags, preambles, or coding violations.
- Efficiency favors synchronous transmission for long frames, while asynchronous transmission is simpler and more tolerant for sporadic data.
- Many real protocols stack both: Modbus RTU uses asynchronous characters inside time-delimited frames, while Ethernet carries synchronous frames that may in turn carry serial-gateway data.

**Hybrid example.** A serial device server carries asynchronous Modbus RTU characters from an RS-485 line into Modbus TCP, which travels in synchronous Ethernet frames. The device server buffers the asynchronous characters, waits for the end-of-frame silent interval, and then wraps the completed message in a TCP/IP packet.

#### Choosing Between Them

[Inference] The decision flow below is a simplified design heuristic rather than a standard procedure.

```mermaid
flowchart TD
    Start["Choose a transmission style"] --> Q1{"High speed or large frames?"}
    Q1 -- Yes --> SYNC["Use synchronous transmission"]
    Q1 -- No --> Q2{"Simple low-cost devices, sporadic data?"}
    Q2 -- Yes --> ASYNC["Use asynchronous (UART) transmission"]
    Q2 -- No --> Q3{"Deterministic timing needed?"}
    Q3 -- Yes --> ISO["Use synchronous with scheduled or isochronous access"]
    Q3 -- No --> SYNC
```

---

### Practical Troubleshooting

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Garbage characters on a serial link | Baud rate or frame format mismatch | Baud, data bits, parity, stop bits at both ends |
| Intermittent framing errors | Baud error too large, noise, or marginal cable | Divisor accuracy, crystal choice, cable length, shielding, termination |
| Overrun errors at high baud | Receiver not servicing data fast enough | FIFO depth, interrupt latency, flow control |
| Modbus RTU frames split or merged | Inter-character gap too long or inter-frame gap too short | Master timeouts, gateway buffering, 3.5-character rule |
| Synchronous link repeatedly loses lock | Poor clock source, excessive jitter, long runs without transitions | Clock master configuration, line coding, cabling quality |
| CRC or FCS errors on Ethernet | Noise, bad cable, duplex mismatch, or damaged connector | Link counters, cable test, autonegotiation settings |
| Slips on a telecom carrier | Clock hierarchy errors between nodes | Which node is the timing master, clock source priority |

Observed symptoms vary by implementation, so these are starting points rather than definitive diagnoses.

---

### Practice Problems

1. **Asynchronous efficiency.** A link uses 8E2 framing at 19 200 bit/s. Find the number of bits per character, the efficiency, the effective data rate, and the character time.
2. **Baud tolerance.** A UART receives 8N1 data. If the receiver's clock is 4% fast relative to the transmitter, does the receiver still sample the stop bit inside its bit time? (Use the idealized model.)
3. **Synchronous efficiency.** An HDLC frame has 48 bits of overhead and carries 120 bytes of payload. Compute the efficiency. Then compute the break-even payload size at which synchronous efficiency equals 80%.
4. **Bit stuffing.** Apply zero insertion to `1111101111110`. How many bits are added?

**Answers**

1. Bits per character = 1 + 8 + 1 + 2 = 12. $\eta = 8/12 \approx 66.7\%$. Effective data rate = $19\,200 \times 0.667 = 12\,800$ bit/s. Character time = $12/19\,200 = 625\ \mu s$.
2. Drift at the stop-bit sample = $9.5 \times 0.04 = 0.38$ bit times, which is under 0.5, so the stop bit is still sampled within its bit time in the idealized model. Real margin is smaller because of edge jitter and noise.
3. Payload = $120 \times 8 = 960$ bits, so $\eta = 960/(960 + 48) \approx 95.2\%$. For $\eta = 0.8$: $L/(L + 48) = 0.8$, so $L = 0.8L + 38.4$, which gives $L = 192$ bits (24 bytes).
4. Scan: the first five 1s (`11111`) are followed by a 0 in the original, but zero insertion still adds a 0 after any five consecutive 1s, so a 0 is inserted: `111110` then the original `0` follows. Then `1111110`: the next run of six 1s has a 0 inserted after its first five. Result: `1111100` + `1111101` + `0`, which regroups to `11111001111101` with a trailing `0`. In total 2 bits are added, so the stuffed length is 15 bits.

**Conclusion**

Asynchronous and synchronous transmission are two answers to the same problem: how a receiver with an imperfect local clock can sample a transmitter's bits correctly. Asynchronous transmission resynchronizes at every character with start and stop bits, which makes it simple and tolerant but low in efficiency and speed. Synchronous transmission keeps clocks locked across a whole frame, using a shared clock or a self-clocking line code with a PLL, and marks frame boundaries with preambles, flags, or coding violations, which makes it efficient and fast but more complex. Industrial systems use both, often stacked together, and add isochronous scheduling where deterministic timing is required.

**Related Topics**

- UART operation, baud rate generation, and FIFOs
- RS-232, RS-422, and RS-485 electrical standards
- Line coding: NRZ, NRZI, Manchester, 4B/5B, 8b/10b
- Phase-locked loops and clock recovery
- Jitter, wander, and eye diagrams
- Framing protocols: HDLC, PPP, SDLC, and Modbus RTU framing
- Error detection: parity, checksum, and CRC
- Flow control: XON/XOFF, RTS/CTS, and sliding window
- IEEE 1588 PTP and IEEE 802.1AS time synchronization
- Multiplexing: TDM, FDM, and CDM
- Time-Sensitive Networking and isochronous real-time Ethernet