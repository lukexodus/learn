## Common Mode and Differential Mode Noise


Noise on a two-conductor (or multi-conductor) communication link can be decomposed into two orthogonal components: **differential-mode (DM) noise**, which flows in opposite directions on the two signal conductors, and **common-mode (CM) noise**, which flows in the same direction on all conductors and returns through a third path such as ground, chassis, or a shield. This decomposition is the basis for analyzing cable radiation and susceptibility, selecting receivers and filters, and designing shielding, grounding, and isolation in industrial networks such as RS-485, CAN, PROFIBUS, and Industrial Ethernet.

### 1. Definitions and Mode Decomposition

#### 1.1 Mathematical Definition

For two conductors carrying voltages $V_1$ and $V_2$ measured relative to a common reference (ground or chassis), the **differential-mode voltage** and **common-mode voltage** are defined as:

$$V_{DM} = V_1 - V_2$$



$$V_{CM} = \frac{V_1 + V_2}{2}$$

The original conductor voltages are recovered as:

$$V_1 = V_{CM} + \frac{V_{DM}}{2}, \qquad V_2 = V_{CM} - \frac{V_{DM}}{2}$$

Similarly for currents. With $I_1$ and $I_2$ flowing in the same nominal direction along the two conductors:

$$I_{DM} = \frac{I_1 - I_2}{2}, \qquad I_{CM} = I_1 + I_2$$

**Note on conventions:** Some texts define $V_{CM}$ as the sum rather than the average, and define $I_{CM}$ as the average. The convention above (average voltage, total current) is common in EMC practice because $I_{CM}$ is the quantity a current probe clamped around the pair measures directly. Always check the convention in a datasheet or standard before comparing numbers.

#### 1.2 Physical Interpretation

| Property | Differential Mode | Common Mode |
| --- | --- | --- |
| Current direction | Opposite on the two conductors (go and return) | Same direction on both conductors |
| Return path | The other signal conductor | Ground, chassis, shield, or parasitic capacitance to the environment |
| Loop formed | Small (the pair itself) | Large (cable plus ground return path) |
| Carries intended signal? | Yes | No (unintended) |
| Main radiation behavior | Weak (fields from opposite currents largely cancel) | Strong (cable acts as a monopole or dipole antenna) |
| Primary susceptibility | Magnetic field linking the pair loop, imbalanced electric fields | Electric and magnetic fields inducing the same voltage on both conductors |

(svg_diagram) Current paths of the two modes:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" role="img">
<title>Common-Mode and Differential-Mode Current Paths (svg_diagram)</title>
<rect width="800" height="420" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Common-Mode and Differential-Mode Current Paths (svg_diagram)</text>
<rect x="30" y="60" width="130" height="260" rx="8" fill="#f4f6f7" stroke="#566573" stroke-width="2" />
<text x="95" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Transmitter</text>
<rect x="640" y="60" width="130" height="260" rx="8" fill="#f4f6f7" stroke="#566573" stroke-width="2" />
<text x="705" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Receiver</text>
<line x1="160" y1="140" x2="640" y2="140" stroke="#111111" stroke-width="2.5" />
<line x1="160" y1="200" x2="640" y2="200" stroke="#111111" stroke-width="2.5" />
<text x="400" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Conductor 1</text>
<text x="400" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Conductor 2</text>
<line x1="260" y1="125" x2="380" y2="125" stroke="#1f618d" stroke-width="2.5" marker-end="url(#arrDM)" />
<line x1="380" y1="215" x2="260" y2="215" stroke="#1f618d" stroke-width="2.5" marker-end="url(#arrDM)" />
<text x="320" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1f618d">DM: opposite directions</text>
<line x1="450" y1="125" x2="570" y2="125" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arrCM)" />
<line x1="450" y1="215" x2="570" y2="215" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arrCM)" />
<text x="510" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c0392b">CM: same direction</text>
<line x1="30" y1="380" x2="770" y2="380" stroke="#7d6608" stroke-width="3" />
<text x="400" y="404" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Ground / chassis / shield (common-mode return path)</text>
<path d="M 570 215 C 600 215 620 300 620 380" fill="none" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrCM)" />
<path d="M 180 380 C 180 300 200 215 230 215" fill="none" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrCM)" />
<text x="400" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">CM current returns through parasitic capacitance and ground</text>
<text x="400" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">(large loop area, strong antenna behavior)</text>
</svg>

The same decomposition as a flow:

```mermaid
flowchart LR
    A["Conductor voltages V1, V2"] --> B["Differential mode<br/>VDM = V1 - V2"]
    A --> C["Common mode<br/>VCM = (V1 + V2) / 2"]
    B --> D["Carries intended signal<br/>Small loop, weak radiation"]
    C --> E["Unintended disturbance<br/>Large loop via ground/shield"]
    E --> F["Receiver CMRR rejects it<br/>if channel is balanced"]
    E --> G["Imbalance converts CM to DM<br/>appears as signal error"]
```

**Key Points**

- Any pair of conductor voltages is the sum of one DM and one CM component. They are independent in an ideal, perfectly balanced system.
- DM is where the information lives. CM is the dominant carrier of EMI energy.
- The two modes see different impedances: a cable's **differential impedance** (for example about 120 Ω for RS-485 and CAN, 100 Ω for Ethernet) differs from its **common-mode impedance** (typically tens to hundreds of ohms to ground, and strongly frequency dependent).

### 2. Sources of Each Noise Mode

#### 2.1 Differential-Mode Noise Sources

- **Magnetic field coupling into the signal loop.** A changing flux $\Phi$ through the area $A$ enclosed by the pair induces a series voltage $v = -d\Phi/dt$, which appears across the receiver as DM noise. Minimizing loop area (twisting the pair) reduces it.
- **Ripple and switching current from the same supply conductors.** Switching regulators and power converters generate DM currents at the switching frequency and harmonics on their input and output leads.
- **Crosstalk from adjacent pairs.** Coupling between pairs appears directly between the conductors of the victim pair.
- **Reflections and ringing.** Impedance discontinuities create signal-correlated DM distortion.
- **Mode-converted CM noise.** See Section 4.

#### 2.2 Common-Mode Noise Sources

- **High dv/dt switching nodes.** PWM motor drives and switch-mode power supplies drive displacement current through parasitic capacitance $C_p$ to ground:

$$I_{CM} = C_p\frac{dV}{dt}$$

Example: a drive output with 5 kV/µs edges and $C_p = 100\ \text{pF}$ to the motor frame produces $I_{CM} = 10^{-10}\times5\times10^{9} = 0.5\ \text{A}$ peak of common-mode current.

- **Ground potential differences (GPD).** Two grounded devices connected by a cable may sit at different potentials due to fault currents, return currents, or lightning. The cable then carries a CM voltage equal to the potential difference. Industrial plants commonly see volts to tens of volts at power frequency and its harmonics.
- **Radiated fields (RFI, EMI).** A uniform external electric field induces roughly the same voltage on both conductors, a purely CM disturbance.
- **Electrostatic discharge and surge.** Large, fast transients appear predominantly as CM on cables entering an enclosure.
- **Shield current.** Noise current flowing on a shield couples into the inner conductors via the shield's **transfer impedance** $Z_T$, appearing as nearly equal CM voltages on both conductors.

#### 2.3 Typical Frequency Ranges

| Mode | Typical dominant range | Notes |
| --- | --- | --- |
| DM | kHz to low MHz (supply ripple, switching harmonics) | Overlaps signal band of many fieldbuses, so it cannot be simply filtered out without affecting the signal |
| CM | Low MHz to a few hundred MHz | Often exceeds the signal bandwidth, so it can be filtered or choked without affecting the signal |

[Inference: These ranges are typical rules of thumb. Actual spectra depend on the source, cable, and layout.]

### 3. Impedance, Coupling, and the Role of Balance

#### 3.1 Why Balance Matters

A **balanced** channel has equal impedance from each conductor to ground (and to any other nearby conductor or reference). In a balanced channel, an external disturbance that couples equally into both conductors produces a pure CM voltage, which a differential receiver cancels.

Define the impedance imbalance of the two conductors to ground as $Z_1$ and $Z_2$. A CM source $V_{CM}$ driving the pair through $Z_1$ and $Z_2$ produces a DM voltage at the receiver of approximately:

$$V_{DM,induced} \approx V_{CM}\cdot\frac{|Z_1 - Z_2|}{Z_1 + Z_2 + Z_{in}}\quad\text{(order-of-magnitude, depends on topology)}$$

The exact expression depends on source and load topology. The key principle holds regardless: **DM noise from CM sources is proportional to the impedance imbalance.**

#### 3.2 Twisted Pair Behavior

Twisting reduces DM pickup from magnetic fields because successive loops have opposite polarity, so induced voltages cancel in adjacent twists. It also keeps both conductors at nearly the same average distance from any external source, so electric-field pickup is nearly pure CM.

- Tighter twist (more twists per meter) improves cancellation at higher frequencies.
- Twist uniformity matters. Untwisting near connectors, terminal blocks, and splices creates loop area and imbalance exactly where it hurts.

#### 3.3 Termination and Mode-Specific Impedance

A differential link is terminated with a resistor matching the differential characteristic impedance $Z_{0,diff}$ (for example 120 Ω for RS-485 or CAN). That termination does **nothing** for the common-mode path, which has a different characteristic impedance defined between the pair and ground.

- Poorly controlled CM impedance causes **CM reflections**, which radiate efficiently.
- Split termination (two resistors with a capacitor from the midpoint to ground) provides a CM termination path alongside the DM termination. A common CAN implementation uses two 60 Ω resistors with about 4.7 nF to ground at the midpoint.

[Inference: The 4.7 nF value is a widely used recommendation. Optimal values depend on bus speed and the specific transceiver, so verify against the transceiver datasheet.]

### 4. Mode Conversion

#### 4.1 Mechanism

**Mode conversion** is the transformation of energy between CM and DM. It occurs wherever the channel is asymmetric: unequal conductor-to-ground capacitance, unmatched resistors or terminations, mismatched driver output stages, asymmetrical connectors and PCB routing, or a stub on one conductor.

Two directions exist, and both matter:

- **CM-to-DM conversion (susceptibility):** external CM noise becomes DM noise at the receiver, corrupting the signal.
- **DM-to-CM conversion (emissions):** the intended signal becomes a CM current that radiates from the cable.

#### 4.2 Quantifying Conversion

Using mixed-mode S-parameters, with indices $d$ for differential and $c$ for common, the conversion terms are:

| Parameter | Meaning |
| --- | --- |
| $S_{dd21}$ | Differential-to-differential transmission (the wanted signal path) |
| $S_{cc21}$ | Common-to-common transmission |
| $S_{cd21}$ | Differential-to-common conversion at the far end (emission-related) |
| $S_{dc21}$ | Common-to-differential conversion at the far end (susceptibility-related) |

For balanced cables, the standards-based figures are **LCL** (longitudinal conversion loss) and **TCL** (transverse conversion loss), as well as **LCTL** and **ELTCTL** (equal-level transverse conversion transfer loss) for far-end conversion. All are expressed in dB, and higher values mean better balance:

$$TCL_{dB} = 20\log_{10}\left(\frac{V_{DM,applied}}{V_{CM,measured}}\right)$$



$$LCL_{dB} = 20\log_{10}\left(\frac{V_{CM,applied}}{V_{DM,measured}}\right)$$

Cat5e through Cat6A cable standards (TIA-568.2, ISO/IEC 11801) specify minimum TCL and ELTCTL as a function of frequency. Consult the current edition for numeric limits.

**Example:** a link with $LCL = 40\ \text{dB}$ converts $1\ \text{V}$ of CM noise into $10\ \text{mV}$ of DM noise. If the receiver threshold is $\pm200\ \text{mV}$, this is acceptable for the first volt of CM noise, but a 20 V CM transient converts to $200\ \text{mV}$ DM, right at the threshold.

#### 4.3 Practical Sources of Imbalance

- One conductor with a stub or an extra component (for example, a TVS diode or capacitor) that the other lacks.
- A bias or fail-safe network with mismatched resistors.
- Unequal conductor lengths on a PCB, or asymmetric routing around vias and connectors.
- Connector pin fields with unequal capacitance to the shell or neighboring pins.
- Mixing shielded and unshielded segments, or a damaged shield on part of the run.

**Key Points**

- Pure CM noise is harmless to a perfectly balanced differential receiver. Real problems appear because of mode conversion.
- Both susceptibility (CM-to-DM) and emissions (DM-to-CM) arise from the same imbalance, so improving balance helps both.
- Termination, component matching (1% or better), and symmetric layout are the first-order defenses.

### 5. Receiver Rejection: CMRR and Common-Mode Range

#### 5.1 Common-Mode Rejection Ratio

A differential amplifier or receiver has differential gain $A_d$ and common-mode gain $A_{cm}$:

$$CMRR_{dB} = 20\log_{10}\left(\frac{A_d}{A_{cm}}\right)$$

The effective output error due to a CM input $V_{CM}$ is equivalent to an input-referred DM error of:

$$V_{error} = \frac{V_{CM}}{CMRR_{linear}}$$

**Example:** a receiver with $CMRR = 60\ \text{dB}$ (linear 1000) and a 5 V CM disturbance produces an input-referred error of $5\ \text{mV}$.

CMRR is not constant: it degrades with frequency, because of parasitic capacitance and gain-bandwidth limits. Datasheets give CMRR at DC or a stated frequency, and a receiver specified at 80 dB DC may offer only 30 to 40 dB at several MHz [Inference: typical behavior, varies by device].

#### 5.2 Common-Mode Voltage Range

Receivers also have an absolute CM voltage limit. Beyond it, input stages saturate and the differential function fails regardless of CMRR.

| Interface | Receiver common-mode range (typical specification) |
| --- | --- |
| RS-485 (TIA/EIA-485) | −7 V to +12 V |
| RS-422 | Approximately ±7 V |
| CAN (ISO 11898-2) | About −2 V to +7 V for the standard transceiver, wider for many modern parts (for example −12 V to +12 V) |
| Ethernet (transformer-coupled) | Isolated by the magnetics, with typical 1500 V rms isolation rating of the transformer |

[Inference: Exact ranges vary by transceiver part. Check the specific datasheet.]

**Example:** two RS-485 nodes with a 15 V ground potential difference exceed the −7 V to +12 V range when the driver output sits at its common-mode level. The link fails or is intermittent no matter how good the CMRR is.

### 6. Measurement and Separation of Modes

#### 6.1 Oscilloscope Methods

- **Differential probe** measuring $V_1 - V_2$ yields $V_{DM}$ directly.
- **Two single-ended probes** referenced to chassis ground, measuring $V_1$ and $V_2$, then computing $V_{CM} = (V_1 + V_2)/2$ and $V_{DM} = V_1 - V_2$ with math channels. Use matched probes and cables, and keep the ground lead short to limit measurement error.
- A **current probe clamped around both conductors** (without the shield) reads $I_{CM}$ directly. Clamped around only one conductor, it reads that conductor's total current. Clamped around the whole cable including the shield, it reads the net current, which is near zero for a well-shielded cable carrying only signal and shield return current.

#### 6.2 EMC Emission Measurement

Conducted emission measurements use a **LISN** (line impedance stabilization network) and measure CM and DM components, often separately using a **noise separator** (a network of transformers that cancels one mode and passes the other). Radiated emission limits (for example CISPR 11, CISPR 32) are dominated by CM current on attached cables.

#### 6.3 Mixed-Mode S-Parameters

A four-port vector network analyzer (VNA) with balun-less mixed-mode conversion measures $S_{dd}$, $S_{cc}$, $S_{cd}$, and $S_{dc}$ matrices. This is the method used to characterize connectors, cables, PCB traces, and transceiver interfaces.

#### 6.4 Which Mode Is It? A Diagnostic Approach

```mermaid
flowchart TD
    A["Noise observed on link"] --> B["Measure V1 and V2 vs chassis"]
    B --> C{"Does noise appear equally on both?"}
    C -- "Yes, same polarity" --> D["Dominant common-mode noise"]
    C -- "No, opposite polarity" --> E["Dominant differential-mode noise"]
    D --> F{"Does DM error follow CM level?"}
    F -- "Yes" --> G["Mode conversion<br/>Check balance, termination, connectors, shield"]
    F -- "No" --> H["CM range exceeded or CMRR saturation<br/>Check ground potential, isolation"]
    E --> I["Check loop area, crosstalk, supply ripple, reflections"]
```

### 7. Suppression Techniques by Mode

#### 7.1 Techniques Targeting Common-Mode Noise

**Common-mode choke.** Two windings on one core carry DM current in opposite directions, so flux cancels and the choke shows near-zero impedance to DM. CM current flows in the same direction in both windings, adds flux in the core, and sees high impedance:

$$Z_{CM} \approx j\omega (L_{self} + M)\quad\text{(each winding with same-direction currents, simplified)}$$

For a well-coupled choke, DM impedance is set by the **leakage inductance**, which is small. Typical parts offer CM impedance from hundreds of ohms to several kilohms at 10 to 100 MHz [Inference: part-dependent].

Limits:

- Core saturation from large DM current or unbalanced current reduces CM impedance. Size the choke for the maximum DM current.
- Self-resonance limits high-frequency performance, due to winding capacitance.

**Ferrite cores and clamps.** Placed around the entire cable, they raise CM impedance of the cable without affecting DM signals, since DM currents cancel inside the core.

**Y-capacitors.** Capacitors from each conductor to chassis (or between pair midpoint and chassis) shunt high-frequency CM noise to ground. Safety standards limit their value on mains-connected circuits (leakage current), and on signal circuits their capacitance must not load the signal or breach isolation ratings.

**Shielding with 360° termination.** Shields intercept electric field coupling and, through shield current, reduce magnetic coupling. A pigtail termination adds inductance (approximately 10 nH/cm [Inference: rule of thumb]) and defeats high-frequency effectiveness.

**Galvanic isolation.** Transformers, optocouplers, capacitive and magnetic digital isolators, isolated RS-485 and CAN transceivers, and fiber-optic links remove the ground return path for CM current. Isolation barriers have parasitic capacitance (typically a few picofarads for digital isolators), so high dv/dt CM transients still couple across. The relevant specification is **CMTI** (common-mode transient immunity), expressed in kV/µs.

**Equipotential bonding.** A meshed, low-impedance bonding network reduces ground potential differences, so less CM voltage appears on the cable in the first place.

**Reduction at source.** Limit dv/dt with slew-rate control, sine or dv/dt filters on VFD outputs, and shielded symmetrical motor cable terminated 360° at both ends.

#### 7.2 Techniques Targeting Differential-Mode Noise

- **X-capacitors (across the pair)** and **LC or π filters** in series with supply lines attenuate DM ripple. They must stay well above the signal bandwidth in corner frequency.
- **Twisting and reducing loop area** limits magnetic pickup.
- **Differential-mode chokes** (or the leakage inductance of a CM choke) add series inductance to the DM path.
- **Proper termination** reduces reflections, which are signal-correlated DM distortion.
- **Segregation** from magnetic field sources such as motor cables, relay coils, and high-current busbars.
- **Digital methods:** CRC, forward error correction, retransmission, and filtering of digital bit streams (oversampling and majority voting) handle residual DM errors.

#### 7.3 Mode-Specific Filter Topology

A combined EMI filter handles both modes in stages:

```mermaid
flowchart LR
    IN["Line/Cable in"] --> CX1["X-capacitor<br/>(DM shunt)"]
    CX1 --> CMC["Common-mode choke<br/>(high Z for CM, low for DM)"]
    CMC --> CX2["X-capacitor<br/>(DM shunt)"]
    CX2 --> CY["Y-capacitors to chassis<br/>(CM shunt)"]
    CY --> OUT["Protected circuit"]
```

**Key Points**

- CM noise is suppressed with chokes, ferrites, Y-capacitors, shielding, isolation, and bonding. These raise impedance in the CM path or provide a low-impedance shunt without touching the DM signal.
- DM noise is suppressed with X-capacitors, LC filters, loop-area reduction, and termination. Because DM overlaps the signal band, filtering must be carefully designed.
- Filter component values must be matched between the two conductors, since mismatch converts CM to DM.

### 8. Mode Behavior in Industrial Communication Technologies

| Technology | Primary CM protection | Primary DM protection | Notes |
| --- | --- | --- | --- |
| RS-485 / Modbus RTU / PROFIBUS DP | CM range −7 V to +12 V, CMRR of the receiver, optional isolated transceiver, shield | Twisted pair, 120 Ω termination, fail-safe biasing | A third conductor (signal ground or reference) is often recommended to hold CM voltage inside the receiver's range [Inference: practice varies by vendor guidelines] |
| CAN / CANopen / DeviceNet | Wide-range CM transceivers, split termination, CM choke on the bus | Twisted pair, 120 Ω termination at both ends only | CM chokes on the CAN lines are common in automotive and industrial designs, selected to preserve edge timing |
| Industrial Ethernet (PROFINET, EtherNet/IP, EtherCAT) | Magnetics with CM chokes, 1.5 kV isolation, shielded cable with 360° termination | Twisted pair balance (TCL/LCL, ELTCTL), correct impedance | Magnetics and the Bob Smith termination (75 Ω resistors with 1 nF/2 kV capacitor to chassis on unused pairs) handle CM [Inference: implementation varies] |
| 4–20 mA / HART | Loop isolators, shielded twisted pair, input filters | Low input impedance (current mode) rejects capacitive pickup | HART's frequency-shift keying band can be disturbed by DM noise at 1200 to 2200 Hz |
| Fiber optic | Immune (no conductive path) | Immune | Receiver electronics still subject to shot and thermal noise |

Details of CM range, isolation ratings, and implementation vary by transceiver part and vendor. Always verify with the component datasheet.

### 9. Worked Examples

#### 9.1 Example: CM-to-DM Conversion Budget on an RS-485 Link

**Given**

- Ground potential difference between nodes: $V_{CM} = 4\ \text{V}$ at 50 Hz, plus a 10 V peak fast transient.
- Receiver CMRR at 50 Hz: 70 dB. Receiver CMRR at 5 MHz: 40 dB.
- Receiver sensitivity: ±200 mV.
- Cable and termination LCL: 50 dB at 1 MHz.

**Steps**

1. At 50 Hz, input-referred error from the receiver alone: $4/10^{70/20} = 4/3162 \approx 1.3\ \text{mV}$, negligible.
2. For the 10 V transient with energy near 5 MHz, receiver-only error: $10/10^{40/20} = 10/100 = 100\ \text{mV}$.
3. Channel conversion at 50 dB LCL: $10/10^{50/20} = 10/316 \approx 32\ \text{mV}$.
4. Combining errors conservatively as a worst-case sum: $\approx 132\ \text{mV}$, which is more than 60% of the 200 mV threshold, leaving little noise margin for a signal that is itself reduced by cable attenuation.

[Inference: Errors from different mechanisms may add in various ways depending on phase and topology. The simple sum is a conservative estimate.]

**Result:** the link is marginal during transients. Corrective actions are to add an isolated transceiver or a CM choke, improve bonding, and verify balance and termination.

#### 9.2 Example: Python Decomposition and CMRR Budget

```python
import math

def decompose(v1, v2):
    """Return (v_cm, v_dm) from the two conductor voltages."""
    v_cm = (v1 + v2) / 2.0
    v_dm = v1 - v2
    return v_cm, v_dm

def recompose(v_cm, v_dm):
    v1 = v_cm + v_dm / 2.0
    v2 = v_cm - v_dm / 2.0
    return v1, v2

def cmrr_error_v(v_cm, cmrr_db):
    """Input-referred error from CM voltage at a given CMRR (dB)."""
    return v_cm / (10 ** (cmrr_db / 20.0))

def conversion_error_v(v_cm, conv_loss_db):
    """DM voltage produced from CM via channel conversion loss (LCL, dB)."""
    return v_cm / (10 ** (conv_loss_db / 20.0))

def cm_current_from_dvdt(c_parasitic_f, dv_dt):
    """Displacement current I = C * dV/dt."""
    return c_parasitic_f * dv_dt

# Decomposition example: signal 2.0 V / 0.0 V with 3 V CM offset
v1, v2 = 3.0 + 1.0, 3.0 - 1.0
cm, dm = decompose(v1, v2)
print(f"V1={v1:.2f} V, V2={v2:.2f} V -> VCM={cm:.2f} V, VDM={dm:.2f} V")
print("Recomposed:", recompose(cm, dm))

# Receiver rejection
for f_label, cmrr in [("50 Hz", 70), ("5 MHz", 40)]:
    err = cmrr_error_v(10.0, cmrr)
    print(f"10 V CM at {f_label}, CMRR {cmrr} dB -> {err * 1e3:.1f} mV error")

# Channel conversion
print(f"10 V CM through 50 dB LCL -> {conversion_error_v(10.0, 50) * 1e3:.1f} mV DM")

# Source-side CM current
i = cm_current_from_dvdt(100e-12, 5e9)
print(f"CM current from 100 pF at 5 kV/us: {i:.2f} A")
```

**Output**

```text
V1=4.00 V, V2=2.00 V -> VCM=3.00 V, VDM=2.00 V
Recomposed: (4.0, 2.0)
10 V CM at 50 Hz, CMRR 70 dB -> 3.2 mV error
10 V CM at 5 MHz, CMRR 40 dB -> 100.0 mV error
10 V CM through 50 dB LCL -> 31.6 mV DM
CM current from 100 pF at 5 kV/us: 0.50 A
```

#### 9.3 Example: CM Choke Insertion Effect

A CM choke with 1 kΩ CM impedance at 30 MHz inserted into a cable path, in series with a CM loop of 100 Ω total impedance, reduces CM current by approximately:

$$\text{Attenuation} = 20\log_{10}\left(\frac{100 + 1000}{100}\right) \approx 20.8\ \text{dB}$$

[Inference: ideal series-impedance model, with resistive impedances. Real loops are reactive, and the choke's impedance is complex.] This reduction usually moves a failing radiated emission measurement within limit, and it leaves the DM signal essentially unaffected.

### 10. Design Checklist

| Area | Checks |
| --- | --- |
| Transceiver | CM voltage range covers worst-case ground potential difference. CMRR specified at the relevant frequencies. CMTI rating if isolated. |
| Layout | Symmetric routing, equal trace length, matched component values (≤1%), no one-sided stubs or components, continuous reference plane |
| Termination | Differential termination at both ends only. Optional split termination for CM. Fail-safe biasing applied once, not duplicated at multiple nodes. |
| Cable | Twisted pair, preserved twist to the terminal, shielded type where required, correct category for Ethernet, certified TCL/ELTCTL |
| Shield | 360° bonding, continuity across connectors and terminal blocks, grounding scheme consistent with the bonding network |
| Filtering | CM choke or ferrite sized for current and frequency. Y-capacitors within safety limits. DM filter corner above signal bandwidth. |
| Isolation | Isolated transceivers or fiber for long runs between separately grounded buildings or noisy equipment |
| Verification | Measure V1, V2, and CM current. Check error counters (CRC, FCS, CAN error frames). Perform conducted and radiated emission tests as needed. |

### 11. Common Pitfalls

- Assuming a differential receiver eliminates CM noise. It does not when the CM voltage exceeds the allowed range, when CMRR collapses at high frequency, or when imbalance converts CM to DM.
- Terminating only the differential path and ignoring CM impedance, which causes CM reflections and radiation.
- Using mismatched filter components on the two conductors. Mismatch introduces mode conversion.
- Selecting a CM choke on its DC specification. Its performance depends on frequency, current, and saturation.
- Grounding the shield with a pigtail, or only at one end where high-frequency protection is needed.
- Adding Y-capacitors that exceed leakage or isolation limits, or that couple CM noise across an isolation barrier.
- Treating a scope trace taken with a long probe ground lead as a true measurement of CM noise. The lead inductance distorts high-frequency readings.
- Daisy-chaining isolated and non-isolated RS-485 nodes without a reference conductor, so the CM voltage of the isolated section floats beyond the receiver range.

**Conclusion**

Common-mode and differential-mode noise are two independent ways energy appears on a multi-conductor link. Differential mode carries the signal and is vulnerable to loop-area magnetic pickup, crosstalk, ripple, and reflections, while common mode carries most EMI energy and is the main source of cable radiation and ground-potential-difference problems. A balanced channel rejects CM, but real links convert part of it to DM wherever imbalance exists, so symmetric layout, matched components, correct termination, and well-terminated shielded twisted-pair cabling are essential. Receiver CMRR and common-mode voltage range set the hard limits, and chokes, ferrites, Y-capacitors, shielding, isolation, and equipotential bonding extend them. Measuring V1, V2, and common-mode current separates the two modes and directs the corrective action.

**Related Topics**

- Differential Signaling and Balanced Line Drivers and Receivers
- Common-Mode Chokes and Ferrite Selection
- Mixed-Mode S-Parameters and Cable Balance (LCL, TCL, ELTCTL)
- Transmission Line Theory and CM/DM Characteristic Impedance
- Grounding, Bonding, and Shield Termination Practices
- Galvanic Isolation and Common-Mode Transient Immunity (CMTI)
- RS-485 Physical Layer: Biasing, Termination, and Reference Conductor
- CAN Bus Physical Layer: Split Termination and CM Chokes
- Industrial Ethernet Magnetics and Bob Smith Termination
- EMC Standards and Conducted/Radiated Emission Testing
- VFD Output Filtering (dv/dt and Sine Filters) and Motor Cable Practice
- Ground Loops and Ground Potential Difference Mitigation