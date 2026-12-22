## Line Coding: NRZ, NRZI, Manchester, MLT-3, 4B5B, 8B10B


### Overview

**Line coding** defines how a logical bit stream becomes a sequence of physical signal levels or transitions on a medium. The choice of code determines whether the receiver can recover a clock from the data, whether the signal survives transformer or capacitor coupling, how much bandwidth and electromagnetic emission the link produces, and whether control symbols such as frame delimiters can be sent. The code also sets how much of the raw line rate is overhead.

Terms used throughout:

- **Bit rate** $R_b$: information bits per second.
- **Baud (symbol rate)** $R_s$: signal elements per second.
- **Unit interval (UI)**: the duration $T$ of one bit cell or symbol.
- **Run length**: the number of consecutive identical symbols.

This reference covers:

- Design goals, metrics, clock recovery, and AC-coupling effects
- NRZ-L and bit stuffing (CAN, USB, HDLC)
- NRZI in both transition conventions
- Manchester and differential Manchester coding
- 4B5B block coding with its full code table
- MLT-3 three-level coding
- 8B10B coding with running disparity, K-characters, and comma alignment
- How the codes combine in real PHYs (10BASE-T, 100BASE-TX, 100BASE-FX, 1000BASE-X, IEC 61158-2, 10BASE-T1S)
- Python implementations, troubleshooting, and selection guidance

---

### Design Goals of Line Coding

| Goal | Why it matters |
| --- | --- |
| **Clock recovery** | Most links carry no separate clock. The receiver's PLL needs regular signal edges to stay locked. |
| **DC balance** | Transformers and series capacitors block DC, so unbalanced data causes baseline wander and bit errors. |
| **Spectrum shaping** | Moving energy away from DC and from frequencies the cable attenuates strongly reduces EMI and intersymbol interference. |
| **Framing and control** | Reserved symbols allow start/end delimiters, idle, and alignment markers that cannot be confused with data. |
| **Error detection** | Illegal symbols and disparity violations reveal line errors before any frame CRC is checked. |
| **Polarity tolerance** | If a wire pair is swapped, some codes still decode correctly. |
| **Bandwidth efficiency** | Coding overhead raises the signaling rate required for a given data rate. |

No code optimizes all goals at once. NRZ is the most bandwidth-efficient and gives up everything else. Manchester gives clock and DC balance at twice the bandwidth. Block codes such as 4B5B and 8B10B buy transitions and balance with 25% rate overhead.

---

### Terminology and Metrics

| Term | Meaning |
| --- | --- |
| **Bit cell** | Time slot of duration $T$ allocated to one data bit |
| **Half-cell** | Half a bit cell, the signal element in Manchester coding |
| **Code rate** $r$ | Information bits per transmitted bit for a block code, $r=k/n$ |
| **Transition density** | Fraction of bit cells that contain at least one signal edge |
| **Run length** | Number of consecutive identical symbols; the maximum value bounds the longest edge-free interval |
| **Disparity** | Number of 1s minus number of 0s in a word |
| **Running disparity (RD)** | Cumulative disparity tracked by sender and receiver; in 8B10B it takes only the values $-1$ and $+1$ at sub-block boundaries |
| **Baseline wander** | Drift of the received signal baseline when a DC component passes through an AC-coupled path |
| **Code violation** | A pattern deliberately illegal for data, used for delimiters |
| **Polarity sensitivity** | Whether swapping the two wires of a differential pair inverts the decoded data |

#### Rate Relationships

For a block code that maps $k$ data bits to $n$ line bits:

$$r=\frac{k}{n},\qquad R_{line}=\frac{R_b}{r},\qquad \text{overhead}=\frac{n-k}{k}$$

- 4B5B: $r=0.8$, so 100 Mbit/s becomes 125 Mbaud, with 25% overhead.
- 8B10B: $r=0.8$, so 1 Gbit/s becomes 1.25 Gbaud, with 25% overhead.

#### Running Digital Sum

Map each bit $b_k\in\{0,1\}$ to a signed value $2b_k-1$. The **running digital sum** is:

$$RDS_n=\sum_{k=1}^{n}\left(2b_k-1\right)$$

A code is DC-free when $RDS_n$ stays bounded for every legal sequence. In that case the power spectral density at $f=0$ is zero.

#### Spectra of Random Data

For independent, equiprobable bits with signal levels $\pm A$ and bit period $T$, the standard results are:

$$S_{NRZ}(f)=A^2T\,\mathrm{sinc}^2(fT)$$



$$S_{Man}(f)=A^2T\,\mathrm{sinc}^2\!\left(\frac{fT}{2}\right)\sin^2\!\left(\frac{\pi fT}{2}\right)$$

where $\mathrm{sinc}(x)=\sin(\pi x)/(\pi x)$.

- NRZ has its first null at $f=1/T=R_b$ but retains significant energy near DC, since $S_{NRZ}(0)=A^2T$.
- Manchester is zero at DC and has its first null at $2R_b$, so its main lobe is about twice as wide.

#### Clock Recovery and Run-Length Limits

A receiver PLL tracks edges. With a relative frequency offset $\delta$ between transmitter and receiver clocks, phase drift across a run of $N$ edge-free bits is:

$$\Delta\phi\approx N\,\delta\ \text{(in UI)}$$

**Example**

With $\delta=200$ ppm (two ±100 ppm oscillators):

- A 5-bit run drifts $5\times 200\times10^{-6}=0.001$ UI, which is negligible.
- A 100,000-bit run drifts 20 UI, so lock is lost.

This is a frequency-offset estimate only. A real PLL also needs edges to track phase noise, so practical run-length limits are tighter than this arithmetic suggests [Inference]. Bounding the run length is therefore the central requirement of any self-synchronizing code.

#### AC Coupling and Baseline Wander

A transformer or series capacitor behaves as a first-order high-pass filter with time constant $\tau=RC=1/(2\pi f_c)$, where $f_c$ is the corner frequency. A constant level held for time $t$ decays as:

$$v(t)=V\,e^{-t/\tau}$$

**Example**

A 10 Mbit/s NRZ link with $f_c\approx16$ kHz has $\tau\approx10\ \mu s$. A run of 100 identical bits lasts 10 µs, and the signal droops by about 63%, so the comparator threshold is no longer centered on the eye. DC-balanced codes keep the average level constant and avoid this.

---

### Waveform Comparison

The diagram shows one 8-bit pattern, `10110001`, under five line codes. MLT-3 is drawn on the raw bits for illustration only. A real 100BASE-TX transmitter applies 4B5B coding first.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 500" width="760" height="500" role="img" font-family="monospace" font-size="12">
<title>Line Code Waveforms for Data 10110001 (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Line Code Waveforms for Data 10110001 (svg_diagram)</text>
<text x="10" y="52" fill="currentColor">Data bits</text>
<g text-anchor="middle" fill="currentColor" font-size="14">
<text x="175" y="52">1</text>
<text x="245" y="52">0</text>
<text x="315" y="52">1</text>
<text x="385" y="52">1</text>
<text x="455" y="52">0</text>
<text x="525" y="52">0</text>
<text x="595" y="52">0</text>
<text x="665" y="52">1</text>
</g>
<g stroke="currentColor" stroke-opacity="0.25" stroke-dasharray="4 4" stroke-width="1">
<line x1="140" y1="62" x2="140" y2="470" />
<line x1="210" y1="62" x2="210" y2="470" />
<line x1="280" y1="62" x2="280" y2="470" />
<line x1="350" y1="62" x2="350" y2="470" />
<line x1="420" y1="62" x2="420" y2="470" />
<line x1="490" y1="62" x2="490" y2="470" />
<line x1="560" y1="62" x2="560" y2="470" />
<line x1="630" y1="62" x2="630" y2="470" />
<line x1="700" y1="62" x2="700" y2="470" />
</g>
<g fill="currentColor">
<text x="10" y="110">NRZ-L</text>
<text x="10" y="190">NRZI-M</text>
<text x="10" y="205" font-size="11">(1 = edge)</text>
<text x="10" y="265">Manchester</text>
<text x="10" y="280" font-size="11">(IEEE 802.3)</text>
<text x="10" y="345">Diff. Manchester</text>
<text x="10" y="360" font-size="11">(0 = edge)</text>
<text x="10" y="420">MLT-3</text>
<text x="10" y="435" font-size="11">(raw bits)</text>
</g>
<g fill="currentColor" font-size="10" text-anchor="end" fill-opacity="0.7">
<text x="132" y="89">H</text>
<text x="132" y="129">L</text>
<text x="132" y="169">H</text>
<text x="132" y="209">L</text>
<text x="132" y="249">H</text>
<text x="132" y="289">L</text>
<text x="132" y="329">H</text>
<text x="132" y="369">L</text>
<text x="132" y="404">+1</text>
<text x="132" y="429">0</text>
<text x="132" y="454">-1</text>
</g>
<g fill="none" stroke="currentColor" stroke-width="2.5">
<path d="M140 85 H210 V125 H280 V85 H420 V125 H630 V85 H700" />
<path d="M140 205 V165 H280 V205 H350 V165 H630 V205 H700" />
<path d="M140 285 H175 V245 H245 V285 H315 V245 H350 V285 H385 V245 H455 V285 H490 V245 H525 V285 H560 V245 H595 V285 H665 V245 H700" />
<path d="M140 365 H175 V325 H210 V365 H245 V325 H315 V365 H385 V325 H420 V365 H455 V325 H490 V365 H525 V325 H560 V365 H595 V325 H665 V365 H700" />
<path d="M140 425 V400 H280 V425 H350 V450 H630 V425 H700" />
</g>
<text x="10" y="488" font-size="11" fill="currentColor">Manchester: 1 = low-to-high, 0 = high-to-low. MLT-3 on raw bits is illustrative only.</text>
</svg>

---

### NRZ-L (Non-Return-to-Zero Level)

#### Operation

In **NRZ-L** the signal level directly represents the bit value for the whole bit cell. The level never returns to a neutral state between bits, which is where the name comes from. A common convention is high = 1 and low = 0. Some interfaces invert this, for example RS-232 uses a negative voltage for logic 1.

#### Properties

| Property | NRZ-L |
| --- | --- |
| Levels | 2 |
| Symbols per bit | 1, so baud equals bit rate |
| Highest fundamental frequency | $R_b/2$ (alternating `1010...`) |
| Clock content | None. A long run of identical bits produces no edges. |
| DC content | Data-dependent, with significant low-frequency energy |
| Polarity sensitivity | Yes. Swapping the pair inverts every bit. |
| Overhead | None |

NRZ-L is the simplest code and uses the least bandwidth, but everything else must be solved at another layer.

#### Where Industrial Links Use NRZ

- **UART-style links** (Modbus RTU, PROFIBUS DP, IO-Link, LIN over RS-485/RS-232/other PHYs): each character begins with a start bit, a 1-to-0 edge that resynchronizes the receiver, so run length is bounded by the character frame length.
- **CAN and DeviceNet**: NRZ with bit stuffing, described below.
- **FlexRay**: NRZ with a two-bit byte start sequence before each byte, giving the receiver an edge per byte.
- **Block-coded links**: NRZ is the final stage after 8B10B coding in 1000BASE-X.

#### Bit Stuffing

**Bit stuffing** keeps NRZ self-synchronizing by inserting a complementary bit after a fixed number of identical bits. The receiver removes the inserted bits.

| Protocol | Stuffing rule |
| --- | --- |
| CAN (classical) | After 5 consecutive identical bits, insert one complementary bit. Applies from start of frame through the CRC sequence. Six identical bits in a row is a stuff error. |
| HDLC / SDLC | After 5 consecutive 1s, insert a 0 |
| USB 1.x / 2.0 | After 6 consecutive 1s, insert a 0 (applied to NRZI data) |

Each stuff bit counts as the first bit of the next run. This causes cascades. For example, CAN data `0000011111` goes on the bus as `000001111101`:

1. Five 0s trigger a stuffed `1`.
2. That stuffed `1` and four more data 1s make five consecutive 1s, which triggers a stuffed `0`.
3. The final data `1` follows.

For $g$ bits in the stuffed region, the worst-case number of CAN stuff bits is $\lfloor (g-1)/4\rfloor$. The variable length makes CAN frame duration data-dependent, which matters for worst-case latency analysis.

---

### NRZI (Non-Return-to-Zero Inverted)

#### Operation

**NRZI** encodes data in the presence or absence of a level change at the start of each bit cell, not in the level itself. There are two opposite conventions, and documents use the names inconsistently, so always confirm which one a standard means.

| Variant | Rule | Used by |
| --- | --- | --- |
| **NRZI-M (mark)** | Transition at the start of the cell for a 1, no transition for a 0 | FDDI and 100BASE-FX (after 4B5B) |
| **NRZI-S (space)** | Transition for a 0, no transition for a 1 | USB (with stuffing after six 1s) and SDLC/HDLC (with stuffing after five 1s) |

#### Properties

- **Polarity-insensitive**: information is in the edges, so inverting the wire pair does not change the decoded data.
- **Partial clock content**: only one bit value forces an edge, and the other value can repeat without any edge. NRZI-M with a run of 0s, or NRZI-S with a run of 1s, produces a constant level.
- **Bandwidth**: the same as NRZ. The highest fundamental is $R_b/2$, reached when every bit forces a transition.
- **No overhead** by itself. Run length is bounded only when paired with bit stuffing (USB, HDLC) or a block code (4B5B in FDDI and 100BASE-FX).

**Example**

100BASE-FX applies 4B5B first, then NRZI-M. The 4B5B code allows at most three consecutive 0s, and in NRZI-M a 0 produces no transition. The result is at least one edge in every four bit cells. The Idle code group `11111` produces a transition at every bit, which gives the receiver a steady 62.5 MHz reference at 125 Mbaud.

---

### Manchester Coding

#### Operation

**Manchester (biphase-L)** places a transition in the middle of every bit cell. The direction of the transition carries the data. It is equivalent to the XOR of the data with a clock that is high during the first half of the cell.

IEEE 802.3 convention (10 Mbit/s Ethernet):

| Bit | First half | Second half | Mid-cell edge |
| --- | --- | --- | --- |
| 1 | Low | High | Rising |
| 0 | High | Low | Falling |

G. E. Thomas's original convention uses the opposite assignment, and fieldbus standards may differ again [Unverified: confirm the polarity in the specific PHY standard before building a decoder].

#### Differential Manchester

**Differential Manchester** (IEEE 802.5 Token Ring) always has a mid-cell transition, which serves as the clock. A transition at the start of the cell encodes a 0, and no transition at the start encodes a 1. Because information lies in the presence or absence of an edge, it is polarity-insensitive.

#### Properties

| Property | Manchester |
| --- | --- |
| Levels | 2 |
| Signal elements per bit | 2 half-cells |
| Edges per bit | 1 to 2 (always one at mid-cell) |
| Longest run of equal half-cells | 2 half-cells (one bit time) |
| Self-clocking | Yes |
| DC balance | Yes. Each cell spends half its time high and half low. |
| Highest fundamental | $R_b$ (all-identical data bits) |
| Lowest fundamental | $R_b/2$ (alternating data bits) |
| Bandwidth | About twice that of NRZ |

**Example**

10BASE-T at 10 Mbit/s shows a 10 MHz fundamental for all-identical bits and 5 MHz for alternating bits. The preamble `10101010...` produces a 5 MHz square wave. The receiver locks its clock recovery on that preamble and then reads the mid-cell edges.

#### Decoding

The decoder samples in the second half of each cell, or at 1/4 and 3/4 of the cell, and locks to the mid-cell edges. Edges at cell boundaries (needed to restore the level between identical consecutive bits) must be distinguished from mid-cell edges. A known preamble provides the initial phase.

Counting rate depends on definition. A 10 Mbit/s Manchester link has 10 million bit cells per second or 20 million half-cell elements per second. Quoted "baud" figures differ depending on which the source counts.

#### Industrial Use

| System | Rate | Note |
| --- | --- | --- |
| 10BASE-T (and 10BASE5/2) | 10 Mbit/s | IEEE 802.3 Manchester |
| FOUNDATION Fieldbus H1 / PROFIBUS PA (IEC 61158-2) | 31.25 kbit/s | Manchester, bus-powered. The DC-free signal rides on the DC supply. Start and end delimiters use deliberate code violations. |
| ControlNet | 5 Mbit/s | Manchester over coax |
| MIL-STD-1553 | 1 Mbit/s | Manchester II biphase |
| DALI | 1200 bit/s | Manchester |

For IEC 61158-2 H1, the transmitter modulates roughly ±9 mA on the DC bus current, which produces a signal on the order of 0.75 to 1.0 V peak-to-peak across the network impedance. Exact values depend on the device class and topology.

---

### 4B5B Block Coding

#### Operation

**4B5B** maps each 4-bit data nibble to a 5-bit **code group**. Of the 32 possible 5-bit patterns, 16 carry data, 8 carry control functions, and 8 are invalid. The mapping guarantees a transition density that clock recovery can rely on.

**Properties**

- Every data code group contains at least two 1s.
- Every code group has at most one leading 0 and at most two trailing 0s, so no more than three consecutive 0s can appear in a stream of data groups.
- Code rate is 0.8, so overhead is 25%. 100 Mbit/s becomes 125 Mbaud.
- 4B5B does **not** guarantee DC balance. It is always followed by NRZI or MLT-3, and in 100BASE-TX by a scrambler.

#### Data Code Groups

| Nibble | Code | Nibble | Code |
| --- | --- | --- | --- |
| 0 (0000) | 11110 | 8 (1000) | 10010 |
| 1 (0001) | 01001 | 9 (1001) | 10011 |
| 2 (0010) | 10100 | A (1010) | 10110 |
| 3 (0011) | 10101 | B (1011) | 10111 |
| 4 (0100) | 01010 | C (1100) | 11010 |
| 5 (0101) | 01011 | D (1101) | 11011 |
| 6 (0110) | 01110 | E (1110) | 11100 |
| 7 (0111) | 01111 | F (1111) | 11101 |

#### Control Code Groups

| Symbol | Code | Role |
| --- | --- | --- |
| I | 11111 | Idle, sent continuously between frames |
| J | 11000 | Start delimiter, first half |
| K | 10001 | Start delimiter, second half |
| T | 01101 | End delimiter, first half |
| R | 00111 | End delimiter, second half (Reset in FDDI) |
| S | 11001 | Set (FDDI) |
| Q | 00000 | Quiet (loss of signal) |
| H | 00100 | Halt (used for error indication) |

Invalid groups: `00001`, `00010`, `00011`, `00101`, `00110`, `01000`, `01100`, `10000`. A receiver that sees one of these has detected a line error. The meaning of S, R, and H differs slightly between FDDI and IEEE 802.3 Clause 24.

#### Framing in 100BASE-X

- The first octet of the Ethernet preamble is replaced by the J/K start-of-stream delimiter.
- The T/R end-of-stream delimiter is appended after the FCS.
- Idle (`11111`) fills the gaps between frames.

Because 100BASE-TX transmits Idle continuously, the link remains locked between frames. This contrasts with 10BASE-T, where the line is quiet between frames except for link pulses.

---

### MLT-3 (Multi-Level Transmit, 3 levels)

#### Operation

**MLT-3** uses three voltage levels, +1, 0, and −1, and cycles through them in a fixed sequence: 0, +1, 0, −1, 0, and so on. A 1 advances to the next state in the cycle, and a 0 holds the present level. The output level therefore changes only when the input is a 1.

A four-state machine captures the sequence. The 0 level appears in two states because the cycle must remember which direction it is heading.

| State | Level | Next state on 1 | Next state on 0 |
| --- | --- | --- | --- |
| S0 | 0 (heading up) | S1 | S0 |
| S1 | +1 | S2 | S1 |
| S2 | 0 (heading down) | S3 | S2 |
| S3 | −1 | S0 | S3 |

#### Why MLT-3 Is Used

For the worst-case input of all 1s, the output completes one full cycle every four bits, so the highest fundamental frequency is a quarter of the symbol rate:

$$f_{max}=\frac{R_s}{4}$$

At 125 Mbaud (100BASE-TX), $f_{max}=31.25$ MHz. Plain NRZI at the same rate would reach 62.5 MHz. Pushing the spectrum lower reduces cable attenuation and radiated emissions, which allows 100 Mbit/s signaling over Category 5 twisted pair.

#### Properties and Limits

- **Still one bit per symbol.** MLT-3 uses three levels to shape the spectrum, not to carry more information. The symbol rate equals the coded bit rate.
- **No clock content by itself.** A run of 0s holds a constant level, possibly +1 or −1, which is a DC offset. The 4B5B stage limits 0-runs to three.
- **Repetitive patterns are an EMI problem.** Continuous Idle (`11111`) would produce a pure 31.25 MHz tone. 100BASE-TX therefore passes the 4B5B stream through a scrambler (an LFSR defined in the TP-PMD specification) before MLT-3, which spreads the energy.
- **Polarity-insensitive.** Decoding detects level changes, not absolute polarity.
- **DC balance is statistical**, a result of scrambling, not a coding guarantee.

**Example**

Output level for the 10-bit stream `0101110110` (the 4B5B encoding of octet `0xA5`), starting at level 0 with the next move upward:

| Bit | 0 | 1 | 0 | 1 | 1 | 1 | 0 | 1 | 1 | 0 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| MLT-3 level | 0 | +1 | +1 | 0 | −1 | 0 | 0 | +1 | 0 | 0 |

---

### 8B10B Block Coding

#### Operation

**8B10B** (Widmer and Franaszek, IBM, 1983) maps each 8-bit byte to a 10-bit **symbol**. It is built from two sub-blocks: a 5B/6B code for the five least significant bits and a 3B/4B code for the three most significant bits. The transmitter sends the 6-bit sub-block first, then the 4-bit sub-block, each least significant bit first.

**Properties**

| Property | 8B10B |
| --- | --- |
| Code rate | 0.8 (25% overhead; 1 Gbit/s of data becomes 1.25 Gbaud) |
| Data symbols | 256 (named Dx.y) |
| Control symbols | 12 (named Kx.y) |
| Maximum run length | 5 identical bits |
| Disparity of each symbol | 0, +2, or −2 |
| DC balance | Bounded running disparity |
| Alignment | Comma patterns allow symbol-boundary detection |

#### Naming Convention

A byte with bits `HGF EDCBA` is written **Dx.y** (data) or **Kx.y** (control), where $x$ is the decimal value of the five low bits `EDCBA` and $y$ is the decimal value of the three high bits `HGF`.

- Byte `0xBC` = `101 11100`, so $y=5$ and $x=28$. It is **K28.5** when sent as a control character.
- Byte `0x50` = `010 10000`, which is **D16.2**.

#### Running Disparity

The transmitter keeps a running-disparity value, RD− or RD+, and the receiver tracks the same state.

1. Most data values have two encodings, one chosen when RD is negative and one when RD is positive.
2. Under RD−, the transmitter selects an encoding with disparity 0 or +2. Under RD+, it selects one with disparity 0 or −2.
3. After each sub-block with non-zero disparity, RD flips.
4. A few balanced sub-blocks (the 6-bit code for D.7, and the 4-bit code for D.x.3) still have two forms, chosen by RD, to limit run length and keep the comma unique.
5. A received symbol whose disparity conflicts with the current RD is a **disparity error**.

The result is that RD alternates between −1 and +1 at sub-block boundaries, so the average DC level is zero over any long stream.

#### Sub-Block Code Tables

The sub-block strings are in transmission order (`abcdei` for the 6-bit block, `fghj` for the 4-bit block). Each column pair is RD− / RD+, with RD taken at the start of that sub-block.

**5B/6B (selected entries, x = 0 to 31 in the complete table)**

| x | RD− | RD+ | x | RD− | RD+ |
| --- | --- | --- | --- | --- | --- |
| D.0 | 100111 | 011000 | D.16 | 011011 | 100100 |
| D.1 | 011101 | 100010 | D.21 | 101010 | 101010 |
| D.2 | 101101 | 010010 | D.23 | 111010 | 000101 |
| D.5 | 101001 | 101001 | D.28 | 001110 | 001110 |
| D.7 | 111000 | 000111 | D.31 | 101011 | 010100 |
| K.28 | 001111 | 110000 |  |  |  |

**3B/4B**

| y | D.x.y RD− | D.x.y RD+ | K.x.y RD− | K.x.y RD+ |
| --- | --- | --- | --- | --- |
| 0 | 1011 | 0100 | 1011 | 0100 |
| 1 | 1001 | 1001 | 0110 | 1001 |
| 2 | 0101 | 0101 | 1010 | 0101 |
| 3 | 1100 | 0011 | 1100 | 0011 |
| 4 | 1101 | 0010 | 1101 | 0010 |
| 5 | 1010 | 1010 | 0101 | 1010 |
| 6 | 0110 | 0110 | 1001 | 0110 |
| 7 (primary) | 1110 | 0001 | 0111 | 1000 |
| 7 (alternate) | 0111 | 1000 | n/a | n/a |

The **alternate D.x.A7** form replaces the primary D.x.P7 when RD is negative and $x\in\{17,18,20\}$, or when RD is positive and $x\in\{11,13,14\}$. This prevents a spurious comma-like pattern from appearing across the boundary between sub-blocks.

#### Control Characters

| Character | Byte | RD− encoding | RD+ encoding |
| --- | --- | --- | --- |
| K28.0 | 0x1C | 001111 0100 | 110000 1011 |
| K28.1 | 0x3C | 001111 1001 | 110000 0110 |
| K28.2 | 0x5C | 001111 0101 | 110000 1010 |
| K28.3 | 0x7C | 001111 0011 | 110000 1100 |
| K28.4 | 0x9C | 001111 0010 | 110000 1101 |
| K28.5 | 0xBC | 001111 1010 | 110000 0101 |
| K28.6 | 0xDC | 001111 0110 | 110000 1001 |
| K28.7 | 0xFC | 001111 1000 | 110000 0111 |
| K23.7 | 0xF7 | 111010 1000 | 000101 0111 |
| K27.7 | 0xFB | 110110 1000 | 001001 0111 |
| K29.7 | 0xFD | 101110 1000 | 010001 0111 |
| K30.7 | 0xFE | 011110 1000 | 100001 0111 |

#### Comma Characters and Alignment

K28.1, K28.5, and K28.7 contain a 7-bit **comma** pattern, `0011111` or `1100000`. In a valid 8B10B stream this pattern does not appear across symbol boundaries of other characters, so a receiver can search the incoming bit stream for it and learn where each 10-bit symbol begins. K28.5 is the conventional choice, because K28.7 can generate comma-like patterns across symbol boundaries when sent next to some neighbors.

#### Use in Gigabit Ethernet (1000BASE-X)

1000BASE-X sends 8B10B symbols as NRZ at 1.25 Gbaud. It groups symbols into **ordered sets**:

| Ordered set | Content | Function |
| --- | --- | --- |
| /C1/ | K28.5, D21.5 (plus 2 config bytes) | Auto-negotiation configuration |
| /C2/ | K28.5, D2.2 (plus 2 config bytes) | Auto-negotiation configuration |
| /I1/ | K28.5, D5.6 | Idle, flips running disparity |
| /I2/ | K28.5, D16.2 | Idle, preserves running disparity |
| /S/ | K27.7 | Start of packet |
| /T/ | K29.7 | End of packet |
| /R/ | K23.7 | Carrier extend |
| /V/ | K30.7 | Error propagation |

Other links that use 8B10B include Fibre Channel, PCI Express 1.x and 2.x, SATA, USB 3.0 (5 Gbaud for 4 Gbit/s of data), and DisplayPort 1.x. Industrial networks meet it mainly in gigabit fiber uplinks on SFP ports.

Higher-speed standards replaced 8B10B with lower-overhead codes: 64B/66B (about 3.1% overhead, with a self-synchronizing scrambler of polynomial $x^{58}+x^{39}+1$) and 128b/130b. These rely on scrambling for statistical, not guaranteed, balance and transition density.

---

### Combining Codes in Real PHYs

```mermaid
flowchart LR
    TX1["100BASE-TX: MAC bits"] --> TX2["4B5B"] --> TX3["Scrambler"] --> TX4["MLT-3"] --> TX5["Cat5 pair, 125 MBd"]
    FX1["100BASE-FX: MAC bits"] --> FX2["4B5B"] --> FX3["NRZI-M"] --> FX4["Fiber, 125 MBd"]
    GX1["1000BASE-X: MAC bits"] --> GX2["8B10B"] --> GX3["NRZ"] --> GX4["Fiber, 1.25 GBd"]
    TT1["10BASE-T: MAC bits"] --> TT2["Manchester"] --> TT3["Twisted pair, 20 M half-cells/s"]
```

| PHY or protocol | Coding chain | Signaling rate |
| --- | --- | --- |
| 10BASE-T | Manchester | 10 M bit cells/s (20 M half-cells/s) |
| 100BASE-TX | 4B5B, scrambler, MLT-3 | 125 MBd |
| 100BASE-FX, FDDI | 4B5B, NRZI-M | 125 MBd |
| 1000BASE-X (SX, LX, CX) | 8B10B, NRZ | 1.25 GBd |
| 10BASE-T1S (IEEE 802.3cg, multidrop Single Pair Ethernet) | 4B5B, differential Manchester | 12.5 Mbit/s coded stream, DME doubles the signal elements (verify against the standard) |
| IEC 61158-2 (H1, PA) | Manchester | 31.25 kbit/s |
| USB 1.x / 2.0 | NRZI-S with bit stuffing | 1.5 / 12 / 480 Mbit/s |
| CAN (classical) | NRZ with bit stuffing | Up to 1 Mbit/s |
| USB 3.0 | 8B10B | 5 GBd |

---

### Scrambling Versus Block Coding

| Aspect | Block code (4B5B, 8B10B) | Scrambler (LFSR) |
| --- | --- | --- |
| Rate overhead | 25% | Zero (additive scrambler) |
| Run-length guarantee | Deterministic | Statistical only |
| DC balance | Deterministic (8B10B) | Statistical only |
| Control symbols | Yes, built into the code | Needs separate framing |
| Error behavior | Invalid symbols and disparity errors detect line errors | Self-synchronizing scramblers multiply each bit error into several |
| Typical use | 100BASE-X, 1000BASE-X, PCIe 1.x and 2.x, SATA | 100BASE-TX (after 4B5B), 64B/66B at 10 Gbit/s and above |

Scrambling is also used to spread spectral lines for EMI compliance, as the 100BASE-TX Idle case shows.

---

### Comparison of Codes

| Code | Levels | Self-clocking | DC balance | Run-length bound | Line rate vs data rate | Typical use |
| --- | --- | --- | --- | --- | --- | --- |
| NRZ-L | 2 | No | No | None (needs stuffing or framing) | 1.0× | UART characters, CAN with stuffing |
| NRZI (M or S) | 2 | Partial | No | None unless stuffed or coded | 1.0× | USB, HDLC, 100BASE-FX with 4B5B |
| Manchester | 2 (2 half-cells per bit) | Yes | Yes | 2 half-cells | 1.0× bit cells, 2.0× elements, about 2× bandwidth | 10BASE-T, IEC 61158-2, ControlNet |
| Differential Manchester | 2 | Yes | Yes | 2 half-cells | Same as Manchester | Token Ring, 10BASE-T1S |
| 4B5B | n/a | Improves transitions | No | 3 zeros | 1.25× | FDDI, 100BASE-X |
| MLT-3 | 3 | No | Statistical with scrambling | Depends on input | 1.0× of coded rate | 100BASE-TX |
| 8B10B | 2 | Yes | Yes (bounded RD) | 5 | 1.25× | 1000BASE-X, Fibre Channel, PCIe 1.x and 2.x, SATA, USB 3.0 |

**Highest fundamental frequency for the worst-case pattern**

| Code | Highest fundamental | Example |
| --- | --- | --- |
| NRZ-L | $R_b/2$ | 500 kHz at 1 Mbit/s |
| NRZI | $R_b/2$ | 6 MHz at 12 Mbit/s |
| Manchester | $R_b$ | 10 MHz at 10 Mbit/s |
| 4B5B + MLT-3 | $R_s/4$ | 31.25 MHz at 125 Mbaud |
| 4B5B + NRZI-M | $R_s/2$ | 62.5 MHz at 125 Mbaud |

---

### Python Implementations

#### NRZ-Family and Manchester Encoders, with Bit Stuffing

**Example**

```python
def nrz_l(bits):
    return bits

def nrzi(bits, transition_on="1", level=0):
    out = []
    for b in bits:
        if b == transition_on:
            level ^= 1
        out.append(str(level))
    return "".join(out)

def manchester_8023(bits):
    # IEEE 802.3 convention: 1 = low->high ("01"), 0 = high->low ("10")
    return "".join("01" if b == "1" else "10" for b in bits)

def diff_manchester(bits, level=0):
    # Mid-cell transition always; extra transition at cell start encodes 0
    out = []
    for b in bits:
        if b == "0":
            level ^= 1
        out.append(str(level))
        level ^= 1
        out.append(str(level))
    return "".join(out)

def can_stuff(bits):
    out, run, last = [], 0, None
    for b in bits:
        out.append(b)
        if b == last:
            run += 1
        else:
            last, run = b, 1
        if run == 5:
            s = "1" if b == "0" else "0"
            out.append(s)
            last, run = s, 1
    return "".join(out)

data = "10110001"
print(f"data        : {data}")
print(f"NRZ-L       : {nrz_l(data)}")
print(f"NRZI-M      : {nrzi(data, '1')}")
print(f"NRZI-S      : {nrzi(data, '0')}")
print(f"Manchester  : {manchester_8023(data)}")
print(f"Diff Manch. : {diff_manchester(data)}")
print(f"CAN stuffed : {can_stuff('0000011111')}  (from 0000011111)")
```

**Output**



```
data        : 10110001
NRZ-L       : 10110001
NRZI-M      : 11011110
NRZI-S      : 01110100
Manchester  : 0110010110101001
Diff Manch. : 0101100101010110
CAN stuffed : 000001111101  (from 0000011111)
```

The NRZI outputs assume an initial level of 0. Manchester `01` is low then high.

#### 4B5B, NRZI-M, and MLT-3 Chain

**Example**

```python
NIBBLE_4B5B = ["11110", "01001", "10100", "10101", "01010", "01011", "01110", "01111",
               "10010", "10011", "10110", "10111", "11010", "11011", "11100", "11101"]

def encode_4b5b(octet):
    lo, hi = octet & 0x0F, octet >> 4        # low nibble is sent first
    return NIBBLE_4B5B[lo] + NIBBLE_4B5B[hi]

def nrzi_m(bits, level=0):
    out = []
    for b in bits:
        if b == "1":
            level ^= 1
        out.append(level)
    return out

def mlt3(bits):
    cycle = [0, 1, 0, -1]
    idx, out = 0, []
    for b in bits:
        if b == "1":
            idx = (idx + 1) % 4
        out.append(cycle[idx])
    return out

code = encode_4b5b(0xA5)
print("4B5B   :", code)
print("NRZI-M :", "".join(map(str, nrzi_m(code))))
print("MLT-3  :", " ".join(f"{v:+d}" for v in mlt3(code)))

worst_zero_run = max(len(z) for a in NIBBLE_4B5B for b in NIBBLE_4B5B
                     for z in (a + b).split("1"))
min_ones = min(g.count("1") for g in NIBBLE_4B5B)
print("max zero run across any two adjacent groups:", worst_zero_run)
print("minimum ones per data group:", min_ones)
```

**Output**



```
4B5B   : 0101110110
NRZI-M : 0110100100
MLT-3  : +0 +1 +1 +0 -1 +0 +0 +1 +0 +0
max zero run across any two adjacent groups: 3
minimum ones per data group: 2
```

No data group is all zeros, so checking adjacent pairs is sufficient to establish the three-zero maximum for any data sequence.

#### 8B10B Encoder with Running Disparity

**Example**

```python
from itertools import groupby

D6 = [("100111","011000"),("011101","100010"),("101101","010010"),("110001","110001"),
      ("110101","001010"),("101001","101001"),("011001","011001"),("111000","000111"),
      ("111001","000110"),("100101","100101"),("010101","010101"),("110100","110100"),
      ("001101","001101"),("101100","101100"),("011100","011100"),("010111","101000"),
      ("011011","100100"),("100011","100011"),("010011","010011"),("110010","110010"),
      ("001011","001011"),("101010","101010"),("011010","011010"),("111010","000101"),
      ("110011","001100"),("100110","100110"),("010110","010110"),("110110","001001"),
      ("001110","001110"),("101110","010001"),("011110","100001"),("101011","010100")]
K28_6 = ("001111", "110000")
D4 = [("1011","0100"),("1001","1001"),("0101","0101"),("1100","0011"),
      ("1101","0010"),("1010","1010"),("0110","0110")]
K4 = [("1011","0100"),("0110","1001"),("1010","0101"),("1100","0011"),
      ("1101","0010"),("0101","1010"),("1001","0110"),("0111","1000")]
P7, A7 = ("1110", "0001"), ("0111", "1000")
VALID_K = {(28, y) for y in range(8)} | {(23, 7), (27, 7), (29, 7), (30, 7)}

def disparity(bits):
    return 2 * bits.count("1") - len(bits)

def enc_8b10b(value, is_k, rd):
    x, y = value & 0x1F, value >> 5
    if is_k and (x, y) not in VALID_K:
        raise ValueError("not a valid K character")
    i = 0 if rd < 0 else 1
    s6 = K28_6[i] if (is_k and x == 28) else D6[x][i]
    if disparity(s6) != 0:
        rd = -rd
    i = 0 if rd < 0 else 1
    if is_k:
        s4 = K4[y][i]
    elif y == 7:
        use_a7 = (rd < 0 and x in (17, 18, 20)) or (rd > 0 and x in (11, 13, 14))
        s4 = (A7 if use_a7 else P7)[i]
    else:
        s4 = D4[y][i]
    if disparity(s4) != 0:
        rd = -rd
    return s6 + s4, rd

def name(value, is_k):
    return f"{'K' if is_k else 'D'}{value & 0x1F}.{value >> 5}"

sequence = [(0xBC, True), (0x50, False), (0xC5, False), (0x00, False), (0xFF, False)]
rd, codes = -1, []
for value, is_k in sequence:
    rd_in = rd
    code, rd = enc_8b10b(value, is_k, rd)
    codes.append(code)
    print(f"{name(value, is_k):<6} 0x{value:02X}  RD{'+' if rd_in > 0 else '-'} -> "
          f"{code[:6]} {code[6:]}  RD{'+' if rd > 0 else '-'}")

stream = "".join(codes)
longest = max(len(list(g)) for _, g in groupby(stream))
print(f"{len(stream)} bits, ones={stream.count('1')}, longest run={longest}")
```

**Output**



```
K28.5  0xBC  RD- -> 001111 1010  RD+
D16.2  0x50  RD+ -> 100100 0101  RD-
D5.6   0xC5  RD- -> 101001 0110  RD-
D0.0   0x00  RD- -> 100111 0100  RD-
D31.7  0xFF  RD- -> 101011 0001  RD-
50 bits, ones=25, longest run=5
```

The first two symbols are the /I2/ idle ordered set (K28.5 followed by D16.2). It returns running disparity to its starting value, which is why it is called the preserving idle. The stream contains exactly as many 1s as 0s, and its longest run is five identical bits, inside the comma.

---

### Selecting a Line Code

```mermaid
flowchart TD
    S["Choose a line code"] --> Q1{"Separate clock or per-character start edge available?"}
    Q1 -- Yes --> N1["NRZ-L, with start/stop bits or bit stuffing"]
    Q1 -- No --> Q2{"Low rate, simple hardware, wide bandwidth available?"}
    Q2 -- Yes --> N2["Manchester: self-clocking and DC-free"]
    Q2 -- No --> Q3{"Cable bandwidth limited, copper at 100 Mbit/s class?"}
    Q3 -- Yes --> N3["4B5B, scrambler, MLT-3"]
    Q3 -- No --> Q4{"Optical or SerDes link needing DC balance and comma alignment?"}
    Q4 -- Yes --> N4["8B10B, or 64B/66B at higher rates"]
    Q4 -- No --> N5["4B5B with NRZI-M"]
```

**Practical guidance**

1. Start with the medium. Transformer-coupled copper needs a DC-balanced or scrambled code, and optical links and SerDes need guaranteed transitions.
2. Compare the symbol rate with cable bandwidth. Manchester doubles the required bandwidth, and block codes raise it by 25%.
3. Check whether the standard already fixes the code. In nearly all industrial networks it does, and the practical job is to verify polarity, rate, and framing conventions.
4. Decide how control symbols and delimiters are sent. Block codes provide them natively, while NRZ with stuffing relies on frame-level fields.

---

### Troubleshooting and Pitfalls

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Link will not lock on a fiber or SerDes port | Wrong rate, wrong code (8B10B versus another), or lane polarity inverted | Confirm rate and PCS type on both ends; enable SerDes polarity inversion if available |
| Manchester decoder returns inverted data | Polarity convention mismatch (IEEE 802.3 versus G. E. Thomas), or wire pair swapped | Check the PHY standard; compare against a known preamble |
| Invalid-symbol or disparity errors | Noise, a bad cable or connector, or marginal optical power | Look at error counters and signal quality at the receiver |
| Bursts of errors after long idle patterns | Receiver PLL loses lock on repetitive or edge-free data | Check scrambler and idle settings, and look at the actual waveform |
| 100BASE-TX works on short cable but not long | Attenuation of the 31.25 MHz fundamental, or marginal cabling | Run a cable certification test |
| CAN frame times vary with data | Bit stuffing makes frame length data-dependent | Use worst-case stuffed length in bus-load calculations |
| USB device misses data on a noisy line | Stuffing error or loss of edges in long runs of 1s | Inspect the NRZI waveform and stuff-bit handling |
| Wrong decoded data after a fiber or pair swap | NRZI and MLT-3 tolerate polarity inversion, but NRZ, IEEE 802.3 Manchester, and 8B10B do not | Confirm polarity handling for the specific PHY |

**Common mistakes**

- Mixing the two NRZI conventions. Always confirm whether a transition marks a 1 or a 0.
- Assuming that 4B5B alone is DC-balanced. It is not.
- Reading "1.25 Gbaud" as the payload rate. 8B10B overhead is already included in the line rate.
- Forgetting to initialize and track running disparity at link start. RD must begin in the state the standard defines.
- Quoting Manchester "baud" without saying whether half-cells or bit cells are counted.
- Using K28.7 as a comma where neighboring symbols can create false alignment.
- Treating scrambled links as deterministic. Their run-length and balance guarantees are statistical.

Exact behavior, polarity conventions, and parameter values vary by standard revision and implementation. Verify them against the PHY specification and the device datasheet.

---

**Key Points**

- Line coding turns bits into signal levels or transitions, and the choice affects clock recovery, DC balance, bandwidth, framing, and error detection.
- NRZ-L is the simplest and most bandwidth-efficient code, but it has no clock content and needs start/stop bits or bit stuffing (CAN stuffs after 5 identical bits, USB after six 1s, HDLC after five 1s).
- NRZI puts data in the presence or absence of a transition. It comes in two opposite conventions (transition on 1, or on 0), is polarity-insensitive, and still needs run-length control.
- Manchester has a mid-cell transition in every bit, so it is self-clocking and DC-free, at about twice the bandwidth of NRZ. IEEE 802.3 uses 1 = low-to-high, and other standards can differ.
- 4B5B maps nibbles to 5-bit groups with at most three consecutive 0s, at 25% overhead. It provides control symbols (I, J, K, T, R, and others) but no DC balance, so it is followed by NRZI or by a scrambler and MLT-3.
- MLT-3 cycles through 0, +1, 0, −1 on each 1, which lowers the highest fundamental to $R_s/4$ (31.25 MHz at 125 Mbaud) for Category 5 cabling.
- 8B10B maps bytes to 10-bit symbols using 5B/6B and 3B/4B sub-blocks, tracks running disparity, limits runs to five bits, and offers 12 K-characters with comma alignment. It is used in 1000BASE-X, Fibre Channel, PCIe 1.x and 2.x, SATA, and USB 3.0.
- Real PHYs chain the codes. For example, 100BASE-TX is 4B5B, scrambler, MLT-3, and 1000BASE-X is 8B10B then NRZ.
- Block codes give deterministic guarantees at a cost in rate. Scramblers cost no bandwidth but give only statistical guarantees.

**Conclusion**

Line codes are the bridge between logical bits and what a medium can carry reliably. Simple codes such as NRZ and NRZI maximize efficiency and rely on framing or stuffing for synchronization. Manchester trades bandwidth for embedded clock and DC balance, which suits low-speed, bus-powered fieldbuses. Block codes (4B5B, 8B10B) spend 25% of the line rate to guarantee transitions and control symbols, and MLT-3 and scrambling reshape the spectrum so that fast Ethernet runs on ordinary twisted pair. Working with industrial networks means knowing which code a PHY uses, how polarity and run-length behave under it, and which parts of the guarantee are deterministic and which are statistical.

**Related Topics**

- Scrambling and LFSR polynomials, including 64B/66B and 128b/130b coding
- PAM-N line coding: PAM-3, PAM-4, PAM-5 in 1000BASE-T, 10BASE-T1L, and 100BASE-T1
- Alternate Mark Inversion (AMI), HDB3, and B8ZS bipolar line codes
- Clock and data recovery (CDR), PLL design, and jitter tolerance
- Eye diagrams, intersymbol interference, and equalization
- Differential signaling and RS-485 and CAN physical layers
- CAN bit timing, synchronization, and stuffing in CAN FD
- Single Pair Ethernet: 10BASE-T1L and 10BASE-T1S physical layers
- Forward error correction and error-detecting codes on physical links
- Transformer coupling, common-mode chokes, and EMC considerations