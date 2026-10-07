## Latency Budget and Update Rate Calculation


### Purpose and Scope

A latency budget is the structured allocation of the maximum permissible end-to-end delay of a control or monitoring function across every contributor in the signal path: sensor, input module, network, controller scan, output module, and actuator. An update rate calculation determines how often each data exchange must occur so that the control loop, safety function, or supervisory function meets its timing requirement. Together they answer two design questions: "How fast must this exchange be?" and "Can the network and devices deliver it every time, including under worst-case conditions?"

Industrial timing differs from general IT performance engineering in these ways:

- Requirements are **deadline-based**. A late update is functionally equivalent to a lost update, so worst-case delay matters more than average delay.
- Data exchange is **cyclic and asynchronous** between participants. Producer, network, and consumer each run on independent clocks or scan cycles, so sampling delays add up.
- Controller **watchdogs and connection timeouts** convert a few consecutive late or lost packets into a connection fault and possibly a process stop.
- Timing needs vary by orders of magnitude, from microseconds (motion control, protection relays) to seconds (process monitoring).
- Safety functions have a defined **safety response time** that includes network delay and fault-reaction margins.

**Key Points**

- Define the timing requirement from the process or machine function first, then derive the update rate, then verify the network can meet it.
- Budget **worst-case** latency by summing worst-case contributions, and treat averages as informational only.
- A cyclic exchange adds up to one full update period of sampling delay at each asynchronous boundary.
- Update rate is bounded by the slowest of device capability, controller scan, network capacity, and connection count limits.
- The connection timeout is a multiple of the update period, so a longer period also lengthens fault detection.
- Verify with measurement. Calculated budgets are design targets, and captures, controller diagnostics, and loop timing tests confirm them.

---

### Timing Terminology

| Term | Definition |
| --- | --- |
| Latency | Delay between an event at the source and its effect at the destination (one-way). |
| End-to-end latency | Total delay from physical input change to physical output response, across all components. |
| Response time | Time from stimulus to completed reaction, often used for the whole control function. |
| Cycle time / update time | Period between successive transmissions of the same data, $T_u$. |
| Update rate | Reciprocal of the update period: $f_u = 1/T_u$. |
| Jitter | Variation in delay or period between successive updates. |
| Scan time | Duration of one controller program execution cycle, $T_{scan}$. |
| Determinism | Property that delay is bounded and repeatable within a known limit. |
| Watchdog / connection timeout | Maximum time without a valid update before the receiver declares a fault. |
| Process safety time (PST) | Time a process can tolerate a dangerous condition before a hazard occurs. |
| Safety function response time (SFRT) | Maximum time from a safety demand to the safe state. |
| Time-aware domain | Group of devices sharing a common time reference (IEEE 1588 or 802.1AS). |

---

### Classes of Industrial Timing Requirements

The table below gives typical orders of magnitude. Exact requirements depend on the application and are set by the process, machine, or standard involved.

| Application class | Typical update / cycle time | Typical latency tolerance | Notes |
| --- | --- | --- | --- |
| Synchronized multi-axis motion control | 31.25 µs to 1 ms | Jitter in the range of 1 µs or less | Needs isochronous or scheduled transport (PROFINET IRT, EtherCAT, SERCOS III, TSN). |
| Servo drive position loops via fieldbus | 1 to 4 ms | Under one update period | Cyclic synchronous modes. |
| High-speed packaging and machine I/O | 2 to 10 ms | A few update periods | Discrete I/O and drives. |
| General discrete manufacturing I/O | 10 to 50 ms | Tens of ms | Typical EtherNet/IP and PROFINET RT range. |
| Safety I/O (CIP Safety, PROFIsafe) | 5 to 50 ms network cycle | Governed by SFRT | Watchdog parameters strongly affect response time. |
| Process control (DCS) loops | 100 ms to 1 s | Hundreds of ms | Flow and pressure loops are faster, temperature loops are slower. |
| Protection relaying (IEC 61850 GOOSE) | Event-driven, with heartbeat | 3 to 4 ms for the fastest trip messages (per IEC 61850-5 performance classes) | Layer 2 multicast, priority tagged. |
| SCADA polling | 1 s to minutes | Seconds | WAN limited. |
| Historian and MES data | Seconds to minutes | Minutes | Throughput oriented. |

---

### Anatomy of an End-to-End Latency Path

A closed-loop control path from a field input to a field output contains these stages:

1. **Sensor and signal conditioning:** physical sensing delay, filtering, and analog-to-digital conversion.
2. **Input module update:** the module samples inputs on its own internal cycle.
3. **Network transfer, input to controller:** serialization, switch forwarding, queueing, and propagation.
4. **Controller input buffering:** the controller reads the network input image at a defined point in its scan.
5. **Controller program execution:** logic and control calculation.
6. **Controller output image publication:** results are placed on the network at a defined point in the scan or on a separate timer.
7. **Network transfer, controller to output:** same components as stage 3.
8. **Output module update:** the module applies the received data on its own internal cycle.
9. **Actuator response:** mechanical or process response (valve stroke time, drive torque rise).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 250" width="900" height="250" role="img">
<title>(svg_diagram) End-to-End Control Loop Latency Path</title>
<rect x="0" y="0" width="900" height="250" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold">(svg_diagram) End-to-End Control Loop Latency Path</text>
<rect x="10" y="60" width="90" height="60" fill="#a8d0f0" stroke="#333" />
<text x="55" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Sensor</text>
<text x="55" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">t_sens</text>
<rect x="115" y="60" width="95" height="60" fill="#b5e0b0" stroke="#333" />
<text x="162" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Input Module</text>
<text x="162" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">t_in</text>
<rect x="225" y="60" width="95" height="60" fill="#f4c27a" stroke="#333" />
<text x="272" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Network</text>
<text x="272" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">t_net,in</text>
<rect x="335" y="60" width="110" height="60" fill="#f0e07a" stroke="#333" />
<text x="390" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Controller Scan</text>
<text x="390" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">t_ctrl</text>
<rect x="460" y="60" width="95" height="60" fill="#f4c27a" stroke="#333" />
<text x="507" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Network</text>
<text x="507" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">t_net,out</text>
<rect x="570" y="60" width="95" height="60" fill="#b5e0b0" stroke="#333" />
<text x="617" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Output Module</text>
<text x="617" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">t_out</text>
<rect x="680" y="60" width="95" height="60" fill="#e8b0b0" stroke="#333" />
<text x="727" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Actuator</text>
<text x="727" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">t_act</text>
<line x1="100" y1="90" x2="115" y2="90" stroke="#333" />
<line x1="210" y1="90" x2="225" y2="90" stroke="#333" />
<line x1="320" y1="90" x2="335" y2="90" stroke="#333" />
<line x1="445" y1="90" x2="460" y2="90" stroke="#333" />
<line x1="555" y1="90" x2="570" y2="90" stroke="#333" />
<line x1="665" y1="90" x2="680" y2="90" stroke="#333" />
<line x1="10" y1="160" x2="775" y2="160" stroke="#333" />
<text x="392" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">t_total = t_sens + t_in + t_net,in + t_ctrl + t_net,out + t_out + t_act</text>
<text x="392" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Each asynchronous boundary can add up to one cycle of sampling delay</text>
</svg>

---

### The Latency Budget Equation

The worst-case end-to-end response time is the sum of the worst-case contributions:

$$t_{total} = t_{sens} + t_{in} + t_{net,in} + t_{ctrl} + t_{net,out} + t_{out} + t_{act}$$

Where the stages are asynchronous, each cyclic boundary contributes a sampling delay. A common conservative expression for the controller and I/O portion of a worst-case response (from an input change to the corresponding output change) in an unsynchronized system is:

$$t_{resp,max} = T_{in,mod} + T_{u,in} + t_{net,in} + T_{scan} + T_{scan} + T_{u,out} + t_{net,out} + T_{out,mod}$$

The terms are:

- $T_{in,mod}$: input module internal update interval (the input may change just after a sample).
- $T_{u,in}$: input connection update period (the data may be published just after a change is available).
- $T_{scan}$ appears twice in the worst case for tasks that read inputs at the start and write outputs at the end of the scan: the input can change just after the input image is latched (up to one scan wait), and the logic then executes for up to one more scan before outputs are written.
- $T_{u,out}$: output connection update period.
- $T_{out,mod}$: output module internal update interval.
- $t_{net,in}$ and $t_{net,out}$: network transit times (serialization, forwarding, queueing, propagation).

This is a design heuristic for asynchronous cyclic systems. The exact accumulation depends on whether the controller task is periodic or continuous, whether I/O updates are synchronized to the task (for example, input data produced immediately before the task starts), and the vendor's data-handling model. Confirm the model against the controller manufacturer's documentation [varies by vendor and platform].

**Example**

An unsynchronized discrete control path with these parameters:

| Parameter | Value |
| --- | --- |
| Input module sampling interval, $T_{in,mod}$ | 1 ms |
| Input connection update period, $T_{u,in}$ | 10 ms |
| Network transit, $t_{net,in}$ | 0.4 ms |
| Controller task period, $T_{scan}$ | 20 ms |
| Output connection update period, $T_{u,out}$ | 10 ms |
| Network transit, $t_{net,out}$ | 0.4 ms |
| Output module update interval, $T_{out,mod}$ | 1 ms |

$$t_{resp,max} = 1 + 10 + 0.4 + 20 + 20 + 10 + 0.4 + 1 = 62.8 \;\text{ms}$$

The typical (average) value is roughly half of each sampling term plus fixed delays, around 33 ms. A requirement that "the output must react within 50 ms" is met on average but violated in the worst case. Reducing the task period to 10 ms and both RPIs to 5 ms gives:

$$t_{resp,max} = 1 + 5 + 0.4 + 10 + 10 + 5 + 0.4 + 1 = 32.8 \;\text{ms}$$



---

### Network Transit Time Components

The network contribution for one traversal is built from per-hop terms. For a path crossing $n$ switches and $n+1$ links:

$$t_{net} = \sum_{k=1}^{n+1} \left( t_{ser,k} + t_{prop,k} \right) + \sum_{j=1}^{n} \left( t_{fwd,j} + t_{q,j} \right)$$

| Component | Formula or source | Notes |
| --- | --- | --- |
| Serialization delay, $t_{ser}$ | $\dfrac{8W}{C}$ | $W$ is wire frame size in bytes, $C$ is link rate in bit/s. |
| Propagation delay, $t_{prop}$ | About 5 µs per km (fiber), similar for copper | Negligible within a cell, relevant on long fiber runs. |
| Forwarding (switch residence) delay, $t_{fwd}$ | Switch specification; store-and-forward adds one frame serialization | Typically a few µs to tens of µs for industrial switches. |
| Queueing delay, $t_q$ | Wait behind other frames | Worst case is bounded by the traffic mix and QoS configuration. |

#### Worst-Case Queueing Under Strict Priority

If real-time frames are in the highest-priority queue and no frame preemption is available, the worst-case wait at each hop is the remaining transmission time of one lower-priority frame already on the wire, plus the transmission time of any real-time frames queued ahead:

$$t_{q,j} \leq \frac{8W_{max,low}}{C} + \sum_{i \in \text{RT queued}} \frac{8W_i}{C}$$

**Example**

A real-time frame traverses 6 switches at 100 Mbit/s. A maximum-size best-effort frame has $W = 1538$ bytes, giving $t_{ser} = 123\;\mu\text{s}$. Assume up to 10 real-time frames of $W = 122$ bytes (9.8 µs each) can be queued ahead at each hop:

- Blocking by one best-effort frame: 123 µs per hop.
- Queued real-time frames: $10 \times 9.8 = 98\;\mu\text{s}$ per hop.
- Own serialization: 9.8 µs per hop (7 links).
- Switch forwarding: assume 5 µs per hop.

$$t_{net} \approx 7 \times 9.8 + 6 \times (123 + 98 + 5) \approx 68.6 + 1356 \approx 1425 \;\mu\text{s} \approx 1.4 \;\text{ms}$$

The worst-case network delay is about 1.4 ms in this model, which is far above the typical sub-millisecond delay, and is therefore too high for a 1 ms update cycle but acceptable for a 10 ms cycle. This is the principal reason long daisy chains at 100 Mbit/s need analysis. Frame preemption (IEEE 802.1Qbu / 802.3br) removes most of the 123 µs blocking term, and time-aware scheduling (IEEE 802.1Qbv) can eliminate queueing interference for scheduled traffic.

#### Cut-Through Versus Store-and-Forward

- **Store-and-forward:** the switch receives the entire frame before forwarding. Each hop adds one frame serialization time of the frame itself.
- **Cut-through:** the switch begins forwarding after reading the header, reducing per-hop delay to a few µs regardless of frame size. Cut-through behavior depends on switch model and configuration, and is not applied when the egress port is busy or speeds differ.

---

### Update Rate Selection

#### Step 1: Derive the Required Update Period from the Process

Use the **sampling principle** for control loops. To reconstruct a signal with highest significant frequency component $f_{max}$, the sampling rate must exceed twice that frequency (Nyquist), and practical control design uses a margin considerably higher:

$$f_u \geq k \cdot f_{max}, \quad k \approx 5 \text{ to } 20$$

A common rule of thumb for digital PID-type loops is to sample 10 to 20 times faster than the closed-loop bandwidth or rise time constant. For a loop with closed-loop time constant $\tau_{cl}$:

$$T_u \leq \frac{\tau_{cl}}{10} \;\text{ to }\; \frac{\tau_{cl}}{5}$$

These are design heuristics and not requirements of any standard. The control engineer determines the final value from loop dynamics and stability analysis.

**Example**

A flow loop has a closed-loop time constant of 2 seconds. Applying the guideline gives an update period between 0.2 s and 0.4 s. A 200 ms cycle is selected. The network update (RPI) for the flow transmitter and valve positioner can then be set at or below 100 ms, since I/O updates should be faster than the controller task period.

#### Step 2: Choose I/O Update Relative to Task Period

The I/O connection update period should typically be equal to or shorter than the controller task period it feeds. A common guideline is an RPI of about one half to one quarter of the task period, which keeps the I/O data fresh at each task execution and limits sampling delay. Setting RPI much faster than the task period raises network and CPU load without improving the control response, because the controller only consumes the latest value at each task execution.

$$T_{u} \leq \frac{T_{scan}}{2}$$

(a heuristic starting point [vendor guidance varies]).

#### Step 3: Compute the Number of Updates Within a Reaction Window

For a requirement that a signal change be reflected within $T_{req}$, with a single-direction exchange and a worst-case sampling delay of one full period plus network transit:

$$T_u + t_{net} \leq T_{req}$$

Rearranged:

$$T_u \leq T_{req} - t_{net}$$

#### Step 4: Check the Capacity Limits

The chosen update rate must be feasible for the devices and the network:

| Limit | Check |
| --- | --- |
| Device minimum update time | Each device specification (for example, minimum RPI or minimum PROFINET send clock reduction ratio). |
| Controller packet rate | Aggregate packets per second across all connections must not exceed the controller communication module rating. |
| Controller connection count | Total connections must not exceed the module limit. |
| Network bandwidth | Sum of cyclic streams, with headroom, must fit the link. See wire-size formula $W = \max(46, P+28) + 38$ for UDP-based protocols. |
| Controller CPU load | Communication processing and task execution share CPU resources. |

The aggregate cyclic packet rate for a controller managing $D$ devices, each with $s$ streams at update period $T_{u,d}$:

$$R_{pkt} = \sum_{d=1}^{D} \frac{s_d}{T_{u,d}}$$

**Example**

A controller manages 60 EtherNet/IP adapters, each with one input and one output stream (two streams), all at 10 ms RPI:

$$R_{pkt} = 60 \times \frac{2}{0.010} = 12{,}000 \;\text{packets per second}$$

If the controller's Ethernet module is rated for a lower sustained packet rate than this, some adapters must use slower RPIs, or a second module is needed. The module rating comes from the vendor data sheet [vendor specification; verify for the exact model].

---

### Protocol-Specific Update Rate Calculations

#### EtherNet/IP and CIP: RPI and Connection Timeout

The **Requested Packet Interval (RPI)** sets how often each direction of an implicit I/O connection transmits. The actual packet interval (API) can be shorter than the RPI because producers may transmit at the API determined by the target device. The **connection timeout** is calculated by multiplying the RPI by a **timeout multiplier**:

$$t_{timeout} = RPI \times 2^{m}$$

where the connection timeout multiplier field encodes $m$ in CIP so that the multiplier is 4, 8, 16, 32, 64, 128, 256, or 512 for $m = 2$ through $9$... in the CIP encoding, the multiplier value code 0 corresponds to $\times 4$, 1 to $\times 8$, 2 to $\times 16$, and so on up to $\times 512$. Many engineering tools default to a $\times 4$ multiplier, and some expose an RPI-based "timeout" configuration directly.

Using the simpler form:

$$t_{timeout} = RPI \times M, \quad M \in \{4, 8, 16, \ldots, 512\}$$

**Example**

An RPI of 10 ms with the default multiplier of 4 gives a connection timeout of 40 ms. The connection faults if no valid packet is received for 40 ms, meaning up to three consecutive packets can be lost or late without a fault, but the fourth miss faults the connection. A network that occasionally pauses for 45 ms during a spanning-tree reconvergence would drop this connection. Raising the multiplier to 16 gives 160 ms, which tolerates a typical RSTP recovery but delays detection of a genuine device failure.

Trade-off: a larger timeout multiplier improves resilience to transient network events and lengthens the time before a faulted device is detected.

#### PROFINET: Send Clock, Reduction Ratio, and Watchdog

PROFINET defines the cyclic update time through the **send clock** (base cycle) and a **reduction ratio**:

$$T_{update} = \text{SendClock} \times \text{ReductionRatio}$$

The send clock is based on a $31.25\;\mu\text{s}$ base unit multiplied by a send clock factor (for example 32 gives 1 ms). Reduction ratios are powers of two in the typical range 1 to 512 (the range available depends on the RT class and device). The **watchdog time** (data hold time) is:

$$T_{wd} = T_{update} \times \text{WatchdogFactor}$$

The device enters a fail-safe or fault state if no valid frame arrives within $T_{wd}$. The watchdog factor is configurable (the default is commonly 3 in engineering tools [verify against the engineering tool and GSDML]).

**Example**

A send clock of 1 ms with a reduction ratio of 4 gives a 4 ms update time. With a watchdog factor of 3, the watchdog time is 12 ms. PROFINET IRT can reach cycle times down to 31.25 µs on supported hardware, using time-scheduled transmission with reserved bandwidth.

#### EtherCAT

EtherCAT processes frames on the fly. The frame passes through each slave once in each direction (outbound path and return path through the ring), and the cycle time must exceed the frame traversal time. For $N$ slaves, an approximation of the minimum cycle time is:

$$T_{cycle,min} \approx t_{frame} + N \cdot t_{slave} + t_{prop,total} + t_{master}$$

where $t_{frame}$ is the frame serialization time at 100 Mbit/s, $t_{slave}$ is the per-slave forwarding delay (on the order of 0.5 to 1 µs per slave depending on PHY and ESC [approximate]), $t_{prop,total}$ is the cable propagation time, and $t_{master}$ is master processing and jitter allowance. Distributed clocks keep slaves synchronized with sub-microsecond accuracy for synchronized outputs.

**Example**

A 100-slave EtherCAT segment with 1 µs per-slave delay, a frame of 1000 bytes (80 µs on the wire at 100 Mbit/s, using $8 \times 1000 / 10^8$), and 20 µs for cabling and master overhead:

$$T_{cycle,min} \approx 80 + 100 \times 1 + 20 = 200 \;\mu\text{s}$$

A practical cycle time of 250 to 500 µs would be chosen to leave margin [illustrative; verify with the master and slave documentation].

#### Modbus TCP and Polled Protocols

For polled protocols, the **poll cycle time** is the time to complete one pass through all devices. For a master that polls devices sequentially with a response time $t_{resp,d}$ per device and a transaction overhead $t_{ovh}$:

$$T_{poll} = \sum_{d=1}^{D} \left( t_{net,req} + t_{resp,d} + t_{net,resp} + t_{ovh} \right)$$

The worst-case age of a value at the master is one poll cycle plus the device's internal update time. Serial Modbus RTU links add the character time (at 9600 baud, about 1.04 ms per 11-bit character), making them much slower.

**Example**

A serial RS-485 link at 19200 baud (11 bits per character, so about 0.573 ms per character) polls 10 devices, reading 10 registers each. The request is 8 bytes, the response is $5 + 20 = 25$ bytes, and the inter-frame silent time is 3.5 character times, with a 10 ms device processing time:

- Request time: $8 \times 0.573 = 4.6$ ms.
- Response time: $25 \times 0.573 = 14.3$ ms.
- Silent intervals: $2 \times 3.5 \times 0.573 \approx 4.0$ ms.
- Device processing: 10 ms.
- Per device: $4.6 + 14.3 + 4.0 + 10 = 32.9$ ms.
- Full cycle for 10 devices: $\approx 329$ ms.

The fastest achievable refresh for each device is therefore about 330 ms, and adding devices to the same bus lengthens it linearly.

#### OPC UA Subscriptions and PubSub

Subscriptions have three timing parameters: the **sampling interval** (how often the server samples the underlying value), the **publishing interval** (how often notifications are sent to the client), and the **keep-alive count** and **lifetime count** (which define timeout behavior). The worst-case age of a value delivered to a client is approximately:

$$t_{age,max} \approx T_{sample} + T_{publish} + t_{net}$$

OPC UA over TSN (PubSub with 802.1Qbv scheduling) targets cyclic real-time exchange between controllers and aims to provide bounded latency, whereas client-server OPC UA over TCP is generally used for supervisory and non-hard-real-time exchange.

#### IEC 61850 GOOSE

GOOSE uses event-driven publishing with a retransmission scheme. After a state change, the publisher sends a burst of messages with initially short intervals that grow exponentially up to a maximum heartbeat interval. The **time allowed to live** field tells subscribers how long the last message remains valid. A subscriber declares a loss of communication if no message arrives within its time allowed to live. The transfer time for a fast protection message is specified by IEC 61850-5 as 3 ms or less for the highest performance class (trip class P2/P3) as measured from the publisher's application to the subscriber's application, including stack processing [consult IEC 61850-5 for the precise definition].

#### Safety Protocol Response Time

Functional safety protocols that use the black channel principle (CIP Safety, PROFIsafe) define a **safety function response time (SFRT)** that adds the delays of every element, including the **safety watchdog** (the maximum time the safety consumer waits for a valid safety frame).

A conservative form of the safety response time for a sensor-to-actuator function is:

$$SFRT = t_{sensor} + t_{in,safe} + WD_{in} + t_{logic} + WD_{out} + t_{out,safe} + t_{actuator}$$

where $WD_{in}$ and $WD_{out}$ are the safety watchdog times of the input and output connections (these include the network delay and fault-detection margin), and $t_{logic}$ is the safety controller cycle time. The result must be less than the process safety time with margin. The exact SFRT formulas, including the constant terms, are defined by each vendor's safety manual and certified calculation tools, and the certified formula must be used for compliance [vendor- and certification-specific; do not substitute the simplified expression for a compliant calculation].

**Example**

A safety light curtain stops a press. The process safety time is 120 ms. Light curtain response time is 15 ms, input safety watchdog 30 ms, safety logic cycle 10 ms, output watchdog 30 ms, safety output module response 5 ms, and contactor and brake stop time 40 ms:

$$SFRT = 15 + 30 + 10 + 30 + 5 + 40 = 130 \;\text{ms}$$

This exceeds the 120 ms limit. Reducing both watchdog times to 20 ms gives 110 ms, which meets the requirement, although a margin is required by the risk assessment. Note that watchdog times must remain above the network's worst-case delay and jitter so that nuisance trips do not occur.

---

### Jitter, Synchronization, and Time-Aware Networking

Jitter is the variation in packet delay or transmission interval. In a cyclic system, producer-side jitter (the producer's transmit timing relative to its own cycle), network jitter (variable queueing), and consumer-side jitter (variable processing time) all accumulate.

$$J_{total} \approx J_{producer} + J_{net} + J_{consumer}$$

(linear worst-case bound; statistical combination can be tighter).

The network jitter is bounded by the variation in queueing delay, so:

$$J_{net} \leq \sum_{j=1}^{n} t_{q,j,max} - \sum_{j=1}^{n} t_{q,j,min}$$

Where minimum queueing is zero, $J_{net}$ equals the sum of the maximum queueing delays.

#### Time Synchronization

Synchronized actions (coordinated motion, time-stamped events, sequence-of-events recording) require a shared clock.

| Method | Typical accuracy | Notes |
| --- | --- | --- |
| NTP | Milliseconds | Suitable for logging and non-critical timestamps. |
| PTP (IEEE 1588-2008, default profile) | Sub-microsecond to microseconds with hardware timestamping | Requires PTP-aware switches (boundary or transparent clocks) for best results. |
| gPTP (IEEE 802.1AS), used by TSN | Sub-microsecond | Layer 2 profile with a time-aware system model. |
| Power profile (IEEE C37.238 / IEC 61850-9-3) | Around 1 µs | Used in substations. |
| PROFINET IRT / EtherCAT distributed clocks | Sub-microsecond | Built into the protocol. |

Accuracy depends on hardware timestamping support, network asymmetry, and the number of hops. Each non-PTP-aware switch in the path adds variable residence time that degrades accuracy.

#### Time-Sensitive Networking Tools

| Standard | Mechanism | Effect on latency budget |
| --- | --- | --- |
| IEEE 802.1Qbv | Time-aware shaper with gate control lists | Reserves transmission windows, so scheduled traffic sees zero interference from other traffic. |
| IEEE 802.1Qbu / 802.3br | Frame preemption | Removes most of the one-max-frame blocking term (reduces it to roughly the preemption fragment size). |
| IEEE 802.1Qav | Credit-based shaper | Bounds latency for audio/video-style streams. |
| IEEE 802.1CB | Frame replication and elimination | Zero-loss redundancy across disjoint paths. |
| IEEE 802.1Qci | Per-stream filtering and policing | Protects against misbehaving talkers. |
| IEEE 802.1AS | Time synchronization | Common time base for scheduling. |

The latency of a scheduled stream through a TSN network with gate scheduling is deterministic and bounded by the schedule, giving:

$$t_{e2e,TSN} = \sum_{hops} \left( t_{ser} + t_{fwd} + t_{wait,gate} \right)$$

where $t_{wait,gate}$ is the time the frame waits for its gate to open, determined by the schedule rather than by competing traffic.

---

### Redundancy Impact on Latency Budgets

Redundancy protocols add delay during recovery, and the recovery time must fit within the connection timeout or watchdog, or the control connection will fault.

| Mechanism | Typical recovery behavior | Budget implication |
| --- | --- | --- |
| RSTP (IEEE 802.1w) | Milliseconds to seconds depending on topology and failure type [varies by implementation] | Often longer than a short connection timeout, so verify. |
| MRP (IEC 62439-2) | Ring recovery in the range of 10 to 200 ms depending on the configured profile and ring size (for example 10, 30, 200, or 500 ms profiles) | Must be less than the watchdog time of the connected devices. |
| DLR (EtherNet/IP) | Ring recovery in the low milliseconds range for typical sizes [vendor-specific] | Usually within a few RPIs. |
| PRP (IEC 62439-3) | Zero recovery time, with duplicate frames discarded at the receiver | Latency is that of the slower of two paths for the first-arrival frame, so effectively the faster path. |
| HSR (IEC 62439-3) | Zero recovery time, with frames circulating both directions | Adds per-node forwarding delay around the ring. |
| First-hop redundancy (HSRP, VRRP) | Seconds with default timers, sub-second with tuned timers | Verify against cross-VLAN connection timeouts. |

**Design rule:** require

$$t_{recovery,max} < t_{timeout} - T_u$$

so that at least one valid update arrives before the connection timeout expires after the redundancy event [conservative; exact margin depends on the protocol].

**Example**

An EtherNet/IP connection has RPI = 20 ms and timeout multiplier $\times 4$, so the timeout is 80 ms. Applying the rule, the maximum tolerable recovery time is less than $80 - 20 = 60$ ms. An RSTP ring with a 500 ms typical recovery would drop the connection. A DLR ring with a few ms recovery, or a MRP ring configured with a 30 ms profile, would be compatible.

---

### Latency Budget Methodology

```mermaid
flowchart TD
    A[Define functional timing requirement from process or machine] --> B[Identify all stages in the signal path]
    B --> C[Select update rates and task periods]
    C --> D[Collect device, controller, and network timing data]
    D --> E[Compute worst-case latency per stage]
    E --> F[Sum to end-to-end worst-case response time]
    F --> G{Within requirement with margin?}
    G -- No --> H[Reduce cycle times, shorten network path, apply QoS or TSN, change architecture]
    H --> C
    G -- Yes --> I[Check timeouts, watchdogs, and redundancy recovery]
    I --> J[Check packet rate, connection count, and bandwidth limits]
    J --> K[Document budget and assumptions]
    K --> L[Measure in FAT and SAT]
    L --> M[Compare measured vs calculated and update model]
```

Procedure:

1. **Define the requirement.** State the functional deadline in measurable form: for example, "output X shall react within 50 ms of input Y," "position loop closes at 1 kHz," or "safety stop within 120 ms of demand."
2. **Decompose the path.** Draw the signal path from the physical input to the physical output and list every stage and every asynchronous boundary.
3. **Gather timing data.** Collect device data sheet values (input filter times, module update times, output response), controller task periods and scan times, network topology with hop counts and link speeds, and protocol parameters.
4. **Compute worst-case contributions** using the formulas above and conservative assumptions.
5. **Sum and compare** with the requirement. Allocate a reserve (typically 20 to 30 percent as a planning heuristic [design practice, not a standard requirement]) for unmodeled effects.
6. **Apply timeout and watchdog rules.** Confirm that each connection timeout exceeds the maximum credible disturbance, including redundancy recovery, and remains short enough to meet fault-detection requirements.
7. **Check capacity.** Confirm packet rate, connection counts, and bandwidth with the update rates selected.
8. **Iterate** by adjusting update rates, task periods, topology, and QoS until the budget closes.
9. **Document** the budget in a table with each stage, its source, its worst-case value, and the assumption behind it.
10. **Verify by measurement.**

---

### Worked Example: Conveyor Diverter Timing

A diverter gate on a sorting conveyor must actuate within a defined window after a barcode scanner reports a destination. The conveyor moves at 2 m/s. The scanner is 0.6 m upstream of the diverter, and the diverter needs 80 ms to move to its target position. The product must not be misdirected by more than 20 mm.

**Step 1: Derive the timing requirement.**

- Time for the product to travel 0.6 m: $0.6 / 2 = 0.300\;\text{s} = 300\;\text{ms}$.
- The diverter must be in position before the product arrives, so the available time for sensing, communication, and decision, after allowing for the 80 ms gate travel, is $300 - 80 = 220$ ms.
- Positional tolerance of 20 mm corresponds to a time tolerance (jitter budget) of $0.020 / 2 = 10$ ms in the gate timing, which constrains the variation of the response time, not only its maximum.

**Step 2: Decompose the path.**

| Stage | Worst-case value |
| --- | --- |
| Barcode scanner decode and output | 25 ms |
| Scanner network update (EtherNet/IP, RPI 10 ms) | 10 ms |
| Network transit (4 hops at 100 Mbit/s, queueing allowance) | 1.0 ms |
| Controller task period (10 ms periodic task, input read at start, write at end) | 20 ms (up to 2 task periods) |
| Output connection update (RPI 10 ms) | 10 ms |
| Network transit | 1.0 ms |
| Output module update | 2 ms |
| **Subtotal (sensing to command applied)** | **69 ms** |
| Gate mechanical travel | 80 ms |
| **Total** | **149 ms** |

**Step 3: Compare with the requirement.** Total of 149 ms against 300 ms available: the margin is 151 ms, which is 50 percent of the available time, so the maximum latency requirement is met with substantial reserve.

**Step 4: Check the jitter requirement.** The variation between best and worst case of the controllable portion is roughly the worst-case figure minus the best-case figure. Best case (all sampling terms at zero) is about $25 + 1.0 + 1.0 + 2 \approx 29$ ms of fixed delay plus minimal sampling. The spread is approximately $69 - 29 = 40$ ms. This exceeds the 10 ms position tolerance, so the diverter timing cannot rely on a free-running command alone.

**Step 5: Resolve.** Compensate with an encoder-based or photoeye-based tracking scheme in which the controller timestamps the barcode read against a conveyor position counter and fires the gate based on **position**, not on elapsed time since the read. This removes the latency jitter from the position error. The residual error then depends on the output module's timed output precision and the gate's mechanical repeatability. Alternatively, use a scheduled output module (timestamped outputs) or a tighter loop (RPI 2 ms, task 2 ms) to reduce the spread:

- Reduced sampling terms: $2 + 4 + 2 + 2 = 10$ ms of sampling plus 29 ms fixed, so worst case is about 39 ms and the spread is about 10 ms, borderline against the 10 ms tolerance.

**Conclusion of the example:** the requirement was met on **maximum** latency but not on **jitter**, and the correct design response was to change the control strategy (position-based triggering) instead of only reducing cycle times.

---

### Worked Example: Network Hop Budget for a Motion Cell

A motion controller communicates with 12 servo drives in a line topology at 100 Mbit/s with an update time of 2 ms. Each drive has a built-in two-port switch with a forwarding latency of about 3 µs for a frame, and frame size is 110 bytes on the wire ($W = 110$).

- Serialization per hop: $\dfrac{110 \times 8}{100 \times 10^6} = 8.8\;\mu\text{s}$.
- Store-and-forward per hop: serialization plus forwarding $\approx 8.8 + 3 = 11.8\;\mu\text{s}$.
- Frame to the 12th drive crosses 12 links and 11 intermediate drive switches. Latency to the last drive: $12 \times 8.8 + 11 \times 3 \approx 105.6 + 33 = 138.6\;\mu\text{s}$ (one-way).
- Plus cable propagation, negligible for short runs (about 0.5 µs for 100 m).
- If non-real-time traffic is present with 1538-byte frames, worst-case blocking per hop could reach $123\;\mu\text{s}$, giving $11 \times 123 = 1353\;\mu\text{s}$ of added worst-case delay if no prioritization or preemption is used.

The one-way latency to the last drive is under 0.15 ms in a quiet network and could approach 1.5 ms when exposed to maximum-size bulk frames. For a 2 ms update with a requirement that data arrive within the same cycle, the unprotected case leaves too little margin. Solutions include segregating the motion line from bulk traffic entirely (a dedicated VLAN is not sufficient, since VLANs share the same physical queues), enabling prioritization with preemption or time-aware scheduling, or using a protocol designed for the purpose such as PROFINET IRT or EtherCAT, which reserve bandwidth or process frames on the fly.

---

### Measurement and Validation

| Method | What it measures | Notes |
| --- | --- | --- |
| Hardware-timestamped packet capture (network TAP) | Per-hop and end-to-end packet delay, inter-arrival jitter | Gold standard for network latency. Requires synchronized capture timestamps for multi-point measurements. |
| Controller diagnostics | Connection status, packet loss, late/ missed packets, actual packet interval, task execution times, scan time min/max | Direct view of cyclic health and scan statistics. |
| Loopback or toggle test | Physical input change to physical output change with an oscilloscope or logic analyzer | Measures true end-to-end response including all device internals. Run enough cycles to capture the distribution and maximum. |
| PTP-timestamped events | Event timing across devices | Accuracy limited by synchronization quality. |
| Switch counters and queue statistics | Drops, queue occupancy, per-queue rates | Detects congestion that explains jitter. |
| Protocol analyzers for PROFINET, EtherNet/IP, EtherCAT | Cycle time, jitter, frame loss, and protocol-specific timing | Verify actual update intervals against configuration. |
| Stress testing | Behavior under load, redundancy events, and bulk transfers | Run with background traffic at expected peaks and during failover. |

Measurement practices:

- Report **minimum, average, maximum, and standard deviation** of latency and inter-arrival time, with a histogram when possible. Maximum values determine compliance.
- Test during realistic **peak conditions**: simultaneous recipe downloads, backups, alarm floods, and engineering sessions.
- Execute **failure injection**: break rings, fail uplinks, and trigger controller switchover while recording connection state.
- Compare the measured **actual packet interval** with the configured RPI or update time. A device that publishes slower than configured is a design fault.
- Keep captures long enough to see rare events, since the worst case may occur once per hour or per shift.

---

### Common Pitfalls

- Using average latency to claim compliance when the requirement is a deadline.
- Forgetting sampling delay at each asynchronous boundary (input module, connection update, controller task, output connection, output module).
- Setting RPI much faster than the controller task period and consuming network and CPU resources without improving response.
- Setting RPI much slower than the task period and introducing avoidable stale data.
- Ignoring the timeout multiplier or watchdog factor, which sets how quickly faults are detected and how much network disturbance is tolerated.
- Selecting RSTP or other slow-recovery redundancy for connections with short timeouts.
- Assuming a dedicated VLAN guarantees latency isolation when queues and links are physically shared.
- Ignoring maximum-size-frame blocking on 100 Mbit/s links in long daisy chains.
- Treating a mirror port capture as precise timing evidence, since SPAN ports can reorder, drop, or delay frames.
- Not checking controller packet rate, connection limits, or CPU load after raising update rates.
- Applying the simplified safety response formula in place of the vendor's certified calculation.
- Meeting a maximum-latency requirement while ignoring a **jitter** requirement driven by position or timing accuracy.
- Failing to include actuator or process dynamics in the budget (valve stroke time, drive acceleration, thermal lag).
- Not re-verifying timing after firmware updates, topology changes, or added devices.

---

### Calculation Checklist

1. Write the functional timing requirement in measurable terms (deadline, jitter tolerance, process safety time).
2. List every stage and every asynchronous sampling boundary in the signal path.
3. Select update rates from process dynamics and task period (RPI about one half to one quarter of the task period, as a starting point).
4. Compute worst-case network delay from hop count, link speeds, frame sizes, and blocking by lower-priority frames.
5. Sum the worst-case stage contributions and compare with the requirement, including a reserve margin.
6. Evaluate jitter separately from maximum latency.
7. Verify timeout multipliers and watchdog factors against both disturbance tolerance and fault-detection needs.
8. Check redundancy recovery times against connection timeouts and watchdogs.
9. Check packet rate, connection count, CPU load, and bandwidth against device and network limits.
10. Calculate safety response time with the vendor's certified method and compare with the process safety time.
11. Define QoS, preemption, or TSN scheduling where the shared-queue worst case exceeds the budget.
12. Validate with hardware-timestamped captures, controller diagnostics, and input-to-output tests under peak load and failure conditions, then document the results.

---

**Conclusion**

A defensible latency budget starts from the functional deadline, decomposes the signal path into every device, scan, and network stage, and sums worst-case values rather than averages. Update rates are derived from process dynamics and constrained by device, controller, and network capacity, while timeouts, watchdogs, and redundancy recovery times determine whether transient disturbances cause a fault. Because asynchronous sampling, shared queues, and large blocking frames can dominate the worst case, designers must evaluate both maximum latency and jitter, apply prioritization or time-aware scheduling where needed, and confirm the budget with timestamped measurements under peak load and failure injection.

**Related Topics**

- Bandwidth and Traffic Load Estimation
- Quality of Service for Industrial Ethernet
- Time-Sensitive Networking (IEEE 802.1Qbv, 802.1Qbu, 802.1AS, 802.1CB)
- EtherNet/IP RPI, Timeout Multiplier, and Connection Configuration
- PROFINET Send Clock, Reduction Ratio, and IRT Scheduling
- EtherCAT Distributed Clocks and Cycle Time Design
- Precision Time Protocol (IEEE 1588) Deployment
- Ring Redundancy: MRP, DLR, RSTP, PRP, and HSR
- Functional Safety Response Time Calculation (CIP Safety, PROFIsafe)
- IEC 61850 GOOSE Performance Classes
- OPC UA Subscription and PubSub Timing
- Controller Task Scheduling and Scan Time Analysis
- Jitter Measurement and Hardware-Timestamped Packet Capture
- Switch Architecture: Cut-Through vs Store-and-Forward