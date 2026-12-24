## Power Factor and Harmonics


### Overview

Electrical equipment in a PLC-controlled facility draws current that is rarely a perfect, in-phase copy of the supply voltage. Two separate phenomena cause this: **phase displacement** between voltage and current (caused by inductive or capacitive loads) and **waveform distortion** (caused by nonlinear loads such as rectifiers, variable frequency drives, and switched-mode power supplies). The first is described by **displacement power factor**, the second by **harmonics**. Together they determine **true power factor**, conductor and transformer loading, heating, measurement accuracy, and utility billing.

A brief refresher on the underlying quantities: **RMS (Root Mean Square)** is the DC-equivalent heating value of an AC waveform. **Real power** ($P$, watts) is power converted to work or heat. **Reactive power** ($Q$, VAR) is power exchanged between the source and the magnetic or electric fields of loads. **Apparent power** ($S$, VA) is RMS voltage times RMS current. **Power factor** ($PF = P/S$) is the ratio of real power to apparent power. **Reactance** is the opposition to AC current from inductance or capacitance, and **impedance** ($Z$) is the combined opposition from resistance and reactance.

**Key Points**

- **Displacement power factor** ($\cos\phi$) depends on the phase angle between the fundamental voltage and current.
- **True power factor** ($PF = P/S$) includes both phase displacement and waveform distortion. For nonlinear loads, $PF \neq \cos\phi$.
- **Harmonics** are sinusoidal components at integer multiples of the fundamental frequency (for example 150 Hz and 250 Hz on a 50 Hz system). They are produced by nonlinear loads.
- **Total Harmonic Distortion (THD)** quantifies how much of a waveform is harmonic content.
- Harmonics cause extra heating in transformers, cables, motors, and neutral conductors, nuisance tripping, and measurement errors on non-True RMS instruments.
- Power factor correction capacitors can interact with system inductance to form **resonance**, amplifying harmonics. Detuned reactors are commonly used to avoid this.
- Standards such as IEEE 519 and IEC 61000 define harmonic limits. Applicable limits and utility tariff rules vary by region and facility.
- Behavior of real equipment depends on the manufacturer, loading, and supply impedance. Always confirm against datasheets and local standards.

---

### Power Factor Fundamentals

#### Definition

$$PF = \frac{P}{S} = \frac{\text{real power (W)}}{\text{apparent power (VA)}}$$

Power factor ranges from 0 to 1. A value of 1 (unity) means all apparent power is converted to useful work or heat. A lower value means the supply must carry more current for the same real power.

#### Lagging and Leading

| Condition | Load Type | Current vs Voltage | Typical Sources |
| --- | --- | --- | --- |
| Lagging power factor | Inductive | Current lags voltage | Motors, transformers, solenoid coils, ballasts |
| Leading power factor | Capacitive | Current leads voltage | Capacitor banks, lightly loaded long cables, some electronic loads |
| Unity | Resistive | In phase | Heaters, incandescent lamps |

#### Power Triangle

$$S^2 = P^2 + Q^2 \qquad P = S\cos\phi \qquad Q = S\sin\phi$$

```mermaid
flowchart LR
    S["Apparent power S (VA)"] --> P["Real power P (W) = S cos(phi)"]
    S --> Q["Reactive power Q (VAR) = S sin(phi)"]
    P --> PF["Power factor = P / S"]
    Q --> D["Inductive: lagging | Capacitive: leading"]
```

#### Why Power Factor Matters

At constant real power and voltage, current rises as power factor falls:

Single phase:

$$I = \frac{P}{V \times PF}$$

Three phase:

$$I_L = \frac{P}{\sqrt{3} \times V_L \times PF}$$

Conductor losses scale with $I^2$:

$$\frac{P_{loss,\,PF_2}}{P_{loss,\,PF_1}} = \left(\frac{PF_1}{PF_2}\right)^2$$

**Example**

A 50 kW three-phase load at 400 V is supplied at $PF = 0.70$ and at $PF = 0.95$. Compare line currents and relative cable losses.

$$I_{0.70} = \frac{50{,}000}{1.732 \times 400 \times 0.70} \approx 103.1\ \text{A}$$



$$I_{0.95} = \frac{50{,}000}{1.732 \times 400 \times 0.95} \approx 76.0\ \text{A}$$



$$\frac{P_{loss,\,0.70}}{P_{loss,\,0.95}} = \left(\frac{0.95}{0.70}\right)^2 \approx 1.84$$

**Output**

| Power Factor | Line Current | Relative Cable Loss |
| --- | --- | --- |
| 0.70 | about 103.1 A | about 1.84 times |
| 0.95 | about 76.0 A | 1.00 (reference) |

Improving the power factor reduces current by about 26% and cable heating by about 46% for the same real power.

#### Consequences of Low Power Factor

| Effect | Description |
| --- | --- |
| Higher current | Conductors, breakers, switchgear, and transformers carry more current for the same useful power |
| Higher losses | $I^2 R$ heating in cables and transformer windings increases |
| Voltage drop | Reactive current increases voltage drop along impedance |
| Reduced capacity | Transformers and generators are rated in kVA, so reactive current consumes capacity |
| Utility penalties | Many tariffs include power factor or kVA demand charges (rules vary by utility) |

#### Typical Power Factors

| Load | Typical Power Factor (varies widely) |
| --- | --- |
| Resistive heater | About 1.0 |
| Induction motor at full load | About 0.80 to 0.90 |
| Induction motor at light load | About 0.20 to 0.50 |
| Transformer at no load | Low, often below 0.5 |
| AC contactor coil | About 0.3 to 0.5 |
| Switched-mode supply without correction | About 0.5 to 0.7 |
| Switched-mode supply with active PFC | Above 0.9 |
| VFD with a DC link choke or line reactor | About 0.9 to 0.95 displacement (true PF depends on distortion) |

These values depend on design and loading and are indicative only.

---

### Displacement Power Factor vs True Power Factor

#### Two Different Quantities

| Quantity | Definition | Cause |
| --- | --- | --- |
| Displacement power factor (DPF) | $\cos\phi_1$, where $\phi_1$ is the angle between the fundamental voltage and fundamental current | Inductive or capacitive loads |
| Distortion power factor | $\dfrac{I_1}{I_{RMS}}$, the ratio of fundamental current to total RMS current | Harmonic currents |
| True power factor | $PF = \dfrac{P}{S} = \text{DPF} \times \text{distortion factor}$ | Both |

For a sinusoidal supply voltage with a distorted current:

$$PF = \frac{I_1}{I_{RMS}}\cos\phi_1 = \frac{\cos\phi_1}{\sqrt{1 + THD_I^2}}$$

where $THD_I$ is the current total harmonic distortion expressed as a fraction (for example 0.40 for 40%). This relationship assumes the voltage waveform is approximately sinusoidal, so only the fundamental voltage delivers real power.

#### Apparent Power Components for Distorted Waveforms

When harmonics are present, a more complete apparent power decomposition is:

$$S^2 = P^2 + Q^2 + D^2$$

Where $D$ is the **distortion power** (in VA), representing the part of apparent power attributable to harmonic content. Here $Q$ denotes fundamental reactive power. Definitions of reactive and non-active power differ between standards (for example IEEE 1459), and instruments may report different breakdowns.

**Example**

A single-phase rectifier load has $\cos\phi_1 = 0.98$ and current $THD_I = 80\%$. Estimate the true power factor.

$$PF = \frac{0.98}{\sqrt{1 + 0.80^2}} = \frac{0.98}{1.280} \approx 0.766$$

**Output**

The true power factor is about 0.77, even though the displacement factor is nearly unity. A capacitor bank cannot correct this, because the low power factor arises from distortion, not phase shift. Mitigation requires harmonic reduction (reactors, filters, active power factor correction, or different converter topologies).

---

### Power Factor Correction

#### Principle

Inductive loads absorb reactive power. A capacitor connected in parallel supplies reactive power locally, reducing the reactive current drawn from the source. The real power is unchanged, so the angle $\phi$ and apparent power $S$ fall.

$$Q_C = P\left(\tan\phi_1 - \tan\phi_2\right)$$

where $\phi_1 = \arccos(PF_1)$ is the present angle and $\phi_2 = \arccos(PF_2)$ is the target angle.

#### Capacitor Sizing

For a single-phase capacitor of capacitance $C$ at voltage $V$ and frequency $f$:

$$Q_C = 2\pi f C V^2 \quad\Rightarrow\quad C = \frac{Q_C}{2\pi f V^2}$$

For a three-phase bank, the reactive power per phase is $Q_C/3$. With capacitors connected in delta at line voltage $V_L$:

$$C_{ph} = \frac{Q_C}{3 \times 2\pi f V_L^2}$$

For capacitors connected in wye, with phase voltage $V_L/\sqrt{3}$:

$$C_{ph} = \frac{Q_C}{3 \times 2\pi f (V_L/\sqrt{3})^2} = \frac{Q_C}{2\pi f V_L^2}$$

#### Worked Example: Three-Phase Correction

**Example**

A plant draws 200 kW at a power factor of 0.78 lagging from a 400 V, 50 Hz supply. Find the capacitor bank reactive power to reach 0.95, and the capacitance per phase for a delta-connected bank.

$$\phi_1 = \arccos(0.78) = 38.74^\circ \quad \tan\phi_1 = 0.802$$



$$\phi_2 = \arccos(0.95) = 18.19^\circ \quad \tan\phi_2 = 0.329$$



$$Q_C = 200 \times (0.802 - 0.329) \approx 94.6\ \text{kVAR}$$



$$C_{ph} = \frac{94{,}600}{3 \times 2\pi \times 50 \times 400^2} = \frac{94{,}600}{150{,}796{,}000} \approx 6.27 \times 10^{-4}\ \text{F} \approx 627\ \mu\text{F}$$

Current before and after:

$$I_{before} = \frac{200{,}000}{1.732 \times 400 \times 0.78} \approx 370.1\ \text{A}$$



$$I_{after} = \frac{200{,}000}{1.732 \times 400 \times 0.95} \approx 303.9\ \text{A}$$

**Output**

| Quantity | Value |
| --- | --- |
| Required correction | about 94.6 kVAR |
| Capacitance per phase (delta) | about 627 $\mu$F |
| Line current before | about 370.1 A |
| Line current after | about 303.9 A |

A standard bank size near the calculated value (for example 100 kVAR, possibly in stages) would be selected in practice.

#### Correction Methods

| Method | Description | Typical Use | Notes |
| --- | --- | --- | --- |
| Fixed capacitors at the load | Capacitor connected across a motor or load | Individual large, steadily loaded motors | Can overcorrect at light load; do not exceed the motor manufacturer's guidance, especially with reduced-voltage starters |
| Fixed bank at the service entrance | One capacitor bank at the main distribution point | Steady base load | Simple; no adaptation to load changes |
| Automatic power factor correction (APFC) | Controller switches capacitor stages based on measured reactive power | Variable plant loads | Most common for plants; contactors must be rated for capacitor switching |
| Detuned (reactor-protected) bank | Capacitors with series reactors that shift resonance below the lowest dominant harmonic | Plants with VFDs and other nonlinear loads | Protects capacitors from harmonic overload and resonance |
| Active power factor correction (inside equipment) | Switching converter shapes input current to follow voltage | Modern power supplies, drives | Achieves near-unity PF and low current distortion |
| Synchronous condenser | Over-excited synchronous machine | Large facilities | Specialized, less common |
| Active harmonic filter and compensator | Power electronics inject compensating current | Heavy nonlinear loads | Handles harmonics and reactive power together |

#### Automatic Power Factor Controller Logic

An APFC controller measures reactive current, compares it to a setpoint (target power factor or $\cos\phi$), and switches capacitor stages with a time delay to avoid hunting.

```mermaid
flowchart TD
    A["Measure V, I, and phase angle"] --> B["Compute PF and reactive power Q"]
    B --> C{"PF below target for longer than delay?"}
    C -- "Yes" --> D{"Stage available to add?"}
    D -- "Yes" --> E["Switch in next capacitor stage"]
    D -- "No" --> F["Raise alarm: bank at maximum"]
    C -- "No" --> G{"PF leading, overcorrected?"}
    G -- "Yes" --> H["Switch out a capacitor stage"]
    G -- "No" --> I["Hold: PF within band"]
    E --> A
    F --> A
    H --> A
    I --> A
```

#### Practical Considerations for Correction

- **Discharge time:** Capacitors must discharge after disconnection. Discharge resistors or devices are normally built in. Wait for the manufacturer's specified time and verify with a meter before touching.
- **Switching transients:** Energizing a capacitor stage causes a large inrush current. Contactors rated for capacitor duty (with pre-insertion resistors) or thyristor switching are used to limit stress.
- **Overcorrection:** Excessive capacitance leads to a leading power factor, which can raise voltage and cause problems with generators and some utility rules.
- **Do not apply simple capacitor correction on the output side of a VFD.** Capacitors on VFD outputs can damage the drive.
- **Motor-side correction and soft starters:** Capacitors applied at a motor that is switched or reduced-voltage started can cause overvoltage or resonance when opened. Follow manufacturer guidance.

---

### Harmonics Fundamentals

#### Definition

A **harmonic** is a sinusoidal component of a periodic waveform whose frequency is an integer multiple of the **fundamental frequency** (50 or 60 Hz). Any distorted periodic waveform can be represented as a sum of the fundamental and its harmonics (Fourier series):

$$i(t) = I_0 + \sum_{h=1}^{\infty} \sqrt{2}\, I_h \sin(h\omega t + \theta_h)$$

Here $h$ is the harmonic order, $I_h$ is the RMS value of the $h$th harmonic, and $I_0$ is any DC component.

| Harmonic Order $h$ | Frequency at 50 Hz | Frequency at 60 Hz |
| --- | --- | --- |
| 1 (fundamental) | 50 Hz | 60 Hz |
| 2 | 100 Hz | 120 Hz |
| 3 | 150 Hz | 180 Hz |
| 5 | 250 Hz | 300 Hz |
| 7 | 350 Hz | 420 Hz |
| 11 | 550 Hz | 660 Hz |
| 13 | 650 Hz | 780 Hz |

Frequencies that are non-integer multiples are called **interharmonics**. Content from a different mechanism, such as drives switching at kilohertz rates, is usually treated as high-frequency noise rather than harmonics.

#### Waveform Distortion Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img" aria-label="Fundamental sine wave, third harmonic, and resulting flat-topped distorted waveform">
<title>Fundamental plus Harmonic Distortion (svg_diagram)</title>
<rect x="0" y="0" width="640" height="330" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Fundamental plus Harmonic Distortion (svg_diagram)</text>
<line x1="50" y1="165" x2="610" y2="165" stroke="#222222" stroke-width="1.5" />
<line x1="50" y1="45" x2="50" y2="285" stroke="#222222" stroke-width="1.5" />
<text x="618" y="169" font-family="Arial, sans-serif" font-size="12" fill="#222222">t</text>
<path d="M50,165 C120,45 190,45 330,165 C470,285 540,285 610,165" fill="none" stroke="#1f4e9c" stroke-width="2.5" />
<path d="M50,165 C75,215 100,215 120,165 C140,115 165,115 190,165 C215,215 240,215 260,165 C280,115 305,115 330,165 C355,215 380,215 400,165 C420,115 445,115 470,165 C495,215 520,215 540,165 C560,115 585,115 610,165" fill="none" stroke="#2e7d32" stroke-width="2" stroke-dasharray="6,4" />
<path d="M50,165 C85,70 110,60 150,75 C190,90 215,95 260,125 C295,150 310,150 330,165 C365,215 385,235 410,255 C450,275 480,260 520,255 C560,250 590,200 610,165" fill="none" stroke="#c0392b" stroke-width="3" opacity="0" />
<path d="M50,165 C75,85 105,62 140,62 C175,62 215,70 245,100 C275,130 300,150 330,165 C355,180 385,200 415,228 C445,256 485,268 520,268 C555,268 590,240 610,165" fill="none" stroke="#c0392b" stroke-width="3" />
<text x="60" y="305" font-family="Arial, sans-serif" font-size="12" fill="#1f4e9c">Blue: fundamental</text>
<text x="200" y="305" font-family="Arial, sans-serif" font-size="12" fill="#2e7d32">Green dashed: third harmonic</text>
<text x="400" y="305" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">Red: sum (distorted, schematic)</text>
<text x="320" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Schematic only, not to scale; use an oscilloscope or power quality analyzer for real waveforms</text>
</svg>

#### Linear vs Nonlinear Loads

| Load Type | Current Behavior | Examples |
| --- | --- | --- |
| Linear | Current is proportional to voltage; sinusoidal voltage gives sinusoidal current | Resistive heaters, incandescent lamps, ideal induction motors at steady state, ideal inductors and capacitors |
| Nonlinear | Current is not proportional to voltage; distorted current is drawn | Rectifiers, VFDs, switched-mode power supplies, UPS units, LED drivers, arc furnaces, welders, saturated transformers |

A nonlinear load draws current in pulses, usually near the voltage peak for a capacitor-filtered rectifier. This pulsed current contains odd harmonics.

#### Harmonic Sources in Automation Facilities

| Source | Dominant Harmonics | Notes |
| --- | --- | --- |
| Single-phase switched-mode power supplies (PLC 24 VDC supplies, PCs, HMIs, LED drivers) | 3rd, 5th, 7th, 9th | Triplen harmonics add in the neutral; many supplies have active PFC that reduces this |
| Six-pulse three-phase rectifiers (VFDs, DC drives, UPS) | 5th, 7th, 11th, 13th (orders $6k \pm 1$) | Harmonics reduced by line reactors, DC link chokes, 12-pulse or 18-pulse designs, active front ends |
| 12-pulse rectifiers | 11th, 13th, 23rd, 25th (orders $12k \pm 1$) | Cancels the 5th and 7th under balanced conditions |
| Active front-end drives | Low harmonic content | Higher cost, but can regenerate power and approach unity PF |
| Welding equipment | Broad spectrum | Intermittent and variable |
| Transformer magnetizing current | 2nd, 3rd, 5th (especially on energization) | Inrush has strong even-harmonic content |
| Arc furnaces and heaters with phase-angle control (SCR) | Broad spectrum | Phase-controlled power regulators produce significant harmonics |
| Fluorescent and discharge lighting with magnetic ballasts | 3rd and others | Less common now |

#### Characteristic Harmonic Orders

For an ideal $p$-pulse rectifier, the characteristic harmonics appear at:

$$h = kp \pm 1 \qquad k = 1, 2, 3, \dots$$

| Rectifier Pulse Number $p$ | Characteristic Harmonics |
| --- | --- |
| 6 | 5, 7, 11, 13, 17, 19, ... |
| 12 | 11, 13, 23, 25, ... |
| 18 | 17, 19, 35, 37, ... |

The ideal magnitude of each harmonic for a six-pulse rectifier is approximately $I_h \approx I_1/h$, but real magnitudes depend on source impedance, DC-side inductance, and loading, and are generally lower. [Inference] The $1/h$ relationship is an idealized upper-bound rule of thumb and should not be used for design without measurement or manufacturer data.

#### Harmonic Sequence

| Harmonic Order | Sequence | Effect in Three-Phase Machines and Systems |
| --- | --- | --- |
| 1, 4, 7, 10, ... | Positive | Rotates in the same direction as the fundamental |
| 2, 5, 8, 11, ... | Negative | Rotates in the opposite direction, causing braking torque in motors |
| 3, 6, 9, 12, ... (triplen) | Zero | In phase across all three phases; add in the neutral and circulate in delta windings |

---

### Measuring Distortion

#### Total Harmonic Distortion (THD)

Current THD relative to the fundamental:

$$THD_I = \frac{\sqrt{\sum_{h=2}^{\infty} I_h^2}}{I_1} \times 100\%$$

Voltage THD is defined the same way using voltage components:

$$THD_V = \frac{\sqrt{\sum_{h=2}^{\infty} V_h^2}}{V_1} \times 100\%$$

Total RMS value in terms of fundamental and distortion:

$$I_{RMS} = I_1\sqrt{1 + THD_I^2}$$

where $THD_I$ is expressed as a fraction.

**Example**

A VFD input current has measured components: $I_1 = 100\ \text{A}$, $I_5 = 35\ \text{A}$, $I_7 = 20\ \text{A}$, $I_{11} = 9\ \text{A}$, $I_{13} = 6\ \text{A}$. Find the THD and total RMS current.

$$\sqrt{35^2 + 20^2 + 9^2 + 6^2} = \sqrt{1225 + 400 + 81 + 36} = \sqrt{1742} \approx 41.74\ \text{A}$$



$$THD_I = \frac{41.74}{100} \times 100\% \approx 41.7\%$$



$$I_{RMS} = \sqrt{100^2 + 41.74^2} = \sqrt{10{,}000 + 1742} \approx 108.4\ \text{A}$$

**Output**

| Quantity | Value |
| --- | --- |
| $THD_I$ | about 41.7% |
| Total RMS current | about 108.4 A |

A non-True RMS meter that reads only the fundamental or assumes a sine wave may report a value noticeably different from 108.4 A.

#### Total Demand Distortion (TDD)

IEEE 519 evaluates current distortion relative to the maximum demand load current $I_L$, not the instantaneous fundamental:

$$TDD = \frac{\sqrt{\sum_{h=2}^{\infty} I_h^2}}{I_L} \times 100\%$$

A lightly loaded nonlinear load can show a high $THD_I$ that is not significant at the system level, because the absolute harmonic current is small. TDD avoids this misleading effect.

#### Crest Factor and K-Factor

| Metric | Definition | Interpretation |
| --- | --- | --- |
| Crest factor | $\dfrac{I_{peak}}{I_{RMS}}$ | A pure sine has $\sqrt{2} \approx 1.414$; rectifier loads commonly show higher values, which can strain peak-sensitive devices and mislead peak-responding meters |
| K-factor | $\sum_{h} (I_h/I_{RMS})^2 h^2$ | A transformer rating factor reflecting harmonic heating; higher means more eddy-current heating |

#### Measurement Equipment

| Instrument | Capability |
| --- | --- |
| Averaging-responding AC meter | Calibrated for sine waves; reads inaccurately on distorted waveforms |
| True RMS multimeter or clamp meter | Measures the actual RMS value within its bandwidth and crest factor limits |
| Power quality analyzer | Measures harmonics, THD, TDD, PF, DPF, flicker, sags, swells, and records data |
| Oscilloscope with current probe | Shows waveform shape and crest factor |
| Smart power meter on a fieldbus | Reports PF, THD, and sometimes individual harmonics to a PLC or SCADA system |

True RMS instruments specify a bandwidth and crest factor limit. Confirm that the instrument covers the harmonic range of interest (often up to the 31st or 50th harmonic for power quality studies).

---

### Effects of Harmonics

#### Overview

| Equipment | Effect |
| --- | --- |
| Transformers | Extra eddy-current and stray losses increase heating; derating or K-rated units may be needed; circulating triplen currents in delta windings |
| Cables and conductors | Skin and proximity effects increase effective resistance at higher frequencies, raising heating |
| Neutral conductors | Triplen harmonics from single-phase nonlinear loads add arithmetically in the neutral, which can carry more current than the phase conductors |
| Induction motors | Additional rotor and stator losses, torque pulsation, audible noise, and heating; negative-sequence harmonics produce opposing torque |
| Capacitor banks | Capacitor reactance falls with frequency, so harmonic current concentrates in capacitors; overload and early failure; resonance risk |
| Generators and UPS units | Voltage distortion because of higher source impedance; derating may be required |
| Protective devices | Thermal-magnetic breakers may nuisance trip due to higher RMS or peak current; electronic trip units may respond differently |
| Electronic equipment (PLCs, drives, sensors) | Voltage notching and distortion can cause misoperation, zero-crossing detection errors, and communication errors |
| Measurement and metering | Non-True RMS instruments read incorrectly; some energy meters have errors with distorted waveforms |
| Lighting | Flicker and shortened life of some lamps and drivers |

#### Neutral Current From Triplen Harmonics

In a balanced linear system the neutral current is zero. For single-phase nonlinear loads fed from a three-phase four-wire system, the triplen harmonic currents are in phase in all three lines and add in the neutral:

$$I_N = 3 \times I_{3,\,phase}$$

for the third harmonic, in the idealized case with equal third-harmonic currents on all phases.

**Example**

Each phase of a 400/230 V four-wire system carries 50 A RMS of current from single-phase switched-mode supplies, consisting of a fundamental of 44 A and a third harmonic of 24 A (other harmonics ignored for simplicity). Estimate the neutral current.

Check the phase RMS: $\sqrt{44^2 + 24^2} = \sqrt{1936 + 576} = \sqrt{2512} \approx 50.1\ \text{A}$.

Fundamental currents cancel in the neutral for a balanced load. The third harmonics add:

$$I_N \approx 3 \times 24 = 72\ \text{A}$$

**Output**

| Quantity | Value |
| --- | --- |
| Phase current (each) | about 50.1 A |
| Neutral current | about 72 A |

The neutral carries about 44% more current than each phase, which can overload an undersized or shared neutral conductor. Local electrical codes address neutral sizing and derating for nonlinear loads.

#### Harmonic Resonance

A capacitor bank and the system's inductance (transformer and upstream supply) form a parallel resonant circuit as seen by the harmonic currents. The approximate parallel resonant harmonic order is:

$$h_r \approx \sqrt{\frac{S_{sc}}{Q_C}}$$

where $S_{sc}$ is the short-circuit apparent power at the capacitor location (in kVA or MVA) and $Q_C$ is the capacitor bank rating in the same units. This is an approximation that neglects load damping and system resistance.

**Example**

A 500 kVA transformer with 5% impedance feeds a bus with a 100 kVAR capacitor bank. Assume the upstream source is stiff (infinite bus). Estimate the resonant harmonic order.

Short-circuit power at the bus:

$$S_{sc} \approx \frac{S_{TR}}{Z_{pu}} = \frac{500}{0.05} = 10{,}000\ \text{kVA}$$



$$h_r \approx \sqrt{\frac{10{,}000}{100}} = 10$$

**Output**

The estimated resonance falls at about the 10th harmonic, which lies between the 7th and 11th characteristic harmonics of a six-pulse rectifier. Resonance close to the 11th harmonic would cause amplification of that current. With a different capacitor size, the resonant order shifts and may land closer to the 5th or 7th harmonic. This is why a harmonic study is advisable before installing capacitors on systems with drives. The estimate depends on actual source impedance and loading and is only a screening calculation.

#### Detuned Capacitor Banks

A series reactor with each capacitor stage makes the combination inductive above a chosen **tuning frequency**, which is set below the lowest significant harmonic (commonly below the 5th). The reactor percentage is expressed relative to the capacitor reactance:

$$p = \frac{X_L}{X_C} \times 100\% \qquad f_{tuned} = \frac{f_1}{\sqrt{p/100}}$$

| Reactor Rating $p$ | Tuning Frequency at 50 Hz | Tuning Frequency at 60 Hz | Typical Use |
| --- | --- | --- | --- |
| 5.67% | about 210 Hz | about 252 Hz | Systems with significant 5th harmonic |
| 7% | about 189 Hz | about 227 Hz | Common general-purpose detuning |
| 14% | about 134 Hz | about 160 Hz | Systems with significant 3rd harmonic |

Reactor and capacitor ratings must be consistent, because a detuned bank raises the capacitor operating voltage slightly. Follow the manufacturer's specification and a harmonic study for selection.

---

### Mitigation of Harmonics

| Technique | Description | Typical Effect |
| --- | --- | --- |
| Line (AC) reactors | Series inductors on the drive input | Reduce harmonic current and drive stress; modest THD reduction |
| DC link chokes | Inductors in the drive DC bus | Similar to line reactors; often built into drives |
| Passive harmonic filters (tuned) | LC filters tuned to specific harmonics such as the 5th or 7th | Strong reduction at tuned frequencies; interaction with source impedance must be checked |
| 12-pulse or 18-pulse rectifiers | Phase-shifting transformers produce multi-pulse rectification | Cancel selected characteristic harmonics |
| Active front end (AFE) drives | IGBT-based rectifier with controlled input current | Very low harmonic content; can regenerate |
| Active harmonic filters | Inject compensating currents to cancel measured harmonics | Broad-spectrum correction; can also provide reactive compensation |
| Delta-wye or zig-zag transformers | Trap or cancel triplen harmonics | Reduces neutral and upstream triplen harmonics |
| Oversized neutral or derated transformers | Increase capacity to tolerate harmonic heating | Mitigates heating but not the harmonic itself |
| Separating nonlinear loads on dedicated feeders | Limits harmonic spread | Reduces voltage distortion for sensitive loads |
| Increasing short-circuit power (stiffer source) | Lowers voltage distortion for a given harmonic current | Often achieved by connecting to a higher-capacity bus |
| Equipment with active PFC | Lowers harmonic current from power supplies | Built into equipment |

#### Selection Flow

```mermaid
flowchart TD
    A["Suspected harmonic problem"] --> B["Measure with power quality analyzer: THD, TDD, individual harmonics, PF"]
    B --> C{"Limits exceeded or equipment affected?"}
    C -- "No" --> D["Document baseline; continue monitoring"]
    C -- "Yes" --> E{"Dominant source?"}
    E -- "Six-pulse drives" --> F["Add line reactors or DC chokes; consider multi-pulse or AFE drives"]
    E -- "Many single-phase supplies" --> G["Check neutral loading; balance phases; consider delta-wye isolation or PFC supplies"]
    E -- "Capacitor resonance" --> H["Detune the bank with reactors, or relocate or reconfigure stages"]
    E -- "Broad or mixed spectrum" --> I["Consider active harmonic filter"]
    F --> J["Re-measure and verify against IEEE 519 or applicable limits"]
    G --> J
    H --> J
    I --> J
```

---

### Standards and Limits

| Standard | Scope (summary) |
| --- | --- |
| IEEE 519 | Recommended practice for harmonic control at the point of common coupling (PCC) between a facility and the utility; limits current distortion (TDD) based on the ratio of short-circuit current to demand current, and voltage distortion limits |
| IEC 61000-3-2 | Limits harmonic current emissions of individual equipment up to a defined input current per phase |
| IEC 61000-3-12 | Harmonic current limits for equipment above the IEC 61000-3-2 range, up to a defined current |
| IEC 61000-2-2, 61000-2-4 | Compatibility levels for voltage distortion in public low-voltage and industrial environments |
| EN 50160 | Voltage characteristics of public distribution systems, including voltage harmonic limits |
| IEEE 1459 | Definitions for power quantities under non-sinusoidal conditions |

Limits, revision numbers, and applicability depend on region, voltage level, and utility. Obtain the current edition and any utility-specific requirements for the project.

---

### Power Factor, Harmonics, and PLC Systems

#### PLC Panel Context

| Aspect | Consideration |
| --- | --- |
| 24 VDC supplies | Choose supplies with active PFC for lower harmonic content and higher power factor; this matters in panels with many supplies |
| VFDs controlled by PLCs | Specify line reactors or DC chokes; verify the drive harmonic data sheet; coordinate with the supply transformer |
| Capacitor banks and PLC electronics | Capacitor switching transients and harmonic distortion on the supply can affect PLC power supplies and communication; use surge protection and supplies with wide input tolerance |
| Neutral conductor in panel feeders | Many single-phase supplies on a three-phase panel create neutral current; distribute loads and check neutral rating |
| Energy and power monitoring | Power meters connected to the PLC report PF, THD, kW, kVA, and kVAR for trending and alarming |
| Metering accuracy | Use True RMS measurement inputs for analog current and voltage transducers on distorted circuits |

#### Example: Power Factor and THD Monitoring in a PLC

A power meter communicating over a fieldbus provides values to the PLC. The following Structured Text computes derived values and raises alarms.

```iecst
FUNCTION_BLOCK FB_PowerQualityMonitor
VAR_INPUT
    P_kW            : REAL;   // total real power from meter, kW
    S_kVA           : REAL;   // total apparent power from meter, kVA
    THD_I_pct       : REAL;   // current THD from meter, percent
    THD_V_pct       : REAL;   // voltage THD from meter, percent
    PF_Min          : REAL := 0.90;   // alarm threshold, true power factor
    THD_I_Max_pct   : REAL := 20.0;   // alarm threshold, configurable
    THD_V_Max_pct   : REAL := 5.0;    // alarm threshold, configurable
    Q_Capacitive    : BOOL;   // TRUE if meter indicates leading (capacitive) condition
    DelayTime       : TIME := T#30s;  // persistence before alarming
END_VAR
VAR_OUTPUT
    PF_True         : REAL;
    Q_kVAR          : REAL;
    PF_Alarm        : BOOL;
    THD_I_Alarm     : BOOL;
    THD_V_Alarm     : BOOL;
    LeadingAlarm    : BOOL;
END_VAR
VAR
    tPF   : TON;
    tTHDI : TON;
    tTHDV : TON;
    tLead : TON;
    Q_sq  : REAL;
END_VAR

// True power factor from the meter's P and S values
IF S_kVA > 0.1 THEN
    PF_True := P_kW / S_kVA;
ELSE
    PF_True := 1.0;
END_IF;

// Total non-active power magnitude (includes reactive and distortion components)
Q_sq := (S_kVA * S_kVA) - (P_kW * P_kW);
IF Q_sq > 0.0 THEN
    Q_kVAR := SQRT(Q_sq);
ELSE
    Q_kVAR := 0.0;
END_IF;

// Persistent-condition alarms to avoid nuisance trips during transients
tPF(IN := (S_kVA > 1.0) AND (PF_True < PF_Min), PT := DelayTime);
tTHDI(IN := THD_I_pct > THD_I_Max_pct, PT := DelayTime);
tTHDV(IN := THD_V_pct > THD_V_Max_pct, PT := DelayTime);
tLead(IN := Q_Capacitive AND (S_kVA > 1.0), PT := DelayTime);

PF_Alarm     := tPF.Q;
THD_I_Alarm  := tTHDI.Q;
THD_V_Alarm  := tTHDV.Q;
LeadingAlarm := tLead.Q;
END_FUNCTION_BLOCK
```

**Output**

| Input | Result |
| --- | --- |
| $P$ = 180 kW, $S$ = 220 kVA, $THD_I$ = 12%, $THD_V$ = 3% | $PF_{true} \approx 0.818$; $Q \approx 126.5$ kVAR-equivalent; PF alarm asserts after the 30 s delay since 0.818 is below 0.90 |

The computed $Q$ here is the total non-active quantity $\sqrt{S^2 - P^2}$, which includes reactive and distortion components. Meter-reported reactive power may differ depending on the definition used. The thresholds are configuration choices and should come from the applicable tariff, standard, and equipment guidance.

#### PLC Control of Capacitor Stages

A PLC can implement a basic stage controller, though dedicated APFC relays are typical because they include protection, discharge-time interlocks, and capacitor-duty logic. If a PLC is used, include a minimum off time (discharge time) per stage, limits on switching frequency, and an inhibit when harmonic distortion or overvoltage is detected.

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Utility bill includes a power factor penalty | Lightly loaded motors, uncorrected inductive loads, or insufficient correction capacity | Trend PF and kVAR at the service entrance; check capacitor stage operation |
| Capacitor bank fuses blow or capacitors bulge | Harmonic overload or resonance, overvoltage, or ageing | Measure harmonic currents and voltage; verify detuning; check capacitor capacitance |
| APFC controller hunts (stages switching frequently) | Fluctuating load, wrong CT polarity or location, too short a delay | Verify CT placement and phase, increase delay, adjust sensitivity |
| Leading power factor at night or light load | Capacitors left connected with small load | Check controller operation and minimum stage switching logic |
| Neutral conductor hot or breaker trips | Triplen harmonics from single-phase nonlinear loads | Measure neutral current with True RMS; balance loads; evaluate neutral rating |
| Transformer overheating at less than rated kVA | Harmonic heating | Measure harmonics; consider derating or a K-rated transformer |
| Breakers trip without apparent overload | Elevated RMS or peak current from distortion, inrush | Measure with a True RMS meter; review breaker characteristic |
| Meter readings disagree between instruments | Non-True RMS meters on distorted current | Use True RMS instruments with adequate bandwidth |
| PLC or drive faults at the same time as other equipment switching | Voltage distortion, notching, or transients | Capture voltage waveform with an analyzer; add line reactors or surge protection |
| Motors run hot or noisy on VFD supply | Voltage harmonics, unbalance, or PWM drive output effects | Check supply THD and unbalance; evaluate drive output filter needs |
| Generator voltage distorted or unstable on nonlinear load | High source impedance relative to load | Check generator sizing for nonlinear loads; reduce harmonic current or oversize the generator |
| Clamp meter reading differs from drive display | Waveform distortion or bandwidth limitation | Compare with a True RMS instrument; confirm drive's measurement method |

---

### Safety Considerations

- **Capacitor banks and charged capacitors:** Wait for the specified discharge time, verify zero voltage with a rated meter, and follow lockout/tagout (LOTO) procedures.
- **Capacitor failure:** Overstressed capacitors can fail violently. Maintain clearances and use proper protection (fuses, overpressure disconnects).
- **Switching capacitor banks:** Closing a bank causes high inrush and transients. Use capacitor-rated contactors and follow manufacturer procedures.
- **Measurements on energized equipment:** Use CAT-rated instruments and appropriate personal protective equipment. Observe arc-flash boundaries.
- **Qualified persons:** Power factor correction and harmonic filter work involves medium-energy equipment and should be done by qualified personnel under local regulations.
- **Verify protection ratings:** Fuses, breakers, and contactors must be rated for harmonic currents and capacitor duty.

---

### Common Mistakes

1. **Assuming $PF = \cos\phi$ for nonlinear loads,** ignoring distortion power factor.
2. **Adding capacitors to correct a distortion-related low power factor.** Capacitors correct displacement, not distortion.
3. **Installing capacitor banks without a harmonic study** on systems with VFDs or other nonlinear loads, risking resonance.
4. **Using non-True RMS meters** on distorted waveforms and trusting the readings.
5. **Undersizing the neutral conductor** on circuits with many single-phase nonlinear loads.
6. **Judging distortion by $THD_I$ alone** without considering the load level and TDD.
7. **Correcting power factor at VFD outputs** with capacitors, which can damage drives.
8. **Overcorrecting** and creating a leading power factor.
9. **Ignoring capacitor discharge time** before servicing.
10. **Using contactors not rated for capacitor switching,** leading to welded contacts from inrush.
11. **Forgetting that harmonic limits apply at the point of common coupling** and not necessarily at each individual device.
12. **Using the $1/h$ rule of thumb as a design value** instead of measured or manufacturer data.
13. **Neglecting derating of transformers, generators, and UPS units** that feed nonlinear loads.

---

### Quick Reference Summary

| Item | Formula or Fact |
| --- | --- |
| Power factor | $PF = P/S$ |
| Displacement power factor | $\text{DPF} = \cos\phi_1$ |
| True PF with distorted current (sinusoidal voltage) | $PF = \cos\phi_1 / \sqrt{1 + THD_I^2}$ |
| Power triangle | $S^2 = P^2 + Q^2$ (sinusoidal); $S^2 = P^2 + Q^2 + D^2$ (distorted) |
| Current for given real power (1-phase) | $I = P/(V \cdot PF)$ |
| Current for given real power (3-phase) | $I_L = P/(\sqrt{3} V_L \cdot PF)$ |
| Capacitor correction | $Q_C = P(\tan\phi_1 - \tan\phi_2)$ |
| Capacitance (single phase) | $C = Q_C/(2\pi f V^2)$ |
| Cable loss ratio | $(PF_1/PF_2)^2$ |
| Harmonic frequency | $f_h = h \times f_1$ |
| Rectifier characteristic harmonics | $h = kp \pm 1$ |
| Current THD | $\sqrt{\sum_{h \geq 2} I_h^2}/I_1$ |
| Total RMS | $I_{RMS} = I_1\sqrt{1 + THD_I^2}$ |
| TDD | $\sqrt{\sum_{h \geq 2} I_h^2}/I_L$ |
| Crest factor (sine) | $\sqrt{2} \approx 1.414$ |
| Resonant harmonic order (estimate) | $h_r \approx \sqrt{S_{sc}/Q_C}$ |
| Detuned bank tuning frequency | $f_{tuned} = f_1/\sqrt{p/100}$ |
| Triplen neutral current (idealized) | $I_N \approx 3 I_{3,phase}$ |
| Sequence: positive | $h = 1, 4, 7, 10, \dots$ |
| Sequence: negative | $h = 2, 5, 8, 11, \dots$ |
| Sequence: zero (triplen) | $h = 3, 6, 9, 12, \dots$ |

**Conclusion**

Power factor and harmonics describe how efficiently a facility uses its electrical supply. Displacement power factor reflects phase shift from inductive and capacitive loads and is corrected with capacitors, either as fixed units or automatic banks. Harmonics reflect waveform distortion from nonlinear loads such as drives and switched-mode supplies, and are controlled with reactors, filters, multi-pulse or active front-end designs, and careful system design. The two interact: distortion lowers true power factor in ways capacitors cannot correct, and capacitors can resonate with system inductance and amplify harmonics unless they are detuned. Practical work requires True RMS measurement, awareness of triplen neutral currents, derating where appropriate, and compliance with applicable standards at the point of common coupling. PLC systems benefit through supplies with active PFC, appropriately filtered drives, and power monitoring that trends power factor and distortion. Actual behavior varies with equipment, supply impedance, and loading, so confirm designs against manufacturer data, a harmonic study where warranted, and local codes and utility requirements.

**Related Topics**

- Power Quality Analysis: Sags, Swells, Flicker, and Transients
- IEEE 519 Compliance and Point of Common Coupling Studies
- Harmonic Filter Design: Passive, Detuned, and Active
- Variable Frequency Drive Line Reactors, DC Chokes, and Output Filters
- Automatic Power Factor Correction Controllers and Capacitor Switching
- K-Rated and Derated Transformers
- Neutral Conductor Sizing with Nonlinear Loads
- Switched-Mode Power Supplies and Active PFC
- Energy Metering and Power Monitoring over Industrial Networks
- True RMS Measurement and Instrument Bandwidth
- Grounding, Bonding, and Electromagnetic Compatibility
- Lockout/Tagout and Capacitor Discharge Safety