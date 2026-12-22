## ADC and DAC Selection


### Purpose and Scope

An **analog-to-digital converter (ADC)** turns a continuous voltage into a digital code. A **digital-to-analog converter (DAC)** turns a digital code into a voltage or current. In robotics and automation they are the boundary between the physical world and the control software. ADCs digitize motor currents, bus voltages, load cells, thermocouples, sin/cos encoders and analog joysticks. DACs drive analog servo command inputs (±10 V), 4–20 mA loop outputs, bias and trim supplies, and proportional valve drivers.

Selection is a matching problem. The converter's resolution, speed, accuracy, latency, interface and power must fit the signal, the control loop and the error budget, without paying for performance the rest of the chain cannot use.

| Question | Why it decides the choice |
| --- | --- |
| What is the signal bandwidth and required update rate? | Sets sample rate and architecture family |
| How much accuracy and resolution does the measurement need? | Sets bits, INL, drift and reference quality |
| How much delay can the control loop tolerate? | Sets latency limits (filter delay, pipeline delay) |
| How many channels, and must they be simultaneous? | Sets multiplexing versus per-channel conversion |
| What are the source impedance and input range? | Sets the input driver and front-end design |
| What safe state must an output take at power-up or fault? | Sets DAC reset and power-on behavior |

**Key Points**

- Converter selection is driven by the **system requirement**, not by the highest datasheet number. A 24-bit converter behind a noisy sensor delivers a 24-bit number with perhaps 14 meaningful bits.
- **Resolution** (how many codes), **accuracy** (how close the code is to truth), **precision** (repeatability) and **speed** are different properties that trade against each other.
- In feedback control, **latency** often matters more than throughput. A converter with a high output rate but long filter delay can destabilize a current or position loop.
- DACs have one additional concern that ADCs lack: the **output state at power-up, reset and fault**, because that state physically moves an actuator.

---

### Fundamentals

#### Transfer Function and Resolution

For an ideal $N$-bit converter with full-scale range $\text{FSR}$, the least significant bit is

$$\text{LSB}=\frac{\text{FSR}}{2^{N}}$$

An ideal unipolar ADC output code is $D=\left\lfloor V_{in}/\text{LSB}\right\rfloor$, limited to $0\ldots 2^{N}-1$. An ideal unipolar DAC produces

$$V_{out}=V_{ref}\,\frac{D}{2^{N}}$$

so the maximum code gives a voltage one LSB below $V_{ref}$. Bipolar converters use **offset-binary** or **two's-complement** coding, and the data format must match the software.

#### Quantization Noise and Ideal SNR

Quantization error is bounded by $\pm\tfrac12\text{LSB}$. Modeled as uniform white noise, its rms value is

$$e_{q,rms}=\frac{\text{LSB}}{\sqrt{12}}$$

For a full-scale sine wave, the ideal signal-to-noise ratio is

$$\text{SNR}_{ideal}=6.02N+1.76\ \text{dB}$$

**Example**

A 16-bit ADC with $\text{FSR}=5\ \text{V}$ has $\text{LSB}=5/65536\approx76.3\ \mu\text{V}$. Its quantization noise is $76.3/\sqrt{12}\approx22\ \mu\text{V}$ rms. Its ideal SNR is $6.02(16)+1.76\approx98.1\ \text{dB}$.

#### Effective Resolution Metrics

Real converters are characterized by **SINAD** (signal-to-noise-and-distortion ratio), from which the **effective number of bits (ENOB)** follows:

$$\text{ENOB}=\frac{\text{SINAD}-1.76}{6.02}$$

For DC and slow signals, noise is often quoted directly:

$$N_{eff}=\log_2\!\left(\frac{\text{FSR}}{v_{n,rms}}\right),\qquad N_{nf}=\log_2\!\left(\frac{\text{FSR}}{6.6\,v_{n,rms}}\right)$$

$N_{eff}$ is **effective resolution** (rms basis). $N_{nf}$ is **noise-free resolution**, which uses the peak-to-peak noise, about 6.6 times the rms value for Gaussian noise. Noise-free resolution is the honest figure when the last digit must not flicker.

**Example**

$\text{FSR}=5\ \text{V}$ and $v_{n,rms}=10\ \mu\text{V}$ gives

$$N_{eff}=\log_2\!\left(\frac{5}{10\times10^{-6}}\right)\approx18.9\ \text{bits},\qquad N_{nf}=\log_2\!\left(\frac{5}{66\times10^{-6}}\right)\approx16.2\ \text{bits}$$

A converter sold as "24-bit" delivers 16.2 noise-free bits in this case.

#### Sampling and Aliasing Refresher

**Aliasing** occurs when energy above half the sample rate $f_s/2$ folds into the baseband and becomes indistinguishable from signal. An **anti-alias filter** (analog, or analog plus digital in oversampled converters) must attenuate energy above $f_s-f_{sig}$ below the converter's noise floor. Practical control systems sample at 5 to 20 times the loop bandwidth rather than the bare Nyquist minimum of 2 times, because delay and reconstruction error grow as sampling approaches Nyquist.

#### Sample-Clock Jitter

Timing uncertainty converts signal slew rate into amplitude error, limiting SNR:

$$\text{SNR}_{jitter}=-20\log_{10}\!\left(2\pi f_{in}\,t_{j}\right)$$

**Example**

A 100 kHz input with 100 ps rms total jitter gives $\text{SNR}_{jitter}=-20\log_{10}(2\pi\times10^{5}\times10^{-10})\approx84\ \text{dB}$, or about 13.7 bits. This term matters mainly for high-frequency inputs. At low input frequencies the same jitter is negligible.

---

### Specifications That Matter

#### Static (DC) Specifications

| Specification | Meaning | Selection relevance |
| --- | --- | --- |
| **Offset error** | Code or voltage shift at zero input | Usually calibratable, but it drifts with temperature |
| **Gain error** | Slope error relative to ideal | Calibratable, dominated by reference and internal gain drift |
| **DNL** (differential nonlinearity) | Deviation of each code step width from 1 LSB | DNL below −1 LSB means **missing codes** in an ADC, and loss of **monotonicity** in a DAC |
| **INL** (integral nonlinearity) | Deviation of the transfer curve from a straight line | Not removable by two-point calibration, so it sets absolute accuracy |
| **Temperature drift** | Offset and gain change per °C | Often the dominant term over temperature |
| **Monotonicity** (DAC) | Output never reverses as the code increases | Essential for closed-loop trim and control |

#### Dynamic (AC) Specifications

| Specification | Meaning |
| --- | --- |
| **SNR** | Signal power over noise power, excluding harmonics |
| **THD** | Total harmonic distortion |
| **SINAD** | Signal over noise plus distortion, the basis of ENOB |
| **SFDR** | Spurious-free dynamic range, the gap to the largest spur |
| **Input bandwidth** | Analog bandwidth of the sample-and-hold, which can exceed $f_s/2$ |
| **Aperture jitter** | Sampling-instant uncertainty |

#### Timing Specifications

| Specification | Meaning | Why it matters in control |
| --- | --- | --- |
| **Throughput** | Conversions per second | Sets the highest sample rate |
| **Latency** | Delay from input to valid output code | Adds phase lag in feedback loops |
| **Conversion and acquisition time** | Time for conversion and for the sampling capacitor to charge | Bounds the driver design |
| **Settling time** (DAC) | Time to reach the final value within a tolerance after a code change | Bounds the update rate and loop bandwidth |
| **Glitch impulse** (DAC) | Transient energy (typically quoted in nV·s) at major code transitions | Couples into sensitive actuators or downstream ADCs |
| **Channel skew** | Sampling-time difference between channels | Corrupts phase-sensitive measurements (for example three-phase current) |

---

### ADC Architectures

#### Comparison

| Architecture | Typical resolution | Typical rate | Latency | Strengths | Limitations |
| --- | --- | --- | --- | --- | --- |
| **SAR** (successive approximation) | 8 to 18 bits | Tens of kSPS to a few MSPS (some parts reach tens of MSPS) | Single conversion, deterministic | Low latency, easy multiplexing, low power, good for control loops | Needs a capable input driver and a low-impedance reference |
| **Sigma-delta (ΣΔ)** | 16 to 24 bits | 1 SPS to roughly 1 MSPS output (modulators clock much faster) | Digital-filter delay, several output periods | Highest resolution, built-in filtering, relaxed anti-alias | Filter latency, settling after channel switch |
| **Pipeline** | 8 to 16 bits | 10 MSPS to hundreds of MSPS | Fixed, several to tens of clock cycles | High speed and moderate resolution | Latency, power, weaker DC accuracy |
| **Flash** | Up to about 8 bits | Hundreds of MSPS to GSPS | Minimal | Fastest | Comparator count doubles per bit, high power |
| **Integrating (dual-slope)** | 16 to 20+ bits | Roughly 1 to 100 SPS | Long | Strong mains rejection, excellent linearity | Very slow |
| **Integrated AFE ADC** | 16 to 24 bits | Sensor dependent | Sensor dependent | In-amp, PGA, excitation, reference, diagnostics in one device | Less topology freedom |

The figures are representative orders of magnitude, and individual parts vary widely.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 390" width="720" height="390" role="img" aria-label="Approximate resolution versus sample rate map for ADC architectures">
<rect x="0" y="0" width="720" height="390" fill="#ffffff" stroke="#999999" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#000000">ADC Architecture Map: Resolution vs Sample Rate (svg_diagram)</text>
<line x1="90" y1="60" x2="90" y2="300" stroke="#000000" stroke-width="1.5" />
<line x1="90" y1="300" x2="660" y2="300" stroke="#000000" stroke-width="1.5" />
<line x1="153" y1="60" x2="153" y2="300" stroke="#e0e0e0" />
<line x1="217" y1="60" x2="217" y2="300" stroke="#e0e0e0" />
<line x1="280" y1="60" x2="280" y2="300" stroke="#e0e0e0" />
<line x1="343" y1="60" x2="343" y2="300" stroke="#e0e0e0" />
<line x1="407" y1="60" x2="407" y2="300" stroke="#e0e0e0" />
<line x1="470" y1="60" x2="470" y2="300" stroke="#e0e0e0" />
<line x1="533" y1="60" x2="533" y2="300" stroke="#e0e0e0" />
<line x1="597" y1="60" x2="597" y2="300" stroke="#e0e0e0" />
<line x1="660" y1="60" x2="660" y2="300" stroke="#e0e0e0" />
<line x1="90" y1="273" x2="660" y2="273" stroke="#e0e0e0" />
<line x1="90" y1="220" x2="660" y2="220" stroke="#e0e0e0" />
<line x1="90" y1="167" x2="660" y2="167" stroke="#e0e0e0" />
<line x1="90" y1="113" x2="660" y2="113" stroke="#e0e0e0" />
<rect x="90" y="60" width="380" height="107" fill="#1565c0" fill-opacity="0.25" stroke="#1565c0" stroke-width="2" />
<rect x="217" y="140" width="316" height="133" fill="#2e7d32" fill-opacity="0.25" stroke="#2e7d32" stroke-width="2" />
<rect x="470" y="167" width="164" height="80" fill="#ef6c00" fill-opacity="0.25" stroke="#ef6c00" stroke-width="2" />
<rect x="560" y="273" width="100" height="27" fill="#ad1457" fill-opacity="0.25" stroke="#ad1457" stroke-width="2" />
<text x="280" y="104" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Sigma-Delta</text>
<text x="280" y="121" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">16-24 bit, precision DC to audio band</text>
<text x="375" y="236" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">SAR</text>
<text x="375" y="252" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">8-18 bit, control loops</text>
<text x="590" y="203" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Pipeline</text>
<text x="590" y="219" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">10-16 bit</text>
<text x="610" y="291" text-anchor="middle" font-family="sans-serif" font-size="10" font-weight="bold" fill="#000000">Flash (4-8 bit)</text>
<text x="82" y="304" text-anchor="end" font-family="sans-serif" font-size="10" fill="#000000">6</text>
<text x="82" y="277" text-anchor="end" font-family="sans-serif" font-size="10" fill="#000000">8</text>
<text x="82" y="224" text-anchor="end" font-family="sans-serif" font-size="10" fill="#000000">12</text>
<text x="82" y="171" text-anchor="end" font-family="sans-serif" font-size="10" fill="#000000">16</text>
<text x="82" y="117" text-anchor="end" font-family="sans-serif" font-size="10" fill="#000000">20</text>
<text x="82" y="64" text-anchor="end" font-family="sans-serif" font-size="10" fill="#000000">24</text>
<text x="90" y="318" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">1</text>
<text x="153" y="318" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">10</text>
<text x="217" y="318" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">100</text>
<text x="280" y="318" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">1k</text>
<text x="343" y="318" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">10k</text>
<text x="407" y="318" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">100k</text>
<text x="470" y="318" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">1M</text>
<text x="533" y="318" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">10M</text>
<text x="597" y="318" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">100M</text>
<text x="660" y="318" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">1G</text>
<text x="375" y="340" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Sample rate (samples per second, log scale)</text>
<text x="28" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000" transform="rotate(-90 28 180)">Resolution (bits)</text>
<text x="375" y="368" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">Regions are approximate and illustrative; individual parts can fall outside them.</text>
</svg>

#### SAR ADCs

A SAR ADC runs a binary search with an internal DAC and a comparator, one bit per clock cycle, after a sample-and-hold captures the input. Conversion time is roughly $N/f_{clk}$ plus the acquisition time. The result is available immediately after conversion, so latency equals one conversion period. That is the main reason SAR converters dominate motor-control and fast-loop measurement.

**Input driving.** The sampling capacitor pulls a charge spike from the driver at each acquisition. The driver must settle to $N$-bit accuracy within the acquisition window. For a single-pole response, settling to within ½ LSB takes about $(N+1)\ln 2$ time constants, which is 11.8 $\tau$ at $N=16$. A common solution is an **RC charge bucket** (a capacitor from the input node to ground, with a series resistor from the driver), sized so the capacitor supplies the charge spike and the resistor isolates the amplifier. Always follow the converter's recommended driver circuit.

**Example**

For a 16-bit SAR with a 300 ns acquisition window, the driver's effective time constant must satisfy $11.8\,\tau\le300\ \text{ns}$, so $\tau\le25\ \text{ns}$ (a closed-loop bandwidth of about 6 MHz).

#### Sigma-Delta ADCs

A ΣΔ converter oversamples the input with a low-resolution (often 1-bit) modulator running at $f_{mod}$ much higher than the signal bandwidth. It shapes quantization noise toward high frequency, and a digital **decimation filter** (commonly a sinc-type filter) removes that noise and reduces the rate to the output data rate (ODR). The **oversampling ratio (OSR)** is $f_{mod}$ divided by the output rate. For an $L$-th order modulator with an $N$-bit quantizer, the ideal in-band signal-to-quantization-noise ratio is

$$\text{SQNR}\approx6.02N+1.76-10\log_{10}\!\left(\frac{\pi^{2L}}{2L+1}\right)+(20L+10)\log_{10}(\text{OSR})\ \text{dB}$$

**Example**

A second-order ($L=2$), 1-bit ($N=1$) modulator with $\text{OSR}=64$:

$$\text{SQNR}\approx7.78-12.9+50\log_{10}(64)\approx7.78-12.9+90.3\approx85\ \text{dB}$$

That is about 14 bits from a 1-bit quantizer. [Inference: this is the ideal model. Real modulators are limited by thermal noise, reference noise and loop nonidealities.]

**Filter behavior that affects selection**

- A decimating sinc filter of any order has nulls at integer multiples of the output data rate. Setting the ODR to 50 Hz places a null at 50 Hz and its harmonics. An ODR of 10 Hz places nulls at 50 Hz and 60 Hz together.
- A $K$-th order sinc filter needs roughly $K$ output periods to settle fully after a step or a channel change, which cuts the effective per-channel rate in multiplexed use. Some converters offer single-cycle-settling filter modes that trade noise for speed.
- Lower ODR gives lower noise. The datasheet noise table, indexed by data rate and gain, is the governing specification.
- Filter group delay adds to loop latency (see the current-sensing example below).

#### Pipeline and Flash ADCs

A **pipeline** converter spreads conversion across cascaded stages, each resolving a few bits and passing a residue forward, so it converts one sample per clock but with a fixed multi-cycle latency. It suits vision front ends, ultrasonic and radar-class systems, and high-speed acquisition. A **flash** converter uses $2^N-1$ comparators to convert in one step, so its size and power double with each added bit. It is usually found as a sub-block inside pipeline converters or in very fast, low-resolution roles.

#### Integrating ADCs

A dual-slope converter integrates the input for a fixed time, then integrates a reference of opposite polarity until the capacitor is discharged. Choosing the integration time as an integer multiple of the mains period rejects mains interference strongly. It is precise and slow, and it appears mainly in bench meters and slow precision instrumentation.

#### Microcontroller-Integrated ADCs

Most microcontrollers include a 10- to 16-bit SAR converter with a multiplexer. They suit housekeeping (battery voltage, board temperature, potentiometers, coarse analog inputs). Their effective resolution is usually well below the nominal bit count because of digital noise on the same die and a reference often tied to the supply [Inference: the degradation depends on the device, its clocking and layout]. Precision channels (load cells, shunts requiring tight accuracy) are better served by an external converter with a dedicated reference.

---

### DAC Architectures

#### Comparison

| Architecture | Typical resolution | Strengths | Limitations |
| --- | --- | --- | --- |
| **Resistor string (Kelvin divider)** | 8 to 16 bits | Inherently monotonic, small glitch | Code-dependent output impedance (needs a buffer), area grows as $2^N$ |
| **R-2R ladder** | 12 to 20 bits | Scales to high resolution, good linearity | Glitch at major-carry code transitions, matching-limited |
| **Segmented (string plus R-2R)** | 12 to 20 bits | Combines monotonic coarse steps with fine resolution | More complex |
| **Current-steering** | 10 to 16 bits | Very high update rates (hundreds of MSPS to GSPS), good for waveform synthesis | Current output, needs I/V conversion, rarely used for DC control |
| **ΣΔ DAC** | 16 to 24 bits | Very high resolution at low rates, audio | Digital filter latency, limited bandwidth |
| **PWM plus low-pass filter** | Timer limited | No converter IC, free on most microcontrollers | Ripple versus bandwidth trade, output depends on supply and filter |

**PWM DAC trade-off.** With a timer clock $f_{clk}$ and $N$-bit duty resolution, the PWM frequency is $f_{clk}/2^{N}$. At $f_{clk}=100\ \text{MHz}$, 12 bits gives about 24.4 kHz and 16 bits gives about 1.5 kHz. A lower PWM frequency demands a slower (lower-bandwidth) output filter to suppress ripple. A PWM DAC is acceptable for slow trims and indicators. It is a weak choice for accurate command signals.

#### Output Types

| Output | Typical use | Notes |
| --- | --- | --- |
| **Voltage, unipolar (0 to 5 V, 0 to 10 V)** | Analog command inputs, bias | Internal amplifier or external buffer |
| **Voltage, bipolar (±5 V, ±10 V)** | Servo velocity or torque command | Needs dual supplies or an internal charge pump, gain network sets accuracy |
| **Current (4–20 mA, 0–20 mA)** | Industrial loops, long cables | Loop driver with compliance voltage, tolerates cable resistance |
| **Current-output (unbuffered)** | High-speed or transimpedance stages | External I/V converter sets accuracy and settling |

#### Static Transfer with Gain Stage

For a DAC followed by a gain network $G$ (for example to reach ±10 V from a lower internal range), the gain resistors' tolerance and drift add directly to the output error:

$$V_{out}=G\left(V_{ref}\frac{D}{2^{N}}-V_{os}\right)$$

Converters with integrated, trimmed output ranges remove most of this error.

#### Dynamic Behavior of DAC Outputs

A DAC holds each code until the next update, which is a **zero-order hold**. Its frequency response is

$$|H(f)|=\left|\frac{\sin(\pi f/f_s)}{\pi f/f_s}\right|$$

with a pure delay of half an update period ($T_s/2$). At $f=f_s/4$ the magnitude is $\sin(\pi/4)/(\pi/4)\approx0.900$, a loss of about 0.9 dB. For control loops the practical consequence is the $T_s/2$ phase lag, which must be counted in the loop's delay budget.

**Key Points**

- **Settling time** is specified to a tolerance (for example ±½ LSB for a full-scale step). A precision 16-bit voltage output may need 10 or more time constants of its output stage.
- **Glitch impulse** appears at major transitions (for example midscale, from $011\ldots1$ to $100\ldots0$) because different bit switches change at slightly different times. A glitch is acceptable for a slow valve driver, but it can disturb a sensitive downstream ADC or a high-gain actuator input.
- **Power-on and reset state** (zero-scale, midscale or a programmed value) should be chosen so that an unpowered or resetting controller leaves the actuator in a safe state. Many DAC families offer a pin or register to select this behavior, and some add a watchdog-style output timeout or a clear pin.
- **Output noise density** and low-frequency noise set the DAC's effective resolution for slow, precise commands, just as ADC noise does for measurement.

---

### Selection Methodology

#### Selection Flow

```mermaid
flowchart TD
    A["Define signal: range, bandwidth, source impedance, channels"] --> B["Define performance: accuracy, noise-free bits, drift, latency"]
    B --> C{"ADC or DAC?"}
    C -- "ADC" --> D{"Signal bandwidth"}
    C -- "DAC" --> K["Choose output type: voltage, current, range, bipolar"]
    D -- "DC to about 1 kHz, high resolution" --> E["Sigma-delta or integrated AFE ADC"]
    D -- "1 kHz to 10 MHz, low latency" --> F["SAR ADC, simultaneous if phase matters"]
    D -- "Above 10 MHz" --> G["Pipeline or fast SAR"]
    E --> H["Check filter latency, settling after mux, noise table at chosen gain and rate"]
    F --> I["Design driver, charge bucket, reference buffer"]
    G --> I
    K --> L["Check settling, glitch, noise, power-on state, load drive"]
    H --> M["Reference, interface, power and layout"]
    I --> M
    L --> M
    M --> N["Error budget and cost check"]
    N --> O{"Meets requirement with margin?"}
    O -- "No" --> B
    O -- "Yes" --> P["Prototype verification and calibration plan"]
```

#### Translating Requirements into Converter Specifications

| System requirement | Derived converter specification |
| --- | --- |
| Resolve $\Delta x$ over a span $X$ | Noise-free bits at least $\log_2(X/\Delta x)$, plus 1 to 2 bits of margin for offset, overrange and calibration |
| Signal bandwidth $f_{sig}$ | Sample rate of at least 5 to 10 times $f_{sig}$ for control, or at least $2f_{sig}$ with a steep anti-alias filter for measurement |
| Loop update period $T_s$ | Converter plus filter latency well below $T_s$ (for example under 10% of $T_s$) |
| Three-phase or multi-axis phase accuracy | Simultaneous-sampling converter or multiple converters on a common trigger, channel skew small against the signal period |
| Drift budget over a temperature range $\Delta T$ | Offset and gain drift (ppm/°C) times $\Delta T$ below the allowed error, or a calibration scheme that removes it |
| Mains rejection | ΣΔ with notch at the mains frequency, or integrating converter |
| Long cable or harsh environment | Differential input, input protection, isolated converter or isolated digital interface |
| Safe failure | Power-on output state, fault and overrange flags, interface CRC, reference monitor |

#### Error Budget

Independent error contributions combine by root-sum-square (RSS):

$$\epsilon_{tot}=\sqrt{\sum_i\epsilon_i^{2}}$$

**Example**

For a 16-bit ADC channel, typical residual errors after calibration are INL of 2 LSB, offset drift of 3 LSB, gain drift of 4 LSB, reference drift of 3 LSB and noise of 1.5 LSB rms:

$$\epsilon_{tot}=\sqrt{2^{2}+3^{2}+4^{2}+3^{2}+1.5^{2}}=\sqrt{40.25}\approx6.3\ \text{LSB}$$

That is about 2.7 bits of loss, so the accuracy is comparable to a 13.3-bit ideal converter. The exercise shows where to invest. Shrinking noise to 0.5 LSB changes the total almost nothing, while halving gain and reference drift reduces it much more.

**Reference drift example.** A 5 ppm/°C reference over a 40 °C swing shifts by $5\times40=200\ \text{ppm}$. At 16 bits this is $65536\times200\times10^{-6}\approx13\ \text{LSB}$, but at 12 bits it is only $4096\times200\times10^{-6}\approx0.8\ \text{LSB}$. The same reference is adequate for a 12-bit system and inadequate for a 16-bit system.

---

### Input and Output Interface Considerations

#### ADC Input Types

| Input type | Description | Typical use |
| --- | --- | --- |
| **Single-ended** | One input referenced to ground | Simple, noise-tolerant environments |
| **Pseudo-differential** | Signal input plus a nominally constant reference input | Moderate noise rejection, ground-offset rejection |
| **Fully differential** | Two inputs that swing in opposition around a common mode | Best noise and distortion performance, typically needs a differential driver |

Check the input range, common-mode range, overvoltage tolerance and input impedance. A SAR input presents a dynamic, switched load. A ΣΔ input with switched-capacitor sampling has an input impedance that depends on the sampling rate and capacitor (buffered-input options reduce the load on high-impedance sources at the cost of a narrower input range and some added noise and offset).

#### Multichannel Strategies

| Strategy | Benefits | Drawbacks |
| --- | --- | --- |
| **Analog multiplexer plus one ADC** | Low cost and area | Settling and charge injection after each switch, sequential sampling skew, lower per-channel rate |
| **Converter with internal multiplexer** | Compact, known settling rules | Same skew, lower per-channel rate (ΣΔ needs filter settling per channel) |
| **Simultaneous-sampling SAR (per-channel sample-and-hold)** | Zero inter-channel skew | Higher cost, higher power |
| **One ΣΔ converter per channel** | Perfect isolation between channels, continuous filtering | Cost and board area |

#### Digital Interface

| Interface | Typical use | Notes |
| --- | --- | --- |
| **SPI** | Most precision ADCs and DACs | Readout time: 16 bits at 50 MHz SCLK is about 320 ns plus overhead. Eight channels in series take about 2.6 µs, so check that readout fits the loop period |
| **Parallel** | Older or fast SAR parts | Fast, but many pins |
| **Multi-lane SPI, LVDS serial** | Higher-rate converters | Fewer EMI problems than parallel, needs a capable receiver (FPGA or dedicated peripheral) |
| **I²C** | Slow housekeeping DACs, low-cost ADCs | Low throughput |
| **JESD204B/C** | GSPS-class ADCs and DACs | Serial high-speed links, FPGA based, deterministic latency modes [Inference: support and subclass depend on the device] |
| **Daisy-chain** | Many identical devices on one bus | Fewer chip-select lines, longer readout |

Design decisions around the interface:

- Use the converter's **data-ready** pin or conversion-complete interrupt so that software reads at a known latency, rather than polling blindly.
- For SAR converters, avoid digital activity on the converter's bus during the critical conversion window unless the datasheet permits it, because bus edges couple into the comparator.
- Use **DMA** or a hardware peripheral to keep jitter of the read timing out of the control loop.
- Timestamp samples from distributed nodes using a shared clock or distributed-clock mechanism when they feed sensor fusion.

---

### Reference, Power and Layout

#### Voltage Reference

The converter's accuracy is bounded by its reference, since a code is a ratio to $V_{ref}$.

| Consideration | Guidance |
| --- | --- |
| **Accuracy and drift** | Match to the error budget, using the ppm/°C and long-term stability figures |
| **Noise** | Use the 0.1 to 10 Hz noise (low-frequency) and the wideband noise, since ΣΔ and SAR converters fold reference noise into the result |
| **Drive** | SAR converters draw dynamic charge at the reference pin, so they need a **low-impedance reference buffer** and a decoupling capacitor at the pin, as the datasheet specifies |
| **Ratiometric designs** | When the sensor is excited from the same source as the converter reference (bridge, potentiometer, RTD with a reference resistor), excitation drift and noise cancel in the result and the reference accuracy requirement relaxes considerably |
| **Internal versus external** | Integrated references are convenient, while external references usually win on drift and noise in precision designs |

For a DAC, the reference sets the output scale directly, so reference drift appears one-to-one at the output. Multiplying DACs (external AC or variable reference) are an exception that uses this property deliberately.

#### Power and Layout

- Provide clean analog supplies (low-noise LDO rather than a direct switching-regulator output), and check the converter's **power-supply rejection** at the switching frequency of any nearby regulator.
- Decouple each supply and reference pin at the pin itself, using short, low-inductance connections.
- Keep the converter over an unbroken reference plane. Place it across the boundary between analog and digital regions so its return currents stay local.
- Keep clock and digital lines from crossing analog inputs, and keep the sampling clock clean (low jitter) for high-frequency signals.
- Follow the datasheet's **power sequencing** rules. Some converters and isolated DACs can be damaged, or output unintended values, if the digital supply is applied before the analog supply.
- Keep dissipating devices and the reference away from each other, so the thermal gradient does not shift the reference.

---

### Worked Design Examples

#### Example 1: Motor Phase-Current ADC

**Requirements**: Three-phase inverter, PWM at 20 kHz (50 µs period), phase currents up to ±30 A (span 60 A), current-loop bandwidth of about 2 kHz, current resolution better than 0.1% of span, one sample set per PWM period.

**Step 1: Resolution.** 0.1% of 60 A is 60 mA. A 12-bit converter gives $60/4096\approx14.6\ \text{mA}$ per LSB. With an ENOB of about 11 bits the effective step is about 29 mA, which meets the 60 mA target with a factor of two margin. The required SINAD is $6.02\times11+1.76\approx68\ \text{dB}$.

**Step 2: Timing.** The three phase currents must be sampled at the same instant, because a skew of only a few hundred nanoseconds at high frequency and current produces phase error in the rotating-frame transformation. A simultaneous-sampling 12-bit SAR at around 1 MSPS per channel, triggered by the PWM timer at a quiet instant of the switching cycle, is the natural choice.

**Step 3: Compare with an isolated ΣΔ modulator.** Suppose the alternative uses a 20 MHz modulator clock and a sinc3 filter with $\text{OSR}=64$. The output rate is $20\ \text{MHz}/64\approx312.5\ \text{kSPS}$. The filter's group delay is approximately $K(\text{OSR}-1)/2=3\times63/2\approx95$ modulator clocks, or about 4.7 µs at 20 MHz. A full settle takes about $3\times3.2\ \mu\text{s}\approx9.6\ \mu\text{s}$.

| Aspect | Simultaneous SAR | Isolated ΣΔ modulator plus sinc3 |
| --- | --- | --- |
| Latency | About 1 µs (conversion) | About 4.7 µs group delay |
| Fraction of the 50 µs period | About 2% | About 9% |
| Isolation | External isolator needed | Built into the modulator |
| Common-mode transient tolerance | Depends on front-end and isolation | High, rated as CMTI |

Both can meet the requirement. The SAR choice favors low latency and a non-isolated power stage. The ΣΔ choice favors galvanic isolation and robustness against common-mode transients, and the 4.7 µs delay must be compensated in the loop design.

#### Example 2: Precision Bridge Channel with a ΣΔ Converter

**Requirements**: Load cell of 10 mV full-scale output (excitation-referred), update rate of 10 SPS, target of at least 15 noise-free bits.

Take a **hypothetical** datasheet figure of 40 nV rms input-referred noise at 10 SPS and the selected gain. The peak-to-peak noise is $6.6\times40\ \text{nV}=264\ \text{nV}$, so

$$N_{nf}=\log_2\!\left(\frac{10\ \text{mV}}{264\ \text{nV}}\right)=\log_2(37{,}900)\approx15.2\ \text{bits}$$

This just meets the target. A 10 SPS rate also places notches at both 50 Hz and 60 Hz, and the sinc3 settling time of about 300 ms is acceptable for a slow force measurement. Always replace the hypothetical number with the datasheet's noise table at the chosen gain and data rate, and verify by a shorted-input measurement.

#### Example 3: DAC for a ±10 V Analog Command

**Requirements**: ±10 V velocity command to a servo drive, 16-bit, update at 10 kHz, settling to ½ LSB within 10 µs, safe zero output at power-up, drive a 10 kΩ load with 2 m of cable.

**Resolution.** $\text{LSB}=20\ \text{V}/65536\approx305\ \mu\text{V}$. If ±10 V corresponds to ±3000 rpm, one LSB is $6000/65536\approx0.092\ \text{rpm}$.

**Settling.** 16-bit settling needs about 11.8 time constants, so $\tau\le10\ \mu\text{s}/11.8\approx0.85\ \mu\text{s}$. The required output-stage bandwidth is at least $1/(2\pi\times0.85\ \mu\text{s})\approx190\ \text{kHz}$. Slew rate must allow a 20 V full-scale step to complete within the settling window, which suggests at least about 5 V/µs.

**Linearity.** An INL of ±4 LSB is about 61 ppm of full scale ($4/65536$), compared with the tolerance of the drive's own input stage and the command's noise floor.

**Safety and integration.** Select a part with a configurable **power-on state** (zero volts or midscale, depending on coding), a clear or reset pin, and ideally an output-hold or timeout on communication loss. Place a series resistor or filter at the output for cable and ESD protection, and treat the cable and load capacitance in the stability check of the output amplifier.

**Output (Selection Summary)**

| Parameter | Chosen specification |
| --- | --- |
| Resolution | 16 bits |
| Output range | ±10 V (software-selectable range preferred) |
| INL | ±4 LSB or better |
| Settling (full-scale step) | Under 10 µs to ±½ LSB |
| Power-on state | Zero volts, selectable |
| Interface | SPI with hardware update signal for simultaneous multi-channel updates |
| Protection | Output series resistance, ESD clamps, overvoltage tolerance |

---

### Calibration, Verification and Diagnostics

#### Calibration

| Technique | What it corrects |
| --- | --- |
| Two-point (zero and span) | Offset and gain of the complete chain |
| Multi-point or polynomial | Converter and sensor nonlinearity |
| ADC self-calibration | Internal offset and gain (many ΣΔ converters offer system and self-calibration modes) |
| Temperature compensation | Drift of offset and gain, using a temperature reading and stored coefficients |
| DAC trim per channel | Offset and gain of each DAC output, stored in non-volatile memory |
| Ratiometric design | Removes reference and excitation variation by construction |

Store coefficients with a checksum and a version, and re-verify after repair or component replacement.

#### Measuring ENOB with a Coherent Sine Wave

With **coherent sampling**, the input frequency satisfies

$$f_{in}=\frac{M}{N}f_s$$

where $N$ is the record length and $M$ is the number of input cycles in the record, with $M$ and $N$ relatively prime (commonly $M$ odd and $N$ a power of two). This places the signal exactly on one FFT bin, so no window function is needed and leakage is avoided.

```python
import numpy as np

def sinad_enob(x, m, amp_dbfs=0.0):
    """x: coherent record of N samples, m: signal FFT bin (M),
    amp_dbfs: input amplitude in dB relative to full scale (<= 0)."""
    x = np.asarray(x, dtype=float)
    x = x - x.mean()
    p = np.abs(np.fft.rfft(x)) ** 2
    p[0] = 0.0                      # remove DC
    sig = p[m]                      # coherent: all signal power in one bin
    nd = p.sum() - sig              # noise plus distortion
    sinad = 10 * np.log10(sig / nd)
    enob = (sinad - 1.76 - amp_dbfs) / 6.02
    return sinad, enob
```

#### Verification Plan

| Test | Purpose |
| --- | --- |
| Shorted-input record at the final gain and data rate | Measure rms and peak-to-peak noise, compute effective and noise-free resolution |
| Code histogram | Reveal missing codes, non-Gaussian noise and DNL |
| Coherent sine wave and FFT | Measure SNR, SINAD, THD, SFDR and ENOB in the actual board and supply environment |
| Slow ramp or precision DC sweep | Measure INL, offset and gain against a reference instrument |
| Channel-switch step test (multiplexed or ΣΔ) | Verify settling and crosstalk |
| DAC code sweep against a high-resolution meter | Verify INL, DNL and monotonicity, including major-carry transitions |
| DAC step response on an oscilloscope | Verify settling time, overshoot and glitch amplitude |
| Power cycle and reset test (DAC) | Confirm the output goes to the intended safe state every time, including brown-out |
| Temperature sweep | Confirm drift against the budget |
| Motors and switching loads running | Confirm the noise floor and spurs do not degrade in the installed system |

#### Diagnostic Table

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| ENOB much lower than the datasheet | Noisy reference or supply, poor driver settling, layout coupling, clock jitter | Buffer and filter the reference, verify driver settling, improve decoupling and grounding |
| Spurs at multiples of the switching frequency | Coupling from a regulator or power stage | Filter supply, move sampling instant, improve layout separation |
| Harmonic distortion rising with amplitude | Driver slew or bandwidth limit, dielectric nonlinearity in the filter capacitors | Use a faster driver, use C0G capacitors in the signal path |
| Gain error that depends on channel order | Insufficient settling after multiplexing | Increase acquisition time or lower the source impedance |
| Missing codes | DNL below −1 LSB in the converter, or reference instability | Verify reference and decoupling, choose a converter with guaranteed no missing codes |
| DAC output spikes at midscale | Major-carry glitch | Use a deglitched or string-type DAC, or add a filter if bandwidth allows |
| DAC output drifts | Reference drift, load regulation, thermal gradient | Improve reference, verify load, separate heat sources |
| Output jumps at power-up | Undefined reset state or supply sequencing | Select a device with a defined power-on state and follow the sequencing rules |

---

### Robotics-Oriented Selection Guide

| Application | Typical converter choice | Key reason |
| --- | --- | --- |
| Motor phase current | Simultaneous SAR (12 to 16 bits) or isolated ΣΔ modulator | Low latency, simultaneous sampling, or isolation |
| Load cell and force/torque | 24-bit ΣΔ with integrated PGA and ratiometric reference | Microvolt resolution with mains rejection |
| Thermocouple and RTD | ΣΔ with integrated excitation and cold-junction support | Low-level signals, slow update |
| Sin/cos encoder interpolation | Dual simultaneous SAR (12 to 16 bits) at high rate | Amplitude and phase accuracy over a fast rotation |
| Resolver or LVDT | Resolver-to-digital converter or simultaneous SAR with synchronous demodulation | AC-carrier demodulation |
| Battery and bus voltage monitoring | SAR with multiplexer or a dedicated monitor IC | Moderate accuracy, many channels |
| Vision front ends and ultrasonic/radar | Pipeline or high-speed SAR | High sample rate |
| Analog servo command (±10 V) | 16-bit voltage DAC with bipolar output range | Smooth, accurate command, safe power-on |
| Industrial 4–20 mA output | DAC with integrated loop driver | Cable-tolerant, fault-detectable |
| Analog trims and bias | Low-cost 8- to 12-bit DAC, potentially PWM | Modest requirements |

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Choosing by bit count alone | Extra bits digitize noise | Compare noise-free resolution and build a full error budget |
| Ignoring latency in a feedback loop | Reduced phase margin, instability | Include conversion, filter and hold delays in the loop design |
| Using a multiplexed converter where phase matters | Skew error between channels | Use simultaneous sampling or a common trigger |
| Underdriving a SAR input | Gain and linearity errors | Use the recommended buffer and charge-bucket network |
| Weak or unbuffered reference | Noise and gain error, especially with SAR dynamic load | Use a buffered low-noise reference with proper decoupling |
| Expecting a ΣΔ result immediately after a mux change | Corrupt readings | Wait for the filter to settle (several output periods) |
| Forgetting the DAC's power-on state | Actuator motion on boot or reset | Specify, configure and test the power-on and reset output |
| Relying on PWM DAC for accurate commands | Ripple, supply dependence | Use a true DAC for precision commands |
| Ignoring zero-order-hold delay | Unmodeled phase lag in the loop | Include $T_s/2$ in the loop model |
| Reading the SPI bus during the critical SAR conversion | Digital noise coupled into the result | Follow the datasheet's quiet-period guidance |
| Using a microcontroller ADC for precision channels | Poor ENOB | Use an external converter with a dedicated reference |
| Skipping verification with the system running | Noise only visible in the installed system | Measure noise and spurs with actuators and power stages active |

---

### Selection Checklist

- Signal range, bandwidth, source impedance and channel count are documented.
- Required noise-free resolution, accuracy, drift and latency are derived from the system requirement.
- The architecture (SAR, ΣΔ, pipeline, integrating, or integrated AFE) is justified against those requirements.
- Simultaneous versus multiplexed sampling is decided, and channel skew is checked.
- Input type, common-mode range, overvoltage tolerance and driver design are specified.
- The reference is chosen for noise, drift and drive capability, with a ratiometric connection where applicable.
- Filter latency, settling and aliasing are quantified and included in the loop and measurement design.
- For DACs, output range, settling, glitch, noise, load drive, and power-on and reset state are specified.
- The digital interface, readout time and synchronization mechanism fit the update period.
- An RSS error budget shows margin, and calibration and compensation are planned.
- Fault diagnostics (overrange flags, interface CRC, reference monitor, redundancy where needed) are included for safety-related channels.
- Verification tests (noise, FFT, linearity, step response, temperature, power cycling, in-system) are planned.

**Conclusion**

ADC and DAC selection is an engineering trade among resolution, accuracy, speed, latency, cost and robustness. Start from the physical requirement and the control loop, choose an architecture whose strengths match it (SAR for low-latency measurement, ΣΔ for precision low-frequency signals, pipeline for high speed, and string or segmented DACs for smooth, monotonic commands), then design the driver, reference, interface and layout so the converter achieves its specification in the real system. Verification by measurement, including with the power electronics running, is the only reliable confirmation.

**Related Topics**

- Anti-alias filter design and oversampling strategies
- Precision voltage references and ratiometric measurement
- Sigma-delta modulator theory and decimation filter design (sinc, FIR, sinc-plus-notch)
- SAR ADC driver design and reference buffering
- Motor current sensing and synchronization of ADC sampling to PWM
- DAC output stages: bipolar ranges, 4–20 mA loop drivers and HART
- Clock distribution and jitter budgeting for high-speed converters
- High-speed serial converter interfaces: LVDS and JESD204
- Calibration and compensation: polynomial fitting, temperature models and in-field recalibration
- Functional safety for analog inputs and outputs: diagnostics and redundancy