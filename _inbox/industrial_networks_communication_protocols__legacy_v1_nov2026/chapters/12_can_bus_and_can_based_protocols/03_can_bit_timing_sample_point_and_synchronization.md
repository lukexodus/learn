## CAN Bit Timing, Sample Point, and Synchronization


### Overview

CAN is an asynchronous serial protocol: no clock line is transmitted, and every node generates its own bit timing from a local oscillator. For a network of such nodes to agree on where each bit starts and when to read it, the CAN data link layer specifies a **bit timing model** that divides each bit into segments, defines one **sample point** at which the bus level is read, and provides two **synchronization** mechanisms (hard synchronization and resynchronization) that correct phase and frequency errors between nodes.

Bit timing is also tightly coupled to the physical layer. During arbitration, every transmitter must read back the bus within the same bit, so the signal propagation delay through the cable and transceivers has to fit inside the bit before the sample point. Incorrect bit timing is one of the most common causes of CAN communication failures: error frames, bus-off events, or a network that works on the bench and fails in the installation.

**Key Points**

- A CAN bit is divided into **Sync_Seg, Prop_Seg, Phase_Seg1, and Phase_Seg2**, each measured in integer multiples of the **time quantum** ($t_q$).
- The **sample point** lies at the end of Phase_Seg1. It is usually set between about 75 % and 90 % of the bit time, depending on bus length, bit rate, and the controller's timing registers.
- **Hard synchronization** happens on the first recessive-to-dominant edge (start of frame). **Resynchronization** happens on later recessive-to-dominant edges within a frame and lengthens or shortens the phase segments by up to the **Synchronization Jump Width (SJW)**.
- Oscillator tolerance is limited by both the SJW and the phase-segment lengths. Long runs of equal bits are limited by bit stuffing, which guarantees an edge at least every 5 bit times in classical CAN data.
- CAN FD uses **two separate bit timing configurations**, one for the arbitration phase (nominal) and one for the data phase (data), plus **Transmitter Delay Compensation (TDC)** to keep the data-phase sample point reliable.
- Register names, ranges, and field encodings differ between controllers. The formulas here follow the ISO 11898-1 model, and the exact programming model must be taken from the controller reference manual.

### Why Bit Timing Matters

CAN's arbitration scheme requires a transmitter to compare the bit it sends with the level it reads from the bus, in the same bit time. Three consequences follow:

1. The signal must travel from the transmitter to the most distant node and back, and settle, before the sample point.
2. All nodes must sample at nearly the same position in the bit, despite different oscillators, temperatures, and propagation delays.
3. Edges must arrive often enough to let each node continually correct its phase.

```mermaid
flowchart TD
    A["Bit rate and bus length requirements"] --> B["Choose time quantum and quanta per bit"]
    B --> C["Allocate Prop_Seg, Phase_Seg1, Phase_Seg2"]
    C --> D["Set sample point and SJW"]
    D --> E{"Propagation constraint met?"}
    E -- "No" --> B
    E -- "Yes" --> F{"Oscillator tolerance constraint met?"}
    F -- "No" --> B
    F -- "Yes" --> G["Program controller registers and validate on the bus"]
```

### The Bit Time Model

#### Time Quantum

All segment lengths are integer multiples of the time quantum, which is derived from the controller's clock by a prescaler:

$$t_q=\frac{BRP}{f_{clk}}$$

where $BRP$ is the baud rate prescaler value and $f_{clk}$ is the CAN clock frequency (the clock supplied to the CAN module, which can differ from the CPU clock).

#### Bit Segments

| Segment | Length (in $t_q$) | Function |
| --- | --- | --- |
| Sync_Seg | Fixed at 1 | The expected location of the recessive-to-dominant edge. Edges are expected to occur within this segment |
| Prop_Seg | 1 to 8 (typical range, controller dependent) | Compensates the physical propagation delay on the bus and in the nodes (round trip) |
| Phase_Seg1 | 1 to 8 (typical) | Buffer before the sample point. Can be lengthened by resynchronization |
| Phase_Seg2 | 1 to 8 (typical) | Buffer after the sample point. Can be shortened by resynchronization |

The total number of time quanta per bit is:

$$N_{tq}=1+N_{Prop}+N_{PS1}+N_{PS2}$$

and the nominal bit time and bit rate are:

$$t_{bit}=N_{tq}\,t_q,\qquad f_{bit}=\frac{1}{t_{bit}}=\frac{f_{clk}}{BRP\cdot N_{tq}}$$

Many controllers combine Prop_Seg and Phase_Seg1 into a single register field, usually called Time Segment 1 (TSEG1), with Phase_Seg2 in Time Segment 2 (TSEG2). In that case:

$$TSEG1=N_{Prop}+N_{PS1},\qquad TSEG2=N_{PS2}$$

Some register encodings store the value minus one, so a field value of $n$ represents $n+1$ time quanta. This detail varies and must be checked in the controller manual.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 330" width="860" height="330" role="img">
<title>CAN Bit Time Segments and Sample Point (svg_diagram)</title>
<rect x="0" y="0" width="860" height="330" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">CAN Bit Time Segments and Sample Point (svg_diagram)</text>
<rect x="60" y="70" width="60" height="70" fill="#fdecea" stroke="#333333" stroke-width="2" />
<text x="90" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Sync_Seg</text>
<text x="90" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">1 tq</text>
<rect x="120" y="70" width="180" height="70" fill="#fff6cf" stroke="#333333" stroke-width="2" />
<text x="210" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Prop_Seg</text>
<text x="210" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">covers propagation delay</text>
<rect x="300" y="70" width="240" height="70" fill="#e6f4e6" stroke="#333333" stroke-width="2" />
<text x="420" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Phase_Seg1</text>
<text x="420" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">may be lengthened (up to SJW)</text>
<rect x="540" y="70" width="180" height="70" fill="#e8f2ff" stroke="#333333" stroke-width="2" />
<text x="630" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Phase_Seg2</text>
<text x="630" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">may be shortened (up to SJW)</text>
<line x1="540" y1="55" x2="540" y2="160" stroke="#c0392b" stroke-width="3" stroke-dasharray="6,4" />
<text x="540" y="50" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c0392b">Sample point</text>
<line x1="60" y1="175" x2="720" y2="175" stroke="#333333" stroke-width="1.5" />
<line x1="60" y1="170" x2="60" y2="180" stroke="#333333" stroke-width="1.5" />
<line x1="720" y1="170" x2="720" y2="180" stroke="#333333" stroke-width="1.5" />
<text x="390" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Nominal bit time = Nominal bit time = N_tq × t_q</text>
<polyline points="60,255 120,255 120,225 300,225 300,225 720,225" fill="none" stroke="#333333" stroke-width="2.5" />
<text x="40" y="259" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#444444">Rec.</text>
<text x="40" y="229" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#444444">Dom.</text>
<text x="430" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">A recessive-to-dominant edge is expected inside Sync_Seg. Phase errors are corrected by changing Phase_Seg1 or Phase_Seg2.</text>
</svg>

#### Sample Point

The sample point is the instant at which the bus level is read and interpreted as the bit value. It lies at the boundary between Phase_Seg1 and Phase_Seg2:

$$SP=\frac{1+N_{Prop}+N_{PS1}}{N_{tq}}\times100\ \%$$

Choosing the sample point is a trade-off:

| Sample point | Advantages | Disadvantages |
| --- | --- | --- |
| Later (for example 87.5 %) | More time for propagation delay and transceiver delay, which allows longer buses and slower-settling signals | Less time after the sample point for Phase_Seg2, which limits resynchronization range and oscillator tolerance |
| Earlier (for example 75 %) | Larger Phase_Seg2, which improves tolerance to oscillator error | Less propagation budget, which shortens the usable bus |

Commonly used recommendations are summarized below. They are typical guidance, and the right value depends on the specific network, so the application profile or OEM specification takes precedence.

| Bit rate | Typical sample point guidance |
| --- | --- |
| 1 Mbit/s | about 75 % |
| 500 kbit/s | about 87.5 % |
| 250 kbit/s and below | about 87.5 % |

CANopen (CiA 301) recommends about 87.5 % for all bit rates except 1 Mbit/s (75 %), and DeviceNet specifies particular segment settings for its three bit rates [Inference: confirm the figures in the current CiA 301 and ODVA specifications]. SAE J1939 and ISO 15765 networks also specify sample points, commonly in the 80 % to 87.5 % range.

An important consequence is that **all nodes on one network should be configured with sample points that are close to each other**, ideally identical. Different sample points reduce the effective timing margin of every node, because the tolerance budget has to cover the spread between them.

### Synchronization

#### Why It Is Needed

Each node's clock differs slightly from the others because of oscillator tolerance, temperature drift, and aging. Without correction, phase error would accumulate over a frame (up to 130 bits or more) and nodes would sample at the wrong place. CAN controls this error by constantly re-aligning every receiving node to the transmitter's edges.

#### Hard Synchronization

Hard synchronization occurs on the first recessive-to-dominant edge after a bus idle period, which is the leading edge of the Start of Frame bit (and also in certain cases at the start of an error or overload frame). When a node detects this edge during bus idle:

- It restarts its internal bit time so that the edge is treated as falling within Sync_Seg.
- No limit applies to the correction. The bit timing restarts from the edge.

Hard synchronization therefore aligns all receiving nodes to the transmitter at the start of each frame.

#### Resynchronization

During a frame, every recessive-to-dominant edge is used for resynchronization, but only if the node is not currently the transmitter of the bit that produced the edge [Inference: some implementations also resynchronize on the transmitter's own edge under defined conditions; follow the controller manual]. The controller measures the phase error $e$, the offset of the edge from the Sync_Seg position, in time quanta:

| Edge position | Phase error | Node action |
| --- | --- | --- |
| Within Sync_Seg | $e=0$ | No adjustment |
| After Sync_Seg, inside Prop_Seg or Phase_Seg1 (edge late, node clock is fast) | $e>0$ | Lengthen Phase_Seg1 by $\min(e,\,SJW)$ |
| Before Sync_Seg, inside Phase_Seg2 of the previous bit (edge early, node clock is slow) | $e<0$ | Shorten Phase_Seg2 by $\min(\lvert e\rvert,\,SJW)$ |

If the phase error is larger than the SJW, only $SJW$ time quanta of correction are made in that bit, and the remainder is corrected at the next edges. If an edge arrives during bus idle the correction is a hard synchronization instead.

```mermaid
flowchart TD
    A["Recessive-to-dominant edge detected"] --> B{"Bus idle before the edge?"}
    B -- "Yes" --> C["Hard synchronization: restart bit time at Sync_Seg"]
    B -- "No" --> D{"Edge position relative to Sync_Seg"}
    D -- "In Sync_Seg" --> E["No correction"]
    D -- "Late (positive phase error)" --> F["Lengthen Phase_Seg1 by min of error and SJW"]
    D -- "Early (negative phase error)" --> G["Shorten Phase_Seg2 by min of error and SJW"]
```

#### Synchronization Jump Width

The SJW is the maximum number of time quanta by which a phase segment can be changed in a single resynchronization. Its limits are:

$$1\le SJW\le\min(4,\,N_{PS1})$$

In ISO 11898-1 the standard range is 1 to 4 time quanta, and it must not exceed Phase_Seg1 (and, in many controllers, also Phase_Seg2). Larger SJW values allow faster correction and greater oscillator tolerance, at the cost of more susceptibility to noise-induced mis-synchronization. A common practice is to set the SJW as large as the controller allows (often equal to Phase_Seg2 up to 4), because it improves tolerance without a direct downside on a clean bus [Inference: confirm for the specific network and noise environment].

#### Role of Bit Stuffing

Resynchronization is only possible when edges occur. CAN guarantees this by **bit stuffing**: after five consecutive bits of the same polarity in the stuffed region of a frame, the transmitter inserts a bit of opposite polarity. This limits the longest run without an edge in a classical CAN frame to five bit times in the stuffed field, which bounds the maximum phase error that can accumulate between corrections. Fields without stuffing (CRC delimiter, ACK field, EOF) are short enough that the accumulated drift stays small, and the 7-bit recessive EOF is followed by the 3-bit intermission.

### Propagation Delay Budget

#### The Round-Trip Requirement

During arbitration and in the acknowledge slot, a node transmits a bit and must read back the bus value (which may have been driven dominant by another node) at its own sample point. The signal path includes the transmitter's controller and transceiver, the bus to the farthest node, and the return path, so Prop_Seg must cover:

$$t_{Prop}\ \ge\ 2\,(t_{bus}+t_{TX}+t_{RX})$$

where $t_{bus}$ is the one-way propagation delay on the cable between the two most distant nodes, and $t_{TX}$ and $t_{RX}$ are the delays through the transmit and receive paths (controller output, transceiver driver, transceiver receiver, input comparator, and any isolation). The factor of two accounts for the signal going out and coming back, and the delays of both ends are counted in the transceiver path term. Expressed as a design inequality:

$$N_{Prop}\,t_q\ \ge\ 2\,(t_{bus}+t_{loop})$$

with $t_{loop}$ as the combined controller and transceiver delay of a single node (with isolation, if present), taken as the total loop delay per node. If the worst case is between two different nodes at the opposite ends, both nodes' loop delays contribute.

Typical orders of magnitude:

| Component | Typical delay |
| --- | --- |
| Cable (twisted pair) | about 5 ns/m |
| Transceiver loop delay (TXD to RXD) | about 100 to 250 ns for standard parts |
| Digital isolator (per channel) | about 10 to 50 ns, often 20 to 100 ns round trip for an isolated transceiver design |
| Controller internal input/output delays | tens of ns, depends on clock and filtering |

#### Phase Buffer Segments and Oscillator Tolerance

Prop_Seg is sized for propagation. The phase segments are sized for oscillator tolerance and resynchronization. The ISO 11898-1 model gives two constraints on the oscillator tolerance $df$ (the maximum relative frequency deviation of each node from the nominal, so two nodes can differ by $2\,df$):

$$\text{(1)}\quad df\le\frac{SJW}{20\,N_{tq}}$$



$$\text{(2)}\quad df\le\frac{\min(N_{PS1},N_{PS2})}{2\,(13\,N_{tq}-N_{PS2})}$$

The first condition limits the drift that can be corrected during the 10 bit times between guaranteed edges (five bits stuffed plus margin). The second ensures that the sample points of any two nodes do not drift past each other during the longest frame segment between hard synchronization and the end of the CRC-protected region. The tolerance of the network is the smaller of the two results. Different editions of the literature write the bound with slightly different constants, so treat these as the commonly used design formulas, and the final check should be done with the controller vendor's bit timing calculator.

### Worked Example: Configuring 500 kbit/s

**Example**

Requirements: 500 kbit/s, bus length 60 m, CAN clock 80 MHz, target sample point 87.5 %. Assume a transceiver loop delay of 200 ns per node.

1. **Bit time.** $t_{bit}=1/500\,000=2\ \mu s$.
2. **Quanta per bit.** Choose $N_{tq}=16$. Then $t_q=2\ \mu s/16=125$ ns and:

$$BRP=t_q\cdot f_{clk}=125\ \text{ns}\times80\ \text{MHz}=10$$

3. **Sample point.** 87.5 % of 16 is 14 time quanta, so $1+N_{Prop}+N_{PS1}=14$ and $N_{PS2}=2$.
4. **Propagation requirement.** Cable delay is $60\ \text{m}\times5\ \text{ns/m}=300$ ns. Round trip including the loop delay of the nodes:

$$t_{Prop,min}=2\,(300+200)\ \text{ns}=1000\ \text{ns}$$

This corresponds to $1000/125=8$ time quanta, so $N_{Prop}\ge8$.

5. **Segments.** With $1+N_{Prop}+N_{PS1}=14$ and $N_{Prop}=8$, we get $N_{PS1}=5$. Check the SJW limit: $SJW\le\min(4,N_{PS1},N_{PS2})$. With $N_{PS2}=2$ the SJW cannot exceed 2 on controllers that also bound it by Phase_Seg2, so choose $SJW=2$.
6. **Oscillator tolerance.**

$$df_1=\frac{2}{20\times16}=0.625\ \%$$



$$df_2=\frac{\min(5,2)}{2\,(13\times16-2)}=\frac{2}{2\times206}\approx0.485\ \%$$

The network tolerance is the smaller value, about 0.485 %, which is comfortably above the ±0.1 % to ±0.2 % of a typical crystal oscillator. A ceramic resonator (±0.5 % or worse) would not leave margin, so a crystal or crystal-based oscillator is preferable.

7. **Result.** The configuration is $BRP=10$, $N_{Prop}=8$, $N_{PS1}=5$, $N_{PS2}=2$, $SJW=2$, giving a sample point of $(1+8+5)/16=87.5\ \%$.

The following Python script automates this search. It tries every prescaler and quanta count that yields the requested bit rate, picks the one closest to the target sample point, and checks the two tolerance formulas. It is a design aid and does not replace the vendor's calculator or validation on real hardware.

```python
def search_bit_timing(f_clk, bitrate, target_sp, min_prop_tq_fn,
                      tq_min=8, tq_max=25, ps2_min=2, ps_max=8, sjw_max=4):
    """Enumerate BRP/Ntq combinations that give the exact bit rate and
    return the candidate closest to the target sample point."""
    best = None
    for ntq in range(tq_min, tq_max + 1):
        brp_f = f_clk / (bitrate * ntq)
        if abs(brp_f - round(brp_f)) > 1e-9 or round(brp_f) < 1:
            continue
        brp = round(brp_f)
        tq_ns = brp / f_clk * 1e9
        for ps2 in range(ps2_min, ps_max + 1):
            seg1 = ntq - 1 - ps2                  # Prop_Seg + Phase_Seg1
            if seg1 < 2:
                continue
            sp = (1 + seg1) / ntq
            prop_need = min_prop_tq_fn(tq_ns)
            # keep Prop_Seg as small as allowed, remainder goes to Phase_Seg1
            prop = min(max(prop_need, 1), seg1 - 1)
            ps1 = seg1 - prop
            if prop < prop_need or ps1 < 1 or ps1 > ps_max or prop > ps_max:
                continue
            sjw = min(sjw_max, ps1, ps2)
            df1 = sjw / (20 * ntq)
            df2 = min(ps1, ps2) / (2 * (13 * ntq - ps2))
            cand = dict(brp=brp, ntq=ntq, prop=prop, ps1=ps1, ps2=ps2,
                        sjw=sjw, sp=sp * 100, df=min(df1, df2) * 100)
            score = (abs(sp - target_sp), -cand["df"])
            if best is None or score < best[0]:
                best = (score, cand)
    return best[1] if best else None

def min_prop(tq_ns, bus_m=60.0, ns_per_m=5.0, loop_ns=200.0):
    need_ns = 2 * (bus_m * ns_per_m + loop_ns)
    return -(-need_ns // tq_ns)                   # ceiling division

result = search_bit_timing(80e6, 500e3, 0.875, min_prop)
print(result)
```

**Output**



```
{'brp': 10, 'ntq': 16, 'prop': 8, 'ps1': 5, 'ps2': 2, 'sjw': 2, 'sp': 87.5, 'df': 0.4854368932038835}
```

The script found $BRP=10$ and $N_{tq}=16$, matching the manual calculation. Other combinations can score equally on sample point (for example $N_{tq}=20$ with a prescaler of 8), and a larger $N_{tq}$ generally gives finer resolution and better tolerance. Controllers limit the maximum $N_{tq}$ and the field widths.

### Common Register Mappings

| Controller family | Fields | Relationship to the model |
| --- | --- | --- |
| Bosch M_CAN / MCAN (many Cortex-M and embedded SoCs) | NBRP, NTSEG1, NTSEG2, NSJW | NTSEG1 = Prop_Seg + Phase_Seg1 − 1, NTSEG2 = Phase_Seg2 − 1 [Inference: verify per device] |
| Bosch C_CAN / D_CAN | BRP, TSeg1, TSeg2, SJW | Encoded as value minus one |
| Microchip MCP2515 (SPI controller) | BRP, PRSEG, PHSEG1, PHSEG2, SJW | Explicit Prop_Seg and phase segments, fields are minus-one encoded |
| NXP SJA1000-style (and many derivatives) | BTR0 (BRP, SJW), BTR1 (TSEG1, TSEG2, SAM) | SAM selects single or triple sampling |
| Linux SocketCAN (`ip link set can0 type can ...`) | bitrate, sample-point, or explicit tq, prop-seg, phase-seg1, phase-seg2, sjw | The driver computes or accepts the segments |

Example of a SocketCAN configuration using explicit timing (values correspond to the 500 kbit/s example above, with an 80 MHz clock and a time quantum of 125 ns):

```bash
sudo ip link set can0 type can \
    tq 125 prop-seg 8 phase-seg1 5 phase-seg2 2 sjw 2
sudo ip link set can0 up
ip -details link show can0
```

SocketCAN also accepts only `bitrate 500000 sample-point 0.875`, in which case the driver selects the segments itself using the controller's timing constants. Whether `tq` is accepted depends on the driver and kernel version.

#### Triple Sampling

Some older controllers (for example SJA1000-based) offer a **triple-sampling mode**, which samples the bus three times at the end of Phase_Seg1 and takes a majority vote. It improves noise rejection on low-speed networks but is not recommended at high bit rates, because it reduces effective timing resolution. Many modern controllers do not offer it.

### Bit Rate Accuracy and Clocking

- The actual bit rate should match the nominal bit rate as exactly as the available clock and prescaler allow. A small constant offset in the bit rate across all nodes is tolerated, but a mismatch between nodes uses up the tolerance budget.
- Use crystals or crystal oscillators for CAN nodes. Ceramic resonators (about ±0.5 %) are acceptable only at low bit rates and with careful tolerance calculation.
- Select the CAN clock and prescaler so that the desired bit rate is obtained exactly (for example, an 80 MHz clock gives exact multiples for 1 Mbit/s, 500 kbit/s, 250 kbit/s, and 125 kbit/s with a suitable $N_{tq}$).
- Clock choices that cannot reach exact rates (for example, a 16 MHz clock needs $N_{tq}$ values that divide it exactly) can limit the available sample points. A 20 MHz or 40 MHz CAN clock is often preferred for finer time-quantum resolution.

#### Example of Exact Rate Selection

| CAN clock | Target | $BRP\cdot N_{tq}$ needed | One valid choice |
| --- | --- | --- | --- |
| 8 MHz | 500 kbit/s | 16 | $BRP=1$, $N_{tq}=16$ |
| 16 MHz | 1 Mbit/s | 16 | $BRP=1$, $N_{tq}=16$ |
| 40 MHz | 250 kbit/s | 160 | $BRP=10$, $N_{tq}=16$, or $BRP=8$, $N_{tq}=20$ |
| 80 MHz | 125 kbit/s | 640 | $BRP=40$, $N_{tq}=16$ |

### CAN FD Bit Timing

#### Two Bit Rates

CAN FD frames start with the same **nominal** bit rate as classical CAN (SOF, identifier, and control field up to the BRS bit). If the **Bit Rate Switch (BRS)** bit is recessive, the controller switches to a faster **data** bit rate from the BRS sample point through the CRC delimiter, and then back to the nominal rate. The controller has two bit timing configurations:

| Phase | Bit timing registers | Typical values |
| --- | --- | --- |
| Arbitration (nominal) | NBRP, NTSEG1, NTSEG2, NSJW | 500 kbit/s to 1 Mbit/s, sample point 75 % to 87.5 % |
| Data | DBRP, DTSEG1, DTSEG2, DSJW | 2 to 5 Mbit/s typical, up to 8 Mbit/s in some systems, sample point about 70 % to 80 % |

The segment names (NTSEG1 and so on) follow the Bosch M_CAN naming. Other controllers use different naming but the same model.

#### Constraints in the Data Phase

- The data-phase bit time is short, so the propagation delay no longer fits in Prop_Seg. In the data phase, the transmitter does not need to read back the bus in the same bit for arbitration (arbitration is finished), so the round-trip constraint is relaxed. Instead, the delay between the transmitted bit and the received bit must be known.
- At 2 Mbit/s and above, the nominal sample point at the transmitter would fall before the delayed echo arrives, so the transmitter must **measure** the loop delay and shift its sample point.
- Phase_Seg2 and SJW are small because the bit has only a few quanta. A time quantum of 25 ns to 50 ns is commonly used.

#### Transmitter Delay Compensation

TDC measures the delay between the falling edge on TXD (controller output) and the corresponding falling edge on RXD (controller input), during the BRS and FD flag bits at the start of the data phase, and adds an offset to place the secondary sample point (SSP):

$$t_{SSP}=t_{TDCV}+t_{TDCO}$$

where $t_{TDCV}$ is the measured transceiver loop delay (TDC value) and $t_{TDCO}$ is a programmable offset (TDC offset) that places the SSP at the correct fraction of the bit. In practice, a typical choice is to set the offset equal to the data-phase sample point position in time quanta, so:

$$t_{TDCO}\approx(1+N_{DProp}+N_{DPS1})\,t_{q,data}$$

The SSP is used by the transmitter to check that the bit it sent matches the bit it receives. Receivers use the normal sample point because they are not subject to the transmitter's loop delay. TDC is generally required above about 1 Mbit/s of data-phase rate, and is typically enabled whenever the data bit rate is above the nominal rate on a physical transceiver.

```mermaid
sequenceDiagram
    participant C as CAN FD controller
    participant T as Transceiver
    participant B as Bus
    C->>T: TXD falling edge at start of data bit
    T->>B: Dominant driven on CAN_H and CAN_L
    B-->>T: Differential level returns
    T-->>C: RXD falling edge after loop delay
    Note over C: Measures TDCV between the two edges
    Note over C: Secondary sample point = TDCV + TDCO
    C->>C: Compare transmitted bit with RXD at the secondary sample point
```

**Example**

A CAN FD node uses a 5 Mbit/s data phase with an 80 MHz clock.

- Data bit time: 200 ns. With $BRP_d=2$, $t_q=25$ ns, so $N_{tq}=8$.
- Target data-phase sample point: 75 %, so 6 time quanta, giving $1+N_{DProp}+N_{DPS1}=6$ and $N_{DPS2}=2$. Choose $N_{DProp}=2$ and $N_{DPS1}=3$.
- Measured transceiver loop delay: 180 ns (about 7.2 $t_q$). The loop delay is nearly one full bit time, so without TDC the transmitter's sample point (150 ns after the bit start) would read the previous bit.
- TDC offset: $t_{TDCO}=6\times25=150$ ns. The secondary sample point is at $180+150=330$ ns after the transmit edge, which is 150 ns into the received bit, as intended.

All figures are illustrative. Loop delay varies with transceiver type, temperature, supply, and bus load, and the controller measures it on each frame.

#### Mixed-Rate Constraints

- The data-phase bit rate is always a multiple of the nominal bit rate in practice (for example 500 kbit/s and 2 Mbit/s), because it simplifies the prescaler arithmetic, though the standard does not require this [Inference: confirm for the controller in use].
- On networks with CAN FD nodes and classical-only nodes, the classical nodes cannot handle the FD frame format and will signal errors. Classical and FD nodes can share a network only when all FD traffic is avoided or when the classical nodes support "protocol exception" handling.
- CAN SIC and similar transceivers reduce ringing, so the data-phase sample point can be set later and stub lengths relaxed.

### Verification and Measurement

#### Checking the Sample Point on the Wire

1. Capture the bus with an oscilloscope (differential probe or two probes on CAN_H and CAN_L) and a decoder.
2. Use an oscilloscope with sample-point overlay or a dedicated CAN analyzer that reports measured **sample point position** and **bit time**. Some tools infer the real sample point from the actual edge distribution.
3. Compare the measured bit rate against the nominal, expecting a tolerance well within 0.5 %.
4. Check that all nodes use consistent timing, ideally with sample points within a few percent of each other.
5. Stress test with maximum bus load, minimum and maximum temperature, and both supply extremes.

#### Symptoms of Bit Timing Problems

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| No communication, error counters rise at once | Bit rate mismatch between nodes | Verify the configured rate and clock on every node |
| Works at short bus lengths, fails when the bus is extended | Prop_Seg too short, sample point too early | Move the sample point later and increase Prop_Seg, or reduce the bit rate |
| Works at room temperature, fails hot or cold | Oscillator tolerance consumed, marginal timing | Use crystal oscillators, enlarge phase segments and SJW |
| Errors concentrated in the ACK slot or arbitration | Propagation delay or loop delay (isolation) too large | Recalculate the round-trip budget, reduce bit rate, use faster isolation |
| Errors only at the CAN FD data phase | Loop delay not compensated or sample point mismatch | Enable TDC and set an appropriate offset, review transceiver loop delay |
| One node produces most error frames | That node's timing differs from the rest | Compare its register settings and clock |
| Errors increase with noise or motor operation | SJW too large and noise causing false resynchronization | Reduce SJW moderately and improve EMC |

#### Practical Rules of Thumb

- Match the network's recommended sample point profile (CANopen, J1939, DeviceNet, OEM specification) and apply it to every node.
- Prefer $N_{tq}$ of 16 or higher for classical CAN so that the sample point and segments can be adjusted finely.
- Use the largest SJW that the controller allows and the phase segments support, unless noise testing shows false resynchronizations.
- When using isolated transceivers, recompute the propagation budget with the isolator's delay, and consider a lower bit rate or shorter bus.
- Document the bit timing parameters (clock, prescaler, segments, SJW, sample point, resulting bit rate and tolerance) in the system specification.

### Design Checklist

1. Choose the bit rate and CAN clock so that the prescaler gives an exact bit rate.
2. Select $N_{tq}$ and a sample point that follow the application profile.
3. Compute the propagation requirement from the bus length, cable delay, and transceiver and isolator delays, and size Prop_Seg to cover it.
4. Assign the remaining quanta to Phase_Seg1 and Phase_Seg2, with Phase_Seg2 at least as long as the controller's information processing time.
5. Select the SJW within its limits and verify both oscillator tolerance formulas against the actual clock accuracy over temperature and lifetime.
6. For CAN FD, configure a separate data-phase timing, enable TDC with a suitable offset, and check transceiver symmetry and loop delay.
7. Verify with a bus analyzer and oscilloscope across the operating range.
8. Record the configuration so that every node, including replacement and diagnostic tools, uses identical timing.

### Common Pitfalls

- Confusing the CPU clock with the CAN clock when calculating the prescaler.
- Forgetting that register fields may be encoded as "value minus one", which shifts the real segment length by one quantum.
- Setting a sample point that looks correct as a percentage but leaves Prop_Seg too short for the real bus length.
- Ignoring the delay of galvanic isolation or additional components (filters, protection devices, chokes) in the propagation budget.
- Using different sample points on different nodes in the same network.
- Relying on ceramic resonators for high-rate or long-bus networks.
- Enabling CAN FD bit rate switching on a physical layer with ringing and long stubs without SIC transceivers or topology changes.
- Assuming that a configuration valid in a simulator or on a short bench cable is valid in the installed system.

**Conclusion**

CAN bit timing divides each bit into time quanta grouped into Sync_Seg, Prop_Seg, Phase_Seg1, and Phase_Seg2, with the sample point at the end of Phase_Seg1. Propagation delay, controller and transceiver delays, and oscillator tolerance determine how these segments must be allocated. Hard synchronization aligns receivers at each Start of Frame, and resynchronization within the SJW continuously corrects phase error, supported by the edges that bit stuffing guarantees. CAN FD adds a second bit timing configuration for the data phase and relies on Transmitter Delay Compensation to keep the sample point valid at high speeds. Formulas for tolerance and register encodings differ between sources and controllers, so confirm the final configuration with the vendor's documentation and validate it on the actual network across temperature, supply voltage, and bus load.

**Related Topics**

- CAN bit stuffing, CRC, and error detection mechanisms
- CAN physical layer: ISO 11898-2 transceiver parameters and loop delay
- CAN FD frame format, BRS, and ESI
- Transmitter Delay Compensation and secondary sample point configuration
- CAN SIC and signal-improvement transceivers
- Oscillator selection and tolerance analysis for CAN nodes
- CiA 301 and CiA 601 bit timing recommendations
- SocketCAN bit timing configuration and bit timing calculators
- CAN bus oscilloscope measurement and decoder setup
- Isolated CAN transceivers and their effect on the timing budget
- CAN bus load and latency analysis
- CAN XL bit timing and the PWM data-phase encoding