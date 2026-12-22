## Resolution, Accuracy, and Sampling Rate


### Overview

Three specifications define how faithfully a PLC analog input or output module represents a real-world signal: **resolution**, **accuracy**, and **sampling rate** (also called update rate or conversion rate). They are often confused with one another, yet they describe different qualities:

- **Resolution** is the smallest change in the signal that the module can represent in its digital value. It is a property of the digital representation (the number of bits).
- **Accuracy** is how close the module's reported value is to the true value of the signal. It is a property of the analog hardware, calibration, and environment.
- **Sampling rate** is how often the module measures the signal (or updates an output). It determines which signal dynamics can be tracked.

A module can have high resolution but poor accuracy (many digits that are wrong), or good accuracy but slow sampling (correct values that arrive too late for fast processes). Selecting a module requires evaluating all three against the needs of the application.

**Key Points**

- Resolution is about *granularity*, accuracy is about *correctness*, and sampling rate is about *timeliness*.
- Higher resolution does not imply higher accuracy.
- Faster sampling does not imply a faster PLC response, because scan time, filtering, and network or backplane transfer also contribute.
- Specifications are typically stated at a reference temperature and degrade across the operating range.

```mermaid
flowchart LR
    A["Analog signal in the field"] --> B["Input conditioning and filtering"]
    B --> C["Sample and hold"]
    C --> D["ADC conversion: resolution sets step size"]
    D --> E["Calibration correction: accuracy"]
    E --> F["Module buffer and backplane transfer"]
    F --> G["PLC scan reads value"]
    G --> H["Program scaling and control logic"]
```

### Resolution

#### Definition

Resolution is the number of discrete digital values the converter can produce across its full range. For an ADC with $n$ bits:

$$N_{codes} = 2^n$$

The smallest voltage (or current) step that changes the digital output by one count is the **least significant bit (LSB)**:

$$LSB = \frac{FSR}{2^n}$$

where $FSR$ is the full-scale range of the input. Some manufacturers use $2^n - 1$ in the denominator; the difference is negligible for resolutions above about 10 bits [Inference: confirm the convention in the module datasheet].

**Example**

A 12-bit module measuring a 0 to 10 V range:

$$LSB = \frac{10\ \text{V}}{4096} = 2.441\ \text{mV}$$

A 16-bit module on the same range:

$$LSB = \frac{10\ \text{V}}{65536} = 0.1526\ \text{mV}$$

#### Resolution Expressed in Several Ways

| Expression | Meaning | Example (12-bit, 4-20 mA) |
| --- | --- | --- |
| Bits | Number of ADC bits | 12 bits |
| Counts | Number of distinct codes | 4096 counts |
| LSB size | Step in signal units | $16\ \text{mA} / 4096 = 3.906\ \mu\text{A}$ |
| Percent of span | $100 / 2^n$ percent | $0.0244\%$ |
| Engineering units | Step in process units | See below |

**Example: Resolution in Engineering Units**

A pressure transmitter spans 0 to 250 bar on a 4-20 mA signal, read by a 12-bit input module (4-20 mA mapped across the full count range for simplicity):

$$\Delta P = \frac{250\ \text{bar}}{4096} = 0.061\ \text{bar per count}$$

With a 16-bit module:

$$\Delta P = \frac{250\ \text{bar}}{65536} = 0.0038\ \text{bar per count}$$

#### Unipolar vs Bipolar Ranges

For bipolar ranges (for example $\pm 10$ V), the full-scale range is 20 V, so the LSB is twice as large as for a 0 to 10 V range at the same bit count. Some vendors specify resolution as "15 bits plus sign" for a 16-bit bipolar converter. Resolution quoted as bits plus sign has 15 bits of magnitude, which gives half the step size of a unipolar 15-bit converter only when the same total range is compared.

**Example**

A 16-bit converter on $\pm 10$ V:

$$LSB = \frac{20\ \text{V}}{65536} = 0.3052\ \text{mV}$$

#### Effective Resolution vs Nominal Resolution

Nominal resolution is the number of bits in the converter output. **Effective resolution** (or effective number of bits, ENOB) accounts for noise and distortion, and is always less than or equal to the nominal value. Noise-free resolution (sometimes given as noise-free bits) is the number of bits that remain stable when the input is constant.

$$ENOB = \frac{SINAD - 1.76}{6.02}$$

where $SINAD$ is the signal-to-noise-and-distortion ratio in dB.

**Example**

A converter with a SINAD of 74 dB:

$$ENOB = \frac{74 - 1.76}{6.02} \approx 12.0\ \text{bits}$$

A "16-bit" module with only 12 bits of effective resolution will show the lowest four bits fluctuating randomly even with a perfectly constant input. [Inference: actual ENOB depends on the module design, filter setting, and operating conditions.]

#### Resolution Presented to the PLC

The raw count that the PLC reads does not always match the converter's native bit count. Vendors scale the converter result into a standard register format. Typical conventions include:

| Presentation | Description |
| --- | --- |
| Left-justified | Converter bits occupy the most significant bits; unused low bits are zero |
| Right-justified | Converter bits occupy the least significant bits |
| Normalized counts | Full range mapped to a fixed count span (for example 0 to 27648 or 0 to 32000) |
| Floating point | Value reported directly in engineering units |
| Engineering units integer | Value reported in scaled units such as 0.1 degree |

[Unverified] Count ranges and justification differ between vendors and module families, so the usable step size in the PLC may be coarser or finer than the ADC resolution. Verify in the module manual.

**Example**

A module maps its 4-20 mA input to 0 to 27648 counts, but its ADC is 13-bit (8192 codes). Because 27648 is greater than 8192, successive counts differ by about 3.4 units, so many register values are never produced. The *presented* resolution looks finer than the *real* resolution.

#### Digital-to-Analog Resolution

Analog output modules have an equivalent specification for the DAC. The smallest output step is:

$$\Delta V_{out} = \frac{FSR_{out}}{2^n}$$

**Example**

A 12-bit current output module spanning 4-20 mA:

$$\Delta I = \frac{16\ \text{mA}}{4096} = 3.9\ \mu\text{A}$$

Positioning a control valve to a fine tolerance is limited by this step size in addition to actuator hysteresis and deadband.

#### Why Resolution Matters

- Precision of measured values and of control moves (for instance, small valve position corrections in a PID loop).
- Detection of small process changes, such as slow drift.
- Smoothness of derivative action in PID control: coarse steps in the process variable produce noisy derivative terms.

#### Common Resolutions

| Typical resolution | Common applications |
| --- | --- |
| 8 to 10 bits | Legacy or low-cost modules, simple indication |
| 12 bits | General-purpose process monitoring and control |
| 14 to 16 bits | Standard industrial control; most mid-range PLC analog modules |
| 18 to 24 bits | Precision measurement, thermocouple and RTD modules, load cells |

[Inference] These ranges are generalizations; specific products vary.

### Accuracy

#### Definition

Accuracy is the maximum expected deviation between the module's reported value and the true value of the input signal, under stated conditions. It is the combined effect of several error sources and is commonly expressed as a percentage of full scale (FS), percentage of reading, or in absolute units.

#### Terms Used in Accuracy Discussions

| Term | Meaning |
| --- | --- |
| Accuracy | Total deviation from the true value |
| Precision / repeatability | Closeness of repeated readings of the same input |
| Resolution | Smallest representable step |
| Linearity | Deviation from a straight line response |
| Offset error | Constant shift at zero input |
| Gain error | Slope error (scale factor error) |
| Drift | Change in error with temperature or time |
| Stability | Ability to hold calibration over time |

A measurement can be repeatable (precise) yet inaccurate if there is a constant offset or gain error. Calibration corrects systematic errors but cannot remove random noise.

#### Specifying Accuracy

##### Percent of Full Scale

$$E_{abs} = \frac{\%FS}{100} \times FSR$$

**Example**

A module with $\pm 0.1\%$ of full scale accuracy on a 0 to 10 V range:

$$E_{abs} = 0.001 \times 10\ \text{V} = \pm 10\ \text{mV}$$

This error band is constant across the range, so it is a larger fraction of small readings. At a 1 V reading, the relative error is 1 percent.

##### Percent of Reading

$$E_{abs} = \frac{\%Reading}{100} \times Reading$$

**Example**

A module with $\pm 0.1\%$ of reading at 1 V:

$$E_{abs} = 0.001 \times 1\ \text{V} = \pm 1\ \text{mV}$$

The error scales with the signal. Percent-of-reading specifications are more favorable at low signal levels.

##### Combined Specification

Many datasheets state accuracy as a combination, for example $\pm(0.05\% \text{ of reading} + 0.02\% \text{ of range})$:

$$E_{abs} = \frac{0.05}{100}\times Reading + \frac{0.02}{100}\times FSR$$

##### Absolute Units

For temperature modules, accuracy is often stated in degrees (for example $\pm 0.5\ ^\circ\text{C}$), possibly depending on sensor type and range.

#### Error Sources

```mermaid
flowchart TD
    A["Total measurement error"] --> B["Module errors"]
    A --> C["Sensor and transmitter errors"]
    A --> D["Installation errors"]
    B --> B1["Offset and gain error"]
    B --> B2["Nonlinearity: INL and DNL"]
    B --> B3["Quantization error: plus or minus half LSB"]
    B --> B4["Temperature drift"]
    B --> B5["Noise and reference voltage error"]
    C --> C1["Transmitter accuracy"]
    C --> C2["Sensor drift and tolerance"]
    D --> D1["Wiring resistance and shunt tolerance"]
    D --> D2["Electrical noise and ground loops"]
    D --> D3["Cold junction or lead-wire effects"]
```

##### Quantization Error

Because the converter maps a continuous input onto discrete codes, the digital value differs from the true analog value by up to half an LSB:

$$E_q = \pm \frac{1}{2} LSB$$

**Example**

For a 16-bit module on 0 to 10 V, $E_q = \pm 0.076$ mV, which is negligible compared with a typical accuracy specification of several millivolts. For a 10-bit module, $E_q = \pm 4.9$ mV, which could dominate the error budget.

##### Offset Error

The difference between the actual and ideal output at zero input. A positive offset shifts all readings upward by a constant amount.

##### Gain Error

An error in the slope of the transfer function. The error grows in proportion to the signal and is most visible at full scale.

$$E_{gain} = \left(\frac{Gain_{actual}}{Gain_{ideal}} - 1\right) \times Reading$$

##### Nonlinearity

- **Integral nonlinearity (INL):** the maximum deviation of the actual transfer curve from the ideal straight line, expressed in LSBs.
- **Differential nonlinearity (DNL):** the deviation of each step width from the ideal 1 LSB step. A DNL below $-1$ LSB can produce missing codes.

##### Temperature Drift

Offset and gain errors change with ambient temperature, usually specified in ppm per degree Celsius or as a percentage of full scale per degree:

$$E_{drift} = TC \times (T - T_{cal}) \times FSR$$

where $TC$ is the temperature coefficient and $T_{cal}$ is the calibration (reference) temperature.

**Example**

A module has a drift specification of 25 ppm/°C of full scale, calibrated at 25 °C and operating at 55 °C on a 0 to 10 V range:

$$E_{drift} = 25\times10^{-6} \times 30 \times 10\ \text{V} = 7.5\ \text{mV}$$

This is on top of the base accuracy, and in a hot cabinet it can exceed it. [Unverified] Datasheets often provide separate accuracy figures at 25 °C and over the full operating temperature range; use the appropriate one for the installation.

##### Noise

Electrical noise on the signal adds random variation to the readings. Module filtering (analog and digital) and averaging reduce noise at the cost of a slower response.

##### Reference Voltage Error

The ADC compares the input to an internal reference. Reference error and its drift affect gain accuracy.

##### Shunt Resistor Error

Current inputs convert current to voltage across a precision shunt. The shunt tolerance and temperature coefficient add to the current measurement error.

$$V = I \times R_{shunt}$$

A shunt with $\pm 0.1\%$ tolerance introduces a gain error of up to $0.1\%$ in current measurements.

##### Crosstalk and Channel Settling

When a multiplexer switches between channels, residual charge from the previous channel can affect the next reading, particularly when the sources have high output impedance. Modules specify channel-to-channel crosstalk and settling behavior.

#### Combining Error Sources

Two approaches are common for estimating total error.

**Worst case (arithmetic sum):**

$$E_{total} = |E_1| + |E_2| + |E_3| + \dots$$

**Root sum of squares (RSS):** valid for independent, random error sources:

$$E_{total} = \sqrt{E_1^2 + E_2^2 + E_3^2 + \dots}$$

RSS gives a statistically more realistic estimate, while the arithmetic sum is conservative and guarantees a bound.

**Example: Error Budget for a Pressure Measurement**

A 0 to 100 bar measurement uses a transmitter, a 4-20 mA signal, and a PLC input module. Errors are expressed as a percent of the 100 bar span:

| Error source | Specification | Error (bar) |
| --- | --- | --- |
| Transmitter accuracy | ±0.075% of span | ±0.075 |
| Transmitter temperature effect | ±0.1% of span | ±0.100 |
| Input module accuracy | ±0.10% of full scale | ±0.100 |
| Module temperature drift | ±0.05% of full scale | ±0.050 |
| Quantization (16-bit) | ±0.5 LSB, about 0.0008% | ±0.0008 |

Arithmetic sum:

$$E_{worst} = 0.075 + 0.100 + 0.100 + 0.050 + 0.0008 = \pm 0.326\ \text{bar}$$

RSS:

$$E_{RSS} = \sqrt{0.075^2 + 0.100^2 + 0.100^2 + 0.050^2 + 0.0008^2} \approx \pm 0.171\ \text{bar}$$

In this budget, the 16-bit resolution contributes almost nothing; accuracy of the transmitter and module dominates. Spending money on higher resolution would not improve the overall measurement.

#### Accuracy vs Resolution: Comparison

| Aspect | Resolution | Accuracy |
| --- | --- | --- |
| Question answered | What is the smallest step? | How close to the true value? |
| Governed by | Number of ADC/DAC bits | Calibration, reference, linearity, drift, noise |
| Unit | Bits, counts, LSB | % FS, % reading, units |
| Can be improved by | Higher-bit converter, oversampling | Calibration, better components, temperature control |
| Effect of too little | Coarse, stepped values | Systematic deviation from the real value |
| Independent of the other? | Largely | Largely |

**Example**

Two modules measure a 5.000 V input:

- Module A (16-bit, accuracy ±0.5% FS on 0-10 V, so ±50 mV): reads 5.043 V. Many digits, but the true value is only known within ±50 mV.
- Module B (12-bit, accuracy ±0.05% FS, so ±5 mV): reads 5.002 V. Fewer digits, but closer to the true value.

Module A has the finer resolution, while Module B is more accurate.

#### Calibration

Calibration compares the module output to a known reference and adjusts offset and gain to minimize error.

- **Factory calibration:** performed by the manufacturer; stored in non-volatile memory.
- **Autocalibration:** the module periodically measures internal references (zero and full-scale) to compensate for drift.
- **Field calibration:** the user applies reference signals (for example from a calibrator at 4 mA, 12 mA, and 20 mA) and trims the module or adjusts scaling in the program.
- **Calibration interval:** defined by the manufacturer and the plant quality procedures; typically annual for critical measurements [Unverified: confirm in the module documentation and applicable quality standards].

Reference equipment should be traceable and substantially more accurate than the device being tested (a ratio of 4:1 or better is a common rule of thumb).

#### Stated Conditions

Accuracy figures are valid only under the conditions in the datasheet, which commonly include:

- A reference temperature, usually 25 °C
- A warm-up period after power-up
- A specified filter setting
- A specified input range (accuracy may differ per range)
- Supply voltage within tolerance
- Absence of strong electromagnetic interference

### Sampling Rate

#### Definition

Sampling rate is the number of times per second the module converts an analog input to a digital value (or updates an analog output). It is expressed in samples per second (Hz or SPS) or as a conversion/update time per channel.

$$f_s = \frac{1}{T_s}$$

where $T_s$ is the sampling period.

#### The Nyquist Criterion

To represent a signal without aliasing, the sampling frequency must exceed twice the highest frequency component of the signal:

$$f_s > 2 f_{max}$$

In practice, process control signals are sampled at a rate several times higher than the minimum, typically 5 to 10 times the highest frequency of interest [Inference: practical factors vary with the application], to track the signal shape and to leave margin for filter roll-off.

**Example**

A vibration signal contains components up to 500 Hz. The minimum sampling rate is 1000 Hz, and a practical design would sample at 2500 to 5000 Hz.

#### Aliasing

If a signal contains frequency components above $f_s / 2$, they fold back into the measured band and appear as lower-frequency components that are not real. This effect is called **aliasing**.

The apparent (alias) frequency of a component at $f_{in}$ sampled at $f_s$ is:

$$f_{alias} = \left| f_{in} - k \cdot f_s \right|$$

where $k$ is the integer that brings $f_{alias}$ into the range 0 to $f_s/2$.

**Example**

A 60 Hz noise signal sampled at 50 Hz:

$$f_{alias} = |60 - 1 \times 50| = 10\ \text{Hz}$$

The 60 Hz interference appears as a spurious 10 Hz variation in the data. An analog **anti-aliasing filter** (a low-pass filter ahead of the ADC) removes high-frequency content before sampling and is the standard remedy.

```mermaid
flowchart LR
    A["Signal with noise above fs/2"] --> B["Anti-aliasing low-pass filter"]
    B --> C["Sampler at rate fs"]
    C --> D["Digital data free of alias components"]
    A -.->|"No filter"| E["Sampler at rate fs"]
    E -.-> F["Aliased false low-frequency component"]
```

#### Converter Architectures and Conversion Speed

| ADC architecture | Typical speed | Typical resolution | Typical PLC use |
| --- | --- | --- | --- |
| Successive approximation (SAR) | Fast (kSPS to MSPS) | 12 to 16 bits | General-purpose, fast analog inputs |
| Sigma-delta | Slower (a few SPS to kSPS), with strong noise rejection | 16 to 24 bits | Temperature, load cell, high-precision inputs |
| Dual-slope / integrating | Very slow | High | Legacy and precision instruments |
| Flash | Very fast | Low | Rarely used in PLC modules |

Sigma-delta converters trade speed for resolution and noise rejection. As the filter setting gets slower, the effective resolution tends to rise and the noise falls. [Inference: this trend is typical, but the exact relationship depends on the specific converter and filter design.]

#### Multiplexed vs Simultaneous Sampling

Most multi-channel analog modules use a single ADC shared among channels through a multiplexer. Channels are sampled one after another, so each channel is updated less often than the converter's raw speed.

$$t_{update} = N_{enabled} \times t_{conv}$$

where $N_{enabled}$ is the number of enabled channels and $t_{conv}$ is the conversion time per channel (including settling).

**Example**

A module converts each channel in 5 ms. With 8 channels enabled:

$$t_{update} = 8 \times 5\ \text{ms} = 40\ \text{ms}$$

Each channel is refreshed every 40 ms (25 Hz). Disabling the four unused channels cuts the update time to 20 ms.

Some modules include a dedicated ADC per channel, giving simultaneous sampling. **Simultaneous sampling** is important when the phase relationship between channels matters, such as in power measurement or vibration analysis. In multiplexed designs, there is a time skew between channels:

$$\Delta t_{skew,max} = (N_{enabled} - 1) \times t_{conv}$$

#### Input Filtering and Its Effect on Update Rate

Analog modules typically provide selectable digital filtering, often by choosing a notch frequency:

- A 50 Hz or 60 Hz notch filter rejects power-line interference. The conversion time is then at least one or more full line cycles.
- Faster filter settings reduce noise rejection and effective resolution but shorten the update time.

| Filter setting (typical example) | Rejection | Update time | Effective resolution |
| --- | --- | --- | --- |
| 60 Hz notch | Rejects 60 Hz interference | About 16.7 ms per cycle | High |
| 50 Hz notch | Rejects 50 Hz interference | About 20 ms per cycle | High |
| 50/60 Hz combined | Rejects both | Longer, tens of ms | Highest |
| Fast / no notch | Little rejection | Short, a few ms or less | Lower, noisier |

[Unverified] Actual filter options, timing, and naming differ among vendors and models.

The filter introduces delay and attenuates fast changes. A first-order low-pass filter has a time constant $\tau$, and its step response reaches about 63 percent of the final value after $\tau$ and about 99 percent after $5\tau$:

$$y(t) = y_{final}\left(1 - e^{-t/\tau}\right)$$

For a first-order filter, the cutoff frequency is:

$$f_c = \frac{1}{2\pi\tau}$$

**Example**

A module filter with a time constant of 50 ms has a cutoff of:

$$f_c = \frac{1}{2\pi \times 0.050} \approx 3.2\ \text{Hz}$$

The module settles to about 99 percent of a step change within roughly 250 ms. Such a setting suits slow temperature signals but not fast pressure control.

#### Oversampling and Averaging

Taking multiple samples and averaging them reduces random noise. For uncorrelated noise, averaging $M$ samples improves the signal-to-noise ratio by $\sqrt{M}$:

$$\sigma_{avg} = \frac{\sigma}{\sqrt{M}}$$

The effective resolution gain from oversampling by a factor of $M$ is approximately:

$$\Delta n \approx \frac{1}{2}\log_2(M)$$

additional bits, assuming white noise is present and its level is at least about one LSB. Four times oversampling gives about one extra bit, sixteen times gives about two bits.

**Example**

A 12-bit converter oversampled 64 times could provide about 3 additional bits of resolution, giving about 15 effective bits, at the cost of 64 times lower output data rate. [Inference: real gains depend on the noise characteristics; if the input is noise-free, dithering may be needed for oversampling to improve resolution.]

#### Sampling Rate vs Total Response Time

The module's conversion rate is only one element of the delay between a process change and the PLC response. The overall latency includes:

```mermaid
flowchart LR
    A["Process change"] --> B["Sensor or transmitter response"]
    B --> C["Input filter delay"]
    C --> D["Wait for channel conversion"]
    D --> E["Transfer to module buffer and backplane"]
    E --> F["Wait for PLC scan to read input"]
    F --> G["Program execution"]
    G --> H["Output update and DAC conversion"]
    H --> I["Actuator response"]
```

$$t_{total} \approx t_{sensor} + t_{filter} + t_{conv} + t_{bus} + t_{scan} + t_{output} + t_{actuator}$$

In the worst case, the module's channel update and the PLC scan are not synchronized, so a change can wait up to one full channel update period plus one full scan before it is seen by the program.

**Example**

- Sensor/transmitter response: 20 ms
- Module filter and channel update (8 channels, 5 ms each): 40 ms
- Backplane transfer: 2 ms
- PLC scan: 10 ms (worst case 20 ms of wait)
- Analog output update and conversion: 5 ms

$$t_{worst} \approx 20 + 40 + 2 + 20 + 5 = 87\ \text{ms}$$

If the control loop requires faster response, options include disabling unused channels, selecting a faster filter, using a faster task or interrupt, or choosing a module with synchronized or high-speed sampling.

#### Sampling Rate and Control Loops

A common guideline for PID loops is that the sampling (loop execution) period should be much smaller than the process time constant, often about one tenth or less of the dominant time constant (or of the closed-loop response time) [Inference: guideline varies with the process and tuning method].

$$T_s \lesssim \frac{\tau_{process}}{10}$$

**Example**

| Process | Typical dominant time constant | Suggested sampling period |
| --- | --- | --- |
| Large tank temperature | Minutes | Seconds |
| Liquid flow | A few seconds | 100 to 500 ms |
| Pressure | Sub-second to seconds | 10 to 100 ms |
| Servo or motion | Milliseconds | Sub-millisecond to 1 ms (typically dedicated motion hardware) |

Sampling much faster than needed does not improve control and increases noise sensitivity in the derivative term; sampling too slowly degrades stability and increases phase lag.

#### Analog Output Update Rate

Analog output modules also have an update rate and a settling time, defined as the time for the output to reach within a stated error band after a step change in the digital value. For current outputs, settling time depends on the load inductance and resistance. Output update is synchronized with the PLC scan on many platforms, so the output cannot change faster than the scan or the module's own update cycle, whichever is slower.

### Interrelationship Among the Three Specifications

Resolution, accuracy, and sampling rate interact in several ways:

| Interaction | Effect |
| --- | --- |
| Slower filter / longer integration | Better noise rejection and effective resolution, but slower update |
| More enabled channels (multiplexed) | Lower per-channel update rate |
| Higher nominal resolution | Does not improve accuracy unless the analog circuitry supports it |
| Wide operating temperature | Drift reduces accuracy even if resolution is unchanged |
| Oversampling | Improves effective resolution and noise, reduces data rate |
| Fast sampling with no anti-aliasing | Aliasing corrupts accuracy |

```mermaid
flowchart TD
    A["Application requirement"] --> B{"Which signal dynamics?"}
    B -->|"Slow, precise: temperature, level"| C["Favor resolution and accuracy; slow filter acceptable"]
    B -->|"Fast: pressure, vibration, motion"| D["Favor sampling rate; verify accuracy at fast filter setting"]
    C --> E["Sigma-delta module, 50/60 Hz notch, few channels not required"]
    D --> F["SAR or high-speed module, simultaneous sampling if phase matters"]
    E --> G["Confirm error budget and response time"]
    F --> G
```

### Selecting a Module

Follow this sequence to choose an input module:

1. **Define the measured signal.** Type (voltage, current, temperature, resistance), range, and sensor accuracy.
2. **Determine the required measurement uncertainty.** This sets the accuracy requirement. A common practice is to ensure the module contributes no more than a minor share of the total error budget.
3. **Choose resolution to match the accuracy.** The LSB should be several times smaller than the smallest change that must be detected, and the quantization error should be well below the accuracy specification.
4. **Determine the signal bandwidth and loop speed.** This sets the sampling rate and filter settings, accounting for the Nyquist criterion and the control loop's needs.
5. **Account for channel count and sampling architecture.** Compute the update time with all needed channels enabled; decide whether simultaneous sampling is needed.
6. **Check environmental conditions.** Use the accuracy figure that applies over the full operating temperature range.
7. **Verify noise and isolation needs.** Select filtering and isolation appropriate to the installation.
8. **Calculate the complete error budget and response time.** Include sensor, wiring, module, and scan contributions.

**Rule of thumb for resolution**

The step size should be no more than about one-tenth of the smallest change that must be resolved:

$$LSB_{eng} \leq \frac{\Delta PV_{min}}{10}$$

**Example**

A temperature loop must resolve 0.1 °C changes over a 0 to 200 °C span on a 4-20 mA transmitter:

$$\frac{200}{LSB_{counts}} \leq 0.01 \Rightarrow N_{counts} \geq 20000$$

A 16-bit module (65536 counts) satisfies this comfortably, whereas a 12-bit module (4096 counts, 0.049 °C per count) is marginal at best. Note that the transmitter accuracy will likely limit the real measurement uncertainty well above 0.1 °C.

### Programming Examples

#### Computing Resolution and Scaling Between Counts and Engineering Units

```iecst
FUNCTION_BLOCK FB_AnalogScale
VAR_INPUT
    RawIn   : INT;
    RawMin  : REAL := 0.0;
    RawMax  : REAL := 27648.0;
    EuMin   : REAL := 0.0;
    EuMax   : REAL := 250.0;    // bar
END_VAR
VAR_OUTPUT
    EuOut      : REAL;
    EuPerCount : REAL;          // resolution in engineering units per count
END_VAR

EuPerCount := (EuMax - EuMin) / (RawMax - RawMin);
EuOut := EuMin + (INT_TO_REAL(RawIn) - RawMin) * EuPerCount;
END_FUNCTION_BLOCK
```

**Output**

| RawIn | EuOut (bar) | EuPerCount |
| --- | --- | --- |
| 0 | 0.00 | 0.00904 |
| 13824 | 125.00 | 0.00904 |
| 27648 | 250.00 | 0.00904 |

Note that `EuPerCount` is the *presented* step in the PLC. The true converter resolution may be coarser, as explained in the discussion of resolution presented to the PLC.

#### Software Averaging to Reduce Noise

```iecst
FUNCTION_BLOCK FB_AvgFilter
VAR_INPUT
    In : REAL;
    N  : INT := 8;          // number of samples, 1 to 32
END_VAR
VAR_OUTPUT
    Out : REAL;
END_VAR
VAR
    buf  : ARRAY[0..31] OF REAL;
    idx  : INT := 0;
    cnt  : INT := 0;
    i    : INT;
    sum  : REAL;
END_VAR

IF N < 1 THEN N := 1; END_IF;
IF N > 32 THEN N := 32; END_IF;

buf[idx] := In;
idx := (idx + 1) MOD N;
IF cnt < N THEN cnt := cnt + 1; END_IF;

sum := 0.0;
FOR i := 0 TO cnt - 1 DO
    sum := sum + buf[i];
END_FOR;
Out := sum / INT_TO_REAL(cnt);
END_FUNCTION_BLOCK
```

If this block runs once per PLC scan, the averaging time is $N \times T_{scan}$, which adds delay to the signal.

#### Single-Pole Low-Pass Filter (Exponential Smoothing)

```iecst
FUNCTION_BLOCK FB_LowPass
VAR_INPUT
    In    : REAL;
    Ts    : REAL := 0.010;   // execution period in seconds
    Tau   : REAL := 0.100;   // filter time constant in seconds
END_VAR
VAR_OUTPUT
    Out   : REAL;
END_VAR
VAR
    alpha : REAL;
    init  : BOOL := FALSE;
END_VAR

IF NOT init THEN
    Out := In;
    init := TRUE;
END_IF;

alpha := Ts / (Tau + Ts);
Out := Out + alpha * (In - Out);
END_FUNCTION_BLOCK
```

The discrete filter approximates the first-order response. It requires a fixed execution period, so call it from a cyclic task whose period matches `Ts`. A variable scan time produces a variable effective time constant.

#### Estimating Update Time and Worst-Case Latency

```iecst
FUNCTION_BLOCK FB_LatencyEstimate
VAR_INPUT
    NChannels   : INT  := 8;
    TConvMs     : REAL := 5.0;    // conversion time per channel (ms)
    ScanMs      : REAL := 10.0;   // PLC scan time (ms)
    FilterMs    : REAL := 0.0;    // additional filter delay (ms)
    SensorMs    : REAL := 20.0;   // sensor/transmitter response (ms)
END_VAR
VAR_OUTPUT
    UpdateMs    : REAL;
    WorstMs     : REAL;
END_VAR

UpdateMs := INT_TO_REAL(NChannels) * TConvMs;
WorstMs  := SensorMs + FilterMs + UpdateMs + 2.0 * ScanMs;
END_FUNCTION_BLOCK
```

This is an estimate that assumes unsynchronized module and scan cycles. [Inference: platforms with synchronous I/O or isolated I/O tasks can behave differently.]

#### Detecting Quantization Stepping in a Trend

When a slow analog value appears "stair-stepped" in a trend, compare the step size with the module's LSB. If the steps equal one LSB, the display is limited by resolution; if they are larger, the limit is in the transmitter, a coarse engineering-unit scaling, or the data format (for example a whole-degree integer instead of tenths).

### Graphical Summary

The following illustration shows how resolution, quantization, and sampling rate shape a digitized signal.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img">
<title>Resolution and Sampling of an Analog Signal (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-family="sans-serif" fill="currentColor">Resolution and Sampling of an Analog Signal (svg_diagram)</text>
<line x1="60" y1="290" x2="720" y2="290" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="50" x2="60" y2="290" stroke="currentColor" stroke-width="1.5" />
<text x="390" y="318" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Time</text>
<text x="22" y="170" font-size="12" font-family="sans-serif" fill="currentColor" transform="rotate(-90 22,170)" text-anchor="middle">Signal level</text>
<line x1="60" y1="250" x2="720" y2="250" stroke="currentColor" stroke-width="0.5" stroke-dasharray="3,3" opacity="0.5" />
<line x1="60" y1="210" x2="720" y2="210" stroke="currentColor" stroke-width="0.5" stroke-dasharray="3,3" opacity="0.5" />
<line x1="60" y1="170" x2="720" y2="170" stroke="currentColor" stroke-width="0.5" stroke-dasharray="3,3" opacity="0.5" />
<line x1="60" y1="130" x2="720" y2="130" stroke="currentColor" stroke-width="0.5" stroke-dasharray="3,3" opacity="0.5" />
<line x1="60" y1="90" x2="720" y2="90" stroke="currentColor" stroke-width="0.5" stroke-dasharray="3,3" opacity="0.5" />
<path d="M60,270 C120,270 150,100 220,100 C290,100 320,240 390,240 C460,240 490,90 560,90 C630,90 660,220 720,220" fill="none" stroke="#1971c2" stroke-width="2" />
<polyline fill="none" stroke="#d9480f" stroke-width="2" points="60,250 140,250 140,170 220,170 220,90 300,90 300,170 380,170 380,250 460,250 460,130 540,130 540,90 620,90 620,170 700,170 700,210 720,210" />
<g fill="#d9480f">
<circle cx="140" cy="250" r="3" />
<circle cx="220" cy="170" r="3" />
<circle cx="300" cy="90" r="3" />
<circle cx="380" cy="170" r="3" />
<circle cx="460" cy="250" r="3" />
<circle cx="540" cy="130" r="3" />
<circle cx="620" cy="90" r="3" />
<circle cx="700" cy="170" r="3" />
</g>
<line x1="728" y1="250" x2="728" y2="210" stroke="currentColor" stroke-width="1.5" />
<text x="738" y="234" font-size="11" font-family="sans-serif" fill="currentColor">1 LSB</text>
<line x1="140" y1="300" x2="220" y2="300" stroke="currentColor" stroke-width="1.5" />
<text x="180" y="334" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Ts</text>

<text x="480" y="58" font-size="11" font-family="sans-serif" fill="`#1971c2`">Blue: continuous analog signal</text>

<text x="480" y="74" font-size="11" font-family="sans-serif" fill="`#d9480f`">Orange: sampled and quantized value</text>

</svg>

The horizontal grid spacing represents the LSB (resolution): the digital value can only occupy discrete levels. The spacing between samples is the sampling period $T_s$: a shorter period tracks fast changes more faithfully, while a finer grid reduces the level error at each sample.

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Value changes in visible steps | Low resolution, coarse engineering-unit format, or PLC scaling | Check module bit count and data format; use floating-point output where available |
| Least significant digits fluctuate with a constant input | Noise exceeds LSB size; effective resolution below nominal | Improve shielding and grounding, increase filter time, average in software |
| Persistent offset from a known reference | Offset or gain error, drift, or incorrect scaling | Calibrate the channel; verify the shunt and range setting; recheck scaling constants |
| Error grows with cabinet temperature | Temperature drift | Use the full-temperature accuracy figure; improve ventilation; recalibrate at operating temperature |
| Slow response to process changes | Slow filter, many enabled channels, long scan | Disable unused channels, select a faster filter, use a faster task |
| Spurious slow oscillation in the reading | Aliasing of line-frequency or other interference | Use the 50/60 Hz notch filter; add analog anti-aliasing filtering; separate cabling from power conductors |
| Readings between channels appear out of sync | Multiplexed sampling skew | Use a simultaneous-sampling module or compensate in the program |
| PID derivative term is erratic | Quantization noise or low-resolution input | Filter the derivative, use a higher-resolution input, or increase process variable filtering |
| Fine valve movements have no effect | Output DAC step size or actuator deadband | Check DAC resolution and valve positioner specification |

### Common Pitfalls

- **Equating resolution with accuracy.** A 16-bit module is not necessarily accurate to 16 bits.
- **Ignoring the transmitter and sensor.** The measurement is no better than the weakest link in the chain.
- **Using the 25 °C accuracy figure for a hot cabinet.** Use the full operating range specification.
- **Reading accuracy in the wrong form.** Percent of full scale and percent of reading differ greatly at low signal levels.
- **Leaving all channels enabled** on a multiplexed module and then wondering why the update is slow.
- **Choosing the fastest filter by default**, trading away noise rejection and effective resolution.
- **Adding software filtering on top of module filtering** without accounting for combined lag.
- **Running a discrete filter in a variable-period scan** so the actual time constant changes with scan time.
- **Sampling without anti-aliasing** and treating the resulting low-frequency artifacts as real process dynamics.
- **Assuming a faster module sampling rate makes the control loop faster**, without considering PLC scan time and I/O update.
- **Overlooking the data format** (tenths versus whole units), which can falsely look like a resolution problem or cause tenfold scaling errors.
- **Neglecting calibration intervals and traceability** for critical measurements.

**Conclusion**

Resolution, accuracy, and sampling rate are three distinct measures of analog module performance. Resolution defines the smallest representable step and is set by the converter's bit count and the presentation format. Accuracy defines how close the reported value is to the true value and is shaped by offset, gain, nonlinearity, drift, noise, and calibration. Sampling rate defines how often the signal is measured and, together with filtering, scan time, and bus transfer, determines the delay and dynamic fidelity of the measurement. Effective module selection starts from the process requirements, builds an error budget that includes the sensor and installation, matches resolution to accuracy rather than exceeding it needlessly, applies the Nyquist criterion and suitable anti-aliasing and filtering, and verifies that the total response time supports the intended control loop.

**Related Topics**

- Analog-to-digital and digital-to-analog conversion architectures (SAR, sigma-delta, R-2R ladder)
- Analog input scaling, engineering units, and linearization
- Noise sources, shielding, grounding, and anti-aliasing filters
- Thermocouple and RTD input modules and cold junction compensation
- Two-wire, three-wire, and four-wire transmitters and 4-20 mA loops
- PLC scan cycle, I/O update models, and cyclic or interrupt tasks
- PID control loop sampling period selection and tuning
- Calibration procedures, traceability, and measurement uncertainty analysis
- Single-ended versus differential analog inputs and common-mode rejection
- High-speed analog inputs, simultaneous sampling, and oscilloscope-style data capture
- Analog output modules, settling time, and actuator positioning