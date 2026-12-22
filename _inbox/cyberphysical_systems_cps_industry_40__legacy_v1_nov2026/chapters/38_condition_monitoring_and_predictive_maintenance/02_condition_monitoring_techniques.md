## Condition Monitoring Techniques


### Overview and Motivation

**Condition Monitoring (CM)** is the practice of measuring one or more physical parameters of a machine or process while it operates, in order to detect, diagnose, and track the development of faults. The parameters are chosen because they change in a characteristic way when a failure mechanism develops (for example, vibration amplitude at a bearing defect frequency, winding temperature, wear-particle concentration in oil, or the sidebands in a motor current spectrum).

In Cyber-Physical Systems (CPS) and Industry 4.0, CM supplies the raw evidence on which diagnostics, prognostics, and maintenance decisions rest. Its value depends on three things: choosing a technique whose physics matches the failure mode, acquiring the signal with adequate quality, and converting the signal into a trustworthy indicator.

**Key Points**

- No single technique detects all faults. Each technique senses a specific physical manifestation of degradation, so technique selection is driven by the **failure mode** (see FMEA/FMECA), not by sensor availability.
- Techniques differ in **detection lead time** (how early in the P-F interval, the time between detectable degradation and functional failure, they respond). Oil debris, ultrasound, and high-frequency vibration typically respond earlier than temperature or overall vibration level, though this is mechanism- and machine-dependent.
- Operating context (speed, load, temperature, product) strongly modulates nearly every condition signal. Context must be recorded with the signal or the indicator will be misread.
- Signal acquisition choices (sensor type, mounting, sampling rate, anti-aliasing, synchronization) can make or break the analysis. A poor measurement cannot be rescued by sophisticated algorithms.
- Combining complementary techniques (data fusion) improves detection confidence and fault isolation and reduces false alarms.
- Standards (ISO 17359, ISO 13373, ISO 20816, ISO 18436) define procedures, severity limits, and analyst competence. Confirm applicable parts and editions for your machine class.

### Condition Monitoring in Context

CM is the sensing and information layer of condition-based and predictive maintenance. Its outputs feed diagnostics (what is wrong), prognostics (how long until failure), and advisory generation (what to do).

```mermaid
flowchart LR
    A["Failure mode analysis: FMEA or FMECA"] --> B["Select parameters and techniques"]
    B --> C["Sensor selection and placement"]
    C --> D["Data acquisition with operating context"]
    D --> E["Signal processing and feature extraction"]
    E --> F["Baseline comparison and alarm logic"]
    F --> G["Diagnosis: fault type and severity"]
    G --> H["Prognosis: health trend and RUL"]
    H --> I["Maintenance decision and work order"]
    I --> J["Findings fed back to refine thresholds and models"]
    J --> B
```

#### Monitoring Approaches

| Approach | Description | Typical use |
| --- | --- | --- |
| **Periodic (route-based, offline)** | A technician collects data with a portable instrument at fixed intervals | Large populations of non-critical assets; slow-developing faults |
| **Continuous online** | Permanently installed sensors stream data to a monitoring system | Critical assets, fast-developing faults, remote or hazardous locations |
| **Protection systems** | Hard-wired trips on severe alarm (for example, API 670-style machinery protection) | Preventing catastrophic damage on turbomachinery |
| **Wireless and battery-powered nodes** | Duty-cycled sensors with edge feature extraction | Retrofits where cabling is impractical; power and bandwidth are limited |
| **Edge analytics** | Features and anomaly scores computed near the sensor, only summaries transmitted | Bandwidth-limited links, low-latency alarms |

Periodic monitoring is effective only when the sampling interval is comfortably shorter than the P-F interval. A common rule of thumb is to monitor at about one half of the P-F interval or less, subject to the time needed to plan the repair.

### Technique Overview

| Technique | Physical quantity | Typical faults detected | Typical assets | Relative earliness |
| --- | --- | --- | --- | --- |
| Vibration analysis | Acceleration, velocity, displacement | Imbalance, misalignment, looseness, bearing and gear defects, resonance | Rotating machinery, gearboxes, spindles | Early to mid (higher frequencies earlier) |
| Acoustic emission (AE) and ultrasound | High-frequency stress waves and airborne ultrasound | Incipient bearing and gear damage, friction, leaks, partial discharge | Slow-speed bearings, valves, steam traps, compressed-air systems | Very early |
| Motor current signature analysis (MCSA) | Stator current | Broken rotor bars, eccentricity, some load and mechanical faults, stator faults | Induction motors, driven equipment | Mid |
| Thermography and temperature | Surface or bulk temperature | Loose connections, overload, cooling and insulation problems, friction | Electrical cabinets, motors, bearings, furnaces | Mid to late |
| Oil and lubricant analysis | Particles, chemistry, contamination | Wear, contamination, lubricant degradation | Gearboxes, hydraulics, engines, compressors | Early to mid |
| Electrical testing | Insulation resistance, partial discharge, winding impedance | Insulation aging, winding faults | Motors, generators, transformers, cables | Early to mid |
| Process-variable monitoring | Pressure, flow, power, efficiency | Fouling, wear, performance loss, cavitation | Pumps, compressors, heat exchangers | Mid |
| Ultrasonic thickness and NDT | Wall thickness, flaw echoes | Corrosion, erosion, cracks | Pipes, vessels, structures | Slow-developing, periodic |
| Visual and optical inspection | Images, borescope views | Surface damage, leaks, wear, misalignment | Wide range | Variable |
| Strain and load monitoring | Strain, torque | Overload, fatigue accumulation | Structures, drivetrains, cranes | Cumulative damage tracking |
| Machine vision and thermal imaging with ML | Image features | Surface defects, hot spots, leaks | Production lines, electrical assets | Variable |

"Relative earliness" is a general tendency, not a guarantee. Actual lead time depends on the failure mechanism, load, sensor placement, and noise.

### Vibration Analysis

Vibration is the most widely used CM technique for rotating machinery because mechanical faults modify the forces and stiffness in the machine, which show up as characteristic vibration components.

#### Sensors and Measurement Choices

| Sensor | Measures | Useful range | Notes |
| --- | --- | --- | --- |
| **Piezoelectric accelerometer** (often with integrated electronics) | Acceleration | Roughly from a few Hz to tens of kHz | Workhorse sensor; mounting method sets usable bandwidth |
| **MEMS accelerometer** | Acceleration | DC to several kHz (model-dependent) | Low cost, low power, suited to wireless nodes; check noise floor and bandwidth |
| **Velocity transducer** | Velocity | Tens of Hz to about 1 kHz | Direct severity measure; largely replaced by accelerometers |
| **Eddy-current proximity probe** | Relative shaft displacement | DC to about 10 kHz or more | Fluid-film bearing machines, shaft orbit, shaft position |
| **Laser vibrometer / optical** | Surface velocity | Wide | Non-contact; used for inaccessible or hot surfaces |

**Mounting.** Stud mounting gives the widest bandwidth. Adhesive is a good compromise. Magnetic bases reduce the usable upper frequency, and hand-held probes are the least repeatable. Place sensors as close as possible to the bearing load zone, in the radial directions (and axially where thrust or misalignment matters), with a rigid, repeatable mounting. Use the same mounting each time for comparability.

**Sampling.** Sample at more than twice the highest frequency of interest (Nyquist) with an analog anti-aliasing filter ahead of the converter. In practice analyzers use an oversampling factor above 2. Record at a resolution that separates the closest frequencies of interest:

$$\Delta f=\frac{1}{T}=\frac{f_s}{N}$$

where $T$ is record length, $f_s$ the sampling frequency, and $N$ the number of samples.

#### Severity Measures

Overall (broadband) levels are summarized by the root-mean-square value:

$$x_{RMS}=\sqrt{\frac{1}{N}\sum_{n=1}^{N}x_n^2}$$

ISO 20816 (the successor to ISO 10816 and ISO 7919) assesses machine vibration severity using broadband RMS velocity (and displacement for shaft vibration) with zones that classify the machine as acceptable, satisfactory, restricted-operation, or damage-risk. Limits depend on machine group, power, and support stiffness, so look up the applicable part rather than reusing a single number.

Acceleration, velocity, and displacement are related by integration. For a single sinusoid of frequency $f$:

$$v=\frac{a}{2\pi f},\qquad d=\frac{v}{2\pi f}$$

so low-frequency faults appear strongly in displacement, mid frequencies in velocity, and high-frequency faults in acceleration.

#### Time-Domain Statistical Features

| Feature | Definition | Sensitivity |
| --- | --- | --- |
| RMS | $\sqrt{\frac{1}{N}\sum x_n^2}$ | General energy; late indicator of localized defects |
| Peak, peak-to-peak | $\max\lvert x\rvert$, $\max x-\min x$ | Impacts |
| Crest factor | $x_{peak}/x_{RMS}$ | Early impulsive faults; falls again as damage becomes distributed |
| Kurtosis | $\dfrac{\frac{1}{N}\sum (x_n-\bar x)^4}{\left(\frac{1}{N}\sum (x_n-\bar x)^2\right)^2}$ | Impulsiveness; about 3 for Gaussian noise |
| Skewness | Third standardized moment | Asymmetric impacts |
| Shape and impulse factors | Ratios of RMS, mean absolute value, and peak | Waveform shape changes |

Kurtosis and crest factor rise at the onset of a localized bearing defect, then typically decrease as the defect spreads and the signal becomes noise-like. This non-monotonic behavior is why a single scalar is a weak health indicator.

#### Frequency-Domain Analysis

The Discrete Fourier Transform (DFT) of a record, typically computed with the Fast Fourier Transform (FFT) and a window function, shows energy by frequency:

$$X[k]=\sum_{n=0}^{N-1}x[n]\,e^{-j2\pi kn/N}$$

Windowing (Hanning for general use, flat-top for amplitude accuracy) reduces spectral leakage. Averaging several spectra reduces random noise.

**Fault signatures in rotating machinery** (with shaft frequency $f_r=\text{rpm}/60$):

| Fault | Typical spectral signature |
| --- | --- |
| Imbalance | Dominant component at $1\times f_r$, mainly radial |
| Misalignment | Elevated $1\times$, $2\times$ (and sometimes higher harmonics), high axial component for angular misalignment |
| Mechanical looseness | Many harmonics, sometimes sub-harmonics ($0.5\times$) |
| Bent shaft | High $1\times$ and $2\times$, large axial component |
| Gear mesh fault | Gear mesh frequency $f_{gm}=Z\cdot f_r$ with sidebands spaced at the shaft frequency of the faulty gear |
| Rotor bar or electrical faults | Components at line frequency, twice line frequency, or slip-related sidebands |
| Oil whirl (fluid-film bearings) | Subsynchronous component near $0.40$ to $0.48\times f_r$ |
| Resonance | Large response when a forcing frequency coincides with a natural frequency |
| Rolling bearing defect | Non-synchronous defect frequencies with harmonics and sidebands (see below) |

#### Rolling Element Bearing Defect Frequencies

For a bearing with $n_b$ rolling elements, ball (roller) diameter $d$, pitch diameter $D$, contact angle $\phi$, and shaft frequency $f_r$ (stationary outer race, rotating inner race):

$$\text{BPFO}=\frac{n_b f_r}{2}\left(1-\frac{d}{D}\cos\phi\right)$$



$$\text{BPFI}=\frac{n_b f_r}{2}\left(1+\frac{d}{D}\cos\phi\right)$$



$$\text{FTF}=\frac{f_r}{2}\left(1-\frac{d}{D}\cos\phi\right)$$



$$\text{BSF}=\frac{D f_r}{2d}\left(1-\left(\frac{d}{D}\cos\phi\right)^2\right)$$

BPFO and BPFI are the ball pass frequencies of the outer and inner race, FTF is the cage (fundamental train) frequency, and BSF is the ball spin frequency. Real bearings show slip, so measured frequencies differ by a small percentage from these kinematic values.

**Example**

```python
import numpy as np

def bearing_frequencies(rpm, n_b, d, D, contact_deg=0.0):
    """Kinematic bearing defect frequencies in Hz (stationary outer race)."""
    fr = rpm / 60.0
    ratio = (d / D) * np.cos(np.deg2rad(contact_deg))
    return {
        "shaft_hz": fr,
        "BPFO": 0.5 * n_b * fr * (1.0 - ratio),
        "BPFI": 0.5 * n_b * fr * (1.0 + ratio),
        "FTF": 0.5 * fr * (1.0 - ratio),
        "BSF": (D * fr / (2.0 * d)) * (1.0 - ratio ** 2),
    }

# Illustrative geometry (check the manufacturer's data for a real bearing)
print(bearing_frequencies(rpm=1800, n_b=9, d=7.94, D=39.04, contact_deg=0.0))
```

#### Envelope Analysis (Demodulation)

Early bearing faults generate short impacts that excite structural or sensor resonances in a high-frequency band. These impacts repeat at the defect frequency, so the resonance carrier is amplitude-modulated. The envelope spectrum recovers the repetition rate:

1. Band-pass filter the signal around a resonance band that is rich in impulsive content (chosen by expertise or by a tool such as the spectral kurtosis or kurtogram).
2. Compute the envelope $e(t)=\lvert x_a(t)\rvert$, where $x_a(t)=x(t)+j\,\mathcal{H}\{x(t)\}$ is the analytic signal and $\mathcal{H}$ the Hilbert transform.
3. Compute the spectrum of the envelope and look for BPFO, BPFI, BSF, or FTF and their harmonics.

**Example**

```python
import numpy as np
from scipy.signal import butter, filtfilt, hilbert

def envelope_spectrum(x, fs, band=(2000.0, 6000.0), order=4):
    """Band-pass, Hilbert envelope, then amplitude spectrum of the envelope."""
    b, a = butter(order, band, btype="bandpass", fs=fs)
    xf = filtfilt(b, a, x)
    env = np.abs(hilbert(xf))
    env = env - env.mean()                       # remove DC before the FFT
    win = np.hanning(len(env))
    spec = np.abs(np.fft.rfft(env * win)) * 2.0 / win.sum()
    freqs = np.fft.rfftfreq(len(env), 1.0 / fs)
    return freqs, spec

def synthetic_bearing_signal(fs=20000, T=2.0, fault_hz=107.0, res_hz=4000.0, seed=0):
    rng = np.random.default_rng(seed)
    t = np.arange(0, T, 1 / fs)
    x = 0.2 * np.sin(2 * np.pi * 30.0 * t)                  # shaft-related component
    x += 0.1 * rng.standard_normal(len(t))                  # broadband noise
    for t0 in np.arange(0.0, T, 1.0 / fault_hz):            # periodic impacts
        n0 = int(t0 * fs)
        m = min(300, len(t) - n0)
        if m > 0:
            tau = t[:m]
            x[n0:n0 + m] += 1.0 * np.exp(-tau / 0.0008) * np.sin(2 * np.pi * res_hz * tau)
    return t, x

t, x = synthetic_bearing_signal()
f, s = envelope_spectrum(x, fs=20000.0)
peak = f[1:][np.argmax(s[1:])]
print(f"Dominant envelope component near {peak:.1f} Hz (injected fault rate 107 Hz)")
```

The envelope spectrum of the raw signal would show nothing at 107 Hz because the energy sits at the resonance carrier, which is the reason demodulation is the standard method for early rolling-element bearing diagnosis.

#### Order Tracking and Variable-Speed Operation

When speed varies, fixed-frequency analysis smears components. **Order analysis** resamples the signal at equal shaft-angle increments (using a tachometer or keyphasor), so that components tied to rotation appear at fixed orders (multiples of shaft speed) regardless of speed:

$$\text{order}=\frac{f}{f_r}$$

Order tracking is standard for machines with start-up, coast-down, variable-frequency drives, and wind-turbine drivetrains.

#### Time-Frequency and Advanced Methods

| Method | Use |
| --- | --- |
| Short-time Fourier transform, spectrogram | Non-stationary signals (start-up, load changes) |
| Wavelet transform and wavelet packets | Transient detection, multi-resolution features |
| Empirical mode decomposition, variational mode decomposition | Adaptive decomposition of non-linear or non-stationary signals |
| Cepstrum | Identifying harmonic and sideband families (gearboxes, for example) |
| Time synchronous averaging (TSA) | Isolating gearbox components synchronous with one shaft, suppressing others |
| Spectral kurtosis, kurtogram, and fast kurtogram | Selecting demodulation bands automatically |
| Cyclostationary analysis (spectral correlation, cyclic modulation spectrum) | Bearing and gear faults with random slip |
| Minimum entropy deconvolution, cepstrum pre-whitening | Enhancing impulses before envelope analysis |

**Shaft orbits and phase.** For fluid-film bearing machines, two orthogonal proximity probes show the shaft center orbit. Orbit shape and $1\times$ phase help separate imbalance, misalignment, rubs, and instabilities. Phase referenced to a once-per-revolution keyphasor is also the basis of single-plane and multi-plane field balancing.

### Acoustic Emission and Ultrasound

**Acoustic emission (AE)** sensors detect transient elastic waves released when materials deform, crack, or rub. Typical frequency bands are roughly 100 kHz to 1 MHz or more, far above ordinary vibration. Because AE is sensitive to friction and micro-damage and is less affected by low-frequency machine noise, it is useful for slow-speed bearings, where vibration signals are weak, and for early detection in gearboxes and in fatigue-crack monitoring.

**Airborne and structure-borne ultrasound** instruments (often 20 to 100 kHz) are used for:

- **Leak detection** in compressed air, steam, and vacuum systems, where turbulent flow through an orifice emits ultrasound.
- **Steam trap and valve condition checking.**
- **Bearing monitoring** with heterodyned audible output and decibel trending, where changes relative to a baseline matter more than absolute values.
- **Electrical discharge** (corona, tracking, arcing) detection in switchgear, which produces ultrasound.

AE and ultrasound need high-rate acquisition or on-board feature extraction (hit counts, energy, RMS, amplitude, duration, rise time), because streaming raw MHz-rate data is rarely practical. Wave attenuation and sensor coupling vary strongly, so trend each sensor against its own baseline.

### Motor Current Signature Analysis (MCSA) and Electrical Methods

#### MCSA

The stator current of an induction motor is a rich signal because the motor acts as a transducer: mechanical and rotor faults modulate the air-gap flux and appear as sidebands around the supply frequency $f_s$ in the current spectrum. The method requires only a current transformer, often placed in the motor control cabinet, so it is non-intrusive and suitable for inaccessible machines.

With slip $s$, the classic **broken rotor bar** sidebands appear at:

$$f_{brb}=(1\pm 2s)\,f_s$$

and slip is estimated from rated and measured speed as:

$$s=\frac{n_s-n}{n_s},\qquad n_s=\frac{120\,f_s}{p}$$

where $n_s$ is the synchronous speed in rpm and $p$ the number of poles. **Eccentricity** and **bearing faults** produce sidebands related to the rotor speed and bearing defect frequencies. Their frequencies are fault-specific and vary across references, so use a published formulation matched to the machine type.

**Example**

```python
import numpy as np

def mcsa_features(i_a, fs, f_line=50.0, poles=4, rpm=1470.0, nfft=2**18):
    """Compute amplitude (dB relative to the supply line) of broken-rotor-bar sidebands."""
    n_sync = 120.0 * f_line / poles
    slip = (n_sync - rpm) / n_sync
    n = min(len(i_a), nfft)
    win = np.hanning(n)
    spec = np.abs(np.fft.rfft(i_a[:n] * win, nfft)) * 2.0 / win.sum()
    freqs = np.fft.rfftfreq(nfft, 1.0 / fs)

    def peak_near(f0, half_width=0.5):
        m = (freqs > f0 - half_width) & (freqs < f0 + half_width)
        return spec[m].max() if m.any() else 0.0

    line = peak_near(f_line)
    lower = peak_near((1 - 2 * slip) * f_line)
    upper = peak_near((1 + 2 * slip) * f_line)
    to_db = lambda a: 20 * np.log10(max(a, 1e-12) / max(line, 1e-12))
    return {"slip": slip, "lower_sideband_db": to_db(lower), "upper_sideband_db": to_db(upper)}
```

Sideband amplitude relative to the supply component is the usual health measure. Commonly cited screening guidelines classify sideband levels roughly in tens of dB below the line component as healthy and levels approaching about 40 to 45 dB below as indicating developing damage, but such bands depend on load, motor size, and source, so calibrate on your own fleet. Reliable detection requires the motor to operate at a sufficiently high and steady load, because at low load the sidebands merge with the line peak. Fine spectral resolution and long records are needed to separate sidebands that lie only about 1 to 2 Hz from the line frequency.

MCSA is also applied to detect load-related faults in driven equipment (pumps, compressors, conveyors), and on variable-frequency-drive-fed motors, where it needs adapted methods because the drive modifies the current spectrum.

#### Electrical Insulation and Winding Testing

| Test | What it assesses | Notes |
| --- | --- | --- |
| Insulation resistance (IR) and polarization index (PI) | Ground-wall insulation quality and moisture or contamination | Temperature-corrected trending; offline test |
| Surge comparison | Turn-to-turn insulation weakness | Offline |
| Partial discharge (PD) | Local insulation breakdown activity | Offline or online; sensitive to electromagnetic noise |
| Winding resistance and impedance | Connection and winding balance | Detects loose connections and shorted turns |
| Dissolved gas analysis (DGA) of transformer oil | Thermal and electrical faults in transformers | Gas ratios (for example, in IEEE C57.104 and IEC 60599) guide fault classification |
| Power quality monitoring | Voltage imbalance, harmonics, sags | Imbalance and harmonics accelerate thermal aging of motors |

### Thermography and Temperature Monitoring

**Infrared thermography** images surface temperature distribution without contact. Principal industrial applications are electrical distribution (loose or corroded connections, overloaded phases, unbalanced loads), motors and bearings, furnaces and refractory linings, steam systems, and building envelopes.

Quantitative thermography depends on **emissivity** $\varepsilon$, reflected apparent temperature, atmospheric transmission, and distance. The measured radiance from a surface contains emitted radiation plus reflected background radiation:

$$W_{total}=\varepsilon\,\tau\,W_{obj}+(1-\varepsilon)\,\tau\,W_{refl}+(1-\tau)\,W_{atm}$$

where $\tau$ is atmospheric transmittance. Shiny metal surfaces have low emissivity and give misleadingly low readings, so use high-emissivity tape or paint, or a validated emissivity setting.

Practical rules:

- Inspect electrical equipment **under load** (commonly at least about 40% of rated current, and ideally higher), since heating scales roughly with current squared ($P=I^2R$).
- Use **temperature rise above ambient** or **differences between similar components** (phase-to-phase comparison), not absolute temperature alone. Severity categories in standards such as NETA MTS or in insurer guidelines are expressed as temperature differences, and you should use the criteria your organization has adopted.
- Account for convection and wind, solar loading outdoors, and reflections from nearby hot objects.

**Contact temperature sensors** (thermocouples, RTDs, thermistors, and embedded winding temperature detectors) provide continuous bearing and winding temperature. Temperature rises late in many mechanical failures, so it is a good protective trip variable and a weak early-warning variable on its own. Thermal models (for example, the first-order response $T(t)=T_\infty+(T_0-T_\infty)e^{-t/\tau_{th}}$) help distinguish load-driven heating from true degradation.

**Example**

```python
import numpy as np

def thermal_residual(temp, load, ambient, fit_mask):
    """Fit temp - ambient ~ a*load^2 + b on a healthy period and return residuals for all samples."""
    X = np.column_stack([load[fit_mask] ** 2, np.ones(fit_mask.sum())])
    y = (temp - ambient)[fit_mask]
    coef, *_ = np.linalg.lstsq(X, y, rcond=None)
    predicted = np.column_stack([load ** 2, np.ones(len(load))]) @ coef + ambient
    return temp - predicted        # positive residual: hotter than the load explains
```

A residual-based indicator separates "hotter because the machine is working harder" from "hotter because friction or cooling has changed". The same pattern, modeling expected behavior as a function of context and monitoring the residual, applies to nearly every condition signal.

### Oil and Lubricant Analysis

Lubricant analysis monitors three things: the **lubricant itself**, **contamination**, and **wear debris** from the machine.

| Category | Parameters | Interpretation |
| --- | --- | --- |
| Lubricant condition | Viscosity, acid number (AN) and base number (BN), oxidation, additive depletion, flash point | Chemical degradation, wrong oil, overheating |
| Contamination | Water (Karl Fischer, crackle test), particle count (ISO 4406 cleanliness code), fuel dilution, glycol, dust ingress | Seal and breather issues, cooling leaks, filtration problems |
| Wear debris | Elemental spectroscopy (ICP or RDE for Fe, Cu, Pb, Sn, Al, Cr), ferrography, particle shape and size | Which component is wearing and how severely |

Techniques include laboratory sampling and analysis, online oil sensors (particle counters, moisture, dielectric, viscosity sensors), magnetic chip detectors, and inline debris sensors that count ferrous and non-ferrous particles by size. Large wear particles (tens of micrometers and above) typically signal advanced surface damage, while a rising concentration of fine particles can indicate normal or accelerated wear. Reading of results depends on machine type and oil.

Sampling practice is critical:

- Take samples from a **consistent location** while the machine is warm and the oil is circulating.
- Use clean sampling hardware and containers to avoid contamination.
- Record machine hours, oil hours, top-ups, and operating conditions with every sample.
- **Trend** results and use machine-specific alarm limits derived from baselines, because generic limits miss machine-to-machine differences.

For equipment where contamination drives wear (hydraulics, servo valves), the target cleanliness code (ISO 4406) is set from component sensitivity and used as an operational control.

**Example**

```python
import numpy as np

def trend_alarm(values, k=3.0, window=8):
    """Flag a latest reading that exceeds the rolling median + k * robust spread of prior readings."""
    values = np.asarray(values, dtype=float)
    if len(values) <= window:
        return False
    hist = values[-window - 1:-1]
    med = np.median(hist)
    mad = np.median(np.abs(hist - med)) * 1.4826 + 1e-9    # robust standard deviation estimate
    return bool(values[-1] > med + k * mad)

iron_ppm = [12, 13, 11, 12, 14, 13, 12, 13, 24]
print(trend_alarm(iron_ppm))   # True: a step change relative to the machine's own history
```

### Process-Variable and Performance Monitoring

Many faults reveal themselves as a deviation between **expected and actual process performance** without any dedicated condition sensor, using data already available from the control system.

| Asset | Variables | Degradation indicated |
| --- | --- | --- |
| Centrifugal pump | Head, flow, motor power, suction and discharge pressure | Impeller wear, cavitation, internal recirculation, blockage |
| Compressor | Pressure ratio, efficiency, power, discharge temperature | Fouling, valve leakage, seal wear |
| Heat exchanger | Duty, approach temperature, pressure drop | Fouling and scaling |
| Fan and blower | Flow, pressure, power | Blade erosion, filter blockage |
| Valve | Stroke versus signal, hysteresis, response time | Stiction, packing wear, actuator problems |

A pump's measured efficiency compared with its factory curve is an example of a **model-based residual**: efficiency is computed from measured hydraulic and electrical power,

$$\eta=\frac{\rho\,g\,Q\,H}{P_{shaft}}$$

where $Q$ is volumetric flow, $H$ head, $\rho$ fluid density, and $P_{shaft}$ shaft power. A sustained drop of $\eta$ at the same operating point flags wear or recirculation.

### Non-Destructive Testing (NDT) Methods

Periodic NDT inspections complement continuous monitoring, especially for static equipment (pipes, vessels, structures) and for failure modes such as corrosion and cracking.

| Method | Principle | Typical use |
| --- | --- | --- |
| Ultrasonic thickness gauging (UT) | Pulse-echo time of flight | Wall thinning from corrosion or erosion |
| Phased-array and time-of-flight diffraction UT | Beam steering and diffraction | Weld and crack inspection |
| Eddy-current testing | Impedance change from conductive material defects | Heat-exchanger tubes, surface cracks |
| Magnetic particle and dye penetrant | Flux leakage and capillary action | Surface cracks |
| Radiography | Attenuation of X-ray or gamma radiation | Weld and casting internal defects |
| Guided-wave ultrasound | Long-range wave propagation along pipes | Screening long pipe runs for corrosion |
| Structural health monitoring (SHM) | Permanently installed strain, acoustic, fiber-optic, or piezoelectric sensors | Bridges, aircraft structures, wind-turbine blades |

Thickness-loss trending turns a periodic NDT measurement into a prognostic: with measured thickness $t_i$ at times $\tau_i$, the corrosion rate is the slope of the best-fit line, and remaining life is approximately $(t_{now}-t_{min})/\dot{c}$ where $t_{min}$ is the retirement thickness and $\dot{c}$ the corrosion rate (assuming a constant rate, which should be verified).

### Sensor Selection and Data Acquisition

#### Selecting Technique and Sensor Together

```mermaid
flowchart TD
    A["Failure mode and its physical manifestation"] --> B{"Rotating mechanical fault?"}
    B -->|"Yes"| C{"Shaft speed and machine type"}
    C -->|"Fast, rolling bearings"| D["Accelerometer with envelope analysis"]
    C -->|"Slow, below about 60 rpm"| E["Acoustic emission, ultrasound, or low-noise accelerometer"]
    C -->|"Fluid-film bearings"| F["Proximity probes for shaft vibration and orbits"]
    B -->|"No"| G{"Electrical fault?"}
    G -->|"Yes"| H["MCSA, partial discharge, insulation testing, thermography"]
    G -->|"No"| I{"Lubricated wear or contamination?"}
    I -->|"Yes"| J["Oil analysis and debris sensors"]
    I -->|"No"| K{"Performance or process degradation?"}
    K -->|"Yes"| L["Process variables with model-based residuals"]
    K -->|"No"| M["NDT, visual inspection, or strain and structural monitoring"]
```

#### Acquisition Checklist

| Item | Guidance |
| --- | --- |
| **Sampling rate** | At least 2.56 times the highest analysis frequency for analyzers with anti-alias filters, or higher for envelope and AE work |
| **Anti-aliasing** | Analog low-pass filter before sampling, or an oversampled converter with digital decimation |
| **Resolution and dynamic range** | A sufficient number of bits for both low-level fault components and high-level structural content; check sensor noise floor |
| **Record length** | Long enough for the required resolution and enough shaft revolutions or repeated impacts |
| **Time synchronization** | Synchronize multi-channel and multi-node data (for example with PTP) for phase and cross-channel analysis |
| **Trigger strategy** | Trigger acquisitions on a steady operating state (speed and load window) to make data comparable |
| **Context data** | Record speed, load, temperature, product or recipe, and maintenance events with every acquisition |
| **Sensor health checks** | Check bias voltage, cable and connector integrity, and saturation, so a failed sensor is not mistaken for a healthy machine |
| **Data volume** | Choose raw-waveform retention policy and edge feature extraction to fit storage and bandwidth |

**Example: sensor health check and quality gate**

```python
import numpy as np

def quality_gate(x, fs, full_scale, bias=None, bias_range=(8.0, 14.0)):
    """Return (ok, reasons) for a vibration record before it is used for analysis."""
    reasons = []
    if np.ptp(x) < 1e-6 * full_scale:
        reasons.append("flat-line: sensor or cable failure")
    if np.mean(np.abs(x) > 0.98 * full_scale) > 0.001:
        reasons.append("clipping: range exceeded")
    if np.any(~np.isfinite(x)):
        reasons.append("non-finite samples")
    if bias is not None and not (bias_range[0] <= bias <= bias_range[1]):
        reasons.append("accelerometer bias voltage out of range")
    if abs(np.mean(x)) > 0.2 * np.std(x) and abs(np.mean(x)) > 0.02 * full_scale:
        reasons.append("large DC offset or drift")
    return (len(reasons) == 0), reasons
```

Only records that pass such a gate should enter trending, training data, or alarm logic.

### Feature Extraction and Health Indicators

Raw waveforms are reduced to **features** and then, optionally, combined into a **health indicator (HI)** that tracks degradation.

**Desirable properties of a health indicator**

- **Monotonicity**: tends to move in one direction with degradation.
- **Trendability**: consistent shape across units.
- **Prognosability**: little spread of the failure-time value across units.
- **Robustness**: insensitive to noise and operating-condition changes.
- **Early sensitivity**: responds soon after the fault initiates.

A simple monotonicity measure over $N$ samples of a smoothed indicator $x_k$ is:

$$\text{Mon}=\frac{1}{N-1}\left|\sum_{k=1}^{N-1}\operatorname{sign}(x_{k+1}-x_k)\right|$$

with values near 1 for steadily increasing or decreasing indicators.

| Feature family | Examples | Applicable to |
| --- | --- | --- |
| Time domain | RMS, kurtosis, crest factor, peak-to-peak, zero-crossing rate | Vibration, AE, current |
| Frequency domain | Band energies, harmonic amplitudes, sideband ratios, spectral centroid, defect-frequency amplitudes | Vibration, current, AE |
| Envelope domain | Amplitude at BPFO, BPFI, BSF, FTF and harmonics | Bearing vibration |
| Time-frequency | Wavelet packet energies, spectrogram statistics | Non-stationary signals |
| Order domain | Order amplitudes, order-band energy | Variable-speed machines |
| Model residuals | Physics-model residual, autoencoder reconstruction error, Mahalanobis distance | Any multivariate signal |
| Learned features | CNN or autoencoder embeddings | Raw or spectrogram inputs, with sufficient data |

**Example: normalizing features by operating condition**

```python
import numpy as np

def condition_normalized_zscore(feature, speed, load, healthy_mask):
    """Remove the dependence of a feature on operating state, then standardize against healthy data."""
    X = np.column_stack([np.ones_like(speed), speed, load, speed * load, speed ** 2, load ** 2])
    coef, *_ = np.linalg.lstsq(X[healthy_mask], feature[healthy_mask], rcond=None)
    resid = feature - X @ coef
    sigma = resid[healthy_mask].std() + 1e-12
    return resid / sigma     # roughly "standard deviations above expected for this operating state"
```

### Baselines, Thresholds, and Alarm Logic

Alarm limits come from four sources, in increasing order of asset specificity:

1. **Standards** (for example, ISO 20816 zones for broadband vibration severity).
2. **Manufacturer limits**.
3. **Fleet statistics** for similar machines in similar duty.
4. **Asset-specific baseline**: measured when the machine is known to be healthy, with limits as multiples of the baseline spread.

A statistically grounded alarm uses the baseline mean $\mu_0$ and standard deviation $\sigma_0$ of a feature:

$$z=\frac{x-\mu_0}{\sigma_0},\qquad \text{warning if } z>z_w,\quad \text{alarm if } z>z_a$$

Sequential detectors catch small persistent shifts earlier than fixed limits. The exponentially weighted moving average (EWMA) and the cumulative sum (CUSUM) are standard:

$$\text{EWMA}_k=\lambda\,x_k+(1-\lambda)\,\text{EWMA}_{k-1},\qquad S_k=\max\left(0,\ S_{k-1}+(x_k-\mu_0)-\kappa\right)$$

with an alarm when $S_k$ exceeds a decision interval $h$.

**Example**

```python
import numpy as np

def cusum(x, mu0, sigma0, k=0.5, h=5.0):
    """One-sided CUSUM in units of baseline sigma. Returns the statistic and first alarm index (or None)."""
    s = 0.0
    stat = np.zeros(len(x))
    first = None
    for i, xi in enumerate(x):
        s = max(0.0, s + (xi - mu0) / sigma0 - k)
        stat[i] = s
        if first is None and s > h:
            first = i
    return stat, first
```

**Alarm design practices**

- Use **multi-level alarms** (alert, warning, danger) tied to defined responses.
- Require **persistence** (several consecutive exceedances) and apply hysteresis, to avoid alarm flapping.
- **Inhibit or re-baseline** alarms for known transient states such as start-up, load steps, and recipe changes.
- Review alarm statistics (false-alarm rate, time to acknowledge) and tune regularly.

### Anomaly Detection and Data-Driven Diagnostics

When failure examples are scarce, **anomaly detection** learns what normal looks like and flags departures.

| Method | Idea | Notes |
| --- | --- | --- |
| Multivariate statistics (Mahalanobis distance, PCA with $T^2$ and SPE/Q statistics) | Distance from the healthy distribution | Fast, interpretable, assumes roughly linear Gaussian structure |
| Isolation Forest, One-Class SVM, local outlier factor | Unsupervised outlier scoring | Needs careful feature engineering and contamination assumptions |
| Autoencoders (dense, convolutional, LSTM) | Reconstruction error as anomaly score | Train on healthy data only; sensitive to operating-regime coverage |
| Gaussian mixture or regime-aware models | Separate models per operating state | Reduces regime-induced false alarms |
| Physics-informed residuals | Compare measurements with a first-principles model | Needs model knowledge, extrapolates well |

For **fault classification** (diagnosis), supervised models (random forests, gradient boosting, CNNs on spectrograms or raw waveforms) are trained on labeled fault data from seeded-fault tests, simulations, or historical failures. Public benchmark datasets such as the Case Western Reserve University bearing data, PRONOSTIA/FEMTO bearing run-to-failure data, and the NASA IMS bearing data are widely used for method development. Results on these datasets often overstate real-world performance because of limited fault diversity, lab conditions, and data leakage between training and test splits that share a bearing or a recording session. Validate on separate machines and time periods.

**Example: Mahalanobis anomaly score on healthy-baseline features**

```python
import numpy as np

class MahalanobisDetector:
    def fit(self, X_healthy):
        self.mu = X_healthy.mean(axis=0)
        cov = np.cov(X_healthy, rowvar=False) + 1e-6 * np.eye(X_healthy.shape[1])
        self.P = np.linalg.inv(cov)
        d2 = self.score(X_healthy)
        self.threshold = np.quantile(d2, 0.995)      # false-alarm control on healthy data
        return self

    def score(self, X):
        D = X - self.mu
        return np.einsum("ij,jk,ik->i", D, self.P, D)

    def is_anomaly(self, X):
        return self.score(X) > self.threshold
```

### Diagnosis and Fault Isolation

Detection says "something changed". **Diagnosis** identifies which fault and where. Typical approaches:

- **Rule-based or expert systems** that map spectral and trend patterns to faults (the vibration signature table above is a simplified example).
- **Fault-signature matching** using computed defect frequencies (bearing, gear mesh, rotor bar, belt).
- **Classification models** trained on labeled data.
- **Model-based fault isolation** comparing multiple residuals, where each fault excites a distinct residual pattern.
- **Data fusion** across sensors and techniques: for example, rising bearing envelope energy plus a metal-particle step in the oil plus a mild temperature rise gives much stronger evidence of bearing damage than any single indicator.

Severity grading (incipient, moderate, severe) links the diagnosis to action urgency and feeds prognostics.

### Edge, Wireless, and Industrial Integration

CM data rates differ by orders of magnitude between techniques.

| Signal | Typical raw rate | Practical strategy |
| --- | --- | --- |
| Temperature, pressure, process variables | Below 1 Hz to a few Hz | Stream directly |
| Vibration (waveform) | Several kHz to tens of kHz per channel | Periodic waveform capture plus continuous features |
| Motor current | A few kHz | Periodic capture plus spectral features |
| Acoustic emission | Hundreds of kHz to MHz | Edge feature extraction (hits, energy), selective waveform capture |
| Thermal images | Frames at low rate | Periodic capture, region-of-interest temperatures |

**Architecture pattern**

- **Edge**: acquire, quality-gate, compute features and anomaly scores, store short waveform buffers, and send summaries plus event-triggered raw data.
- **Plant or cloud**: store history in a time-series platform, run fleet analytics, train models, and manage thresholds.
- **Integration**: OPC UA for information-modeled access to controllers and monitoring systems, MQTT for lightweight telemetry, and CMMS/EAM interfaces to create work orders from alarms.

**Example: event-triggered acquisition and feature message**

```python
import json
import time
import numpy as np

def feature_message(asset_id, x, fs, speed_rpm, load_pct, version="fe-1.3"):
    rms = float(np.sqrt(np.mean(x ** 2)))
    kurt = float(np.mean((x - x.mean()) ** 4) / (np.var(x) ** 2 + 1e-12))
    crest = float(np.max(np.abs(x)) / (rms + 1e-12))
    return json.dumps({
        "asset": asset_id,
        "ts": time.time(),
        "fs": fs,
        "speed_rpm": speed_rpm,
        "load_pct": load_pct,
        "rms": rms,
        "kurtosis": kurt,
        "crest": crest,
        "feature_version": version,
    })

def should_capture_waveform(kurt, rms, rms_baseline, kurt_limit=5.0, rms_ratio=1.5):
    """Upload the raw waveform only when something looks unusual, saving bandwidth."""
    return kurt > kurt_limit or rms > rms_ratio * rms_baseline
```

Always version the feature-extraction code and attach asset identity, units, and operating context to every message so that results remain interpretable and reproducible.

### Standards and Competence

| Standard (confirm current edition) | Topic |
| --- | --- |
| ISO 17359 | General guidelines for condition monitoring and diagnostics of machines |
| ISO 13373 series | Vibration condition monitoring (procedures, data processing, diagnostics) |
| ISO 20816 series | Mechanical vibration: measurement and evaluation of machine vibration (successor to ISO 10816 and ISO 7919) |
| ISO 13379 series | Data interpretation and diagnostics techniques |
| ISO 13381 series | Prognostics |
| ISO 13374 series | Data processing, communication, and presentation architecture (OSA-CBM aligned) |
| ISO 18436 series | Requirements for training and certification of condition monitoring personnel (vibration categories I to IV, plus other techniques) |
| ISO 55000 series | Asset management systems |
| ISO 4406 | Hydraulic fluid cleanliness coding |
| IEC 62443 | Industrial automation and control system security |

### Selecting and Combining Techniques

| Failure mode | Primary technique | Complementary techniques |
| --- | --- | --- |
| Rolling bearing wear | Vibration (envelope), ultrasound or AE | Oil debris, temperature |
| Gearbox tooth damage | Vibration with TSA and sidebands | Oil debris and ferrography, AE |
| Imbalance, misalignment, looseness | Vibration spectrum and phase | Thermography on couplings, current analysis |
| Broken rotor bars | MCSA | Vibration sidebands, thermography |
| Stator insulation degradation | Insulation resistance, PD | Winding temperature, power quality |
| Pump cavitation or wear | Vibration (high-frequency), process residuals | Acoustic, motor current |
| Lubricant degradation | Oil analysis | Temperature trend |
| Electrical connection fault | Thermography | Ultrasound for arcing, contact resistance |
| Leaks (air, steam, vacuum) | Ultrasound | Pressure and flow residuals |
| Corrosion and erosion | UT thickness, guided waves | Process-variable trend, corrosion probes |
| Structural fatigue cracking | SHM strain and AE | Periodic NDT |
| Heat-exchanger fouling | Process-variable residuals | Thermography |

### Worked Workflow: Bearing Health Monitoring on a Motor-Driven Pump

**Example**

```python
import numpy as np

# Setup: accelerometer on the motor drive-end bearing, fs = 20 kHz, 2-second records,
# collected hourly during steady load. Reuses bearing_frequencies, envelope_spectrum,
# quality_gate, and cusum from the earlier examples.

fs = 20000.0
freqs_def = bearing_frequencies(rpm=1780, n_b=9, d=7.94, D=39.04)

def envelope_features(x, fs, freqs_def, band=(2000.0, 6000.0), half_width=2.0):
    f, s = envelope_spectrum(x, fs, band=band)
    feats = {}
    for name in ("BPFO", "BPFI", "BSF"):
        f0 = freqs_def[name]
        # amplitude near the fundamental and second harmonic
        a = 0.0
        for h in (1, 2):
            m = (f > h * f0 - half_width) & (f < h * f0 + half_width)
            if m.any():
                a += s[m].max()
        feats[name] = a
    return feats

def health_pipeline(records, healthy_count=48):
    """records: list of (x, speed_rpm, load_pct) hourly acquisitions."""
    series, rejected = [], 0
    for x, rpm, load in records:
        ok, why = quality_gate(x, fs, full_scale=10.0)
        if not ok:
            rejected += 1
            continue
        f = envelope_features(x, fs, freqs_def)
        series.append(max(f.values()))                  # simple composite indicator
    series = np.array(series)
    mu0 = series[:healthy_count].mean()                 # baseline from the first healthy days
    sd0 = series[:healthy_count].std() + 1e-12
    stat, first_alarm = cusum(series, mu0, sd0, k=0.5, h=6.0)
    return {"n_records": len(series), "rejected": rejected, "first_alarm_index": first_alarm}
```

**Procedure**

1. Compute defect frequencies from bearing geometry and measured speed.
2. Acquire records only at steady speed and load, and run the quality gate.
3. Extract envelope amplitudes at BPFO, BPFI, BSF and their harmonics.
4. Build the baseline from healthy early records, then run CUSUM or EWMA on the indicator.
5. On alarm, confirm with a second technique (an oil sample or ultrasound reading), grade severity, and estimate remaining time from the trend.
6. Feed the technician's finding (what was actually found at inspection) back into the database.

**Output** (illustrative synthetic values only, not a benchmark result)

```text
n_records: 712   rejected: 9   first_alarm_index: 598
Defect frequency at first alarm: BPFO and its 2nd harmonic rising in the envelope spectrum
Action: confirm with oil debris reading, plan replacement within the next planned stop
```

### Common Pitfalls and Best Practices

**Pitfalls**

- Selecting techniques by instrument availability instead of by failure mode and its physical manifestation.
- Ignoring operating context, so load and speed changes trigger false alarms or mask real faults.
- Using overall RMS alone for early bearing diagnosis, which is insensitive until damage is advanced.
- Under-sampling or missing anti-aliasing, which folds high-frequency content into the analysis band and creates phantom components.
- Poor or inconsistent sensor mounting and placement, which changes the transmission path and ruins trending.
- Treating a flat-lined, clipped, or drifting sensor as a healthy machine.
- Applying generic alarm limits without asset-specific baselines.
- Using MCSA at low or highly variable load, where sidebands merge with the supply line.
- Comparing thermal images without correcting emissivity, reflections, and load.
- Oil samples drawn inconsistently (location, temperature, contamination from sampling), which makes trends meaningless.
- Training diagnostic models on benchmark data with leakage and expecting the same accuracy in the plant.
- Collecting data without capturing maintenance events and findings, so models cannot be validated.
- Alarm fatigue from untuned thresholds that teaches staff to ignore alerts.
- Neglecting cybersecurity and time synchronization of connected monitoring systems.

**Best practices**

- Start from FMEA/FMECA, and for each important failure mode choose the sensing technique, interval, and alarm response before buying hardware.
- Set the monitoring interval relative to the P-F interval and the repair lead time.
- Combine at least two complementary techniques for critical assets, and confirm diagnoses before intrusive action.
- Record operating context with every measurement and normalize features by operating state.
- Establish asset-specific baselines after commissioning and after any overhaul or sensor replacement.
- Apply data quality gates before analysis, and monitor sensor health as a first-class signal.
- Prefer features tied to physics (defect frequencies, sidebands) for explainability, and use data-driven models to extend them.
- Trend, do not just threshold, and use persistence and hysteresis to control false alarms.
- Close the loop by feeding inspection findings back to refine limits, features, and models.
- Use certified analysts and documented procedures consistent with ISO 18436 and ISO 17359.

Behavior and effectiveness of each technique vary with machine design, failure mechanism, operating conditions, sensor installation, and data quality, so validate each indicator and threshold on your own assets before relying on it.

**Conclusion**

Condition monitoring techniques turn the physical symptoms of degradation (vibration, acoustic energy, electrical signatures, heat, lubricant condition, performance drift, and material loss) into measurable indicators. Effective practice matches each technique to the failure mode it senses, acquires clean and well-contextualized signals, extracts physically meaningful features and health indicators, and applies asset-specific baselines with robust alarm logic. Combining complementary techniques raises diagnostic confidence, and integrating the results with edge computing, industrial data platforms, and maintenance workflows allows the information to be acted on within the P-F interval. A disciplined feedback loop from technician findings back to thresholds and models is what keeps a condition monitoring programme accurate over the life of the equipment.

**Related Topics**

- Vibration Analysis: Spectral, Envelope, Order, and Time-Synchronous Methods in depth
- Bearing and Gearbox Diagnostics (kurtogram, cepstrum, cyclostationary analysis)
- Motor Current Signature Analysis and Electrical Fault Diagnosis for Drives
- Acoustic Emission and Ultrasound Condition Monitoring
- Infrared Thermography Standards and Electrical Inspection Practice
- Oil Analysis, Wear Debris Analysis, and Online Lubricant Sensors
- Health Indicator Construction and Degradation Modeling
- Anomaly Detection for Machine Health (PCA, autoencoders, regime-aware models)
- Remaining Useful Life Estimation and Prognostics
- Sensor Fusion and Multi-Sensor Diagnostics
- Wireless Sensor Networks and Edge Analytics for Condition Monitoring
- OPC UA, MQTT, and OSA-CBM Integration with CMMS/EAM
- Structural Health Monitoring and NDT Data Integration
- Uncertainty Quantification for Diagnostics and Maintenance Decisions