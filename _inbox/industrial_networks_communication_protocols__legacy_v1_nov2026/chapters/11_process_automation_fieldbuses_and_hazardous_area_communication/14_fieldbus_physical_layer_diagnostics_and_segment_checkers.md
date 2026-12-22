## Fieldbus Physical Layer Diagnostics and Segment Checkers


### Overview

A fieldbus segment is a shared two-wire cable that carries both DC power and the digital signal for several field devices. The most widely used process-automation physical layer is IEC 61158-2 Type 1 (31.25 kbit/s, voltage mode, Manchester-encoded). It is shared by Foundation Fieldbus H1 and PROFIBUS PA. Because power, signal, and cable quality all interact on the same pair, a segment can pass a continuity test and still communicate unreliably.

**Physical layer diagnostics** measure the electrical quality of the segment: supply voltage, signal amplitude, noise, jitter, termination, and cable condition. **Segment checkers** are the instruments, portable or permanently installed, that perform these measurements and compare them against limits.

Key terms used in this reference:

- **Segment:** a bus section between two terminators, powered by one power conditioner.
- **Trunk:** the main cable run. **Spur:** a branch from the trunk to a device.
- **Power conditioner (power hub):** a DC supply with a defined high impedance in the signal band, so it does not short-circuit the communication signal.
- **Terminator:** a 100 Ω resistor in series with a 1 µF capacitor, fitted at each end of the trunk.
- **FISCO:** the Fieldbus Intrinsically Safe Concept, which treats an entire IS segment as one certified system.

**Key Points**

- Most communication faults in the field trace back to the physical layer: terminators, shield earthing, water ingress, poor connections, or an overloaded supply.
- Diagnostics are layered. Physical-layer checks measure voltage, signal, and noise. Data-link checks examine retries, CRC errors, and live-list stability. Application-layer checks examine device and block status.
- A commissioning baseline recorded with a checker is the reference for every later trend comparison.
- Limits quoted here are typical values from IEC 61158-2 and common industry guidance. The device datasheets, checker documentation, and project specification take precedence.

### Physical Layer Refresher

#### Key Electrical Parameters (IEC 61158-2 Type 1)

| Parameter | Typical value | Notes |
| --- | --- | --- |
| Bit rate | 31.25 kbit/s | Bit time $T_{bit}=32\ \mu s$ |
| Encoding | Manchester (biphase-L) | Clock and data in one signal, so there is no DC component in the data |
| Transmit level | 0.75–1.0 V p-p | Measured across the 50 Ω segment impedance |
| Receiver sensitivity | 150 mV p-p minimum | Receivers must also tolerate up to about 1.0 V p-p |
| Device supply voltage | 9–32 V DC | IS (FISCO) supplies are lower, for example 13.5 V for IIC |
| Terminators | 100 Ω ±2% + 1 µF ±20%, two per segment | One at each end of the trunk |
| Supply and device impedance | ≥ 3 kΩ in the 7.8–39 kHz band | Keeps the signal from being shunted |
| Cable Type A | Shielded twisted pair, ≈ 100 Ω at 31.25 kHz | About 22 Ω/km per conductor (44 Ω/km loop), ≤ 3 dB/km at 39 kHz, capacitive unbalance ≤ 2 nF/km |
| Maximum segment length | 1900 m (Type A, trunk plus spurs) | Up to 4 repeaters, giving about 9500 m overall |
| Devices per segment | Up to 32 (non-IS) | Bus power, not the protocol, usually limits the practical count |

Spur lengths are limited by device count. Common guidance for non-IS segments allows about 120 m spurs with 1–12 devices, shrinking to about 1 m at 25–32 devices. FISCO limits spurs to about 60 m. [Inference: confirm against the application guide in use.]

#### How the Signal Is Generated

A transmitting device does not drive a voltage directly. It modulates its current by roughly ±7.5 to ±10 mA. That current flows through the segment's AC impedance, which is set by the two terminators in parallel:

$$Z_{seg}=\frac{Z_T}{n}=\frac{100\ \Omega}{2}=50\ \Omega$$



$$V_{pp}=I_{pp}\,Z_{seg}$$

With $I_{pp}$ of 15–20 mA, this gives the 0.75–1.0 V p-p transmit level. The same relationship explains many diagnostic signatures:

| Terminators present | Segment impedance | Expected signal behaviour |
| --- | --- | --- |
| 0 | Poorly defined, high | Large amplitude, strong reflections and distortion |
| 1 | ≈ 100 Ω | Amplitude roughly doubled, reflections from the open end |
| 2 (correct) | ≈ 50 Ω | Nominal amplitude, clean waveform |
| 3 | ≈ 33 Ω | Amplitude about two thirds of nominal |

Terminators are sometimes built into devices, couplers, or power hubs, so a "missing terminator" problem is often a "hidden extra terminator" problem.

#### Power Supply Impedance Effect

A power supply in parallel with the 50 Ω segment shunts the signal. The effective impedance is $Z_{seg}\parallel Z_{ps}$:

| Supply impedance (signal band) | Effective impedance | Signal change |
| --- | --- | --- |
| 3 kΩ (compliant) | 49.2 Ω | ≈ −1.6% |
| 300 Ω | 42.9 Ω | ≈ −14% |
| 100 Ω | 33.3 Ω | ≈ −33% |

A non-conditioned (ordinary) DC supply feeding a segment lowers every device's signal level. The usual signature is low amplitude from all devices at once.

### Diagnostic Parameters

#### DC Supply Voltage and Current

Each device needs at least 9 V at its terminals. Voltage falls along the trunk with loop resistance and total current:

$$V_{dev}=V_{PS}-I_{total}\,R_{loop}$$

Low voltage at the far end points to an overloaded segment, high-resistance joints (corroded terminals, loose screws), too many devices, or excessive cable length. Segment checkers show voltage at the measurement point and often total segment current when connected in series or at the power hub.

#### Signal Level

The peak-to-peak amplitude of each device's transmission, measured at the checker's test point. Low amplitude from every device points to supply impedance, termination, or cable attenuation. Low amplitude from one device points to that device, its spur, or its connector.

Cable attenuation reduces signal with distance:

$$V_{rx}=V_{tx}\cdot10^{-\alpha L/20}$$

where $\alpha$ is about 3 dB/km at 39 kHz for Type A cable and $L$ is the length in km. At 1.9 km this is about 5.7 dB, so a 750 mV transmission arrives at roughly 390 mV before any reflection or loading effects.

#### Noise

Noise is unwanted voltage on the bus when no device is intentionally transmitting. Checkers usually measure it in a band covering the signal spectrum and sometimes separately above it (for example, high-frequency interference from drives or switching supplies). Typical sources:

- Variable-frequency drives and their cables
- Poor or multi-point shield earthing
- Cable routed alongside power cabling
- Faulty devices or power conditioners
- Ground loops and potential differences

#### Signal-to-Noise Ratio

$$SNR_{dB}=20\log_{10}\left(\frac{V_{signal}}{V_{noise}}\right)$$

SNR combines signal and noise into a single health indicator. A device can pass the individual signal and noise checks yet still have an unacceptable SNR.

#### Jitter

Jitter is the timing deviation of signal transitions from their ideal positions. Excess jitter makes Manchester decoding unreliable.

$$J_{\%}=\frac{\Delta t}{T_{bit}}\times100$$

For example, a 0.8 µs deviation on a 32 µs bit is 2.5%. Causes include reflections from poor termination, a degrading transmitter, and heavy noise. Acceptable limits are defined in the standard and in the checker's configuration, and they differ between instruments.

#### Waveform Shape and Symmetry

A scope-capable checker or an oscilloscope shows distortion directly. Ringing and overshoot indicate reflections (termination or stub problems). Asymmetry between the positive and negative halves can indicate a polarity or balance fault. Rounded edges indicate excess capacitance or cable damage.

#### Termination and Impedance

Checkers estimate AC impedance or count terminators on a de-energised or isolated segment. Expected results are a segment impedance near 50 Ω and exactly two terminators, each 100 Ω with 1 µF in series.

#### Cable Parameters (Offline)

| Test | What it reveals | Typical expectation |
| --- | --- | --- |
| Loop resistance | Poor splices, wrong cable gauge, length estimate | ≈ 44 Ω/km for Type A, loop |
| Conductor-to-shield capacitance | Cable type and length, water ingress | Stable, matched between the two conductors |
| Capacitive unbalance | Damaged or untwisted pairs | ≤ 2 nF/km for Type A |
| Insulation resistance | Moisture, damaged insulation | Commonly ≥ 1 MΩ [Inference: confirm project criteria] |
| Shield continuity and isolation | Open shield or unintended earth contacts | Continuous, with earthing only where designed |

Disconnect devices and the power conditioner before insulation testing. Choose a test voltage that does not exceed what the cable, surge protectors, and certified apparatus permit.

#### Data-Link and Protocol Statistics

Physical measurements are complemented by traffic statistics, which show whether the physical layer problem actually affects communication:

- Frame retries and CRC (checksum) errors
- Live-list changes (Foundation Fieldbus): devices dropping out and rejoining
- Lost or late scheduled data, and Link Active Scheduler (LAS) changes
- Diagnostic flags from PROFIBUS PA couplers or links

### Segment Checker Types

| Tool type | Typical measurements | Live segment? | Best use | Limitations |
| --- | --- | --- | --- | --- |
| Portable segment checker | DC voltage, signal, noise, SNR, jitter, bus activity, often waveform | Yes | Commissioning, troubleshooting, acceptance testing | Snapshot only, depends on connection point and operator |
| Permanent online diagnostic module | Per-device signal, noise, jitter, voltage, trends and alarms | Yes (continuous) | Condition monitoring and predictive maintenance | Cost, integration effort, vendor-specific thresholds |
| Protocol analyser / bus monitor | Frames, timing, schedule, errors | Yes | Data-link and application diagnostics | Does not measure electrical quality unless combined with a checker |
| Cable tester / multimeter / LCR meter | Resistance, capacitance, insulation, continuity | No (offline) | Pre-commissioning cable verification | Cannot see dynamic effects such as noise |
| Oscilloscope | Waveform shape, noise spectrum | Yes | Detailed analysis of distortion and noise | Needs differential or isolated probing and skilled interpretation |

Examples of portable and permanently installed checker products exist from several fieldbus vendors. Features, measurement bands, and thresholds differ by model and firmware, so verify them against the current documentation.

**Hazardous-area use.** Test equipment connected in a hazardous area must carry an appropriate Ex certification (typically Ex ia IIC for connection to an IS segment) or be used under a work permit with a gas-free check. A certified checker has been assessed so that connecting it does not invalidate the segment's intrinsic-safety calculations. Equipment without that certification belongs in the safe area, for example at the power hub.

### Segment Test Points

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 400" width="860" height="400" role="img">
<title>H1 Segment With Segment Checker Test Points (svg_diagram)</title>
<rect x="0" y="0" width="860" height="400" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">H1 Segment With Segment Checker Test Points (svg_diagram)</text>
<rect x="300" y="45" width="260" height="46" rx="6" fill="#ffe3e0" stroke="#b03a2e" stroke-width="2" />
<text x="430" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Segment Checker (portable)</text>
<text x="430" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Connects in parallel at any test point</text>
<rect x="20" y="115" width="190" height="150" rx="8" fill="#e8f2ff" stroke="#3a6ea5" stroke-width="2" />
<text x="115" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Power Hub / Conditioner</text>
<text x="115" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Supply impedance ≥ 3 kΩ</text>
<text x="115" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Terminator T1 (100 Ω + 1 µF)</text>
<text x="115" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Shield earthed at one point</text>
<text x="115" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Safe area or Zone 2</text>
<line x1="210" y1="185" x2="730" y2="185" stroke="#333333" stroke-width="4" />
<text x="345" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">Trunk (shielded twisted pair)</text>
<rect x="730" y="160" width="100" height="50" rx="5" fill="#fff6cf" stroke="#b58a00" stroke-width="2" />
<text x="780" y="181" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Terminator T2</text>
<text x="780" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">100 Ω + 1 µF</text>
<rect x="330" y="165" width="60" height="40" rx="4" fill="#fff6cf" stroke="#b58a00" stroke-width="2" />
<text x="360" y="189" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">JB1</text>
<rect x="520" y="165" width="60" height="40" rx="4" fill="#fff6cf" stroke="#b58a00" stroke-width="2" />
<text x="550" y="189" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">JB2</text>
<line x1="360" y1="205" x2="290" y2="290" stroke="#333333" stroke-width="2" />
<line x1="360" y1="205" x2="410" y2="290" stroke="#333333" stroke-width="2" />
<line x1="550" y1="205" x2="520" y2="290" stroke="#333333" stroke-width="2" />
<line x1="550" y1="205" x2="640" y2="290" stroke="#333333" stroke-width="2" />
<rect x="245" y="290" width="90" height="50" rx="5" fill="#ffffff" stroke="#b03a2e" stroke-width="2" />
<text x="290" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Device 1</text>
<rect x="365" y="290" width="90" height="50" rx="5" fill="#ffffff" stroke="#b03a2e" stroke-width="2" />
<text x="410" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Device 2</text>
<rect x="475" y="290" width="90" height="50" rx="5" fill="#ffffff" stroke="#b03a2e" stroke-width="2" />
<text x="520" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Device 3</text>
<rect x="595" y="290" width="90" height="50" rx="5" fill="#ffffff" stroke="#b03a2e" stroke-width="2" />
<text x="640" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Device 4</text>
<circle cx="230" cy="185" r="7" fill="#b03a2e" />
<circle cx="455" cy="185" r="7" fill="#b03a2e" />
<circle cx="700" cy="185" r="7" fill="#b03a2e" />
<line x1="430" y1="91" x2="230" y2="178" stroke="#b03a2e" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="430" y1="91" x2="455" y2="178" stroke="#b03a2e" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="430" y1="91" x2="700" y2="178" stroke="#b03a2e" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="230" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#b03a2e">TP1</text>
<text x="455" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#b03a2e">TP2</text>
<text x="700" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#b03a2e">TP3</text>
<text x="430" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">TP1 power hub output, TP2 mid-segment, TP3 farthest device. Record DC voltage, signal and noise at each point.</text>
</svg>

Measure at least at the power hub, at a mid-segment junction box, and at the farthest device. The far end is the worst case for both voltage drop and attenuation. Use the same test points for later re-tests so trends are comparable.

### Signal and Noise Levels

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img">
<title>Typical H1 Signal and Noise Levels (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Typical H1 Signal and Noise Levels (svg_diagram)</text>
<rect x="100" y="60" width="300" height="272" fill="#e6f4e6" />
<rect x="100" y="156" width="300" height="112" fill="#bfe3bf" />
<rect x="100" y="356" width="300" height="24" fill="#ffd9d4" />
<rect x="100" y="60" width="300" height="80" fill="none" stroke="#0057b8" stroke-width="2" stroke-dasharray="6,4" />
<line x1="100" y1="50" x2="100" y2="380" stroke="#333333" stroke-width="2" />
<line x1="100" y1="380" x2="400" y2="380" stroke="#333333" stroke-width="2" />
<text x="250" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0057b8">Transmitted: 0.75 to 1.0 V p-p</text>
<text x="250" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Recommended installed receive level</text>
<text x="250" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Valid receive window</text>
<text x="250" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Noise region</text>
<line x1="95" y1="60" x2="405" y2="60" stroke="#333333" stroke-width="1" />
<line x1="95" y1="140" x2="405" y2="140" stroke="#333333" stroke-width="1" />
<line x1="95" y1="156" x2="405" y2="156" stroke="#333333" stroke-width="1" />
<line x1="95" y1="268" x2="405" y2="268" stroke="#333333" stroke-width="1" />
<line x1="95" y1="332" x2="405" y2="332" stroke="#333333" stroke-width="1" />
<line x1="95" y1="356" x2="405" y2="356" stroke="#333333" stroke-width="1" />
<line x1="95" y1="372" x2="405" y2="372" stroke="#333333" stroke-width="1" />
<text x="415" y="64" font-family="Arial, sans-serif" font-size="11" fill="#111111">1000 mV: maximum receive level</text>
<text x="415" y="144" font-family="Arial, sans-serif" font-size="11" fill="#111111">750 mV: minimum transmit level</text>
<text x="415" y="160" font-family="Arial, sans-serif" font-size="11" fill="#111111">700 mV: top of recommended range</text>
<text x="415" y="272" font-family="Arial, sans-serif" font-size="11" fill="#111111">350 mV: bottom of recommended range</text>
<text x="415" y="336" font-family="Arial, sans-serif" font-size="11" fill="#111111">150 mV: receiver sensitivity</text>
<text x="415" y="360" font-family="Arial, sans-serif" font-size="11" fill="#111111">75 mV: common noise limit</text>
<text x="415" y="376" font-family="Arial, sans-serif" font-size="11" fill="#111111">25 mV: common noise target</text>
<text x="380" y="404" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Typical guidance. Confirm limits in the device specification and checker documentation. Vertical scale is p-p millivolts.</text>
</svg>

### Typical Acceptance Criteria

[Inference: these are typical commissioning values. The project specification, device datasheets, and checker thresholds take precedence.]

| Parameter | Target | Limit | Notes |
| --- | --- | --- | --- |
| DC voltage at each device | Comfortable margin above 9 V | ≥ 9 V | IS segments have lower supply voltage, so margin is tighter |
| Signal level at receiver | 350–700 mV p-p | 150–1000 mV p-p | Measure per device |
| Noise (signal band) | ≤ 25 mV p-p | ≤ 75 mV p-p | Measured between frames on a live segment |
| SNR | > 20 dB | ≥ 10 dB | Combines signal and noise, so check it even if both individual values pass |
| Jitter | Well below checker threshold | Per standard or checker setting | Convert to a percentage of 32 µs |
| Terminators | Exactly 2 | Exactly 2 | Account for built-in terminators |
| Segment impedance | ≈ 50 Ω | Per checker tolerance | Offline or isolated measurement |
| Supply and device impedance | ≥ 3 kΩ | ≥ 3 kΩ | 7.8–39 kHz band |
| Loop resistance | Consistent with cable length | Cable specification | About 44 Ω/km for Type A |
| Insulation resistance | High, stable | Commonly ≥ 1 MΩ | Test with devices disconnected |
| Shield | Continuous, earthed as designed | No unintended earth contacts | Per the site earthing concept |

### Commissioning and Test Procedure

1. **Document review.** Obtain segment drawings, cable lengths, device list, and IS or FISCO documentation where applicable.
2. **Visual inspection.** Check glands, terminal tightness, shield terminations, terminator placement, enclosure sealing, and labelling.
3. **Offline cable tests** (devices and power conditioner disconnected). Measure continuity and loop resistance. Measure conductor-to-shield capacitance and unbalance. Test insulation resistance within the permitted voltage.
4. **Termination check.** Confirm two terminators and an impedance near 50 Ω.
5. **Power-up.** Verify power conditioner output and then DC voltage at the farthest device.
6. **Online measurements.** With all devices connected and communicating, record signal level, noise, SNR, and jitter per device at the agreed test points.
7. **Traffic check.** Look for retries, CRC errors, and live-list changes over a representative observation period.
8. **Baseline record.** Save results with date, ambient conditions, instrument model, firmware version, and test-point locations.
9. **Acceptance sign-off.** Compare against the project criteria, resolve exceptions, and re-test after repairs.

### Interpreting Results

#### Example Checker Report

**Example**

An illustrative four-device segment, measured at the power hub with devices communicating:

| Device | DC voltage | Signal level | Noise | SNR | Status |
| --- | --- | --- | --- | --- | --- |
| FT-101 | 17.2 V | 610 mV | 18 mV | 30.6 dB | Pass |
| LT-102 | 16.9 V | 585 mV | 20 mV | 29.3 dB | Pass |
| PV-103 | 16.1 V | 420 mV | 22 mV | 25.6 dB | Pass |
| TT-104 | 15.6 V | 160 mV | 70 mV | 7.2 dB | Fail |

TT-104 has adequate DC voltage, so power delivery is not the issue. Its signal is barely above the 150 mV sensitivity and its noise is close to the limit. Three devices are healthy on the same cable, so the shared trunk and supply are unlikely culprits. The likely causes are in the device's own spur or connector: a damaged spur, a loose terminal, moisture, or a failing transceiver. The next step is to measure at TT-104's terminals and again at its junction box.

#### Fault Signatures

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Low signal from all devices | Supply impedance too low, extra terminator, excessive length | Use a compliant power conditioner, count terminators, check attenuation budget |
| Low signal from one device | Faulty transceiver, bad spur, loose connector | Test at the device and at the junction box, replace or rework |
| High signal and ringing | Missing terminator, open or unterminated stub | Fit the missing terminator, remove unnecessary stubs |
| High noise, constant | Ground loop, multiple shield earths, noisy supply | Verify single-point shield earthing, check equipotential bonding |
| Noise only when a drive runs | EMI from drive or its cable | Increase separation, improve shielding, check drive filtering |
| Voltage low at far end | Overload, high-resistance joint, wrong cable | Measure voltage at each junction box to find the drop, tighten or remake joints |
| Voltage collapses, comms lost | Short circuit or a heavily leaking device or spur | Isolate spurs one at a time, check short-circuit protection status |
| Intermittent errors, high jitter | Moisture, degraded cable, marginal connector | Test insulation and unbalance, inspect and dry glands and terminals |
| Devices dropping from the live list | Marginal SNR, supply dips, noisy environment | Trend signal and noise per device, check supply stability |

```mermaid
flowchart TD
    A["Symptom: comms errors or lost devices"] --> B{"DC voltage at far device at least 9 V?"}
    B -- "No" --> C["Check supply, loop resistance, shorts or leakage, device count and current"]
    B -- "Yes" --> D{"Exactly two terminators, impedance near 50 ohm?"}
    D -- "No" --> E["Fix terminator count or placement, look for built-in terminators"]
    D -- "Yes" --> F{"Signal 150 to 1000 mV p-p at every device?"}
    F -- "No" --> G{"All devices low?"}
    G -- "Yes" --> H["Check supply impedance, cable length, attenuation, extra terminator"]
    G -- "No" --> I["Inspect weak device, its spur, connector and transceiver"]
    F -- "Yes" --> J{"Noise within limit and SNR adequate?"}
    J -- "No" --> K["Check shield earthing, EMI sources, ground loops, water ingress"]
    J -- "Yes" --> L{"Jitter and waveform acceptable?"}
    L -- "No" --> M["Check reflections, device transceiver, cable damage"]
    L -- "Yes" --> N["Review retries, CRC errors and live-list changes"]
```

### Calculations

#### Reflection and Distance Estimation

Time-domain reflectometry (TDR) and some advanced diagnostic functions estimate the distance to an impedance discontinuity from the round-trip delay of a reflected pulse:

$$d=\frac{v_p\,t}{2},\qquad v_p=VF\cdot c$$

where $VF$ is the cable's velocity factor and $c$ is the speed of light. With $VF=0.66$, $v_p\approx1.98\times10^{8}$ m/s, so a reflection arriving 10 µs after the pulse corresponds to about 990 m. Velocity factor is cable-specific, so use the datasheet value. [Inference: availability of distance-to-fault features varies by instrument.]

#### Segment Voltage, Attenuation, and SNR Check

**Example**

A non-IS segment has a 24 V supply, 12 devices drawing 20 mA each, an 800 m trunk, 44 Ω/km loop resistance, and 3 dB/km attenuation. Devices transmit at 750 mV p-p and a measured noise level of 20 mV p-p is assumed. The calculation is deliberately conservative: all device current is assumed to flow the full trunk length, and spur loading and reflections are ignored.

```python
import math

def assess(vps, n_dev, i_dev_ma, length_km, r_loop_per_km, att_db_per_km,
           tx_mv, noise_mv, v_min=9.0, rx_min_mv=150.0):
    i_total = n_dev * i_dev_ma / 1000.0           # A
    r_loop = r_loop_per_km * length_km            # ohm
    v_drop = i_total * r_loop                     # V, worst case
    v_far = vps - v_drop
    att_db = att_db_per_km * length_km
    rx_mv = tx_mv * 10 ** (-att_db / 20)
    snr_db = 20 * math.log10(rx_mv / noise_mv)
    margin_db = 20 * math.log10(rx_mv / rx_min_mv)

    print(f"Total current        : {i_total*1000:.0f} mA")
    print(f"Loop resistance      : {r_loop:.1f} ohm")
    print(f"Worst-case V drop    : {v_drop:.2f} V")
    status = "PASS" if v_far >= v_min else "FAIL"
    print(f"Voltage at far end   : {v_far:.2f} V  (min {v_min} V) -> {status}")
    print(f"Cable attenuation    : {att_db:.1f} dB")
    print(f"Signal at far end    : {rx_mv:.1f} mV p-p")
    print(f"SNR                  : {snr_db:.1f} dB")
    print(f"Margin over {rx_min_mv:.0f} mV   : {margin_db:.1f} dB")

assess(vps=24.0, n_dev=12, i_dev_ma=20, length_km=0.8,
       r_loop_per_km=44.0, att_db_per_km=3.0, tx_mv=750.0, noise_mv=20.0)
```

**Output**



```
Total current        : 240 mA
Loop resistance      : 35.2 ohm
Worst-case V drop    : 8.45 V
Voltage at far end   : 15.55 V  (min 9.0 V) -> PASS
Cable attenuation    : 2.4 dB
Signal at far end    : 568.9 mV p-p
SNR                  : 29.1 dB
Margin over 150 mV   : 11.6 dB
```

This model is a design-stage screening aid. Measured values from a segment checker are authoritative, and actual behaviour varies with device spread, spur layout, connectors, and supply characteristics.

### Online Diagnostics Architecture

Permanently installed diagnostic modules, usually built into the power hub or fitted to the segment, measure signal, noise, jitter, and voltage continuously and report through the control or asset-management system.

```mermaid
flowchart LR
    D["Field devices"] --> S["H1 segment"]
    S --> M["Advanced diagnostic module in power hub"]
    M --> G["Diagnostic server or gateway"]
    G --> A["Asset management or DCS alarms"]
    G --> T["Trend database"]
    T --> R["Baseline comparison and reports"]
    A --> W["Maintenance work order"]
```

Practical points for online diagnostics:

- Alarm thresholds are most useful when set relative to the commissioning baseline, so a degradation of a good segment is caught early.
- A slow drift in a single device's signal level or noise is a stronger predictor of failure than a one-off spike.
- Diagnostic data can be presented as traffic-light status per device, with detail views for waveform and trend.
- Integration commonly uses device-management standards (such as FDT/DTM or EDDL) or OPC-based interfaces. Supported interfaces vary by product.
- If the power conditioners are redundant, check that both satisfy the impedance requirement and that switchover does not disturb the segment.

### PROFIBUS PA and Ethernet-APL

#### PROFIBUS PA

PROFIBUS PA uses the same IEC 61158-2 physical layer as Foundation Fieldbus H1, so most physical-layer checks and limits transfer directly. Differences are mainly in the topology and protocol layers: PA segments connect to a PROFIBUS DP network through a DP/PA coupler or link, and data-link statistics come from the coupler, master, or a PROFIBUS-capable analyser. Many H1 segment checkers also work on PA segments, though protocol-level views differ. Check each instrument's supported protocols.

#### Ethernet-APL

Ethernet-APL uses 10BASE-T1L (IEEE 802.3cg) over single-pair cable, with trunk lengths up to about 1000 m and shorter spurs. Its diagnostics differ from H1 because the standard Ethernet stack provides frame-level error detection (CRC) and link status:

- Link up/down state and error counters on switch ports (via SNMP, LLDP, or PROFINET diagnostics)
- PHY signal-quality indicators and cable diagnostics on many 10BASE-T1L PHYs [Inference: availability and scale are PHY-vendor specific]
- Port power and voltage monitoring on APL field switches
- Cable testing with Ethernet-capable testers rated for 10BASE-T1L

Analogue noise and jitter figures of the H1 kind are generally not the primary indicators on APL. Counter and signal-quality trends take their place.

### Installation Practices That Prevent Physical Layer Problems

- Use cable that meets the specification (Type A shielded twisted pair preferred) and keep a consistent type across the segment.
- Keep fieldbus cable separated from power and drive cabling, and cross power cables at right angles.
- Earth the shield per the site concept, commonly at one point (often at the power hub), with capacitive earthing elsewhere if required, and avoid unintended earth contacts at junction boxes and glands. In hazardous areas follow the earthing requirements of the applicable installation standard.
- Fit exactly two terminators, document their locations, and check for built-in terminators in devices, couplers, and junction boxes.
- Respect spur length and device count limits, and keep spurs short.
- Seal glands and enclosures properly to prevent moisture, and check surge protectors, which add capacitance and series impedance and can reduce signal levels.
- Label every junction box, spur, and test point so measurements are repeatable.

### Reporting and Maintenance

A useful segment test record contains:

1. Segment identification, cable type, lengths, and device list.
2. Instrument model, firmware version, and calibration date.
3. Test-point locations, ambient conditions, and date.
4. Offline cable measurements (resistance, capacitance, unbalance, insulation).
5. Online measurements per device (DC voltage, signal, noise, SNR, jitter) and data-link statistics.
6. Pass/fail assessment against the stated criteria, with any exceptions and corrective actions.
7. A baseline label so later checks can be compared directly.

Re-test after any change: adding a device, replacing a power conditioner, modifying cabling, or changing shield or earth connections. Periodic checks should follow the site's maintenance plan, and a segment with a poor trend deserves a shorter interval.

### Common Pitfalls

- Measuring only near the power hub, which hides far-end voltage drop and attenuation.
- Testing with some devices disconnected, which changes loading and the signal budget.
- Forgetting that a connected checker is itself a load, and using uncertified test equipment in a hazardous area.
- Comparing readings from different instruments or different test points without accounting for their differing measurement methods.
- Treating a pass on individual limits as proof of health, when the SNR or the trend is marginal.
- Relying on factory-default thresholds without checking them against the project specification.

**Conclusion**

Fieldbus physical layer diagnostics turn an invisible layer into measurable quantities: voltage, signal amplitude, noise, SNR, jitter, termination, and cable condition. Segment checkers, portable for commissioning and permanently installed for continuous monitoring, give those quantities a defined measurement point, limits, and a baseline against which degradation can be trended. Most faults leave recognisable signatures, such as low signal everywhere, a single weak device, high noise, or collapsing voltage, and a disciplined sequence of voltage, termination, signal, noise, and traffic checks isolates the cause quickly. Values quoted here are typical, and device datasheets, checker documentation, and project specifications govern any real acceptance decision.

**Related Topics**

- IEC 61158-2 physical layer specification and Manchester encoding
- Foundation Fieldbus H1 segment design and macrocycle scheduling
- FISCO and FNICO segment calculations for intrinsically safe fieldbus
- PROFIBUS PA DP/PA couplers and links
- Fieldbus power conditioners and redundant power architectures
- Shielding, earthing, and EMC practice for fieldbus cabling
- Ethernet-APL cable diagnostics and APL field switch monitoring
- Time-domain reflectometry for cable fault location
- Asset management integration using FDT/DTM and EDDL
- Predictive maintenance using fieldbus diagnostics trends
- Surge protection for fieldbus segments and its effect on signal levels
- Hazardous-area test equipment certification and work-permit practice