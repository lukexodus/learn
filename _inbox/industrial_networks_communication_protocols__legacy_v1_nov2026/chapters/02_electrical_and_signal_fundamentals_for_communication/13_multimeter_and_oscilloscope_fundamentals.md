## Multimeter and Oscilloscope Fundamentals


The **digital multimeter (DMM)** and the **oscilloscope** are the two primary instruments for diagnosing the physical layer of industrial networks. A DMM measures steady or slowly varying quantities (DC and RMS voltage, current, resistance, continuity, capacitance, frequency) and produces a single numeric reading. An oscilloscope displays voltage as a function of time, so it reveals waveform shape, timing, amplitude, noise, reflections, and transients that a DMM averages away. Used together, they verify supply rails, cable integrity, termination, bus idle levels, signal quality, and noise coupling on links such as 4–20 mA loops, RS-485, CAN, PROFIBUS, and Industrial Ethernet.

### 1. Measurement Fundamentals

#### 1.1 Accuracy, Resolution, and Uncertainty

| Term | Definition |
| --- | --- |
| **Resolution** | The smallest change the instrument can display (for example 1 mV on a 6.000 V range) |
| **Accuracy** | Closeness of the reading to the true value, usually stated as ±(% of reading + counts) for DMMs |
| **Precision (repeatability)** | Agreement between repeated measurements of the same quantity |
| **Counts** | The number of distinct display values. A 6000-count meter displays up to 5999 |
| **Digits** | A "4½-digit" meter has four full digits plus a leading digit that is 0 or 1 |
| **Range** | The full-scale span selected, either manually or by auto-ranging |
| **Input impedance** | The load the instrument places on the circuit |
| **Bandwidth** | The highest frequency at which the instrument maintains its stated accuracy |

A typical DMM accuracy specification reads ±(0.5% of reading + 3 counts). The uncertainty is:

$$U = \frac{p}{100}\times\text{Reading} + n\times\text{Resolution}$$

**Example:** a 6000-count meter on the 6.000 V range (resolution 1 mV) reads 5.000 V with accuracy ±(0.5% + 3 counts):

$$U = 0.005\times5.000 + 3\times0.001 = 0.025 + 0.003 = 0.028\ \text{V}$$

so the true value lies between 4.972 V and 5.028 V.

#### 1.2 Signal Quantities

For a periodic voltage $v(t)$ with period $T$:

$$V_{avg} = \frac{1}{T}\int_0^T v(t)\,dt,\qquad V_{RMS} = \sqrt{\frac{1}{T}\int_0^T v^2(t)\,dt}$$

The **crest factor** is $CF = V_{peak}/V_{RMS}$ and the **form factor** is $FF = V_{RMS}/V_{avg,rectified}$.

| Waveform | Crest factor | RMS (peak amplitude $V_p$) |
| --- | --- | --- |
| Sine | $\sqrt{2}\approx1.414$ | $V_p/\sqrt{2}$ |
| Square (50% duty) | 1 | $V_p$ |
| Triangle | $\sqrt{3}\approx1.732$ | $V_p/\sqrt{3}$ |
| Narrow pulse train (duty $D$) | $1/\sqrt{D}$ | $V_p\sqrt{D}$ |

#### 1.3 Loading and Source Impedance

A meter with input resistance $R_{in}$ measuring a source with Thévenin resistance $R_s$ reads:

$$V_{measured} = V_{source}\cdot\frac{R_{in}}{R_{in}+R_s}$$

**Example:** a 10 MΩ DMM measuring a 1 MΩ source gives an error of $1/(10+1)\approx9.1\%$ low. A high-impedance node (for example a floating RS-485 line with a bias network of several kΩ) can be altered by a meter whose input impedance is too low, and the loading is worse on an analog (moving-coil) meter.

**Key Points**

- State uncertainty from both percentage and count terms. At low readings, the count term dominates.
- Instrument loading changes the quantity being measured. Compare $R_{in}$ with the circuit impedance.
- The waveform must be known before choosing the instrument mode, because RMS conversion methods differ in their validity.

### 2. Digital Multimeter

#### 2.1 Architecture

A DMM conditions the input (attenuator, shunt, or ohms source), converts it with an analog-to-digital converter (ADC), and displays the result.

```mermaid
flowchart LR
    IN["Input jacks<br/>V, Ω, A, COM"] --> SW["Function / range<br/>selector"]
    SW --> CON["Signal conditioning<br/>divider, shunt, current source,<br/>AC converter"]
    CON --> ADC["ADC<br/>(dual-slope or sigma-delta)"]
    ADC --> MCU["Microcontroller<br/>math, hold, min/max"]
    MCU --> DSP["Display"]
```

- **Voltage input:** a resistive divider (typically 10 MΩ total on DC voltage ranges) scales the input into the ADC's range.
- **Current input:** a low-value shunt resistor converts current to voltage. The meter measures the drop, called the **burden voltage**.
- **Resistance (ohms):** the meter forces a small known current through the unknown resistor and measures the voltage across it (two-wire method).
- **AC conversion:** a true-RMS converter or an averaging rectifier precedes the ADC.

#### 2.2 Core Measurement Functions

| Function | Method | Notes |
| --- | --- | --- |
| **DC voltage** | Divider then ADC | Highest accuracy of the voltage modes |
| **AC voltage** | AC coupling then RMS conversion | Bandwidth often limited to a few kHz (check the specification) |
| **DC current** | Shunt resistor, meter in series | Fuse-protected, with separate input jack |
| **AC current** | Shunt plus AC conversion, or clamp transducer |  |
| **Resistance** | Forced current, measure voltage | Circuit must be de-energized |
| **Continuity** | Resistance below a threshold (often tens of ohms) triggers a beeper | Quick check for opens and shorts |
| **Diode test** | Forward current, display forward voltage | Silicon junction reads about 0.5 to 0.7 V |
| **Capacitance** | Charge or discharge timing | Discharge capacitors before measurement |
| **Frequency / duty cycle** | Counts threshold crossings | Needs enough amplitude and a clean edge |
| **Min/Max/Avg and Hold** | Records extremes | Min/max capture is slow (hundreds of ms), so it misses short transients unless a fast "peak" mode exists |

#### 2.3 True-RMS vs Average-Responding

- An **average-responding** meter rectifies the input, takes the average, and scales it by the sine form factor (1.111) to display RMS. It is accurate **only for pure sine waves**.
- A **true-RMS** meter computes the root-mean-square of the actual waveform, so it is correct for non-sinusoidal signals (PWM, VFD outputs, distorted mains), within its stated **crest factor** and **bandwidth** limits.

**Example:** a 5 V peak symmetric square wave has a true RMS of 5.00 V. An average-responding meter rectifies it to an average of 5 V and multiplies by 1.111, so it displays 5.56 V, an error of +11%.

Check two specifications for true-RMS meters: the **maximum crest factor** (commonly 3:1 at full scale, higher at lower input levels) and whether the reading is **AC-coupled** (the DC component is removed) or **AC+DC**. Measurements of VFD outputs also need a meter with a **low-pass filter** mode, because the PWM carrier harmonics exceed the bandwidth and produce unreliable readings without it [Inference: behavior depends on the model].

#### 2.4 Measuring Current

**Series (in-line) measurement.** The meter breaks the circuit and inserts its shunt, so the **burden voltage** reduces the voltage available to the load:

$$V_{burden} = I\cdot R_{shunt}$$

**Example:** on the 400 mA range a meter might have a 1 Ω shunt (value depends on the model). A 20 mA loop measured through this range gives $V_{burden} = 0.02\times1 = 20\ \text{mV}$, which is small. On a 10 A range with a 10 mΩ shunt, a 10 A current drops 100 mV. In a **4–20 mA loop**, the meter adds series resistance, so verify that the loop supply voltage still covers the loop's compliance voltage with the burden added.

**Clamp meters.** A clamp transducer measures the magnetic field around a conductor, so it does not break the circuit and presents no burden. AC clamps use a current transformer. DC (Hall-effect) clamps measure DC and AC. For milliampere-level measurements, specialized mA clamps or "loop calibrators with mA measurement" are used. Clamping around a cable with both go and return conductors gives zero (the fields cancel), unless the intent is to measure **common-mode current**.

**Fuse safety.** Current input jacks are fused. Placing the meter in current mode across a voltage source (a common error) shorts the source through the shunt and blows the fuse or damages the meter. Use only fuses of the specified rating and breaking capacity.

#### 2.5 Measuring Resistance

- Always measure resistance with the circuit **de-energized**, and discharge capacitors first.
- Parallel paths in a circuit alter the reading. Isolate the component where possible.
- The two-wire method includes the lead resistance (typically 0.1 to 0.5 Ω), which matters at low values. Use the meter's **relative (REL/Δ)** mode to subtract it.
- The test voltage of a resistance range may forward-bias semiconductor junctions and mislead readings in-circuit.

**Four-wire (Kelvin) measurement.** Separate force and sense leads eliminate lead resistance, and are used for milliohm bonding checks. A dedicated milliohm meter or a 4-wire-capable bench DMM is used to verify shield and bonding connections (see grounding and bonding practice).

**Termination check for a differential bus.** With power off, the resistance between the A and B lines of an RS-485 or CAN bus having two 120 Ω terminators is about 60 Ω. A reading near 120 Ω means one terminator is missing, and a reading near 40 Ω suggests three terminators (or extra loading). An open circuit (very high resistance) means no termination or a broken cable. Interpretation is subject to transceiver input impedance and bias networks, which add parallel paths [Inference: values are nominal, with practical tolerance].

#### 2.6 Measuring DC and AC Voltage on Networks

- **RS-485 idle state:** a biased, terminated bus typically shows A–B differential of at least +200 mV (idle high, per the receiver threshold) when no driver is active. A near-zero idle differential suggests missing biasing, and the line state is then undefined.
- **CAN idle (recessive):** CANH and CANL both near 2.5 V (differential about 0 V). Dominant state: CANH about 3.5 V and CANL about 1.5 V (differential about 2 V). A DMM shows an average because the bus is active, so use an oscilloscope to see the actual levels.
- **4–20 mA loops:** measure loop current in series, or measure the voltage across a known sense resistor (for example 250 Ω gives 1 to 5 V).
- **24 V DC supply:** measure at the load under load conditions, because a supply that reads correct unloaded can sag under load through a bad connector or undersized wire.

#### 2.7 Frequency, Bandwidth, and Averaging Limits

A DMM's AC bandwidth is typically from tens of Hz to tens of kHz, and its measurement is an average over many cycles. It **cannot** show:

- Noise bursts and transient spikes
- Ringing and reflections
- Duty cycle variation within a single cycle
- High-frequency noise riding on a DC level (it averages out, or is filtered by the meter's AC coupling)

Use an oscilloscope for these.

#### 2.8 Specialized Network Test Instruments (Related)

A DMM does not decode protocols. Related tools include a **loop calibrator** (sources and measures 4–20 mA, powers loops), a **cable tester/certifier** (continuity, wiremap, attenuation, NEXT), a **protocol analyzer**, and a **PROFIBUS or CAN bus tester**, which measure signal levels, termination, and bus quality directly.

#### 2.9 DMM Safety: Categories and Ratings

DMMs are rated by **overvoltage installation category (CAT)** under IEC 61010-1, which defines the transient withstand capability according to where on the electrical system it is used.

| Category | Typical location | Examples |
| --- | --- | --- |
| **CAT I** | Protected electronic circuits, not connected directly to mains | Low-energy electronics |
| **CAT II** | Single-phase receptacle-connected loads | Appliances, plug-in equipment |
| **CAT III** | Building distribution | Distribution boards, motors, fixed installation wiring |
| **CAT IV** | Origin of the installation | Service entrance, utility meter, outdoor lines |

A rating such as **CAT III 600 V** states both the category and the maximum working voltage. Select a meter whose category equals or exceeds the point of measurement, and use probes and leads rated the same or higher.

Safe practice:

- Inspect leads and the meter for damage before use.
- Verify the meter on a known live source before and after measuring a circuit to confirm it works (the "live–dead–live" method).
- Keep fingers behind probe finger guards, use one hand where practical, and wear appropriate personal protective equipment.
- Never measure resistance or continuity on an energized circuit.
- Use the correct jack for the function, and never select current mode across a voltage source.
- Follow the site's lockout/tagout and arc-flash procedures.

**Key Points**

- A DMM gives an accurate average or RMS value, but it hides waveform detail.
- Use true-RMS for non-sinusoidal signals, and check crest factor and bandwidth limits.
- Measure current in series (with burden voltage) or with a clamp, and never in current mode across a source.
- Category rating (CAT) and the working voltage rating determine where the meter can be used safely.

### 3. Oscilloscope Fundamentals

#### 3.1 What an Oscilloscope Does

An oscilloscope samples a voltage at regular time intervals, stores the samples, and plots voltage on the vertical axis against time on the horizontal axis. A **trigger** system starts each acquisition at a defined point on the signal so repetitive waveforms display stably.

#### 3.2 Architecture of a Digital Oscilloscope

```mermaid
flowchart LR
    P["Probe"] --> AT["Input attenuator<br/>and coupling (AC/DC/GND)"]
    AT --> AMP["Vertical amplifier<br/>and bandwidth filter"]
    AMP --> ADC["ADC<br/>sample clock"]
    ADC --> MEM["Acquisition memory"]
    TRG["Trigger system"] --> MEM
    AMP --> TRG
    MEM --> PROC["Processing<br/>(math, FFT, decode)"]
    PROC --> DISP["Display"]
```

| Block | Function |
| --- | --- |
| **Probe** | Connects the circuit to the instrument with minimal loading and, usually, attenuation |
| **Attenuator and coupling** | Selects the vertical scale. Couples the signal as DC, AC (blocks the DC component), or GND (reference) |
| **Vertical amplifier** | Scales the signal to the ADC range and limits bandwidth |
| **ADC** | Converts voltage to digital values, typically 8 bits (256 levels) in general-purpose scopes, and 10 to 16 bits in high-resolution models |
| **Acquisition memory** | Stores samples. Its depth sets the maximum record length |
| **Trigger** | Decides when to capture, aligning repetitive waveforms |
| **Display and processing** | Draws the waveform, computes measurements, applies math, FFT, and protocol decode |

#### 3.3 Key Specifications

##### Bandwidth

Bandwidth is the frequency at which a sine wave is attenuated by 3 dB, to 70.7% of its true amplitude. A scope's rise time follows approximately:

$$t_{r,scope}\approx\frac{0.35}{BW}\quad(\text{for a Gaussian response, 10\% to 90\%})$$

The measured rise time combines the signal's true rise time with the instrument's:

$$t_{r,measured}=\sqrt{t_{r,signal}^2+t_{r,scope}^2+t_{r,probe}^2}$$

**Example:** a 100 MHz scope has $t_r \approx 3.5\ \text{ns}$. A signal with a 5 ns true rise time measures as $\sqrt{5^2+3.5^2}\approx6.1\ \text{ns}$, about 22% slower than the true value. The usual guidance is to choose a scope with bandwidth of at least **3 to 5 times** the highest frequency component of interest, so amplitude error is within about 3%, which corresponds to roughly a 5× rule for digital edges (using the knee frequency $f_{knee}\approx0.35/t_r$) [Inference: rules of thumb].

**Example for industrial buses:** a 100BASE-TX Ethernet signal has edges of about 3 ns, so $f_{knee}\approx117\ \text{MHz}$, and a 500 MHz scope is appropriate. RS-485 at 12 Mbit/s with 10 ns edges has $f_{knee}\approx35\ \text{MHz}$, and a 200 MHz scope is comfortable. CAN at 1 Mbit/s with 50 to 100 ns edges needs 50 to 100 MHz bandwidth.

##### Sample Rate

The sample rate $f_s$ (in samples per second) must satisfy the **Nyquist criterion** for the highest frequency of the signal:

$$f_s > 2 f_{max}$$

For waveform shape fidelity, a practical sample rate is **4 to 5 times** the scope bandwidth (or more). The **real-time sample rate** is the actual sampling rate in single acquisitions. **Equivalent-time sampling** reconstructs a repetitive signal from many triggers and gives higher effective rates for repetitive signals only.

**Aliasing.** If the sample rate is too low relative to the signal, high-frequency content appears falsely at a lower frequency. Aliasing is recognized by an unstable or unexpectedly slow waveform that changes when the time base is changed. Avoid it by raising the sample rate (a faster time/div setting, up to the instrument's maximum), or by using a longer record length.

##### Memory Depth

$$\text{Capture time} = \frac{\text{Record length (samples)}}{f_s}$$

**Example:** a 1 Mpts record at 1 GS/s captures 1 ms. To capture 100 ms of a slow serial frame at the same rate would need 100 Mpts. If memory is insufficient, the scope automatically lowers the sample rate as the time base slows, so check the sample rate displayed when zooming out.

##### Vertical Resolution

An 8-bit ADC divides the full vertical range into 256 levels. With 8 vertical divisions, each level is $1/32$ of a division. **High-resolution mode** and averaging can improve effective resolution, and 12-bit scopes help with small signals riding on large offsets.

**Example:** measuring a 10 mV noise ripple on a 24 V rail requires a scale of 20 mV/div with AC coupling or a large offset, instead of 5 V/div where the ripple occupies less than one vertical ADC step.

##### Other Specifications

| Specification | Meaning |
| --- | --- |
| **Channels** | Number of simultaneous inputs (2 or 4 typical). Isolated-channel scopes have a floating reference per channel |
| **Input impedance** | Typically 1 MΩ in parallel with about 10 to 20 pF, with selectable 50 Ω on higher-bandwidth models |
| **Maximum input voltage** | Rated for the scope and for each probe. Exceeding it can damage the instrument |
| **Rise time** | Fastest edge the instrument can reproduce |
| **Waveform update rate** | Number of waveforms captured per second. A high rate improves the chance of catching infrequent glitches |
| **Trigger types** | Edge, pulse width, runt, slew rate, timeout, window, pattern, serial-protocol |
| **Math and analysis** | FFT, add/subtract, integration, histograms, jitter, eye diagram, mask testing |
| **Serial decode** | UART, SPI, I²C, CAN, LIN, and others, depending on options |

#### 3.4 Vertical, Horizontal, and Trigger Controls

##### Vertical System

- **Volts/div** sets the vertical scale.
- **Position/offset** shifts the waveform to use the screen range. Offset can be applied digitally to shift the signal.
- **Coupling:** DC passes the DC component and the AC component. AC blocks the DC through a series capacitor, with a low-frequency cutoff typically around 10 Hz. GND grounds the input to show the zero reference.
- **Bandwidth limit** filters high-frequency noise (commonly to 20 MHz) for cleaner display of lower-frequency signals.
- **Invert** flips the waveform. **Probe attenuation setting** must match the probe (1×, 10×, 100×), so the displayed volts per division and measurements are scaled correctly.

##### Horizontal System

- **Time/div** sets the time scale. Total acquisition window = time/div × number of horizontal divisions (usually 10).
- **Delay (horizontal position)** moves the trigger point relative to the screen center, so pre-trigger and post-trigger events are visible.
- **Zoom (window)** expands a section of a long record for detail.
- **Acquisition modes:** Normal (sample), Peak detect (captures narrow glitches when the sample rate drops), Average (reduces random noise on repetitive signals), High-resolution (boxcar averaging of oversamples), and Roll/Scan for slow signals.

##### Trigger System

A stable display needs a correct trigger. Main parameters:

| Parameter | Description |
| --- | --- |
| **Source** | Channel (or external input, or line) providing the trigger |
| **Type** | Edge, pulse width, runt, serial pattern, and others |
| **Level** | Voltage at which the trigger occurs |
| **Slope** | Rising or falling edge |
| **Mode** | Auto (displays a trace even without a valid trigger), Normal (displays only when triggered), Single (captures one event and stops) |
| **Holdoff** | Time after a trigger during which new triggers are ignored. Used on complex repetitive waveforms such as bursts and serial frames |
| **Coupling** | DC, AC, high-frequency reject, low-frequency reject, noise reject |

**Trigger on infrequent events.** To catch an intermittent error on a fieldbus, use Normal or Single mode with a trigger on a **pulse width**, **runt**, **glitch**, or **serial pattern** (for example an error frame on CAN, or an idle level violation on RS-485).

**Example (catching a runt pulse):** set a runt trigger with low threshold 0.8 V and high threshold 2.0 V on a 3.3 V logic signal, and the scope triggers on pulses that rise above 0.8 V but fail to reach 2.0 V.

#### 3.5 Probes

##### Passive Probes

A **10× passive probe** is the standard accessory. It includes a 9 MΩ series resistor that combines with the scope's 1 MΩ input to form a 10:1 divider, and a small parallel compensation capacitor that makes the divider flat over frequency.

- **Input impedance:** about 10 MΩ in parallel with about 10 to 15 pF (at the probe tip), a lighter load than a 1× probe.
- **Attenuation:** the signal is reduced to 1/10, and the scope displays the scaled value when the probe-attenuation setting is 10×.
- **Compensation.** The probe must be **compensated** by adjusting its trimmer capacitor while viewing the scope's square-wave calibration output, until the edges are flat (not overshooting or rounded):

$$R_1 C_1 = R_2 C_2$$

where $R_1, C_1$ are the probe's series resistor and parallel capacitor, and $R_2, C_2$ are the scope's input resistance and capacitance (including cable).

| Probe setting | Display |
| --- | --- |
| Undercompensated | Rounded leading edges |
| Correctly compensated | Flat-topped square wave |
| Overcompensated | Overshoot or peaking at the leading edge |

- **1× / 10× switch:** 1× mode has higher sensitivity but much lower bandwidth (a few MHz) and higher capacitive loading, so use 10× for most measurements.
- **Ground lead.** The long ground clip lead is an inductor, which together with the probe tip capacitance forms an LC resonance, producing **ringing** on fast edges. For measuring signals with edges faster than a few ns, replace the clip lead with a **short ground spring (ground blade)**, so the loop area is minimal. The resonance frequency is:

$$f_0=\frac{1}{2\pi\sqrt{LC}}$$

**Example:** a 15 cm ground lead (about 150 nH) with 12 pF tip capacitance gives $f_0 = 1/(2\pi\sqrt{150\times10^{-9}\times12\times10^{-12}})\approx118\ \text{MHz}$. Fast edges excite this, and ringing at about 118 MHz appears superimposed on the measured signal. Shortening the ground path to 1.5 cm (about 15 nH) raises $f_0$ to about 375 MHz.

##### Active and Specialty Probes

| Probe type | Description | Use |
| --- | --- | --- |
| **Active FET probe (single-ended)** | Low capacitance (about 1 pF or less), high bandwidth (GHz-class), needs power | High-speed digital edges |
| **Differential probe** | Measures the difference between two points while rejecting the common-mode voltage | Floating signals such as RS-485, CAN, Ethernet, and switching nodes |
| **High-voltage passive probe (100×, 1000×)** | High attenuation, rated for hundreds of volts or kilovolts | Power circuits, drive outputs |
| **High-voltage differential probe** | Differential with high common-mode rating, isolated | Mains-referenced and VFD measurements |
| **Current probe (clamp)** | Measures current without breaking the circuit | Supply current, common-mode current on cables |
| **Optically isolated probe** | Fiber link provides galvanic isolation with very high common-mode rejection | Fast switching nodes, gate drives |
| **Near-field probe** | Small loop or stub sensing local magnetic or electric fields | EMC troubleshooting |

#### 3.6 Grounding and Floating Measurements

The scope's input reference (probe ground, BNC shell) is connected through the instrument's power cord to **mains earth** in most bench scopes. Connecting the probe ground to any point not at earth potential creates a short circuit through the ground, possibly damaging the circuit, the probe, or the scope.

**Rules**

- **Do not** defeat the scope's safety ground (by removing the earth pin or using a "cheater" plug). This creates a shock hazard and does not make a floating measurement safe.
- When measuring between two non-ground points (for example across a differential bus line pair, or across a shunt in a floating circuit), use a **differential probe**, or an **isolated-channel scope** or a battery-powered handheld scope with isolated inputs.
- **Two-channel math (A − B)** with two single-ended probes can approximate a differential measurement, but common-mode rejection is poor, especially at high frequency, because of probe mismatch, and the ground leads of both probes still connect to the earth reference. Use it only if the common-mode voltage is within both probes' range and the circuit tolerates both grounds at the same potential. [Inference: practical limits depend on probe matching and frequency].

(svg_diagram) Single-ended versus differential probing on a differential bus:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" role="img">
<title>Single-Ended vs Differential Probing (svg_diagram)</title>
<rect width="800" height="340" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Single-Ended vs Differential Probing (svg_diagram)</text>
<text x="200" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Single-ended probes (A and B vs earth)</text>
<rect x="30" y="100" width="90" height="60" rx="5" fill="#eaf2f8" stroke="#2471a3" stroke-width="2" />
<text x="75" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Bus driver</text>
<line x1="120" y1="115" x2="300" y2="115" stroke="#111111" stroke-width="2.5" />
<line x1="120" y1="145" x2="300" y2="145" stroke="#111111" stroke-width="2.5" />
<text x="310" y="119" font-family="Arial, sans-serif" font-size="11" fill="#111111">Line A</text>
<text x="310" y="149" font-family="Arial, sans-serif" font-size="11" fill="#111111">Line B</text>
<line x1="210" y1="115" x2="210" y2="200" stroke="#c0392b" stroke-width="2" />
<line x1="250" y1="145" x2="250" y2="200" stroke="#c0392b" stroke-width="2" />
<rect x="190" y="200" width="80" height="40" rx="5" fill="#f4f6f7" stroke="#566573" stroke-width="2" />
<text x="230" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Scope CH1, CH2</text>
<line x1="230" y1="240" x2="230" y2="275" stroke="#7d6608" stroke-width="2" />
<text x="230" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Earth reference shared</text>
<text x="200" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">Math A - B has limited CMRR</text>
<text x="600" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Differential probe</text>
<rect x="430" y="100" width="90" height="60" rx="5" fill="#eaf2f8" stroke="#2471a3" stroke-width="2" />
<text x="475" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Bus driver</text>
<line x1="520" y1="115" x2="700" y2="115" stroke="#111111" stroke-width="2.5" />
<line x1="520" y1="145" x2="700" y2="145" stroke="#111111" stroke-width="2.5" />
<line x1="600" y1="115" x2="600" y2="185" stroke="#1e8449" stroke-width="2" />
<line x1="620" y1="145" x2="620" y2="185" stroke="#1e8449" stroke-width="2" />
<rect x="580" y="185" width="60" height="35" rx="5" fill="#eafaf1" stroke="#1e8449" stroke-width="2" />
<text x="610" y="207" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Diff probe</text>
<line x1="610" y1="220" x2="610" y2="245" stroke="#1e8449" stroke-width="2" />
<rect x="570" y="245" width="80" height="35" rx="5" fill="#f4f6f7" stroke="#566573" stroke-width="2" />
<text x="610" y="267" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Scope CH1</text>
<text x="600" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e8449">High CMRR, no earth shorting path</text>
</svg>

#### 3.7 Measurements and Analysis

Modern scopes compute **automatic measurements** from the captured record:

| Measurement | Definition |
| --- | --- |
| **Vpp** | Peak-to-peak voltage (max minus min) |
| **Vmax / Vmin** | Maximum and minimum |
| **Vtop / Vbase** | Statistical high and low levels of a digital waveform |
| **Vamp** | Vtop minus Vbase |
| **Vrms** | RMS over the record or over a whole number of cycles |
| **Frequency / Period** | From threshold crossings |
| **Rise time / Fall time** | Time between 10% and 90% of the amplitude (some scopes use 20%–80%) |
| **Overshoot / Undershoot** | Excursion beyond top and base levels, as a percentage of amplitude |
| **Duty cycle / Pulse width** | Positive or negative pulse width relative to period |
| **Jitter, skew, delay** | Timing variations and relationships |

Use **cursors** for manual measurement of amplitude and time differences, and **statistics** (mean, min, max, standard deviation) to check variability across many acquisitions.

##### FFT (Spectrum Analysis)

The **fast Fourier transform** converts the time record into a frequency spectrum, useful for locating the frequency of interfering noise (switching supply harmonics, VFD carrier, radio interference).

- **Frequency resolution:** $\Delta f = 1/T_{record} = f_s/N$
- **Maximum displayed frequency:** $f_s/2$

**Example:** a record of 10 ms gives $\Delta f = 100\ \text{Hz}$, and a 1 ms record gives $\Delta f = 1\ \text{kHz}$. Use a window function (Hann or Blackman–Harris for amplitude accuracy, flat-top for amplitude accuracy of single tones, rectangular only for transient or exactly periodic captures) to limit spectral leakage.

Scope FFT has limited dynamic range (set by 8-bit ADC), so it is suitable for finding noise frequencies and not for precise emissions measurement, which needs a spectrum analyzer or EMC receiver.

##### Serial Protocol Decode and Eye Diagrams

- **Serial decode** overlays decoded bytes (UART/RS-485, CAN, SPI, I²C) on the waveform, so error frames and malformed data can be compared with the electrical waveform.
- **Eye diagram** overlays many bit periods, showing the opening available to the receiver. A wide-open eye indicates good signal integrity, and closure indicates noise, jitter, or intersymbol interference. **Mask testing** compares the eye with a specification mask (as in Ethernet compliance testing).

### 4. Oscilloscope Measurements on Industrial Networks

#### 4.1 RS-485 (Modbus RTU, PROFIBUS DP)

| Observation | What to check |
| --- | --- |
| **Differential waveform (A − B)** | Use a differential probe or math. Logic levels should exceed the receiver's ±200 mV threshold with margin, with typical driver output about ±1.5 to ±5 V on a loaded bus |
| **Idle state** | After a frame, the bus should idle at a defined differential level (positive, for a biased bus). A drifting or oscillating idle level suggests missing fail-safe biasing and noise-induced false characters |
| **Reflections and ringing** | Ringing after edges indicates impedance mismatch, a missing or incorrect termination, or a long stub |
| **Common-mode voltage** | Each line relative to local ground should stay within −7 V to +12 V. Measure A and B individually to check |
| **Driver turn-around** | The delay between the end of one frame and the driver disabling should leave no contention. Overlapping drivers show distorted amplitudes |
| **Noise bursts** | Correlate bursts with machine events through the trigger and decode |

#### 4.2 CAN

- **Levels:** CANH and CANL should show the recessive state at about 2.5 V each, and dominant at about 3.5 V (CANH) and 1.5 V (CANL). Their sum should be near 5 V at all times in a healthy bus, and a deviation indicates a short, a ground offset, or a loading problem.
- **Differential (CANH − CANL):** dominant about 2 V, recessive close to 0 V.
- **Bit timing:** measure the bit width and the position of the sample point, using CAN decode to compare against the configured bit-rate.
- **Termination quality:** edge ringing on the recessive-to-dominant transition indicates termination or stub problems.
- **Error frames:** trigger on error frames and inspect the corresponding noise on the bus.

#### 4.3 Industrial Ethernet (100BASE-TX, 1000BASE-T)

Ethernet signals are transformer-coupled, multi-level (MLT-3 at 100 Mbit/s, PAM-5 at 1 Gbit/s), and measured on the PHY side of the magnetics or across the cable pair with a differential probe and sufficient bandwidth (500 MHz or higher). Link-level quality is better checked with a **cable certifier** and the device's **FCS/CRC error counters**. A scope helps locate radiated or conducted noise bursts that cause errors, and eye and mask tests need specialized fixtures and software. [Inference: practical field diagnosis of Ethernet usually favors certifiers and counters over scope measurements.]

#### 4.4 4–20 mA Loops and Analog Signals

- Measure the voltage across a known sense resistor (for example 250 Ω for 1–5 V) with AC coupling to view **noise and ripple** riding on the current signal.
- Use FFT to identify the frequency of the disturbance (for example 50/60 Hz and harmonics from ground loops, or the carrier frequency of a nearby drive).
- HART superimposes a 1200/2200 Hz FSK signal of about 0.5 mA peak-to-peak on the loop, so a visible ripple at those frequencies is normal when HART communication is active.

#### 4.5 Power Supply Ripple and Noise

- Use AC coupling, 20 MHz bandwidth limit, a 10× probe with a **short ground spring**, and a vertical scale of 5 to 20 mV/div.
- Measure directly at the load pins, not at the supply output terminals, because the noise there differs.
- Note both the periodic ripple (at the switching frequency) and the high-frequency spikes on the switching edges, where bandwidth limiting hides the spikes. For spike analysis use full bandwidth.

#### 4.6 Common-Mode Current Measurement

Clamp a high-frequency **current probe** around both signal conductors (or the whole cable, including the shield, depending on the question) and read the net current on the scope or spectrum analyzer. A cable carrying only a balanced differential signal gives near-zero net current, and a nonzero reading is common-mode current, which is the main driver of radiated emissions and susceptibility.

#### 4.7 Time-Domain Reflectometry (TDR) Concept

Applying a fast step into a cable and viewing the reflected waveform reveals impedance discontinuities and their distance. With velocity factor $v_f$ (fraction of the speed of light), the distance to a fault from the round-trip time $t$ is:

$$d=\frac{v_f\,c\,t}{2}$$

**Example:** a reflection arrives 400 ns after the step on a cable with $v_f = 0.66$, so $d = 0.66\times3\times10^{8}\times400\times10^{-9}/2 = 39.6\ \text{m}$. An upward reflection indicates an open (higher impedance), and a downward one indicates a short (lower impedance). Dedicated cable fault locators and TDR-capable scopes make this measurement automatically. Cable must be disconnected from active equipment and de-energized.

### 5. Comparison: DMM vs Oscilloscope

| Aspect | Multimeter | Oscilloscope |
| --- | --- | --- |
| **Output** | Numeric value (average or RMS) | Waveform versus time |
| **Strength** | Accuracy of DC and RMS values, resistance, continuity, convenience, safety ratings for mains work | Shape, timing, noise, transients, reflections, frequency content, serial decode |
| **Typical accuracy** | 0.05% to 1% of reading | 1% to 3% of full scale (8-bit scopes), better with high-resolution models |
| **Bandwidth** | DC to tens of kHz (AC functions) | Tens of MHz to many GHz |
| **Input impedance** | About 10 MΩ | 1 MΩ with about 10 to 20 pF, 50 Ω on some channels |
| **Ground reference** | Floating (battery-powered) | Usually earth-referenced (unless isolated) |
| **Catches intermittent glitch?** | No (unless a fast peak function is available) | Yes, with trigger and sufficient memory |
| **Typical network use** | Supply voltage, loop current, termination, continuity, idle levels | Signal quality, ringing, noise coupling, timing, decode |

### 6. Systematic Measurement Workflow

```mermaid
flowchart TD
    A["Network fault or intermittent errors"] --> B["De-energized checks with DMM<br/>continuity, shield bond, termination resistance"]
    B --> C["Energized static checks with DMM<br/>supply voltage under load, idle bus levels"]
    C --> D{"Static values correct?"}
    D -- "No" --> E["Repair wiring, supply, termination, biasing"]
    D -- "Yes" --> F["Oscilloscope: view bus waveform<br/>differential probe, correct bandwidth"]
    F --> G{"Waveform clean?"}
    G -- "No: ringing / reflections" --> H["Fix termination, stubs, cable"]
    G -- "No: noise bursts" --> I["Trigger on event, find source<br/>common-mode current, FFT, correlate with machine events"]
    G -- "Yes" --> J["Check protocol layer:<br/>error counters, decode, timing"]
    I --> K["Apply shielding, bonding, isolation, filtering"]
    E --> L["Re-measure and document"]
    H --> L
    K --> L
    J --> L
```

### 7. Worked Examples

#### 7.1 Example: DMM Uncertainty and Loading on a Bus Bias Node

**Given:** an RS-485 bias network holds the idle bus at 0.30 V differential through a source resistance of about 560 Ω per line to the rails and a 120 Ω termination (illustrative). A DMM with 10 MΩ input impedance measures the differential voltage, with accuracy ±(0.5% + 3 counts) on a 6.000 V range (1 mV resolution).

**Steps**

1. Loading error: the meter's 10 MΩ is far larger than the source impedance (on the order of 100 Ω), so the error is about $100/10{,}000{,}000 = 0.001\%$, negligible.
2. Accuracy: $U = 0.005\times0.300 + 3\times0.001 = 0.0015 + 0.003 = 0.0045\ \text{V}$, so the reading lies within 0.2955 to 0.3045 V.
3. The idle level is more than the 200 mV receiver threshold with margin about 95 mV, so the bus is correctly biased but with limited noise margin.

**Result:** the DMM measurement is adequate for the static level. It does not reveal whether noise on the bus exceeds this 95 mV margin, which needs an oscilloscope. [Inference: values illustrative.]

#### 7.2 Example: Choosing Scope Bandwidth and Sample Rate

**Given:** an engineer must view a PROFIBUS DP bus at 12 Mbit/s with edges of about 10 ns, and wants amplitude error under 3% and an edge-timing error under 10%.

**Steps**

1. Knee frequency: $f_{knee}\approx0.35/10\ \text{ns}=35\ \text{MHz}$.
2. Bandwidth using the 5× guideline: $5\times35 = 175\ \text{MHz}$, so a 200 MHz scope is appropriate.
3. Scope rise time at 200 MHz: $0.35/200\times10^{6} = 1.75\ \text{ns}$. Measured rise: $\sqrt{10^{2}+1.75^{2}}\approx10.15\ \text{ns}$, which is 1.5% error.
4. Sample rate: at least 4 to 5 times the bandwidth gives 1 GS/s.
5. Memory depth: to capture a 1 ms frame at 1 GS/s requires 1 Mpts.

**Result:** a 200 MHz, 1 GS/s scope with at least 1 Mpts of memory and a 10× probe with a ground spring is suitable.

#### 7.3 Example: Python Instrument Calculators

```python
import math


def dmm_uncertainty(reading, pct, counts, resolution):
    """Uncertainty in the same unit as reading."""
    return pct / 100.0 * reading + counts * resolution


def loading_error_pct(r_source, r_in):
    """Percent reading error caused by meter input resistance."""
    return 100.0 * r_source / (r_source + r_in)


def avg_responding_square_error_pct():
    """Average-responding meter (sine-calibrated) on a symmetrical square wave."""
    true_rms = 1.0
    displayed = 1.0 * 1.111  # average of rectified square = Vp, scaled by 1.111
    return 100.0 * (displayed - true_rms) / true_rms


def scope_rise_time_s(bw_hz):
    return 0.35 / bw_hz


def measured_rise_time_s(t_signal, t_scope, t_probe=0.0):
    return math.sqrt(t_signal ** 2 + t_scope ** 2 + t_probe ** 2)


def knee_frequency_hz(t_rise_s):
    return 0.35 / t_rise_s


def ground_lead_resonance_hz(l_h, c_f):
    return 1.0 / (2 * math.pi * math.sqrt(l_h * c_f))


def fft_resolution_hz(record_s):
    return 1.0 / record_s


def capture_time_s(samples, sample_rate):
    return samples / sample_rate


def tdr_distance_m(t_s, velocity_factor, c=3e8):
    return velocity_factor * c * t_s / 2.0


u = dmm_uncertainty(5.000, 0.5, 3, 0.001)
print(f"DMM uncertainty at 5.000 V: +/-{u:.3f} V")
print(f"Loading error (1 Mohm source, 10 Mohm meter): "
      f"{loading_error_pct(1e6, 10e6):.1f} %")
print(f"Average-responding meter on square wave: "
      f"{avg_responding_square_error_pct():+.1f} %")

tr_scope = scope_rise_time_s(100e6)
print(f"100 MHz scope rise time: {tr_scope * 1e9:.2f} ns")
print(f"Measured rise of a 5 ns edge: "
      f"{measured_rise_time_s(5e-9, tr_scope) * 1e9:.2f} ns")

print(f"Knee frequency of 10 ns edge: {knee_frequency_hz(10e-9) / 1e6:.0f} MHz")
print(f"Ground lead resonance (150 nH, 12 pF): "
      f"{ground_lead_resonance_hz(150e-9, 12e-12) / 1e6:.0f} MHz")
print(f"Ground spring resonance (15 nH, 12 pF): "
      f"{ground_lead_resonance_hz(15e-9, 12e-12) / 1e6:.0f} MHz")
print(f"FFT resolution for 10 ms record: {fft_resolution_hz(10e-3):.0f} Hz")
print(f"Capture time, 1 Mpts at 1 GS/s: "
      f"{capture_time_s(1e6, 1e9) * 1e3:.1f} ms")
print(f"TDR distance (400 ns, vf 0.66): {tdr_distance_m(400e-9, 0.66):.1f} m")
```

**Output**

```text
DMM uncertainty at 5.000 V: +/-0.028 V
Loading error (1 Mohm source, 10 Mohm meter): 9.1 %
Average-responding meter on square wave: +11.1 %
100 MHz scope rise time: 3.50 ns
Measured rise of a 5 ns edge: 6.10 ns
Knee frequency of 10 ns edge: 35 MHz
Ground lead resonance (150 nH, 12 pF): 118 MHz
Ground spring resonance (15 nH, 12 pF): 375 MHz
FFT resolution for 10 ms record: 100 Hz
Capture time, 1 Mpts at 1 GS/s: 1.0 ms
TDR distance (400 ns, vf 0.66): 39.6 m
```

### 8. Safety Considerations for Oscilloscopes

- **Rated probes.** Use probes rated for the voltage and category of the measurement, and note that a scope's input channels and its probes have separate ratings, with the lower rating setting the limit.
- **Never defeat the earth ground** of a mains-powered scope. Use isolated measurement hardware instead.
- **Beware of floating references.** All single-ended probe grounds on a scope connect to the same earth, so two probes can short two different circuit points together.
- **High-voltage measurements** on drives, DC links, and mains need high-voltage differential probes, with the correct category rating, and procedures consistent with arc-flash and lockout/tagout policy.
- **Check probe attenuation settings.** A 10× probe on a scope set to 1× displays a signal ten times smaller than reality, and vice versa. The error leads to incorrect voltage conclusions.
- **Capacitive loading and ESD.** Probing a high-impedance or sensitive circuit with a probe's ground lead can introduce disturbances, and an unconnected probe tip can inject ESD into devices.

### 9. Common Pitfalls

- Using an average-responding meter for non-sinusoidal waveforms, or ignoring the crest factor limit.
- Selecting current mode and placing the meter across a voltage source, which blows the fuse or damages the meter.
- Ignoring burden voltage when measuring current in a 4–20 mA loop or low-voltage supply.
- Measuring resistance with the circuit powered, or with parallel paths present.
- Reading a DMM's "AC voltage" on a VFD output without considering carrier-frequency harmonics, bandwidth, and filter mode.
- Using a scope with inadequate bandwidth or sample rate, which hides ringing and overstates rise time.
- Using the long probe ground clip on fast edges, which creates its own ringing.
- Leaving the probe attenuation setting mismatched with the physical probe.
- Forgetting to compensate a 10× passive probe.
- Using the scope's earth reference on a floating circuit, causing shorts and ground loops. Use differential or isolated probing.
- Probing with A − B math on a high common-mode bus and assuming good common-mode rejection.
- Triggering in Auto mode and concluding that the display shows a valid event, when the scope is free-running.
- Using a scope with a slow sample rate (due to long time/div) and missing glitches. Use peak-detect mode or a faster sample rate.
- Relying on the scope's FFT for emission-limit conclusions.
- Neglecting safety category ratings for mains and drive measurements.

**Conclusion**

The multimeter and the oscilloscope answer complementary questions. The DMM provides accurate steady-state values (supply voltages under load, loop currents, termination resistance, continuity, bonding), and its usefulness depends on understanding true-RMS, burden voltage, loading, and category ratings. The oscilloscope reveals what happens in time: signal levels and edges, ringing and reflections from termination or stub problems, noise bursts coupled from drives and switching events, common-mode voltages, and protocol-level behavior through serial decode and trigger. Valid scope measurements depend on adequate bandwidth, sample rate, memory depth, correctly compensated probes with short ground connections, and the correct probing method (differential or isolated for floating signals). A disciplined workflow, which starts with de-energized checks and static values on the DMM, continues with waveform inspection on the oscilloscope, and finishes with error counters and corrective action, makes physical-layer troubleshooting of industrial networks systematic and repeatable.

**Related Topics**

- True-RMS Measurement and Crest Factor
- Oscilloscope Probes: Passive, Active, Differential, and Current
- Triggering Techniques for Intermittent Faults
- Sampling, Aliasing, and Nyquist Criterion
- Eye Diagrams and Signal Integrity Measurements
- Time-Domain Reflectometry and Cable Fault Location
- Loop Calibrators and 4–20 mA Loop Troubleshooting
- Cable Certification: Wiremap, Attenuation, NEXT, and Return Loss
- RS-485 and CAN Physical Layer Troubleshooting
- Spectrum Analyzers and Near-Field EMC Probing
- Measurement Safety: IEC 61010 Categories and Isolation
- Common-Mode Current Measurement