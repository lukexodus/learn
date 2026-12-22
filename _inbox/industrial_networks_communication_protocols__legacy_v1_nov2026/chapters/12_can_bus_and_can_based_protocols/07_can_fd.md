## CAN FD


### Overview

CAN FD (Controller Area Network with Flexible Data-rate) is an extension of classical CAN 2.0 that keeps the same multi-master, priority-arbitrated broadcast model and lifts two limits:

1. **Payload size:** up to **64 bytes** per frame instead of 8.
2. **Bit rate:** the frame can switch to a faster **data bit rate** after arbitration. The arbitration phase and the acknowledgment tail stay at the slower **nominal bit rate**.

CAN FD was developed by Bosch (specification version 1.0 released in 2012) and later standardized in **ISO 11898-1:2015**. The physical layer is specified in the ISO 11898-2 series. The frame keeps the same arbitration mechanism, so message priority works exactly as in classical CAN. The frame format, CRC, bit stuffing, and bit timing are extended to support the larger payload and the second bit rate.

**Key Points**

- CAN FD frames carry up to 64 data bytes. The DLC field uses a non-linear mapping above 8 bytes (12, 16, 20, 24, 32, 48, 64).
- The **FDF** bit (recessive) marks a frame as CAN FD. The **BRS** bit (recessive) requests the switch to the data bit rate. The **ESI** bit reports the transmitter's error state.
- Arbitration always runs at the nominal rate, so the nominal rate and bus length remain linked by the propagation-delay constraint. Only the data phase can run faster.
- At high data rates the loop delay of the transceiver exceeds the bit time, so receivers' sample points are fine but the transmitter's own read-back is not. **Transmitter Delay Compensation (TDC)** solves this with a secondary sample point.
- CAN FD uses CRC-17 (payload ≤ 16 bytes) or CRC-21 (payload > 16 bytes), plus a stuff count and fixed stuff bits in the CRC field.
- There are two incompatible variants: **non-ISO** (Bosch 2012) and **ISO** (ISO 11898-1:2015). Current products use ISO.
- Classical CAN nodes cannot share a bus with active CAN FD traffic unless they are specifically FD-tolerant (protocol exception handling).
- CAN FD has no remote frames.

### Prerequisite Refresher: Classical CAN Concepts

- **Dominant and recessive levels:** A bus bit is *dominant* (logical 0) when any node actively drives it, and *recessive* (logical 1) otherwise. The bus acts as a wired-AND of all drivers.
- **Arbitration:** Contending nodes send their identifier MSB first and read the bus back. A node that sends recessive but reads dominant loses arbitration and becomes a receiver. The lowest numeric identifier wins without corrupting the frame.
- **Bit stuffing:** After five consecutive bits of the same polarity, the transmitter inserts one complementary stuff bit so receivers see enough edges to resynchronize. Six equal consecutive bits is a stuff error.
- **CRC:** The transmitter appends a cyclic redundancy check computed over the frame content. Receivers recompute it and flag a mismatch as a CRC error.
- **Error counters:** Each node keeps a Transmit Error Counter (TEC) and a Receive Error Counter (REC). A node is *error active* below 128, *error passive* at 128 or above, and *bus off* when TEC reaches 256.
- **Bit time:** A bit is divided into time quanta (TQ): a synchronization segment, propagation and phase segment 1 (combined as Seg1 in many controllers), and phase segment 2 (Seg2). The *sample point* is at the end of Seg1.

$$t_{bit} = (1 + N_{Seg1} + N_{Seg2}) \cdot t_q, \qquad t_q = \frac{BRP}{f_{clk}}, \qquad SP = \frac{1 + N_{Seg1}}{1 + N_{Seg1} + N_{Seg2}}$$

### Motivation and Standards Landscape

#### Limits of Classical CAN

| Limit | Classical CAN 2.0 | Consequence |
| --- | --- | --- |
| Payload | 0–8 bytes | Large data requires segmentation (for example ISO-TP), which adds overhead and latency |
| Bit rate | Up to 1 Mbit/s | Bus load grows quickly as ECUs and signals are added |
| Frame overhead | About 47 bits of non-data overhead for a base frame | An 8-byte frame is roughly 58% data bits before stuffing |
| Bit rate vs. length | Arbitration forces the whole frame to one rate | Faster rates require shorter buses |

#### Comparison with Related Technologies

| Property | Classical CAN | CAN FD | CAN XL |
| --- | --- | --- | --- |
| Specification | ISO 11898-1 (CAN 2.0) | ISO 11898-1:2015 | CiA 610-1, ISO 11898-1 (later edition) |
| Max payload | 8 bytes | 64 bytes | 2048 bytes |
| Arbitration rate | Up to 1 Mbit/s | Up to 1 Mbit/s (nominal) | Up to 1 Mbit/s class |
| Data-phase rate | Same as arbitration | Typically 2–5 Mbit/s (up to 8 Mbit/s with CAN SIC transceivers) | 10 Mbit/s and above [typical] |
| Remote frames | Yes | No | No |
| CRC | CRC-15 | CRC-17 / CRC-21 | Header CRC and frame CRC |

#### Standards and Documents

| Document | Scope |
| --- | --- |
| ISO 11898-1:2015 (and later editions) | Data link layer including CAN FD |
| ISO 11898-2 | High-speed physical layer (transceiver requirements, including FD loop delay and symmetry limits) |
| ISO 16845-1 | Conformance test plan for the data link layer |
| CiA 601 series | CAN FD node and system design recommendations, including CAN SIC (signal improvement capability) |
| SAE J1939-22 | J1939 over CAN FD |
| CiA 1301 | CANopen FD |
| ISO 15765-2 | Transport protocol (ISO-TP) with CAN FD support |

### Frame Format

#### Base Frame Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 255" width="960" height="255" font-family="monospace">
<title>CAN FD Base Frame Layout (svg_diagram)</title>
<text x="10" y="20" font-size="14" font-weight="bold" fill="currentColor">CAN FD Base Frame Layout (svg_diagram)</text>
<rect x="285" y="40" width="463" height="60" fill="currentColor" fill-opacity="0.12" stroke="none" />
<rect x="10" y="50" width="30" height="40" fill="none" stroke="currentColor" />
<text x="25" y="74" font-size="9" text-anchor="middle" fill="currentColor">SOF</text>
<rect x="40" y="50" width="110" height="40" fill="currentColor" fill-opacity="0.1" stroke="currentColor" />
<text x="95" y="74" font-size="10" text-anchor="middle" fill="currentColor">ID (11)</text>
<rect x="150" y="50" width="30" height="40" fill="none" stroke="currentColor" />
<text x="165" y="74" font-size="9" text-anchor="middle" fill="currentColor">RRS</text>
<rect x="180" y="50" width="30" height="40" fill="none" stroke="currentColor" />
<text x="195" y="74" font-size="9" text-anchor="middle" fill="currentColor">IDE</text>
<rect x="210" y="50" width="30" height="40" fill="currentColor" fill-opacity="0.25" stroke="currentColor" />
<text x="225" y="74" font-size="9" text-anchor="middle" fill="currentColor">FDF</text>
<rect x="240" y="50" width="30" height="40" fill="none" stroke="currentColor" />
<text x="255" y="74" font-size="9" text-anchor="middle" fill="currentColor">res</text>
<rect x="270" y="50" width="30" height="40" fill="currentColor" fill-opacity="0.25" stroke="currentColor" />
<text x="285" y="74" font-size="9" text-anchor="middle" fill="currentColor">BRS</text>
<rect x="300" y="50" width="30" height="40" fill="currentColor" fill-opacity="0.25" stroke="currentColor" />
<text x="315" y="74" font-size="9" text-anchor="middle" fill="currentColor">ESI</text>
<rect x="330" y="50" width="50" height="40" fill="none" stroke="currentColor" />
<text x="355" y="74" font-size="10" text-anchor="middle" fill="currentColor">DLC (4)</text>
<rect x="380" y="50" width="210" height="40" fill="currentColor" fill-opacity="0.1" stroke="currentColor" />
<text x="485" y="74" font-size="10" text-anchor="middle" fill="currentColor">Data 0-64 bytes</text>
<rect x="590" y="50" width="140" height="40" fill="none" stroke="currentColor" />
<text x="660" y="74" font-size="10" text-anchor="middle" fill="currentColor">SC + CRC17/21</text>
<rect x="730" y="50" width="36" height="40" fill="none" stroke="currentColor" />
<text x="748" y="74" font-size="9" text-anchor="middle" fill="currentColor">CRCd</text>
<rect x="766" y="50" width="36" height="40" fill="none" stroke="currentColor" />
<text x="784" y="74" font-size="9" text-anchor="middle" fill="currentColor">ACK</text>
<rect x="802" y="50" width="36" height="40" fill="none" stroke="currentColor" />
<text x="820" y="74" font-size="9" text-anchor="middle" fill="currentColor">ACKd</text>
<rect x="838" y="50" width="56" height="40" fill="none" stroke="currentColor" />
<text x="866" y="74" font-size="10" text-anchor="middle" fill="currentColor">EOF (7)</text>
<rect x="894" y="50" width="40" height="40" fill="none" stroke="currentColor" />
<text x="914" y="74" font-size="10" text-anchor="middle" fill="currentColor">IFS</text>
<line x1="285" y1="38" x2="285" y2="102" stroke="currentColor" stroke-dasharray="4 3" />
<line x1="748" y1="38" x2="748" y2="102" stroke="currentColor" stroke-dasharray="4 3" />
<path d="M10 106 V112 H285 V106" fill="none" stroke="currentColor" />
<text x="147" y="128" font-size="11" text-anchor="middle" fill="currentColor">Nominal rate (arbitration)</text>
<path d="M285 106 V112 H748 V106" fill="none" stroke="currentColor" />
<text x="516" y="128" font-size="11" text-anchor="middle" fill="currentColor">Data bit rate (data phase, when BRS is recessive)</text>
<path d="M748 106 V112 H934 V106" fill="none" stroke="currentColor" />
<text x="841" y="128" font-size="11" text-anchor="middle" fill="currentColor">Nominal rate</text>
<text x="10" y="160" font-size="11" fill="currentColor">Switch to the data rate at the sample point of BRS. Switch back at the sample point of the CRC delimiter.</text>
<text x="10" y="176" font-size="11" fill="currentColor">RRS is always sent dominant (it replaces RTR). FDF recessive marks a CAN FD frame.</text>
<text x="10" y="192" font-size="11" fill="currentColor">ESI: dominant = transmitter error active, recessive = transmitter error passive.</text>
<text x="10" y="208" font-size="11" fill="currentColor">Extended frames insert SRR, IDE = 1 and 18 more ID bits (ID-B) before RRS.</text>
<text x="10" y="224" font-size="11" fill="currentColor">Legend: SC = stuff count, CRCd = CRC delimiter, ACK = ACK slot, ACKd = ACK delimiter.</text>
<text x="10" y="240" font-size="11" fill="currentColor">The shaded region is transmitted at the data bit rate only when BRS = 1.</text>
</svg>

#### Field Reference

| Field | Length (bits) | Level / content | Notes |
| --- | --- | --- | --- |
| SOF | 1 | Dominant | Hard synchronization of all nodes |
| Identifier | 11 (base) or 11 + 18 (extended) | Priority and content label | Arbitration works as in classical CAN |
| RRS | 1 | Dominant | *Remote Request Substitution*. Takes the RTR position. Always dominant because CAN FD has no remote frames |
| SRR (extended only) | 1 | Recessive | Substitute remote request between ID-A and IDE |
| IDE | 1 | Dominant (base) / recessive (extended) | Selects frame format |
| FDF | 1 | Recessive | *FD Format*. Distinguishes CAN FD from classical frames |
| res | 1 | Dominant | Reserved. ISO 11898-1:2015 controllers treat a recessive value as a protocol exception event (behavior can vary by controller) |
| BRS | 1 | Recessive = switch bit rate | *Bit Rate Switch*. When dominant, the whole frame stays at the nominal rate |
| ESI | 1 | Dominant = error active, recessive = error passive | *Error State Indicator*. Sent by the transmitter |
| DLC | 4 | Data length code | Non-linear above 8 (see mapping) |
| Data | 0–512 | Payload | 0–64 bytes |
| Stuff count | 4 | 3-bit Gray code of dynamic stuff bits (mod 8) + even parity | ISO CAN FD only |
| CRC | 17 or 21 | CRC-17 (≤ 16 bytes) or CRC-21 (> 16 bytes) | Followed by fixed stuff bits (see below) |
| CRC delimiter | 1 | Recessive | Data rate ends at its sample point |
| ACK slot / delimiter | 1 + 1 | Receivers drive ACK slot dominant | At nominal rate |
| EOF | 7 | Recessive | Nominal rate |
| IFS | 3 | Recessive | Intermission |

In the extended format the order is SOF, ID-A (11), SRR, IDE (= 1), ID-B (18), RRS, FDF, res, BRS, ESI, DLC.

#### DLC to Payload Length Mapping

| DLC | 0–8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Bytes | 0–8 (equal to DLC) | 12 | 16 | 20 | 24 | 32 | 48 | 64 |

If the application payload does not match one of these lengths, the sender must pad to the next valid length. The padding value is application-defined, and the application should set it explicitly.

**Example**

```python
DLC_TO_LEN = [0, 1, 2, 3, 4, 5, 6, 7, 8, 12, 16, 20, 24, 32, 48, 64]


def len_to_dlc(n):
    """Return the smallest DLC whose frame length can hold n bytes."""
    for dlc, length in enumerate(DLC_TO_LEN):
        if length >= n:
            return dlc
    raise ValueError("payload exceeds 64 bytes")


for n in (8, 9, 30, 64):
    dlc = len_to_dlc(n)
    print(f"payload {n:>2} B -> DLC {dlc:>2} -> frame carries {DLC_TO_LEN[dlc]:>2} B")
```

**Output**

```text
payload  8 B -> DLC  8 -> frame carries  8 B
payload  9 B -> DLC  9 -> frame carries 12 B
payload 30 B -> DLC 13 -> frame carries 32 B
payload 64 B -> DLC 15 -> frame carries 64 B
```

#### Frame Phases

```mermaid
flowchart LR
    A["Arbitration phase at nominal rate: SOF, ID, RRS, IDE, FDF, res"] --> B{"BRS bit value"}
    B -- "Recessive" --> C["Switch to data bit rate at BRS sample point"]
    B -- "Dominant" --> D["Stay at nominal rate for the whole frame"]
    C --> E["Data phase: ESI, DLC, data, stuff count, CRC"]
    D --> F["Same fields at nominal rate"]
    E --> G["Switch back at CRC delimiter sample point"]
    G --> H["Nominal rate: ACK slot, ACK delimiter, EOF, IFS"]
    F --> H
```

#### Use of the Reserved and Control Bits

- **FDF = 1** with **BRS = 0** is a legal frame: it is an FD-format frame (up to 64 bytes, FD CRC) transmitted entirely at the nominal rate.
- **ESI** gives other nodes visibility of a transmitter that has become error passive, even if the error-passive node's flags are invisible on the bus.
- A classical controller that is not FD-tolerant sees the recessive FDF bit in the position of its reserved bit. It typically accepts that bit but then fails in the data phase, because the timing and CRC layout differ. See the coexistence section.

### Dual Bit Rate Operation and Bit Timing

#### Nominal and Data Bit Timing

A CAN FD controller has two independent bit-timing configurations:

| Parameter | Nominal phase | Data phase |
| --- | --- | --- |
| Prescaler | NBRP | DBRP |
| Time segments | NTSEG1, NTSEG2 | DTSEG1, DTSEG2 |
| Resynchronization jump width | NSJW | DSJW |
| Typical sample point | 75–87.5% | 60–90%, depending on rate and transceiver [typical, varies] |
| Maximum rate | 1 Mbit/s | Set by transceiver, cabling, and topology (commonly 2 or 5 Mbit/s) |

In many controllers (for example Bosch M_CAN based devices) the registers store the segment length minus one. Consult the reference manual for exact field encodings.

The ratio of data rate to nominal rate is not fixed by the protocol, but a common design uses an integer ratio (for example 500 kbit/s and 2 Mbit/s, ratio 4) because it simplifies the prescaler arrangement. Controller capabilities vary.

#### Switching Points

- The transmitter and all receivers switch to the data bit timing at the **sample point of the BRS bit** (if BRS is recessive). Part of the BRS bit is therefore sent at the nominal rate and part at the data rate.
- They switch back to nominal timing at the **sample point of the CRC delimiter**.
- Because every node uses its own sample point to trigger the switch, all nodes remain aligned within the usual synchronization tolerance.

#### Bit Timing Calculation Example

**Example**

```python
def bit_timing(f_clk, brp, seg1, seg2):
    tq = brp / f_clk
    bits = 1 + seg1 + seg2
    rate = f_clk / (brp * bits)
    sample_point = (1 + seg1) / bits
    return tq, bits, rate, sample_point


F_CLK = 80_000_000
cfg = [
    ("Nominal", 10, 12, 3),   # 500 kbit/s
    ("Data 2M", 2, 15, 4),    # 2 Mbit/s
    ("Data 5M", 1, 11, 4),    # 5 Mbit/s
]
for name, brp, s1, s2 in cfg:
    tq, bits, rate, sp = bit_timing(F_CLK, brp, s1, s2)
    print(f"{name:<8} BRP={brp:<2} tq={tq*1e9:6.1f} ns  bit={bits:>2} tq  "
          f"rate={rate/1e6:5.2f} Mbit/s  SP={sp*100:5.2f} %")
```

**Output**

```text
Nominal  BRP=10 tq= 125.0 ns  bit=16 tq  rate= 0.50 Mbit/s  SP=81.25 %
Data 2M  BRP=2  tq=  25.0 ns  bit=20 tq  rate= 2.00 Mbit/s  SP=80.00 %
Data 5M  BRP=1  tq=  12.5 ns  bit=16 tq  rate= 5.00 Mbit/s  SP=75.00 %
```

These are illustrative values for an 80 MHz CAN clock. Final settings must account for oscillator tolerance, transceiver delay, and bus topology.

#### Why Arbitration Stays Slow

Arbitration needs every node to see the same bit level within one bit time, so the signal must propagate along the bus and back before the sample point. That is the classical bus-length constraint:

$$t_{PROP\_SEG} \ge 2\,(t_{bus} + t_{drv} + t_{cmp})$$

In the data phase only one node transmits, so no node needs to compare its bit against another transmitter's bit within one bit time. That relaxes the propagation constraint, and the remaining limits are signal integrity (reflections, ringing, edge symmetry) and the transmitter's own read-back timing, which TDC addresses.

### Transmitter Delay Compensation (TDC)

A transmitting node also reads back its own bit for bit-error checking. The signal goes from the controller TX pin through the transceiver, onto the bus, and back through the transceiver receiver to the RX pin. The loop delay is typically 100–250 ns, which is a large fraction of or more than a 200 ns bit (5 Mbit/s). A transmitter that samples its RX pin at its normal sample point would read the previous bit and flag a false bit error.

TDC moves the transmitter's sample point later, to a **secondary sample point (SSP)**:

$$SSP = TDCV + TDCO$$

- **TDCV:** the measured delay between the TX edge and the RX edge, taken once per frame on the edge at the FDF-to-res transition in the arbitration phase.
- **TDCO:** a configured offset, typically close to the data-phase sample point position.
- A **TDC filter window** (for example the TDCF field in M_CAN-based controllers) ignores spurious early RX edges when the measurement is taken.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260" width="700" height="260" font-family="monospace">
<title>Transmitter Delay Compensation Timing (svg_diagram)</title>
<text x="10" y="20" font-size="14" font-weight="bold" fill="currentColor">Transmitter Delay Compensation Timing (svg_diagram)</text>
<path d="M100 45 V185 M180 45 V185 M260 45 V185 M340 45 V185 M420 45 V185 M500 45 V185 M580 45 V185" fill="none" stroke="currentColor" stroke-opacity="0.2" />
<text x="10" y="78" font-size="11" fill="currentColor">TXD</text>
<text x="10" y="158" font-size="11" fill="currentColor">RXD</text>
<text x="140" y="52" font-size="10" text-anchor="middle" fill="currentColor">1</text>
<text x="220" y="52" font-size="10" text-anchor="middle" fill="currentColor">0</text>
<text x="300" y="52" font-size="10" text-anchor="middle" fill="currentColor">1</text>
<text x="380" y="52" font-size="10" text-anchor="middle" fill="currentColor">1</text>
<text x="460" y="52" font-size="10" text-anchor="middle" fill="currentColor">0</text>
<text x="540" y="52" font-size="10" text-anchor="middle" fill="currentColor">1</text>
<path d="M100 60 H180 V90 H260 V60 H420 V90 H500 V60 H580" fill="none" stroke="currentColor" stroke-width="2.5" />
<path d="M100 140 H250 V170 H330 V140 H490 V170 H570 V140 H650" fill="none" stroke="currentColor" stroke-width="2.5" />
<line x1="240" y1="45" x2="240" y2="185" stroke="#e5534b" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="310" y1="45" x2="310" y2="185" stroke="currentColor" stroke-width="1.5" />
<line x1="180" y1="112" x2="250" y2="112" stroke="currentColor" stroke-width="1.5" marker-end="url(#tdcArrow)" />
<line x1="250" y1="112" x2="310" y2="112" stroke="currentColor" stroke-width="1.5" marker-end="url(#tdcArrow)" />
<text x="215" y="106" font-size="10" text-anchor="middle" fill="currentColor">TDCV</text>
<text x="280" y="106" font-size="10" text-anchor="middle" fill="currentColor">TDCO</text>
<text x="240" y="198" font-size="10" text-anchor="middle" fill="#e5534b">primary SP</text>
<text x="310" y="198" font-size="10" text-anchor="middle" fill="currentColor">SSP</text>
<text x="10" y="222" font-size="11" fill="currentColor">SSP = TDCV + TDCO, measured from the start of the transmitted bit (bit 1 starts at x = 180).</text>
<text x="10" y="238" font-size="11" fill="currentColor">TDCV: loop delay measured on an edge in the arbitration phase. TDCO: configured offset.</text>
<text x="10" y="254" font-size="11" fill="currentColor">At the primary sample point the RXD pin still shows the previous bit, which would cause a false bit error.</text>
</svg>

Practical notes:

- TDC is commonly enabled when the data bit rate is above about 1 Mbit/s, and it is generally needed at 2 Mbit/s and above on real transceivers. The exact threshold depends on the transceiver loop delay and the controller [typical guidance, varies].
- Receivers do not need TDC, because they only sample the bus and do not compare it with their own transmitted bit.
- ISO 11898-2 limits transceiver loop delay and bit-time asymmetry for CAN FD-capable parts. Verify the datasheet values against the planned data rate.

### Arbitration and Coexistence with Classical CAN

#### Arbitration Rules

Arbitration works bit by bit at the nominal rate on the identifier and the control bits that follow it. The lowest identifier wins. When identifiers are equal, the following bits decide:

| Contending frames (same identifier and format) | Deciding bit | Winner |
| --- | --- | --- |
| Classical data frame vs CAN FD frame | r0 (dominant in classical) vs FDF (recessive) | Classical data frame |
| Classical remote frame vs CAN FD frame | RTR (recessive) vs RRS (dominant) | CAN FD frame |
| Base frame vs extended frame with same leading 11 bits | SRR/RTR and IDE | Base frame |
| Two CAN FD frames | Identifier bits | Lower identifier |

Different message types should never share an identifier in practice, so these tie-breaks are a defensive detail rather than a design feature.

#### Mixed Networks

| Node type | Behavior when an FD frame appears |
| --- | --- |
| **CAN FD capable** | Receives and sends both classical and FD frames |
| **Classical (not FD tolerant)** | Misinterprets the data phase and CRC. Sends error frames, disturbing the bus |
| **FD tolerant (protocol exception handling)** | An ISO 11898-1:2015 controller with FD operation disabled sees FDF and goes into a *protocol exception* state. It ignores the rest of the frame until it observes 11 recessive bits. It neither acknowledges nor disturbs the frame |

Design guidance:

- Mixed classical and FD nodes on the same segment are safe only if every classical node is a protocol-exception-capable (FD-tolerant) controller, or if FD traffic is kept off that segment.
- Gateways between FD and classical segments must split or repack payloads larger than 8 bytes, and they must handle the loss of the BRS and ESI information.
- Controllers expose a protocol exception handling disable bit (for example `PXHD` in M_CAN-based devices). Verify the default and the behavior in the reference manual.

### Error Detection and Fault Confinement

#### Mechanisms Retained from Classical CAN

Bit error, stuff error, form error, ACK error, and CRC error detection all remain. Error signaling uses the same structure: an error flag (6 dominant bits for an error-active node, 6 recessive bits for an error-passive node) followed by an 8-bit recessive error delimiter. The TEC/REC counters, the error-active/error-passive/bus-off states, and the 128 × 11 recessive-bit recovery rule are unchanged. A node that is error passive transmits ESI recessive.

#### Stuffing in CAN FD

| Region | Stuffing rule |
| --- | --- |
| SOF to end of data field | Dynamic: complementary stuff bit after 5 equal bits |
| Stuff count and CRC sequence | **Fixed**: one stuff bit before the first bit of the field and then after every 4 bits, always the complement of the preceding bit |
| CRC delimiter and later fields | No stuffing |

Fixed stuff bits mean the CRC field has a known, constant length, so a flipped bit cannot shift the CRC field boundary. The resulting CRC field length (including the 4-bit stuff count, the CRC, and the fixed stuff bits) is 27 bits for CRC-17 and 32 bits for CRC-21.

A violation of a fixed stuff bit is treated as a stuff error. A stuff count or parity mismatch is treated as a form error in ISO 11898-1:2015 [verify against the standard version used].

#### Stuff Count

Before the CRC, the transmitter sends the number of dynamic stuff bits it inserted (modulo 8) as a 3-bit Gray code, followed by an even parity bit. Receivers compare this count with their own count of destuffed bits. This protects against the weakness of classical CAN, where an error that deletes or creates a stuff bit could shift the following bits and escape the CRC check.

**Example**

```python
GRAY3 = ["000", "001", "011", "010", "110", "111", "101", "100"]


def stuff_count_field(n_dynamic_stuff_bits):
    gray = GRAY3[n_dynamic_stuff_bits % 8]
    parity = str(gray.count("1") % 2)   # even parity over the 3 Gray bits
    return gray + parity


for n in (0, 1, 5, 8, 13):
    print(f"dynamic stuff bits = {n:>2} -> stuff count field {stuff_count_field(n)}")
```

**Output**

```text
dynamic stuff bits =  0 -> stuff count field 0000
dynamic stuff bits =  1 -> stuff count field 0011
dynamic stuff bits =  5 -> stuff count field 1111
dynamic stuff bits =  8 -> stuff count field 0000
dynamic stuff bits = 13 -> stuff count field 1111
```

#### CRC Polynomials

CAN FD uses two CRCs, chosen by payload length, so that the Hamming distance stays at 6 for each payload range:

$$G_{17}(x) = x^{17} + x^{16} + x^{14} + x^{13} + x^{11} + x^{6} + x^{4} + x^{3} + x + 1 \quad (\texttt{0x3685B})$$



$$G_{21}(x) = x^{21} + x^{20} + x^{13} + x^{11} + x^{7} + x^{4} + x^{3} + 1 \quad (\texttt{0x302899})$$

| Payload | CRC |
| --- | --- |
| 0–16 bytes | CRC-17 |
| 20–64 bytes | CRC-21 |

The CRC is computed over the destuffed bit stream from SOF through the end of the data field. Classical CAN uses CRC-15 with polynomial `0x4599`.

#### ISO CAN FD vs Non-ISO CAN FD

| Aspect | Non-ISO CAN FD (Bosch 2012) | ISO CAN FD (ISO 11898-1:2015) |
| --- | --- | --- |
| Stuff count field | No | Yes (Gray code + parity) |
| Stuffing in CRC field | Dynamic, as in classical CAN | Fixed stuff bits |
| CRC register preset | All zero | Non-zero preset, so leading dominant bits change the CRC |
| Interoperability | Not interoperable with ISO CAN FD | Not interoperable with non-ISO CAN FD |
| Use | Early devices and legacy implementations | All current products |

A node set to the wrong variant will see CRC or form errors on every FD frame. Many controllers offer a non-ISO mode (for example `NISO` in M_CAN-based devices, `fd-non-iso` in Linux SocketCAN) for compatibility testing.

#### Error Frames in the Data Phase

The error flag and delimiter structure is the same as classical CAN. The handling of the bit rate during error signaling in the data phase, and the switch back to the nominal rate, is defined in ISO 11898-1 and implemented in the controller. Controller behavior should be checked against the reference manual and conformance results [behavior may vary by controller].

### Performance and Throughput

#### Frame Time Model

Let $L$ be the payload length in bytes after DLC rounding, and let $N_{arb}$ be the number of bits sent at the nominal rate before the data phase (17 for base frames, 36 for extended). Without dynamic stuffing:

$$N_{nom} = N_{arb} + 13, \qquad N_{data} = 5 + 8L + N_{crc}$$

where 13 covers the CRC delimiter, ACK slot, ACK delimiter, EOF, and intermission, and 5 covers ESI and DLC. $N_{crc}$ is 27 for $L \le 16$ and 32 otherwise.

$$T_{frame} = \frac{N_{nom}}{f_{nom}} + \frac{N_{data}}{f_{data}}, \qquad R_{eff} = \frac{8L}{T_{frame}}$$

The worst-case number of dynamic stuff bits over the stuffed region (SOF through end of data) is:

$$N_{stuff,max} = \left\lfloor \frac{N_{arb} + 5 + 8L - 1}{4} \right\rfloor$$

This model treats the BRS bit as a nominal-rate bit (the real switch happens at its sample point) and counts fixed stuff bits through the constant CRC field length. It is an approximation for planning, not a replacement for a bus analyzer.

**Example**

```python
DLC_TO_LEN = [0, 1, 2, 3, 4, 5, 6, 7, 8, 12, 16, 20, 24, 32, 48, 64]


def round_len(n):
    return next(l for l in DLC_TO_LEN if l >= n)


def classic_time_us(payload, bps, worst=False):
    bits = 34 + 8 * payload + 13
    if worst:
        bits += (34 + 8 * payload - 1) // 4
    return bits / bps * 1e6


def fd_time_us(payload, nom_bps, data_bps, extended=False, worst=False):
    length = round_len(payload)
    arb = 36 if extended else 17
    crc_field = 27 if length <= 16 else 32
    nom = arb + 13
    data = 5 + 8 * length + crc_field
    if worst:
        total = (arb + 5 + 8 * length - 1) // 4
        s_arb = (arb - 1) // 4
        nom += s_arb
        data += total - s_arb
    return nom / nom_bps * 1e6 + data / data_bps * 1e6


rows = [
    ("Classic 8 B 500k", 8, classic_time_us(8, 500_000), classic_time_us(8, 500_000, True)),
    ("FD 8 B 500k/2M", 8, fd_time_us(8, 500_000, 2_000_000), fd_time_us(8, 500_000, 2_000_000, worst=True)),
    ("FD 64 B 500k/2M", 64, fd_time_us(64, 500_000, 2_000_000), fd_time_us(64, 500_000, 2_000_000, worst=True)),
    ("FD 64 B 500k/5M", 64, fd_time_us(64, 500_000, 5_000_000), fd_time_us(64, 500_000, 5_000_000, worst=True)),
]

print(f"{'case':<18}{'best us':>9}{'worst us':>10}{'Mbit/s':>8}")
for name, n, best, worst in rows:
    print(f"{name:<18}{best:>9.1f}{worst:>10.1f}{n * 8 / best:>8.3f}")
```

**Output**

```text
case                 best us  worst us  Mbit/s
Classic 8 B 500k       222.0     270.0   0.288
FD 8 B 500k/2M         108.0     124.5   0.593
FD 64 B 500k/2M        334.5     407.0   1.531
FD 64 B 500k/5M        169.8     203.6   3.015
```

Moving 64 bytes with classical CAN at 500 kbit/s takes eight 8-byte frames, about $8 \times 222 = 1776\ \mu s$ without stuffing, versus about $334.5\ \mu s$ for one CAN FD frame at 500 kbit/s / 2 Mbit/s, which is roughly 5.3 times less bus time. The speedup comes from both the larger payload (less overhead per byte) and the faster data phase.

#### Observations

- The nominal-rate portion (arbitration, ACK, EOF, IFS) is a fixed cost of about 30 bit times at the slow rate for a base frame. For short payloads it dominates the frame time, so raising the data rate yields smaller gains for 8-byte frames than for 64-byte frames.
- Latency analysis for fixed-priority non-preemptive scheduling still applies. Blocking by a lower-priority frame is now the longest FD frame's transmission time, so mixing 64-byte frames with short, deadline-critical frames increases worst-case blocking.
- Error recovery cost also grows, because a retransmission repeats a longer frame.

### Physical Layer

- **Transceivers:** Use transceivers qualified for CAN FD (ISO 11898-2:2016 or later). Classical-only transceivers may have loop delays and edge asymmetry that break FD data phases above about 1 Mbit/s.
- **CAN SIC (Signal Improvement Capability):** CiA 601-4 specifies transceivers that actively suppress ringing after dominant-to-recessive transitions. This allows data rates up to 8 Mbit/s on topologies where standard transceivers would be limited to about 5 Mbit/s. The specification was later incorporated into the ISO 11898-2 family.
- **Topology:** Keep a linear bus with 120 Ω termination at both ends. Keep stubs short. Reflections from long stubs corrupt data at high rates.
- **Practical data-rate guidance** (typical, varies with cable, stubs, and transceiver):

| Data bit rate | Typical topology |
| --- | --- |
| Up to 2 Mbit/s | Conventional multi-drop bus with moderate stub lengths |
| 5 Mbit/s | Short bus, carefully controlled stubs, TDC required |
| Up to 8 Mbit/s | CAN SIC transceivers, restricted topologies (for example star or short point-to-point segments) [Inference] |

- **Common-mode choke and EMC:** Higher edge rates raise emissions. Evaluate chokes and filters against both signal integrity and emission limits.
- **Bit-time symmetry:** The data phase is sensitive to asymmetry between dominant and recessive bit lengths at the receiver. Check the transceiver datasheet figures against the planned bit time.

### Programming CAN FD

#### Linux SocketCAN Configuration

**Example**

```bash
# Bring up a CAN FD interface: 500 kbit/s nominal, 2 Mbit/s data
sudo ip link set can0 up type can \
    bitrate 500000 sample-point 0.8 \
    dbitrate 2000000 dsample-point 0.8 \
    fd on

# Optional: non-ISO mode, for testing against legacy non-ISO devices
# sudo ip link set can0 up type can bitrate 500000 dbitrate 2000000 fd on fd-non-iso on

# Optional: automatic TDC (iproute2 and kernel support depend on version)
# sudo ip link set can0 type can tdc-mode auto

# Inspect settings and state
ip -details link show can0

# Send a 12-byte FD frame with BRS (flags nibble: 1 = BRS, 2 = ESI)
cansend can0 123##1112233445566778899AABBCC

# Generate FD frames with bit rate switch
cangen can0 -f -b -g 10

# Monitor traffic and bus load (nominal,data rates)
candump can0
canbusload can0@500000,2000000
```

The physical interface MTU becomes 72 bytes when FD is enabled. Option names, TDC support, and defaults depend on the kernel, iproute2, and CAN driver versions. The `vcan` virtual interface can carry FD frames when its MTU is set to the FD value, but it does not model bit timing or arbitration.

#### Sending FD Frames in C (SocketCAN)

**Example**

```c
#include <linux/can.h>
#include <linux/can/raw.h>
#include <net/if.h>
#include <stdint.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <unistd.h>

int open_canfd_socket(const char *ifname)
{
    int s = socket(PF_CAN, SOCK_RAW, CAN_RAW);
    struct ifreq ifr;
    memset(&ifr, 0, sizeof(ifr));
    strncpy(ifr.ifr_name, ifname, IFNAMSIZ - 1);
    ioctl(s, SIOCGIFINDEX, &ifr);

    int enable = 1;   /* allow canfd_frame reads and writes */
    setsockopt(s, SOL_CAN_RAW, CAN_RAW_FD_FRAMES, &enable, sizeof(enable));

    struct sockaddr_can addr;
    memset(&addr, 0, sizeof(addr));
    addr.can_family  = AF_CAN;
    addr.can_ifindex = ifr.ifr_ifindex;
    bind(s, (struct sockaddr *)&addr, sizeof(addr));
    return s;
}

int send_fd_frame(int s)
{
    struct canfd_frame f;
    memset(&f, 0, sizeof(f));
    f.can_id = 0x123;
    f.len    = 12;            /* must be a valid FD length: 0-8, 12, 16, 20, 24, 32, 48, 64 */
    f.flags  = CANFD_BRS;     /* request bit rate switch */
    for (int i = 0; i < f.len; i++)
        f.data[i] = (uint8_t)i;
    return write(s, &f, CANFD_MTU) == CANFD_MTU ? 0 : -1;
}

/* When reading, a return value of CAN_MTU means a classical frame,
 * and CANFD_MTU means an FD frame. */
```

Lengths that are not valid FD sizes are rounded up by the driver, and the content of the padding bytes is driver-dependent. The application should pad explicitly. Error handling is omitted for brevity.

#### Python (python-can)

**Example**

```python
import can

with can.Bus(interface="socketcan", channel="can0", fd=True) as bus:
    msg = can.Message(
        arbitration_id=0x123,
        is_extended_id=False,
        is_fd=True,
        bitrate_switch=True,
        data=bytes(range(12)),
    )
    bus.send(msg)
    rx = bus.recv(timeout=1.0)
    if rx is not None:
        print(rx)
```

### Hardware Controllers

Most CAN FD controllers expose the same functional building blocks. Bosch M_CAN is a widely used IP core, found in MCUs such as the STM32 FDCAN peripherals, and similar structures exist in other vendors' controllers.

| Function | Typical register or field (M_CAN-style) | Notes |
| --- | --- | --- |
| Enable FD operation | `CCCR.FDOE` | Allow FD frames |
| Enable bit rate switching | `CCCR.BRSE` | Allow BRS in transmitted frames |
| ISO / non-ISO selection | `CCCR.NISO` | Set only for legacy compatibility |
| Protocol exception handling | `CCCR.PXHD` | Controls whether FD frames are ignored when FD is disabled |
| Disable automatic retransmission | `CCCR.DAR` | Single-shot mode |
| Nominal bit timing | `NBTP` (`NBRP`, `NTSEG1`, `NTSEG2`, `NSJW`) | Segment values often stored minus one |
| Data bit timing | `DBTP` (`DBRP`, `DTSEG1`, `DTSEG2`, `DSJW`, `TDC` enable) | Separate from nominal |
| TDC offset and filter | `TDCR` (`TDCO`, `TDCF`) | Offset and filter window |
| Measured loop delay | `PSR.TDCV` | Read-only |
| Message storage | Message RAM with elements sized for 64 bytes | Element size is configurable |

Details differ between devices. Many products also provide SPI-attached CAN FD controllers (for example the MCP2518FD family) for MCUs without a CAN FD peripheral. Register names, reset values, and TDC behavior should be taken from the specific reference manual.

### Higher-Layer Protocols on CAN FD

| Protocol | CAN FD usage |
| --- | --- |
| **ISO 15765-2 (ISO-TP)** | Supports a transmit data length (CAN_DL) up to 64 bytes. Single frames with CAN_DL above 8 use an escape sequence and carry up to 62 payload bytes with normal addressing. First frames can extend the length field beyond 4095 bytes |
| **UDS (ISO 14229) over CAN** | Uses ISO-TP. Larger frames speed up flash programming and data transfer |
| **SAE J1939-22** | Defines CAN FD operation for J1939 networks, including 64-byte frames and multi-PG frames [details depend on the document revision] |
| **CANopen FD (CiA 1301)** | Extends CANopen PDOs and SDO transfers to use CAN FD payloads up to 64 bytes |
| **AUTOSAR** | CAN driver and interface modules support FD frames, with per-controller FD and BRS configuration |

Larger frames allow several PDUs or signal groups to be packed into one frame. This reduces overhead, but it couples the update rates of the grouped signals.

### Migration and Design Guidelines

1. **Segment the network by capability.** Keep classical-only nodes off any segment that carries FD traffic, or confirm that those nodes are FD-tolerant.
2. **Choose the rates deliberately.** Choose the nominal rate for the longest bus and the data rate for the topology and transceivers. A 500 kbit/s nominal and 2 Mbit/s data combination is a common starting point.
3. **Plan the frame sizes.** Use frames sized for the data they carry. A 64-byte frame holds the bus longer than eight 8-byte frames in total, but a single long frame blocks higher-priority traffic for its full duration.
4. **Use consistent ISO mode.** Set all nodes to ISO CAN FD unless a documented legacy reason requires otherwise.
5. **Configure TDC on every node that transmits above about 1 Mbit/s.**
6. **Plan gateways.** Define how FD payloads map to classical frames, including padding, segmentation, and the effect on timing.
7. **Re-run schedulability and bus-load analysis.** Use the FD frame-time model rather than classical frame lengths.
8. **Test with real hardware.** Measure sample points and signal quality with an oscilloscope and a CAN FD capable analyzer.

### Failure Modes and Pitfalls

| Problem | Likely cause | Mitigation |
| --- | --- | --- |
| Errors only during the data phase | Data bit timing or sample point wrong, TDC off or misconfigured, reflections | Verify DBTP and TDC, shorten stubs, check termination |
| Error frames when an FD node joins a classical bus | Classical nodes are not FD-tolerant | Segment the network, replace or reconfigure the classical controllers |
| Every FD frame gives CRC or form errors | ISO / non-ISO mismatch between nodes | Align all nodes to ISO CAN FD |
| False bit errors at the transmitter | Loop delay exceeds the sample point, TDC missing | Enable TDC and set TDCO near the data-phase sample point |
| Frames silently padded or truncated | Payload length not in the DLC set | Pad in the application to a valid length |
| Higher-priority frames delayed more than expected | 64-byte frames in lower-priority traffic raise blocking time | Include FD frame times in the response-time analysis, limit long frames on tight segments |
| Data rate works on the bench but not in the vehicle | Different topology, longer stubs, extra connectors | Validate on the final harness |
| BRS expected but frame is slow | Application or driver sent BRS = 0 | Check driver flags (for example `CANFD_BRS`) and the controller `BRSE` setting |
| Gateway drops or corrupts payloads | Missing padding or segmentation rules | Define explicit mapping, test boundary lengths |

### Best Practices

- Use ISO CAN FD and a CAN FD capable transceiver on every node of an FD segment.
- Configure nominal and data timing separately, and record the sample points and TDC settings in the design documentation.
- Enable and verify TDC at every node whose data bit rate is above about 1 Mbit/s.
- Limit stubs and verify signal integrity at the actual data rate.
- Keep deadline-critical frames short, and place long FD frames at lower priority.
- Add application-level protection (sequence counters, end-to-end checks) for safety-relevant data, because the link layer still allows rare inconsistent duplicates or omissions at the end of a frame.
- Test coexistence behavior explicitly: protocol exception handling, error counters, and bus-off recovery with mixed devices.
- Verify conformance claims against ISO 16845-1 test results where available.

**Conclusion**

CAN FD keeps the arbitration, priority scheme, and fault-confinement model of classical CAN while removing its two main constraints: the 8-byte payload and the single bit rate. The frame adds the FDF, BRS, and ESI bits, a nonlinear DLC mapping up to 64 bytes, new CRC polynomials with a stuff count and fixed stuff bits, and an independent data-phase bit timing. Because arbitration still runs at the nominal rate, bus length and node count are governed by the nominal rate, while the data phase is limited mainly by signal integrity. Transmitter delay compensation makes the high data rates possible by moving the transmitter's own sample point. Successful deployments depend on matching ISO modes, using FD-capable transceivers, managing coexistence with classical nodes, and re-evaluating latency and bus load with FD frame lengths.

**Related Topics**

- CAN identifiers, arbitration, and message priority
- CAN error detection, fault confinement, and bus off recovery
- CAN bit timing, synchronization, and sample point configuration
- CAN physical layer (ISO 11898-2), CAN SIC, and transceiver selection
- CAN XL (CiA 610-1) and its priority and acceptance fields
- CAN FD Light (CiA 604-1)
- ISO-TP (ISO 15765-2) and UDS diagnostics over CAN FD
- SAE J1939-22 and CANopen FD (CiA 1301)
- CAN FD gateway design and signal packing
- Worst-case response-time analysis for CAN FD networks
- CAN FD conformance testing (ISO 16845-1) and fault injection
- CANsec and security for CAN-based networks