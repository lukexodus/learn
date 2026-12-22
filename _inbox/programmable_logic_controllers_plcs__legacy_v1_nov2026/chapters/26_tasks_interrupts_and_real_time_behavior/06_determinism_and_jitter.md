## Determinism and Jitter


### Overview

**Determinism** is the property of a control system whose timing behavior is predictable: given the same inputs and conditions, a function completes within a known, bounded time, and it does so repeatably. In a PLC, determinism is not the same as speed. A slow system can be deterministic (a 100 ms loop that always starts within 100 ms ± 50 µs), and a fast system can be non-deterministic (a 1 ms average response with occasional 40 ms excursions).

**Jitter** is the deviation of a timing event from its ideal or nominal time. It is the quantitative measure of non-determinism. Jitter appears in task start times, task periods, I/O update instants, fieldbus cycles, sensor-to-actuator delays, and timestamps.

Real-time PLC behavior is judged by the **worst case**, not the average. A control loop that meets its timing on average but occasionally misses a deadline can still produce a defective part, a missed reject, an unstable loop, or a collision. Determinism analysis therefore asks: what is the largest delay, the largest variation, and what causes them?

This topic covers definitions and classification of real-time behavior, sources of jitter and their position in the signal path, jitter metrics and statistics, the effect of jitter on control performance, deterministic design techniques, measurement methods (internal and external), analysis of end-to-end latency, fieldbus and multi-core considerations, platform mappings, and a design and commissioning procedure. Specific numeric values (scan times, jitter figures, timer resolution) vary by vendor, CPU family, firmware, configuration, and load. Verify them in the documentation and by measurement on the target hardware.

**Key Points**

- **Determinism means bounded and repeatable timing**, not high speed. The criterion is the worst-case latency and the worst-case variation.
- **Jitter** is deviation from the ideal timing. Distinguish **start jitter** (release to first instruction), **period jitter** (variation of the interval between starts), and **cumulative (long-term) jitter or drift**.
- The **average is not a safety margin.** Specify and measure maxima, high percentiles (P99, P99.9), and peak-to-peak values.
- Main sources of jitter: **higher-priority preemption**, **non-preemptible sections**, **timer resolution and quantization**, **I/O update and bus synchronization**, **communication and background load**, **cache, memory, and multi-core contention**, and **program path variation**.
- **Scan-based timing is inherently variable.** Move time-critical logic to periodic, event, or synchronized tasks with controlled priority.
- **Fixed latency can be compensated. Jitter cannot.** Design to make latency constant, then compensate the constant part.
- **Jitter degrades control quality**: it acts as a noise source on the sampling instant and as a timing error on position-based actions: $\Delta x = v\,\Delta t$.
- **Isochronous (bus-synchronized) operation** aligns input sampling, computation, and output update to a common time base to reduce jitter across the signal path.
- **Hard vs soft real time** is defined by the consequence of a missed deadline, not by the speed of the system.
- Verification requires **worst-case load testing** and, ideally, **external measurement** with an oscilloscope or logic analyzer.

---

### Real-Time Classification

| Class | Consequence of a Missed Deadline | Typical PLC Example |
| --- | --- | --- |
| Hard real time | Failure of the function or a hazard; the result is useless or harmful | Safety shutdown timing, high-speed registration reject, coordinated motion interpolation |
| Firm real time | A late result is discarded, but the system tolerates occasional misses | Sampled measurement where an occasional dropped sample is acceptable |
| Soft real time | A late result is still useful, but quality degrades | HMI update, logging, non-critical sequencing |

Determinism requirements are set per function. A single controller commonly hosts all three classes, separated by task priority and trigger type.

#### Determinism vs Speed vs Latency

| Property | Meaning | Example |
| --- | --- | --- |
| Latency | Time from stimulus to response | Sensor edge to output edge |
| Throughput | Work per unit time | Parts per minute |
| Determinism | Predictability and bound on latency | Latency always between 95 µs and 150 µs |
| Jitter | Variation of latency or period | 55 µs peak-to-peak |

A system is **deterministic to the degree that its jitter is small relative to what the function can tolerate**. The requirement is stated as a bound: for example, "the sample interval shall be within ±2 percent of nominal" or "reject output shall occur within 1 ms ± 100 µs of the sensor event".

---

### Jitter Definitions and Metrics

#### Types of Jitter

| Type | Definition | Formula |
| --- | --- | --- |
| Start (release) jitter | Delay between the ideal release instant and the first instruction | $J_{start,k} = t_{start,k} - (t_0 + kT)$ |
| Period jitter | Deviation of the measured interval from the nominal period | $J_{per,k} = (t_{start,k+1} - t_{start,k}) - T$ |
| Cycle-to-cycle jitter | Difference between consecutive period deviations | $J_{cc,k} = J_{per,k+1} - J_{per,k}$ |
| Response (output) jitter | Variation of the time from a stimulus to the actuator response | $J_{resp} = t_{resp,max} - t_{resp,min}$ |
| Long-term jitter and drift | Slow accumulated deviation of a clock relative to true time | $\Delta t_{drift} = \varepsilon \cdot 10^{-6} \cdot t$ (clock error $\varepsilon$ in ppm) |

Note that start jitter and period jitter are different quantities. A release grid that is fixed by a hardware timer can have start jitter at every release and still have zero accumulated drift, because a late start at release $k$ does not move release $k+1$.

#### Statistical Metrics

Given $N$ measured intervals $x_1 \dots x_N$:

| Metric | Formula or Meaning |
| --- | --- |
| Mean | $\bar{x} = \frac{1}{N}\sum x_i$ |
| Sample standard deviation | $s = \sqrt{\frac{1}{N-1}\sum (x_i - \bar{x})^2}$ |
| Minimum, maximum | Observed extremes |
| Peak-to-peak jitter | $J_{pp} = x_{max} - x_{min}$ |
| RMS jitter | $J_{rms} = \sqrt{\frac{1}{N}\sum (x_i - T)^2}$ (deviation from nominal $T$) |
| Percentile (P95, P99, P99.9) | Value below which the given fraction of samples fall |
| Histogram | Distribution of intervals, revealing multimodal behavior |

Report **maximum and high percentiles** in addition to mean and standard deviation. Peak-to-peak jitter grows with the number of samples observed, because rare events appear only in long records, so state the observation duration with every figure.

#### Sample Size and Tail Behavior

[Inference] A few dozen samples are usually insufficient to characterize tails. Observation windows covering many thousands of cycles, multiple shifts, communication bursts, and all product variants are commonly used before trusting a P99.9 or a maximum, and even then a rare event can remain unseen. A measured maximum is a lower bound on the true worst case unless the system can be analyzed to prove an upper bound.

#### Online Statistics (Welford)

$$\bar{x}_n = \bar{x}_{n-1} + \frac{x_n - \bar{x}_{n-1}}{n} \qquad M_{2,n} = M_{2,n-1} + (x_n - \bar{x}_{n-1})(x_n - \bar{x}_n) \qquad s^2 = \frac{M_{2,n}}{n-1}$$

This single-pass method avoids storing every sample and is numerically stable.

---

### Sources of Jitter

#### Position in the Signal Path

```mermaid
flowchart LR
    A["Sensor and input circuit<br/>filter, bounce"] --> B["Input module<br/>sampling, conversion"]
    B --> C["Bus or backplane<br/>cycle, arbitration"]
    C --> D["CPU input image<br/>update instant"]
    D --> E["Task release<br/>timer, event, scan"]
    E --> F["Task execution<br/>preemption, program path"]
    F --> G["Output image write"]
    G --> H["Bus or backplane<br/>cycle"]
    H --> I["Output module<br/>update, switching delay"]
    I --> J["Actuator<br/>valve, drive response"]
```

Every stage contributes a fixed delay plus a variable delay (jitter). The end-to-end jitter is the combination of the variable parts of all stages:

$$J_{e2e,max} \le \sum_{s} J_{s,max}$$

The sum is a conservative bound. If the stage variations are independent random variables, the typical (not guaranteed) combined jitter is closer to the root-sum-square:

$$J_{e2e,typ} \approx \sqrt{\sum_s J_s^2}$$

Use the arithmetic sum for guaranteed worst-case budgeting and the root-sum-square only for estimating typical behavior.

#### Source Catalogue

| Source | Mechanism | Jitter Effect | Mitigation |
| --- | --- | --- | --- |
| Higher-priority preemption | A higher-priority task or interrupt delays the start or execution | Interference term $I$ in the response time | Keep high-priority work short, assign priorities by rate-monotonic order, run response-time analysis |
| Non-preemptible sections | Interrupt-disable pairs, atomic operations, system calls, coarse preemption granularity | Blocking term $B$ | Shorten protected sections, avoid long system calls in high-priority code |
| Timer resolution and quantization | The time base advances in discrete ticks | Start times round to the tick | Choose intervals that are integer multiples of the tick and the bus period |
| Scan-based execution | Scan time varies with program path and load | Variable sample interval | Use periodic or synchronized tasks for time-dependent logic |
| I/O update asynchrony | Input and output images update at instants unrelated to task start | Variable data age (up to one update period) | Align the task period to the bus cycle, bind the task to the bus, or use peripheral access |
| Fieldbus cycle and arbitration | Frame scheduling, shared medium, switch queuing | Variable delivery delay | Use real-time (scheduled) protocol variants, segment the network, prioritize traffic |
| Communication and background load | System services share the CPU | Variable preemption or cache effects | Reserve CPU share, move heavy communication to low priority, limit message rates |
| Program path variation | Different branches execute in different cycles | Variable execution time $C$ | Bound loops, avoid unbounded data processing, measure worst-case paths |
| Cache, memory, and bus contention | Cache misses, shared memory, DMA | Variable execution time | Use deterministic memory regions where available, isolate cores |
| Multi-core scheduling and migration | Tasks move or contend between cores | Variable start and cross-core latency | Pin real-time tasks to dedicated cores, limit cross-core exchange |
| Operating-system effects (soft PLC on general-purpose OS) | OS scheduling, interrupts, drivers, power management | Large, irregular excursions | Use a real-time kernel or hypervisor partition, disable power-saving features, isolate cores |
| Clock drift and synchronization steps | Oscillator error, time corrections | Slow drift or discrete jumps | Use a synchronized time source and slew (gradually adjust) corrections instead of stepping |
| Input filter and mechanical bounce | Filter delay and contact behavior | Event timing variation | Select appropriate filter, use clean electronic sensors for timing-critical edges |
| Actuator response | Valve opening time, drive inertia | Physical delay variation | Account in design, use feedback for position-critical actions |

#### Contribution of Preemption: Bound

For a periodic task $i$, the worst-case start latency caused by higher-priority work and blocking is bounded by the response-time recurrence applied to the interval before the first instruction:

$$L_i = B_i + \sum_{j \in hp(i)} \left\lceil \frac{L_i}{T_j} \right\rceil C_j$$

The solution (smallest fixed point, starting from $L_i^{(0)} = B_i$) is the worst-case time from release until no higher-priority work remains pending. This is the analytical upper bound on start jitter, assuming independent tasks, a single core, and accurate WCET values.

**Example**

Task A (period 2 ms, $C = 0.30$ ms) and task B (period 10 ms, $C = 1.5$ ms) are higher priority than task C. The blocking for task C is $B = 0.1$ ms.

- $L^{(0)} = 0.1$
- $L^{(1)} = 0.1 + \lceil 0.1/2 \rceil(0.30) + \lceil 0.1/10 \rceil(1.5) = 0.1 + 0.30 + 1.5 = 1.9$
- $L^{(2)} = 0.1 + \lceil 1.9/2 \rceil(0.30) + \lceil 1.9/10 \rceil(1.5) = 1.9$. Converged.

Task C's start can be delayed by up to 1.9 ms relative to its release. The best case (nothing pending) is close to zero, so the start jitter is bounded by about 1.9 ms. Lowering the work of tasks A and B, or raising task C's priority (if its deadline requires), reduces this bound.

---

### Jitter Timeline Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 290" width="780" height="290" role="img">
<title>Start Jitter and Period Jitter (svg_diagram)</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Start Jitter and Period Jitter (svg_diagram)</text>
<text x="10" y="70" font-family="sans-serif" font-size="12" fill="currentColor">Ideal release</text>
<text x="10" y="130" font-family="sans-serif" font-size="12" fill="currentColor">Actual start</text>
<line x1="140" y1="55" x2="140" y2="85" stroke="#555" stroke-width="2" />
<line x1="340" y1="55" x2="340" y2="85" stroke="#555" stroke-width="2" />
<line x1="540" y1="55" x2="540" y2="85" stroke="#555" stroke-width="2" />
<line x1="740" y1="55" x2="740" y2="85" stroke="#555" stroke-width="2" />
<text x="140" y="50" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">k</text>
<text x="340" y="50" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">k+1</text>
<text x="540" y="50" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">k+2</text>
<text x="740" y="50" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">k+3</text>
<rect x="150" y="115" width="40" height="28" fill="#9ecbff" stroke="#555" />
<rect x="375" y="115" width="40" height="28" fill="#9ecbff" stroke="#555" />
<rect x="545" y="115" width="40" height="28" fill="#9ecbff" stroke="#555" />
<rect x="760" y="115" width="10" height="28" fill="#9ecbff" stroke="#555" />
<line x1="140" y1="100" x2="150" y2="100" stroke="#d9534f" stroke-width="2" />
<line x1="340" y1="100" x2="375" y2="100" stroke="#d9534f" stroke-width="2" />
<line x1="540" y1="100" x2="545" y2="100" stroke="#d9534f" stroke-width="2" />
<text x="145" y="96" font-family="sans-serif" font-size="9" text-anchor="middle" fill="#d9534f">small</text>
<text x="357" y="96" font-family="sans-serif" font-size="9" text-anchor="middle" fill="#d9534f">large</text>
<text x="542" y="96" font-family="sans-serif" font-size="9" text-anchor="middle" fill="#d9534f">small</text>
<line x1="150" y1="165" x2="375" y2="165" stroke="currentColor" />
<line x1="150" y1="160" x2="150" y2="170" stroke="currentColor" />
<line x1="375" y1="160" x2="375" y2="170" stroke="currentColor" />
<text x="262" y="182" font-family="sans-serif" font-size="11" text-anchor="middle" fill="currentColor">interval k to k+1 is longer than T</text>
<line x1="375" y1="195" x2="545" y2="195" stroke="currentColor" />
<line x1="375" y1="190" x2="375" y2="200" stroke="currentColor" />
<line x1="545" y1="190" x2="545" y2="200" stroke="currentColor" />
<text x="460" y="212" font-family="sans-serif" font-size="11" text-anchor="middle" fill="currentColor">interval k+1 to k+2 is shorter than T</text>
<text x="20" y="245" font-family="sans-serif" font-size="11" fill="currentColor">The release grid is fixed by the timer. A late start (large start jitter) makes one interval long and the next short,</text>
<text x="20" y="262" font-family="sans-serif" font-size="11" fill="currentColor">but the error does not accumulate: the average interval stays equal to T.</text>
<text x="20" y="279" font-family="sans-serif" font-size="11" fill="currentColor">Widths are illustrative and not to scale for any specific hardware.</text>
</svg>

---

### Effect of Jitter on Control and Machine Behavior

#### Position-Based Actions

When an action is triggered at a time $t$ and the process moves at speed $v$, a timing error converts into a position error:

$$\Delta x = v \cdot \Delta t$$

**Example**

A conveyor at $v = 1.5$ m/s with an end-to-end reject latency jitter of $\Delta t = 150\ \mu\text{s}$ peak-to-peak yields a position uncertainty of $1.5 \times 150\times10^{-6} = 0.225$ mm. If the reject window is 5 mm, the jitter is acceptable. At $v = 6$ m/s the same jitter gives 0.9 mm.

#### Sampling-Time Jitter in Control Loops

A discrete controller assumes a constant sample interval $T_s$. If the actual interval is $T_s(1+\delta)$, the integral action is scaled by $(1+\delta)$ and the derivative action by roughly $1/(1+\delta)$. Random $\delta$ acts as multiplicative noise on these terms.

For a sinusoidal signal of amplitude $A$ and frequency $f$, a sampling-instant error $\Delta t$ produces a worst-case amplitude error of:

$$e_{max} \approx 2\pi f A\,\Delta t$$

**Example**

A 50 Hz component of amplitude 100 units sampled with a 100 µs timing error: $e_{max} \approx 2\pi \times 50 \times 100 \times 100\times10^{-6} = 3.14$ units, about 3.1 percent of amplitude. For a 500 Hz component the error is ten times larger.

#### Effective Resolution Limit

Sampling-time jitter limits the achievable signal-to-noise ratio of a sampled signal. For a full-scale sinusoid of frequency $f$ with RMS timing jitter $t_j$:

$$SNR_{jitter} \approx -20\log_{10}\left(2\pi f\,t_j\right)\ \text{dB}$$

**Example**

For $f = 1$ kHz and $t_j = 10\ \mu\text{s}$: $2\pi \times 1000 \times 10\times10^{-6} = 0.0628$, so $SNR \approx 24.0$ dB. This is far below the resolution of a typical 16-bit converter, so the timing jitter, not the converter, limits the measurement quality of fast signals when software timing is used. Hardware-timed sampling (converter triggered by a hardware clock) removes this limit.

#### Coordinated Motion

In multi-axis motion, setpoints are generated each interpolation cycle and distributed to drives. Jitter in the interpolation cycle appears as velocity ripple and contour error. The relative timing between axes matters more than the absolute timing, which is why motion systems use a **shared synchronized time base** and drive-side interpolation.

#### Communication Timeouts

Jitter in message arrival can exceed a consumer's timeout if the timeout is set too tight. Set watchdog and timeout values from measured worst-case arrival intervals plus margin, and treat a timeout as a fault with a defined safe state.

---

### Techniques for Improving Determinism

| Technique | How It Helps | Cost or Limit |
| --- | --- | --- |
| Move time-critical logic out of the main scan into periodic or event tasks | Fixed sample grid, scan-independent timing | Needs task configuration and data-exchange design |
| Rate-monotonic priority assignment | Minimizes worst-case response for periodic tasks | Exceptions for criticality need explicit analysis |
| Keep high-priority routines short and bounded | Reduces interference for all lower tasks | Heavy work must be deferred |
| Capture and defer | Fast capture, bounded handler, processing at lower priority | Requires queue or buffer design |
| Harmonic periods | Simplifies analysis and raises achievable utilization | Constrains interval choices |
| Phase offsets for periodic tasks | Avoids simultaneous releases (critical instant) | Platform support varies |
| Shorten non-preemptible sections | Reduces blocking $B$ | Limits use of atomic protection |
| Align task period to the bus cycle | Eliminates beat effects and variable data age | Constrains intervals |
| Bind tasks to the fieldbus cycle (isochronous mode) | Fixed relationship among input read, compute, output write | Needs a capable bus and CPU |
| Hardware-latched timestamps and counter captures | Accuracy independent of software latency | Requires module support |
| Hardware-timed outputs (time-triggered outputs, PWM, compare outputs) | Output edge independent of software jitter | Requires module support |
| Dedicated CPU core for real-time tasks | Isolates from non-real-time load and cache contention | Requires a multi-core runtime |
| Limit communication and background load | Reduces CPU and bus contention | May reduce data throughput |
| Fixed-length algorithms, bounded loops | Reduces execution-time variance | May require less flexible code |
| Avoid dynamic memory, large string operations, and file access in real-time code | Removes unbounded execution times | Move such work to low priority |
| Reserve CPU headroom | Absorbs rare execution-path spikes | Lower usable utilization |
| Deterministic network design | Bounded queuing delay | Planning and possibly dedicated hardware |

#### Latency Budget Technique

Decompose the end-to-end latency into a **fixed part** and a **variable part**. Compensate the fixed part (for example by triggering early), and reduce the variable part by design.

$$t_{e2e} = \underbrace{t_{fixed}}_{\text{compensable}} + \underbrace{t_{var}}_{\text{jitter}} \qquad J_{e2e} = t_{var,max} - t_{var,min}$$

**Example**

A reject chain has a measured end-to-end latency between 95 µs and 148 µs. The fixed component is about 95 µs, which can be compensated by firing 95 µs early. The residual jitter is 53 µs, corresponding to a position uncertainty of $1.5 \times 53\times10^{-6} = 0.08$ mm at 1.5 m/s.

---

### Determinism in Scan-Based vs Task-Based Execution

| Aspect | Scan-Based (Single Loop) | Periodic Task | Event Task or Interrupt | Synchronized (Isochronous) |
| --- | --- | --- | --- | --- |
| Start timing | Previous scan complete | Timer release | Event occurrence | Bus cycle event |
| Sample interval | Variable | Fixed grid | Aperiodic | Fixed, bus-aligned |
| Dominant jitter source | Program path, load, interrupts | Preemption, blocking | Latency chain, queueing | Bus synchronization quality, CPU load |
| Appropriate for | Sequencing, logic | Control loops, filters | Capture, registration | Coordinated motion, tight I/O timing |
| Data age at start | Up to one scan | Up to one I/O update period | Event-specific | Fixed by design |

---

### Worked Example: End-to-End Latency and Jitter Budget

A packaging line rejects defective products. A photo-eye detects the product, a periodic task evaluates a vision result and sets a reject output, and a valve fires. The requirement: reject position error within ±1.0 mm at a belt speed of $v = 2$ m/s, so the allowed timing uncertainty is:

$$\Delta t_{allowed} = \frac{1.0\ \text{mm}}{2000\ \text{mm/s}} = 500\ \mu\text{s}$$

Because the error is ±1.0 mm, the permitted peak-to-peak latency jitter is $2 \times 500 = 1000\ \mu\text{s}$ if the fixed latency is perfectly compensated.

**Design A: Reject decision in a 10 ms periodic task, outputs through the standard image**

| Stage | Min (µs) | Max (µs) | Variable part (µs) |
| --- | --- | --- | --- |
| Input filter and module | 100 | 120 | 20 |
| Wait for next 10 ms task release | 0 | 10,000 | 10,000 |
| Task start latency (preemption and blocking) | 10 | 600 | 590 |
| Task execution | 200 | 450 | 250 |
| Output image update and bus | 100 | 400 | 300 |
| Valve response | 4,000 | 4,300 | 300 |
| **Total** | **4,410** | **15,870** | **11,460** |

The variable part (about 11.5 ms) corresponds to $2 \times 0.0115 = 23$ mm of position uncertainty at 2 m/s. This fails the requirement by a wide margin. The dominant term is the wait for the next release.

**Design B: Capture the edge in hardware, then fire a time-triggered output**

The photo-eye edge latches the encoder count in hardware. A hardware compare output (or a periodic fast task with a precomputed fire position) triggers the valve at a calculated count. The software timing no longer sits in the path of the output edge.

| Stage | Min (µs) | Max (µs) | Variable part (µs) |
| --- | --- | --- | --- |
| Input filter and module (capture latch) | 20 | 25 | 5 |
| Hardware compare to output edge | 5 | 10 | 5 |
| Output module switching | 20 | 30 | 10 |
| Valve response | 4,000 | 4,300 | 300 |
| **Total** | **4,045** | **4,365** | **320** |

The variable part is 320 µs, giving a position uncertainty of about $2 \times 0.00032 \times 2000 \approx$ 1.3 mm peak-to-peak or ±0.64 mm, which meets the ±1.0 mm requirement. The valve's own response variation is now the dominant term, and it is physical, not controller-related.

**Output**

| Design | Variable latency (µs) | Position uncertainty, peak-to-peak (mm) | Meets ±1.0 mm? |
| --- | --- | --- | --- |
| A (periodic task, standard image) | 11,460 | 45.8 | No |
| B (hardware capture and compare output) | 320 | 1.28 | Yes (±0.64 mm) |

Illustrative numbers only. The conclusion, that removing the software from the time-critical path is more effective than tuning it, holds generally, but real values must be confirmed by external measurement on the target hardware.

---

### Fieldbus and Synchronization Considerations

| Topic | Consideration |
| --- | --- |
| Bus cycle vs task period | Make the task period an integer multiple of the bus update period, so each task start sees fresh, consistently aged data |
| Isochronous mode | The task is bound to the bus cycle, so input sampling, computation, and output update occur at fixed offsets within each cycle. Requires an isochronous-capable bus, devices, and CPU |
| Distributed clocks and time synchronization | A common time base across nodes (for example through precision time protocols) allows timestamps and synchronized output instants. Synchronization accuracy depends on protocol, hardware timestamping, and network topology |
| Switch and network queuing | Shared Ethernet adds variable queuing delay. Scheduled or prioritized real-time traffic, dedicated segments, and bounded topologies limit it |
| Cyclic data timeouts | Set from measured maximum inter-arrival time plus margin, not from the nominal cycle |
| Stale data detection | Include a counter or timestamp in cyclic data so the consumer can detect repeated (stale) values |
| Clock adjustments | Prefer gradual slewing to stepping, because time steps cause discontinuities in timestamps, time-of-day events, and control calculations |

---

### Multi-Core and Operating-System Effects

| Topic | Consideration |
| --- | --- |
| Core isolation | Dedicating a core to real-time tasks removes preemption by non-real-time work, though shared caches and memory buses can still introduce variation |
| Cross-core communication | Adds latency and jitter. Use sparingly, with platform-provided mechanisms, and verify memory ordering |
| Cache effects | The first execution after a long idle period can run longer than steady state (cold cache). Worst-case execution time must include such effects [Inference: the magnitude is hardware dependent] |
| Soft PLC on a general-purpose OS | Scheduling, interrupts, drivers, and power management can cause large, irregular delays. A real-time kernel patch, a real-time hypervisor partition, or a dedicated real-time runtime is typically used for tight timing |
| Power management | Frequency scaling and sleep states vary execution time and wake-up latency. Disable them for real-time cores where the platform allows |
| Virtualization | The hypervisor scheduler adds latency. Real-time guests need dedicated cores and bounded interrupt routing |
| Garbage collection and dynamic allocation | Not used in standard PLC languages, but present in some runtimes and add-ons. Keep them out of the real-time path |

---

### Measurement Methods

#### Internal Measurement

Timestamp-based measurement inside the PLC:

```iecst
FUNCTION_BLOCK FB_JitterMonitor
VAR_INPUT
    tNow       : LTIME;      // free-running time base (platform specific source)
    tNominal   : LTIME;      // configured period
    xReset     : BOOL;
END_VAR
VAR_OUTPUT
    tLast      : LTIME;
    tMin       : LTIME;
    tMax       : LTIME;
    lrMeanNs   : LREAL;      // mean interval in nanoseconds
    lrStdNs    : LREAL;      // sample standard deviation in nanoseconds
    udiN       : UDINT;
    udiLate    : UDINT;      // intervals above nominal + 25 percent
END_VAR
VAR
    tPrev      : LTIME;
    xHavePrev  : BOOL;
    lrM2       : LREAL;
    lrX, lrDelta : LREAL;
END_VAR

IF xReset THEN
    tMin := LTIME#0ns; tMax := LTIME#0ns; lrMeanNs := 0.0; lrStdNs := 0.0;
    lrM2 := 0.0; udiN := 0; udiLate := 0; xHavePrev := FALSE;
    RETURN;
END_IF

IF xHavePrev THEN
    tLast := tNow - tPrev;                       // modular subtraction handles wrap on unsigned bases
    lrX   := LTIME_TO_LREAL(tLast);
    udiN  := udiN + 1;
    IF udiN = 1 THEN
        tMin := tLast; tMax := tLast; lrMeanNs := lrX;
    ELSE
        IF tLast < tMin THEN tMin := tLast; END_IF
        IF tLast > tMax THEN tMax := tLast; END_IF
        lrDelta  := lrX - lrMeanNs;
        lrMeanNs := lrMeanNs + lrDelta / UDINT_TO_LREAL(udiN);
        lrM2     := lrM2 + lrDelta * (lrX - lrMeanNs);   // Welford update
        lrStdNs  := SQRT(lrM2 / UDINT_TO_LREAL(udiN - 1));
    END_IF
    IF tLast > (tNominal + tNominal / 4) THEN
        udiLate := udiLate + 1;
    END_IF
END_IF
tPrev := tNow;
xHavePrev := TRUE;
```

The time-source function, its resolution, and the wrap-around behavior are platform specific. Conversion functions such as `LTIME_TO_LREAL` may not exist under that name on every runtime, so confirm the available conversions. Software timestamps cannot resolve jitter below the timer resolution, and reading the clock itself consumes time.

For percentiles with bounded memory, accumulate a fixed-bin histogram where the bin index is $\lfloor (x - x_{min})/w \rfloor$ for bin width $w$, then find the bin at which the cumulative count reaches the desired fraction of the total.

#### External Measurement

External measurement is the most trustworthy method, because it observes the physical signals and is independent of the PLC's own clock and software.

| Instrument | Use |
| --- | --- |
| Oscilloscope with persistence or histogram mode | Observe an output toggled once per task execution. The spread of the edge (persistence band) shows peak-to-peak jitter directly |
| Logic analyzer | Capture many digital edges, compute interval statistics over long records |
| Signal generator plus oscilloscope | Drive an input edge and measure the delay to the output edge (end-to-end latency and jitter) |
| Network analyzer with hardware timestamping | Measure cyclic frame arrival times and inter-arrival jitter on the fieldbus |

**Toggle method.** At the start of a task, invert a dedicated digital output. The oscilloscope triggers on one edge and shows the variation of the following edges. This measures period jitter of the task start with low overhead, with the caveat that the output update itself has its own latency and jitter, so the measurement shows start jitter plus output-path jitter. Use peripheral output access where the platform provides it to minimize the output-path contribution, and check what the measurement includes.

#### Test Conditions

Measure under **worst-case load**:

1. All communications active (HMI, SCADA, engineering connections, diagnostic traffic).
2. Maximum alarm and logging activity.
3. All product variants and the longest program paths executed.
4. Maximum event rates and burst patterns on interrupt inputs.
5. Background operations (recipe download, file transfer, firmware or web services) in progress.
6. A long observation time covering multiple shifts and thermal conditions.

A measurement taken on an idle controller shows the best case, not the worst case.

**Output**

Illustrative record of a 10 ms periodic task, measured externally over 24 hours with all communications active:

| Metric | Value |
| --- | --- |
| Nominal period | 10.000 ms |
| Observed intervals | 8,640,000 |
| Mean interval | 10.0000 ms |
| Standard deviation | 7.8 µs |
| Minimum interval | 9.962 ms |
| Maximum interval | 10.041 ms |
| Peak-to-peak jitter | 79 µs |
| P99.9 deviation | ±24 µs |
| Intervals beyond ±100 µs | 0 |
| Overrun (time-error) count | 0 |

These values are illustrative. Compare them against the requirement stated for the function, for example "interval within ±1 percent of nominal (±100 µs)", which this record satisfies.

---

### Specifying and Verifying Determinism Requirements

State requirements as measurable bounds, not as adjectives.

| Poor Statement | Measurable Statement |
| --- | --- |
| "The loop must be fast" | "The loop interval is 10 ms with start jitter below 200 µs (peak-to-peak) over 24 hours at full communication load" |
| "The reject must be accurate" | "Reject position error within ±1.0 mm at 2 m/s, so latency jitter below 1 ms peak-to-peak after compensating the fixed delay" |
| "Real-time control" | "No deadline miss, response time $R \le D$ for every task, with margin of at least 30 percent, verified analytically and by measurement" |
| "Synchronized axes" | "Drive setpoint timing difference between axes below 10 µs, using a shared synchronized time base" |

Verification chain:

1. **Analyze**: utilization and response-time analysis with blocking and WCET, giving analytical bounds.
2. **Measure internally**: execution time maxima, interval statistics, overrun counters.
3. **Measure externally**: end-to-end latency and jitter with an oscilloscope or logic analyzer.
4. **Compare** to the requirement, with margin for unobserved rare events.
5. **Monitor in operation**: keep jitter and overrun counters running, and alarm on degradation.

---

### Platform Mapping

| Concept | IEC 61131-3 | Siemens (TIA Portal) | Rockwell Logix | CODESYS-based runtimes |
| --- | --- | --- | --- | --- |
| Fixed sample grid | Task with `INTERVAL` | Cyclic interrupt OB | Periodic task | Cyclic task |
| Low-latency event | Task with `SINGLE` | Hardware interrupt OB | Event task | Event or external event task |
| Bus-synchronized execution | Not defined | Isochronous mode with synchronous cycle interrupt OBs | Motion group and synchronized scheduling (family dependent) | Task bound to a fieldbus cycle or distributed-clock event (runtime dependent) |
| Jitter statistics | Not defined | Cycle time statistics and diagnostics, user timestamps | Task monitor (execution time, interval time, overlap count) | Task monitor (cycle time, jitter min and max) |
| Overrun detection | Not specified | Time-error OB | Overlap counter, fault behavior by configuration | Watchdog time and sensitivity, jitter monitor |
| Priority direction | Lower number is higher priority | Higher number is higher priority on S7-1200 and S7-1500 (verify per family) | 1 (highest) to 15 (lowest) | 0 (highest) to 31 (lowest) |

Capabilities, accuracy, and limits differ between families and firmware versions. Treat the table as representative and verify each item in the vendor documentation.

---

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Specifying only average values | Rare long delays are hidden | Specify maxima and percentiles, and state the observation duration |
| Equating determinism with speed | A fast but variable system fails occasionally | Specify and verify bounds on latency and jitter |
| Time-critical logic in the main scan | Variable sample interval | Move it to a periodic, event, or synchronized task |
| Control loop coded with a `Ts` different from the actual interval | Scaled integral and derivative action | Use one configured value for both |
| Measuring on an idle controller | Optimistic results | Test under worst-case load for a long duration |
| Software timestamps used to claim sub-resolution accuracy | False confidence | Know the clock resolution, use external measurement |
| Ignoring the wait-for-next-release term | Large variable latency in the budget | Use hardware capture and compare, or a faster or synchronized task |
| Task period not aligned to the bus cycle | Beat effects, stale or duplicated data | Use integer multiples, or bind to the bus |
| Long non-preemptible sections | Large blocking, high start jitter | Shorten protected sections, avoid long system calls |
| Heavy communication or string handling at high priority | Large execution-time variance | Move to a low-priority task |
| Compensating jitter as if it were fixed delay | Residual error remains | Compensate only the fixed part, reduce the variable part |
| Stepping the clock | Timestamp discontinuities, missed or repeated scheduled events | Slew corrections gradually |
| Timeout set to the nominal cycle time | False communication faults | Set from measured maximum inter-arrival time plus margin |
| Combining jitter terms with root-sum-square for guarantees | Underestimated worst case | Use the arithmetic sum for guaranteed bounds |
| Ignoring multi-core and cache effects | Unexplained execution-time spikes | Isolate cores, include cold-cache cases in WCET |
| Soft PLC on a general-purpose OS without real-time provisions | Large irregular excursions | Use a real-time kernel or partition, and disable power management |
| Not re-measuring after program or configuration changes | Silent timing regression | Re-verify after any change affecting execution time or load |

---

### Design and Commissioning Procedure

1. **Classify each function** by real-time class (hard, firm, soft) and record the consequence of a missed deadline.
2. **State measurable requirements**: required latency, jitter bound, observation duration, and the load condition under which they must hold.
3. **Convert time bounds into physical tolerances** where relevant, for example $\Delta x = v\,\Delta t$ for position-based actions, and amplitude error $2\pi f A\,\Delta t$ for sampled signals.
4. **Choose the execution mechanism**: periodic task for sampled control, event or interrupt for asynchronous capture, hardware capture and compare for position-critical output, isochronous operation for coordinated motion and tightly timed I/O.
5. **Select intervals** from process dynamics, align them with the bus cycle, and prefer harmonic values.
6. **Assign priorities** in rate-monotonic order, with documented exceptions, and keep high-priority routines short.
7. **Decompose the end-to-end latency** into stages with fixed and variable parts, and identify the dominant variable term.
8. **Remove software from the critical path** where possible, using hardware-latched timestamps and time-triggered outputs.
9. **Estimate WCET and blocking**, then run utilization and response-time analysis to obtain analytical bounds on start latency and response.
10. **Reserve headroom** for communications, diagnostics, and future program growth.
11. **Load fault and time-error routines**, and define degraded behavior and safe states for missed deadlines and lost events.
12. **Instrument** intervals, execution times, overrun counts, and late counts, and expose them to diagnostics.
13. **Measure externally** with an oscilloscope or logic analyzer, under worst-case load and long duration, and compare to the requirements with margin.
14. **Compensate the fixed latency** and verify that the residual jitter meets the tolerance.
15. **Document and monitor**: record requirements, assumptions, analysis, and measurements, keep runtime monitors active, and repeat verification after any change.

**Conclusion**

Determinism is the bounded, repeatable timing of a control system, and jitter is the measure of its violation. Both must be specified, analyzed, and verified at the worst case, not the average. Jitter arises at every stage of the signal path, from input filtering through bus delivery, task scheduling, program execution, and output update, and the end-to-end jitter is the sum of the variable contributions. The most effective improvements usually remove software from the time-critical path (hardware capture, compare outputs, isochronous operation) or reduce the variable terms (short high-priority routines, aligned periods, bounded blocking, isolated cores). Reliable results come from stating measurable requirements, compensating fixed latency, analyzing response times, and confirming the outcome by external measurement on the actual hardware under worst-case load.

**Related Topics**

- Task priorities and scheduling, including rate-monotonic assignment and response-time analysis
- Hardware interrupts, latency chains, and capture-and-defer patterns
- Time and cyclic interrupts, phase offsets, and overrun handling
- Isochronous mode, PROFINET IRT, EtherCAT distributed clocks, and time-sensitive networking
- Time synchronization with NTP and PTP, and clock slewing
- Worst-case execution time estimation and measurement
- Motion control interpolation cycles and servo loop timing
- High-speed counters, capture registers, and time-triggered outputs
- Real-time operating systems, real-time kernels, and hypervisor partitioning for soft PLCs
- Statistical process monitoring of timing drift for predictive maintenance