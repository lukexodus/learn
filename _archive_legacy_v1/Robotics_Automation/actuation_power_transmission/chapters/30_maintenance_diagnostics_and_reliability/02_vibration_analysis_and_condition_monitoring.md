## Vibration Analysis and Condition Monitoring


### Overview

Vibration analysis and condition monitoring is the applied diagnostic discipline of measuring, processing, and interpreting mechanical vibration signals to assess the health of rotating and reciprocating actuation components, detect developing faults, and support the predictive maintenance strategies introduced earlier in this chapter. While resonance and vibration analysis (covered under System Integration) focused on predicting and mitigating resonance at the design stage, this item focuses on the practical measurement, signal processing, and diagnostic interpretation techniques used throughout a system's operational life to monitor actual condition.

### Vibration Measurement Fundamentals

#### Sensor Types

| Sensor Type | Measures | Typical Frequency Range | Notes |
| --- | --- | --- | --- |
| Accelerometer (piezoelectric) | Acceleration | Broad (roughly 1 Hz–10+ kHz, model-dependent) | Most common condition-monitoring sensor; integrated once for velocity, twice for displacement |
| Velocity sensor (seismic/electrodynamic) | Velocity directly | Narrower, moderate range | Historically common; largely supplanted by accelerometers with signal-processing integration |
| Proximity probe (eddy current) | Displacement (shaft relative to bearing housing) | Low frequency, high sensitivity to small displacement | Common on large fluid-film bearing machinery; measures shaft position directly rather than casing vibration |
| MEMS accelerometer | Acceleration | Lower-cost, moderate range | Increasingly used in embedded/IoT condition monitoring due to low cost and integration ease |

**Key Points**

- Sensor selection and mounting location significantly affect measured vibration signature quality — sensors should generally be mounted as close as practical to the actual bearing/component of interest, on a rigid structural path (avoiding mounting on compliant covers or panels that would filter or distort the true vibration signal reaching the sensor), consistent with the structural transmission path concepts introduced under resonance and vibration analysis.
- Mounting method (stud-mounted, adhesive, magnetic) affects the sensor's usable frequency range — stud mounting generally provides the best high-frequency response and repeatability, while magnetic mounting is common for portable/route-based measurements at some cost to high-frequency accuracy.

#### Vibration Parameters: Displacement, Velocity, Acceleration

$$x(t) \xrightarrow{\text{differentiate}} v(t) = \dot{x}(t) \xrightarrow{\text{differentiate}} a(t) = \ddot{x}(t)$$

**Key Points**

- **Displacement** is most sensitive to and most commonly used for characterizing low-frequency vibration phenomena (e.g., shaft displacement in fluid-film bearings, or the low-frequency, once-per-revolution vibration from imbalance/misalignment introduced under alignment and installation best practices).
- **Velocity** is commonly used as a general-purpose "overall vibration severity" metric across a broad-to-moderate frequency range, and many long-established industry vibration severity standards and alarm thresholds are expressed in velocity units (e.g., mm/s or in/s, RMS).
- **Acceleration** is most sensitive to and most useful for characterizing high-frequency phenomena, particularly bearing defect frequencies and gear mesh harmonics, since these fault mechanisms produce comparatively small displacement but significant high-frequency acceleration content.

### Signal Processing Techniques

#### Time-Domain Analysis

Basic time-domain metrics (overall RMS level, peak, peak-to-peak, crest factor) provide a simple, computationally inexpensive first-pass indicator of overall vibration severity, but generally lack the diagnostic specificity to identify a particular fault type or location.

$$\text{Crest factor} = \frac{\text{peak amplitude}}{\text{RMS amplitude}}$$

**Key Points**

- Crest factor is a particularly useful basic time-domain indicator for detecting *early-stage, impulsive* bearing defects, since a developing localized defect produces sharp impact-like pulses that raise peak amplitude substantially more than RMS amplitude, elevating crest factor even before overall RMS vibration level rises appreciably — making it a useful early-warning indicator distinct from overall RMS trending alone.

#### Frequency-Domain Analysis (FFT/Spectral Analysis)

The Fast Fourier Transform (FFT) converts a time-domain vibration signal into its frequency-domain spectrum, revealing the discrete frequency components (fundamental rotational speed, harmonics, gear mesh frequency, bearing defect frequencies, and sidebands) that comprise the overall signal — this is the primary diagnostic tool for identifying the specific fault type and location, since each fault mechanism (as tabulated under resonance and vibration analysis and preventive/predictive maintenance strategies) produces a characteristic, identifiable spectral signature rather than a generic broadband amplitude increase.

```mermaid
graph LR
    TimeSignal["Time-Domain Vibration Signal"] --> FFT["FFT / Spectral Analysis"]
    FFT --> Spectrum["Frequency Spectrum"]
    Spectrum --> Peaks["Identify Peaks: 1x/2x RPM, gear mesh, bearing defect frequencies"]
    Peaks --> Diagnosis["Fault Type and Severity Diagnosis"]
```

**Key Points**

- Spectral resolution (the ability to distinguish closely-spaced frequency peaks) depends on the FFT's frequency resolution, which is inversely related to the time-domain sample record length — longer sample records (at a fixed sample rate) provide finer frequency resolution, an important consideration when trying to distinguish, for example, a bearing defect frequency from a nearby but distinct gear mesh sideband.
- **Envelope analysis (demodulation)** is a specialized processing technique commonly applied specifically for bearing defect detection: it extracts the low-frequency amplitude modulation envelope riding on top of a high-frequency resonant carrier signal that a developing bearing defect impact excites, often revealing bearing defect frequencies clearly even when they are otherwise masked or difficult to distinguish in the raw, unprocessed spectrum. [Unverified] The specific envelope analysis filter band and demodulation parameters must be tuned to the specific bearing, mounting structure, and machine, since the resonant carrier frequency excited by a bearing impact is structure-specific rather than a fixed universal value.

#### Bearing Defect Frequency Calculation

Bearing defect frequencies are calculated from bearing geometry (number of rolling elements, contact angle, pitch diameter, rolling element diameter) and shaft rotational speed, giving four characteristic frequencies corresponding to defects at different bearing locations:

| Defect Frequency | Location |
| --- | --- |
| BPFO (Ball Pass Frequency, Outer race) | Defect on the stationary outer race |
| BPFI (Ball Pass Frequency, Inner race) | Defect on the rotating inner race |
| BSF (Ball Spin Frequency) | Defect on a rolling element itself |
| FTF (Fundamental Train Frequency / cage frequency) | Defect in the cage/retainer |

[Inference] Exact bearing defect frequency formulas depend on specific bearing geometric parameters (number of rolling elements, contact angle, pitch and rolling element diameters) that vary by bearing model, so these frequencies are typically calculated using the specific bearing manufacturer's published geometry data or dedicated bearing-frequency calculation software/reference tables rather than a single generic formula applied without model-specific inputs.

### Vibration Severity Standards and Alarm Setting

**Key Points**

- Industry vibration severity standards (such as those historically published under ISO 10816 and its successor ISO 20816 series for general machinery vibration evaluation) provide generic overall-vibration-velocity severity zones (e.g., "good," "acceptable," "unsatisfactory," "unacceptable") as a function of machine class and mounting type, offering a useful starting reference for alarm threshold setting, particularly for newly commissioned equipment without an established individual baseline yet. [Unverified] Specific standard revision status, applicable machine classes, and exact velocity threshold values should be verified against the current published standard rather than assumed from memory, since standards are periodically revised.
- For a specific, individually monitored machine or actuator, alarm thresholds based on **deviation from that machine's own established healthy baseline** (as introduced under preventive and predictive maintenance strategies) are generally more diagnostically sensitive than generic industry severity standards, since a machine-specific baseline accounts for that particular installation's inherent characteristics (structural resonances, normal operating vibration level) that a generic standard cannot capture.
- Alarm strategies commonly use multiple threshold levels (e.g., "alert" and "danger" or "warning" and "critical") to distinguish between a developing condition warranting increased monitoring frequency or scheduled maintenance planning, versus a severe condition warranting immediate intervention — a graduated response is generally preferable to a single binary threshold for balancing false-alarm rate against response time.

### Route-Based vs. Continuous (Online) Monitoring

| Approach | Method | Trade-offs |
| --- | --- | --- |
| Route-based (periodic) monitoring | Portable data collector used on a scheduled route to measure multiple machines/points periodically (e.g., monthly) | Lower instrumentation cost; risk of missing fast-developing faults between measurement intervals; requires trained personnel |
| Continuous (online) monitoring | Permanently installed sensors with continuous or high-frequency periodic data acquisition and often automated alarm/trending | Higher instrumentation and infrastructure cost; captures fast-developing faults and transient events; enables automated alerting without manual route execution |

**Key Points**

- Selection between route-based and continuous monitoring generally follows the same criticality-and-cost-benefit logic introduced under preventive and predictive maintenance strategies for selecting a maintenance strategy overall — high-consequence, hard-to-access, or fast-fault-developing components favor continuous online monitoring, while lower-criticality equipment may be adequately served by periodic route-based measurement.
- Modern integrated actuators, particularly in robotics, increasingly embed vibration sensing (or infer vibration/health indicators from existing motor current and encoder data via motor current signature analysis, as introduced under preventive and predictive maintenance strategies) directly within the actuator module itself, blurring the traditional distinction between dedicated condition-monitoring instrumentation and the actuator's own native control sensors.

### Example: Bearing Defect Detection via Envelope Analysis Workflow

Given a suspected developing outer-race bearing defect on a robotic joint's output bearing:

1. Acquire high-frequency raw acceleration data from an accelerometer mounted as close as practical to the bearing housing.
2. Apply a bandpass filter around the structure's known high-frequency resonant response (identified via prior modal testing, as introduced under resonance and vibration analysis, or determined empirically).
3. Apply envelope demodulation to extract the amplitude-modulation envelope of the filtered signal.
4. Compute the FFT of the envelope signal.
5. Compare resulting low-frequency peaks against the calculated BPFO for the specific bearing and current shaft speed; a clear peak at or near the calculated BPFO (and its harmonics) indicates a developing outer-race defect.
6. Trend the amplitude of this specific peak over subsequent measurements to assess whether the defect is stable, worsening, or has stabilized, informing the maintenance timing decision per the predictive maintenance framework introduced earlier in this chapter.

**Related Topics**

- Resonance and vibration analysis fundamentals (SDOF/modal concepts underlying spectral diagnosis)
- Preventive and predictive maintenance strategy selection and reliability metrics (MTBF, RUL)
- Bearing failure modes and $L_{10}$ life theory
- Motor current signature analysis as a complementary condition-monitoring technique
- Alignment and installation best practices (establishing the healthy baseline condition at commissioning)