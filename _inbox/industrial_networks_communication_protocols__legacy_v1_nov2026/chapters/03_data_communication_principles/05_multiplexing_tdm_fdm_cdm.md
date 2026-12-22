## Multiplexing: TDM, FDM, CDM


### Overview

**Multiplexing** is a family of techniques that lets several independent signals (called **channels**) share one physical medium or link. At the receiving end, **demultiplexing** (DEMUX) separates them again. In industrial networks the motivation is practical: long cable runs to pipelines, substations, and remote pump stations are expensive, wireless spectrum is limited, and many sensors and controllers need to coexist without corrupting each other's data.

There are three classical ways to keep channels apart:

| Technique | Full name | Channels are separated by |
| --- | --- | --- |
| TDM | Time-Division Multiplexing | Different moments in time |
| FDM | Frequency-Division Multiplexing | Different frequency bands |
| CDM | Code-Division Multiplexing | Different mathematical codes |

**Learning Path**

1. We need the prerequisites first because every technique below depends on what a channel, bandwidth, a carrier, and a clock are.
2. We learn TDM first because "taking turns" is the easiest idea to picture, and it needs only clocks and counting.
3. We learn FDM second because it adds the idea of a carrier and a spectrum, which TDM does not need.
4. We learn CDM last because it needs both a spectrum view and the idea of correlation (a measure of similarity between two signals). That is the most abstract of the three.

**Prerequisites**

| Concept | Refresher |
| --- | --- |
| Channel | One logical stream of information between a source and a destination (for example one sensor's readings). |
| Bit rate | Number of bits transferred per second (bit/s). |
| Bandwidth (analog) | The width of a frequency range in hertz (Hz), for example 3.1 kHz for a voice channel. |
| Carrier and modulation | A carrier is a steady sinusoid at frequency $f_c$. Modulation changes one of its properties (amplitude, frequency, or phase) to embed information. |
| Sampling | Measuring an analog signal at regular intervals. Nyquist's theorem requires a sampling rate $f_s \ge 2 f_{max}$ to capture a signal whose highest frequency is $f_{max}$. |
| Synchronization | Two devices agreeing on when a time interval starts, usually by sharing or recovering a clock. |
| Dot product (correlation) | Multiply two equal-length lists element by element and add the results. If the result is 0, the lists are called **orthogonal**, meaning they do not "see" each other. |

**Checkpoint (Prerequisites).** Before continuing, you should be able to answer these.

1. A voice signal has a highest frequency of 4 kHz. What is the minimum sampling rate? Answer: 8000 samples/s.
2. What is the dot product of $[1, 1, -1, -1]$ and $[1, -1, 1, -1]$? Answer: $1 - 1 - 1 + 1 = 0$, so they are orthogonal.

---

### Concrete Analogy

Imagine one road shared by many drivers (the medium):

- **TDM** is a traffic light at a single-lane road. Each direction gets the whole road, but only for a short, repeating time window.
- **FDM** is a multi-lane highway. Every driver has their own lane all the time, and lane dividers (guard bands) prevent collisions.
- **CDM** is a crowded room where many pairs talk at once, each pair in a different language. A listener who understands only one language can follow their own pair and treat the rest as background noise.

The room analogy has a weakness: if too many people talk, the background noise eventually drowns everyone out. This is the same reason CDM has a soft capacity limit.

### Multiplexing vs Multiple Access

These terms are related but not identical.

- **Multiplexing** combines signals from sources that are typically located together (for example, a multiplexer box with several serial ports) onto one link. The allocation is usually static and decided by the multiplexer.
- **Multiple access** (TDMA, FDMA, CDMA) lets geographically distributed stations share a medium, which requires coordination or contention rules.

The same physical principle (time, frequency, or code separation) underlies both. This reference uses "TDM/FDM/CDM" for the principle and names the "-MA" variants where the distributed-station aspect matters.

### Time, Frequency, and Code as Resources

The diagram shows how each technique divides the time–frequency plane. Horizontal is time and vertical is frequency.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img" aria-label="Time, frequency and code resource allocation (svg_diagram)">
<title>Time-Frequency-Code Resource Allocation (svg_diagram)</title>
<rect width="760" height="270" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">TDM vs FDM vs CDM: Resource Allocation (svg_diagram)</text>
<text x="130" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">TDM: users take turns</text>
<rect x="40" y="60" width="45" height="130" fill="#1f5fa6" />
<rect x="85" y="60" width="45" height="130" fill="#c2570c" />
<rect x="130" y="60" width="45" height="130" fill="#2e7d32" />
<rect x="175" y="60" width="45" height="130" fill="#b3261e" />
<text x="62" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">U1</text>
<text x="107" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">U2</text>
<text x="152" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">U3</text>
<text x="197" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">U4</text>
<line x1="36" y1="192" x2="226" y2="192" stroke="#333333" stroke-width="1.5" />
<line x1="36" y1="58" x2="36" y2="192" stroke="#333333" stroke-width="1.5" />
<text x="230" y="196" font-family="Arial, sans-serif" font-size="10" fill="#333333">t</text>
<text x="30" y="56" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#333333">f</text>
<text x="130" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Full bandwidth, short time slots</text>
<text x="130" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Needs time synchronization</text>
<text x="380" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">FDM: users get own band</text>
<rect x="290" y="60" width="180" height="28" fill="#b3261e" />
<rect x="290" y="94" width="180" height="28" fill="#2e7d32" />
<rect x="290" y="128" width="180" height="28" fill="#c2570c" />
<rect x="290" y="162" width="180" height="28" fill="#1f5fa6" />
<text x="380" y="79" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">U4</text>
<text x="380" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">U3</text>
<text x="380" y="147" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">U2</text>
<text x="380" y="181" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">U1</text>
<text x="474" y="94" font-family="Arial, sans-serif" font-size="9" fill="#555555">guard band</text>
<line x1="286" y1="192" x2="476" y2="192" stroke="#333333" stroke-width="1.5" />
<line x1="286" y1="58" x2="286" y2="192" stroke="#333333" stroke-width="1.5" />
<text x="480" y="196" font-family="Arial, sans-serif" font-size="10" fill="#333333">t</text>
<text x="280" y="56" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#333333">f</text>
<text x="380" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Narrow bands, full time</text>
<text x="380" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Needs guard bands and filters</text>
<text x="630" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">CDM: users share all, differ by code</text>
<rect x="540" y="60" width="180" height="130" fill="#1f5fa6" fill-opacity="0.30" />
<rect x="540" y="60" width="180" height="130" fill="#c2570c" fill-opacity="0.30" />
<rect x="540" y="60" width="180" height="130" fill="#2e7d32" fill-opacity="0.30" />
<rect x="540" y="60" width="180" height="130" fill="#b3261e" fill-opacity="0.30" />
<rect x="540" y="60" width="180" height="130" fill="none" stroke="#333333" stroke-width="1" stroke-dasharray="4 3" />
<text x="630" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1f5fa6">U1 uses code c1</text>
<text x="630" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c2570c">U2 uses code c2</text>
<text x="630" y="141" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#2e7d32">U3 uses code c3</text>
<text x="630" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#b3261e">U4 uses code c4</text>
<line x1="536" y1="192" x2="726" y2="192" stroke="#333333" stroke-width="1.5" />
<line x1="536" y1="58" x2="536" y2="192" stroke="#333333" stroke-width="1.5" />
<text x="730" y="196" font-family="Arial, sans-serif" font-size="10" fill="#333333">t</text>
<text x="530" y="56" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#333333">f</text>
<text x="630" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Full time and full bandwidth</text>
<text x="630" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Needs orthogonal or low-correlation codes</text>
<text x="380" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#666666">Axes: horizontal = time (t), vertical = frequency (f)</text>
</svg>

Multiplexing families at a glance:

```mermaid
flowchart TD
    M["Multiplexing"] --> TD["Time-Division (TDM)"]
    M --> FD["Frequency-Division (FDM)"]
    M --> CD["Code-Division (CDM)"]
    TD --> STD["Synchronous TDM"]
    TD --> ATD["Statistical / Asynchronous TDM"]
    FD --> WDM["WDM: optical FDM"]
    FD --> OFDM["OFDM: orthogonal subcarriers"]
    CD --> DS["DS-CDMA: direct-sequence spreading"]
    CD --> FH["FH-CDMA: frequency-hopping codes"]
```

---

### Time-Division Multiplexing (TDM)

#### Principle

TDM gives each channel the entire link bandwidth, but only during short, repeating **time slots**. Fast switching between channels makes each one appear continuous, provided the slot repeats often enough for the application.

#### Frame, Slot, and Interleaving

- A **slot** is the time interval reserved for one channel.
- A **frame** is one complete round of slots, one per channel (plus any framing overhead).
- **Interleaving** is the unit placed into each slot. In bit interleaving each slot carries 1 bit. In byte (or character) interleaving each slot carries 8 bits. In block interleaving each slot carries a larger block.
- A **framing (synchronization) pattern** lets the receiver find where a frame starts. Without it, the demultiplexer would assign data to the wrong channel.

Core relations for $N$ equal channels, each with bit rate $R$, using bit interleaving and $F$ framing bits per frame:

$$R_{link} = (N + F)\,R$$



$$T_{frame} = \frac{1}{R}, \qquad T_{slot} = \frac{T_{frame}}{N+F}$$



$$\eta = \frac{N}{N+F}$$

Here $\eta$ is the payload efficiency. The frame rate equals the per-channel bit rate because each frame carries exactly one bit from each channel.

#### Worked Example: T1 and E1

The classic telephony hierarchy is the origin of most TDM terminology still used on industrial wide-area links (for example leased lines to remote SCADA sites).

1. A voice channel is limited to about 4 kHz, so Nyquist sampling requires 8000 samples/s.
2. Each sample is encoded in 8 bits, giving $8000 \times 8 = 64\,000$ bit/s. This 64 kbit/s unit is called a **DS0** (or "timeslot").
3. **T1 (North American)** multiplexes 24 DS0 channels and adds 1 framing bit per frame:

$$24 \times 8 + 1 = 193 \text{ bits per frame}$$



$$193 \times 8000 = 1.544 \text{ Mbit/s}$$

4. **E1 (European/ITU)** multiplexes 32 timeslots of 8 bits each (timeslot 0 is used for framing and timeslot 16 commonly for signaling):

$$32 \times 8 \times 8000 = 2.048 \text{ Mbit/s}$$

Both use a frame period of $1/8000 = 125\ \mu s$.

```text
T1 frame (193 bits, 125 us)
+----+--------+--------+-----+---------+
| F  |  TS1   |  TS2   | ... |  TS24   |
| 1b | 8 bits | 8 bits |     | 8 bits  |
+----+--------+--------+-----+---------+
F = framing bit, TS = timeslot (one DS0)
```

#### Worked Example: Sizing a Serial Aggregation Link

**Example.** A remote pump station has 6 serial devices at 9.6 kbit/s each. Each line is treated as a continuous bit stream and multiplexed with bit interleaving and 1 framing bit per frame.

1. Payload per frame: $N = 6$ bits. Framing: $F = 1$ bit. Frame size: 7 bits.
2. Frame rate equals the per-channel rate: 9600 frames/s, so $T_{frame} = 104.17\ \mu s$.
3. Link rate: $R_{link} = 7 \times 9600 = 67.2$ kbit/s.
4. Slot duration: $104.17 / 7 \approx 14.88\ \mu s$ per bit.
5. Efficiency: $\eta = 6/7 \approx 85.7\%$.
6. A single 64 kbit/s timeslot is too small (67.2 > 64). Using $n \times 64$ kbit/s service, you would allocate $n = 2$ timeslots (128 kbit/s).

Real serial multiplexers and gateways may handle start/stop bits, oversampling, or protocol conversion differently, so behavior varies by product.

#### Byte-Interleaved TDM Simulation

**Example.** This Python sketch builds byte-interleaved frames for three channels, where channel 1 runs out of data early. It shows the cost of fixed slot allocation.

```python
from itertools import zip_longest

def tdm_mux(channels, idle=0x00):
    """Synchronous byte-interleaved TDM: one byte per channel per frame."""
    return [list(frame) for frame in zip_longest(*channels, fillvalue=idle)]

def tdm_demux(frames, n_channels):
    return [[frame[i] for frame in frames] for i in range(n_channels)]

channels = [
    [0x11, 0x12, 0x13],   # channel 0
    [0x21, 0x22],         # channel 1 (has nothing to send in the last frame)
    [0x31, 0x32, 0x33],   # channel 2
]

frames = tdm_mux(channels)
for n, frame in enumerate(frames):
    print(f"Frame {n}:", [f"{b:02X}" for b in frame])

recovered = tdm_demux(frames, 3)
print("Channel 1 recovered:", [f"{b:02X}" for b in recovered[1]])

used = sum(len(c) for c in channels)
total = len(frames) * len(channels)
print(f"Slot utilization: {used}/{total} = {used/total:.1%}")
```

**Output**

```text
Frame 0: ['11', '21', '31']
Frame 1: ['12', '22', '32']
Frame 2: ['13', '00', '33']
Channel 1 recovered: ['21', '22', '00']
Slot utilization: 8/9 = 88.9%
```

The idle byte `00` occupies a slot that no other channel can use. That wasted slot is the defining inefficiency of **synchronous** TDM.

#### Statistical (Asynchronous) TDM

Statistical TDM assigns slots **on demand**. Because slot position no longer identifies the channel, each transmitted unit carries an **address or channel identifier** (and often a length field). Buffers hold data when more channels are active than the link can carry.

**Example.** Ten sources each have a peak rate of 64 kbit/s but are active only 10% of the time.

- Synchronous TDM would need $10 \times 64 = 640$ kbit/s.
- Average aggregate demand is $10 \times 64 \times 0.1 = 64$ kbit/s.
- A 128 kbit/s statistical link has a load factor of 50% and can carry two full-rate sources at once.
- Assuming independent sources with activity probability $p = 0.1$, the probability that 3 or more are active at the same instant is:

$$P(X \ge 3) = 1 - \sum_{k=0}^{2}\binom{10}{k}(0.1)^k(0.9)^{10-k} \approx 0.070$$

So about 7% of the time, instantaneous demand exceeds link capacity and data waits in buffers. This introduces **variable delay** and, if buffers overflow, loss. These figures rest on the independence and activity assumptions stated here, so real traffic can differ.

Packet-switched networks such as Ethernet are, in effect, statistical multiplexers: frames from many sources share a link on demand, identified by addresses. This is why standard Ethernet alone cannot guarantee latency, and why industrial variants add scheduling (see the table below).

#### Clocking and Synchronization

- **Clock recovery.** The receiver must extract a clock from the incoming line signal (typically using a phase-locked loop, PLL) so it samples at the correct instants.
- **Frame alignment.** The demultiplexer searches for the framing pattern. If alignment is lost, every channel's data lands in the wrong slot until alignment is regained.
- **Jitter and wander.** Short-term (jitter) and long-term (wander) timing variations can cause buffer under- or overflows, called **slips**.
- **PDH vs SDH.** Plesiochronous digital hierarchy (PDH) systems such as T1/E1 and their higher multiples run on independent, nominally equal clocks and use **bit stuffing (justification)** to absorb small rate differences. Synchronous digital hierarchy (SDH, with STM-1 at 155.52 Mbit/s) distributes a common reference clock and uses pointers to locate payloads.
- **Guard times (TDMA).** When distributed stations transmit in assigned slots, propagation delay differences require idle gaps (guard times) between slots so adjacent transmissions do not overlap.

#### Industrial Time-Division Schemes

| Technology | How time is divided | Notes |
| --- | --- | --- |
| PDH/SDH (T1, E1, STM-1) | Fixed frames of 125 µs with timeslots | Common for leased lines to remote sites. |
| PROFINET IRT | Repeating cycle split into a reserved isochronous phase and an open phase for other traffic | Cycle times as low as 31.25 µs; needs hardware support and clock synchronization. |
| IEEE 802.1Qbv (TSN Time-Aware Shaper) | Per-queue gates open and close on a repeating schedule (gate control list) | Requires a common time base such as IEEE 802.1AS. |
| Foundation Fieldbus H1 | A Link Active Scheduler grants time for scheduled (cyclic) data, then allows unscheduled traffic | Operates at 31.25 kbit/s. |
| SERCOS III | Fixed communication cycle with real-time telegrams followed by an IP channel | Cycle times from 31.25 µs to 65 ms. |
| TTCAN (ISO 11898-4) | Basic cycle with exclusive, arbitrating, and free windows | Time-triggered extension of CAN. |
| FlexRay | Cycle with a static segment (fixed TDMA slots) and a dynamic segment | 10 Mbit/s. |
| WirelessHART / ISA100.11a | Time-slotted access combined with channel hopping | WirelessHART uses 10 ms slots on IEEE 802.15.4 channels 11–25. |
| PROFIBUS DP | Master polls slaves in a cyclic sequence | Time-shared, but not a fixed-slot TDM schedule. |
| EtherCAT | One frame passes through all nodes, and each node reads and writes its own portion | [Inference] Conceptually a position-based subdivision of a frame rather than classical TDM; the classification is an interpretation. |

**Example (TSN guard band).** Under 802.1Qbv, a low-priority frame already in transmission cannot be interrupted when a protected window opens, so a **guard band** equal to the longest possible frame time is reserved before the window. A maximum-size frame occupies $(8 + 1522 + 12) = 1542$ byte-times on the wire (preamble, frame with VLAN tag, interframe gap). At 100 Mbit/s:

$$\frac{1542 \times 8}{100 \times 10^{6}} \approx 123.4\ \mu s$$

At 1 Gbit/s this falls to about 12.3 µs. Frame preemption (IEEE 802.1Qbu / 802.3br), where supported, can shorten the required guard band. Exact behavior depends on the implementation.

#### Strengths and Limitations

- **Strengths:** deterministic latency (with synchronous TDM), simple demultiplexing, natural fit for digital data, no analog filters.
- **Limitations:** unused slots are wasted (synchronous TDM), requires synchronization infrastructure, worst-case wait for a slot is about one frame period, rigid reallocation, and statistical TDM sacrifices determinism for efficiency.

**Checkpoint (TDM).**

1. Why does the T1 rate (1.544 Mbit/s) exceed $24 \times 64$ kbit/s? Answer: $24 \times 64 = 1.536$ Mbit/s, and the extra 8 kbit/s is the framing bit sent 8000 times per second.
2. Why is statistical TDM a poor default for a hard real-time control loop? Answer: queueing makes delay variable and unbounded in overload, so deadlines cannot be guaranteed without extra scheduling.

---

### Frequency-Division Multiplexing (FDM)

#### Principle

In FDM, each channel's signal modulates a different **carrier frequency**, and the resulting spectra are placed side by side in the available band so they do not overlap. The receiver uses **band-pass filters** to select one band and then demodulates it. All channels are transmitted at the same time.

For analog amplitude modulation, the composite signal is:

$$s(t) = \sum_{i=1}^{N} m_i(t)\cos(2\pi f_{c,i}t)$$

where $m_i(t)$ is the message of channel $i$ and $f_{c,i}$ its carrier. Double-sideband AM needs $2W_i$ of spectrum for a message of bandwidth $W_i$, while single-sideband (SSB) needs only $W_i$.

#### Channel Plans and Guard Bands

**Guard bands** are unused frequency gaps that tolerate imperfect filters and carrier drift. The total bandwidth for $N$ channels is:

$$B_{total} = \sum_{i=1}^{N} B_i + (N-1)B_g$$

For equal channels, $B_{total} = N B + (N-1)B_g$, and the spectral efficiency is $\dfrac{N B}{B_{total}}$.

**Historical example.** In analog telephony, 12 voice channels of 4 kHz each (SSB) form a **group** occupying 60–108 kHz, and 5 groups form a 60-channel **supergroup** at 312–552 kHz.

**Example.** Four telemetry channels, each 4 kHz wide, with 1 kHz guard bands, starting at 60 kHz.

```python
def fdm_plan(n_channels, bw_khz, guard_khz, f_start_khz):
    plan, f = [], f_start_khz
    for ch in range(n_channels):
        plan.append((ch, f, f + bw_khz))
        f += bw_khz + guard_khz
    return plan

plan = fdm_plan(4, 4, 1, 60)
for ch, lo, hi in plan:
    print(f"Channel {ch}: {lo}-{hi} kHz")
span = plan[-1][2] - plan[0][1]
print(f"Total span: {span} kHz")
```

**Output**

```text
Channel 0: 60-64 kHz
Channel 1: 65-69 kHz
Channel 2: 70-74 kHz
Channel 3: 75-79 kHz
Total span: 19 kHz
```

This matches $4 \times 4 + 3 \times 1 = 19$ kHz, and the spectral efficiency is $16/19 \approx 84\%$.

#### Variants: WDM and OFDM

- **Wavelength-Division Multiplexing (WDM)** is FDM applied to light on optical fiber, with each channel on its own wavelength. Frequency and wavelength spacing are related by:

$$\Delta\lambda \approx \frac{\lambda^2}{c}\,\Delta f$$

At 1550 nm, a 100 GHz grid spacing corresponds to about 0.80 nm, and 50 GHz to about 0.40 nm. **CWDM** (ITU-T G.694.2) uses 20 nm spacing across roughly 1270–1610 nm. **DWDM** (ITU-T G.694.1) uses much finer grids. A common industrial use is **single-fiber bidirectional** links that send 1310 nm one way and 1550 nm the other.

- **Orthogonal FDM (OFDM)** places many closely spaced subcarriers whose spacing equals the inverse of the symbol time ($\Delta f = 1/T_{sym}$), so their spectra overlap yet remain mutually orthogonal. Examples include Wi-Fi (312.5 kHz subcarrier spacing for 20 MHz channels in 802.11a/g/n/ac), DSL (4.3125 kHz spacing), and narrowband power-line systems such as G3-PLC and PRIME.

#### Industrial Frequency-Division Schemes

- **HART over 4–20 mA.** The loop carries a slowly varying analog current (the process value) and, at the same time, a digital **FSK** signal (Bell 202): 1200 Hz represents a logic 1 and 2200 Hz a logic 0, at 1200 bit/s. Because the FSK signal averages to zero, it does not disturb the analog value, and because the analog signal is low-frequency, the two are separated by frequency. This is a compact real-world example of frequency separation.
- **Power and data on one pair.** In bus-powered fieldbuses such as FOUNDATION Fieldbus H1 and PROFIBUS PA, DC supply and a 31.25 kbit/s data signal share the same wires. The power is at DC and the data is at higher frequencies. This is conceptually analogous to FDM, though it is usually described as signal superposition rather than multiplexing.
- **Broadband coaxial networks.** IEEE 802.4 token-bus networks (used in MAP) supported broadband operation, where multiple channels coexisted on cable-TV style coaxial infrastructure. Mostly historical today.
- **Power-line carrier.** Utilities use carrier signals (roughly in the tens to hundreds of kHz) on high-voltage lines for protection signaling and telemetry.
- **Radio channelization.** IEEE 802.15.4 at 2.4 GHz defines 16 channels (11–26) with 5 MHz spacing:

$$f_c = 2405 + 5(k - 11) \text{ MHz}, \quad k = 11,\dots,26$$

Different networks can coexist on different channels, which is FDMA.

#### Impairments

- **Adjacent-channel interference** when filters are not sharp enough or guard bands are too narrow.
- **Intermodulation distortion** when nonlinear amplifiers or components mix carriers, creating spurious products.
- **Crosstalk** between neighboring channels or wire pairs.
- **Carrier drift**, which shifts a band into its neighbor.
- **Noise accumulation**, since analog amplification along a link amplifies noise on all channels.

#### Strengths and Limitations

- **Strengths:** continuous, low-latency access per channel, no time synchronization needed, mature analog technology.
- **Limitations:** guard bands waste spectrum, filters and stable oscillators add cost, a fixed allocation wastes bandwidth when a channel is idle, and nonlinearities cause interference between channels.

**Checkpoint (FDM).**

1. Why does HART not disturb the 4–20 mA process reading? Answer: the FSK signal averages to zero and sits at much higher frequencies than the slowly changing analog current, so the two can be separated.
2. Compute $B_{total}$ for 10 channels of 25 kHz with 5 kHz guard bands. Answer: $10 \times 25 + 9 \times 5 = 295$ kHz.

---

### Code-Division Multiplexing (CDM)

#### Prerequisite: Orthogonality, Concretely

Take two lists of $\pm 1$ values: $a = [+1, +1]$ and $b = [+1, -1]$. Their dot product is $1 \times 1 + 1 \times (-1) = 0$, so they are orthogonal. If you add the two lists, you get $[2, 0]$. To recover $a$'s contribution, take the dot product of the sum with $a$: $2 \times 1 + 0 \times 1 = 2$. To recover $b$'s contribution, take the dot product of the sum with $b$: $2 \times 1 + 0 \times (-1) = 2$. Orthogonality means each dot product returns only that code's own contribution and cancels the other's. CDM scales this idea up: each user owns a code, and the receiver "listens" by taking the dot product with its code.

#### Principle

1. Map each data bit to a bipolar symbol: bit 1 becomes $+1$ and bit 0 becomes $-1$.
2. **Spread** by multiplying the symbol by the user's **spreading code**, a sequence of $L$ values called **chips**, each $\pm 1$. The number of chips per data bit is the **spreading factor**.
3. All users transmit simultaneously on the same band, so the channel carries the **sum** of all spread signals.
4. The receiver **despreads** by correlating the received chips with the wanted user's code and dividing by $L$:

$$\hat{b}_i = \frac{1}{L}\sum_{k=1}^{L} s[k]\,c_i[k]$$

For codes with perfect orthogonality:

$$\sum_{k=1}^{L} c_i[k]\,c_j[k] = L\,\delta_{ij}$$

where $\delta_{ij}$ is 1 if $i=j$ and 0 otherwise.

#### Worked Example with Walsh Codes

Walsh codes of length 4 are rows of a Hadamard matrix:

| Code | Chips |
| --- | --- |
| $W_0$ | $[+1, +1, +1, +1]$ |
| $W_1$ | $[+1, -1, +1, -1]$ |
| $W_2$ | $[+1, +1, -1, -1]$ |
| $W_3$ | $[+1, -1, -1, +1]$ |

**Example.** Users A, B, and C use $W_1$, $W_2$, $W_3$ and send bits $+1$, $-1$, $+1$ respectively.

- Spread A: $+1 \times [1, -1, 1, -1] = [1, -1, 1, -1]$
- Spread B: $-1 \times [1, 1, -1, -1] = [-1, -1, 1, 1]$
- Spread C: $+1 \times [1, -1, -1, 1] = [1, -1, -1, 1]$
- Channel sum: $[1, -3, 1, 1]$

Despreading:

- A: $[1,-3,1,1] \cdot [1,-1,1,-1] = 1 + 3 + 1 - 1 = 4$, and $4/4 = +1$ (bit 1, correct).
- B: $[1,-3,1,1] \cdot [1,1,-1,-1] = 1 - 3 - 1 - 1 = -4$, and $-4/4 = -1$ (bit 0, correct).
- C: $[1,-3,1,1] \cdot [1,-1,-1,1] = 1 + 3 - 1 + 1 = 4$, and $4/4 = +1$ (bit 1, correct).

The same procedure in Python:

```python
import numpy as np

def walsh(n):
    """Sylvester-Hadamard matrix of size n (n must be a power of 2)."""
    H = np.array([[1]])
    while H.shape[0] < n:
        H = np.block([[H, H], [H, -H]])
    return H

H = walsh(4)
codes = {"A": H[1], "B": H[2], "C": H[3]}
bits  = {"A": +1, "B": -1, "C": +1}

tx = sum(bits[u] * codes[u] for u in codes)
print("Composite:", tx)

for user in codes:
    corr = np.dot(tx, codes[user])
    print(user, "correlation =", corr, "-> bit", +1 if corr > 0 else -1)
```

**Output**

```text
Composite: [ 1 -3  1  1]
A correlation = 4 -> bit 1
B correlation = -4 -> bit -1
C correlation = 4 -> bit 1
```

#### Code Families

| Family | Properties | Typical use |
| --- | --- | --- |
| Walsh / OVSF | Perfectly orthogonal when users are chip-aligned; poor when misaligned | Downlink channelization from a single transmitter (for example IS-95 forward link, WCDMA) |
| m-sequences | Length $2^n - 1$, generated by a linear-feedback shift register (LFSR); two-valued autocorrelation (peak $L$, off-peak $-1$) | Basis for scrambling and Gold codes |
| Gold codes | Built from preferred pairs of m-sequences; bounded cross-correlation for asynchronous users | GNSS, CDMA uplinks |

**Example (m-sequence).** The recurrence $a_n = a_{n-1} \oplus a_{n-3}$ starting with $1,1,1$ generates the repeating length-7 sequence $1110100$. Mapping 0 to $+1$ and 1 to $-1$ gives $[-1,-1,-1,+1,-1,+1,+1]$. Its correlation with itself is 7, and with a one-chip cyclic shift it is $-1$, which is the two-valued autocorrelation property.

#### Processing Gain and Capacity

**Processing gain** is the ratio of chip rate to data rate. It measures how much interference suppression despreading provides:

$$G_p = \frac{R_c}{R_b}, \qquad G_p\,(\text{dB}) = 10\log_{10}\frac{R_c}{R_b}$$

**Example (IEEE 802.15.4, 2.4 GHz).** Each 4-bit symbol maps to one of 16 near-orthogonal 32-chip sequences at 2 Mchip/s, giving a symbol rate of $2\,000\,000/32 = 62.5$ ksymbol/s and a data rate of $62.5 \times 4 = 250$ kbit/s. Then $G_p = 2\,000\,000/250\,000 = 8$, or about 9.03 dB.

**Example (GPS C/A code).** A satellite transmits a 1023-chip Gold code at 1.023 Mchip/s (repeating every 1 ms) on the shared L1 frequency of 1575.42 MHz. Navigation data runs at 50 bit/s, so $G_p = 1\,023\,000/50 = 20\,460$, or about 43.1 dB. Each satellite has a different code, so a receiver separates them by correlation.

**Idealized capacity model.** If every user must reach a required $E_b/I_0$ at the receiver and power control is perfect, with thermal noise ignored, the number of users is approximately:

$$K \approx 1 + \frac{G_p}{(E_b/I_0)_{req}}$$

For $G_p = 128$ (about 21 dB) and a requirement of 7 dB (about 5.01 linear), $K \approx 1 + 128/5.01 \approx 26$ users. Real systems differ because of imperfect power control, voice activity, multipath, and cell-to-cell interference. CDM capacity is **soft**: adding users gradually raises everyone's interference rather than hitting a hard slot limit.

#### Challenges

- **Near–far problem.** A strong nearby transmitter can swamp a weak distant one because cross-correlation is not exactly zero. Systems use tight **power control** to equalize received powers.
- **Code synchronization.** The receiver must first **acquire** the correct code phase and then **track** it. Walsh orthogonality holds only when users are time-aligned, which is why it is used mainly where one transmitter controls the timing.
- **Multipath.** Delayed copies of a signal can be combined constructively by a **RAKE receiver**, but they also add self-interference.
- **Self-interference.** Because all users share the band, capacity is interference-limited.
- **Wide bandwidth.** The spread signal occupies far more spectrum than the data alone would need.

#### Industrial Code-Division Uses

- **IEEE 802.15.4 DSSS** (the physical layer beneath ZigBee, WirelessHART, ISA100.11a, and 6LoWPAN). Important nuance: here spreading provides interference robustness and symbol coding, but devices do not each own a code. Medium sharing is handled by CSMA/CA or time slots instead. So this is direct-sequence spreading rather than true multi-user CDMA.
- **GNSS timing** (GPS and similar systems): code-division signals from several satellites give industrial sites a time reference, for example for substation clocks or IEEE 1588 grandmasters.
- **Legacy cellular telemetry:** some remote telemetry modems used 3G CDMA-family networks (IS-95/CDMA2000, WCDMA). Availability varies by region and many such networks have been or are being retired.
- [Inference] True CDMA as a multiple-access method is uncommon among wired and short-range wireless industrial fieldbuses compared with TDMA and channelized (FDMA) schemes, based on the technologies listed in this reference.

#### Strengths and Limitations

- **Strengths:** strong resistance to narrowband interference and jamming, graceful capacity degradation, no need for a rigid time or frequency plan, and difficult to intercept without the code.
- **Limitations:** needs wide bandwidth, accurate code synchronization, power control, and complex receivers. Capacity is limited by mutual interference.

**Checkpoint (CDM).**

1. Why can a receiver recover user A's bit from the summed signal? Answer: correlating with A's code returns A's contribution scaled by $L$, while orthogonal users' contributions sum to zero.
2. In 802.15.4, why is it not accurate to call the DSSS "CDMA between devices"? Answer: all devices use the same set of 32-chip sequences for symbol coding, so the code does not identify the user. Users are separated by channel and medium-access rules.
3. Compute $G_p$ for a chip rate of 1.2288 Mchip/s and a bit rate of 9.6 kbit/s. Answer: $G_p = 128$, about 21.07 dB.

---

### Comparison and Selection

| Aspect | TDM | FDM | CDM |
| --- | --- | --- | --- |
| Shared resource | Time | Frequency | Code (with time and frequency shared) |
| Separation by | Slot position | Band-pass filters | Correlation |
| Synchronization | Critical (clock and frame) | Minimal (carrier stability) | Critical (code phase) |
| Overhead | Framing, guard times | Guard bands | Spreading bandwidth |
| Latency | Up to one frame wait | Low, continuous | Low, continuous (after acquisition) |
| Idle-channel waste | High in synchronous form | High (band reserved) | Low (idle users add no interference) |
| Capacity limit | Hard (number of slots) | Hard (number of bands) | Soft (interference-limited) |
| Interference robustness | Moderate | Moderate | High |
| Complexity | Low to moderate | Moderate (analog filters) | High |
| Industrial examples | E1/T1, PROFINET IRT, TSN, FlexRay, WirelessHART slots | HART, power-line carrier, WDM, channelized radio | 802.15.4 DSSS, GNSS |

[Inference] The following decision flow is a simplified design heuristic, not a standard procedure:

```mermaid
flowchart TD
    Start["Need to share one medium among N channels"] --> Q1{"Hard real-time, deterministic latency?"}
    Q1 -- Yes --> TDM["Use TDM or time-scheduled access"]
    Q1 -- No --> Q2{"Analog or broadband medium with spare spectrum?"}
    Q2 -- Yes --> FDM["Use FDM or WDM"]
    Q2 -- No --> Q3{"Noisy or interference-prone wireless link?"}
    Q3 -- Yes --> CDM["Use spread spectrum or CDM"]
    Q3 -- No --> STDM["Use statistical TDM or packet switching"]
```

#### Hybrid Systems

Practical systems usually combine techniques:

- **GSM** divides spectrum into 200 kHz carriers (FDMA) and each carrier into 8 time slots (TDMA).
- **WirelessHART and IEEE 802.15.4e TSCH** combine time slots with channel hopping across frequencies.
- **IS-95** uses 1.25 MHz carriers (FDMA) shared by users separated by codes (CDMA).
- **OFDMA** (used in modern cellular and Wi-Fi) assigns groups of subcarriers and time intervals to different users.

---

### Industrial Design Considerations

**Key Points**

- **Determinism:** hard real-time control favors scheduled time-division access, because a worst-case delay can be calculated.
- **Jitter and synchronization cost:** tight TDM schedules need accurate shared time (for example IEEE 802.1AS or IEEE 1588), which adds infrastructure and configuration effort.
- **Bandwidth efficiency:** synchronous TDM and FDM waste capacity on idle channels. Statistical multiplexing recovers it at the cost of predictable latency.
- **Coexistence:** 2.4 GHz wireless links must share the ISM band with Wi-Fi and Bluetooth. Channel planning, hopping, or spreading mitigates interference.
- **Legacy integration:** existing 4–20 mA/HART loops, PDH leased lines, and serial devices often dictate which technique is practical.
- **Behavior varies:** real timing, capacity, and interference behavior depend on the implementation, vendor, standard revision, and installation environment.

**Tip (channel planning).** In the 2.4 GHz band, with Wi-Fi on channels 1, 6, and 11, IEEE 802.15.4 channels 15, 20, 25, and 26 tend to fall in gaps between them. Actual interference depends on regional Wi-Fi channel plans and the specific site.

#### Common Pitfalls and Checks

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Data appears on the wrong channel | Loss of frame alignment or mismatched timeslot mapping | Framing alarms, timeslot assignment at both ends |
| Periodic bit errors or slips | Clock mismatch between nodes | Clock source hierarchy, who is master |
| Crosstalk between channels | Guard bands too narrow or filter drift | Channel plan, carrier stability, nonlinear elements |
| Excess latency under load | Statistical multiplexing congestion | Queue depths, traffic classes, scheduling |
| Wireless links degrade near other radios | Overlapping channels or strong interferers | Channel map, blacklisting, spectrum scan |

---

### Practice Problems

1. **TDM.** Eight sources at 19.2 kbit/s are bit-interleaved with 1 framing bit per frame. Find the link rate and efficiency.
2. **FDM.** Ten 25 kHz channels need 5 kHz guard bands between neighbors. Find the total bandwidth.
3. **CDM.** Using Walsh codes $W_1 = [1,-1,1,-1]$ and $W_2 = [1,1,-1,-1]$, user A sends $-1$ and user B sends $+1$. Find the channel sum and show that A's bit is recovered.

**Answers**

1. Frame = 8 payload bits + 1 framing bit = 9 bits at 19 200 frames/s, so $R_{link} = 9 \times 19.2 = 172.8$ kbit/s and $\eta = 8/9 \approx 88.9\%$.
2. $10 \times 25 + 9 \times 5 = 295$ kHz.
3. A: $-1 \times [1,-1,1,-1] = [-1,1,-1,1]$. B: $+1 \times [1,1,-1,-1] = [1,1,-1,-1]$. Sum: $[0,2,-2,0]$. Despreading A: $[0,2,-2,0]\cdot[1,-1,1,-1] = 0 - 2 - 2 + 0 = -4$, and $-4/4 = -1$ (correct).

**Conclusion**

Multiplexing allows a single link or band to carry many channels by separating them in time (TDM), frequency (FDM), or code (CDM). TDM is the backbone of deterministic industrial scheduling and digital carrier links, FDM underlies analog and optical coexistence as well as channelized radio, and CDM provides interference robustness in spread-spectrum radios and satellite navigation. Most real systems combine two or more techniques, and the right choice depends on latency requirements, synchronization capability, spectrum availability, and interference conditions.

**Related Topics**

- Statistical multiplexing and packet switching in industrial Ethernet
- IEEE 802.1Qbv, 802.1Qbu, and 802.1AS (Time-Sensitive Networking)
- IEEE 1588 Precision Time Protocol
- Spread spectrum: DSSS and FHSS
- OFDM and OFDMA
- IEEE 802.15.4, TSCH, WirelessHART, and ISA100.11a
- Medium access control: token passing, polling, CSMA variants
- PDH/SDH transport and clock distribution
- Line coding (Manchester, NRZ) and baseband vs broadband signaling
- HART and bus-powered fieldbus physical layers
- Space-division and polarization-division multiplexing