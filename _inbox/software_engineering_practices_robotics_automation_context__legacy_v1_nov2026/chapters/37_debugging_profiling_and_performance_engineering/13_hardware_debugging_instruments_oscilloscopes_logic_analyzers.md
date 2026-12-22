## Hardware Debugging Instruments (Oscilloscopes, Logic Analyzers)


### Overview

Software tools such as debuggers, tracers, and profilers observe a system from the inside. They cannot see what happens on the wires: a motor-driver enable line that glitches, an SPI transaction that violates setup time, a CAN bus with a marginal termination, a supply rail that sags when a servo accelerates. **Hardware debugging instruments** observe the physical signals directly, and they are the ground truth when software and hardware disagree.

The two foundational instruments are:

- **Oscilloscope:** measures voltage as a function of time with high analog fidelity. It answers "what does the signal actually look like?" (amplitude, edges, noise, ringing, timing, power integrity).
- **Logic analyzer:** captures many digital channels simultaneously as 1s and 0s, with deep memory and protocol decoding. It answers "what sequence of logic states and bus transactions occurred, and in what order?"

Related instruments include the **mixed-signal oscilloscope (MSO)**, which combines both; **protocol analyzers** for specific buses (CAN, USB, Ethernet, EtherCAT); **spectrum analyzers** and **EMI near-field probes**; **current probes** and **power analyzers**; **multimeters**; and **on-chip debug and trace hardware** (JTAG/SWD, ETM). This topic covers how each instrument works, the specifications that matter, probing technique, triggering, protocol decoding, power and motor-drive measurement, a practical debugging workflow, automation, and safety considerations in a robotics and automation context.

### Where Hardware Instruments Fit

| Observation layer | Typical tool | Question answered |
| --- | --- | --- |
| Source code and state | Debugger (GDB, IDE), breakpoints | What are variable values at this line? |
| Execution flow and timing in software | Tracing, profilers, RTOS trace viewers | Which task ran, for how long, what was the latency? |
| CPU instruction trace | ETM/ITM, hardware trace probes | What instructions executed, in what order? |
| Digital signals and bus transactions | Logic analyzer, protocol analyzer | What bits crossed the bus, and when? |
| Analog signal quality | Oscilloscope | Are levels, edges, noise, and power rails within spec? |
| Spectrum and emissions | Spectrum analyzer, scope FFT | Where is the noise energy, and is it compliant? |
| Power and energy | Current probe, power analyzer, source-measure unit | How much current flows, and how does it vary? |

```mermaid
flowchart TD
    S["Symptom: robot joint stutters intermittently"] --> Q1{"Is software state correct at the failure?"}
    Q1 -->|"Yes"| H["Suspect hardware or signal path"]
    Q1 -->|"No"| SW["Debug software: debugger, tracing, logs"]
    H --> Q2{"Digital timing or protocol problem suspected?"}
    Q2 -->|"Yes"| LA["Logic analyzer: capture and decode bus"]
    Q2 -->|"No or unsure"| OS["Oscilloscope: inspect analog quality"]
    LA --> Q3{"Waveform integrity in doubt?"}
    Q3 -->|"Yes"| OS
    Q3 -->|"No"| FIX["Locate cause, fix, and re-measure"]
    OS --> FIX
```

### Oscilloscope Fundamentals

#### Operating principle

A digital storage oscilloscope (DSO) conditions the input signal (attenuation, gain, offset, coupling, bandwidth limit), digitizes it with an analog-to-digital converter (ADC) at a fixed sample rate, stores the samples in acquisition memory, and displays them against a time base. A **trigger** system decides when to start and align each acquisition so that repetitive or rare events appear stable on screen.

```mermaid
flowchart LR
    P["Probe"] --> A["Input conditioning: coupling, attenuator, amplifier"]
    A --> F["Bandwidth limit filter"]
    F --> D["ADC"]
    D --> M["Acquisition memory"]
    A --> T["Trigger comparator and logic"]
    T --> M
    M --> DSP["Processing: measurements, math, FFT, decode"]
    DSP --> DISP["Display and remote interface"]
```

#### Key specifications

| Specification | Meaning | Why it matters |
| --- | --- | --- |
| **Analog bandwidth** | Frequency at which a sine input is attenuated by 3 dB ($-3\,\text{dB}$ point, about 70.7% amplitude) | Limits the fastest signals and edges measurable accurately |
| **Sample rate** | Samples per second (GS/s) | Determines time resolution and whether fast events are captured |
| **Memory depth** | Number of samples per acquisition | Sets how long you can capture at a given sample rate |
| **Vertical resolution** | ADC bits (commonly 8, 10, 12, or 14, 16 in high-resolution models) | Sets amplitude precision and dynamic range |
| **Number of channels** | Typically 2 or 4 analog (plus 8 or 16 digital on an MSO) | Needed for correlating multiple signals |
| **Waveform update rate** | Waveforms per second | Higher rates raise the chance of seeing rare glitches |
| **Trigger types** | Edge, pulse width, runt, window, timeout, serial pattern, and so on | Isolates the event of interest |
| **Input impedance** | Commonly 1 MΩ (high-Z) or 50 Ω | Must match probe and signal source |
| **Vertical noise floor** | RMS noise at a given V/div | Limits small-signal measurement |
| **Isolation** | Whether channels share a common ground | Critical for measuring floating or mains-referenced circuits |

#### Bandwidth and rise time

For a scope approximated as a single-pole (first-order) system, the relation between its 10% to 90% rise time and its bandwidth is:

$$t_r \approx \frac{0.35}{BW}$$

Faster scopes with a Gaussian-like response follow the same relationship approximately, while scopes with a sharper roll-off use constants between about 0.4 and 0.45 depending on the design.

The measured rise time combines the signal's true rise time with the rise times of the scope and the probe (root-sum-of-squares approximation):

$$t_{r,\text{measured}} \approx \sqrt{t_{r,\text{signal}}^2 + t_{r,\text{scope}}^2 + t_{r,\text{probe}}^2}$$

**Rule of thumb for bandwidth selection:** choose a scope (and probe) with bandwidth at least 3 to 5 times the highest significant frequency component of the signal. A related edge-based estimate of the signal's significant bandwidth is:

$$f_{knee} \approx \frac{0.5}{t_{r}}$$

where $t_r$ is the signal's 10% to 90% rise time. For example, a 2 ns digital edge has $f_{knee} \approx 250\,\text{MHz}$, so a 1 GHz class scope and probe is a sensible choice, and a 100 MHz scope would show a distorted, slower edge.

**Example calculation:** a 5 V logic edge with 2 ns true rise time viewed on a scope and probe system with 350 MHz bandwidth (about 1 ns system rise time):

$$t_{r,\text{measured}} \approx \sqrt{2^2 + 1^2} \approx 2.24\ \text{ns}$$

The 12% error here is acceptable for rough debugging but not for compliance-grade timing.

#### Sampling theory and aliasing

The Nyquist criterion states that a signal must be sampled at more than twice its highest frequency component to be reconstructed without aliasing:

$$f_s > 2 f_{max}$$

Oscilloscopes use much higher ratios in practice (commonly 4 to 5 times bandwidth, and sin(x)/x interpolation to reconstruct waveforms between samples). Lowering the sample rate to capture a long time window can cause **aliasing**: a fast signal appears as a false slower waveform. A 1 MHz signal sampled at 1.1 MS/s will appear as an alias at 100 kHz.

**Symptoms of aliasing:** unstable or apparently wandering waveforms, frequency readings that change when the time base changes, and waveforms that look clean but wrong. **Mitigation:** raise the sample rate, use peak-detect acquisition mode, and shorten the capture window or use segmented memory.

#### Memory depth, sample rate, and time window

Capture time is determined by memory and sample rate:

$$T_{capture} = \frac{N_{mem}}{f_s}$$

Consider a scope with 10 Mpts memory. At 1 GS/s it captures 10 ms. To see a 100 ms event at the same detail, the sample rate would drop to 100 MS/s, which may alias fast glitches. This tradeoff is why memory depth matters when debugging long sequences, such as a full motor-control PWM period with a slow control-loop event.

#### Acquisition modes

| Mode | Behavior | Use |
| --- | --- | --- |
| Sample (normal) | Takes one sample per time bin | General viewing |
| Peak detect | Records min and max within each time bin | Catch narrow glitches at slow time bases |
| Averaging | Averages repeated acquisitions | Reduces random noise on repetitive signals |
| High resolution (boxcar) | Averages adjacent samples within one acquisition | Increases effective vertical resolution on single events |
| Envelope | Accumulates min and max over many acquisitions | Shows jitter and amplitude variation bounds |
| Segmented memory | Stores many short triggered captures, skipping dead time | Examine bursts or rare repeated events without wasting memory |
| Roll / slow-sweep | Continuous display scrolling | Slow signals such as thermal or battery behavior |

#### Triggering

Triggering synchronizes the display with an event. Choosing a trigger well is often the difference between finding a rare bug and never seeing it.

| Trigger | Description | Robotics example |
| --- | --- | --- |
| Edge | Rising, falling, or either edge crossing a level | Align to PWM rising edge |
| Pulse width | Pulse shorter, longer, or within a range | Detect a runt or glitching enable pulse |
| Runt | Pulse crosses one threshold but not the second | Detect weak logic levels from a loaded line |
| Window | Signal enters or leaves a voltage window | Detect supply rail out of range |
| Timeout | Signal stays at one level too long | Detect a stuck line or missed heartbeat |
| Setup and hold | Data changes inside the setup or hold window of a clock | Diagnose SPI or memory timing violations |
| Rise or fall time (slew) | Edge slower or faster than a limit | Detect degraded drivers or excess capacitive load |
| Logic or pattern | Combination of channel states | Capture when a bus enters an illegal state |
| Serial bus | Specific address, data, or error frame on I2C, SPI, UART, CAN, LIN, and so on | Capture the exact CAN frame with an error flag |
| Sequence (A then B) | Arm on event A, trigger on event B, with optional delay | Capture fault after a specific command |
| Holdoff | Ignores triggers for a set time after a trigger | Stabilize display of bursty signals |

**Trigger modes:** Auto (free-runs if no trigger, for finding signals), Normal (waits for a valid trigger, for capturing events), and Single (one acquisition, for capturing a one-shot event). **Pre-trigger** captures data before the trigger point, which is the key to seeing the cause of a fault, since the trigger fires on the symptom.

**Trigger noise and hysteresis:** noise near the trigger threshold can cause multiple false triggers. Use trigger hysteresis or noise rejection, a coupling mode that filters noise (such as high-frequency reject), or a different threshold level.

#### Vertical settings and measurement accuracy

- Use the **largest vertical scale span** that still shows the signal clearly, since an ADC provides the best accuracy when the signal fills most of the screen.
- **Coupling:** DC coupling shows the full signal including offset, and AC coupling blocks DC so small ripple on a rail can be viewed at high sensitivity. AC coupling distorts low-frequency content and low-frequency square waves.
- **Offset** shifts the signal to center a small ripple on a large DC level (some scopes' offset ranges are limited, so check the specification).
- **Bandwidth limit (20 MHz commonly):** reduces high-frequency noise for slow signals. Do not use it when measuring fast edges.
- **ADC bit depth:** an 8-bit ADC has 256 levels, so a 1 mV ripple on a 5 V rail range is only a few counts at 1 V/div. A 12-bit scope offers 16 times the resolution and better small-signal detail.

For an ideal $N$-bit ADC the quantization step across the full-scale range $V_{FS}$ is:

$$\Delta V = \frac{V_{FS}}{2^N}$$

and the theoretical signal-to-quantization-noise ratio for a full-scale sine is $\text{SNR} \approx 6.02N + 1.76\ \text{dB}$. Real scopes have lower effective number of bits (ENOB) due to front-end noise and distortion, particularly at higher frequencies.

### Probing

The probe is part of the measurement circuit. A poor probing technique can change the signal, add noise, or produce misleading results.

#### Passive probes

The standard 10x passive probe presents about 10 MΩ in parallel with a low capacitance (roughly 10 to 15 pF, depending on the model) to the circuit, and attenuates the signal by 10. A 1x setting has less attenuation, lower bandwidth, and much higher capacitive loading (the cable capacitance appears directly at the circuit).

**Probe compensation:** a 10x probe contains an adjustable capacitor that must be tuned using the scope's calibration square wave so the probe attenuation is flat across frequency. An under-compensated probe rounds the edges and an over-compensated probe produces overshoot on the square wave. Compensate whenever a probe is moved to a different channel.

**Loading:** the probe capacitance $C_{probe}$ and the signal source resistance $R_s$ form a low-pass filter. An approximate additional rise-time degradation is:

$$t_{r,load} \approx 2.2\,R_s\,C_{probe}$$

For a 1 kΩ source with 10 pF probe capacitance this gives about 22 ns, which is far slower than a modern fast edge. High-impedance sources and fast edges call for active probes.

#### Ground lead and loop inductance

The long ground lead on a passive probe forms a loop with the probe tip. This loop inductance $L$ and the probe capacitance $C$ form a resonant circuit:

$$f_{res} = \frac{1}{2\pi\sqrt{LC}}$$

A typical 15 cm ground clip lead has on the order of 100 to 200 nH. With $L = 150\ \text{nH}$ and $C = 10\ \text{pF}$ the resonance is about 130 MHz. Fast edges excite this ringing, which then appears as overshoot and oscillation that is not present in the real circuit. [Inference] The inductance values are typical and vary with lead length and geometry.

**Best practice:** remove the alligator ground lead and use the **short spring ground tip** (or a ground blade) directly adjacent to the measurement point, minimizing loop area.

#### Probe types

| Probe type | Typical use | Notes |
| --- | --- | --- |
| Passive 10x | General purpose, up to a few hundred MHz | Low cost, rugged, high input resistance, higher capacitance |
| Active single-ended | GHz-class digital, high-speed signals | Very low capacitance (often under 1 pF), requires power from the scope, limited input voltage range |
| Differential probe | Floating signals, differential buses, half-bridge gate signals | High common-mode rejection, avoids grounding problems |
| High-voltage differential | Motor drive and power electronics (hundreds to thousands of volts) | Rated for the voltage category and bandwidth, check ratings |
| Current probe (Hall effect and transformer) | Motor phase current, supply current | Non-invasive, clamp-on or through-hole; DC capable types use Hall effect |
| Rogowski coil | Large AC currents and fast current pulses | Flexible, wide range, no DC measurement |
| Shunt resistor with differential probe | Precision current measurement | Low-value resistor in the current path, measures voltage drop |
| Near-field (EMI) probes | Locating emission sources | Used with scope FFT or a spectrum analyzer |
| Optically isolated probe | Floating high-voltage or fast common-mode transient measurements | High common-mode rejection ratio at high frequency |

#### Grounding and safety

- A scope's channel ground reference is normally connected to **earth ground through the mains power cord**, and all channels share this reference. Connecting a probe ground lead to a point that is not at earth potential creates a short through the scope ground.
- Never defeat the earth connection of a mains-powered scope to measure a floating circuit. This creates a shock hazard for the chassis and anything connected to it.
- Measure floating or mains-referenced circuits (for example, a motor drive's DC bus or gate drivers on the high side of a half bridge) with **differential or isolated probes**, an **isolated scope**, or an **isolation transformer on the device under test** where appropriate.
- Observe the **voltage rating and measurement category (CAT)** of probes and scope inputs. Overrating is a common source of damage and injury.
- Keep in mind that a probe ground connection in motor-drive work can pick up large common-mode switching noise, which appears as spikes that may not exist differentially.

#### Measuring ripple and power rails

To measure supply ripple and transient droop accurately:

- Use a **short ground spring** and probe the rail directly at the load, across the decoupling capacitor.
- Use AC coupling with an appropriate offset, 20 MHz bandwidth limit for low-frequency ripple (and full bandwidth when checking switching spikes), and 50 Ω coax with a 50 Ω input termination for the lowest-noise measurement where supported (a "rail probe" with a built-in DC block and offset is available for this).
- Trigger on the load event (for example, a motor starting or a processor mode change), and use a long enough capture to see the recovery.

### Oscilloscope Measurements and Analysis

Modern scopes offer automatic measurements and math functions. Understanding what they compute avoids misinterpretation.

| Measurement | Definition |
| --- | --- |
| Frequency, period | Cycle repetition rate |
| Rise time, fall time | Typically 10% to 90% (or 20% to 80%) of the amplitude |
| Peak-to-peak, amplitude | Max minus min, and top minus base |
| RMS | Root mean square over the measured window |
| Duty cycle, pulse width | Ratio of high time to period |
| Overshoot, undershoot | Excursion beyond the settled levels |
| Jitter and eye diagram | Timing variation of edges, statistical overlay of bits |
| Delay, phase | Time or angle between edges on two channels |
| Setup and hold margin | Time between data valid and clock edge |

**Statistics and histograms:** accumulate measurements across many acquisitions to see mean, standard deviation, minimum, and maximum. Histograms of a parameter show rare outliers (for example, occasional long pulse widths).

**FFT:** the scope computes a Fourier transform of the captured data. Frequency resolution is the reciprocal of the capture time:

$$\Delta f = \frac{1}{T_{capture}} = \frac{f_s}{N}$$

Use windowing (Hann, Hamming, flat top) to reduce spectral leakage. FFT is useful for finding switching-noise frequencies, harmonics from motor drives, and clock coupling into analog lines.

**Math channels:** add, subtract, multiply (for instantaneous power $p(t) = v(t)\,i(t)$), integrate, and differentiate waveforms. Multiplying a voltage and a current channel gives instantaneous power for switching-loss analysis on MOSFETs and IGBTs in motor drives. Make sure the **probe skew** (relative delay between voltage and current probes) is deskewed first, since a timing error of a few nanoseconds causes large errors in switching loss.

### Logic Analyzer Fundamentals

#### Operating principle

A logic analyzer compares each input to a configurable **threshold voltage** and records whether it is high or low. It stores the resulting bits with timestamps. It does not report the voltage level, rise time, or noise. This simplification allows many channels (16, 32, 64, hundreds) and very deep memory at affordable cost.

#### Sampling modes

| Mode | Description | Notes |
| --- | --- | --- |
| **Timing mode (asynchronous)** | Samples at the analyzer's internal clock, independent of the target | Shows the exact timing relationship between signals, including glitches if the sample rate is high enough |
| **State mode (synchronous)** | Samples on a clock edge from the target | Shows what the target "sees" at each clock, which is good for parallel buses and memory interfaces |
| **Transitional timing / compression** | Records only changes with timestamps | Efficiently extends capture time for sparse signals |

#### Key specifications

| Specification | Meaning | Guidance |
| --- | --- | --- |
| **Channel count** | Number of inputs | Enough for the bus plus control and clock lines |
| **Timing sample rate** | Max internal sampling | Should be well above the signal's fastest edges, since it sets time resolution |
| **State clock rate** | Max external clock | Must exceed the target bus clock |
| **Memory depth per channel** | Samples stored | Sets capture duration at a given sample rate |
| **Threshold range and resolution** | Settable logic threshold levels | Must match logic family (1.8 V, 3.3 V, 5 V, LVDS, and so on) |
| **Input capacitance and impedance** | Loading of the probe | Fast buses can be disturbed by heavy loading |
| **Trigger capabilities** | Pattern, sequence, protocol, counters | Determines how precisely one can isolate an event |
| **Analog bandwidth of input stage** | Fastest signal the input comparator can resolve | Limits glitch detection and slew handling |

#### Timing resolution and sampling rule

The sampling period sets the timing resolution. A signal edge could occur anywhere inside a sampling period, so the uncertainty of the measured edge position is $\pm 1$ sample period:

$$\delta t = \frac{1}{f_{s}}$$

At 100 MS/s the resolution is 10 ns, so a 20 ns glitch might be captured as one or two samples, while a 5 ns glitch could be missed entirely. **Rule of thumb:** sample at least 4 to 10 times the signal's fastest frequency of interest for meaningful timing analysis. For asynchronous serial buses (UART), a typical approach is oversampling by 8 to 16 times the baud rate.

**Example:** a 10 MHz SPI clock has a 100 ns period. A 100 MS/s capture gives 10 samples per clock cycle, which is adequate to decode data and to see skew between lines. A 25 MS/s capture gives only 2.5 samples per cycle, which risks misdecoding and cannot assess setup and hold margins.

#### Triggering on a logic analyzer

Logic analyzers have rich digital trigger capabilities:

- **Pattern trigger:** specific values on a set of channels (for example, address bus equals 0x4000 and write strobe low).
- **Edge and glitch trigger:** specific transitions, or a pulse narrower than a set width.
- **Sequence trigger:** multi-level (state A, then B, then C), possibly with counts or timeouts.
- **Protocol trigger:** trigger on a particular frame content, such as an I2C address NACK, a specific CAN identifier, or an SPI word value.
- **Counters and timers:** trigger after the Nth occurrence or if an event lasts longer than a time.
- **Storage qualification:** store only samples that match a condition (for example, only during chip select asserted), which extends effective capture time.
- **Cross-triggering:** link with a scope or CPU debugger so that one instrument's trigger starts the other.

Place the trigger position inside the buffer to retain **pre-trigger** history, since the root cause usually precedes the observable symptom.

#### Protocol decoding

Protocol decoders translate captured bits into higher-level information. Common decoders used in robotics and embedded work:

| Protocol | Signals | Typical debugging use |
| --- | --- | --- |
| UART / RS-232 / RS-485 | TX, RX (and DE for RS-485) | Check baud rate, framing errors, and driver enable timing |
| I2C | SCL, SDA | Check addressing, ACK and NACK, clock stretching, pull-up rise times |
| SPI | SCLK, MOSI, MISO, CS | Check mode (CPOL and CPHA), word size, chip-select timing, and data integrity with encoders, IMUs, and ADCs |
| CAN / CAN FD | CANH and CANL (via a transceiver, or the logic-level TX and RX) | Check IDs, data content, bit timing, error frames |
| LIN | Single wire | Frame decoding |
| I2S / PDM | Clock, word select, data | Audio and microphone arrays |
| 1-Wire, SWD, JTAG | Few signals | Debug port behavior and bring-up problems |
| Parallel buses, memory interfaces | Address, data, control | Timing of external memory and display interfaces |
| PWM and quadrature encoder (A, B, index) | Digital pulse trains | Verify duty cycles, dead time, encoder counts and direction |
| Fieldbus (EtherCAT, PROFINET, Ethernet) | Differential pairs | Usually need a dedicated protocol analyzer or network tap, not a plain logic analyzer |

[Inference] Decoder availability and the range of supported buses vary by instrument and software version, so consult the vendor documentation for the specific model.

**Decoder pitfalls:** an incorrect configuration (SPI mode, baud rate, polarity, bit order, word size) produces plausible but wrong decoded values. When the decoded data looks wrong, first verify the electrical capture (thresholds, sample rate) and the decoder settings, and then suspect the device.

### Oscilloscope vs. Logic Analyzer vs. MSO

| Aspect | Oscilloscope | Logic analyzer | Mixed-signal oscilloscope (MSO) |
| --- | --- | --- | --- |
| Measures | Voltage versus time (analog) | Digital high and low states | Both |
| Channels | 2 to 8 typical | 16 to hundreds | 2 to 4 analog plus 8 to 16 digital typical |
| Vertical information | Full waveform shape | Only logic state | Waveform on analog, state on digital |
| Memory depth | Moderate to deep (varies by model) | Typically deep on many channels | Moderate to deep |
| Best for | Signal integrity, noise, edges, power, analog and mixed faults | Bus transactions, many-signal timing, sequencing | Correlating analog events with digital behavior |
| Protocol decode | Available, mostly on a few channels | Extensive | Available on analog and digital channels |
| Typical cost class | Wide range | Wide range, including low-cost USB units | Between the two, depending on specifications |

**Choosing:** use a logic analyzer when you need many channels and long, decoded transactions, and an oscilloscope when signal quality, noise, analog behavior, or power are in question. An MSO is convenient when a fault involves interaction between an analog signal (such as a supply droop or sensor output) and digital activity.

[Inference] Low-cost USB logic analyzers are popular in robotics prototyping, but their sample rates, input thresholds, input protection, and analog front-end quality vary widely, so verify specifications against the bus speeds in use.

### Complementary Instruments

| Instrument | Use in robotics and automation |
| --- | --- |
| **Protocol analyzer / bus monitor** | Passive capture and decoding of CAN, CAN FD, LIN, USB, Ethernet, EtherCAT, with timestamps and error analysis |
| **Spectrum analyzer / EMI receiver** | Identify radiated and conducted emissions from motor drives and switching converters, pre-compliance checks |
| **Power analyzer / power meter** | Efficiency and power quality of drives, inverters, and supplies |
| **Source measure unit (SMU) and programmable supply** | Characterize current draw, battery behavior, brown-out thresholds |
| **Digital multimeter** | DC levels, continuity, resistance, low-frequency current |
| **Thermal camera and thermocouples** | Find hot spots in drives and power stages |
| **Function and arbitrary waveform generator** | Inject stimulus signals into sensors, encoders, and control inputs |
| **JTAG/SWD debug probe with trace** | CPU debugging, instruction trace (ETM), data trace, and event trace on embedded targets |
| **Time-domain reflectometer (TDR)** | Impedance discontinuities and cable faults |
| **Vector network analyzer** | Characterize high-speed channels, filters, and antennas |

### Robotics and Automation Use Cases

#### PWM and motor drive

- **Dead time verification:** on a half bridge, view the high-side and low-side gate signals (using differential or isolated probes for the high-side, since it floats with the switch node) to verify dead time prevents shoot-through. A logic analyzer on the controller's PWM outputs confirms what the firmware commanded, and the scope on the gate pins confirms what reached the power stage.
- **Switching waveform quality:** check drain-source ringing, gate drive overshoot, and Miller plateau behavior. Large ringing can stress devices and generate EMI.
- **Phase current:** use a current probe or shunt amplifier output to see the current ripple, ADC sampling points relative to PWM, and noise coupled into current sensing.
- **ADC trigger alignment:** probe a spare GPIO toggled at the ADC sample trigger alongside the PWM and the current sense signal, to confirm that the sampling occurs in the quiet part of the PWM cycle.

#### Encoders and position sensing

- **Quadrature encoder (A, B, Z):** capture on a logic analyzer to verify phase relationship (90 degrees), missing edges, and signal integrity. An oscilloscope shows noise, ringing, or slow edges on long cable runs, particularly with differential line drivers.
- **Absolute encoders (SSI, BiSS, SPI):** decode transactions to confirm clock frequency, data format, and CRC behavior, and use the scope to check cable-induced degradation at high clock rates.
- **Resolvers and analog sensors:** use the oscilloscope to verify the excitation amplitude, the sine and cosine outputs, and noise, and use FFT to locate interference.

#### Communication buses

- **CAN:** use a scope on CANH and CANL to check dominant and recessive levels, termination (the bus should measure about 60 Ω between CANH and CANL with power off when two 120 Ω terminations are present), reflections, and edge shape. Use a protocol analyzer or decoder to check IDs, error frames, and bus load.
- **I2C:** check pull-up values and rise times with a scope (slow rise times on high capacitance lines cause marginal bus operation), and use decode to find NACKs, stuck buses, and clock stretching.
- **SPI:** verify clock polarity and phase, chip select timing, and signal integrity with a scope at higher clock rates.
- **RS-485 and fieldbus physical layer:** check differential levels, termination, biasing, and driver enable timing (a driver that disables late or early corrupts the last or first bit).
- **EtherCAT and Ethernet:** use a network tap or protocol analyzer for frame-level analysis, and an oscilloscope only for physical layer issues.

#### Power integrity

- **Brown-out and reset:** capture the supply rail and the reset line together, triggered on the reset signal with long pre-trigger, to see whether a droop caused the reset.
- **Inrush and load transients:** measure when motors accelerate, relays switch, or radios transmit.
- **Ground bounce and shared return paths:** noise on logic ground during motor switching can cause false triggers and corrupted communications.
- **Battery systems:** use a slow time base or roll mode, plus an SMU or power analyzer for long-term profiles.

#### Safety-related signals

- **Safe torque off (STO) and safety outputs:** measure response time from the safety input transition to the removal of drive output, using a scope across the input and output. This provides timing evidence for the safe-state response time.
- **Dual-channel input discrepancy:** capture both channels of an emergency stop or guard interlock simultaneously to verify the skew and any test pulse patterns.
- **Watchdog and heartbeat lines:** a timeout trigger on the watchdog line catches missed kicks, and the timing of the output transition after the watchdog expires shows the reaction time.

[Inference] Measured response times from lab instruments serve as supporting evidence for safety validation, and the formal safety case still depends on the applicable standards, the measurement uncertainty, and worst-case conditions.

### Instrumenting Firmware for Hardware Debugging

Firmware can make hardware measurements much easier by exposing internal events on pins that instruments can capture.

**Techniques**

- **GPIO toggling as markers:** set a pin high at the entry of an interrupt handler or task and low at exit. A scope or logic analyzer then shows execution time, jitter, and period directly, with minimal overhead.
- **Multiple marker pins:** assign separate pins to the control loop, the ISR, and the communication handler to see their overlap and preemption.
- **Pulse-coded or bit-banged debug bus:** output a few bits on spare pins or a debug DAC to expose internal state (such as a mode value) to a logic analyzer.
- **Debug DAC or PWM-to-RC output:** convert an internal variable (for example, a current command or estimated velocity) to an analog voltage that a scope can display alongside real signals.
- **Timer capture and cycle counters:** for sub-microsecond accuracy inside the MCU, and then cross-check against an external instrument.

**Example: GPIO marker macros for timing analysis (C)**

```c
#include <stdint.h>

/* Platform-specific register access, adapt to the target MCU. */
extern volatile uint32_t *const GPIO_SET;    /* writing 1 to a bit sets the pin   */
extern volatile uint32_t *const GPIO_CLEAR;  /* writing 1 to a bit clears the pin */

#define DBG_PIN_ISR_CURRENT   (1u << 3)   /* marker for current-loop ISR   */
#define DBG_PIN_CTRL_VELOCITY (1u << 4)   /* marker for velocity loop task */
#define DBG_PIN_COMMS         (1u << 5)   /* marker for comms handler      */

#ifdef ENABLE_HW_DEBUG_MARKERS
  #define DBG_HIGH(mask) (*GPIO_SET   = (mask))
  #define DBG_LOW(mask)  (*GPIO_CLEAR = (mask))
#else
  #define DBG_HIGH(mask) ((void)0)
  #define DBG_LOW(mask)  ((void)0)
#endif

void current_loop_isr(void)
{
    DBG_HIGH(DBG_PIN_ISR_CURRENT);

    /* read ADC, run current controller, update PWM compare registers */

    DBG_LOW(DBG_PIN_ISR_CURRENT);
}

void velocity_loop_task(void)
{
    DBG_HIGH(DBG_PIN_CTRL_VELOCITY);

    /* run velocity controller */

    DBG_LOW(DBG_PIN_CTRL_VELOCITY);
}
```

**What you observe:** on a logic analyzer or scope with these pins and the PWM output, the pulse width of each marker is that routine's execution time, the spacing is its period, and any overlap shows preemption. Jitter in the rising edge relative to the PWM reveals scheduling latency. The marker overhead (a couple of register writes) is small but not zero, and the extra I/O timing depends on the MCU's bus and write-buffer behavior, so verify it on the target.

**Guidelines**

- Compile the markers out of safety-certified production builds, or confirm that they do not change timing or interact with safety functions.
- Reserve spare pins during hardware design (test points and a debug header) so that instrumentation remains possible without rework.
- Beware that toggling pins can inject noise into sensitive analog circuits, particularly on shared grounds.

### Hardware Design for Debuggability

- Place **test points** on supply rails, reset, clocks, critical enable and fault lines, and bus signals, with a nearby ground point for a short probe ground.
- Provide a **standard debug header** (SWD or JTAG, plus trace where available) and a UART console.
- Use series resistors or dedicated tap points on lines that are hard to probe without altering them.
- Include **current-sense resistors or jumpers** on supply branches so that current can be measured.
- Document pin assignments, test points, and expected waveforms in the board bring-up guide, with reference captures of healthy signals.
- Avoid placing test points that create stubs on high-speed lines, and keep probe-point stubs short.

### Practical Debugging Workflow

```mermaid
flowchart TD
    A["1. Define the symptom and make it reproducible"] --> B["2. Form a hypothesis from schematic and firmware"]
    B --> C["3. Choose the instrument and signals to probe"]
    C --> D["4. Set up: probes compensated, grounds short, thresholds and rates set"]
    D --> E["5. Trigger on the symptom with pre-trigger history"]
    E --> F["6. Capture and compare with expected and datasheet timing"]
    F --> G{"Hypothesis confirmed?"}
    G -->|"No"| B
    G -->|"Yes"| H["7. Fix hardware or firmware"]
    H --> I["8. Re-measure under worst-case conditions and record reference captures"]
```

**Detail**

1. **Make it reproducible.** Identify conditions that trigger the fault (temperature, load, speed, supply voltage, cable length, specific commands). An intermittent fault needs a trigger that can catch it, plus enough memory to keep history.
2. **Hypothesize.** Compare the schematic, datasheet timing diagrams, and firmware configuration, then decide what signals would differ if the hypothesis were true.
3. **Probe minimally and correctly.** Fewer, well-chosen signals with correct probing beat many poorly probed ones.
4. **Check the instrument first.** Verify probe compensation, attenuation setting (1x versus 10x), channel coupling, thresholds, and that the trigger source is the intended channel. Many "mysteries" are measurement set-up errors.
5. **Use cross-correlation.** Capture the firmware marker pin together with the hardware symptom to link code to physical behavior.
6. **Compare against specifications.** Check setup and hold, minimum pulse width, input thresholds ($V_{IH}$ and $V_{IL}$), supply tolerances, and maximum rise time against the device datasheets.
7. **Re-test after the fix** over the full range of conditions and keep annotated reference captures for regression and future bring-up.

### Worked Example: Intermittent SPI Encoder Read Errors

**Scenario (illustrative):** a joint controller reads a 14-bit absolute encoder over SPI at 8 MHz. Occasionally the position reading jumps by a large value, causing a following-error fault. The software logs show a valid-looking transaction every time.

**Approach**

1. **Logic analyzer, 8 channels at 100 MS/s** on SCLK, MOSI, MISO, CS, and a firmware marker GPIO that is raised when the read function starts. Decode as SPI (confirm mode, word size, bit order). Trigger on the marker with pre-trigger.
2. **Observation:** in good transactions, MISO transitions are stable well before each rising SCLK edge. In bad transactions, a MISO bit transition occurs very close to the sampling edge. The decoded data shows the error in one bit position, producing the jump.
3. **Scope on SCLK and MISO** (active probes, short grounds) at the encoder connector and at the MCU pin. At the MCU, the MISO edge is slow and shows ringing, and the edge arrives late relative to the SCLK edge, which erodes the setup margin. The signal path is a 2 m cable without a series termination.
4. **Cross-check against the datasheet:** the encoder's clock-to-data output delay plus the cable propagation delay and the slow edge exceed the half-period budget at 8 MHz.

At 8 MHz the clock period is 125 ns and the half-period is 62.5 ns. The setup margin on a sampling edge placed half a period after the data transition is:

$$t_{margin} = \frac{T_{SCLK}}{2} - \left(t_{co} + t_{prop} + t_{slew}\right) - t_{setup}$$

where $t_{co}$ is the encoder's clock-to-output delay, $t_{prop}$ is the round-trip propagation delay (cable), $t_{slew}$ is the extra delay from the slow edge reaching the receiver threshold, and $t_{setup}$ is the MCU input setup time. When $t_{margin}$ approaches or goes below zero (including temperature and supply variation), occasional bit errors appear.

**Resolution options:** lower the SPI clock, use the MCU's sampling-delay or late-sample feature if available, add proper line termination or a differential transceiver (for example RS-422 based) for the cable run, improve the cable and grounding, or add a firmware CRC or double-read check with a retry. After the fix, repeat the capture across temperature, supply voltage, and cable configurations.

**Lesson:** the logic analyzer located the failing bit and its timing, and the oscilloscope explained the cause (signal integrity). Neither instrument alone would have been as efficient.

### Automating Instruments

Modern bench instruments accept remote commands, typically using **SCPI** (Standard Commands for Programmable Instruments) over USB, LAN (VXI-11 or raw sockets), or GPIB. Automation lets tests run unattended, capture rare events overnight, and produce reproducible measurement records for regression and validation.

**Example: capturing a single-shot oscilloscope waveform and measuring pulse width (Python with PyVISA)**

```python
from __future__ import annotations

import time

import pyvisa

# Command names below follow common SCPI conventions. Exact commands, argument
# forms, and measurement names differ between vendors and models, so check the
# programming manual for the instrument in use.


def open_scope(resource: str) -> pyvisa.resources.MessageBasedResource:
    rm = pyvisa.ResourceManager()
    scope = rm.open_resource(resource)
    scope.timeout = 10_000          # ms
    scope.read_termination = "\n"
    scope.write_termination = "\n"
    return scope


def configure_single_shot(scope, channel: int, level_v: float, timebase_s: float) -> None:
    scope.write("*RST")
    scope.query("*OPC?")
    scope.write(f":CHANnel{channel}:DISPlay ON")
    scope.write(f":TIMebase:SCALe {timebase_s}")
    scope.write(":TRIGger:MODE EDGE")
    scope.write(f":TRIGger:EDGE:SOURce CHANnel{channel}")
    scope.write(f":TRIGger:EDGE:LEVel {level_v}")
    scope.write(":TRIGger:EDGE:SLOPe POSitive")


def arm_and_wait(scope, timeout_s: float = 30.0) -> bool:
    scope.write(":SINGle")
    deadline = time.monotonic() + timeout_s
    while time.monotonic() < deadline:
        status = scope.query(":TRIGger:STATus?").strip()
        if status in ("STOP", "STOPPED"):
            return True
        time.sleep(0.1)
    return False


def read_pulse_width(scope, channel: int) -> float:
    return float(scope.query(f":MEASure:PWIDth? CHANnel{channel}"))


if __name__ == "__main__":
    scope = open_scope("TCPIP0::192.168.1.50::INSTR")
    print("Connected:", scope.query("*IDN?"))
    configure_single_shot(scope, channel=1, level_v=1.5, timebase_s=1e-6)
    if arm_and_wait(scope):
        print(f"Pulse width: {read_pulse_width(scope, 1) * 1e6:.3f} us")
    else:
        print("No trigger within timeout")
    scope.close()
```

**Notes**

- The SCPI strings are illustrative and **model-dependent**. Consult the instrument's programming guide, and do not assume that the commands and measurement keywords work on another vendor's scope.
- For automated regression testing, store raw waveform data and instrument settings (the setup file) with each result, so that measurements can be audited and reproduced.
- Open-source tooling such as **sigrok/PulseView** supports many low-cost logic analyzers and offers decoders and a CLI for scripted captures, and instrument vendors provide their own SDKs. Verify device support for a specific model.

### Safety Considerations

- **Electrical hazard:** motor drives, DC buses, and mains-powered supplies can carry lethal voltages and stored energy. Use rated probes and correct measurement categories, wait for bus capacitors to discharge, and follow the organization's electrical safety procedures.
- **Do not defeat protective earth:** use isolation methods instead of floating the scope.
- **Moving machinery:** debugging a robot while it is powered may expose people to unexpected motion. Use lockout and tagout procedures, safe limited speeds, enabling devices, and physical guarding while probing.
- **Probe and instrument ratings:** exceeding the maximum input voltage, differential voltage, or common-mode range can damage instruments or cause injury.
- **Intrusive instrumentation:** probes and debug connections alter circuits. On safety-related signals, any modification during validation must be documented, and the system re-verified without the instrumentation.
- **ESD and handling:** observe electrostatic discharge precautions when probing sensitive boards.
- **Bench-only code:** debug markers, test modes, or disabled safeguards used during measurement must not reach production.

### Common Pitfalls

- **Insufficient bandwidth or sample rate:** a 100 MHz scope hides fast edge details and glitches, and a slow logic analyzer misses short pulses or misdecodes a bus.
- **Wrong probe setting:** a 10x probe with the scope set to 1x (or the reverse) gives a tenfold amplitude error.
- **Uncompensated probe or long ground lead:** produces false ringing, overshoot, or rounded edges.
- **Aliasing from low sample rates:** produces misleading waveforms and frequency readings. Check with a faster time base.
- **Triggering on the wrong signal or level:** the display appears stable but shows an unrelated event, or the fault is never captured.
- **Ignoring pre-trigger history:** the trigger fires on the symptom, while the cause occurred earlier.
- **Mismatched logic thresholds:** a logic analyzer threshold set for 3.3 V while the target runs at 1.8 V gives unreliable results.
- **Shared ground errors:** a ground clip placed on a noisy or non-reference node, or on a floating circuit, produces false readings and can damage equipment.
- **Misconfigured protocol decoders:** wrong SPI mode, baud rate, or bit order yields plausible but incorrect values.
- **Measurement perturbation:** probe capacitance or ground connection changes the behavior of the circuit (a fault that disappears when probed often indicates a marginal signal-integrity or timing problem).
- **Relying on screen averages:** averaging and persistence can hide rare glitches, so use peak detect, envelope, or segmented capture when hunting intermittent faults.
- **Single-ended probing of high-side or high-voltage signals:** causes errors or hazards. Use differential or isolated probes.
- **Unsynchronized current and voltage probes:** probe skew produces wrong power and loss figures. Deskew before computing power.
- **Overlooking firmware causes:** hardware instruments show the pins, so confirm with markers whether the fault originated in firmware timing, configuration, or the physical layer.
- **Not saving the setup and captures:** results cannot be reproduced or compared with later revisions.

### Verification and Validation Checklist

- The instrument bandwidth, sample rate, memory depth, and resolution were selected for the signals measured (including a margin over the signal's significant frequency content).
- Probes are rated for the voltage and category, compensated, set to the correct attenuation, and connected with short ground paths.
- Floating or high-voltage circuits are measured with differential or isolated probes, and the scope's protective earth is intact.
- Logic analyzer thresholds match the logic family, and the sample rate gives sufficient timing resolution for the fastest signals of interest.
- Triggers, pre-trigger position, and acquisition modes are suited to the event being captured, and intermittent faults use modes that preserve glitches.
- Protocol decoder settings (mode, baud rate, polarity, word size) are verified against the device and bus configuration.
- Measurements are compared against datasheet limits (thresholds, setup and hold, minimum pulse width, supply tolerance, rise time).
- Voltage and current probes are deskewed before power or loss calculations.
- Timing and response measurements for safety functions are recorded with setup, conditions, and uncertainty, and the instrumentation effect on the circuit is assessed.
- Captures, settings files, and instrument calibration status are archived with the test record.
- Debug markers and test hooks are removed or confirmed harmless in release builds.
- The fix is re-verified over temperature, supply, load, and cable variation, not only at the nominal condition.

**Key Points**

- Oscilloscopes show analog waveform fidelity (levels, edges, noise, power integrity), and logic analyzers capture many digital channels with deep memory and protocol decoding. A mixed-signal oscilloscope combines both for correlating analog and digital events.
- Bandwidth, sample rate, memory depth, and ADC resolution determine what a scope can reveal. Choose bandwidth at least 3 to 5 times the signal's significant frequency content, with the edge estimate $f_{knee} \approx 0.5/t_r$.
- A logic analyzer's timing resolution is limited by its sample rate. It reports logic state only, so signal-integrity faults need a scope.
- Probing is part of the measurement: use compensated probes, short ground springs, differential or isolated probes for floating signals, and never defeat the protective earth.
- Triggering with pre-trigger history is the main technique for catching intermittent faults, since the cause usually precedes the symptom.
- Firmware GPIO markers link software events to hardware waveforms and provide low-overhead timing measurement of ISRs, control loops, and communication handlers.
- Complementary instruments (protocol analyzers, spectrum analyzers, power analyzers, current probes, SMUs, trace probes) address buses, emissions, power, and CPU-level behavior.
- Automation through SCPI and open-source tooling supports reproducible, unattended measurements, with command details depending on the instrument.
- Lab measurements support safety validation as evidence, and they must be documented with conditions, uncertainty, and an assessment of the instrumentation's effect on the circuit.

**Conclusion**

Hardware debugging instruments close the gap between what software believes is happening and what the electrical system actually does. In robotics and automation, where motor drives, encoders, fieldbuses, and safety circuits interact with real-time firmware, a disciplined measurement approach is essential: choose the instrument and specifications that match the signal, probe carefully, trigger on the symptom while retaining pre-trigger history, correlate firmware markers with physical waveforms, and compare results against datasheets and requirements. Combining an oscilloscope for signal and power integrity with a logic analyzer for bus-level sequencing, supported by design-for-debug practices, automated capture, and careful safety procedures, turns intermittent and hard-to-reproduce hardware faults into measurable, explainable, and fixable problems.

**Related Topics**

- Oscilloscope probing techniques, compensation, and de-embedding
- Signal integrity: reflections, termination, crosstalk, and eye diagrams
- Power integrity and decoupling measurement
- Motor drive measurement: dead time, switching loss, current sensing
- Protocol analysis for CAN, CAN FD, EtherCAT, and industrial Ethernet
- JTAG/SWD debugging and embedded instruction trace (ETM, ITM, SWO)
- RTOS trace tools and software timing analysis
- SCPI instrument automation and PyVISA test frameworks
- sigrok and PulseView for open-source logic analysis
- EMC pre-compliance testing with spectrum analyzers and near-field probes
- Measurement uncertainty and instrument calibration
- Safe lab practices for powered robotic systems (lockout and tagout, enabling devices)
- Design for test and debuggability in robotics PCBs