## Pulse, Frequency, and PWM Signals


### Overview

A **pulse train** is a repetitive sequence of discrete voltage or current transitions between two levels. In industrial automation, pulse-based signals carry information in the **timing** of the transitions rather than in an analog amplitude. Three related signal families dominate:

- **Frequency signals:** the information is the repetition rate of a periodic waveform (for example a turbine flowmeter or a tachometer output).
- **Pulse-count signals:** the information is the number of pulses accumulated over time (for example a volumetric flow totalizer, an encoder position count, or a kWh meter).
- **Pulse-width modulated (PWM) signals:** the information is the fraction of each period during which the signal is high, called the **duty cycle**.

Because timing can be measured digitally with high resolution, and because a digital edge is far more immune to amplitude noise than an analog level, pulse signals are widely used for flow, speed, position, energy metering, and for driving heaters, valves, motors, and LEDs.

**Key Points**

- Frequency $f$ and period $T$ are related by $f = 1/T$.
- Duty cycle $D$ is the ratio of the ON time to the period, $D = t_{on}/T$.
- Frequency measurement can use **gate-time counting** (best at high frequency) or **period measurement** (best at low frequency).
- Output electrical forms include open-collector (NPN/PNP), push-pull, namur (current-based), voltage-pulse, and reed-contact. Input and output types must be matched.
- PWM delivers variable average power through a switching element that is either fully ON or fully OFF, which minimizes dissipation.
- Averaging a PWM signal with an RC filter produces an analog voltage, and a PWM-to-4–20 mA converter can feed analog loops.
- Network-based controllers receive pulse data through counter modules, high-speed counter (HSC) inputs, or IO-Link and fieldbus devices, with timing quality limited by module update rate.

### Signal Fundamentals

#### Waveform Parameters

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 270" width="800" height="270" font-family="sans-serif" font-size="12" fill="none" stroke="currentColor" stroke-width="1.5">
<title>Pulse Train Parameters (svg_diagram)</title>
<text x="10" y="22" fill="currentColor" stroke="none" font-size="14" font-weight="bold">Pulse Train Parameters (svg_diagram)</text>
<polyline points="40,170 40,70 160,70 160,170 280,170 280,70 400,70 400,170 520,170 520,70 640,70 640,170 760,170" />
<line x1="30" y1="170" x2="770" y2="170" stroke-dasharray="4,4" />
<line x1="30" y1="70" x2="770" y2="70" stroke-dasharray="4,4" />
<text x="10" y="74" fill="currentColor" stroke="none">V_H</text>
<text x="10" y="174" fill="currentColor" stroke="none">V_L</text>
<line x1="40" y1="200" x2="280" y2="200" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<text x="160" y="218" text-anchor="middle" fill="currentColor" stroke="none">Period T = 1/f</text>
<line x1="40" y1="50" x2="160" y2="50" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<text x="100" y="44" text-anchor="middle" fill="currentColor" stroke="none">t_on</text>
<line x1="160" y1="190" x2="280" y2="190" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<text x="220" y="184" text-anchor="middle" fill="currentColor" stroke="none">t_off</text>
<text x="400" y="250" text-anchor="middle" fill="currentColor" stroke="none">Duty cycle D = t_on / T (shown here: 50%)</text>
</svg>

Key definitions:

| Parameter | Symbol | Definition |
| --- | --- | --- |
| Frequency | $f$ | Cycles per second (Hz) |
| Period | $T$ | Time of one full cycle, $T = 1/f$ |
| ON time (pulse width) | $t_{on}$ | Time the signal is at its active level |
| Duty cycle | $D$ | $D = t_{on}/T$, expressed as a fraction or percent |
| Rise/fall time | $t_r$, $t_f$ | Time for an edge to transition (commonly measured between 10% and 90% levels) |
| Amplitude | $V_H$, $V_L$ | High and low logic levels |
| Jitter | $\Delta t$ | Edge-timing variation between cycles |

The average value of an ideal pulse train between $V_L$ and $V_H$ is:

$$V_{avg} = V_L + D\,(V_H - V_L)$$

For $V_L = 0$, this reduces to $V_{avg} = D \cdot V_H$.

The RMS value, which matters for heating and power calculations, is:

$$V_{rms} = \sqrt{D}\,V_H \quad (V_L = 0)$$

#### Frequency Ranges in Industrial Use

| Application | Typical frequency (varies by device) |
| --- | --- |
| Turbine or vortex flowmeter | Tens of Hz to several kHz |
| Magnetic pickup (gear tooth) speed sensor | Tens of Hz to tens of kHz |
| Incremental encoder A/B channels | kHz to hundreds of kHz (MHz with line-driver types) |
| Pulse-output energy meter | Fractions of a Hz to a few tens of Hz |
| PWM for heaters (slow, time-proportional) | 0.1 to 10 Hz |
| PWM for solenoid or proportional valve (dither/drive) | 50 Hz to a few kHz |
| PWM for motor, LED, and power electronics | 1 kHz to 100+ kHz |
| Pulse train for stepper/servo (pulse/direction) | Up to hundreds of kHz or MHz on dedicated outputs |

### Common Pulse Sources and Electrical Output Types

The electrical output stage of the sensor determines the wiring, supply, and input module required.

| Output type | Description | Notes |
| --- | --- | --- |
| Open-collector NPN (sinking) | Transistor pulls the output to 0 V when ON; needs a pull-up to the supply | Output is high-impedance when OFF, so a pull-up resistor is required at the receiver |
| Open-collector PNP (sourcing) | Transistor connects the output to +V when ON; needs a pull-down | Common in European sensors |
| Push-pull (totem-pole) | Output is actively driven both high and low | Sharper edges, no pull-up needed |
| Line driver (RS-422 differential) | Complementary signals A and /A | Long cables, high speed, noise immunity (typical in encoders) |
| Reed switch / dry contact | Mechanical contact closure | Bounce, limited frequency (low Hz), contact wear |
| Namur (EN 60947-5-6) | Two-wire current-modulated output (about 1 mA vs 3 mA levels) | Intrinsic-safety applications, requires a Namur-compatible isolator or amplifier |
| Voltage pulse / sine wave | Magnetic pickup or vortex amplifier output | Amplitude can depend on frequency (magnetic pickups) |
| Coil / magnetic pickup | Generates an AC voltage proportional to speed | Output amplitude rises with speed. Needs a comparator with hysteresis |

**Sinking and sourcing compatibility:** An NPN open-collector output pairs with a **sourcing** input (one that provides the pull-up), and a PNP output pairs with a **sinking** input (one that provides the pull-down). Mismatching them can result in a signal that never changes state.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 290" width="780" height="290" font-family="sans-serif" font-size="12" fill="none" stroke="currentColor" stroke-width="1.5">
<title>NPN Open-Collector Pulse Sensor to Counter Input (svg_diagram)</title>
<text x="10" y="22" fill="currentColor" stroke="none" font-size="14" font-weight="bold">NPN Open-Collector Pulse Sensor to Counter Input (svg_diagram)</text>
<text x="40" y="52" fill="currentColor" stroke="none">+24 V</text>
<line x1="40" y1="60" x2="700" y2="60" />
<line x1="120" y1="60" x2="120" y2="90" />
<rect x="90" y="90" width="60" height="30" rx="3" />
<text x="120" y="110" text-anchor="middle" fill="currentColor" stroke="none">Sensor</text>
<line x1="120" y1="120" x2="120" y2="150" />
<rect x="90" y="150" width="60" height="30" rx="3" />
<text x="120" y="170" text-anchor="middle" fill="currentColor" stroke="none">NPN</text>
<line x1="120" y1="180" x2="120" y2="240" />
<line x1="40" y1="240" x2="700" y2="240" />
<text x="40" y="258" fill="currentColor" stroke="none">0 V</text>
<line x1="150" y1="165" x2="400" y2="165" />
<text x="270" y="158" text-anchor="middle" fill="currentColor" stroke="none">Signal line</text>
<line x1="400" y1="60" x2="400" y2="80" />
<rect x="380" y="80" width="40" height="50" rx="3" />
<text x="400" y="110" text-anchor="middle" fill="currentColor" stroke="none">Rpu</text>
<line x1="400" y1="130" x2="400" y2="165" />
<line x1="400" y1="165" x2="520" y2="165" />
<rect x="520" y="140" width="140" height="50" rx="3" />
<text x="590" y="162" text-anchor="middle" fill="currentColor" stroke="none">Counter / HSC</text>
<text x="590" y="178" text-anchor="middle" fill="currentColor" stroke="none">Input</text>
<line x1="590" y1="190" x2="590" y2="240" />
<text x="400" y="220" text-anchor="middle" fill="currentColor" stroke="none">Pull-up Rpu defines the high level when the NPN is OFF</text>
</svg>

**Pull-up resistor sizing:** The resistor must be low enough to pull the line up quickly against the cable and input capacitance, and high enough not to exceed the transistor's current rating when ON. A rough estimate of the **rise time** is:

$$t_r \approx 2.2\,R_{pu}\,C_{total}$$

where $C_{total}$ is the sum of cable and input capacitance. A sensor on a long cable with high capacitance can have a slow rising edge with an open-collector output, limiting the usable frequency. [Inference: the usable maximum frequency depends on the receiver's threshold and hysteresis, not only on the time constant.]

### Frequency Measurement Methods

#### Gate-Time (Frequency Counting)

The counter accumulates edges during a fixed **gate time** $T_g$:

$$f = \frac{N}{T_g}$$

The resolution (smallest detectable frequency step) is $1/T_g$. This method is accurate at high frequency but coarse at low frequency, since one missed or extra edge represents a large fractional error.

The worst-case relative error from a ±1 count uncertainty is:

$$\varepsilon \approx \frac{1}{N} = \frac{1}{f\,T_g}$$

#### Period Measurement

The module measures the time between consecutive edges, using a high-speed reference clock of frequency $f_{clk}$:

$$f = \frac{f_{clk}}{N_{clk}}$$

where $N_{clk}$ is the number of clock ticks counted in one signal period. The resolution is high at low frequency (many ticks per period) and degrades at high frequency (few ticks per period).

#### Reciprocal Counting

A hybrid approach counts both signal edges and reference-clock ticks over a gate period that ends on a signal edge. This produces nearly constant relative resolution across a wide frequency range and is used in good-quality counter modules and instruments.

**Example: Gate-Time Resolution**

A frequency input counts pulses for a 100 ms gate. In one gate, 512 pulses are counted.

$$f = \frac{512}{0.1} = 5120\ \text{Hz}$$

The resolution is $1/0.1 = 10\ \text{Hz}$. The worst-case relative error is $1/512 \approx 0.195\%$. If the signal were 50 Hz, only 5 pulses would be counted and the relative error would be up to 20%. For low frequencies, use period measurement or a longer gate time.

**Example: Period Measurement Resolution**

A counter uses a 10 MHz reference clock. A 1 kHz signal has a period of 1 ms, so:

$$N_{clk} = 10\times10^6 \times 0.001 = 10{,}000\ \text{ticks}$$

The relative resolution is $1/10{,}000 = 0.01\%$. For a 100 kHz signal, the period is 10 µs, giving only 100 ticks and a relative resolution of 1%. This shows why period measurement favors low frequencies.

### Pulse Counting and Totalization

A pulse counter stores a running count. Applications include volume totalizing and energy accumulation.

For a flowmeter with a **K-factor** (pulses per unit volume):

$$\text{Volume} = \frac{N}{K}, \qquad \text{Flow rate} = \frac{f}{K}$$

If the K-factor is given in pulses per liter and the flow is wanted per minute, multiply by 60:

$$Q_{L/min} = \frac{60\,f}{K}$$

**Example: Turbine Flowmeter**

A turbine meter has $K = 450$ pulses per liter. The controller measures $f = 1350$ Hz, and 90,000 pulses have been accumulated since the last reset.

$$Q = \frac{60 \times 1350}{450} = 180\ \text{L/min}$$



$$V = \frac{90{,}000}{450} = 200\ \text{L}$$

**Counter rollover:** A 16-bit counter wraps at 65,535 (0xFFFF), and a 32-bit counter at 4,294,967,295. When a controller polls a free-running hardware counter, it must compute differences using modular arithmetic so that a wrap does not cause a large false step:

$$\Delta N = (N_{new} - N_{old}) \bmod 2^{W}$$

where $W$ is the counter width in bits.

**Polling rate and missed wraps:** If the counter can wrap more than once between polls, information is lost. For a 16-bit counter at 10 kHz, the counter wraps in $65{,}536/10{,}000 \approx 6.55$ s, so the controller must poll faster than that interval.

#### Switch Debounce

Mechanical contacts (reed switches, relays, push-buttons) bounce for around 1 to 10 ms [Inference: depends on the contact design]. Without debounce, a single closure can register as multiple pulses. Counter modules and PLC inputs provide a configurable **input filter time**. The filter must be shorter than the shortest valid pulse width, so the maximum countable frequency drops as the filter increases.

For a filter time $t_{filt}$ applied to both edges, a rough upper limit is:

$$f_{max} \lesssim \frac{1}{2\,t_{filt}}$$

[Inference: the exact relationship depends on the module's filter implementation. Consult the datasheet.]

### High-Speed Counter (HSC) Inputs and Incremental Encoders

Standard discrete inputs are scanned by the CPU and generally cannot capture signals faster than the scan or input-filter limit. **High-speed counter inputs** use dedicated hardware to count edges independently of the program scan, with maximum input frequencies from tens of kHz to several MHz depending on the product.

#### Quadrature Encoding

An incremental encoder generates two channels, **A** and **B**, offset by 90 electrical degrees. The phase relationship indicates direction, and counting both edges of both channels multiplies the resolution.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 250" width="800" height="250" font-family="sans-serif" font-size="12" fill="none" stroke="currentColor" stroke-width="1.5">
<title>Quadrature Encoder Signals A and B (svg_diagram)</title>
<text x="10" y="22" fill="currentColor" stroke="none" font-size="14" font-weight="bold">Quadrature Encoder Signals A and B (svg_diagram)</text>
<text x="10" y="84" fill="currentColor" stroke="none">A</text>
<polyline points="40,100 40,60 120,60 120,100 200,100 200,60 280,60 280,100 360,100 360,60 440,60 440,100 520,100 520,60 600,60 600,100 680,100" />
<text x="10" y="184" fill="currentColor" stroke="none">B</text>
<polyline points="40,200 80,200 80,160 160,160 160,200 240,200 240,160 320,160 320,200 400,200 400,160 480,160 480,200 560,200 560,160 640,160 640,200 700,200" />
<text x="400" y="235" text-anchor="middle" fill="currentColor" stroke="none">Forward rotation: A leads B by 90 degrees. Reverse: B leads A.</text>
</svg>

Counting modes:

| Mode | Counts per encoder line (cycle) |
| --- | --- |
| 1x | 1 (rising edge of A) |
| 2x | 2 (both edges of A) |
| 4x | 4 (both edges of A and B) |

For an encoder with $PPR$ lines per revolution in 4x mode:

$$\text{Counts per revolution} = 4 \times PPR$$

Speed from a quadrature count over a sample interval $\Delta t$:

$$\omega_{rpm} = \frac{\Delta N}{4\,PPR}\cdot\frac{60}{\Delta t}$$

**Example: Encoder Speed**

A 1024 PPR encoder is decoded in 4x mode. Over a 10 ms sample, the counter advances by 2048 counts.

$$\text{Counts/rev} = 4096, \qquad \omega_{rpm} = \frac{2048}{4096}\times\frac{60}{0.01} = 0.5 \times 6000 = 3000\ \text{rpm}$$

Many encoders also provide a **Z (index) channel**, which gives one pulse per revolution and serves as a home reference. Differential line-driver outputs (A, /A, B, /B, Z, /Z) provide noise immunity for long cable runs.

Practical issues:

- **Resolution at low speed:** a low pulse count in a short interval makes speed estimates noisy (quantization). Use period measurement or longer windows.
- **Latching and capture:** HSC modules can latch the count on an external event (registration, probe input) for position-capture applications.
- **Comparison outputs:** many HSC modules can fire an output when the count reaches a preset, with response times much faster than the PLC scan.

### Pulse-Width Modulation (PWM)

#### Principle

PWM controls the **average** power delivered to a load by switching a supply fully ON and fully OFF at a fixed frequency, varying the fraction of ON time (the duty cycle). Because the switch is either saturated or cut off, power dissipation in the switching element is low compared with a linear (resistive) control.

For a resistive load $R$ on supply $V_s$, the average power is:

$$P_{avg} = D\,\frac{V_s^2}{R}$$

#### Key PWM Parameters

| Parameter | Description | Design consideration |
| --- | --- | --- |
| Frequency | Switching rate | Must be high enough that the load integrates (smooths) the pulses, low enough to limit switching loss and EMI |
| Duty cycle | ON fraction, 0 to 100% | Sets average output |
| Resolution | Number of distinct duty steps | For an $n$-bit timer, $2^n$ steps. Related to timer clock and PWM frequency |
| Dead time | Delay between complementary switches in a half-bridge | Prevents shoot-through |
| Dither | Small intentional low-amplitude modulation | Reduces valve stiction (proportional valve drive) |

#### PWM Resolution

For a timer with clock frequency $f_{clk}$ and PWM frequency $f_{pwm}$, the number of counts per period is:

$$N = \frac{f_{clk}}{f_{pwm}}$$

The effective resolution in bits is $\log_2 N$.

**Example: PWM Resolution**

A timer runs at 16 MHz and generates a 20 kHz PWM signal.

$$N = \frac{16\times10^6}{20\times10^3} = 800\ \text{counts}$$



$$\text{Resolution} = \log_2 800 \approx 9.64\ \text{bits}$$

The duty cycle step size is $1/800 = 0.125\%$. A higher PWM frequency gives coarser duty resolution for the same timer clock.

#### Edge-Aligned and Center-Aligned PWM

- **Edge-aligned:** the timer counts up and resets, so all channels share the same rising edge. Simple, but produces simultaneous switching current spikes.
- **Center-aligned:** the timer counts up and down, so pulses are symmetric about the period center. Produces lower harmonic content in motor drives and a more spread-out switching current. The effective PWM frequency equals the timer's up-down repetition rate, which is half the timer's counting frequency for the same period register value.

#### PWM Load Considerations

| Load | PWM behavior |
| --- | --- |
| Resistive heater | Slow PWM (time-proportional) with a solid-state relay. The thermal mass smooths the response |
| Inductive load (solenoid, motor winding) | Load current ripple is set by inductance. Needs freewheel path (flyback diode or synchronous rectification) |
| LED | Perceived brightness follows average current. Frequency should be high enough to avoid visible flicker and camera banding |
| Proportional valve | Frequency typically selected for the valve coil, often with dither added. Follow the valve manufacturer's recommendation |
| DC motor | Frequency chosen above audible range (commonly above 16–20 kHz) to avoid noise. Higher frequency increases switching loss |

For an inductive load with inductance $L$ and series resistance $R$, the current ripple in the steady state can be estimated, for small ripple, by:

$$\Delta I \approx \frac{V_s\,D\,(1-D)}{L\,f_{pwm}}$$

[Inference: this is a simplified buck-converter-style estimate that assumes continuous conduction and ignores resistive drop and back-EMF.]

The maximum ripple occurs at $D = 0.5$.

**Example: Solenoid Ripple Estimate**

A 24 V solenoid coil has $L = 50\ \text{mH}$ and is driven at $f_{pwm} = 1\ \text{kHz}$ at $D = 0.5$.

$$\Delta I \approx \frac{24 \times 0.5 \times 0.5}{0.05 \times 1000} = \frac{6}{50} = 0.12\ \text{A}$$

A peak-to-peak ripple of about 0.12 A is generated. To reduce it, increase $f_{pwm}$ or the inductance.

### Converting Between Pulse/PWM and Analog

#### PWM to Analog Voltage (RC Filter)

A low-pass RC filter extracts the average value of a PWM signal. The cutoff frequency should be well below the PWM frequency:

$$f_c = \frac{1}{2\pi R C}$$

The output ripple for a first-order filter is approximately:

$$V_{ripple,pp} \approx \frac{V_H\,D\,(1-D)}{R\,C\,f_{pwm}}$$

[Inference: this is a standard first-order estimate valid when $RC \gg T_{pwm}$.]

**Example: RC Filter Design**

A 3.3 V PWM at 10 kHz is filtered with $R = 10\ \text{k}\Omega$ and $C = 1\ \mu\text{F}$.

$$RC = 0.01\ \text{s}, \quad f_c = \frac{1}{2\pi(0.01)} \approx 15.9\ \text{Hz}$$



$$V_{ripple,pp} \approx \frac{3.3 \times 0.5 \times 0.5}{0.01 \times 10{,}000} = \frac{0.825}{100} = 8.25\ \text{mV}$$

The trade-off is a settling time of several time constants (a 10 ms time constant means about 50 ms to settle to within about 1%). Load impedance can alter the voltage, so a buffer amplifier is typically added.

#### PWM to 4–20 mA

A **PWM-to-current converter** (or a controller analog output driven by a PWM-derived voltage) can feed 4–20 mA loops. The scaling from duty cycle to current is:

$$I = 4 + 16\,D\ \ \text{mA}$$

if 0% duty maps to 4 mA and 100% to 20 mA. The exact mapping depends on the converter.

#### Frequency to Analog and Analog to Frequency

**Frequency-to-current (F/I) and frequency-to-voltage (F/V) converters** produce an analog signal proportional to input frequency. These are used to interface a pulse flowmeter or tachometer to an analog input card. A **voltage-to-frequency converter (VFC)** is the reverse, producing a pulse train whose frequency is proportional to an input voltage, which can be transmitted over a distance and counted digitally. The VFC acts as a simple integrating ADC when combined with a counter.

**Scaling a frequency input to engineering units:**

$$\text{PV} = \text{PV}_{min} + \frac{f - f_{min}}{f_{max} - f_{min}}\,(\text{PV}_{max} - \text{PV}_{min})$$

**Example: Frequency-Scaled Process Variable**

A vortex flowmeter outputs 0 to 1000 Hz for 0 to 500 m³/h. Measured frequency is 640 Hz.

$$Q = 0 + \frac{640 - 0}{1000 - 0}\times 500 = 320\ \text{m}^3/\text{h}$$

### Pulse Output from Controllers

A PLC or remote I/O module can generate pulses in several ways:

| Method | Description | Capability |
| --- | --- | --- |
| Software-toggled discrete output | Program toggles a bit using timers | Limited by scan time. Only suitable for slow signals (a few Hz to tens of Hz) and jitter is large |
| Hardware PWM/PTO output | Dedicated timer hardware generates the waveform independently of the scan | Stable frequency, high resolution, kHz to MHz. Output must be a transistor type |
| Pulse Train Output (PTO) | Generates a defined number of pulses, often with acceleration and deceleration profiles (stepper/servo) | Used with motion axis blocks |
| Analog PWM via drive/valve electronics | Intelligent module with PWM channel | Configured by duty cycle and frequency parameters |

**Relay outputs are not suitable** for pulse or PWM signals above a very low rate because of mechanical wear and slow operate and release times. Use a transistor output for any sustained pulse rate, and a solid-state relay for AC heater loads.

#### Stepper and Servo Command Formats

Pulse-based positioning commands are common between a controller and a drive. Three formats exist:

| Format | Signals | Meaning |
| --- | --- | --- |
| Pulse and direction | PULSE, DIR | Each pulse is one step. DIR level sets the direction |
| CW/CCW (dual pulse) | CW pulses, CCW pulses | Pulses on CW move forward, pulses on CCW move reverse |
| A/B quadrature | Phase-shifted A and B | Direction by phase order, same as an encoder |

Position command in engineering units:

$$\text{Pulses} = \frac{\text{Distance}}{\text{Distance per pulse}}$$

and the required pulse frequency for a velocity $v$ is:

$$f = \frac{v}{\text{Distance per pulse}}$$

**Example: Pulse Command Rate**

A leadscrew axis moves 5 mm per motor revolution. The drive is set to 10,000 pulses per revolution, so each pulse is 0.0005 mm. For a velocity of 200 mm/s:

$$f = \frac{200}{0.0005} = 400{,}000\ \text{Hz} = 400\ \text{kHz}$$

This frequency requires a high-speed transistor output (or a line-driver output) rated for at least 400 kHz. A standard PLC transistor output is often limited to a lower rate, so confirm the module's maximum pulse frequency.

### Signal Integrity and Noise

Pulse signals are digital but still susceptible to electrical noise, which can create **false counts** (extra edges) or **missed counts**.

| Problem | Cause | Mitigation |
| --- | --- | --- |
| Extra pulses | Noise spikes crossing the input threshold, switch bounce | Input filter, Schmitt-trigger (hysteresis) input, shielded cable, differential signaling |
| Missed pulses | Input filter too long, pulse width below minimum, scan-limited input | Use HSC input, reduce filter time, verify minimum pulse width |
| Slow or distorted edges | High cable capacitance with open-collector output, large pull-up resistor | Lower pull-up value (within the sensor current limit), shorten cable, use push-pull or line driver |
| Ringing and reflections | Long unterminated lines at high frequency | Differential line drivers with termination (RS-422) |
| Ground loops | Multiple ground paths | Isolation, single-point shield grounding |
| Crosstalk | Pulse cable routed next to power or VFD output cables | Separate routing, shielded twisted pair |
| Magnetic pickup amplitude too low at low speed | Output amplitude proportional to speed | Use a comparator with adjustable sensitivity, or a zero-speed (Hall-effect) sensor |

Best practice is to use **shielded twisted-pair** cable with the shield grounded at one end (typically the receiving end), and to follow the sensor and module manufacturer's instructions. [Inference: shield grounding at a single end is a common guideline but installation standards can differ.]

**Minimum pulse width:** an input must see a pulse for at least a minimum time to register it. For a signal at frequency $f$ and duty cycle $D$, the shorter of the two states has a width of:

$$t_{min} = \frac{\min(D,\,1-D)}{f}$$

This must exceed both the input filter time and the module's minimum pulse specification.

### Measuring Pulse and PWM Signals

Common instruments and methods:

- **Oscilloscope:** verifies levels, rise time, ringing, jitter, and duty cycle. Best for commissioning and troubleshooting.
- **Frequency counter or multimeter with frequency mode:** quick check of frequency and sometimes duty.
- **Logic analyzer:** useful for multi-channel timing (encoder A/B/Z) and decoding.
- **Controller diagnostics:** many HSC modules expose frequency, count, direction, and error flags.
- **Loop checkers or signal simulators:** inject a known frequency to check scaling.

A **multimeter in DC mode** on a PWM signal shows the average value (approximately $D \cdot V_H$), which can be misleading unless the meter response is understood. An RMS-responding meter in AC mode may report a different figure depending on its bandwidth. [Inference: instrument behavior varies by model.]

### Pulse Signals on Industrial Networks

Pulse and frequency data typically enter the control system through counter or HSC modules, or through intelligent devices that convert pulses to digital process values.

| Path | Description | Considerations |
| --- | --- | --- |
| HSC or counter module on a backplane | Dedicated hardware counts pulses and reports a count or frequency to the controller | Data is sampled at the module update rate or the network cycle, not each pulse |
| Remote I/O counter module (EtherNet/IP, PROFINET, Modbus TCP) | Counter hardware at the field location. Count or frequency reported as I/O data | Network cycle time sets how often the controller sees updated values. Counters must be differenced with rollover handling |
| IO-Link sensor with pulse measurement | Sensor converts frequency to a scaled process value and transmits it digitally | Removes the need for analog or pulse wiring |
| Frequency transmitter to 4–20 mA (with HART) | F/I conversion at the field | Allows standard analog input and HART diagnostics |
| Smart drive with pulse input | Drive reads encoder or pulse command and exposes status via fieldbus | Reduces controller I/O load |

**Time stamping and synchronization:** for precise speed or flow calculation over a network, the interval $\Delta t$ between counter samples must be known accurately. The calculated frequency is:

$$f = \frac{\Delta N}{\Delta t}$$

If the sampling interval is derived from the controller's task period rather than a module-side time stamp, network jitter can introduce speed-estimation error. Some modules provide a module-side timestamp or a latched, hardware-computed frequency to avoid this problem. [Inference: availability varies by product.]

**Example: Rollover-Safe Flow Calculation**

```plaintext
VAR
    CountNew  : UDINT;   // current counter value from I/O
    CountOld  : UDINT;   // value from previous sample
    dN        : UDINT;
    dT_s      : REAL;    // sample interval, seconds
    K_factor  : REAL := 450.0;   // pulses per liter
    Flow_Lpm  : REAL;
    Freq_Hz   : REAL;
END_VAR

// Unsigned subtraction handles wrap-around for a free-running 32-bit counter
dN := CountNew - CountOld;
CountOld := CountNew;

IF dT_s > 0.0 THEN
    Freq_Hz  := UDINT_TO_REAL(dN) / dT_s;
    Flow_Lpm := 60.0 * Freq_Hz / K_factor;
END_IF;
```

The unsigned subtraction implements the modulo arithmetic automatically in most IEC 61131-3 runtimes with a 32-bit unsigned type matching the counter width. Verify that the counter width in the module (16 or 32 bit) matches the variable type, otherwise a modulo operation with the proper width must be applied explicitly. Runtime behavior can vary between platforms.

**Example: Time-Proportional PWM for a Heater (Software, Slow)**

```plaintext
VAR
    Duty_Pct   : REAL;            // 0..100 from a PID block
    Period     : TIME := T#10S;   // time-proportioning period
    tOn        : TIME;
    tmrCycle   : TON;
    Heater_DO  : BOOL;
END_VAR

IF Duty_Pct < 0.0   THEN Duty_Pct := 0.0;   END_IF;
IF Duty_Pct > 100.0 THEN Duty_Pct := 100.0; END_IF;

tOn := REAL_TO_TIME(Duty_Pct / 100.0 * TIME_TO_REAL(Period));

tmrCycle(IN := NOT tmrCycle.Q, PT := Period);

Heater_DO := tmrCycle.ET < tOn;
```

This pattern is suitable only for slow loads with large thermal inertia. Time arithmetic functions are implementation-specific, and faster PWM should use hardware outputs.

### Example: Modbus Access to Counter and Frequency Registers

A remote counter module exposes a 32-bit pulse count in two consecutive 16-bit input registers (high word first in this example) and a frequency in a third register scaled to 0.1 Hz units. The register map and word order are device-specific, so consult the manual.

Read 3 input registers starting at address 0 (Modbus TCP):

```plaintext
00 01 00 00 00 06 01 04 00 00 00 03
```

Suppose the response data is `0001 86A0 0FA0`.

| Register | Hex | Meaning |
| --- | --- | --- |
| 0 | 0x0001 | Count high word |
| 1 | 0x86A0 | Count low word |
| 2 | 0x0FA0 | Frequency (0.1 Hz units) |

$$N = 0x0001\,86A0 = 1\times65{,}536 + 34{,}464 = 100{,}000$$



$$f = \frac{0x0FA0}{10} = \frac{4000}{10} = 400.0\ \text{Hz}$$

If the module used low word first, the count would be interpreted differently, which is why word order must be confirmed.

### Pulse, Frequency, and PWM in HART Environments

Pulse and frequency signals are distinct from the 4–20 mA/HART analog world, but they interact with it in several ways:

- **Frequency transmitters** and flow transmitters with pulse outputs often have a configurable **pulse or frequency output** alongside the 4–20 mA output. Some devices combine HART on the current output with a separate pulse output for totalization.
- **Pulse scaling parameters** (pulse value, pulse width, maximum frequency) are commonly configured over HART or a vendor tool. Typical settings include pulses per unit volume, pulse width in ms, and the maximum output frequency, all device-specific.
- **Pulse width and maximum frequency** are linked. A transmitter's output pulse width limits its maximum frequency, with $f_{max} \le 1/(2\,t_{pulse})$ for a 50% duty minimum off time. Configuring a pulse value that would require more than $f_{max}$ at the maximum flow causes the output to saturate and lose counts. [Inference: some devices buffer or adjust. Behavior is device-specific.]
- **HART loops** use 4–20 mA for the primary variable. A frequency or PWM input in a HART transmitter (for example a field device accepting a PWM command) can be mapped to the analog output through scaling.

**Example: Pulse Value Selection**

A flow transmitter has a maximum flow of 360 m³/h and a maximum pulse frequency of 100 Hz. The pulse value must satisfy:

$$\text{Pulse value} \ge \frac{Q_{max}}{3600\,f_{max}} = \frac{360}{3600 \times 100} = 0.001\ \text{m}^3/\text{pulse} = 1\ \text{L/pulse}$$

Choosing 1 L per pulse gives 100 Hz at maximum flow. Choosing 0.5 L per pulse would require 200 Hz and exceed the limit.

### Comparison of Signal Types

| Characteristic | Analog (4–20 mA) | Frequency/pulse | PWM |
| --- | --- | --- | --- |
| Information carried in | Current amplitude | Repetition rate or count | Duty cycle |
| Noise sensitivity | Moderate (current loop is robust) | Edge-based, tolerant to amplitude noise, sensitive to false edges | Tolerant in the digital domain |
| Resolution | Limited by ADC and DAC | Depends on gate time and clock | Depends on timer resolution |
| Totalization | Requires integration | Inherent (counting gives total with no accumulating error from analog drift) | Not applicable |
| Wire count | 2-wire loop possible | 2-wire (Namur), 3-wire typical | 3-wire or 2-wire with supply |
| Wiring distance | Long | Medium to long (depends on output type) | Short to medium, or via driver |
| Diagnostics | Live-zero (4 mA) detects wire break | Loss of signal is ambiguous with zero flow unless an extra method is used | Stuck at 0% or 100% ambiguous with a fault |
| Typical uses | Process variables | Flow, speed, energy, position | Power control, valve and motor drive, LED dimming |

Pulse signals have no **live zero**, so a dead sensor looks like zero flow. Diagnostics such as a Namur line-fault window (open and short detection by current thresholds), a separate status signal, or a plausibility check against other process variables are commonly used.

#### Namur Pulse Inputs

Namur sensors per EN 60947-5-6 typically switch the current between about 1 mA or less and about 3 mA or more through two wires. An isolating barrier or Namur amplifier converts the current into a relay or transistor signal and flags currents outside the valid window as wire break (very low current, below roughly 0.2 mA) or short circuit (above roughly 6 to 8 mA). Exact thresholds are defined in the standard and the amplifier datasheet.

### Selection and Application Guidance

```mermaid
flowchart TD
    A[Pulse or PWM requirement] --> B{Input or output?}
    B -->|Input signal| C{Signal frequency?}
    B -->|Output signal| D{Purpose?}
    C -->|Below about 100 Hz, clean contact| E[Standard discrete input with debounce filter]
    C -->|Above 100 Hz or any encoder| F[High-speed counter input or counter module]
    C -->|Hazardous area sensor| G[Namur isolator then counter input]
    F --> H{Direction or position needed?}
    H -->|Yes| I[Quadrature decoding 4x, use index Z for home]
    H -->|No| J[Frequency or totalizer mode]
    D -->|Heater or slow load| K[Time-proportional output, SSR, seconds-scale period]
    D -->|Valve, motor, LED| L[Hardware PWM channel with matching frequency]
    D -->|Stepper or servo command| M[Pulse train output, line-driver capable]
    D -->|Analog loop interface| N[PWM to analog converter or analog output module]
    K --> O[Check SSR or transistor rating and suppression]
    L --> O
    M --> P[Check maximum pulse frequency and cable type]
    N --> Q[Filter, buffer, and verify scaling]
```

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Count increments erratically or too fast | Electrical noise, switch bounce, low threshold | Add or increase input filter, check shielding and grounding, use Schmitt-trigger input |
| Count too low | Input filter too long, pulses narrower than minimum, scan-limited input | Use HSC input, shorten filter, check pulse width with an oscilloscope |
| Frequency reading unstable at low frequency | Gate-time method with few counts | Switch to period measurement or lengthen the gate |
| Frequency reads zero | Open wire, wrong sinking/sourcing type, no sensor supply | Verify supply, polarity, and input type match |
| Signal stuck high or low | NPN/PNP mismatch, missing pull-up or pull-down | Check output type against input type, add pull-up if open-collector |
| Encoder direction reversed | A and B swapped | Swap channels or invert direction in configuration |
| Position drift over time | Missed counts, noise, mechanical slippage, lost index reference | Check noise, use differential outputs, confirm index homing |
| Flow total drifts | Wrong K-factor, rollover not handled, pulse loss at high flow | Verify scaling, rollover arithmetic, and maximum frequency |
| Motor or valve overheats under PWM | Frequency too low causing high ripple, or too high causing switching loss | Adjust PWM frequency per device recommendation |
| Audible whine from motor or valve | PWM frequency in audible band | Raise frequency above about 16–20 kHz where the drive supports it |
| Heater cycling shortens SSR or relay life | Too short a cycle on an electromechanical relay | Use an SSR or lengthen the period |
| Analog output from PWM filter sluggish or rippled | RC time constant too large or too small | Rebalance RC against PWM frequency, add buffer |

### Best Practices

- Identify the electrical output type of the sensor (NPN, PNP, push-pull, line driver, Namur, magnetic) and select a compatible input before ordering hardware.
- Use high-speed counter hardware for any signal above the standard input filter and scan capability, and for all quadrature encoders.
- Set input filter times just below the shortest valid pulse width to reject noise without losing counts.
- Choose between gate-time and period measurement according to the expected frequency range, or use reciprocal counting.
- Handle counter rollover with modular arithmetic and poll fast enough to avoid multiple wraps between samples.
- Calculate the maximum pulse frequency at the highest process condition and confirm it is within both the sensor and the input module limits.
- Use shielded twisted-pair cable, route it away from power and drive cables, and prefer differential line drivers for long or high-speed runs.
- Choose PWM frequency based on the load: high enough to smooth current and avoid audible noise, low enough to limit switching loss and EMI.
- Provide a freewheel path for inductive PWM loads and suppress per the output technology.
- Use transistor or solid-state outputs for PWM and pulse trains. Do not use relay outputs for anything beyond very slow switching.
- Add independent diagnostics (Namur line monitoring, plausibility checks, or a status signal) because pulse signals lack a live zero.
- Document K-factors, pulse values, encoder PPR, scaling ranges, and filter settings in the I/O and instrument database.
- Do not use standard (non-safety) pulse inputs for safety functions. Safety speed and position monitoring use certified safety encoders and safety-rated modules.

**Conclusion**

Pulse, frequency, and PWM signals encode information in time. Frequency and pulse-count signals carry flow, speed, position, and energy data with inherent digital robustness and natural totalization, while PWM carries commanded power or position using efficient switching. Successful implementation depends on matching the electrical output type to the input, selecting a measurement method suited to the frequency range, using hardware counters for fast signals, handling rollover and scaling correctly, and applying proper wiring and noise-control practices. Because pulse signals have no inherent live zero, designers add line monitoring or plausibility checks to detect failures. Understanding these principles allows engineers to integrate flowmeters, encoders, drives, and valves into controllers directly or across industrial networks and to bridge between pulse and 4–20 mA/HART domains where required.

**Related Topics**

- High-speed counter module configuration (preset, compare, latch, and gate functions)
- Incremental and absolute encoders (SSI, BiSS, EnDat) and their interfaces
- Namur sensors and intrinsically safe isolators (EN 60947-5-6)
- Flowmeter technologies (turbine, vortex, magnetic, Coriolis) and K-factors
- Motion control pulse interfaces (step/direction, CW/CCW, A/B)
- PWM motor drives, inverter output, and EMC considerations
- Proportional valve drives, dither, and current-controlled PWM
- Time-proportional control with solid-state relays
- Frequency-to-current and PWM-to-4–20 mA converters
- IO-Link process data for pulse and counter devices
- HART device configuration of pulse and frequency outputs
- Signal integrity, termination, and RS-422 line drivers