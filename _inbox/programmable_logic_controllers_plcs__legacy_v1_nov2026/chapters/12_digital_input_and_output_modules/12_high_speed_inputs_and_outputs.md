## High Speed Inputs and Outputs


### Overview

A standard digital input or output module is built around signals that change slowly relative to the controller. Input filters of several milliseconds, relay or transistor output stages with microsecond-to-millisecond delays, and a program scan time of a few milliseconds all limit how quickly a standard point can be read or driven. Many machine functions need much more: counting pulses from an encoder spinning at tens of thousands of pulses per second, capturing the exact instant a registration mark passes a sensor, generating a pulse train to command a stepper drive, or switching an output at a precise position or time.

**High speed inputs (HSI)** and **high speed outputs (HSO)** are specialized digital points designed for this. They use reduced or configurable input filtering, dedicated counting and timing hardware, and output stages able to switch at kilohertz to megahertz rates. Their processing is usually independent of the program scan, so a pulse shorter than a scan is still captured and an output edge occurs at a defined time rather than at the end of a scan.

This topic covers the hardware principles, the main functions (counting, frequency and period measurement, latching, interrupts, pulse and PWM generation, position-based switching), electrical considerations (signal types, line drivers, loading, cable effects), configuration, programming patterns, and troubleshooting. Specifications, terminology, function blocks, and configuration screens vary widely by manufacturer, series, and firmware revision. All numeric values below are illustrative and must be verified against the datasheet and programming manual of the specific hardware.

**Key Points**

- A high speed point differs from a standard point mainly in its **input filter**, **dedicated hardware** (counters, timers, comparators), and **output driver**. It is not simply a standard point with a faster program.
- The maximum usable frequency is limited by the point's rated bandwidth, the sensor or encoder output stage, the cable, and the signal edge quality, not by the scan time.
- A standard input filter (for example, several milliseconds) will hide or distort high speed pulses. High speed inputs allow the filter to be reduced or disabled, at the cost of lower noise immunity.
- Counting, latching, and interrupts are performed by hardware or firmware independent of the scan. The program reads the results (count value, captured value, status) or reacts to an interrupt.
- High speed outputs are generally transistor types. Mechanical relay and most triac outputs cannot switch at these rates.
- Signal integrity (cable length, shielding, termination, edge rate) matters much more as frequency increases.
- A high speed input or output is not automatically a safety function. Safety-related speed or position monitoring requires certified components.

---

### Why Standard I/O Falls Short

| Limitation | Effect on Fast Signals |
| --- | --- |
| **Input filter time** (for example, 1 to 10 ms) | Pulses shorter than the filter are rejected; maximum frequency is limited to a few hundred hertz at best |
| **Scan-based image update** | Input is sampled once per scan; transitions between samples are missed |
| **Output image update at end of scan** | Output edge timing varies with scan time (jitter) |
| **Relay output switching time** (about 5 to 20 ms [Inference]) | Cannot follow pulse trains or fine timing |
| **Output driver characteristics** | Slow edges and limited switching rate |

**Example**

A standard input has a 3 ms filter. The maximum detectable frequency for a 50% duty-cycle signal is roughly set by requiring each half period to exceed the filter time:

$$t_{half} \ge t_{filter} \quad \Rightarrow \quad f_{max} \approx \frac{1}{2\,t_{filter}} = \frac{1}{2 \times 0.003} \approx 167\ \text{Hz}$$

An encoder producing 5,000 pulses per second (5 kHz) is therefore far outside what that input can detect, and a program with a 10 ms scan would see at most 100 samples per second.

**Output**

- Standard input: about 167 Hz maximum, with sampling limited by the scan.
- A high speed counter input with a 1 µs filter can handle signals in the range of hundreds of kilohertz, depending on the hardware's rated limit.

---

### Hardware Forms

| Form | Description | Typical Use |
| --- | --- | --- |
| **High speed inputs on the CPU or compact controller** | A few onboard points with selectable filter and counter functions | Small machines, single-axis counting, simple registration |
| **High speed counter (HSC) module** | Dedicated module with one or more counter channels, comparators, and onboard outputs | Encoder counting, position control, fast process monitoring |
| **High speed output / pulse train output (PTO) points or module** | Transistor outputs capable of kHz–MHz pulse trains or PWM | Stepper and servo pulse and direction, PWM control |
| **Technology / motion module** | Counter and output functions with onboard logic for positioning or cam switching | Positioning, electronic cams, flying shear |
| **Time-stamp input module** | Records the time of each input edge with high resolution | Sequence of events, synchronization |
| **Remote I/O with fast channels** | Fieldbus nodes with fast counter or pulse channels | Distributed fast signals |
| **Dedicated interrupt inputs** | Inputs that trigger an immediate program routine | Event capture, registration |

Many controllers allow certain onboard inputs to be assigned to either standard use or high speed functions through configuration. Others have fixed dedicated high speed terminals. Check the I/O assignment tables.

---

### Input Signal Types and Interfaces

#### Common Source Devices

| Device | Output Type | Notes |
| --- | --- | --- |
| **Incremental encoder** | Quadrature A/B (and index Z) | Digital square waves, 90 degrees apart; single-ended or differential |
| **Proximity sensor / photoelectric (fast type)** | PNP or NPN transistor output | Switching frequency limited by the sensor's rating |
| **Flow meter (pulse type)** | Open collector, NAMUR, or voltage pulse | Frequency proportional to flow |
| **Tachometer / speed pickup** | Pulse train, sometimes sinusoidal | May need signal conditioning |
| **Registration (mark) sensor** | Fast transistor output | Pulse timing is critical |
| **Linear scale, magnetic or optical** | Quadrature or other digital interface | Very high pulse rates possible |
| **Pulse output from another device** | Pulse and direction, up or down pulses | Frequency or position command |

#### Electrical Interfaces

| Interface | Characteristics | Typical Range [Inference] |
| --- | --- | --- |
| **Single-ended 24 V (HTL / push-pull)** | A single wire per signal, referenced to 0 V; high voltage swing, good noise immunity for industrial environments | Cable lengths up to tens of meters, frequencies up to hundreds of kHz |
| **Single-ended 24 V, open-collector (PNP or NPN)** | Only one transistor drives the line; the other edge is formed by a pull resistor, so the edge in one direction is slow | Lower maximum frequency than push-pull |
| **5 V single-ended (TTL)** | Low voltage swing; less noise-tolerant; short cables | Short runs inside a panel |
| **Differential (RS-422 / line driver)** | Two wires per signal; receiver measures the difference; strong common-mode noise rejection | Longer cables and higher frequencies, up to MHz range |
| **NAMUR** | Current-based two-wire proximity sensors | Needs a compatible input |
| **SSI, BiSS, EnDat (absolute encoders)** | Serial synchronous interfaces, not simple pulse inputs | Use specialized interface modules |

Matching the encoder output to the input type is essential. A 5 V differential encoder cannot be connected to a 24 V single-ended input directly, and a 24 V push-pull encoder can damage a 5 V input.

#### Differential Signaling

With a line driver, each signal is transmitted as a pair (for example, A and A-bar). The receiver responds to the voltage difference:

$$V_{diff} = V_{A} - V_{\bar{A}}$$

Noise that couples equally onto both wires (common-mode) cancels in the difference. The receiver has a specified common-mode range and a minimum differential threshold (for example, about 200 mV for RS-422-class receivers [Inference]). Long cables use **termination**, a resistor across the pair at the receiver end that matches the cable's characteristic impedance (typically about 100 to 120 Ω for twisted pairs) to reduce reflections:

$$R_{term} \approx Z_0$$

[Inference] Some modules include built-in termination that can be enabled by a switch or a configuration setting. Check the manual for whether it is fitted and how to enable or disable it.

#### Sinking and Sourcing

High speed DC inputs, like standard inputs, can be sinking or sourcing, and some are configurable or bidirectional. Sensor type (PNP or NPN) must match the input type. The common and group wiring rules from standard modules apply.

---

### Input Filtering and Signal Timing

#### Input Filter

A standard input uses an RC or digital filter to reject noise and contact bounce. High speed inputs usually offer a **configurable filter** with much shorter times, down to microseconds or even disabled.

| Filter Setting | Effect |
| --- | --- |
| Long (ms range) | Strong noise rejection, slow response, low maximum frequency |
| Short (µs range) | Fast response and higher maximum frequency, more noise sensitivity |
| Disabled | Fastest response, no noise rejection beyond what the hardware provides |

The minimum pulse width the input can reliably detect is approximately the filter time or the hardware's minimum pulse specification, whichever is larger:

$$t_{pulse,min} \approx \max\left(t_{filter},\ t_{hw,min}\right)$$

For a symmetric (50% duty) signal, the maximum frequency is then about:

$$f_{max} \approx \frac{1}{2\,t_{pulse,min}}$$

**Example**

An input has a hardware minimum pulse width of 2 µs and a configured filter of 5 µs.

$$t_{pulse,min} = \max(5, 2) = 5\ \mu\text{s}, \qquad f_{max} \approx \frac{1}{2 \times 5\times10^{-6}} = 100\ \text{kHz}$$

**Output**

- The usable frequency for a 50% duty signal is about 100 kHz.
- Reducing the filter to 1 µs would make the hardware minimum (2 µs) the limit, giving about 250 kHz, subject to the module's rated maximum frequency.

#### Propagation Delay and Jitter

An input has a small delay between the edge at the terminal and the internal capture, plus some variation (jitter). For position capture applications, this delay translates into position error at speed:

$$\Delta x = v \cdot t_{delay}$$

**Example**

A product moves at 2 m/s past a registration sensor. The total input delay (sensor response, input filter, and capture) is 50 µs.

$$\Delta x = 2 \times 50\times10^{-6} = 100\ \mu\text{m} = 0.1\ \text{mm}$$

**Output**

- The captured position is about 0.1 mm behind the actual edge position. If this is a repeatable delay, it can be compensated in the program. The jitter (variation) cannot be compensated and limits repeatability.

---

### High Speed Counting

#### Counter Modes

| Mode | Description | Typical Use |
| --- | --- | --- |
| **Single-phase up (or down) count** | Counts rising (or falling) edges on one input | Piece counting, flow pulses, simple speed |
| **Single-phase with direction input** | One input gives pulses; a second selects count direction | Pulse-and-direction sources |
| **Two-phase up/down** | Separate inputs for up pulses and down pulses | Bidirectional counting |
| **Quadrature (A/B)** | Direction and count derived from the phase relationship of A and B | Incremental encoders |

Quadrature decoding multiplies the effective resolution. For an encoder with $N_{ppr}$ pulses per revolution on each channel:

$$N_{counts/rev} = N_{ppr} \times M, \qquad M \in \{1, 2, 4\}$$

where $M$ is the multiplication factor (x1 counts one edge of A, x2 counts both edges of A, x4 counts every edge of A and B).

**Example**

A 1,000 ppr encoder is read in x4 mode.

$$N_{counts/rev} = 1000 \times 4 = 4000\ \text{counts per revolution}$$

If it drives a ball screw with a 5 mm lead directly:

$$\text{resolution} = \frac{5\ \text{mm}}{4000} = 1.25\ \mu\text{m per count}$$

**Output**

- Each count represents 1.25 µm of travel. Accuracy also depends on mechanical error, encoder accuracy, and signal quality, so resolution alone does not set accuracy.

#### Maximum Input Frequency in Quadrature

The module's rated maximum frequency may be stated in two ways: per channel (A or B pulse frequency), or as the count rate after multiplication. The encoder's output frequency is:

$$f_{enc} = \frac{n_{rev}}{60} \times N_{ppr}$$

where $n_{rev}$ is the speed in revolutions per minute. The count rate in x4 mode is $4 f_{enc}$.

**Example**

A 2,500 ppr encoder runs at 3,000 rpm.

$$f_{enc} = \frac{3000}{60} \times 2500 = 125{,}000\ \text{Hz} = 125\ \text{kHz}$$



$$f_{count,x4} = 4 \times 125\ \text{kHz} = 500\ \text{kHz}$$

**Output**

- The module must support at least 125 kHz on each channel and, for x4 mode, a count rate of at least 500 kHz. Check which of these figures the datasheet states, and include margin for speed overshoot.

#### Counter Features

| Feature | Function |
| --- | --- |
| **Preset / load value** | Counter is set to a defined value, for example on a homing or reference event |
| **Reset on index (Z) pulse** | The counter is cleared or loaded once per revolution to eliminate accumulated error |
| **Gate (enable) input** | Counting only when the gate is active |
| **Compare values (setpoints)** | Hardware compares the count to a stored value and triggers an output or interrupt on a match |
| **Capture / latch** | The count is copied into a register on an external event, so the position at an instant can be read later |
| **Overflow / underflow handling** | Behavior at the counter's limits: wrap, stop, or flag |
| **Counter width** | 16-bit or 32-bit (sometimes 64-bit); affects range |
| **Direction and status flags** | Indicators for up/down state, overflow, and compare events |

Counter range for an unsigned $n$-bit counter is:

$$0 \ \text{to} \ 2^{n} - 1, \qquad \text{signed: } -2^{n-1} \ \text{to} \ 2^{n-1} - 1$$

A 16-bit counter wraps at 65,535 counts (unsigned). At 500 kHz, the time until wrap is:

$$t_{wrap} = \frac{2^{16}}{500\times10^{3}} \approx 131\ \text{ms}$$

so the program must read or manage a 16-bit counter faster than that, or use a 32-bit counter. A 32-bit counter at the same rate wraps after about $2^{32}/(5\times10^{5}) \approx 8{,}590$ s, or about 2.4 hours.

#### Illustration: Quadrature Decoding

```mermaid
sequenceDiagram
    participant E as Encoder
    participant D as Quadrature decoder
    participant C as Counter
    participant P as Program
    E->>D: A and B square waves, 90 degrees apart
    D->>D: Detect edge and phase order, derive direction
    D->>C: Count up or down (x1, x2, or x4)
    E->>D: Index Z pulse once per revolution
    D->>C: Optional reset or capture on Z
    C->>C: Compare with preset values, set flags
    P->>C: Read current count, captured value, status
    C-->>P: Count data, direction, compare and overflow flags
```

#### Illustration: Quadrature Waveform Relationship

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Quadrature Encoder Signals (svg_diagram)</title>
<text x="20" y="24" font-size="16" font-weight="bold" fill="currentColor">Quadrature Encoder Signals (svg_diagram)</text>
<text x="30" y="85" fill="currentColor">Channel A</text>
<polyline points="110,100 110,70 190,70 190,100 270,100 270,70 350,70 350,100 430,100 430,70 510,70 510,100 590,100 590,70 670,70 670,100" fill="none" stroke="currentColor" stroke-width="2" />
<text x="30" y="165" fill="currentColor">Channel B</text>
<polyline points="110,180 150,180 150,150 230,150 230,180 310,180 310,150 390,150 390,180 470,180 470,150 550,150 550,180 630,180 630,150 710,150" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="150" y1="50" x2="150" y2="200" stroke="currentColor" stroke-width="1" stroke-dasharray="3 4" opacity="0.6" />
<line x1="190" y1="50" x2="190" y2="200" stroke="currentColor" stroke-width="1" stroke-dasharray="3 4" opacity="0.6" />
<line x1="230" y1="50" x2="230" y2="200" stroke="currentColor" stroke-width="1" stroke-dasharray="3 4" opacity="0.6" />
<line x1="270" y1="50" x2="270" y2="200" stroke="currentColor" stroke-width="1" stroke-dasharray="3 4" opacity="0.6" />
<text x="130" y="225" text-anchor="middle" font-size="11" fill="currentColor">90 deg lag</text>
<text x="390" y="255" text-anchor="middle" font-size="12" fill="currentColor">Forward rotation shown: A leads B. In reverse rotation B leads A and the decoder counts down.</text>
<text x="390" y="275" text-anchor="middle" font-size="12" fill="currentColor">x4 decoding counts every edge of A and B, giving four counts per A period.</text>
</svg>

---

### Frequency, Period, and Speed Measurement

Two basic methods measure a pulse signal:

| Method | Principle | Best For |
| --- | --- | --- |
| **Frequency (gate-time) method** | Count pulses during a fixed gate time $T_g$ | High frequencies |
| **Period (pulse-width) method** | Measure the time between pulses with a fast clock | Low frequencies |

**Frequency method.** The measured frequency is:

$$f = \frac{N}{T_g}$$

where $N$ is the number of pulses counted. The quantization error is up to one pulse, so the relative error is about $1/N$.

**Period method.** A reference clock with frequency $f_{clk}$ counts between consecutive pulses:

$$T = \frac{N_{clk}}{f_{clk}}, \qquad f = \frac{f_{clk}}{N_{clk}}$$

The relative error is about $1/N_{clk}$, which is small when the clock is fast relative to the signal.

**Example**

A shaft with a 60-pulse-per-revolution wheel is measured with a 100 ms gate time and 400 pulses are counted.

$$f = \frac{400}{0.1} = 4000\ \text{Hz}, \qquad n = \frac{f}{N_{ppr}} \times 60 = \frac{4000}{60} \times 60 = 4000\ \text{rpm}$$

The quantization error of one pulse represents:

$$\frac{1}{400} = 0.25\%$$

**Output**

- The speed is 4,000 rpm with a resolution of about 10 rpm (one pulse in 100 ms is 10 Hz, or 10 rpm for this wheel).
- A shorter gate time would update faster but at lower resolution. A longer gate time improves resolution but slows the update.

For speed from a quadrature encoder, the speed is computed from the change in count over a fixed sample interval:

$$v = \frac{\Delta N}{N_{counts/rev} \cdot \Delta t} \times 60\ \ [\text{rpm}]$$

Low-speed measurement from a low-resolution encoder is noisy and uses the period method or an interpolation filter. Many modules provide frequency or speed values directly.

---

### Latching, Capture, and Interrupts

#### Pulse Catch (Latch)

A **pulse catch** input extends a brief pulse so the program sees it even if the pulse is shorter than the scan. When the hardware detects an edge, it sets a latch bit that stays set until the program clears it. This keeps the signal from being missed, but it provides no timing information beyond "it occurred since the last read".

#### Position or Time Capture

A **capture** (or latch) input copies the counter or a free-running timer into a register at the moment of an event. This records *when* or *where* the event occurred with hardware timing, independent of the scan.

**Example**

A registration sensor detects a print mark. At each mark, the encoder count is captured. The program reads the captured value and compares it with the expected position to calculate the registration error, then adjusts the drive.

$$e = N_{captured} - N_{expected}$$

The error in counts is converted to distance with the system's resolution. Because the capture is done in hardware, the error measurement is not affected by the scan time.

#### Interrupt Inputs

A **hardware interrupt** input forces the controller to suspend the normal program and execute a dedicated routine when a defined event occurs (rising edge, falling edge, or counter compare). Typical uses are:

- Reacting immediately to a registration or limit event.
- Updating an output when a counter reaches a value.
- Reading or resetting a counter at a precise moment.

Guidelines for interrupt routines:

- Keep them short, since they preempt the main program and increase scan jitter.
- Avoid time-consuming or blocking operations.
- Use the minimum data exchange with the main program, and protect shared variables against inconsistent reads (for example, read a multi-word value atomically).
- Limit the interrupt rate. If edges arrive faster than the routine can complete, events are lost or the main program is starved. Check the platform's documented behavior for queued and lost interrupts.

The maximum sustainable interrupt rate is limited by the routine execution time $t_{ISR}$ plus the controller's interrupt latency $t_{lat}$:

$$f_{int,max} \approx \frac{1}{t_{ISR} + t_{lat}}$$

**Example**

An interrupt routine takes 150 µs and the controller's interrupt latency is 50 µs.

$$f_{int,max} \approx \frac{1}{(150 + 50)\times10^{-6}} = 5{,}000\ \text{Hz}$$

At that rate the processor would spend all its time in the routine, so a practical limit is much lower, for example, one tenth of this value, depending on the load that the main program needs.

---

### High Speed Outputs

#### Output Stages

| Output Type | Switching Capability | Notes |
| --- | --- | --- |
| **Standard transistor output** | Hundreds of Hz to a few kHz, depending on the module | Often has a slower driver and an internal clamp for inductive loads |
| **High speed transistor output (push-pull)** | Tens to hundreds of kHz | Actively drives both edges; good for pulse trains into drives |
| **High speed transistor output (open collector or open drain)** | Frequency limited by the pull-up and load capacitance | Edge shape depends on the external resistor |
| **Line driver (RS-422 / differential)** | Up to MHz range | Used for pulse commands over longer cables to servo drives |
| **Relay output** | Not suitable | Mechanical limits |
| **Triac output** | Not suitable | Switches at line zero crossings |

#### Output Functions

| Function | Description |
| --- | --- |
| **Pulse train output (PTO)** | Generates a defined number of pulses at a defined frequency, with acceleration and deceleration ramps |
| **Pulse width modulation (PWM)** | Fixed-frequency output with adjustable duty cycle |
| **Frequency output** | Continuous square wave at a programmable frequency |
| **Pulse and direction / CW and CCW** | Output pair that commands a stepper or servo drive |
| **Compare / position-triggered output** | Output switches when a counter reaches a value, directly in hardware |
| **Timed pulse (one-shot)** | A pulse of defined width started by an event |
| **Cam output (electronic cam)** | Multiple outputs switch at defined position windows |

#### Pulse Train Calculations

For a stepper or servo drive commanded by pulses, the relationships are:

$$N_{pulses} = \frac{d}{\Delta d}, \qquad f_{pulse} = \frac{v}{\Delta d}$$

where $d$ is the distance to move, $v$ is the target speed, and $\Delta d$ is the distance per pulse (the system resolution).

**Example**

A drive is configured for 10,000 pulses per motor revolution, driving a ball screw with a 10 mm lead. The axis must move 250 mm at 500 mm/s.

$$\Delta d = \frac{10\ \text{mm}}{10{,}000} = 1\ \mu\text{m per pulse}$$



$$N_{pulses} = \frac{250}{0.001} = 250{,}000\ \text{pulses}$$



$$f_{pulse} = \frac{500}{0.001} = 500{,}000\ \text{Hz} = 500\ \text{kHz}$$

**Output**

- The move requires 250,000 pulses at up to 500 kHz.
- The output must support at least 500 kHz, and the drive's pulse input must also accept that rate. If either does not, increase $\Delta d$ by changing the drive's electronic gearing, or reduce the speed.
- Acceleration and deceleration ramps add to the move time. The PTO function usually generates the profile in hardware.

#### PWM Calculations

For a PWM signal with period $T$ and on-time $t_{on}$:

$$D = \frac{t_{on}}{T} \times 100\%, \qquad V_{avg} = D \cdot V_{high}$$

The duty-cycle resolution of a timer-based PWM is limited by the timer clock:

$$N_{steps} = \frac{f_{clk}}{f_{PWM}}$$

**Example**

A PWM output uses a 10 MHz timer clock and a 20 kHz output frequency.

$$N_{steps} = \frac{10\times10^{6}}{20\times10^{3}} = 500$$

The duty cycle can be adjusted in steps of $1/500 = 0.2\%$.

**Output**

- Increasing the PWM frequency reduces the number of duty-cycle steps for a fixed timer clock, trading resolution for a smoother averaged output at the load.
- Loads such as solenoids and motors respond to the average, but their inductance filters the current ripple. A load whose inductance is too low shows large ripple at a low PWM frequency.

#### Output Edge Quality and Loading

A transistor output charges and discharges the cable and load capacitance, so edge times lengthen with load. The time constant of the rising edge is approximately:

$$\tau = R_{out} \cdot C_{load}, \qquad t_{rise} \approx 2.2\,\tau$$

where $R_{out}$ is the effective output (or pull-up) resistance and $C_{load}$ is the total capacitance of the cable and the receiving input.

**Example**

An open-collector output with a 2 kΩ pull-up drives a 5 m cable with 500 pF total capacitance.

$$\tau = 2000 \times 500\times10^{-12} = 1\ \mu\text{s}, \qquad t_{rise} \approx 2.2\ \mu\text{s}$$

For a 100 kHz signal (10 µs period, 5 µs high time), a 2.2 µs rise time is a significant fraction of the pulse width and distorts it. Lower pull-up resistance, a push-pull output, or a differential line driver improves the edge.

**Output**

- At higher frequencies, use push-pull or line driver outputs and keep cables short and properly terminated, rather than relying on a passive pull-up.

#### Inductive Loads on Fast Outputs

Standard inductive load suppression (flyback diodes and similar) can limit the maximum switching rate, because a diode slows current decay and the switching losses and clamp energy increase with frequency. The average clamp power is $P_{avg} = E \cdot f_{switch}$. High speed outputs are intended for signal-level loads such as drive inputs and logic circuits. Do not drive coils or heavy loads directly from a pulse output. Use a driver stage or a dedicated power device.

---

### Illustration: High Speed Signal Chain

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>High Speed Input and Output Signal Chain (svg_diagram)</title>
<text x="20" y="24" font-size="16" font-weight="bold" fill="currentColor">High Speed Input and Output Signal Chain (svg_diagram)</text>
<rect x="20" y="60" width="110" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="75" y="86" text-anchor="middle" fill="currentColor">Encoder or</text>
<text x="75" y="104" text-anchor="middle" fill="currentColor">fast sensor</text>
<line x1="130" y1="90" x2="190" y2="90" stroke="currentColor" stroke-width="2" />
<text x="160" y="80" text-anchor="middle" font-size="11" fill="currentColor">cable</text>
<rect x="190" y="60" width="110" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="245" y="86" text-anchor="middle" fill="currentColor">Input stage</text>
<text x="245" y="104" text-anchor="middle" fill="currentColor">filter, receiver</text>
<line x1="300" y1="90" x2="350" y2="90" stroke="currentColor" stroke-width="2" />
<rect x="350" y="60" width="130" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="415" y="86" text-anchor="middle" fill="currentColor">Counter, capture,</text>
<text x="415" y="104" text-anchor="middle" fill="currentColor">comparator</text>
<line x1="480" y1="90" x2="530" y2="90" stroke="currentColor" stroke-width="2" />
<rect x="530" y="60" width="110" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="585" y="86" text-anchor="middle" fill="currentColor">Process image</text>
<text x="585" y="104" text-anchor="middle" fill="currentColor">and program</text>
<line x1="640" y1="90" x2="690" y2="90" stroke="currentColor" stroke-width="2" />
<text x="715" y="86" text-anchor="middle" font-size="11" fill="currentColor">scan or</text>
<text x="715" y="102" text-anchor="middle" font-size="11" fill="currentColor">interrupt</text>
<line x1="415" y1="120" x2="415" y2="190" stroke="currentColor" stroke-width="2" />
<text x="425" y="160" font-size="11" fill="currentColor">match event</text>
<rect x="350" y="190" width="130" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="415" y="216" text-anchor="middle" fill="currentColor">High speed</text>
<text x="415" y="234" text-anchor="middle" fill="currentColor">output driver</text>
<line x1="350" y1="220" x2="300" y2="220" stroke="currentColor" stroke-width="2" />
<rect x="190" y="190" width="110" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="245" y="216" text-anchor="middle" fill="currentColor">Drive input</text>
<text x="245" y="234" text-anchor="middle" fill="currentColor">or fast device</text>
<text x="390" y="290" text-anchor="middle" font-size="12" fill="currentColor">Counting, capture, and compare run in module hardware, independent of the program scan.</text>
<text x="390" y="310" text-anchor="middle" font-size="12" fill="currentColor">The program reads results and updates setpoints; it does not process each pulse.</text>
</svg>

---

### Signal Integrity and Wiring Practice

| Practice | Reason |
| --- | --- |
| **Use shielded, twisted-pair cable** for encoder and pulse signals | Reduces capacitive and inductive noise coupling |
| **Terminate the shield** according to the module and encoder manuals, commonly at one end or at the controller end | Avoids ground loops while draining noise |
| **Keep cables short** where possible | Lower capacitance, reduced delay, fewer reflections |
| **Use differential (line driver) interfaces for long runs or high frequencies** | Better noise immunity and signal quality |
| **Route away from power conductors, motor cables, and drives** | Prevents induced noise from being counted as pulses |
| **Match the cable's characteristic impedance with termination** where specified | Reduces reflections at high edge rates |
| **Use dedicated supply wiring for encoders** and check voltage at the encoder after cable drop | An undervoltage encoder produces distorted or missing pulses |
| **Separate from standard I/O wiring** | Prevents noise coupling from slower signals |
| **Check the common and ground reference** | Ground offsets between encoder and controller shift thresholds |

Cable voltage drop for the encoder supply is:

$$V_{drop} = I_{enc} \cdot R_{cable}, \qquad R_{cable} = \rho_{\ell} \cdot 2L$$

where $\rho_{\ell}$ is the conductor resistance per unit length and the factor of 2 accounts for the supply and return conductors.

**Example**

An encoder draws 100 mA on a 30 m cable with conductors of 0.1 Ω per meter (about 0.5 mm² copper wire at roughly 36 mΩ per meter would be lower; 0.1 Ω/m is used here to represent a small-gauge conductor).

$$R_{cable} = 0.1 \times 2 \times 30 = 6\ \Omega, \qquad V_{drop} = 0.1 \times 6 = 0.6\ \text{V}$$

**Output**

- A 0.6 V drop on a 24 V supply is acceptable. On a 5 V encoder, the same drop would consume 12% of the supply, so use a sense line, a higher-gauge conductor, or a local regulator where the manual provides for it.

Noise suppression and input filtering must be balanced against speed. Noise that gets through a minimal filter is counted as real pulses, producing a **count drift**. Use differential interfaces, shielding, and the longest filter time that still passes the signal.

---

### Configuration

Typical configuration parameters (names vary by platform):

| Parameter | Description |
| --- | --- |
| **Input assignment / mode** | Standard input, counter input, interrupt input, or capture input |
| **Counter mode** | Single-phase, direction, two-phase up/down, or quadrature (x1, x2, x4) |
| **Input filter time** | Debounce and noise rejection, from µs to ms |
| **Count direction and inversion** | Reverse the sense of counting without rewiring |
| **Preset / reset conditions** | Reset on index, on external input, or by program |
| **Gate / enable source** | External or program-controlled enable |
| **Compare values and actions** | Setpoints, direction conditions, and the output or interrupt triggered |
| **Capture edge selection** | Rising, falling, or both edges |
| **Overflow behavior** | Wrap or hold |
| **Output mode** | PTO, PWM, frequency, pulse and direction, or compare output |
| **Output frequency, duty, ramps** | Pulse profile parameters |
| **Output polarity and idle state** | Active level and behavior when stopped |
| **Hold / substitute behavior on stop** | Output state when the controller stops or communication fails |
| **Interrupt priority** | Relative priority of interrupt routines |
| **Update rate / measurement window** | Gate time for frequency and speed values |
| **Diagnostics** | Enable wire break, undervoltage, and encoder fault detection where available |

Some platforms use a configuration wizard, others use function blocks with parameters at runtime. In both cases, verify that the hardware point assigned to the function is physically capable of it, because on many controllers only specific terminals support high speed functions, and enabling one function may disable another on a shared resource.

---

### Programming Considerations

#### Reading and Handling Counter Values

```iecst
(* Illustrative: tags and function names vary by platform *)
(* HSC_Count : DINT counter value from the high speed counter module *)

(* Convert counts to engineering units *)
position_mm := INT_TO_REAL(HSC_Count) * MM_PER_COUNT;

(* Detect a position window *)
inWindow := (position_mm >= winLow_mm) AND (position_mm <= winHigh_mm);
```

#### Speed Calculation from Count Differences

```iecst
(* Execute at a fixed sample interval T_SAMPLE_S, for example from a periodic task *)
deltaCount := HSC_Count - lastCount;
lastCount  := HSC_Count;

speed_rpm := (DINT_TO_REAL(deltaCount) / COUNTS_PER_REV) * (60.0 / T_SAMPLE_S);
```

The calculation needs a **fixed and known sample interval**. If it runs in the normal program scan, which varies, use a periodic task or the module's own speed output, or measure the actual elapsed time between samples.

#### Handling Counter Rollover

For a free-running counter that wraps, take differences with the correct integer width so the wrap cancels:

```iecst
(* Using 16-bit unsigned arithmetic so that wrap-around cancels in the difference *)
delta := cnt16 - lastCnt16;     (* UINT arithmetic wraps modulo 65536 *)
lastCnt16 := cnt16;
total := total + UINT_TO_DINT(delta);
```

This works as long as the counter advances by less than half of its range between reads (for signed interpretation) or by less than the full range (for unsigned forward-only counting), and the program samples fast enough.

#### Using Capture for Registration

```iecst
(* captureValid : status bit set by the module when a capture occurred *)
(* captureCount : latched count value from the capture event *)

IF captureValid THEN
    regError_counts := captureCount - expectedCount;
    regError_mm     := DINT_TO_REAL(regError_counts) * MM_PER_COUNT;
    ackCapture      := TRUE;     (* clear the capture flag on the module *)
END_IF;
```

#### Generating a Pulse Move

```iecst
(* Illustrative function block call; real blocks are vendor-specific *)
PTO_Move(
    Execute      := startMove,
    Pulses       := 250000,
    Frequency    := 500000,      (* Hz *)
    AccelPulses  := 20000,
    DecelPulses  := 20000,
    Direction    := dirFwd,
    Done         => moveDone,
    Busy         => moveBusy,
    Error        => moveError );
```

Check the platform's rules: whether a new command interrupts or queues behind a running move, how the pulse count is reported if a move is aborted, and whether the function block must be called every scan.

#### Reacting to Compare Events

For a position-triggered output, configure the compare in the module so that the output switches in hardware. Use the program only to update the setpoint for the next event:

```iecst
IF compareHit THEN
    nextSetpoint := nextSetpoint + stepCounts;
    WriteCompareValue := nextSetpoint;   (* update before the next event approaches *)
    ackCompare := TRUE;
END_IF;
```

Ensure the new setpoint is written before the counter reaches it, with margin for the update time. At a count rate $f_c$ and an update time $t_{upd}$, the minimum count distance between consecutive setpoints is:

$$\Delta N_{min} \ge f_c \cdot t_{upd}$$

**Example**

At 200 kHz count rate and a 5 ms setpoint update time:

$$\Delta N_{min} \ge 200{,}000 \times 0.005 = 1000\ \text{counts}$$

**Output**

- Setpoints closer than 1,000 counts apart may be missed, so use a module with a setpoint table or multiple comparators for closely spaced events.

---

### Use Case Summary

| Application | Typical Function | Notes |
| --- | --- | --- |
| **Conveyor length and piece counting** | Single-phase or quadrature counting | Count rate usually moderate |
| **Axis positioning feedback** | Quadrature counting with index | Needs fast, noise-resistant interface |
| **Cut-to-length / flying shear** | Capture plus compare outputs | Accuracy depends on delay and jitter |
| **Registration control** | Capture on mark sensor | Uses fast sensors and hardware latch |
| **Flow totalization** | Pulse counting | Scaling from pulses per unit volume |
| **Motor speed measurement** | Frequency or period measurement | Method choice depends on speed range |
| **Stepper and servo command** | PTO or pulse/direction outputs | Check drive input frequency limits |
| **Heater or valve control** | PWM output via an appropriate driver | Use a power stage; consider SSR switching limits |
| **Sequence of events recording** | Time-stamped inputs | Needs synchronized clocks |
| **Fast reject / diverter** | Compare output or interrupt | Total latency affects accuracy |

---

### Selection and Design Workflow

```mermaid
flowchart TD
    A["Define signal: source type, frequency, edge quality, cable length"] --> B{"Maximum signal frequency above standard input capability?"}
    B -- "No" --> C["Standard input with suitable filter may be sufficient"]
    B -- "Yes" --> D["Select high speed input or counter module"]
    D --> E{"Interface type"}
    E -- "24 V single-ended" --> F["Check sinking/sourcing and push-pull vs open collector"]
    E -- "5 V TTL or differential" --> G["Use line receiver input; consider termination"]
    F --> H["Check rated maximum frequency, counter width, and filter range"]
    G --> H
    H --> I{"Position or timing action required in hardware?"}
    I -- "Yes" --> J["Use compare, capture, or interrupt features; plan setpoint updates"]
    I -- "No" --> K["Read count or speed values in the program at a fixed interval"]
    J --> L["Select outputs: PTO, PWM, or compare output; check driver type and edge quality"]
    K --> L
    L --> M["Plan cabling, shielding, grounding, and power supply for encoders"]
    M --> N["Configure, commission with test signals, and verify counts, timing, and noise"]
```

---

### Commissioning and Verification

1. **Confirm hardware assignment.** Verify that the terminals used for high speed functions are the ones that support them, and that no conflicting function is enabled.
2. **Check signal levels and polarity** with a meter or oscilloscope before connecting to the module. Confirm the encoder supply voltage at the encoder.
3. **Verify the waveform** at the module input with an oscilloscope: clean edges, correct amplitude, correct A/B phase relationship, and no ringing or noise spikes.
4. **Set the input filter** to the longest value that still passes the maximum signal frequency, and reduce it only as needed.
5. **Test counting direction** by moving the axis by hand or at low speed and confirming that the count increments in the expected direction. Use the configuration's inversion setting if reversed.
6. **Check counts per revolution or per unit** by moving a known distance and comparing the counted value to the expected value.
7. **Run at maximum speed** and confirm that the count does not drift. Return to a reference point and compare the count with the starting value to detect lost or extra counts.
8. **Verify index (Z) behavior** if used, including the reset or capture action.
9. **Test capture and compare functions** with known events and verify timing and repeatability.
10. **Test outputs** with an oscilloscope or frequency counter. Check frequency, duty cycle, edge quality, and idle state. Verify the drive's response and pulse-rate limits.
11. **Test fault and stop behavior.** Confirm what the outputs do when the controller stops, an interrupt overruns, or the module faults.
12. **Document the settings.** Record filter times, counter modes, scaling factors, and compare setpoints.

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Count drifts over time without motion | Noise counted as pulses, floating input, or poor shielding | Check shielding and grounding; use differential signals; lengthen the filter within limits; verify the input is driven or terminated |
| Count loses pulses at high speed | Frequency exceeds module or filter limit, slow edges, or low encoder supply voltage | Compare signal frequency with the datasheet; reduce the filter; improve edges; check supply voltage |
| Count direction reversed | A and B swapped, or direction configured opposite | Swap channels or use the module's inversion setting |
| Count changes but position error accumulates | Missing or extra pulses, mechanical backlash, or index handling | Check with the index pulse; verify the encoder mounting and coupling |
| Reading jumps at wrap | Counter width too small or incorrect rollover handling | Use a 32-bit counter or add rollover-safe difference arithmetic |
| Speed value noisy at low speed | Frequency method with few pulses in the gate time | Use the period method, a longer gate time, or a higher resolution encoder |
| Index pulse not detected | Index wiring, gating, or level error | Check wiring and the Z signal waveform; verify the configuration |
| Interrupt routine missed events | Event rate too high, routine too long, or priority too low | Shorten the routine, reduce the event rate, or use a hardware capture |
| Scan time increased after enabling interrupts | Interrupt routine load | Measure the routine time and optimize |
| Output pulses too slow or distorted | Open-collector pull-up too high, cable capacitance, or wrong output type | Use push-pull or a line driver; lower the pull-up; shorten the cable |
| Drive does not follow pulses | Pulse frequency above the drive's input limit, wrong pulse format, or levels incompatible | Check the drive manual for pulse type, maximum frequency, and level; adjust electronic gearing |
| Output jitter in timing | Output driven through the standard image rather than the hardware function | Use the PTO, PWM, or compare function of the module |
| Output module overheated | High switching rate on an inductive load | Use a driver stage; reduce the frequency; check load type |
| Random counts when a contactor or drive switches | Conducted or radiated noise | Separate cabling, add suppression at the source, use differential interfaces |
| HSC module reports a fault | Wrong parameters, encoder supply fault, or wire break | Read diagnostics; check configuration and wiring |
| Capture position error varies | Sensor response variation or input jitter | Use a faster sensor, a shorter filter, and a repeatable mounting |

---

### Common Design Mistakes

1. Using standard inputs, with a millisecond filter, for fast pulses.
2. Using the program scan to count pulses or to time events that require hardware timing.
3. Mismatching the encoder output type and the input type (5 V versus 24 V, push-pull versus open collector, single-ended versus differential).
4. Leaving the input filter at its default and losing pulses, or setting it to zero and counting noise.
5. Ignoring cable length, shielding, and termination at high frequencies.
6. Choosing a 16-bit counter for a fast signal without rollover handling.
7. Reading speed from count differences at an irregular program scan interval.
8. Placing long or heavy interrupt routines that lengthen the scan and cause missed events.
9. Driving relays, triac outputs, or heavy inductive loads from pulse outputs.
10. Ignoring the connected drive's input frequency and pulse format limits.
11. Not testing for lost counts at maximum speed.
12. Assuming a high speed function is available on any terminal without checking the assignment table.

---

### Design Checklist

1. Determine the maximum signal frequency, including speed overshoot and quadrature multiplication.
2. Match the source and input interface: voltage level, push-pull or open collector, single-ended or differential.
3. Confirm the module's rated frequency, filter range, and counter width, with margin.
4. Choose counting, frequency, capture, interrupt, and compare functions by what must happen in hardware.
5. Select outputs by function (PTO, PWM, compare) and by driver type (push-pull, line driver).
6. Check the receiving drive or device input limits for pulse format and frequency.
7. Plan cabling: shielded twisted pairs, short runs, correct termination, and separation from power wiring.
8. Verify supply voltage at the encoder under load.
9. Compute the delay and jitter budget for capture and compare actions.
10. Keep interrupt routines short and limit event rates.
11. Use rollover-safe arithmetic and a fixed sample interval for derived values.
12. Define the behavior on stop, fault, and power loss.
13. Test with an oscilloscope and with known motion, and verify at maximum speed.
14. Document configuration, scaling, and setpoints.

**Conclusion**

High speed inputs and outputs extend a PLC beyond the limits of scan-based processing by moving counting, capture, comparison, and pulse generation into dedicated hardware. Reliable use depends on matching the signal interface and filter to the source, selecting a module whose frequency, counter width, and output driver meet the application with margin, and treating cabling, shielding, and supply voltage as part of the design. Counting and timing are performed independently of the program scan, so the program works with results and setpoints rather than individual pulses. Verification with an oscilloscope and with known motion at full speed confirms that no counts are lost or added. The module datasheet and programming manual remain the authority for exact specifications, configuration options, and function behavior.

**Related Topics**

- Incremental and absolute encoder interfaces
- Quadrature decoding and encoder signal conditioning
- Pulse train output and stepper or servo drive interfacing
- PWM generation and duty-cycle control
- Hardware interrupts and periodic tasks
- Input filtering, debounce, and noise immunity
- Motion control and electronic cams
- Time-stamping and sequence-of-events recording
- RS-422 line drivers, termination, and shielding practice
- Flow, speed, and frequency measurement methods
- Standard transistor outputs and output current ratings