## Ground Loops and Noise Troubleshooting


### Overview

**Electrical noise** is any unwanted signal that disturbs the intended signal in a control system. In a Programmable Logic Controller (PLC) installation it appears as unstable analog readings, corrupted communication frames, miscounted pulses, spurious discrete inputs, or unexplained controller faults. A **ground loop** is a closed conductive circuit formed when two or more ground connections are joined by another conductor path, such as a cable shield or signal return. Current can circulate in that loop, driven either by a voltage difference between the grounding points or by magnetic fields linking the loop.

**Electromagnetic compatibility (EMC)** is the ability of equipment to work properly in its electromagnetic environment without disturbing other equipment. **Protective earth (PE)** is the safety grounding conductor system, and **equipotential bonding** is the practice of joining conductive parts so they remain at nearly the same voltage. Ground loops are one of the most common noise mechanisms, but they are not the only one. Effective troubleshooting separates the noise **source**, the **coupling path**, and the **victim** circuit, then applies the cheapest and safest fix at the right point.

**Key Points**

- Troubleshoot by **measurement, not guesswork**. Changing grounding or shielding blindly can make noise worse or defeat a safety function.
- Noise has a **frequency signature**. Mains-related frequencies and harmonics, drive carrier frequencies, and random impulses each point to different causes.
- A ground loop needs two things: a **closed loop** and a **driving voltage**. Removing either one removes the problem. Equipotential bonding reduces the driving voltage, isolation breaks the loop, and single-point grounding opens it.
- **Common-mode** noise (the same on both signal lines relative to ground) is far less harmful to a good differential input than **differential-mode** noise (between the signal lines).
- Fix hierarchy: **reduce the source, then reduce the coupling path, then increase the victim's immunity**. Filtering in PLC software hides symptoms and should not replace a physical fix.
- Never lift, remove, or modify protective earth conductors to chase noise. Safety grounding takes priority over signal quality.
- Numeric thresholds in this reference are typical practice. Confirm them against module datasheets, network specifications, and the standards that apply to the installation.

---

### Noise Fundamentals

#### Source, Path, and Victim Model

Every noise problem has three elements. Removing or weakening any one of them cures the problem.

| Element | Meaning | Typical PLC-Environment Examples |
| --- | --- | --- |
| **Source** | Where the disturbance originates | Variable frequency drives (VFDs), contactor and relay coils, solenoids, welders, switch-mode supplies, radio transmitters, lightning, electrostatic discharge |
| **Coupling path** | How the disturbance reaches the victim | Shared ground impedance, capacitance between cables, magnetic linkage, radiated fields, power-line conduction |
| **Victim** | The circuit that malfunctions | Analog inputs, thermocouple and RTD inputs, encoder and counter inputs, serial and Ethernet links, the PLC's own power supply |

#### Common-Mode and Differential-Mode Noise

**Differential-mode noise** appears between the two conductors of a signal pair and adds directly to the signal. **Common-mode noise** appears equally on both conductors relative to a reference such as ground. A well-balanced differential input rejects common-mode noise, but unbalance in the source, cable, or input converts some of it into differential noise.

The **common-mode rejection ratio (CMRR)** expresses how well an input rejects common-mode voltage:

$$CMRR_{dB} = 20\log_{10}\!\left(\frac{A_d}{A_{cm}}\right)$$

where $A_d$ is the differential gain and $A_{cm}$ the common-mode gain. The error referred to the input from a common-mode voltage $V_{cm}$ is approximately:

$$V_{err} \approx \frac{V_{cm}}{10^{CMRR_{dB}/20}}$$

**Example**

A ground potential difference of 1.5 V RMS exists between the PLC cabinet and a field device, and the signal span is 10 V.

| Input Type | Effect of 1.5 V Ground Difference | Error as % of 10 V Span |
| --- | --- | --- |
| Single-ended input referenced to PLC ground, sensor referenced to its own ground | The full 1.5 V adds to the signal | 15% |
| Differential input with $CMRR = 80$ dB | $1.5 / 10^{4} = 0.15$ mV | 0.0015% |

The differential input removes the error only when the common-mode voltage stays within the module's rated common-mode range, and CMRR typically falls with frequency and with unbalanced source impedance [Inference: general behavior, confirm with the module datasheet].

#### Coupling Mechanisms

| Mechanism | Physical Cause | Governing Relationship | Typical Remedy |
| --- | --- | --- | --- |
| **Conductive (common impedance)** | Two circuits share a conductor, so the current of one creates a voltage drop seen by the other | $V_n = I_n \cdot Z_{common}$ | Separate return paths, star grounding, heavier or shorter conductors |
| **Capacitive (electric field)** | Parasitic capacitance between a high $dV/dt$ conductor and a victim conductor | $I_n = C_m \dfrac{dV}{dt}$ | Shielding, separation, twisted pair, reducing $dV/dt$ at the source |
| **Inductive (magnetic field)** | A changing current's flux links a victim loop | $V_n = M\dfrac{dI}{dt}$ or $V = -\dfrac{d\Phi}{dt}$ | Twisted pair (small loop area), separation, magnetic shielding, reducing $dI/dt$ |
| **Radiated (far field)** | Antenna-like conductors pick up radio-frequency fields | Depends on frequency, length, and field strength | Shielded enclosures, 360 degree shield terminations, filtering, ferrites |
| **Power-line conducted** | Noise travels on supply conductors | Depends on supply impedance and filtering | Line filters, isolation, separate supplies, ferrites |

**Example (illustrative assumptions)**

A drive output edge changes at $dV/dt = 5\ \text{kV/}\mu\text{s}$ and the mutual capacitance to a signal cable is $C_m = 1\ \text{pF}$:

$$I_n = 1\times10^{-12}\ \text{F} \times 5\times10^{9}\ \text{V/s} = 5\ \text{mA}$$

Into a 250 Ω input shunt this is a brief spike of about 1.25 V during each edge. Real values depend on geometry and cable length. The principle is that fast edges couple efficiently through tiny capacitances, so reducing $C_m$ (separation, shielding) or $dV/dt$ (filters) works.

---

### Ground Loops

#### How a Ground Loop Forms

A ground loop appears whenever a signal circuit is grounded at two places that are not at the same potential, or when the signal conductors and the grounds enclose a large area.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 430" width="720" height="430" role="img" aria-label="Ground loop formed by a shield grounded at both ends">
<rect x="0" y="0" width="720" height="430" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Ground Loop Formed by a Shield Grounded at Both Ends (svg_diagram)</text>
<rect x="30" y="60" width="200" height="180" rx="8" fill="#f8f9fa" stroke="#495057" stroke-width="2" />
<text x="130" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">PLC cabinet</text>
<rect x="45" y="100" width="90" height="44" rx="4" fill="#e6f7ee" stroke="#2b8a3e" stroke-width="1.5" />
<text x="90" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Analog</text>
<text x="90" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">input</text>
<rect x="45" y="190" width="170" height="26" rx="4" fill="#fff4e0" stroke="#e8590c" stroke-width="2" />
<text x="130" y="207" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">PE bar</text>
<rect x="490" y="60" width="200" height="180" rx="8" fill="#f8f9fa" stroke="#495057" stroke-width="2" />
<text x="590" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Field machine</text>
<rect x="590" y="100" width="90" height="44" rx="4" fill="#e6f7ee" stroke="#2b8a3e" stroke-width="1.5" />
<text x="635" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Transmitter</text>
<text x="635" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">or sensor</text>
<rect x="505" y="190" width="170" height="26" rx="4" fill="#fff4e0" stroke="#e8590c" stroke-width="2" />
<text x="590" y="207" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Machine frame (PE)</text>
<rect x="135" y="104" width="455" height="40" rx="6" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="362" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Shielded twisted pair</text>
<line x1="160" y1="144" x2="160" y2="190" stroke="#3b5bdb" stroke-width="2" />
<line x1="560" y1="144" x2="560" y2="190" stroke="#3b5bdb" stroke-width="2" />
<text x="168" y="172" font-family="Arial, sans-serif" font-size="10" fill="#495057">Shield bond</text>
<text x="552" y="172" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#495057">Shield bond</text>
<polyline points="160,190 160,112 560,112 560,190" fill="none" stroke="#c92a2a" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrL)" />
<text x="362" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c92a2a">Shield carries loop current Ig</text>
<line x1="130" y1="216" x2="130" y2="330" stroke="#2b8a3e" stroke-width="2.5" />
<line x1="590" y1="216" x2="590" y2="330" stroke="#2b8a3e" stroke-width="2.5" />
<line x1="130" y1="330" x2="342" y2="330" stroke="#2b8a3e" stroke-width="2.5" />
<line x1="378" y1="330" x2="590" y2="330" stroke="#2b8a3e" stroke-width="2.5" />
<circle cx="360" cy="330" r="18" fill="#fff4e0" stroke="#e8590c" stroke-width="2" />
<text x="360" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">ΔV</text>
<text x="360" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">Ground potential difference between the two earth points</text>
<text x="360" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">Both ends grounded closes the loop, so Ig = ΔV / R(loop)</text>
</svg>

#### Two Driving Mechanisms

**1. Ground potential difference.** Return currents from motors, drives, welders, and building services flow through structural steel, cable trays, and soil, producing small voltages between different earth points. If a shield or signal return connects both points, that voltage drives a loop current:

$$I_g = \frac{\Delta V}{R_{loop}}$$

**2. Magnetic induction into the loop area.** A time-varying magnetic flux density $B$ through the loop area $A$ induces a voltage. For a sinusoidal field of RMS flux density $B$ at frequency $f$, perpendicular to the loop:

$$V_{rms} = 2\pi f\, B\, A$$

**Example (illustrative assumptions)**

A cable run of 20 m with the shield and the building structure forming a loop of $A = 10\ \text{m}^2$ passes near a busbar producing $B = 10\ \mu\text{T}$ RMS at 50 Hz:

$$V_{rms} = 2\pi \times 50 \times 10\times10^{-6} \times 10 \approx 31\ \text{mV}$$

With a total loop resistance of 0.5 Ω (loop inductance is negligible at 50 Hz), the circulating current is about 63 mA. Halving the loop area halves the induced voltage. This is why routing signal cables tight against grounded metal structures and using twisted pairs lower pickup.

#### Why a Current in the Shield Causes Noise

A shield does not have zero resistance, so loop current produces a voltage drop along it. Because the shield and the inner conductors are coupled (described by the shield's **transfer impedance**, a measure of the voltage induced on the inner conductors per unit current on the shield per unit length), part of that voltage appears on the signal conductors. At low frequency most of this appears as **common-mode** noise, and any imbalance in the source or input converts a fraction to differential noise. The result is mains-frequency hum and offset on the measurement.

#### Impact by Signal Type

| Signal Type | Vulnerability to Ground Loops | Reason |
| --- | --- | --- |
| 0-10 V single-ended | High | Ground difference adds directly to the signal |
| 4-20 mA current loop | Moderate to low | Current signaling is tolerant, but non-isolated loop supplies shared between channels can create loops and leakage paths |
| Thermocouple (millivolt level) | High | Tiny signal, and a grounded junction on a grounded vessel creates a loop |
| RTD (resistance) | Moderate | Lead resistance and excitation current make it sensitive to injected common-mode voltage |
| RS-485 serial | Moderate to high | Common-mode voltage beyond the transceiver's range (standard range of -7 V to +12 V) causes errors or damage |
| Ethernet over copper | Lower for signals, higher for shields | Magnetics isolate the signal path, but shield currents, surges, and EMI remain concerns |
| Encoder and counter inputs | Moderate | Fast edges are sensitive to injected spikes, and differential line-driver signals help |
| Discrete 24 VDC inputs | Low to moderate | High threshold gives margin, but long runs and inductive coupling can cause false inputs |

---

### Recognizing Symptoms and Noise Signatures

#### Common Symptoms

| Symptom | Possible Noise Cause |
| --- | --- |
| Analog reading oscillates at mains frequency | Ground loop, mains pickup, shield current |
| Reading shifts when a motor, drive, or welder starts | Ground potential shift, common impedance, radiated or conducted drive noise |
| Reading is stable but offset from the expected value | DC ground potential difference, leakage current, burden-resistor error |
| Random spikes in analog or counter values | Contactor or relay switching, electrostatic discharge, arcing |
| Communication errors or dropouts that follow machine activity | Common-mode noise, shield problems, poor termination, drive interference |
| Phantom discrete inputs or outputs flicker | Capacitive or inductive coupling on long parallel cables |
| Random PLC resets, module faults, or power-fail events | Supply disturbance, surge, poor PE bonding |
| Problems appear only in certain weather or humidity | Electrostatic discharge, leakage paths, corrosion on bonds |

#### Frequency Signatures

If noise is captured at a sufficient sample rate (see the data analysis section), the dominant frequencies narrow the search.

| Observed Frequency | Likely Origin |
| --- | --- |
| 50 or 60 Hz (fundamental) | Mains pickup or ground loop current at line frequency |
| 100 or 120 Hz | Full-wave rectifier ripple, unbalanced rectified loads |
| Odd harmonics (150/250/350 Hz at 50 Hz, or 180/300/420 Hz at 60 Hz) | Non-linear loads such as three-phase rectifiers and drive front ends |
| Roughly 2 kHz to 16 kHz with sidebands | VFD carrier (PWM switching) frequency |
| 20 kHz to several hundred kHz | Switch-mode power supplies and DC-DC converters |
| MHz range | Radio transmitters, fast digital edges, drive edge ringing |
| Isolated, irregular impulses | Switching of inductive loads, arcing, welding, electrostatic discharge |
| Slow drift over seconds to minutes | Thermal drift, ground potential drift, leakage, or sensor drift |

---

### Safety Precautions Before Troubleshooting

Noise troubleshooting often involves working near energized equipment and temporarily altering connections.

1. **Obtain authorization** from operations before testing on live processes. Some tests (lifting a shield, shutting off a drive) affect production or safety functions.
2. Treat all conductors as live until proven otherwise. Use lockout/tagout (LOTO) for any de-energized work, and verify zero voltage with a rated detector.
3. **Never remove, lift, or defeat a protective earth conductor** to test for ground loops. Disconnecting PE can leave exposed metal at hazardous voltage during a fault.
4. Lift a signal shield only where it is **not part of the protective bonding path or a safety function**, only temporarily, and record the original configuration so it can be restored exactly. A floating shield can carry induced voltage, so handle it as live.
5. Do **not defeat the earth pin** of a mains-powered oscilloscope to eliminate loops. Use a battery-powered or isolated scope, or a differential probe.
6. Use measurement equipment rated for the installation category and voltage, and wear PPE for the arc-flash assessment of the work.
7. Do not bypass safety circuits, emergency stops, or interlocks during testing.
8. Restore all temporary jumpers, probes, and disconnected devices, and verify before returning the equipment to service.

---

### Troubleshooting Methodology

#### Workflow

```mermaid
flowchart TD
    A["Symptom: noisy, drifting, or erratic signal, or communication errors"] --> B["Confirm safety, authorization, and lockout needs"]
    B --> C["Capture baseline: raw values, timestamps, process events, noise frequency"]
    C --> D{"Noise persists with the input terminated at the module by a known source?"}
    D -- "Yes" --> E["Suspect module, supply, backplane, or PE and 0 V reference. Check supply ripple and bonding"]
    D -- "No" --> F{"Noise appears when the field cable is connected but the far end is disconnected?"}
    F -- "Yes" --> G["Cable picks up noise. Check routing, separation, shield termination, and shield current"]
    F -- "No" --> H{"Noise appears only with the field device connected and powered?"}
    H -- "Yes" --> I["Check device grounding, shared supply, device-side loop, and ground potential difference"]
    H -- "No" --> J["Intermittent. Log and correlate with loads such as drives, contactors, and welders"]
    E --> K["Measure ground potential difference, shield and PE current, common-mode versus differential noise"]
    G --> K
    I --> K
    J --> K
    K --> L{"Ground loop indicated by AC volts between grounds or current on the shield?"}
    L -- "Yes" --> M["Apply loop fix: equipotential bonding, single-point shield, or isolation"]
    L -- "No" --> N["Apply source or path mitigation: filters, snubbers, separation, ferrites"]
    M --> O["Re-measure and compare with baseline"]
    N --> O
    O --> P{"Noise within the accepted limit?"}
    P -- "No" --> C
    P -- "Yes" --> Q["Document the fix, update drawings, and schedule follow-up checks"]
```

#### Principles

- **Change one thing at a time** and measure after each change. Multiple simultaneous changes hide which one worked.
- **Define a noise limit up front.** For an analog input, the noise as a fraction of span is:

$$E_{noise}(\%) = \frac{V_{pp}}{V_{span}} \times 100$$

For a 4-20 mA loop across a 250 Ω shunt, the span is 1 V to 5 V, so $V_{span} = 4$ V. Noise of 20 mV peak-to-peak gives $E_{noise} = 0.5\%$ of span. Compare against the accuracy the process requires.

- **Look at the problem when it happens.** Capture data during the failure, not only afterward.
- **Work from the victim backward** to the source, and **from the simplest tests to the most invasive**.

#### Tools and Their Use

| Tool | Use | Notes |
| --- | --- | --- |
| True-RMS digital multimeter | AC and DC millivolts between grounds, supply ripple (AC mode), continuity | Bandwidth is limited, so high-frequency noise does not appear |
| Oscilloscope (battery-powered or with differential probes) | View waveform shape, frequency, and common-mode versus differential noise | Use short probe grounds, and never defeat the safety earth |
| Clamp meter with low-current (leakage) range | Current in shield drain wires, PE conductors, and bonding straps | Clamping around a full balanced cable reads net zero. Clamp around the single conductor of interest |
| Milliohm meter | Bond and PE continuity | Confirms bonding quality |
| Loop impedance tester | Earth fault loop impedance | Safety verification, not a noise tool by itself |
| Battery-powered loop calibrator or signal simulator | Provides a clean known signal to separate victim problems from cable or sensor problems | Isolated from mains by design |
| Spectrum analyzer or scope FFT | Identify frequency components | Near-field probes help locate radiating sources |
| Data logger or PLC trend | Long-term capture of intermittent events | Sample rate limits the frequencies visible |
| Network analyzer and switch counters | CRC errors, dropped frames, link flaps | Correlate with machine events |
| Thermal imager | Find loose or overheating terminations | Supports the bonding and wiring checks |

---

### Measurement Techniques

#### 1. Measure the Ground Potential Difference

Measure the voltage between the two grounding points that the signal path connects (for example, the PLC cabinet PE bar and the field machine frame).

- Use a true-RMS multimeter in AC millivolt mode and DC millivolt mode, and record both.
- Where the signal cable's shield is bonded at both ends, remove only one shield end under the safety rules above, and measure the voltage that then appears between the open shield end and the local ground. This is the loop driving voltage.
- Compare the result with the module's common-mode voltage rating and the noise budget. A measured value that is small to a multimeter can still be significant for a millivolt-level thermocouple signal.
- Because multimeters miss high-frequency content, follow up with a scope.

#### 2. Measure Current in Shields and PE Conductors

- Clamp a low-range leakage clamp around the **shield drain wire** or the **bonding conductor** at the shield termination. A steady mains-frequency current there indicates a ground loop.
- Clamp around a PE conductor to look for unexpected current. In a healthy installation the PE conductor carries little current in normal operation, apart from filter leakage on drive circuits, so substantial PE current points to neutral-to-earth bonding errors, leakage, or stray return paths.
- Record the current with the process in different states (idle, drives running, welders running).

#### 3. Distinguish Common-Mode from Differential Noise

With a scope, measure:

1. **Each signal conductor relative to PE** (channel A and channel B, each referenced to ground).
2. **Between the two conductors** (using a differential probe, or channel A minus channel B).

| Observation | Interpretation |
| --- | --- |
| Large, identical noise on both conductors relative to ground, small between them | Mostly common-mode. Focus on ground difference, shield current, and input CMRR |
| Large noise between the conductors | Differential-mode. Focus on pair balance, twist, loop area, and sensor or source impedance |
| Common-mode large and differential also large | Conversion of common-mode to differential by imbalance, so fix both the cause and the balance |

#### 4. Use the Scope Correctly

- Use a **battery-powered scope** or **differential probes** in grounded plants, so that the scope's own ground does not create a loop.
- Use the shortest ground lead possible (a probe ground spring), because a long ground lead picks up fields and distorts high-frequency measurement.
- Trigger on the event of interest (for example, a drive start, a contactor closing, or the communication error) and use single-shot capture.
- Measure **at the module terminals**, since that is where the victim sees the noise.

#### 5. Use the PLC as a Diagnostic Instrument

- Trend **raw, unfiltered** analog values at the fastest practical rate, with a timestamp, along with the states of suspect loads.
- Watch module diagnostics (open wire, overrange, underrange, channel fault flags).
- Monitor communication counters: CRC errors, retries, lost frames, and network switch port statistics. Rising counters that match machine activity point to noise.
- Remember the **sampling limit**: a PLC logging every 10 ms samples at 100 Hz and can only represent noise below 50 Hz. Higher-frequency noise **aliases** (folds) into the sampled data and appears at false lower frequencies.

---

### Data-Driven Diagnosis with Logged Samples

When a sufficiently fast log of raw analog counts exists (from a high-speed capture, a data logger, or a PLC task with a short period), spectral analysis reveals the noise sources.

**Example: analyzing a logged analog channel in Python**

```python
import csv
import numpy as np

def load_samples(path, column="raw_counts"):
    with open(path, newline="") as fh:
        return np.array([float(r[column]) for r in csv.DictReader(fh)])

def classify(freq, mains_hz, tol):
    nearest = round(freq / mains_hz)
    if nearest >= 1 and abs(freq - nearest * mains_hz) <= tol:
        return f"mains harmonic #{nearest}"
    if 2000.0 <= freq <= 20000.0:
        return "possible VFD carrier or switching supply"
    return "unclassified"

def noise_report(x, fs, mains_hz=50.0, span_counts=27648.0, n_peaks=5):
    """x: raw counts sampled at fs (Hz).
    span_counts: full-scale counts of the module (vendor-specific)."""
    x = np.asarray(x, dtype=float)
    n = len(x)
    mean = x.mean()
    ac = x - mean
    rms = float(np.sqrt(np.mean(ac ** 2)))
    p2p = float(x.max() - x.min())

    window = np.hanning(n)
    amp = 2.0 * np.abs(np.fft.rfft(ac * window)) / window.sum()
    freqs = np.fft.rfftfreq(n, d=1.0 / fs)
    tol = max(1.0, 2.0 * fs / n)          # about two frequency bins

    # simple local-maximum peak picking, ignoring the DC bins
    peaks = [i for i in range(2, len(amp) - 1)
             if amp[i] > amp[i - 1] and amp[i] >= amp[i + 1]]
    peaks = sorted(peaks, key=lambda i: amp[i], reverse=True)[:n_peaks]

    print(f"Samples: {n}  fs: {fs:.1f} Hz  mean: {mean:.1f} counts")
    print(f"RMS noise: {rms:.1f} counts  Peak-to-peak: {p2p:.0f} counts "
          f"({100.0 * p2p / span_counts:.2f}% of span)")
    print("Top spectral peaks:")
    for i in peaks:
        print(f"  {freqs[i]:6.1f} Hz  amp={amp[i]:6.1f} counts  "
              f"{classify(freqs[i], mains_hz, tol)}")

if __name__ == "__main__":
    data = load_samples("ai_channel_raw.csv")
    noise_report(data, fs=1000.0, mains_hz=50.0)
```

**Output (illustrative values, not from an actual run)**

```text
Samples: 4096  fs: 1000.0 Hz  mean: 13824.6 counts
RMS noise: 44.5 counts  Peak-to-peak: 290 counts (1.05% of span)
Top spectral peaks:
   50.0 Hz  amp=  55.0 counts  mains harmonic #1
  150.0 Hz  amp=  20.0 counts  mains harmonic #3
  100.0 Hz  amp=   9.0 counts  mains harmonic #2
```

**Interpretation:** a dominant 50 Hz component with a third harmonic indicates mains-related pickup or a ground loop current, so the next step is to measure ground potential difference and shield current. If the dominant peaks were at several kHz with sidebands, a drive carrier would be the suspect, and the fix would shift toward drive filtering, motor cable shielding, and cable separation. The classification function is a first guess, and measurement confirms it.

---

### Isolating the Fault: Elimination Tests

These tests narrow down where noise enters. Perform them only under the safety rules and with operations approval.

| Test | Procedure | If Noise Disappears | If Noise Remains |
| --- | --- | --- | --- |
| **Terminate the input** | At the module, disconnect the field cable and connect a battery-powered calibrator or precision resistor set to a mid-scale value | The module and its supply are healthy, so noise is coming through the cable or device | The fault is in the module, its power supply, the backplane, or the PLC's own PE/0 V reference |
| **Cable without device** | Connect the cable at the PLC end only, with the far end open or terminated by a resistor | Noise comes from the device or its supply | The cable is picking up noise, so check routing, shield, and separation |
| **Device on battery** | Substitute a battery-powered simulator at the field end | The original device or its power supply injects noise | The cable route or ground difference is the cause |
| **Sequential load shutdown** | Switch off suspect loads one at a time (drives, welders, heaters), with approval | The last load switched off is the noise source | Source is elsewhere, or several sources contribute |
| **Temporary shield change** | Lift the shield at one end only (safety conditions apply) and re-measure | A ground loop through the shield was the cause, so implement a permanent single-point or bonded solution | The loop is not through the shield, or the shield is needed at both ends for high-frequency noise |
| **Temporary parallel bond** | Lay a heavy temporary conductor between the two ground points, alongside the cable | A ground potential difference is the cause, so install a permanent equipotential bond | The cause is not a simple potential difference |
| **Temporary isolation** | Insert an isolator or isolated module in the signal path | The cause is a ground loop or common-mode problem | The noise is differential or radiated and is present at the isolator input |
| **Reposition cable** | Move the cable away from suspected sources or into a metal tray | Coupling by proximity is the cause | Coupling path is elsewhere |

---

### Mitigation Strategies

Apply the fixes in the order of fewest side effects: first reduce the source, then reduce the coupling path, and then raise the victim's immunity.

#### Eliminating or Reducing the Ground Loop

| Strategy | How It Works | Cautions |
| --- | --- | --- |
| **Single-point grounding of the signal reference** | Only one connection from the signal 0 V to PE, so no second path exists | Follow the manufacturer's diagram. Additional connections create loops |
| **Single-end shield termination (low-frequency analog)** | Open one shield end so the shield cannot carry loop current | Reduces high-frequency protection, because the open end acts as an antenna at high frequency |
| **Both-end shield with equipotential bonding** | Shield grounded at both ends, with a parallel bonding conductor or bonded metal tray carrying most of the loop current | Needed for high-frequency noise and many network cables. A common guideline gives the parallel conductor a cross-section at least ten times the shield [Unverified: confirm against the applicable standard] |
| **Hybrid (capacitive) shield termination** | One end solid and the other through a capacitor (commonly 10 nF to 100 nF) that blocks low-frequency loop current but grounds the shield at high frequency [Inference: common practice, confirm for the application] | Use a voltage-rated capacitor, and do not use it on safety circuits |
| **Reduce loop area** | Route signal cables tight against grounded metal structure, use twisted pairs, keep go and return conductors together | Lower area means lower magnetic pickup |
| **Improve bonding** | Remove paint at bonds, use dedicated straps for doors and plates, bond cable trays at every joint | A good bond lowers $\Delta V$ and the loop's driving voltage |
| **Fix neutral-ground errors** | Ensure neutral and ground are bonded at one permitted point only, and not again downstream | A second bond sends neutral current through PE and enclosures. Correct per the applicable electrical code |

#### Breaking the Loop with Isolation

Isolation places a barrier that blocks the DC and low-frequency conductive path while passing the signal.

| Isolation Method | Typical Use | Notes |
| --- | --- | --- |
| **Signal isolators and loop isolators** | Analog 4-20 mA, 0-10 V, thermocouple, RTD between areas | Breaks the loop and often converts levels |
| **Isolated analog input modules** | Per-channel or per-group isolation | Check the isolation rating and the channel grouping |
| **Digital isolators and isolated transceivers** | RS-485, CAN, and other serial links | Look at common-mode transient immunity (CMTI), the maximum $dV/dt$ the barrier tolerates without error |
| **Fiber optic links** | Ethernet and fieldbus between buildings or noisy areas | Complete galvanic isolation and immunity to EMI |
| **Isolation transformer with electrostatic shield** | Power supplies for sensitive equipment | A new separately derived source requires neutral-ground bonding per code, so follow the applicable electrical code |
| **Opto-isolated or relay-isolated discrete I/O** | Noisy discrete signals | Isolation capacitance still passes very fast edges, so isolation does not give unlimited immunity |

#### Reducing the Noise at the Source

| Source | Mitigation |
| --- | --- |
| AC contactor and relay coils, solenoids | RC snubbers or varistors across the coil |
| DC inductive loads | Flyback diode, or a diode with Zener or a transient voltage suppressor (TVS). A plain diode slows release, so check drop-out time requirements |
| VFD | EMC filter and line reactor, shorter motor cable, shielded symmetric motor cable terminated 360 degrees at both ends, output dv/dt or sine filters where needed, and carrier frequency adjusted per the drive manual |
| Switch-mode power supplies | Input filtering, ferrites, adequate separation from sensitive wiring |
| Welding equipment | Dedicated power feeds, bonding, and physical separation |
| Electrostatic discharge | Grounded floors and enclosures, ESD-rated terminals and covers, and controlled humidity where practical |

#### Reducing the Coupling Path

- **Separate** power and signal cables, with typical practice being 100 mm to 200 mm or more for parallel runs and wider for motor cables, unless the manufacturer's installation guide says otherwise [Unverified: follow manufacturer guidance].
- **Cross at 90 degrees** where power and signal runs must meet, which minimizes mutual coupling.
- Use **separate trays or metal dividers** between power and signal circuits.
- Use **shielded twisted pair** for analog, encoder, and communication signals.
- Terminate shields with **360 degree clamps** at the cable entry, instead of long pigtails that add inductance.
- Keep unshielded stretches of otherwise shielded cable as short as possible.
- Add **ferrite cores or common-mode chokes** on cables where common-mode currents at higher frequencies are the issue.

#### Increasing the Victim's Immunity

| Method | Effect |
| --- | --- |
| Use differential inputs and balanced signaling | Rejects common-mode noise |
| Prefer current signaling (4-20 mA) over voltage for long runs | Less sensitivity to ground differences and series noise |
| Use modules with integrating converters and a 50/60 Hz rejection setting | Integration over a whole number of mains cycles (20 ms at 50 Hz, about 16.7 ms at 60 Hz) rejects mains noise and its harmonics [Unverified: depends on the module design] |
| Enable module hardware filtering | Attenuates noise before sampling and avoids aliasing |
| Add software filtering and spike rejection | Smooths the reading for control use, but hides rather than fixes the cause |
| Use shielded Ethernet and managed switches with counters | Reveals error trends |
| Provide clean, separate supplies for sensitive electronics | Reduces conducted noise |

#### PLC-Side Filtering with Noise Monitoring

Software filtering helps control stability but also reduces diagnostic visibility. A good practice is to **filter for the control loop while still monitoring the raw noise level**, so that rising noise raises an alarm instead of being hidden.

A first-order low-pass filter with sample period $T_s$ and time constant $T_f$ is:

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}), \qquad \alpha = \frac{T_s}{T_f + T_s}$$

Its cutoff frequency is $f_c = \dfrac{1}{2\pi T_f}$. For $T_f = 0.5$ s, $f_c \approx 0.32$ Hz and $\alpha \approx 0.0196$ at $T_s = 10$ ms.

**Example: IEC 61131-3 Structured Text conditioner with spike rejection and noise alarm**

```iecst
FUNCTION_BLOCK FB_AnalogConditioner
VAR_INPUT
    Raw        : REAL;          // scaled engineering value from the analog input
    Ts         : REAL := 0.01;  // task period in seconds
    Tf         : REAL := 0.5;   // filter time constant in seconds
    SpikeLimit : REAL := 5.0;   // deviation treated as a possible spike (engineering units)
    SpikeHold  : INT  := 3;     // samples a deviation must persist to be accepted as real
    NoiseLimit : REAL := 0.5;   // peak-to-peak limit for the diagnostic alarm
    WindowLen  : INT  := 100;   // samples per noise-measurement window
    Reset      : BOOL;
END_VAR
VAR_OUTPUT
    Filtered    : REAL;
    NoiseP2P    : REAL;
    NoiseAlarm  : BOOL;
    SpikeEvents : UDINT;
END_VAR
VAR
    Alpha    : REAL;
    Accepted : REAL;
    DevCnt   : INT;
    Primed   : BOOL;
    WinMax   : REAL;
    WinMin   : REAL;
    WinCnt   : INT;
END_VAR

// Initialize on first scan or on reset
IF Reset OR NOT Primed THEN
    Filtered    := Raw;
    WinMax      := Raw;
    WinMin      := Raw;
    WinCnt      := 0;
    DevCnt      := 0;
    SpikeEvents := 0;
    NoiseAlarm  := FALSE;
    Primed      := TRUE;
END_IF;

// Spike rejection: hold the filter input unless the deviation persists
IF ABS(Raw - Filtered) > SpikeLimit THEN
    DevCnt := DevCnt + 1;
    IF DevCnt >= SpikeHold THEN
        Accepted := Raw;                    // persistent change: treat as real
    ELSE
        Accepted := Filtered;               // short excursion: hold
        IF DevCnt = 1 THEN
            SpikeEvents := SpikeEvents + 1; // count deviation events for diagnostics
        END_IF;
    END_IF;
ELSE
    DevCnt   := 0;
    Accepted := Raw;
END_IF;

// First-order low-pass filter
Alpha    := Ts / (Tf + Ts);
Filtered := Filtered + Alpha * (Accepted - Filtered);

// Noise monitor on the RAW signal (not the filtered one)
IF Raw > WinMax THEN WinMax := Raw; END_IF;
IF Raw < WinMin THEN WinMin := Raw; END_IF;
WinCnt := WinCnt + 1;
IF WinCnt >= WindowLen THEN
    NoiseP2P   := WinMax - WinMin;
    NoiseAlarm := NoiseP2P > NoiseLimit;
    WinMax := Raw;
    WinMin := Raw;
    WinCnt := 0;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| Condition | Filtered | SpikeEvents | NoiseP2P | NoiseAlarm |
| --- | --- | --- | --- | --- |
| Steady 50.0 with 0.1 p-p noise | About 50.0 | Unchanged | About 0.1 | FALSE |
| One-sample spike to 80.0 | Holds near 50.0 | Increments by 1 | Window shows the spike's range | TRUE when the p-p exceeds 0.5 |
| Real step from 50.0 to 70.0 | Follows the step after the hold time and filter lag | Increments by 1 | Large for the window containing the step | TRUE for that window, since process changes also widen the p-p |

**Cautions**

- Peak-to-peak on a raw signal includes **real process movement**, so interpret it during steady operation or use a high-pass or difference measure.
- A filter adds **lag** that can destabilize fast control loops. Choose $T_f$ relative to the process dynamics.
- A software filter cannot remove noise that **aliased during sampling**. Hardware filtering and integration time are the correct tools for that.
- **Do not apply filtering or spike rejection to safety signals** or to any function whose validation assumed the unfiltered response.

---

### Application-Specific Guidance

| Application | Typical Problem | Recommended Approach |
| --- | --- | --- |
| **4-20 mA transmitter** | Reading shifts when nearby equipment starts, or channels interact through a shared loop supply | Use isolated inputs or loop isolators, separate loop supplies where needed, shielded twisted pair, and shield grounded at one end (or both with equipotential bonding) |
| **0-10 V analog over long distance** | Large offset or hum from ground difference | Use a differential input, convert to current signaling, or add an isolator |
| **Thermocouple** | Grounded-junction thermocouple on a grounded vessel creates a loop, and mains noise swamps millivolt signals | Use an ungrounded junction or an isolated input module, twisted shielded extension cable, correct compensation, and 50/60 Hz rejection settings |
| **RTD** | Noise couples into lead wires | Use 3-wire or 4-wire connections, shielded twisted cable, and an input with proper excitation |
| **RS-485 serial** | Errors when common-mode voltage exceeds the transceiver range of -7 V to +12 V | Run a reference conductor between nodes, use isolated transceivers, observe termination and biasing practice, and ground the shield per the protocol guidance |
| **Ethernet copper** | Shield loops between buildings, surge damage, CRC errors | Use fiber between buildings, shielded cable terminated according to the network guidelines, and surge protection |
| **Encoder and high-speed counter** | Miscounts from spikes | Use differential line-driver outputs, shielded twisted pair with both-end shield termination, and short cable runs, and keep it away from motor cables |
| **Discrete inputs near drives** | Phantom inputs from capacitive or inductive coupling | Separate cabling, use shielded cable, add input filtering, and use higher-threshold inputs or interposing relays |
| **HMI and touchscreens** | Jitter, false touches, resets | Check grounding of the display frame, cable shields, and ESD protection, and look for a poor door bond |
| **PLC resets or power faults** | Supply disturbance or surge | Check PE bonding quality, supply filtering, surge protective devices with short leads, and supply ride-through |

---

### Troubleshooting Quick Reference

| Symptom | Likely Cause | Fast Test | Typical Fix |
| --- | --- | --- | --- |
| 50/60 Hz ripple on analog value | Ground loop or mains pickup | Clamp the shield for current, measure AC volts between grounds | Equipotential bond, single-end shield, isolation |
| Analog offset that changes with plant activity | Ground potential shift | Measure DC and AC between grounds during the activity | Equipotential bonding, isolated input |
| Spikes coincident with contactors | Inductive switching noise | Scope trigger on the contactor event | Snubbers, separation, shielded cable |
| Noise at several kHz | VFD carrier or switching supply | FFT of the signal | Drive EMC filter, shielded motor cable, separation, ferrites |
| Network errors rise when drives run | Common-mode or radiated noise | Compare switch error counters with drive state | 360 degree shield termination, bonding, fiber where suitable |
| Noise gone when the field cable is disconnected | Cable pickup or ground difference | Terminate the input at the module | Routing, shielding, bonding, isolation |
| Noise present with the input terminated at the module | Module, supply, or reference | Check supply ripple and PE/0 V connections | Fix the supply and grounding, or replace the module |
| Noise appears only with the device powered | Device grounding or its supply | Battery-powered simulator at the field end | Isolate the device, separate its supply, correct its grounding |
| High current on a PE or shield conductor | Ground loop, leakage, or neutral-ground fault | Clamp meter on the conductor | Locate and remove the extra bond or fault, add parallel bonding |
| Intermittent random faults | Poor bond, loose terminal, ESD | Milliohm test, torque and thermal check | Repair bonds and terminations, add ESD protection |

---

### Verification and Documentation

After any change, confirm that the fix works and keep the evidence.

1. **Re-measure** with the same instrument, settings, and process conditions as the baseline. Compare RMS noise, peak-to-peak, spectral peaks, and error counters.
2. **Test under worst-case conditions**, such as all drives running and the noisiest load active.
3. **Verify safety functions** were not affected. Confirm PE continuity of anything touched, and that restored shields, jumpers, and bonds match the intended configuration.
4. **Record** the symptom, measurements before and after, the changes made, the date, the person responsible, and the instruments used.
5. **Update the drawings** (shield termination points, bonding conductors, isolator locations) and the maintenance documentation.
6. **Schedule re-checks.** Corrosion, loosened fasteners, and later modifications can reintroduce the problem. Retain a baseline noise log for comparison.

---

### Common Pitfalls

- **Treating every noise problem as a ground loop.** Capacitive, inductive, radiated, and conducted noise need different cures.
- **Adding extra ground connections "to be safe."** A second 0 V-to-PE connection or an extra shield ground often creates a loop.
- **Lifting a PE conductor to test for loops.** This is hazardous and should never be done.
- **Defeating the scope's safety earth.** This risks shock and distorts results. Use isolated or differential measurement.
- **Relying on a multimeter alone.** It misses high-frequency noise and impulses.
- **Judging by PLC-scan-rate data.** High-frequency noise aliases and may look like slow noise.
- **Fixing symptoms with software filtering.** The underlying noise still causes errors elsewhere and may worsen.
- **Terminating shields with long pigtails.** The inductance defeats high-frequency shielding.
- **Grounding a shield at both ends without equipotential bonding.** This can drive large loop currents through the shield.
- **Leaving a shield floating.** An unconnected shield can act as an antenna and carry induced voltage.
- **Ignoring isolation limits.** Isolators have voltage ratings and finite common-mode transient immunity, and very fast edges can still couple through isolation capacitance.
- **Changing several things at once.** The effective fix cannot be identified.
- **Not restoring temporary changes.** Test jumpers, lifted shields, and removed filters left in place degrade safety and performance.
- **Skipping documentation.** The same problem returns after the next modification and the fix is forgotten.

---

**Conclusion**

Ground loops and other noise problems are best solved with a structured method: define the symptom and a noise limit, capture a baseline, separate source, path, and victim with elimination tests, and measure the ground potential difference, the shield and PE currents, and the common-mode and differential content of the noise. The frequency signature of the noise points to the likely source, whether mains-related pickup, drive carrier, switching supplies, or impulsive switching events. Fixes are applied in order of least side effects: reduce the source with snubbers and filters, reduce the coupling path with correct cable routing, shielding, and equipotential bonding, and increase the victim's immunity with differential or isolated inputs and appropriate filtering. Safety grounding is never compromised to improve a signal. Verification against the baseline and clear documentation keep the improvement in place as the installation changes, and all numeric limits and practices must be confirmed against the equipment manufacturers' instructions and the standards that apply to the installation.

**Related Topics**

- Grounding and bonding systems for control panels and field wiring
- Cable shielding, shield termination, and transfer impedance
- Cable routing, segregation, and tray design
- VFD installation, EMC filters, and motor cable practice
- Surge and lightning protection for control systems
- Signal isolation, isolators, and isolated I/O design
- Analog signal conditioning, filtering, and sampling (aliasing and rejection)
- Industrial network cabling and diagnostics (Ethernet, RS-485, fieldbus)
- Power quality and supply disturbance troubleshooting
- EMC testing, pre-compliance measurements, and installation guidelines