## ADC Architectures: SAR, Sigma-Delta, and Flash


### Definition and Conceptual Basis

An analog-to-digital converter (ADC) architecture defines the internal circuit method by which a continuous analog voltage is converted into a discrete digital code. Different architectures make fundamentally different tradeoffs among conversion speed, resolution, power consumption, and circuit complexity, making architecture selection a primary consideration when matching an ADC to a specific sensor's signal characteristics (bandwidth, required resolution, noise floor).

### Successive Approximation Register (SAR) ADC

**Key Points**

- SAR ADCs perform a binary-search algorithm against the input voltage using a single comparator and a digital-to-analog converter (DAC) in the feedback path, resolving one bit per clock cycle, requiring $n$ clock cycles for an $n$-bit conversion.
- Conversion begins with the DAC set to mid-scale; the comparator determines whether the input is above or below this value, setting the most significant bit accordingly, then the DAC is adjusted by half the remaining range and the process repeats for each successive bit, from MSB to LSB.
- SAR architecture represents a well-balanced middle ground: moderate-to-high resolution (typically 8–18 bits), moderate-to-high speed (up to several Msps), low power consumption, and small die area, making it the most common general-purpose ADC architecture in embedded/robotic sensor interfacing.

**SAR Conversion Algorithm (Binary Search)**

```mermaid
flowchart TD
    A[Sample input voltage,<br/>hold via S/H circuit] --> B[Set DAC to mid-scale,<br/>MSB = 1, rest = 0]
    B --> C{Comparator:<br/>Vin > DAC output?}
    C -->|Yes| D[Keep bit = 1]
    C -->|No| E[Set bit = 0]
    D --> F{All bits resolved?}
    E --> F
    F -->|No| G[Move to next bit,<br/>update DAC]
    G --> C
    F -->|Yes| H[Output final digital code]
```

**Example**

A 12-bit SAR ADC with a 3.3 V reference resolves an input of 2.1 V. Resolution per LSB:

$$V_{LSB} = \frac{V_{ref}}{2^n} = \frac{3.3\,\text{V}}{4096} \approx 0.805\,\text{mV}$$

The conversion completes in 12 clock cycles (one bit-decision per cycle), plus sample-and-hold acquisition time. At a 1 MHz SAR clock, this yields a conversion time of roughly $12\,\mu s$ plus acquisition overhead — a typical figure for a moderate-resolution SAR ADC used for periodic sensor polling (e.g., reading a thermistor or potentiometer channel) rather than continuous high-speed waveform capture.

### Sigma-Delta (ΔΣ) ADC

**Key Points**

- Sigma-delta ADCs use a fundamentally different approach: a low-resolution (often 1-bit) quantizer operating at a very high oversampling rate, combined with noise-shaping feedback that pushes quantization noise out of the signal band and into higher frequencies, followed by a digital decimation filter that averages/downsamples the oversampled bitstream into a high-resolution output word at a much lower final output rate.
- This architecture trades conversion speed for very high resolution (typically 16–32 bits) and excellent noise performance, making it the standard choice for slow, high-precision measurements such as weigh-scale/load-cell readout, precision temperature measurement, and audio-band signal digitization.
- The decimation filter's response also provides inherent anti-aliasing and, in many implementations, built-in rejection of specific interference frequencies (e.g., a decimation filter tuned to null 50 Hz and 60 Hz simultaneously, a common feature exploited for mains-hum-immune precision measurement).

**Oversampling and Noise Shaping Principle**

The fundamental relationship: oversampling by a factor of $M$ (sampling at $M \times$ the Nyquist rate) spreads quantization noise power over a wider bandwidth, reducing in-band noise power by a factor of $M$ even without noise shaping. First-order noise shaping (as implemented by the sigma-delta modulator's integrator-feedback structure) further pushes quantization noise toward higher frequencies within that spread, so that after the decimation low-pass filter removes the high-frequency noise, the effective in-band resolution is substantially higher than the 1-bit (or few-bit) quantizer alone would suggest.

**Example**

A 24-bit sigma-delta ADC used for load cell readout (following the instrumentation amplifier stage) typically operates with an oversampling ratio in the thousands and a final output data rate of perhaps 10–100 samples per second — appropriate for a load cell measurement, which is inherently a slowly-varying quantity (mechanical settling time of a load cell system is typically much slower than the ADC's achievable output rate), and where 24-bit resolution (theoretical LSB size of $V_{ref}/2^{24}$) is needed to resolve the small millivolt-level bridge signal with adequate precision after amplification.

### Flash ADC

**Key Points**

- A flash ADC uses a bank of $2^n - 1$ parallel comparators, each referenced to a different voltage tap along a resistor-divider reference ladder, comparing the input simultaneously against all reference levels in a single clock cycle; the resulting thermometer-code comparator outputs are then encoded into a binary output word.
- This parallel architecture makes flash ADCs the fastest available (capable of GHz-range sampling rates), at the cost of exponentially growing comparator count (and correspondingly power consumption and die area) with resolution — a practical limitation that confines flash ADCs to relatively low resolution (typically 6–8 bits).
- Flash architecture is used where extreme conversion speed is paramount and resolution requirements are modest, such as high-speed transient/waveform digitization (e.g., capturing a fast impact/shock pulse from a piezoelectric sensor) or as a coarse sub-stage within pipelined ADC architectures (a hybrid architecture not covered in depth here, which combines flash sub-stages with SAR-like successive refinement).

### Architecture Comparison Table

| Architecture | Typical Resolution | Typical Speed | Power | Best Suited For |
| --- | --- | --- | --- | --- |
| SAR | 8–18 bit | kHz–Msps range | Low | General-purpose sensor polling, multi-channel muxed acquisition |
| Sigma-Delta | 16–32 bit | Hz–kHz output rate | Low–Moderate | Precision slow measurements (load cells, temperature, weigh scales) |
| Flash | 6–8 bit | MHz–GHz range | High | High-speed transient capture, video/RF digitization, pipelined ADC sub-stages |

### Architecture Selection for Sensor Applications

**Key Points**

- **Slow, high-precision sensors** (load cells, RTDs, thermocouples, pH probes): sigma-delta is the standard choice, since these measurands change slowly and benefit from the architecture's superior resolution and inherent noise/interference rejection.
- **General-purpose, moderate-speed sensors** (potentiometers, moderate-bandwidth analog sensors, multiplexed multi-channel acquisition): SAR is the standard choice, offering a practical balance of speed, resolution, and low power suited to microcontroller-integrated or standalone ADC use.
- **Fast transient/waveform sensors** (vibration/shock accelerometers requiring waveform capture rather than just peak/RMS value, ultrasonic receiver front-ends, high-speed current sensing): flash (or pipelined, flash-derived) architectures are required to keep pace with the signal bandwidth.
- [Inference] In many modern embedded sensor systems, the ADC architecture is fixed by the choice of microcontroller (which typically integrates a SAR ADC on-chip) or a dedicated ADC IC selected specifically for the application; the designer's practical decision is therefore often which IC/architecture to add externally when the built-in SAR ADC's resolution or noise performance is insufficient, rather than a from-scratch architecture selection — this describes a common design workflow rather than a fixed rule.

### Signal Path Placement of ADC Architecture Choice

```mermaid
flowchart LR
    A[Sensor] --> B[Signal Conditioning<br/>Amplification/Filtering]
    B --> C{Signal Characteristics}
    C -->|Slow, high precision| D[Sigma-Delta ADC]
    C -->|Moderate speed, general purpose| E[SAR ADC]
    C -->|Fast transient/waveform| F[Flash / Pipelined ADC]
    D --> G[Digital Processing]
    E --> G
    F --> G
```

**Related Topics**

- Pipelined ADC architecture as a flash/SAR hybrid for high-speed, high-resolution conversion
- Oversampling, decimation filter design, and effective number of bits (ENOB)
- Sample-and-hold circuit design and aperture/acquisition time
- ADC dynamic performance specifications: SNR, SINAD, THD, ENOB
- Multiplexed multi-channel ADC acquisition strategies
- Quantization error and dither techniques for resolution enhancement