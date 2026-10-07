## CAN Bit Timing and Baud Rate Configuration


### Overview

Controller Area Network (CAN, ISO 11898-1) is an asynchronous-in-practice, synchronous-in-principle serial bus: there is no separate clock line, so every node must derive bit boundaries from its own oscillator and continuously correct that timing using edges on the bus. **Bit timing** is the configuration that divides each bit into segments, defines where the bus level is sampled, and sets how much a node may adjust its timing to stay in sync. **Baud rate configuration** is the process of choosing the prescaler and segment lengths that give the desired bit rate and a robust sample point.

Correct bit timing is essential for three reasons:

- **Arbitration** requires that all nodes see the same bus level at the sample point within one bit time, even though signals take time to propagate along the cable.
- **Synchronization** requires that oscillator tolerances and propagation delays be absorbed by the resynchronization mechanism.
- **Interoperability** requires that all nodes on the bus use the same nominal bit rate and compatible sample points.

**Key Points**

- A CAN bit is divided into four segments: Sync_Seg, Prop_Seg, Phase_Seg1, and Phase_Seg2, measured in time quanta ($t_q$).
- The nominal bit time is $N_{bit} = 1 + N_{Prop} + N_{PS1} + N_{PS2}$ time quanta (typically 8 to 25 $t_q$ per bit).
- The sample point sits at the end of Phase_Seg1; typical values are 75% to 87.5% of the bit time.
- Hard synchronization occurs on the SOF edge; resynchronization occurs on later recessive-to-dominant edges and is limited by the Synchronization Jump Width (SJW).
- The bit rate, cable length, and oscillator tolerance are tightly coupled.
- CAN FD uses two independent bit-timing configurations: nominal (arbitration phase) and data phase.

---

### Refresher: Arbitration and Dominant/Recessive Levels

CAN uses a wired-AND bus in which a **dominant** bit (logical 0) overrides a **recessive** bit (logical 1). During arbitration, a node that sends recessive but reads dominant loses arbitration. This only works if the round-trip signal delay across the bus fits inside one bit time before the sample point, which is the fundamental constraint that shapes CAN bit timing.

---

### Time Quantum and Bit Time

The **time quantum** ($t_q$) is the smallest discrete timing unit in the CAN protocol engine. It is derived from the controller's input clock (oscillator or PLL output, $f_{clk}$) through a programmable prescaler (BRP):

$$t_q = \frac{BRP}{f_{clk}}$$

The **nominal bit time** is the sum of the four segments, each an integer number of time quanta:

$$t_{bit} = t_q \cdot \left(N_{Sync} + N_{Prop} + N_{PS1} + N_{PS2}\right), \quad N_{Sync} = 1$$

The **baud rate** (bit rate) is then:

$$f_{bit} = \frac{1}{t_{bit}} = \frac{f_{clk}}{BRP \cdot \left(1 + N_{Prop} + N_{PS1} + N_{PS2}\right)}$$

The total number of time quanta per bit is denoted $N_{TQ}$:

$$N_{TQ} = 1 + N_{Prop} + N_{PS1} + N_{PS2}$$



---

### The Four Bit Segments

| Segment | Length ($t_q$) | Purpose |
| --- | --- | --- |
| **Sync_Seg** | Fixed at 1 | Region in which a bus edge is expected; edges are used for synchronization |
| **Prop_Seg** | 1 to 8 | Compensates for physical propagation delay in the bus and node electronics |
| **Phase_Seg1** | 1 to 8 | Can be lengthened during resynchronization; sample point occurs at its end |
| **Phase_Seg2** | 1 to 8 (implementation-dependent; often at least equal to the information processing time) | Can be shortened during resynchronization; determines the time between sample point and end of bit |

Many controllers merge Prop_Seg and Phase_Seg1 into a single programmable field, usually called **TSEG1** (Time Segment 1), with **TSEG2** equal to Phase_Seg2. In that view:

$$N_{TQ} = 1 + N_{TSEG1} + N_{TSEG2}$$

**Bit time layout (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 220" width="800" height="220" font-family="monospace" font-size="12">
<title>CAN Bit Time Segments (svg_diagram)</title>
<text x="400" y="22" text-anchor="middle" font-weight="bold">CAN Bit Time Segments (svg_diagram)</text>
<rect x="40" y="60" width="60" height="60" fill="#d6eaf8" stroke="#1f4e9c" />
<text x="70" y="95" text-anchor="middle">Sync</text>
<rect x="100" y="60" width="240" height="60" fill="#d5f5e3" stroke="#1e8449" />
<text x="220" y="95" text-anchor="middle">Prop_Seg</text>
<rect x="340" y="60" width="200" height="60" fill="#fdebd0" stroke="#b9770e" />
<text x="440" y="95" text-anchor="middle">Phase_Seg1</text>
<rect x="540" y="60" width="200" height="60" fill="#fadbd8" stroke="#c0392b" />
<text x="640" y="95" text-anchor="middle">Phase_Seg2</text>
<line x1="540" y1="40" x2="540" y2="150" stroke="#000" stroke-width="2" stroke-dasharray="5,3" />
<text x="540" y="168" text-anchor="middle" font-weight="bold">Sample point</text>
<text x="70" y="140" text-anchor="middle">1 tq</text>
<text x="400" y="200" text-anchor="middle">|&lt;---------------------- One nominal bit time ---------------------&gt;|</text>
</svg>

---

### Sample Point

The **sample point** is the instant within the bit at which the bus level is read and interpreted as the bit value. It is located at the end of Phase_Seg1:

$$SP = \frac{1 + N_{Prop} + N_{PS1}}{N_{TQ}} \times 100\%$$

Equivalently, using TSEG1 and TSEG2:

$$SP = \frac{1 + N_{TSEG1}}{1 + N_{TSEG1} + N_{TSEG2}} \times 100\%$$

**Typical recommendations** (application-dependent, so verify against the governing specification):

| Higher-layer protocol | Commonly recommended sample point |
| --- | --- |
| CANopen (CiA 301 / CiA 601 guidance) | 87.5% |
| DeviceNet | 80% |
| J1939 / automotive (typical) | 87.5% |
| General guidance | 75% to 87.5% |

**Trade-off**

- A **later** sample point (closer to 87.5%) leaves more time for signal propagation and settling, which supports longer buses.
- An **earlier** sample point leaves more time in Phase_Seg2 for resynchronization and information processing but reduces tolerance to propagation delay.

---

### Synchronization

Because nodes do not share a clock, each node must align its internal bit boundaries with the edges it observes. CAN defines two synchronization types.

#### Hard Synchronization

- Occurs on the **recessive-to-dominant edge** that marks the start of a frame (SOF) when the bus is idle.
- The node restarts its bit-time counter so that the edge falls inside Sync_Seg.
- It is performed only once per frame, at the start.

#### Resynchronization

- Occurs on later recessive-to-dominant edges within the frame (any edge that does not coincide with Sync_Seg).
- The controller measures the **phase error** $e$, the distance between the edge and the Sync_Seg, in time quanta.
- It then lengthens Phase_Seg1 (edge is late, positive error) or shortens Phase_Seg2 (edge is early, negative error) by at most the **Synchronization Jump Width** (SJW).

| Phase error | Detected condition | Correction |
| --- | --- | --- |
| $e = 0$ | Edge inside Sync_Seg | None |
| $e > 0$ | Edge late (after Sync_Seg) | Phase_Seg1 lengthened by $\min(e, SJW)$ |
| $e < 0$ | Edge early (before Sync_Seg) | Phase_Seg2 shortened by $\min(\lvert e\rvert, SJW)$ |

**Resynchronization sequence**

```mermaid
flowchart TD
    A[Recessive-to-dominant edge detected] --> B{Bus idle, waiting for SOF?}
    B -- Yes --> C[Hard synchronization: restart bit counter, edge placed in Sync_Seg]
    B -- No --> D{Edge inside Sync_Seg?}
    D -- Yes --> E[No adjustment]
    D -- No --> F{Edge late or early?}
    F -- Late --> G[Lengthen Phase_Seg1 by min of error and SJW]
    F -- Early --> H[Shorten Phase_Seg2 by min of error and SJW]
    G --> I[Sample at adjusted sample point]
    H --> I
    E --> I
```

**Rules for SJW**

- SJW is programmable, typically between 1 and 4 $t_q$ (up to 128 in some CAN FD data-phase configurations), and must not exceed Phase_Seg2 (and, in many controllers, Phase_Seg1).
- A larger SJW tolerates larger oscillator drift and phase errors but reduces noise immunity, since spurious edges can shift the timing more.
- Using the maximum permissible SJW is a common default when oscillator tolerance is a concern.

The number of consecutive identical bits is limited by **bit stuffing** (at most five in the stuffed region), which guarantees that an edge for resynchronization occurs frequently enough for correction to be effective.

---

### Oscillator Tolerance Constraints

The ISO 11898-1 specification defines two conditions that limit the maximum permissible relative oscillator tolerance $df$ between any two nodes. Both must be satisfied; the smaller result governs.

**Condition 1: Resynchronization capability across the longest edge-free interval**

$$df \le \frac{SJW}{2 \times 10 \times N_{TQ}}$$

The factor 10 reflects the longest stretch of bits without a resynchronization edge in the worst case (bit stuffing limits runs, and the value covers the case of 10 bit times between usable edges, including the effect of error flags). The factor 2 accounts for the two nodes each contributing to the difference.

**Condition 2: Phase buffer segment limit**

$$df \le \frac{\min(N_{PS1}, N_{PS2})}{2 \times \left(13 \times N_{TQ} - N_{PS2}\right)}$$

Here 13 bit times represents the longest span between resynchronizing edges under the stated worst-case assumptions of the standard.

The maximum oscillator tolerance is the minimum of the two results.

**Example: Tolerance calculation**

Configuration: $N_{TQ} = 16$, $N_{PS1} = 4$, $N_{PS2} = 4$, $SJW = 4$.

$$df_1 = \frac{4}{2 \times 10 \times 16} = \frac{4}{320} = 1.25\%$$



$$df_2 = \frac{\min(4, 4)}{2 \times (13 \times 16 - 4)} = \frac{4}{2 \times 204} \approx 0.98\%$$

**Output**: $df_{max} = \min(1.25\%, 0.98\%) \approx 0.98\%$. This is the maximum relative tolerance between two nodes; each node's oscillator would then need roughly half of this (about 0.49%) if the tolerances are symmetric. Ceramic resonators (typically about 0.5% initial tolerance plus drift) are therefore marginal, while quartz crystals (about 50 to 100 ppm) leave ample margin. Actual limits depend on the controller implementation, so verify against the datasheet.

---

### Propagation Delay and Maximum Bus Length

Prop_Seg must be long enough to cover the signal round trip so that a transmitting node reads the bus after the farthest node's response has arrived:

$$N_{Prop} \cdot t_q \ge 2 \left( t_{bus} + t_{tx} + t_{rx} \right)$$

where $t_{bus}$ is the propagation delay along the cable, $t_{tx}$ and $t_{rx}$ are the transmitter and receiver loop delays (the sum of the controller output delay, transceiver delay, and input comparator delay). The factor 2 accounts for the signal traveling to the farthest node and back.

Typical cable propagation delay is about 5 ns/m, so:

$$t_{bus} \approx 5\ \text{ns/m} \times L$$

**Example: Maximum bus length at 500 kbit/s**

Assume a 16 $t_q$ bit, so $t_q = 125\ \text{ns}$; transceiver and controller loop delay $t_{node} \approx 150\ \text{ns}$ (combined transmit and receive path); Prop_Seg budget of 5 $t_q$ = 625 ns.

$$625\ \text{ns} \ge 2 \left( 5\ \text{ns/m} \times L + 150\ \text{ns} \right)$$



$$L \le \frac{312.5 - 150}{5} = 32.5\ \text{m}$$

**Output**: about 32 m under these assumptions. Increasing Prop_Seg (with a correspondingly later sample point) allows longer buses.

**Commonly cited guideline values** (these are typical design targets, not guarantees; real limits depend on cable, transceivers, topology, and configuration):

| Bit rate | Typical maximum bus length |
| --- | --- |
| 1 Mbit/s | about 25 to 40 m |
| 500 kbit/s | about 100 m |
| 250 kbit/s | about 250 m |
| 125 kbit/s | about 500 m |
| 50 kbit/s | about 1000 m |
| 10 kbit/s | about 5000 m |

These are only rules of thumb. Stub lengths, connectors, node count, and the loop delay of the specific transceivers can move the achievable length considerably.

---

### Standard Bit Rates

| Bit rate | Common use |
| --- | --- |
| 1 Mbit/s | Short high-speed links |
| 800 kbit/s | Rare; some industrial systems |
| 500 kbit/s | Automotive powertrain and diagnostics (ISO 15765) |
| 250 kbit/s | J1939, NMEA 2000, many industrial and heavy-vehicle networks |
| 125 kbit/s | Body electronics, CANopen |
| 50 kbit/s / 20 kbit/s / 10 kbit/s | Long-distance or low-speed networks (CANopen defines these) |

---

### Configuration Procedure

A systematic procedure for computing bit timing parameters:

1. **Select the target bit rate** and sample point (from the higher-layer standard).
2. **Choose $N_{TQ}$** (commonly 8 to 25) such that $f_{clk} / (f_{bit} \cdot N_{TQ})$ is an integer prescaler (BRP) within the controller's range.
3. **Compute TSEG2** from the desired sample point:



   $$N_{TSEG2} = N_{TQ} - \text{round}(SP \cdot N_{TQ})$$
4. **Compute TSEG1**:



   $$N_{TSEG1} = N_{TQ} - 1 - N_{TSEG2}$$
5. **Split TSEG1** into Prop_Seg and Phase_Seg1 if the controller requires separate fields, ensuring Prop_Seg satisfies the propagation delay condition.
6. **Choose SJW** as large as permitted (commonly $\min(4, N_{PS2})$).
7. **Verify oscillator tolerance** using the two conditions above.
8. **Validate on hardware** with an oscilloscope or analyzer, and confirm that the actual sample point, edge timing, and error counters are healthy.

**Example: 500 kbit/s from an 8 MHz clock, 87.5% sample point**

- Target: $f_{bit} = 500\ \text{kbit/s}$, $f_{clk} = 8\ \text{MHz}$.
- Choose $N_{TQ} = 16$: $BRP = \dfrac{f_{clk}}{f_{bit} \cdot N_{TQ}} = \dfrac{8{,}000{,}000}{500{,}000 \times 16} = 1$.
- Sample point 87.5% gives $N_{TSEG2} = 16 - 14 = 2$; $N_{TSEG1} = 16 - 1 - 2 = 13$.
- $SJW = 2$ (must not exceed $N_{TSEG2}$).

Verification:

$$SP = \frac{1 + 13}{16} = 87.5\%, \qquad t_{bit} = 16 \times 125\ \text{ns} = 2\ \mu s$$

**Output**: BRP = 1, TSEG1 = 13, TSEG2 = 2, SJW = 2 yields 500 kbit/s at an 87.5% sample point. Note that the register encoding (for example, "value minus one") varies by controller.

**Example: 250 kbit/s from a 16 MHz clock, 87.5% sample point**

- $N_{TQ} = 16$: $BRP = \dfrac{16{,}000{,}000}{250{,}000 \times 16} = 4$, giving $t_q = 250\ \text{ns}$.
- TSEG1 = 13, TSEG2 = 2, SJW = 2.

**Output**: 250 kbit/s with an 87.5% sample point and the same $N_{TQ}$ layout as above.

---

### Bit Timing Registers by Controller Family

Register layouts differ by silicon. Common ones include:

| Controller | Registers | Notes |
| --- | --- | --- |
| **Bosch C_CAN / D_CAN, M_CAN** | `BTR` / `NBTP` | Fields: BRP, TSEG1, TSEG2, SJW (values stored as value − 1) |
| **NXP SJA1000 (and compatibles)** | `BTR0`, `BTR1` | BTR0: SJW[7:6], BRP[5:0]; BTR1: SAM[7], TSEG2[6:4], TSEG1[3:0]; the `SAM` bit selects triple sampling |
| **STM32 bxCAN** | `CAN_BTR` | BRP[9:0], TS1[3:0], TS2[2:0], SJW[1:0]; each field stores value − 1 |
| **Microchip MCP2515** | `CNF1`, `CNF2`, `CNF3` | BRP and SJW in CNF1; PRSEG, PHSEG1 and SAM in CNF2; PHSEG2 in CNF3 |
| **Linux SocketCAN** | `ip link set ... type can` | Either `bitrate` (with optional `sample-point`) or explicit `tq`, `prop-seg`, `phase-seg1`, `phase-seg2`, `sjw` |

The SJA1000-style triple sampling option (`SAM = 1`) samples three times per bit and takes a majority vote, which improves noise immunity but is only recommended at lower bit rates.

---

### Practical Configuration Examples

#### Linux SocketCAN

```bash
# Simplest form: kernel calculates bit timing with an 87.5% sample point
sudo ip link set can0 type can bitrate 500000 sample-point 0.875
sudo ip link set can0 up

# Explicit form: specify segments directly (tq in nanoseconds)
sudo ip link set can0 type can \
    tq 125 prop-seg 6 phase-seg1 7 phase-seg2 2 sjw 1
sudo ip link set can0 up

# Inspect the resulting timing
ip -details link show can0
```

**Output** (abbreviated, illustrative):



```
can0: <NOARP,UP,LOWER_UP,ECHO> mtu 16 qdisc pfifo_fast state UP
    can state ERROR-ACTIVE restart-ms 0
    bitrate 500000 sample-point 0.875
    tq 125 prop-seg 6 phase-seg1 7 phase-seg2 2 sjw 1
    clock 8000000
```

The exact fields shown depend on the kernel version and the driver, and the driver may adjust the requested values to the nearest achievable configuration.

#### STM32 (HAL) bxCAN Configuration

```c
/* 500 kbit/s, APB1 = 36 MHz, sample point ~87.5% */
/* tq = BRP / 36 MHz. Choose BRP = 4 -> tq = 111.1 ns (Ntq = 18 for 2 us bit)*/
hcan.Instance = CAN1;
hcan.Init.Prescaler = 4;                       /* BRP */
hcan.Init.Mode = CAN_MODE_NORMAL;
hcan.Init.SyncJumpWidth = CAN_SJW_1TQ;
hcan.Init.TimeSeg1 = CAN_BS1_15TQ;            /* TSEG1 = 15 */
hcan.Init.TimeSeg2 = CAN_BS2_2TQ;             /* TSEG2 = 2  */
HAL_CAN_Init(&hcan);
```

Here $N_{TQ} = 1 + 15 + 2 = 18$, so:

$$f_{bit} = \frac{36\ \text{MHz}}{4 \times 18} = 500\ \text{kbit/s}, \qquad SP = \frac{1 + 15}{18} \approx 88.9\%$$

**Output**: a 500 kbit/s configuration with an approximately 88.9% sample point. If the target is closer to 87.5%, an alternative such as $N_{TQ} = 16$ would require a different clock or prescaler combination.

#### Python (python-can) Sample

```python
import can

# Let the interface/driver compute timing from bitrate
bus = can.Bus(interface="socketcan", channel="can0", bitrate=500000)

# Explicit timing (python-can >= 4.x) for interfaces that support BitTiming
timing = can.BitTiming(f_clock=8_000_000, brp=1, tseg1=13, tseg2=2, sjw=2)
print("Bitrate:", timing.bitrate)
print("Sample point (%):", timing.sample_point)
```

**Output**



```
Bitrate: 500000.0
Sample point (%): 87.5
```

The exact API and available parameters depend on the python-can version.

---

### Automatic Baud Rate Detection

Some devices must connect to networks of unknown speed. Common approaches:

- **Listen-only trial**: the node enters listen-only mode (no ACK, no error frames), tries each candidate bit rate in sequence, and declares success after receiving several valid frames without errors.
- **Edge-width measurement**: some controllers or software measure the shortest pulse width to estimate the bit rate and then confirm by trial.

Trial at the wrong rate in normal mode would generate error frames and could disrupt the live network; therefore listen-only or silent mode is important for autobaud. Autobaud is not part of the ISO 11898 standard itself, and CANopen (CiA 801) defines an optional procedure for it.

---

### CAN FD Bit Timing

CAN FD (Flexible Data-rate) introduces **two bit-timing configurations**:

| Phase | Bit rate | Applies to |
| --- | --- | --- |
| **Nominal (arbitration) phase** | Lower rate, e.g., 500 kbit/s | SOF through the BRS bit, and the ACK/EOF portion after the CRC delimiter |
| **Data phase** | Higher rate, e.g., 2 to 8 Mbit/s | From BRS through the CRC field (when BRS is set) |

Key considerations:

- **Arbitration stays at the nominal rate** because the round-trip propagation constraint still applies to arbitration bits.
- **Data phase** can use a much shorter bit time because only one node transmits and receivers do not need to compare against a simultaneous dominant response, so propagation delay is not a constraint in the same way.
- **Transceiver Delay Compensation (TDC)** is needed at data-phase rates because the loop delay of the transmitter path (TXD to RXD) can become a large fraction of a bit. The controller measures the delay and places a **Secondary Sample Point (SSP)** at:

$$SSP = \text{measured delay} + \text{SSP offset}$$

- The SSP applies only to the transmitter's own bit monitoring, and receivers continue using the regular sample point.
- Controllers provide separate register sets for the nominal (for example, `NBTP`) and data (for example, `DBTP`) phases, with TDC configured in a separate register (for example, `TDCR`).
- **Sample point guidance**: nominal phase typically 80% to 87.5%; data phase often lower (about 70% to 80%) at high rates, depending on transceiver and topology. These are typical figures, so confirm against the bus design.

**Example: CAN FD 500 kbit/s / 2 Mbit/s with an 80 MHz controller clock (illustrative)**

| Parameter | Nominal | Data |
| --- | --- | --- |
| BRP | 10 | 2 |
| $t_q$ | 125 ns | 25 ns |
| $N_{TQ}$ | 16 | 20 |
| TSEG1 / TSEG2 | 13 / 2 | 15 / 4 |
| Sample point | 87.5% | 80% |
| SJW | 2 | 4 |
| Bit rate | 500 kbit/s | 2 Mbit/s |

**Output** (verification):

$$f_{nom} = \frac{80\ \text{MHz}}{10 \times 16} = 500\ \text{kbit/s}, \qquad f_{data} = \frac{80\ \text{MHz}}{2 \times 20} = 2\ \text{Mbit/s}$$

SocketCAN equivalent:

```bash
sudo ip link set can0 type can \
    bitrate 500000 sample-point 0.875 \
    dbitrate 2000000 dsample-point 0.8 \
    fd on
sudo ip link set can0 up
```

CAN FD controllers may also support **TDC settings** via `tdco` and `tdcv` options in SocketCAN, depending on driver support.

---

### Common Problems and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Continuous error frames when a node joins | Bit rate mismatch | Verify bit rate on all nodes; use listen-only mode to determine the network rate |
| Sporadic stuff/form/CRC errors at higher rates | Sample point too early or too late; reflections | Move the sample point to 80% to 87.5%; check termination and stubs |
| Errors worsen with temperature | Oscillator drift; ceramic resonators | Use crystals; increase SJW; recheck tolerance calculation |
| Arbitration failures on long buses | Prop_Seg too short | Lower the bit rate or lengthen Prop_Seg and shift the sample point later |
| Works at 125 kbit/s but not 1 Mbit/s | Bus length, stubs, or transceiver delay too large | Reduce topology size; use faster transceivers; lower rate |
| Nodes with the same bit rate but different sample points fail intermittently | Incompatible timing between nodes at the edge of tolerance | Standardize sample point across the network (per the higher-layer spec) |
| CAN FD data phase errors only | TDC or SSP misconfigured | Enable TDC and set an appropriate SSP offset |

**Diagnostic techniques**

1. **Oscilloscope with CAN decode**: measure the actual bit width to check the bit rate to within a small tolerance, and inspect edge quality and ringing.
2. **Analyzer with sample point display**: some tools show the effective sample point relative to the received waveform.
3. **Error counter monitoring**: watch TEC/REC to detect marginal timing before nodes reach error-passive.
4. **Vary one parameter at a time**: adjust the sample point in small steps and observe error rates.

---

### Design Recommendations

1. **Use the same bit rate, sample point, and (where practical) segment structure on all nodes.** Nodes with identical $N_{TQ}$ layouts interoperate most predictably.
2. **Follow the higher-layer specification.** CANopen, J1939, and DeviceNet each recommend specific bit rates and sample points.
3. **Prefer $N_{TQ}$ between 8 and 25, with 16 to 20 common.** More quanta per bit give finer sample-point resolution and larger resynchronization range.
4. **Use quartz crystals or accurate clock sources** for reliable operation, especially above 250 kbit/s.
5. **Keep stubs short and terminate the bus with 120 Ω at both ends** so reflections settle before the sample point.
6. **Set SJW as large as allowed** unless noise immunity is a bigger concern.
7. **Account for transceiver and isolator delays**: galvanic isolation (for example, digital isolators or optocouplers) adds propagation delay that directly reduces the achievable bus length.
8. **For CAN FD, enable TDC** when the data-phase bit time is short relative to the transceiver loop delay, and validate the SSP on real hardware.
9. **Document the timing parameters** (clock, BRP, TSEG1, TSEG2, SJW, sample point) in the system specification so replacement or new nodes can be configured identically.

---

**Conclusion**

CAN bit timing divides each bit into Sync_Seg, Prop_Seg, Phase_Seg1, and Phase_Seg2 measured in time quanta, and places the sample point at the end of Phase_Seg1. Hard synchronization and SJW-limited resynchronization keep nodes aligned despite oscillator drift, while Prop_Seg must cover the round-trip propagation delay that arbitration depends on. Baud rate configuration is therefore a constrained design problem linking clock frequency, prescaler, segment lengths, oscillator tolerance, cable length, and transceiver delay. CAN FD extends the same model with a second, faster data-phase timing and transceiver delay compensation. Careful calculation, adherence to higher-layer recommendations, and validation with measurement tools produce reliable, interoperable networks.

**Related Topics**

- CAN arbitration and bit stuffing
- CAN error handling and fault confinement
- CAN FD frame format and transceiver delay compensation
- CAN physical layer: transceivers, termination, topology, and cable specifications
- Oscillator selection: crystals, resonators, and PLL clocking
- Automatic baud rate detection (CiA 801)
- CANopen bit timing tables and recommended sample points (CiA 301)
- SocketCAN configuration and diagnostics
- CAN XL bit timing and signal improvement capability
- Bit timing calculators and analysis tools