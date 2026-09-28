## Vibration Sensors and Accelerometers

### Overview

Vibration sensors are the most widely deployed sensing modality in condition-based maintenance for rotating machinery, since mechanical faults (bearing defects, imbalance, misalignment, gear wear) produce characteristic changes in a machine's vibration spectrum well before failure. Accelerometers — sensors measuring acceleration, from which velocity and displacement can be derived — dominate this sensing category due to their broad frequency response, ruggedness, and mature signal-processing ecosystem.

### Accelerometer Transduction Principles

#### Piezoelectric Accelerometers

Piezoelectric accelerometers exploit the piezoelectric effect: certain crystalline materials (quartz, or engineered ceramics like lead zirconate titanate, PZT) generate an electric charge proportional to applied mechanical stress. A seismic mass is coupled to the piezoelectric element; as the sensor housing accelerates, inertial force from the mass compresses or shears the piezoelectric element, generating a charge proportional to acceleration.

- **Compression-mode design**: mass sits directly atop the piezoelectric element; simple and robust, but sensitive to base-strain and thermal transients.
- **Shear-mode design**: piezoelectric element experiences shear stress rather than compression; generally offers better isolation from base-strain and thermal effects, making it the dominant design in modern industrial accelerometers.

**Key Points**

- Piezoelectric accelerometers require charge amplification, either via an external charge amplifier (charge-mode output) or an internal amplifier integrated into the sensor (IEPE — Integrated Electronics Piezoelectric, also marketed as ICP® or Isotron®, both proprietary trade names for the same underlying IEPE standard).
- IEPE sensors output a voltage signal over standard coaxial/twisted-pair cabling, powered by a constant-current source (typically 2–20 mA) supplied by the data acquisition system — simplifying cabling compared to charge-mode sensors, which require low-noise, low-capacitance cable due to the high output impedance of raw charge signals.
- Piezoelectric sensors cannot measure true DC (zero-frequency) acceleration, since the piezoelectric charge naturally bleeds off over time through the sensor's internal resistance — they are inherently AC-coupled, with a typical low-frequency cutoff in the range of 0.1 Hz to several Hz depending on design.

#### MEMS (Micro-Electro-Mechanical Systems) Accelerometers

MEMS accelerometers use a microfabricated silicon proof mass suspended by flexible silicon beams; acceleration displaces the mass, which is sensed capacitively (most common) or piezoresistively.

**Key Points**

- MEMS accelerometers can measure true DC acceleration (including static gravitational tilt), unlike piezoelectric designs — useful for orientation/tilt monitoring in addition to vibration.
- Generally lower cost and smaller form factor than piezoelectric sensors, enabling dense sensor deployment (IIoT wireless vibration nodes).
- Typically have a lower usable frequency range and dynamic range ceiling than high-end piezoelectric sensors, though industrial-grade MEMS accelerometers have narrowed this gap considerably in recent years. [Inference] The specific frequency and dynamic range gap between MEMS and piezoelectric technology continues to narrow with each sensor generation, so any numeric comparison should be verified against current datasheets rather than treated as a fixed rule.

#### Other Transduction Types

- **Piezoresistive accelerometers**: resistance changes under strain (via a strain-gauge-like element); capable of true DC response and high shock survivability, common in crash-test and high-g shock measurement.
- **Variable capacitance accelerometers**: similar principle to MEMS capacitive sensing but implemented at larger, non-MEMS scale; used where very low-frequency and DC response with high sensitivity is required (seismic monitoring).
- **Laser Doppler Vibrometers (LDV)**: non-contact optical sensors measuring surface velocity via Doppler shift of reflected laser light; used where mounting a contact sensor is impractical (very hot, remote, or delicate surfaces) or for high-spatial-resolution mode-shape mapping.

### Key Performance Specifications

| Specification | Description | PdM Relevance |
| --- | --- | --- |
| Sensitivity | Output signal per unit acceleration (mV/g or pC/g) | Determines resolution for detecting small-amplitude early-stage faults |
| Frequency range | Usable bandwidth (Hz to kHz) | Must cover the highest fault-related frequency of interest (e.g., high-frequency bearing defect harmonics) |
| Dynamic range | Ratio of max to min measurable acceleration | Must capture both low-level early faults and high-amplitude late-stage/impact events without clipping |
| Mounted resonant frequency | Frequency at which sensor+mount assembly resonates | Usable bandwidth is typically limited to roughly 1/3 to 1/5 of mounted resonant frequency to avoid amplification artifacts |
| Transverse sensitivity | Sensitivity to acceleration perpendicular to the sensing axis | Should be minimized (typically <5%) to avoid cross-axis measurement error |
| Temperature range | Operating temperature limits | Must match the thermal environment of the monitored asset (e.g., high-temp variants for furnace-adjacent bearings) |

### Mounting Methods and Their Frequency Response Impact

Mounting method critically affects the mounted resonant frequency and therefore the effective usable bandwidth — a common source of measurement error when overlooked.

1. **Stud mounting**: sensor threaded directly onto a tapped hole in the machine surface; provides the highest mounted resonant frequency and widest usable bandwidth, considered the reference-standard mounting method.
2. **Adhesive mounting**: sensor bonded via epoxy or adhesive pad; convenient for permanent or semi-permanent installs where drilling/tapping isn't feasible, with somewhat reduced high-frequency response versus stud mounting.
3. **Magnetic mounting**: sensor attached via a magnetic base to a ferromagnetic surface; useful for temporary/portable measurement routes, but magnet mass and mounting compliance further reduce high-frequency bandwidth and mounted resonance.
4. **Handheld probe mounting**: sensor held against the surface via a probe tip during walk-around measurement; lowest bandwidth and repeatability, appropriate only for coarse trending, not precision diagnostics.

**[Inference]** As a general rule of thumb, each mounting method downgrade (stud → adhesive → magnetic → handheld) reduces usable high-frequency bandwidth by roughly an order of magnitude relative to the previous method, though exact figures vary by sensor model and mounting surface condition and should be confirmed against manufacturer mounting guides.

### Sensor Placement and Axis Selection

**Key Points**

- Sensors are typically mounted radially (horizontal and vertical) at each bearing housing to capture radial fault forces (imbalance, misalignment, bearing defects), and axially to capture thrust-related faults and certain misalignment signatures.
- Placement as close as possible to the load-bearing zone (bearing housing, not machine casing far from the bearing) minimizes signal attenuation through the structural transmission path.
- For gearboxes, sensor placement near each gear mesh and bearing location is preferred over a single generalized sensor location, since vibration signatures attenuate significantly across structural joints and interfaces.

### Signal Conditioning and Integration

Since accelerometers output acceleration, but velocity and displacement are often the more diagnostically relevant quantities for certain fault types (per ISO 10816/20816 velocity-based severity standards), integration is commonly applied:

$$v(t) = \int a(t)\, dt, \qquad d(t) = \iint a(t)\, dt^2$$

**Key Points**

- Analog or digital integration introduces low-frequency noise amplification (since integration divides by frequency in the frequency domain, $V(f) = A(f) / (j2\pi f)$, which blows up as $f \to 0$); high-pass filtering is typically applied post-integration to suppress this.
- Velocity is generally preferred for detecting mid-frequency faults (imbalance, misalignment, looseness — typically 10 Hz–1 kHz), while raw acceleration is preferred for high-frequency fault detection (bearing defects, gear mesh harmonics — often into the 1–20+ kHz range), reflecting the fact that acceleration amplitude scales with frequency for a constant-displacement fault-forcing function.

### Envelope Detection for Bearing Fault Extraction

Bearing defects produce high-frequency resonance "ringing" impacts that are amplitude-modulated at the defect's characteristic fault frequency (BPFO, BPFI, BSF, FTF — ball-pass frequency outer/inner race, ball-spin frequency, fundamental train frequency). Envelope detection (also called demodulation or high-frequency resonance technique) extracts this modulating signal:

1. Band-pass filter the raw signal around a high-frequency structural resonance band.
2. Rectify (or Hilbert-transform) the filtered signal to extract its envelope.
3. FFT the envelope signal, revealing peaks at the bearing fault characteristic frequencies rather than being buried under the raw resonance frequency.

This is [Inference] one of the most widely used bearing diagnostic techniques in industrial vibration analysis, though the specific band-pass frequency band selection (via kurtosis-based methods like the "Fast Kurtogram") is dataset- and machine-specific and typically requires per-asset tuning rather than a fixed universal frequency band.

### Wireless and IIoT Vibration Sensing

Battery-powered MEMS-based wireless vibration sensors have become widespread for scaling PdM programs across large asset fleets where wired sensor installation is cost-prohibitive.

**Key Points**

- Trade-offs versus wired systems: lower sampling rates and shorter duty cycles (to conserve battery life) versus continuous high-rate wired monitoring, generally sufficient for trending slow-developing faults but potentially insufficient for capturing fast-transient events or very high-frequency bearing diagnostics.
- Typical architecture: MEMS sensor → onboard FFT/feature computation (edge processing to reduce transmission payload) → wireless protocol (Bluetooth Low Energy, LoRaWAN, or proprietary mesh) → gateway → cloud PdM platform.
- **[Unverified]** Specific battery life claims (often marketed as 3–5+ years) are highly dependent on configured sampling rate, transmission frequency, and ambient temperature, and should be validated against the specific deployment's duty cycle rather than taken at face value from vendor marketing figures.

### Vibration Sensor Signal Chain

```mermaid
flowchart LR
    A[Mechanical Vibration] --> B[Accelerometer Transduction]
    B --> C{Sensor Type}
    C -->|Piezoelectric IEPE| D[Constant-Current Powered Voltage Output]
    C -->|MEMS| E[Capacitive Sensing Circuit Output]
    D --> F[Signal Conditioning / Filtering]
    E --> F
    F --> G{Analysis Domain}
    G -->|Time Domain| H[RMS, Peak, Crest Factor, Kurtosis]
    G -->|Frequency Domain| I[FFT Spectrum]
    G -->|Envelope Domain| J[Band-Pass + Demodulation + FFT]
    I --> K[Fault Frequency Identification]
    J --> K
    H --> L[Trend / Threshold Alarming]
    K --> L
    L --> M[PdM Feature Store / Model Input]
```

### Accelerometer Mounted Resonance Illustration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 320">
<text x="400" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Accelerometer Frequency Response by Mounting Method (svg_diagram)</text>
<line x1="60" y1="270" x2="760" y2="270" stroke="#333" stroke-width="2" />
<line x1="60" y1="270" x2="60" y2="50" stroke="#333" stroke-width="2" />
<text x="400" y="300" font-size="12" text-anchor="middle">Frequency (log scale)</text>
<text x="25" y="160" font-size="12" text-anchor="middle" transform="rotate(-90,25,160)">Amplitude Response</text>
<path d="M 60,260 L 500,255 L 620,150 L 660,260 L 700,270" stroke="#b33" stroke-width="2.5" fill="none" />
<text x="600" y="130" font-size="11" fill="#b33">Stud Mount (highest resonance)</text>
<path d="M 60,262 L 420,258 L 500,180 L 540,262 L 580,270" stroke="#e67" stroke-width="2.5" fill="none" />
<text x="430" y="175" font-size="11" fill="#e67">Adhesive Mount</text>
<path d="M 60,264 L 320,260 L 380,210 L 420,264 L 460,270" stroke="#59c" stroke-width="2.5" fill="none" />
<text x="320" y="203" font-size="11" fill="#59c">Magnetic Mount</text>
<path d="M 60,266 L 200,262 L 240,240 L 280,266 L 320,270" stroke="#7a7" stroke-width="2.5" fill="none" />
<text x="180" y="255" font-size="11" fill="#7a7">Handheld Probe (lowest resonance)</text>
</svg>

**Related Topics**

- ISO 10816/20816 Vibration Severity Standards for Rotating Machinery
- Bearing Fault Frequency Calculation (BPFO, BPFI, BSF, FTF)
- Envelope Analysis and the Fast Kurtogram for Fault Band Selection
- FFT Windowing and Spectral Leakage in Vibration Analysis
- Wireless Sensor Network Architectures for Fleet-Scale PdM
- Time-Domain Statistical Features (RMS, Kurtosis, Crest Factor, Skewness)