## Transmission Speeds and Segment Lengths

PROFIBUS DP runs on a shielded twisted-pair RS-485 medium, wired as a linear bus. The bus is divided into **segments**, meaning electrical sections of cable between two active terminations. The master sets a single transmission rate (baud rate) for the whole network. That rate determines the maximum cable length of each segment, the bus timing parameters, and the achievable cycle time. This reference covers the supported rates, the length limits and the physics behind them, segment extension with repeaters, timing parameters, cycle-time estimation, rate selection, and troubleshooting.

**Note:** Values below come from the PROFIBUS specification (IEC 61158 Type 3 / IEC 61784-1 CPF 3) and PNO installation guidance. Actual limits can vary with cable datasheet, device vendor, firmware, and connector rating, so verify them against product documentation.

### Terminology Refresher

| Term | Meaning |
| --- | --- |
| Baud rate / bit rate | With NRZ encoding, 1 baud equals 1 bit/s. The unit is bit/s. |
| Bit time $T_{bit}$ | Duration of one bit, $T_{bit} = 1/f_{baud}$ |
| Segment | Cable section between two terminations. Length and station limits apply per segment. |
| Type A cable | Shielded twisted pair with 135 to 165 Ω impedance, ≤ 30 pF/m, ≤ 110 Ω/km, 0.34 mm² cores |
| Repeater | Regenerating device that joins two segments. It adds propagation delay and counts as one station on each segment it joins. |
| Termination | Active network (390 Ω / 220 Ω / 390 Ω) at both ends of each segment that matches impedance and biases the idle bus |
| Character | An 11-bit UART frame: 1 start bit, 8 data bits, 1 even-parity bit, 1 stop bit |

### Supported Transmission Rates

The standard RS-485 rates are listed below. The cable delay column assumes about 5 ns/m [Inference; typical for Type A cable, check the datasheet].

| Rate | Bit time $T_{bit}$ | Character time (11 bits) | Max. segment, Type A | Max. segment, Type B (legacy) | One-way cable delay at max. length (bit times) |
| --- | --- | --- | --- | --- | --- |
| 9.6 kbit/s | 104.17 µs | 1.146 ms | 1200 m | 1200 m | 0.06 |
| 19.2 kbit/s | 52.08 µs | 572.9 µs | 1200 m | 1200 m | 0.12 |
| 45.45 kbit/s | 22.0 µs | 242.0 µs | 1200 m | not specified in common tables | 0.27 |
| 93.75 kbit/s | 10.67 µs | 117.3 µs | 1200 m | 1200 m | 0.56 |
| 187.5 kbit/s | 5.33 µs | 58.7 µs | 1000 m | 600 m | 0.94 |
| 500 kbit/s | 2.0 µs | 22.0 µs | 400 m | 200 m | 1.0 |
| 1.5 Mbit/s | 666.7 ns | 7.33 µs | 200 m | 70 m | 1.5 |
| 3 Mbit/s | 333.3 ns | 3.67 µs | 100 m | not supported | 1.5 |
| 6 Mbit/s | 166.7 ns | 1.83 µs | 100 m | not supported | 3.0 |
| 12 Mbit/s | 83.3 ns | 0.917 µs | 100 m | not supported | 6.0 |

**Key Points**

- Type B cable is a legacy, lower-specification cable. Use Type A for new installations and do not mix the two in one segment.
- 45.45 kbit/s is mainly relevant where a DP/PA segment coupler sits on the DP side. Most RS-485-only plants use 93.75 kbit/s to 12 Mbit/s.
- The length limit applies to the total cable between terminations, including drop cables and internal wiring of connectors and cabinets.
- Lengths are limits of the specification, not guarantees. Marginal installations (poor shield contact, extra stubs, mixed cable) can fail below the limit.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" width="720" height="380" role="img" aria-labelledby="t1">
<title id="t1">Type A Maximum Segment Length vs Transmission Rate (svg_diagram)</title>
<rect x="0" y="0" width="720" height="380" fill="#ffffff" stroke="#999999" />
<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#000000">Type A Maximum Segment Length vs Transmission Rate (svg_diagram)</text>
<line x1="60" y1="220" x2="700" y2="220" stroke="#dddddd" />
<line x1="60" y1="140" x2="700" y2="140" stroke="#dddddd" />
<line x1="60" y1="60" x2="700" y2="60" stroke="#dddddd" />
<line x1="60" y1="60" x2="60" y2="300" stroke="#000000" stroke-width="1.5" />
<line x1="60" y1="300" x2="700" y2="300" stroke="#000000" stroke-width="1.5" />
<text x="54" y="304" text-anchor="end" font-family="sans-serif" font-size="11" fill="#000000">0</text>
<text x="54" y="224" text-anchor="end" font-family="sans-serif" font-size="11" fill="#000000">400</text>
<text x="54" y="144" text-anchor="end" font-family="sans-serif" font-size="11" fill="#000000">800</text>
<text x="54" y="64" text-anchor="end" font-family="sans-serif" font-size="11" fill="#000000">1200</text>
<rect x="70" y="60" width="40" height="240" fill="#1f6fb2" />
<rect x="132" y="60" width="40" height="240" fill="#1f6fb2" />
<rect x="194" y="60" width="40" height="240" fill="#1f6fb2" />
<rect x="256" y="60" width="40" height="240" fill="#1f6fb2" />
<rect x="318" y="100" width="40" height="200" fill="#1f6fb2" />
<rect x="380" y="220" width="40" height="80" fill="#1f6fb2" />
<rect x="442" y="260" width="40" height="40" fill="#1f6fb2" />
<rect x="504" y="280" width="40" height="20" fill="#1f6fb2" />
<rect x="566" y="280" width="40" height="20" fill="#1f6fb2" />
<rect x="628" y="280" width="40" height="20" fill="#1f6fb2" />
<text x="90" y="54" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">1200</text>
<text x="152" y="54" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">1200</text>
<text x="214" y="54" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">1200</text>
<text x="276" y="54" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">1200</text>
<text x="338" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">1000</text>
<text x="400" y="214" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">400</text>
<text x="462" y="254" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">200</text>
<text x="524" y="274" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">100</text>
<text x="586" y="274" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">100</text>
<text x="648" y="274" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">100</text>
<text x="90" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">9.6k</text>
<text x="152" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">19.2k</text>
<text x="214" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">45.45k</text>
<text x="276" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">93.75k</text>
<text x="338" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">187.5k</text>
<text x="400" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">500k</text>
<text x="462" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">1.5M</text>
<text x="524" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">3M</text>
<text x="586" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">6M</text>
<text x="648" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">12M</text>
<text x="380" y="342" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Transmission rate (bit/s)</text>
<text x="18" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000" transform="rotate(-90 18 180)">Max. segment length (m)</text>
<text x="380" y="366" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Shielded twisted-pair Type A cable; limit applies per segment (between terminations)</text>
</svg>

### Why Segment Length Shrinks as Speed Rises

The limits are specification values, but they reflect several physical effects that worsen with rate.

#### Frequency-Dependent Attenuation

Conductor loss grows with frequency because of the skin effect. A first-order model [Inference] is:

$$\alpha(f) \approx \alpha_0\sqrt{\frac{f}{f_0}}$$

The total attenuation over a segment of length $L$ is $A = \alpha(f)\,L$. Because the signal bandwidth scales with the bit rate, the usable length for a fixed attenuation budget $A_{max}$ falls as the rate rises:

$$L_{max} \approx \frac{A_{max}}{\alpha(f_{max})}$$

The Type A cable specification limits total signal attenuation over the segment (commonly cited as 9 dB; check the cable datasheet for the reference frequency).

#### Dispersion and Rise Time Degradation

High-frequency components travel and decay differently from low-frequency ones, so edges become slower and bits smear into their neighbours (inter-symbol interference). At 12 Mbit/s a bit lasts only 83.3 ns, so a small amount of edge degradation consumes a large share of the bit period.

#### Reflections and Electrical Length

A conductor behaves as a transmission line once its round-trip delay is comparable to the signal rise time $t_r$. A rule of thumb [Inference] is:

$$2\,t_{prop} > t_r \quad\text{with}\quad t_{prop} = L\,t_m$$

With $t_m = 5$ ns/m and an assumed driver rise time of 10 ns, a cable longer than about 1 m is already electrically long. Proper termination is therefore needed at every PROFIBUS rate in practice. Any impedance discontinuity (stub, unterminated end, connector with extra capacitance) creates reflections whose effect grows as the bit time shrinks.

#### Station Capacitive Loading

Each station adds input capacitance (transceiver, ESD protection, connector). Many loads along the cable reduce its effective impedance and slow the edges. This is one reason why connectors for rates above 1.5 Mbit/s usually include compensation elements, and why stubs are prohibited at 3, 6, and 12 Mbit/s.

#### Propagation Delay in Bit Times

The delay expressed in bit times is $t_{prop}/T_{bit}$:

$$\frac{t_{prop}}{T_{bit}} = L\,t_m\,f_{baud}$$

At 12 Mbit/s a 100 m segment has about 6 bit times of one-way delay, whereas at 93.75 kbit/s a 1200 m segment has only about 0.56. This is why bus timing parameters (slot time, maximum station delay) grow in bit-time units at high rates.

### Segments, Station Counts, and Repeaters

A segment holds at most 32 stations (RS-485 transceivers). The network supports 126 addressable stations (addresses 0 to 125). Repeaters extend the network beyond one segment's length or station limit.

For a linear chain of $n$ segments, each internal repeater consumes one transceiver slot on each of two segments, so the number of usable stations is:

$$N_{stations} = 32\,n - 2\,(n-1) = 30\,n + 2$$

The number of segments required to cover a route of length $L_{route}$ at a rate whose segment limit is $L_{seg}$ is:

$$n \ge \left\lceil \frac{L_{route}}{L_{seg}} \right\rceil, \qquad N_{rep} = n - 1$$

| Rate | Segment limit | Segments for a 450 m route | Repeaters |
| --- | --- | --- | --- |
| 93.75 kbit/s | 1200 m | 1 | 0 |
| 187.5 kbit/s | 1000 m | 1 | 0 |
| 500 kbit/s | 400 m | 2 | 1 |
| 1.5 Mbit/s | 200 m | 3 | 2 |
| 12 Mbit/s | 100 m | 5 | 4 |

**Key Points**

- A repeater needs no PROFIBUS address, but it counts as one station on each segment it connects.
- A commonly cited limit is up to 9 repeaters in series [Unverified; the practical limit depends on repeater model, rate, and the timing budget configured in the engineering tool].
- Every repeater adds propagation delay, which is typically a few bit times and vendor-specific. The delay is added to the response-time budget and effectively reduces the usable margin at high rates.
- Each repeater side terminates its own segment, so each segment keeps exactly two active terminations.
- Star and tree structures are built with multi-port repeaters. Each branch is an independent segment with its own length and station limits.
- Isolated repeaters also separate ground potentials, which protects against common-mode voltages outside the RS-485 range of −7 V to +12 V.

#### Stubs

Stubs (drop lines) are tolerated only at low rates and should be avoided entirely at 3, 6, and 12 Mbit/s.

| Rate | Guidance |
| --- | --- |
| ≤ 93.75 kbit/s | Short stubs usually tolerated [Unverified; manufacturer-dependent] |
| 187.5 kbit/s to 1.5 Mbit/s | Progressively shorter, typically a few metres in total per segment [Unverified; manufacturer-dependent] |
| ≥ 3 Mbit/s | No stubs. Use connectors with separate in/out cable entries. |

The best practice at every rate is a pure daisy chain.

### Other Media and Their Limits

| Medium | Rate / length notes |
| --- | --- |
| RS-485 Type A | 9.6 kbit/s to 12 Mbit/s, lengths per the table above |
| RS-485-IS (intrinsically safe) | Limited to rates up to 1.5 Mbit/s, with lengths constrained by the Ex certification and the cable and device parameters [Unverified; check the device certificates] |
| Fiber optic (via Optical Link Modules) | Supports up to 12 Mbit/s. Reach depends on fiber type: plastic fiber is typically tens of metres, PCF/HCS hundreds of metres, multimode glass a few kilometres, and single-mode glass tens of kilometres [Unverified; vendor and optical-budget dependent]. Each module adds delay. |
| MBP (PROFIBUS PA) | Fixed 31.25 kbit/s, lengths on the order of 1900 m per segment for standard configurations [Unverified; depends on power and topology]. It couples to DP through segment couplers or links. |

**Key Points**

- Fiber removes the RS-485 attenuation limit but not the timing limit. Optical modules and repeaters still add delay that the slot-time and response-time parameters must absorb.
- A DP/PA segment coupler typically fixes the DP-side rate (commonly 45.45 kbit/s), while a DP/PA link decouples the PA segment so the DP side can run faster. Check the product documentation.

### Bus Timing Parameters

All PROFIBUS timing parameters are expressed in **bit times**. They must be set consistently for every station and must be recalculated whenever the baud rate or repeater structure changes. Engineering tools usually compute them automatically from the device description files.

| Parameter | Meaning |
| --- | --- |
| $T_{SYN}$ | Minimum idle time before every request: 33 bit times |
| $T_{SL}$ (slot time) | Maximum time the master waits for the start of a slave response before retrying or flagging a fault |
| min $T_{SDR}$ | Minimum delay a responder waits before replying. It protects repeaters and masters that need time to switch direction. Typically 11 bit times. |
| max $T_{SDR}$ | Maximum delay before a slave starts its response. The network value must cover the slowest slave plus repeater contributions. |
| $T_{QUI}$ | Quiet time for modulator output fall and repeater direction switching |
| $T_{SET}$ | Setup time (reaction time to an event) |
| $T_{ID1}$, $T_{ID2}$ | Idle times a station waits after a response or an unacknowledged telegram before sending the next one |
| $T_{TR}$ | Target token rotation time, the time budget for one rotation among masters |
| GUD (GAP update factor) | Number of token rotations between a master's checks for new masters in its address gap, commonly configurable from 1 to 100 |
| HSA | Highest station address considered during GAP maintenance. Setting it to the highest address actually in use reduces overhead [verify in the tool documentation]. |
| Retry limit | Number of repeated requests before a slave is considered failed |

#### Typical Default Parameter Sets

These are typical values of the standard (non-optimized) profile in bit times [Unverified; engineering tools may use different or optimized values].

| Rate | $T_{SL}$ | max $T_{SDR}$ | $T_{QUI}$ | $T_{SET}$ |
| --- | --- | --- | --- | --- |
| 9.6 to 187.5 kbit/s | 100 | 60 | 0 | 1 |
| 500 kbit/s | 200 | 100 | 0 | 1 |
| 1.5 Mbit/s | 300 | 150 | 0 | 1 |
| 3 Mbit/s | 400 | 250 | 3 | 4 |
| 6 Mbit/s | 600 | 450 | 6 | 8 |
| 12 Mbit/s | 1000 | 800 | 9 | 16 |

A first-order sizing relation for the slot time [Inference] is:

$$T_{SL} \gtrsim T_{SDR,max} + 2\,\frac{t_{prop}}{T_{bit}} + N_{rep}\,t_{rep} + \text{margin}$$

where $t_{rep}$ is the per-repeater round-trip contribution in bit times.

**Key Points**

- Each slave states its own response times in its device description (GSD) file, using keywords such as `MaxTsdr_12M`. The network value is derived from the slowest device.
- "Optimized" parameter sets calculated from actual GSD data are usually shorter than defaults and give lower retry latency and shorter cycles, but they leave less margin when devices are added later.
- A non-responding slave costs roughly $(R+1)\,T_{SL}$ per attempt in each cycle, where $R$ is the retry limit. A failed device therefore degrades cycle time, and a larger $T_{SL}$ makes the penalty larger.
- Slave watchdog times must stay comfortably above the worst-case cycle time.

**Example: GSD Rate Declarations**

```text
; Supported transmission rates (1 = supported)
9.6_supp   = 1
19.2_supp  = 1
45.45_supp = 1
93.75_supp = 1
187.5_supp = 1
500_supp   = 1
1.5M_supp  = 1
3M_supp    = 1
6M_supp    = 1
12M_supp   = 1

; Maximum station delay per rate, in bit times (illustrative values)
MaxTsdr_9.6   = 60
MaxTsdr_1.5M  = 150
MaxTsdr_12M   = 100

; Minimum interval between two slave polls, in units of 100 µs
Min_Slave_Intervall = 1
```

The master's chosen rate must appear as supported in every slave's GSD. A single device that lacks the rate blocks that rate for the whole network unless a gateway or link isolates it.

### Telegram Timing and Cycle-Time Estimation

A cyclic data exchange is a request from the master followed by a response from the slave, each with idle gaps around it.

```mermaid
sequenceDiagram
    participant M as DP Master
    participant S as DP Slave
    Note over M: Idle at least TSYN, 33 bit times
    M->>S: Request telegram with output data
    Note over S: Station delay TSDR, min 11 bit times, max per GSD
    S-->>M: Response telegram with input data
    Note over M: Idle TID1 before the next request
    M->>S: Next request to the next slave
```

A Data_Exchange request or response uses an SD2 telegram with variable-length data. It has 9 fixed characters (start delimiters, length fields, destination and source address, function code, checksum, end delimiter) plus the data bytes:

$$N_{chars} = 9 + n_{data}$$

The bits per slave exchange are:

$$B_{slave} = 11\,\big[(9 + n_{out}) + (9 + n_{in})\big] + T_{SDR} + T_{ID1}$$

where $n_{out}$ is the number of output bytes sent to the slave and $n_{in}$ is the number of input bytes returned. The cycle time over $N$ slaves, ignoring master processing, acyclic traffic, and token or GAP overhead, is:

$$T_{cycle} \approx \frac{N\,B_{slave}}{f_{baud}}$$

The protocol efficiency (payload bits over total bits) is:

$$\eta = \frac{8\,(n_{out}+n_{in})}{B_{slave}}$$

**Key Points**

- DP-V0 cyclic data is up to 244 bytes in and 244 bytes out per slave.
- Because all timing is in bit times, cycle time scales inversely with the baud rate (for payload and overhead alike), whereas segment length does not scale proportionally. A 12 Mbit/s network is 125 times faster than a 93.75 kbit/s network for the same traffic.
- Acyclic DP-V1 services, diagnostics, parameterization, additional masters, and GAP maintenance all add to the real cycle time. Treat the formula as a lower bound.
- $T_{ID1}$ is assumed here to be about 37 bit times [Inference; it depends on the stack and the configured $T_{SET}$ and $T_{QUI}$].

**Example: Cycle Time Across Rates**

The following script computes the cycle time for 10 slaves with 8 output bytes and 8 input bytes each.

```python
BAUD_RATES = [9_600, 19_200, 45_450, 93_750, 187_500,
              500_000, 1_500_000, 3_000_000, 6_000_000, 12_000_000]

CHAR_BITS = 11      # 1 start + 8 data + 1 parity + 1 stop
SD2_OVERHEAD = 9    # fixed characters in an SD2 telegram


def exchange_bits(n_out, n_in, tsdr_bits=11, tid1_bits=37):
    req = SD2_OVERHEAD + n_out
    resp = SD2_OVERHEAD + n_in
    return (req + resp) * CHAR_BITS + tsdr_bits + tid1_bits


def cycle_time_s(baud, n_slaves, n_out, n_in, **kw):
    return n_slaves * exchange_bits(n_out, n_in, **kw) / baud


bits = exchange_bits(8, 8)
payload_bits = 8 * (8 + 8)
print(f"Bits per slave exchange: {bits}, efficiency: {payload_bits / bits:.1%}")

for b in BAUD_RATES:
    t_bit_ns = 1e9 / b
    t_ms = cycle_time_s(b, 10, 8, 8) * 1e3
    print(f"{b/1e3:>9.2f} kbit/s | T_bit = {t_bit_ns:>9.1f} ns | cycle = {t_ms:>8.3f} ms")
```

**Output**

```text
Bits per slave exchange: 422, efficiency: 30.3%
     9.60 kbit/s | T_bit =  104166.7 ns | cycle =  439.583 ms
    19.20 kbit/s | T_bit =   52083.3 ns | cycle =  219.792 ms
    45.45 kbit/s | T_bit =   22002.2 ns | cycle =   92.849 ms
    93.75 kbit/s | T_bit =   10666.7 ns | cycle =   45.013 ms
   187.50 kbit/s | T_bit =    5333.3 ns | cycle =   22.507 ms
   500.00 kbit/s | T_bit =    2000.0 ns | cycle =    8.440 ms
  1500.00 kbit/s | T_bit =     666.7 ns | cycle =    2.813 ms
  3000.00 kbit/s | T_bit =     333.3 ns | cycle =    1.407 ms
  6000.00 kbit/s | T_bit =     166.7 ns | cycle =    0.703 ms
 12000.00 kbit/s | T_bit =      83.3 ns | cycle =    0.352 ms
```

Even at 12 Mbit/s the efficiency is only about 30 % for small payloads, because the telegram overhead and idle gaps dominate. Larger payloads per slave raise the efficiency.

### Selecting the Transmission Rate

```mermaid
flowchart TD
    A["Define required update time"] --> B["List slaves and the rates each supports"]
    B --> C["Take highest rate supported by all slaves"]
    C --> D["Estimate cycle time at each candidate rate"]
    D --> E{"Cycle time meets requirement?"}
    E -- No --> E1["Reduce payload, split into several networks, or use a faster rate if supported"]
    E1 --> D
    E -- Yes --> F{"Longest segment within the Type A limit for the rate?"}
    F -- No --> F1["Add repeaters, use fiber, or choose a lower rate"]
    F1 --> D
    F -- Yes --> G{"Connectors and stubs rated for the rate?"}
    G -- No --> G1["Replace connectors, remove stubs, or choose a lower rate"]
    G1 --> D
    G -- Yes --> H["Choose the lowest rate that satisfies all conditions"]
```

**Key Points**

- Choose the lowest rate that meets the required cycle time. Lower rates tolerate longer cable, more stubs, and more marginal installation quality.
- 1.5 Mbit/s is a common compromise: 200 m per segment and enough speed for most factory I/O. 12 Mbit/s is typical for drive and motion applications in compact machines.
- A network operates at one rate. Mixing rates requires separate networks joined by a gateway or link.
- Higher rates require tighter installation discipline: 12 Mbit/s-rated connectors, no stubs, 360° shield contact, and careful routing.

### Changing the Rate of an Existing Network

1. Confirm in each slave's device description that the target rate is supported.
2. Confirm that the cable, connectors, and terminations are rated for it, and that no segment exceeds the length limit at the new rate. Add repeaters if necessary.
3. Recalculate the bus parameters (slot time, response times, idle times, repeater contributions) for the new rate and topology.
4. Set the new rate in the master and download the configuration.
5. Most slaves detect the master's rate automatically by listening to bus traffic. Some devices need a restart to resynchronize, and this behavior varies by vendor and firmware.
6. Verify with a bus analyzer: signal amplitude, reflections, and the telegram-repeat counter.

### Worked Segment Planning

**Example: Rate Limits and Repeater Planning**

```python
import math

TYPE_A = {9_600: 1200, 19_200: 1200, 45_450: 1200, 93_750: 1200,
          187_500: 1000, 500_000: 400, 1_500_000: 200,
          3_000_000: 100, 6_000_000: 100, 12_000_000: 100}
MAX_PER_SEGMENT = 32
MAX_ADDRESSES = 126


def highest_rate(longest_segment_m):
    ok = [b for b, l in TYPE_A.items() if l >= longest_segment_m]
    return max(ok) if ok else None


def plan(baud, route_m, stations, ns_per_m=5.0):
    seg_len = TYPE_A[baud]
    n = max(1, math.ceil(route_m / seg_len))
    # a linear chain of n segments provides 30*n + 2 usable station slots
    while 30 * n + 2 < min(stations, MAX_ADDRESSES):
        n += 1
    delay_bits = route_m * ns_per_m * 1e-9 * baud
    return n, n - 1, delay_bits


print("Highest Type A rate for a 150 m segment:", highest_rate(150) / 1e3, "kbit/s")
print("Highest Type A rate for a 450 m segment:", highest_rate(450) / 1e3, "kbit/s")

n, rep, d = plan(1_500_000, 1000, 60)
print(f"1.5 Mbit/s, 1000 m, 60 stations: {n} segments, {rep} repeaters, "
      f"one-way cable delay {d:.1f} bit times")

n, rep, d = plan(12_000_000, 250, 100)
print(f"12 Mbit/s, 250 m, 100 stations: {n} segments, {rep} repeaters, "
      f"one-way cable delay {d:.1f} bit times")
```

**Output**

```text
Highest Type A rate for a 150 m segment: 1500.0 kbit/s
Highest Type A rate for a 450 m segment: 187.5 kbit/s
1.5 Mbit/s, 1000 m, 60 stations: 5 segments, 4 repeaters, one-way cable delay 7.5 bit times
12 Mbit/s, 250 m, 100 stations: 4 segments, 3 repeaters, one-way cable delay 15.0 bit times
```

In the last case, the 250 m route alone needs 3 segments, but 100 stations require a fourth segment, because three segments offer only 92 usable station slots. The cable delay shown excludes repeater delay and must be added to the slot-time budget.

### Troubleshooting Rate and Length Problems

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Network works at a low rate, fails at a higher one | Segment too long, stubs, unrated connectors, marginal cable | Measure segment length, remove stubs, use connectors rated for the rate |
| A slave never comes online after a rate change | Slave does not support the rate, or failed to re-detect it | Check `*_supp` entries in the device description, power-cycle the slave |
| Sporadic station dropouts after adding devices | Slot time or response-time parameters not recalculated | Recalculate the bus parameters and compare maximum $T_{SDR}$ with the slowest device |
| Cycle time longer than expected | Retries to a failed slave, acyclic traffic, large GAP or HSA settings | Check diagnostics for failed slaves, lower HSA, review GUD |
| Errors only at the far end of a long segment | Attenuation or reflection at the segment limit | Check TDR trace, verify terminations and their power, shorten the segment or add a repeater |
| Intermittent errors with many repeaters at high rate | Accumulated repeater delay exceeds the timing budget | Reduce the repeater count, use a lower rate, or re-optimize the parameters |

### Design Checklist

- Pick a single rate supported by every slave and by the master.
- Verify each segment's length against the limit for that rate, counting all cable between terminations.
- Keep to 32 stations per segment, counting repeater connections.
- Recalculate bus timing parameters for the chosen rate, repeater count, and device response times.
- Use Type A cable, rated connectors, no stubs above 1.5 Mbit/s, and exactly two powered terminations per segment.
- Validate with a bus analyzer or an oscilloscope after commissioning.

**Conclusion**

PROFIBUS trades length for speed. Type A segments run up to 1200 m at 93.75 kbit/s and below, 1000 m at 187.5 kbit/s, 400 m at 500 kbit/s, 200 m at 1.5 Mbit/s, and 100 m from 3 to 12 Mbit/s. Repeaters and fiber extend the reach, but they add delay that the bit-time-based timing parameters must absorb. The best rate is the lowest one that meets the cycle-time requirement within the installation's length, connector, and stub constraints.

**Related Topics**

- PROFIBUS RS-485 cabling, connectors, and termination
- Bus timing parameters and token rotation in the PROFIBUS FDL
- Repeaters, hubs, and isolated segment couplers
- Fiber optic PROFIBUS and Optical Link Modules
- PROFIBUS PA, MBP, and DP/PA couplers and links
- Device description (GSD) files and the engineering workflow
- Bus analyzers, TDR measurements, and signal-quality metrics
- DP-V1 acyclic services and their effect on cycle time
- Grounding, shielding, and EMC practice for high-speed fieldbus