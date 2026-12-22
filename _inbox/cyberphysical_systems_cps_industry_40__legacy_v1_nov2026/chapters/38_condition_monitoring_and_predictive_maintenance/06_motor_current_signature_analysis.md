## Motor Current Signature Analysis


### Introduction

Motor Current Signature Analysis (MCSA) diagnoses the condition of an electric motor, and of the machinery it drives, from the spectral content of the electrical current drawn by the motor. The motor acts as a transducer. Mechanical and electrical faults change the magnetic field in the air gap, and these changes appear as small spectral components in the stator current at predictable frequencies.

MCSA is non-intrusive and can be performed at the motor control center (MCC), the drive cabinet, or any point in the supply cable. It needs no sensor on the machine and no access to a hazardous or inaccessible location. In Cyber-Physical Systems (CPS) and Industry 4.0 deployments, current is usually already measured by protection relays, smart motor starters, variable frequency drives (VFDs), and energy meters. This makes MCSA an attractive source of condition data from existing infrastructure.

**Key Points**

- Fault signatures appear as sidebands around the supply frequency $f$, or as components at frequencies derived from slip, rotor speed, slot counts, and defect frequencies.
- Sideband amplitudes are typically 40 to 100 dB below the fundamental, so the measurement needs high dynamic range, adequate frequency resolution, and a low-leakage window.
- Slip must be known or estimated accurately, because many fault frequencies depend on it.
- Load level, supply quality, and load-torque oscillations influence the spectrum and can cause false positives and false negatives.
- MCSA complements vibration analysis. It is strongest for rotor and electrical faults and whole-drivetrain observability, and generally weaker than vibration for early mechanical bearing defects.

---

### Physical Principles

#### Induction Motor Fundamentals

For a motor supplied at line frequency $f$ with $p$ pole pairs, the synchronous speed and slip are:

$$n_s=\frac{60f}{p}\ \text{[r/min]},\qquad s=\frac{n_s-n}{n_s}$$

The mechanical rotor frequency follows from the slip:

$$f_r=\frac{f(1-s)}{p}$$

Currents in the rotor bars flow at the slip frequency $sf$. The rotating field from the rotor currents, seen from the stator, rotates synchronously with the stator field in a healthy machine, so no extra frequency components appear in the stator current.

**Example**: A 4-pole motor ($p=2$) on a $50\,\text{Hz}$ supply has $n_s=1500\,\text{r/min}$. At a slip of $s=0.02$ the speed is $1470\,\text{r/min}$, the rotor frequency is $f_r=24.5\,\text{Hz}$, and the rotor-current frequency is $sf=1\,\text{Hz}$.

#### Why Faults Create Spectral Components

Faults disturb the symmetry of the machine. For a rotor with a broken bar, the asymmetric rotor current produces a backward-rotating component of the rotor magnetic field, at slip frequency relative to the rotor. In the stator frame this backward field rotates at $(1-s)f-sf=(1-2s)f$, which induces a current in the stator windings at $(1-2s)f$. The interaction between this field and the main field produces a torque pulsation at $2sf$, which modulates the speed. The speed ripple then creates a second sideband at $(1+2s)f$.

Eccentric rotors vary the air-gap length periodically. This modulates the permeance (magnetic conductance) of the gap and introduces components related to rotor speed. Bearing defects, misalignment, and load oscillations produce mechanical vibration or torque variation, which changes the gap or the torque and again modulates the current. Stator winding faults alter the stator MMF harmonics and the negative-sequence current.

In general, a periodic fault with characteristic frequency $f_x$ yields components at $|f\pm kf_x|$, where $k$ is a positive integer.

---

### Instrumentation and Data Acquisition

#### Sensors

| Sensor | Characteristics | Notes |
| --- | --- | --- |
| Current transformer (CT) | Low cost, galvanic isolation, bandwidth from tens of Hz to several kHz | Common in MCCs. Never open-circuit a live CT secondary because of the hazard |
| Split-core clamp-on CT or Hall sensor | Non-invasive installation | Check phase error and low-level linearity |
| Rogowski coil | Wide bandwidth, no saturation, requires integrator | Good for retrofit |
| Voltage transducer / potential transformer | Needed for power and impedance analysis | Provides reference for supply quality |
| VFD internal current sensors | Already installed, bandwidth and sample rate may be limited | Access depends on drive and fieldbus |

Measure all three phases simultaneously. Voltage measurement is recommended where possible, since it allows power-based analysis and helps separate supply effects from motor effects.

#### Acquisition Parameters

- **Sampling rate**: To observe sidebands, eccentricity components, and bearing-related components below about 1 to 2 kHz, a rate of 5 to 10 kS/s is typical. Higher rates are used for slot-harmonic and switching-related analysis.
- **Resolution and dynamic range**: Sideband amplitudes can be 60 dB or more below the fundamental, so use a converter with at least 16 bits (24-bit delta-sigma devices are common) and ensure that the sensor chain linearity and noise floor support at least 80 to 100 dB of usable dynamic range.
- **Anti-aliasing**: Use a hardware filter or an oversampling converter with digital decimation.
- **Record length**: Frequency resolution is $\Delta f=1/T$. Because the rotor-bar sidebands lie at $\pm2sf$ from the fundamental, the record must be long enough to separate them from the fundamental's leakage:

$$T\gtrsim\frac{N_{bins}}{2sf}$$

A rule of thumb is $N_{bins}\approx10$ or more with a low-sidelobe window. [Inference: this is an engineering guideline, not a standard requirement.]

**Example**: At $50\,\text{Hz}$ and $s=0.5\%$, the sideband offset is $2sf=0.5\,\text{Hz}$, so $T\ge20\,\text{s}$. At $s=2\%$ the offset is $2\,\text{Hz}$ and $T\ge5\,\text{s}$.

- **Windowing**: A window with fast sidelobe decay (Hann) or very low sidelobes (Blackman-Harris, Kaiser) prevents the fundamental's leakage from masking the sidebands. Rectangular windows are unsuitable unless the record contains an integer number of supply cycles and the line frequency is stable.
- **Stationarity**: Acquire during steady speed and load. Line-frequency drift of even 0.1 Hz smears sidebands and shifts them relative to the fundamental, so measure the actual line frequency from the record.
- **Data volume**: Three channels at $10\,\text{kS/s}$ and 4 bytes per sample is $120\,\text{kB/s}$ or about $10.4\,\text{GB/day}$ per motor when streamed continuously. Practical systems capture triggered or periodic bursts and transmit features.

#### Installation Safety

Current measurement in MCCs involves energized equipment. Follow site electrical-safety procedures, including arc-flash risk assessment and PPE. Use split-core or Rogowski sensors where opening the circuit is not allowed, and keep CT secondaries shorted or loaded.

---

### Fault Signatures in the Stator Current

Notation: $f$ is the supply frequency, $s$ the slip, $p$ the number of pole pairs, $R$ the number of rotor slots (bars), $f_r$ the rotor frequency, and $k,n,m$ positive integers.

| Fault | Frequency components | Remarks |
| --- | --- | --- |
| Broken rotor bars, cracked end ring | $(1\pm2ks)f$ | Lower sideband is the main indicator. Amplitude grows with the number of broken bars and with load |
| Static eccentricity | $f\left[(kR)\frac{1-s}{p}\pm n_w\right]$ | High-frequency (slot-harmonic) region. $n_w=1,3,\dots$ |
| Dynamic eccentricity | $f\left[(kR\pm n_d)\frac{1-s}{p}\pm n_w\right]$ with $n_d=1$ | High-frequency region |
| Mixed eccentricity, misalignment, unbalance | $\lvert f\pm kf_r\rvert$ | Low-frequency components around the fundamental |
| Stator inter-turn short circuit | $f\left\lvert\frac{n}{p}(1-s)\pm k\right\rvert$, with $k=1,3,5,\dots$ | Also raises negative-sequence current |
| Rolling bearing defect | $\lvert f\pm mf_d\rvert$ where $f_d$ is BPFO, BPFI, BSF, or FTF | Weak, needs high dynamic range |
| Load torque oscillation | $\lvert f\pm kf_{load}\rvert$ | Reciprocating loads, gear mesh, pump vane pass, belts |
| Gear mesh | $\lvert f\pm f_{gm}\rvert$ with shaft-speed sidebands | Gearbox condition |
| Principal slot harmonics | $f\left[\frac{kR}{p}(1-s)\pm n_w\right]$ | Used for speed and slip estimation |
| Supply unbalance | Increased negative-sequence current at $f$ | Not a motor fault, but raises sidebands and heating |
| Supply harmonics | Multiples of $f$ (5th, 7th, and so on) | Source quality, not necessarily the motor |

Bearing defect frequencies follow from the bearing geometry. For $n_b$ rolling elements, ball diameter $d$, pitch diameter $D$, contact angle $\theta$, and shaft frequency $f_r$ (inner race rotating, outer race fixed), the outer-race defect frequency is:

$$\text{BPFO}=\frac{n_b}{2}f_r\left(1-\frac{d}{D}\cos\theta\right)$$

The corresponding inner-race (BPFI), ball (BSF), and cage (FTF) frequencies follow from similar kinematic expressions. These assume pure rolling, and real values deviate slightly because of slip.

**Example** (calculated for a $50\,\text{Hz}$, 4-pole motor with slip $s=0.02$, $R=28$ rotor bars, and a bearing with $n_b=9$, $d/D=0.2034$, $\theta=0$):

- Rotor frequency $f_r=24.5\,\text{Hz}$.
- Broken-bar sidebands: $(1\pm2s)f=48$ and $52\,\text{Hz}$. Second-order: $(1\pm4s)f=46$ and $54\,\text{Hz}$.
- Mixed eccentricity: $f\pm f_r=25.5$ and $74.5\,\text{Hz}$.
- Static eccentricity ($n_d=0$, $k=1$, $n_w=1$): $636$ and $736\,\text{Hz}$.
- Dynamic eccentricity ($n_d=1$ with $+$ sign): $660.5$ and $760.5\,\text{Hz}$.
- Stator turn fault ($n=1,2$ and $k=1$): $1$, $25.5$, $74.5$, and $99\,\text{Hz}$.
- BPFO $\approx87.8\,\text{Hz}$, so bearing components appear at $|f\pm\text{BPFO}|\approx37.8$ and $137.8\,\text{Hz}$.

Note that the stator turn-fault component at $n=1$ coincides with the mixed-eccentricity components at $f\pm f_r$. Distinguishing fault types often requires additional evidence (sequence components, other frequency families, trend behavior, vibration).

#### Spectrum Signature Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img" aria-label="Schematic stator current spectrum showing the supply fundamental and rotor bar sidebands and eccentricity components for a 50 Hz motor">
<rect width="760" height="380" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Stator Current Spectrum Around the Supply Frequency (svg_diagram)</text>
<line x1="60" y1="300" x2="710" y2="300" stroke="#333333" stroke-width="2" />
<line x1="60" y1="300" x2="60" y2="60" stroke="#333333" stroke-width="2" />
<polyline points="60,292 100,296 140,291 180,295 225,290 270,296 320,292 359,294 411,293 460,296 520,291 580,295 650,292 710,296" fill="none" stroke="#9aa5b1" stroke-width="1.2" />
<line x1="385" y1="300" x2="385" y2="60" stroke="#111111" stroke-width="5" />
<line x1="372" y1="300" x2="372" y2="180" stroke="#c0392b" stroke-width="5" />
<line x1="398" y1="300" x2="398" y2="193" stroke="#d35400" stroke-width="5" />
<line x1="359" y1="300" x2="359" y2="220" stroke="#c0392b" stroke-width="4" />
<line x1="411" y1="300" x2="411" y2="233" stroke="#d35400" stroke-width="4" />
<line x1="225.75" y1="300" x2="225.75" y2="247" stroke="#1f4e99" stroke-width="4" />
<line x1="544.25" y1="300" x2="544.25" y2="247" stroke="#1f4e99" stroke-width="4" />
<text x="385" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">f = 50 Hz (0 dB)</text>
<text x="366" y="184" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">(1-2s)f, about -45 dB</text>
<text x="404" y="197" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="#d35400">(1+2s)f, about -50 dB</text>
<text x="353" y="224" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">(1-4s)f</text>
<text x="417" y="237" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="#d35400">(1+4s)f</text>
<text x="225.75" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f4e99">f - fr</text>
<text x="544.25" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f4e99">f + fr</text>
<line x1="60" y1="60" x2="55" y2="60" stroke="#333333" />
<line x1="60" y1="113.3" x2="55" y2="113.3" stroke="#333333" />
<line x1="60" y1="166.7" x2="55" y2="166.7" stroke="#333333" />
<line x1="60" y1="220" x2="55" y2="220" stroke="#333333" />
<line x1="60" y1="273.3" x2="55" y2="273.3" stroke="#333333" />
<text x="50" y="64" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">0</text>
<text x="50" y="117" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">-20</text>
<text x="50" y="171" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">-40</text>
<text x="50" y="224" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">-60</text>
<text x="50" y="277" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">-80</text>
<line x1="60" y1="300" x2="60" y2="306" stroke="#333333" />
<line x1="190" y1="300" x2="190" y2="306" stroke="#333333" />
<line x1="320" y1="300" x2="320" y2="306" stroke="#333333" />
<line x1="450" y1="300" x2="450" y2="306" stroke="#333333" />
<line x1="580" y1="300" x2="580" y2="306" stroke="#333333" />
<line x1="710" y1="300" x2="710" y2="306" stroke="#333333" />
<text x="60" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">0</text>
<text x="190" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">20</text>
<text x="320" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">40</text>
<text x="450" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">60</text>
<text x="580" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">80</text>
<text x="710" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">100</text>
<text x="385" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#333333">Frequency (Hz)</text>
<text x="18" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#333333" transform="rotate(-90 18 180)">Amplitude relative to fundamental (dB)</text>
</svg>

This is a schematic for a 4-pole motor with slip $s=0.02$, not measured data. Real spectra also contain supply harmonics and load-related components.

#### Rotor Bar Severity Guidance

A common severity indicator is the lower sideband level relative to the fundamental:

$$SI=20\log_{10}\!\left(\frac{I_{(1-2s)f}}{I_f}\right)\ \text{[dB]}$$

Practitioner guidance often groups the dB-below-fundamental level into condition bands:

| Lower sideband below fundamental | Typical interpretation |
| --- | --- |
| more than 60 dB | Excellent |
| 54 to 60 dB | Good |
| 48 to 54 dB | Moderate, possible high-resistance joints |
| 42 to 48 dB | Cracked or broken bar possible, trend and confirm |
| 36 to 42 dB | Broken bars likely |
| 30 to 36 dB | Multiple broken bars or end-ring problems likely |
| less than 30 dB | Severe damage likely |

[Unverified: these bands are practitioner guidance, not normative limits. The sideband level depends on load, motor size, pole number, rotor design, and measurement parameters. Use the table together with the motor's own baseline and trend, and confirm with other tests.]

#### Load Dependence

Sidebands scale with rotor current and slip. At light load the slip is small, the sidebands lie very close to the fundamental, and their amplitude is low, so rotor faults can go undetected. Measurements should be taken at a defined load (commonly at least about 50% of rated load or higher) and classified by load regime. Compare against baselines taken at similar load, or use normalizations that depend on load, and never mix load levels in one trend.

#### Confounding Effects

- **Load torque oscillations** at a frequency near $2sf$, such as from a reciprocating compressor, a gearbox with a damaged gear, or a pump with flow pulsation, create sidebands that mimic a rotor fault. Check whether the sideband spacing matches a known load frequency and whether it changes when speed changes.
- **Coincidence of fault families.** Different faults may produce components at similar frequencies (see the stator turn-fault and eccentricity overlap above).
- **Supply imperfections.** Voltage unbalance and harmonics create components that look like motor faults. Measure voltage and compare.
- **Speed changes during acquisition.** A drifting speed smears sidebands.
- **Magnetic saturation, rotor slot design, and winding configuration** shift the amplitude of certain harmonics and can produce components in a healthy motor. Baselines matter.

---

### Advanced Analysis Methods

#### Park's Vector Approach

The three phase currents are transformed to a two-axis representation:

$$i_d=\sqrt{\tfrac{2}{3}}\,i_a-\tfrac{1}{\sqrt{6}}\,i_b-\tfrac{1}{\sqrt{6}}\,i_c,\qquad i_q=\tfrac{1}{\sqrt{2}}\,i_b-\tfrac{1}{\sqrt{2}}\,i_c$$

For a healthy balanced motor the locus of $(i_d,i_q)$ is a circle, and the modulus $|i|=\sqrt{i_d^2+i_q^2}$ is constant. Faults distort the circle. A rotor fault produces a modulus component at $2sf$, and supply unbalance produces one at $2f$. The spectrum of the modulus is therefore a compact diagnostic. The extended Park's vector approach (EPVA) analyzes this modulus spectrum, and it combines the information of the lower and upper sidebands into a single component that is far from the fundamental, so it has better dynamic range at the cost of less separation of fault types.

#### Symmetrical Components

The sequence components of the fundamental current phasors follow from the Fortescue transformation, with $a=e^{j2\pi/3}$:

$$I_1=\tfrac{1}{3}\left(I_a+aI_b+a^2I_c\right),\qquad I_2=\tfrac{1}{3}\left(I_a+a^2I_b+aI_c\right)$$

The negative-sequence ratio $I_2/I_1$ rises with stator winding asymmetry and with supply voltage unbalance. Calculating the negative-sequence impedance $Z_2=V_2/I_2$ separates the two causes, because supply unbalance changes $V_2$ in proportion, while a winding fault lowers $Z_2$. Voltage measurement is therefore needed for reliable stator diagnostics.

Current unbalance is often reported as:

$$U_I=100\,\frac{\max_k|I_k-\bar{I}|}{\bar{I}}\ \ [\%]$$

#### Instantaneous Power Analysis

The instantaneous three-phase power is $p(t)=v_ai_a+v_bi_b+v_ci_c$. Rotor asymmetry produces a single component at $2sf$ in the power spectrum, and supply unbalance appears at $2f$. Power-based features also help separate load oscillations from motor faults, because they depend on both voltage and current.

#### Demodulation (Envelope and Phase)

Write the current as $i(t)=A(t)\cos\phi(t)$ and use the Hilbert transform to obtain the analytic signal, from which the amplitude envelope $A(t)$ and the instantaneous frequency follow. The spectrum of the envelope shows modulating frequencies directly, such as $f_r$, $2sf$, or load frequencies. It is a convenient way to visualize modulation, particularly when the carrier frequency is not constant, but it still requires a good signal-to-noise ratio.

#### Start-Up Transient Analysis

During start-up the slip decreases from 1 to its operating value, so the lower sideband frequency $(1-2s)f$ sweeps across the spectrum with a characteristic trajectory. Time-frequency methods (short-time Fourier transform, wavelet transform, Hilbert-Huang decomposition) can extract this evolution. Start-up analysis is valuable for motors that rarely run at steady load, but start-up currents are large, short, and highly nonstationary, so the analysis is more complex and results are less repeatable.

#### Speed and Slip Estimation

Because many fault frequencies depend on $s$, accurate slip is essential. Options:

- **Speed sensor or encoder**, when available.
- **Nameplate and load estimate.** From the rated speed, $s_{rated}=(n_s-n_{rated})/n_s$. In the normal operating region slip is approximately proportional to load: $s\approx s_{rated}\,\frac{P}{P_{rated}}$ [approximation, accuracy depends on motor and voltage].
- **Rotor slot harmonics (RSH).** With the principal slot harmonic at $f_{rsh}=f\left[\frac{R}{p}(1-s)+1\right]$, the slip is:

$$s=1-\frac{p}{R}\left(\frac{f_{rsh}}{f}-1\right)$$

**Example**: For $f=50\,\text{Hz}$, $p=2$, $R=28$, and an observed slot harmonic at $736\,\text{Hz}$, the slip is $s=1-\frac{2}{28}(14.72-1)=0.02$. This needs the rotor slot count $R$, which is available from design data or can be inferred by identifying stable peaks that scale with speed.

#### Machine Learning

Features such as sideband levels, harmonic distortion, sequence ratios, Park's modulus components, and statistics of the envelope can feed classifiers or anomaly detectors. Deep models (for example convolutional networks on spectrograms or raw current) are used in the literature. Public datasets that include motor current, such as the Paderborn University bearing dataset, are used for benchmarking. [Inference: models trained on laboratory-induced faults often transfer poorly to field machines because of differences in load, supply, and fault progression, so validate on site data and combine with physics-based features.]

---

### Variable Frequency Drives

On VFD-fed motors, the supply is a PWM voltage with variable fundamental frequency and the drive's control loop actively regulates current and torque. Consequences:

- The line frequency $f$ is not fixed, so frequency-domain analysis must track $f$ and express fault frequencies as functions of it (an order-like or resampled frequency axis).
- The closed-loop controller can attenuate current components that the fault would otherwise create, particularly the sidebands near the fundamental, so sensitivity can be reduced. Faults may appear instead in the drive's internal signals (current reference, torque estimate, voltage reference).
- PWM switching harmonics and the filter or cable dynamics add components at high frequency. Anti-aliasing and bandwidth selection become critical.
- Access to the drive's internal current measurement through the fieldbus is usually at a limited update rate, which restricts the observable bandwidth. High-resolution analysis often requires an external measurement.

Methods for VFD-fed machines remain an active research and product-development area, so verify the sensitivity of the chosen approach to the specific drive and control mode.

---

### Diagnosing the Driven Equipment

Because the motor current responds to load torque, MCSA can also diagnose the driven machine:

| Driven equipment | Typical current-signature indication |
| --- | --- |
| Pump | Vane-pass related components $\lvert f\pm Zf_r\rvert$ ($Z$ vanes), broadband changes with cavitation, shift in average current with blockage or dry running |
| Fan or blower | Blade-pass components, current drop or rise with airflow changes |
| Gearbox | Gear mesh and shaft-speed sidebands, increases with tooth damage |
| Belt or chain drive | Components at belt-related frequencies, torque ripple |
| Compressor (reciprocating) | Strong components at the stroke frequency and harmonics |
| Mechanical coupling | Components at shaft speed and harmonics |

Detection of these load-related signatures depends on the torque variation being visible at the electrical frequency, which is generally best when the load changes are large relative to the motor's inertia filtering.

---

### Standards and Guidance

ISO 20958:2013 gives guidelines for online techniques based on electrical signature analysis for condition monitoring and diagnostics of machines, and it applies to three-phase induction motors. It is edition 1 (August 2013) and was last reviewed and confirmed in 2023, so that version remains current. The document's clauses cover stator current analysis, current, voltage and power analysis, magnetic flux analysis, partial discharge analysis, rotor current analysis, and shaft voltage analysis, among others. [ISO 20958:2013 +2](https://scc-ccn.ca/standardsdb/standards/8153095)

Related standards and guidance that support an MCSA program (confirm editions before citing):

| Standard | Relevance |
| --- | --- |
| ISO 17359 | General guidelines for condition monitoring and diagnostics of machines |
| ISO 13373 series | Vibration condition monitoring (complementary diagnostics) |
| ISO 13374 series | Data processing, communication, and presentation for condition monitoring |
| ISO 13379-1, ISO 13381-1 | Data interpretation and diagnostics, prognostics |
| IEC 60034 series | Rotating electrical machines (ratings, performance, insulation systems) |
| IEEE 1415 | Guide for induction machinery maintenance testing and failure analysis |
| NEMA MG-1 | Motor performance, including voltage unbalance and derating |

[Unverified: edition years for the supporting standards should be checked against current catalogues.]

No universal standard defines numerical alarm limits for sideband amplitudes. Limits come from the motor's baseline, manufacturer guidance, and organizational practice.

---

### Python Implementation

The reference implementation calculates fault frequencies, synthesizes three-phase currents containing rotor-bar sidebands and a small phase imbalance, measures sideband levels with a low-sidelobe window, computes the Park's vector modulus spectrum, evaluates sequence components, and estimates slip from a slot harmonic. Results depend on library versions, the noise realization, and the simplifications of the synthetic model.

**Example**

```python
import numpy as np
from scipy import signal

# --------------------------- Fault frequency calculators ---------------------------
def rotor_frequency(f, p, s):
    return f * (1 - s) / p

def broken_bar_freqs(f, s, k_max=2):
    return sorted({(1 + sg * 2 * k * s) * f for k in range(1, k_max + 1) for sg in (-1, 1)})

def mixed_ecc_freqs(f, p, s, k_max=1):
    fr = rotor_frequency(f, p, s)
    return sorted({abs(f + sg * k * fr) for k in range(1, k_max + 1) for sg in (-1, 1)})

def ecc_hf_freqs(f, p, s, R, nd=0, k=1, nw=1):
    """High-frequency eccentricity components: f[(kR +/- nd)(1-s)/p +/- nw]."""
    out = []
    for sd in ((0,) if nd == 0 else (-1, 1)):
        base = (k * R + sd * nd) * (1 - s) / p
        out += [f * (base + nw), f * (base - nw)]
    return sorted(out)

def stator_turn_freqs(f, p, s, n_list=(1, 2), k_list=(1,)):
    return sorted({abs(f * ((n / p) * (1 - s) + sg * k))
                   for n in n_list for k in k_list for sg in (-1, 1)})

def bpfo(n_b, d, D, fr, theta_deg=0.0):
    return 0.5 * n_b * fr * (1 - (d / D) * np.cos(np.deg2rad(theta_deg)))

def bearing_current_freqs(f, f_defect, m_list=(1, 2)):
    return sorted({abs(f + sg * m * f_defect) for m in m_list for sg in (-1, 1)})

def slip_from_rsh(f_rsh, f, p, R, n_w=1):
    """Slip from a principal slot harmonic f_rsh = f[(R/p)(1-s) + n_w]."""
    return 1 - (p / R) * (f_rsh / f - n_w)

# --------------------------- Synthetic three-phase current ---------------------------
def synth_three_phase(fs, T, f=50.0, s=0.02, lsb_db=-45.0, usb_db=-50.0,
                      amp=(1.0, 1.0, 1.0), noise=0.002, seed=0):
    rng = np.random.default_rng(seed)
    t = np.arange(0, T, 1 / fs)
    a_l, a_u = 10 ** (lsb_db / 20), 10 ** (usb_db / 20)
    phases = []
    for k, scale in enumerate(amp):
        ph = -2 * np.pi * k / 3
        x = (np.sin(2 * np.pi * f * t + ph)
             + a_l * np.sin(2 * np.pi * (1 - 2 * s) * f * t + ph)
             + a_u * np.sin(2 * np.pi * (1 + 2 * s) * f * t + ph))
        phases.append(scale * x + noise * rng.standard_normal(t.size))
    return t, np.array(phases)

# --------------------------- Spectrum and sideband measurement ---------------------------
def amplitude_spectrum(x, fs, window="blackmanharris"):
    N = len(x)
    w = signal.get_window(window, N)
    X = np.fft.rfft((x - x.mean()) * w)
    return np.fft.rfftfreq(N, 1 / fs), 2 * np.abs(X) / np.sum(w)

def peak_near(f, A, f0, tol=0.3):
    m = (f >= f0 - tol) & (f <= f0 + tol)
    i = np.argmax(A[m])
    return f[m][i], A[m][i]

def sideband_levels(x, fs, f_line, s):
    f, A = amplitude_spectrum(x, fs)
    _, A1 = peak_near(f, A, f_line)
    res = {}
    for name, mult in (("LSB", 1 - 2 * s), ("USB", 1 + 2 * s)):
        fb, Ab = peak_near(f, A, mult * f_line)
        res[name] = (round(float(fb), 2), round(float(20 * np.log10(Ab / A1)), 1))
    return res

def classify_rotor_bar(lsb_db):
    lvl = -lsb_db
    bands = [(60, "excellent"), (54, "good"), (48, "moderate"),
             (42, "cracked/broken bar possible"), (36, "broken bars likely"),
             (30, "multiple broken bars likely")]
    for thr, label in bands:
        if lvl > thr:
            return label
    return "severe damage likely"

# --------------------------- Park's vector, sequences, unbalance ---------------------------
def park_modulus(ia, ib, ic):
    i_d = np.sqrt(2 / 3) * ia - ib / np.sqrt(6) - ic / np.sqrt(6)
    i_q = (ib - ic) / np.sqrt(2)
    return np.hypot(i_d, i_q)

def phasor(x, fs, f):
    t = np.arange(len(x)) / fs
    return 2 / len(x) * np.sum(x * np.exp(-1j * 2 * np.pi * f * t))

def sequence_ratio(ia, ib, ic, fs, f):
    Ia, Ib, Ic = (phasor(x, fs, f) for x in (ia, ib, ic))
    a = np.exp(2j * np.pi / 3)
    I1 = (Ia + a * Ib + a ** 2 * Ic) / 3
    I2 = (Ia + a ** 2 * Ib + a * Ic) / 3
    return abs(I2) / abs(I1)

def current_unbalance_pct(ia, ib, ic):
    rms = np.array([np.sqrt(np.mean(x ** 2)) for x in (ia, ib, ic)])
    return 100 * np.max(np.abs(rms - rms.mean())) / rms.mean()

# --------------------------- Demonstration ---------------------------
f, p, s, R = 50.0, 2, 0.02, 28
fr = rotor_frequency(f, p, s)
print("fr:", fr)
print("broken bar:", broken_bar_freqs(f, s))
print("mixed ecc:", mixed_ecc_freqs(f, p, s))
print("static ecc HF:", ecc_hf_freqs(f, p, s, R, nd=0))
print("dynamic ecc HF:", ecc_hf_freqs(f, p, s, R, nd=1))
print("stator turn:", np.round(stator_turn_freqs(f, p, s), 1))
fd = bpfo(9, 7.94, 39.04, fr)
print("BPFO:", round(fd, 1), "->", np.round(bearing_current_freqs(f, fd), 1))
print("slip from RSH:", round(slip_from_rsh(736.0, f, p, R), 4))

fs, T = 5000, 30.0                      # 30 s gives 0.033 Hz resolution
t, (ia, ib, ic) = synth_three_phase(fs, T, f, s, amp=(1.0, 1.02, 1.0))
lev = sideband_levels(ia, fs, f, s)
print("sidebands:", lev, "->", classify_rotor_bar(lev["LSB"][1]))

mod = park_modulus(ia, ib, ic)
fm, Am = amplitude_spectrum(mod, fs, window="hann")
sel = (fm > 0.2) & (fm < 10)
print("Park modulus peak (Hz):", round(float(fm[sel][np.argmax(Am[sel])]), 2),
      "(expected 2sf =", 2 * s * f, ")")
print("I2/I1 (%):", round(100 * sequence_ratio(ia, ib, ic, fs, f), 2))
print("current unbalance (%):", round(current_unbalance_pct(ia, ib, ic), 2))
```

**Output**

Exact digits depend on library versions and the noise realization. Expected results:

- Rotor frequency $24.5\,\text{Hz}$. Broken-bar components at $46$, $48$, $52$, and $54\,\text{Hz}$. Mixed eccentricity at $25.5$ and $74.5\,\text{Hz}$.
- Static eccentricity components at $636$ and $736\,\text{Hz}$. Dynamic eccentricity components at $611.5$, $660.5$, $711.5$, and $760.5\,\text{Hz}$.
- Stator turn components at about $1.0$, $25.5$, $74.5$, and $99.0\,\text{Hz}$.
- BPFO of about $87.8\,\text{Hz}$, giving current components near $37.8$, $125.7$, $137.8$, and $225.7\,\text{Hz}$.
- Slip from the $736\,\text{Hz}$ slot harmonic of $0.02$.
- Measured sidebands at $48\,\text{Hz}$ (about $-45\,\text{dB}$) and $52\,\text{Hz}$ (about $-50\,\text{dB}$), classified as "cracked/broken bar possible" under the illustrative table.
- Park's modulus spectrum with a dominant peak at $2.0\,\text{Hz}$, equal to $2sf$.
- Negative-sequence ratio of about $0.7\%$ and a current unbalance of about $1.3\%$ for the $2\%$ amplitude imbalance on phase B.

---

### Industry 4.0 Integration

#### Architecture

```mermaid
flowchart LR
    subgraph Field["Field / MCC"]
        CT["Current sensors (3 phases)"] --> DAQ["DAQ or smart relay / VFD data"]
        VT["Voltage sensors"] --> DAQ
        PLC["PLC: load, speed, state"] --> EDGE
    end
    subgraph Edge["Edge analytics"]
        DAQ --> EDGE["Line frequency tracking, windowed FFT, sidebands, Park modulus, sequence components"]
        EDGE --> BUF["Feature buffer + burst storage"]
    end
    subgraph Platform["Platform"]
        BUF -->|"MQTT / OPC UA"| TS["Time-series DB + raw burst store"]
        TS --> BASE["Load-binned baselines + trend analysis"]
        TS --> ML["Anomaly detection + classification"]
        TS --> TWIN["Motor model / digital twin"]
    end
    subgraph Enterprise["Enterprise"]
        BASE --> HI["Health index + RUL"]
        ML --> HI
        TWIN --> HI
        HI --> CMMS["CMMS work orders"]
        HI --> DASH["Dashboards and alerts"]
    end
```

#### Design Principles

- **Context tagging.** Record load, speed, line frequency, supply voltage, and operating mode with each measurement, and evaluate only comparable regimes.
- **Edge feature extraction.** Compute sideband levels, sequence ratios, harmonic distortion, and Park's modulus features locally, and transmit raw bursts only on alarms and at scheduled intervals.
- **Metadata completeness.** Include sampling rate, window type, record length, sensor type and ratio, motor nameplate data (pole pairs, rated slip, rotor slot count if known), and the algorithm version.
- **Time synchronization.** Synchronize voltage and current channels and align with process data. Use hardware synchronization or network time protocols across distributed devices.
- **Baseline management.** Capture commissioning baselines per load bin, and refresh them after repairs, rewinds, or drive changes.
- **Security.** Authenticate and encrypt data links, segment OT networks, and protect firmware of smart relays and edge devices.

**Example**: An edge payload published over MQTT:

```json
{
  "asset_id": "motor-M0417",
  "timestamp": "2026-10-24T08:15:00Z",
  "acquisition": { "fs_hz": 5000, "duration_s": 30, "window": "blackmanharris", "channels": ["Ia", "Ib", "Ic", "Va", "Vb", "Vc"] },
  "operating_state": { "line_freq_hz": 49.98, "load_pct": 82, "slip_est": 0.0195, "regime": "load_75_100" },
  "mcsa": {
    "lsb_db": -45.2,
    "usb_db": -50.1,
    "park_2sf_amp": 0.0108,
    "i2_i1_pct": 0.66,
    "current_unbalance_pct": 1.3,
    "thd_pct": 2.4,
    "bearing_band_energy_db": -78.5
  },
  "assessment": { "rotor_bar_state": "possible", "health_index": 64.0 },
  "waveform_ref": "s3://cm-current/motor-M0417/2026-10-24T08-15-00Z.bin"
}
```

#### Alarm Strategies

- **Baseline-relative limits.** Raise an alert when a feature exceeds its load-binned baseline by a defined number of standard deviations, for example $\mu+3\sigma$.
- **Trend slope.** Alert on sustained increases in sideband level, which often indicate progressive damage, even before an absolute level is reached.
- **Multi-feature confirmation.** Require agreement among the lower sideband, upper sideband, Park's modulus component, and load-condition checks before declaring a rotor fault.
- **Debounce and regime gating.** Suppress decisions during transients, low load, or speed changes. Require several consecutive consistent results.
- **Cross-technique corroboration.** Combine with vibration, temperature, and process data. Rotor faults often show up as $2sf$-modulated vibration and thermal changes.

#### Diagnostic Decision Logic

```mermaid
flowchart TD
    A["Acquire steady-state 3-phase current and voltage"] --> B{"Load above minimum and speed steady?"}
    B -->|"No"| B1["Defer, flag low-confidence"]
    B -->|"Yes"| C["Measure line frequency, slip, sideband levels"]
    C --> D{"Voltage unbalance or harmonics high?"}
    D -->|"Yes"| D1["Flag supply issue, correct before motor diagnosis"]
    D -->|"No"| E{"Sidebands at (1-2s)f above baseline?"}
    E -->|"Yes"| F{"Matches a known load frequency?"}
    F -->|"Yes"| F1["Suspect load oscillation, check driven equipment"]
    F -->|"No"| F2["Rotor bar or end ring fault suspected, confirm with Park modulus 2sf and vibration"]
    E -->|"No"| G{"Negative sequence rising with normal voltage?"}
    G -->|"Yes"| G1["Stator winding fault suspected, confirm with insulation tests"]
    G -->|"No"| H{"Components at f +/- fr or HF eccentricity set?"}
    H -->|"Yes"| H1["Eccentricity, misalignment, or unbalance suspected, check vibration"]
    H -->|"No"| I{"Components at f +/- bearing frequency?"}
    I -->|"Yes"| I1["Bearing defect suspected, confirm with vibration or ultrasound"]
    I -->|"No"| J["Healthy, update baseline and trend"]
```

---

### Best Practices and Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Record too short | Sidebands merge with fundamental leakage | Choose $T\gtrsim N_{bins}/(2sf)$, use low-sidelobe window |
| Wrong or unknown slip | Peak searches at wrong frequencies | Measure speed, use slot harmonics, widen search tolerance |
| Light-load measurement | Faults missed | Measure at defined higher load, classify by regime |
| Unstable line frequency | Smeared peaks | Track the actual line frequency per record |
| Insufficient dynamic range | Sidebands lost in noise or quantization | Use 16-bit or better converters, check sensor noise and linearity |
| Ignoring supply quality | False motor-fault alarms | Measure voltage, check unbalance and harmonics |
| Load oscillations mistaken for rotor faults | Unnecessary intervention | Compare sideband spacing with load frequencies, test at different speed or load |
| Treating a single frequency family as conclusive | Misdiagnosis from overlapping families | Use multiple signatures and corroborating techniques |
| Applying fixed-frequency analysis to VFD-fed motors | Missed or smeared components | Track fundamental, use appropriate drive signals, validate sensitivity |
| Using dB thresholds as universal | Wrong severity | Baseline per motor and per load, trend instead of single readings |
| Unsafe CT handling | Personal injury, equipment damage | Follow electrical safety procedures, avoid open-circuit secondaries |
| Over-reliance on ML without physics checks | Poor field transfer | Combine physics-based features, validate on local data |

**Workflow Checklist**

1. Collect motor nameplate and design data: voltage, power, speed, pole pairs, rotor slots if available, bearing data, drive type.
2. Select sensors and verify ratio, bandwidth, phase accuracy, and installation safety.
3. Define acquisition parameters: sampling rate, record length, window, and trigger conditions for steady operation.
4. Record commissioning baselines for each load regime and supply condition.
5. Implement edge processing for line-frequency tracking, spectrum, sidebands, Park's modulus, and sequence components.
6. Define alarm logic with baseline-relative limits, trends, debounce, and regime gating.
7. Confirm findings with vibration, thermography, insulation tests, or inspection, and record outcomes.
8. Review results, refine thresholds, and update baselines after maintenance or process changes.

**Conclusion**

Motor Current Signature Analysis turns the motor's electrical terminals into a diagnostic sensor. Rotor faults, eccentricity, stator winding asymmetry, bearing and load disturbances modulate the air-gap field and appear in the stator current at frequencies determined by supply frequency, slip, rotor speed, slot counts, and defect frequencies. Reliable diagnosis depends on sufficient frequency resolution and dynamic range, accurate slip knowledge, regime-aware baselines, and separation of supply and load effects from motor faults. Used within a layered Industry 4.0 architecture, MCSA delivers remote, non-intrusive monitoring that complements vibration and thermal methods. Frequencies, thresholds, and behaviors should always be validated for the specific motor, drive, and measurement chain.

**Related Topics**

- Electrical signature analysis beyond current: voltage, power, flux, and shaft-voltage signatures
- Park's vector and extended Park's vector approach for rotor and stator faults
- Start-up transient analysis with wavelets and Hilbert-Huang decomposition
- Condition monitoring of VFD-fed motors and drive-embedded diagnostics
- Insulation condition assessment: partial discharge, surge and polarization index tests
- Vibration analysis and envelope methods for bearing diagnostics
- Thermography and ultrasound for electrical and mechanical corroboration
- Sensorless speed and torque estimation from current signals
- Digital twins of induction motors and physics-informed anomaly detection
- Transfer learning and domain adaptation for current-based fault diagnosis