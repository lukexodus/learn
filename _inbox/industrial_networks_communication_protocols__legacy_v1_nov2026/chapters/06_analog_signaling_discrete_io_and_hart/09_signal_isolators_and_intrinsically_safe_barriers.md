## Signal Isolators and Intrinsically Safe Barriers


### Overview

Industrial analog and discrete signals often travel through environments that are electrically hostile (ground potential differences, induced noise, surges, motor drive switching) or physically hazardous (flammable gases, vapors, or dusts). Two families of devices address these problems:

- **Signal isolators** provide **galvanic isolation**: no direct conductive path for current between the input, output, and (usually) power supply circuits. They break ground loops, reject common-mode voltages, protect I/O equipment from fault voltages, and often convert or condition the signal as well.
- **Intrinsically safe (IS) barriers** are **associated apparatus** installed in the safe area. They limit the voltage, current, and power delivered into a hazardous area so that no spark or hot surface can ignite the surrounding atmosphere, even under defined fault conditions. They come in two main forms: **Zener (shunt-diode) barriers** and **galvanic (isolated) barriers**.

The terms overlap in practice: a galvanic IS barrier is both an isolator and an energy limiter, while a standard (non-IS) isolator provides isolation only and must never be used to protect a hazardous-area circuit.

**Key Points**

- Galvanic isolation is a **functional** and **measurement-quality** tool. Intrinsic safety is a **certified explosion-protection** technique. Isolation alone does not make a circuit intrinsically safe.
- Zener barriers are inexpensive and fast but depend on a **high-integrity IS earth** and provide no isolation.
- Galvanic isolators need no IS earth, break ground loops, and typically support HART and line fault detection, at higher cost and power dissipation.
- Every IS loop must be verified using **entity parameters** ($U_o$, $I_o$, $P_o$, $C_o$, $L_o$ against $U_i$, $I_i$, $P_i$, $C_i$, $L_i$ plus cable values) taken from the certificates.
- A barrier's series resistance or output compliance directly affects the **loop voltage budget** and **HART** operation.

**Safety note:** This material is educational. Ratings, thresholds, and behavior vary by manufacturer, certificate, standard edition, and jurisdiction. Always follow the equipment certificates, the installation manuals, and the applicable local codes.

---

### Why Isolation Is Needed

#### Ground Loops and Common-Mode Voltage

Two points in a plant that are nominally "ground" are rarely at the same potential. Differences arise from fault currents, lightning, cathodic protection, large motor loads, and imperfect bonding, and can range from millivolts to tens of volts. When a signal circuit is connected to ground at two points, this potential difference drives a circulating current through the signal return path and appears as an error voltage.

For a single-ended voltage signal, the error is additive. For example, a $0.5\ \text{V}$ ground offset on a $0$–$10\ \text{V}$ input produces:

$$\text{Error} = \frac{0.5\ \text{V}}{10\ \text{V}} \times 100\ \% = 5\ \%\ \text{of span}$$

Current loops (4–20 mA) are more tolerant because a transmitter regulates current rather than voltage, but they are still vulnerable through common-mode voltage limits on the input stage, leakage paths, grounded sensors (such as grounded thermocouples), and loops that share a common return.

```mermaid
flowchart LR
    subgraph FIELD["Field Side - Ground Potential A"]
        TX["2-wire Transmitter"]
    end
    subgraph ISO["Signal Isolator"]
        IN["Input Circuit"] --- BARR["Galvanic Barrier: transformer, optocoupler or capacitive"] --- OUT["Output Circuit"]
    end
    subgraph CTRL["Control Side - Ground Potential B"]
        AI["PLC Analog Input"]
    end
    TX --> IN
    OUT --> AI
```

Because no conductive path crosses the barrier, the potential difference between Ground A and Ground B drops across the isolation barrier instead of driving current through the signal path.

#### Benefits of Isolation

| Benefit | Explanation |
| --- | --- |
| Ground loop elimination | Breaks the conductive path between grounds |
| Common-mode rejection | Rejects high common-mode voltages (often hundreds of volts) and fast transients |
| Equipment protection | Limits fault energy (miswiring to 230 V, surges) from reaching the PLC or DCS |
| Operator safety | Separates hazardous voltages from low-voltage controls |
| Signal conditioning | Level shifting, scaling, linearization, and conversion (mA to V, thermocouple to mA) |
| Channel independence | Prevents faults or ground shifts on one channel from corrupting another |
| Signal sharing | Splits one signal to several consumers without loading interaction |

#### Galvanic Isolation Methods

| Method | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Transformer (magnetic) | Modulated signal or power coupled through windings | Efficient power transfer, high isolation, good CMTI | Larger, requires modulation and demodulation |
| Optocoupler | LED and photodetector across an insulating gap | Established, low cost, high isolation | LED aging and temperature drift in analog use; usually used for digital or feedback-linearized paths |
| Capacitive (digital isolator) | High-frequency signal across an insulating dielectric | Fast, high CMTI, long life | Signal is digitized; needs supply on both sides |
| Magnetic on-chip (microtransformer / GMR) | Planar coils or magneto-resistive sensing across insulation | Compact, fast, high CMTI | Needs digital encoding |
| Electromechanical relay | Contacts operated by a coil | Complete separation, handles various loads | Wear, slower, contact bounce |

Isolated power for the field-side circuitry is typically supplied by a small **isolated DC-DC converter**, which has its own transformer.

```mermaid
flowchart LR
    SIG["Input Signal"] --> COND["Input Conditioning and Modulator"]
    COND --> COUPLE["Isolation Coupling Element"]
    COUPLE --> DEMOD["Demodulator and Output Stage"]
    DEMOD --> OUTSIG["Output Signal"]
    PWR["Auxiliary Supply 24 V DC"] --> DCDC["Isolated DC-DC Converter"]
    DCDC --> COND
    DCDC --> DEMOD
```

This arrangement is called a **three-port** isolator (input, output, power), with all three galvanically separated. Some devices provide only **two-port** isolation, with power drawn from the signal loop.

#### Isolation Ratings and Terminology

| Term | Meaning |
| --- | --- |
| **Working (rated) voltage** | Maximum continuous voltage the insulation is designed to withstand between circuits |
| **Test voltage** | Short-duration dielectric test (commonly 1 minute AC, such as 1.5 kV, 2.5 kV, or 4 kV). This is not a continuous rating |
| **Impulse withstand** | Surge capability for transients (for example, $1.2/50\ \mu\text{s}$ waveform) |
| **Clearance** | Shortest air distance between conductive parts |
| **Creepage** | Shortest path along an insulating surface between conductive parts |
| **Functional isolation** | Sufficient for correct operation only |
| **Basic / Reinforced isolation** | Protection against electric shock (reinforced is equivalent to double insulation) |
| **CMTI** | Common-mode transient immunity (V/µs) |
| **Um** | Maximum voltage that may be applied to the non-IS terminals of associated apparatus without invalidating intrinsic safety (commonly 250 V) |

Clearance, creepage, and insulation requirements are governed by standards such as IEC 60664-1 and IEC 61010-1, depending on the product category.

---

### Signal Isolator Types and Applications

| Type | Powering | Typical Function |
| --- | --- | --- |
| **Loop-powered isolator (2-wire)** | Draws power from the input signal loop | Isolates a 4–20 mA signal without a separate supply, at the cost of an input voltage drop (typically a few volts, model-dependent) |
| **Active isolator (4-wire)** | Separate auxiliary supply | Isolates, scales, or converts mA and V signals with fewer loop-voltage restrictions |
| **Transmitter power supply / repeater supply** | Auxiliary supply | Powers a 2-wire transmitter, isolates, and re-outputs 4–20 mA, often with HART |
| **Signal converter** | Auxiliary supply | mA to V, V to mA, unipolar to bipolar, range scaling |
| **Temperature isolator / transmitter** | Auxiliary supply or loop | Accepts thermocouples, RTDs, potentiometers, linearizes, outputs 4–20 mA |
| **Trip amplifier / limit alarm** | Auxiliary supply | Compares an analog signal with setpoints and drives relays |
| **Frequency / pulse converter** | Auxiliary supply | Isolates and converts pulse signals (flow meters, tachometers) |
| **Signal splitter** | Auxiliary supply | Duplicates one input to two or more isolated outputs |
| **Isolating switch amplifier** | Auxiliary supply | Isolates discrete contacts or NAMUR sensors onto relay or transistor outputs |
| **Solenoid driver** | Auxiliary supply | Isolated discrete output to valves and alarms |

#### Key Specifications

- **Accuracy and linearity:** commonly 0.05 % to 0.25 % of span for analog isolators (device-dependent).
- **Temperature drift:** often expressed in %/K or ppm/K.
- **Response time:** analog-modulated designs are fast, whereas designs that digitize the signal (an ADC followed by a DAC) add latency. Latencies on the order of milliseconds to tens of milliseconds are common [Inference: vendor-dependent; check each datasheet].
- **Bandwidth:** determines whether a HART signal passes transparently.
- **Input/output compliance:** maximum load for current outputs; minimum source voltage for current inputs.
- **Isolation rating:** test and working voltages, channel-to-channel isolation.
- **Fault signaling:** behavior on sensor break (upscale, downscale, or hold), and pass-through of out-of-range current.
- **Safety approvals:** CE, UL, ATEX/IECEx for IS versions, and SIL capability data where applicable.

**Key Points**

- A **loop-powered isolator's voltage drop** must be included in the loop voltage budget.
- A latency-sensitive loop (fast pressure or flow control) may need a low-latency analog isolator.
- Isolators that digitize and filter the signal may suppress the HART FSK modulation unless they explicitly state HART transparency.

---

### Hazardous Areas and Explosion Protection

#### Area Classification

Explosion-risk locations are classified by how likely an explosive atmosphere is to be present.

| Zone (IEC / ATEX) | Atmosphere | Commonly Cited Presence | Minimum Equipment Protection Level |
| --- | --- | --- | --- |
| **Zone 0** | Gas, vapor, mist | Continuous or long periods (typically over 1000 h/year) | Ga |
| **Zone 1** | Gas, vapor, mist | Likely occasionally in normal operation (about 10–1000 h/year) | Gb |
| **Zone 2** | Gas, vapor, mist | Not likely; short duration (under about 10 h/year) | Gc |
| **Zone 20** | Combustible dust | Continuous or long periods | Da |
| **Zone 21** | Combustible dust | Likely occasionally | Db |
| **Zone 22** | Combustible dust | Not likely; short duration | Dc |

North American practice (NEC / CEC) uses **Class / Division**: Class I (gases and vapors), Class II (combustible dust), Class III (fibers), with **Division 1** (hazard present under normal conditions) and **Division 2** (only under abnormal conditions). NEC also permits the Zone system for Class I. Approximate equivalence is Division 1 ≈ Zones 0 and 1, and Division 2 ≈ Zone 2, though the systems are not identical.

#### Gas Groups and Temperature Classes

| IEC Group | Representative Gas | NEC Group | Relative Ignition Sensitivity |
| --- | --- | --- | --- |
| IIA | Propane | D | Least sensitive |
| IIB | Ethylene | C | Intermediate |
| IIC | Hydrogen, acetylene | B (hydrogen), A (acetylene) | Most sensitive (lowest energy limits) |

| Temperature Class | Maximum Surface Temperature |
| --- | --- |
| T1 | 450 °C |
| T2 | 300 °C |
| T3 | 200 °C |
| T4 | 135 °C |
| T5 | 100 °C |
| T6 | 85 °C |

The field device's temperature class must be below the auto-ignition temperature of the process gas.

#### Types of Protection (Overview)

| Code | Technique | Principle |
| --- | --- | --- |
| Ex d | Flameproof enclosure | Contain an internal explosion and prevent propagation |
| Ex e | Increased safety | Prevent arcs, sparks, and excessive temperature |
| Ex p | Pressurization | Keep protective gas in the enclosure |
| Ex i | **Intrinsic safety** | **Limit electrical energy below ignition level** |
| Ex n / ec | Non-sparking | Zone 2 equipment without ignition sources in normal operation |
| Ex m | Encapsulation | Embed ignition sources in compound |
| Ex t | Dust protection by enclosure | Dust-tight enclosure and surface temperature limits |

Intrinsic safety is unique in that it limits energy in the **circuit** rather than hardening the enclosure. This allows live work in the hazardous area under many circumstances (subject to site rules) and lightweight, low-cost field devices.

#### Equipment Marking Example

A typical field device marking:



```
II 1 G Ex ia IIC T4 Ga
```

| Element | Meaning |
| --- | --- |
| II | Equipment group for surface industries (gas and dust) |
| 1 G | ATEX Category 1, gas atmospheres |
| Ex ia | Intrinsic safety, level of protection "ia" |
| IIC | Suitable for gas group IIC (and IIB, IIA) |
| T4 | Temperature class, maximum surface temperature 135 °C |
| Ga | Equipment Protection Level for Zone 0 |

Associated apparatus (the barrier) has the Ex symbol in **square brackets**, indicating it is installed in the safe area but connects to IS circuits:



```
II (1) G [Ex ia Ga] IIC
```

North American example: `Class I, Division 1, Groups A–D` or `Class I, Zone 0, AEx ia IIC T4`.

---

### Intrinsic Safety Principles

#### Ignition Mechanisms and Energy Limiting

An electrical circuit can ignite a flammable atmosphere in three ways: **capacitive sparks**, **inductive (break) sparks or arcs**, and **hot surfaces**. IS design limits each:

- **Voltage** limits capacitive discharge capability.
- **Current** limits the energy of an inductive break spark and heating.
- **Power** limits component and surface temperatures.
- **Stored energy** in capacitors and inductors is bounded:

$$E_C = \tfrac{1}{2} C U^2 \qquad\qquad E_L = \tfrac{1}{2} L I^2$$

**Example**

For a barrier with $U_o = 28\ \text{V}$, $I_o = 93\ \text{mA}$, $C_o = 83\ \text{nF}$, and $L_o = 3\ \text{mH}$:

$$E_C = \tfrac{1}{2}(83\times10^{-9})(28)^2 \approx 32.5\ \mu\text{J}$$



$$E_L = \tfrac{1}{2}(3\times10^{-3})(0.093)^2 \approx 13.0\ \mu\text{J}$$

These energies illustrate scale only. Actual permitted values are derived from standardized **ignition curves** (spark-test apparatus results) with safety factors, because only part of the stored energy is delivered to an effective ignition spark. They must not be compared directly with a gas's minimum ignition energy.

#### Levels of Protection

| Level | Zone Suitability | Fault Tolerance |
| --- | --- | --- |
| **ia** | Zone 0, 1, 2 | Remains safe with up to two countable faults, safety factor 1.5 applied |
| **ib** | Zone 1, 2 | Remains safe with one countable fault, safety factor 1.5 applied |
| **ic** | Zone 2 | Safe in normal operation (no fault countable) |

Note that for associated apparatus (the barrier), the level of protection must be at least as high as required for the circuit. A barrier marked `[Ex ia]` can serve a Zone 0 device, and a `[Ex ib]` barrier cannot.

#### Simple Apparatus

Passive devices that neither generate nor store significant energy need no separate certification when used in an IS circuit, provided the circuit is certified overall. Examples include switches, thermocouples, RTDs, and passive junction boxes. Typical limits are that they do not generate more than $1.5\ \text{V}$, $100\ \text{mA}$, or $25\ \text{mW}$, and that any stored energy from capacitance or inductance is accounted for. The temperature class and installation requirements still apply.

#### Entity Parameters and Compatibility Rules

| Symbol | Associated Apparatus (Barrier) | Field Device |
| --- | --- | --- |
| Voltage | $U_o$ (maximum output voltage, also $V_{oc}$) | $U_i$ (maximum input voltage, also $V_{max}$) |
| Current | $I_o$ (maximum output current, also $I_{sc}$) | $I_i$ (maximum input current) |
| Power | $P_o$ (maximum output power) | $P_i$ (maximum input power) |
| Capacitance | $C_o$ (maximum external capacitance) | $C_i$ (internal capacitance) |
| Inductance | $L_o$ (maximum external inductance) | $L_i$ (internal inductance) |

The loop is acceptable only when all of the following hold:

$$U_o \le U_i, \qquad I_o \le I_i, \qquad P_o \le P_i$$



$$C_o \ge C_i + C_{cable}, \qquad L_o \ge L_i + L_{cable}$$

An alternative inductance check uses the ratio $L/R$ when $L_o$ is insufficient for the whole loop (valid only if stated on the certificate):

$$\left(\frac{L}{R}\right)_{cable} \le \left(\frac{L_o}{R_o}\right)$$

For a **linear resistance-limited** source (a standard 28 V / 300 Ω Zener barrier), the maximum output power is based on matched load conditions:

$$P_o = \frac{U_o I_o}{4}$$

When $C_i$ and $L_i$ are both significant, some certificates require reduced simultaneous values of $C_o$ and $L_o$. Follow the wording of the certificate.

#### Cable Parameters

- Use manufacturer values for capacitance and inductance per unit length. Capacitance is typically $100$–$200\ \text{pF/m}$ and inductance roughly $0.6$–$1\ \mu\text{H/m}$ for common instrumentation cable.
- If the values are unknown, IEC 60079-14 permits default assumptions of $200\ \text{pF/m}$ and $1\ \mu\text{H/m}$ (edition-dependent; confirm in the current standard).
- Cable length is often **capacitance-limited**: $L_{max,C} = \dfrac{C_o - C_i}{c'}$ where $c'$ is capacitance per meter.

**Example**

Entity verification in Python for a transmitter on a barrier (illustrative values, not from any real certificate):

```python
from dataclasses import dataclass

@dataclass
class AssociatedApparatus:
    uo: float  # V
    io: float  # A
    po: float  # W
    co: float  # F
    lo: float  # H

@dataclass
class FieldDevice:
    ui: float  # V
    ii: float  # A
    pi: float  # W
    ci: float  # F
    li: float  # H

def check_entity(app, dev, length_m, c_per_m=200e-12, l_per_m=1e-6):
    c_cable = c_per_m * length_m
    l_cable = l_per_m * length_m
    checks = {
        "Uo <= Ui": app.uo <= dev.ui,
        "Io <= Ii": app.io <= dev.ii,
        "Po <= Pi": app.po <= dev.pi,
        "Co >= Ci + Ccable": app.co >= dev.ci + c_cable,
        "Lo >= Li + Lcable": app.lo >= dev.li + l_cable,
    }
    max_len_c = (app.co - dev.ci) / c_per_m
    max_len_l = (app.lo - dev.li) / l_per_m
    return checks, min(max_len_c, max_len_l)

barrier = AssociatedApparatus(uo=28.0, io=0.093, po=0.65, co=83e-9, lo=3.0e-3)
tx = FieldDevice(ui=30.0, ii=0.100, pi=0.75, ci=8e-9, li=100e-6)

for length in (500, 300):
    checks, max_len = check_entity(barrier, tx, length)
    print(f"Cable length: {length} m")
    for name, ok in checks.items():
        print(f"  {name:<20} {'PASS' if ok else 'FAIL'}")
    print(f"  Max length (C/L limited): {max_len:.0f} m")
```

**Output**



```
Cable length: 500 m
  Uo <= Ui             PASS
  Io <= Ii             PASS
  Po <= Pi             PASS
  Co >= Ci + Ccable    FAIL
  Lo >= Li + Lcable    PASS
  Max length (C/L limited): 375 m
Cable length: 300 m
  Uo <= Ui             PASS
  Io <= Ii             PASS
  Po <= Pi             PASS
  Co >= Ci + Ccable    PASS
  Lo >= Li + Lcable    PASS
  Max length (C/L limited): 375 m
```

At 500 m, the cable adds $100\ \text{nF}$, so total capacitance ($108\ \text{nF}$) exceeds $C_o = 83\ \text{nF}$. Remedies include shortening the cable, using lower-capacitance cable, or selecting a barrier with a higher $C_o$ (for example, certified for gas group IIB instead of IIC, if the application permits).

---

### Intrinsically Safe Barriers

```mermaid
flowchart LR
    subgraph SAFE["Safe Area"]
        PLC["PLC or DCS Input / Output Module"]
        PS["24 V DC Supply"]
    end
    subgraph BARRIER["Associated Apparatus"]
        B["Zener Barrier or Galvanic Isolator"]
    end
    subgraph HAZ["Hazardous Area Zone 0 / 1 / 2"]
        FD["IS Field Device or Simple Apparatus"]
    end
    PS --> B
    PLC <--> B
    B <-->|"IS cable with Co and Lo limits"| FD
```

#### Zener (Shunt-Diode) Barriers

A Zener barrier is a passive network placed between the safe-area wiring and the hazardous-area wiring.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" role="img" aria-label="Zener barrier internal structure (svg_diagram)" font-family="sans-serif" font-size="12" fill="none" stroke="currentColor" stroke-width="2">
<title>Zener Barrier Internal Structure (svg_diagram)</title>
<text x="350" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor" stroke="none">Zener Barrier Internal Structure (svg_diagram)</text>
<text x="60" y="88" text-anchor="middle" fill="currentColor" stroke="none">Safe area</text>
<text x="620" y="88" text-anchor="middle" fill="currentColor" stroke="none">Hazardous area</text>
<rect x="100" y="55" width="480" height="240" rx="8" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="340" y="76" text-anchor="middle" fill="currentColor" stroke="none">Barrier (associated apparatus)</text>
<circle cx="60" cy="120" r="5" />
<circle cx="620" cy="120" r="5" />
<circle cx="60" cy="270" r="5" />
<circle cx="620" cy="270" r="5" />
<line x1="65" y1="120" x2="110" y2="120" />
<rect x="110" y="108" width="50" height="24" />
<text x="135" y="100" text-anchor="middle" fill="currentColor" stroke="none">Fuse</text>
<line x1="160" y1="120" x2="330" y2="120" />
<rect x="330" y="108" width="70" height="24" />
<text x="365" y="100" text-anchor="middle" fill="currentColor" stroke="none">Resistor R</text>
<line x1="400" y1="120" x2="615" y2="120" />
<circle cx="215" cy="120" r="3" fill="currentColor" />
<circle cx="265" cy="120" r="3" fill="currentColor" />
<line x1="215" y1="120" x2="215" y2="165" />
<path d="M199 171 L203 165 L227 165 L231 159" />
<polygon points="203,190 227,190 215,165" />
<line x1="215" y1="190" x2="215" y2="270" />
<line x1="265" y1="120" x2="265" y2="165" />
<path d="M249 171 L253 165 L277 165 L281 159" />
<polygon points="253,190 277,190 265,165" />
<line x1="265" y1="190" x2="265" y2="270" />
<text x="290" y="218" fill="currentColor" stroke="none">Redundant Zener diodes</text>
<text x="290" y="234" fill="currentColor" stroke="none">(clamp voltage to Uo)</text>
<text x="415" y="160" fill="currentColor" stroke="none">R limits Io = Uo / R</text>
<line x1="65" y1="270" x2="615" y2="270" />
<circle cx="215" cy="270" r="3" fill="currentColor" />
<circle cx="265" cy="270" r="3" fill="currentColor" />
<circle cx="335" cy="270" r="3" fill="currentColor" />
<text x="430" y="262" fill="currentColor" stroke="none">Common return rail</text>
<line x1="335" y1="270" x2="335" y2="322" />
<line x1="320" y1="322" x2="350" y2="322" />
<line x1="326" y1="329" x2="344" y2="329" />
<line x1="332" y1="336" x2="338" y2="336" />
<text x="335" y="358" text-anchor="middle" fill="currentColor" stroke="none">IS earth connection</text>
</svg>

**Operation**

1. **Normal operation:** The signal passes through the fuse and series resistor with a small voltage drop. The Zener diodes do not conduct, since the working voltage is below their breakdown voltage.
2. **Overvoltage on the safe side (up to $U_m$):** The Zener diodes conduct and clamp the voltage on the hazardous side to approximately $U_o$.
3. **Sustained fault:** Heavy Zener current blows the fuse, which protects the diodes and permanently disconnects the circuit.
4. **Short circuit on the hazardous side:** The series resistor limits current to approximately $I_o = U_o / R$.

**Example**

For a barrier with $U_o = 28\ \text{V}$ and $R = 300\ \Omega$:

$$I_o = \frac{28}{300} \approx 93\ \text{mA}, \qquad P_o = \frac{28 \times 0.093}{4} \approx 0.65\ \text{W}$$

**Characteristics and Limitations**

- Requires a **high-integrity IS earth**, typically with a total resistance of $1\ \Omega$ or less to the plant equipotential bonding system (redundant connections are common, and conductor sizes and rules vary by code and certificate). A degraded earth removes protection.
- Provides **no galvanic isolation**; a ground potential difference between zones can still drive errors and the IS earth carries fault current.
- The series resistance (often about $300\ \Omega$ to $340\ \Omega$ including the fuse) reduces the voltage available to the field device.
- Leakage through the Zener diodes rises as supply voltage approaches the breakdown knee, so the maximum working voltage must exceed the supply.
- Variants exist for positive, negative, and AC polarity, as well as for different signal types.
- The fuse cannot be replaced in the field; a blown barrier is replaced as a unit.

#### Galvanic Isolators (Isolated Barriers)

A galvanic isolator combines intrinsic-safety energy limiting with true galvanic isolation (transformer, optocoupler, or equivalent) between the IS circuit, the non-IS circuit, and the supply.

**Characteristics**

- **No IS earth required.** The IS circuit floats, so the earthing requirement is removed (functional shield earthing is still considered).
- **Ground loop immunity** between the hazardous and safe areas.
- Typically offers **higher available voltage** to the field device (for a 4–20 mA transmitter, often around 16 V or more at 20 mA, model-dependent), reducing loop budget pressure.
- Usually provides **line fault detection** (open or short circuit), configurable fault outputs, and HART transparency.
- Requires an auxiliary supply (commonly 24 V DC), often distributed through a **power rail** on DIN-rail termination boards, with a common fault bus for diagnostics.
- Dissipates more heat and costs more per channel than a Zener barrier.
- Can use the same signal-conditioning functions as non-IS isolators (scaling, TC/RTD conversion, repeaters).

#### Comparison of Barrier Technologies

| Criterion | Zener Barrier | Galvanic Isolator |
| --- | --- | --- |
| Galvanic isolation | None | Yes (three-port) |
| IS earth required | **Yes** (high integrity) | No |
| Ground loop protection | No | Yes |
| Cost per channel | Low | Higher |
| Power dissipation | Low (passive) | Higher (active) |
| Series voltage drop | High (resistor, ~300+ Ω) | Low or compensated |
| Accuracy and linearity | Excellent (passive, only leakage error) | Very good (adds conversion error) |
| HART support | Passes HART if the loop resistance is correct | Supported, device-dependent |
| Line fault detection | Generally none | Common |
| Signal conditioning | None | Available |
| Density and wiring | Compact, simple | Higher density with termination boards, but needs power |
| Typical use | Simple loops, low cost, existing installations | Modern installations, mixed signals, difficult grounds |

```mermaid
flowchart TD
    A["Connect field device to control system"] --> B{"Device in hazardous area?"}
    B -- "No" --> C{"Ground loop, noise or signal conversion issue?"}
    C -- "Yes" --> D["Use non-IS signal isolator"]
    C -- "No" --> E["Direct connection with proper grounding and shielding"]
    B -- "Yes" --> F{"High-integrity IS earth available?"}
    F -- "No" --> G["Use galvanic isolator"]
    F -- "Yes" --> H{"Need HART diagnostics, ground loop immunity or signal conditioning?"}
    H -- "Yes" --> G
    H -- "No" --> J["Zener barrier acceptable"]
    G --> K["Verify entity parameters, loop voltage budget and certificates"]
    J --> K
```

---

### Signal-Specific Implementations

#### 4–20 mA Loops and the Voltage Budget

A 2-wire transmitter is powered from the loop. The supply must provide enough voltage to cover the transmitter's minimum operating voltage plus all voltage drops at the maximum loop current:

$$V_{supply,min} \ge V_{tx,min} + I_{max}\left(R_{barrier} + R_{cable} + R_{load}\right)$$

The 4–20 mA current loop uses 4 mA as a "live zero" so that a broken wire (0 mA) is distinguishable from a valid low signal. NAMUR NE43 defines valid measurement values as roughly $3.8$–$20.5\ \text{mA}$, with failure signaling below $3.6\ \text{mA}$ or above $21\ \text{mA}$. Budgets therefore use a maximum current above 20 mA.

**Example**

Assume $V_{tx,min} = 10.5\ \text{V}$, $R_{cable} = 40\ \Omega$, and a supply of $24\ \text{V}$ nominal ($21.6\ \text{V}$ at $-10\ \%$).

| Case | Loop Resistance | $I_{max}$ | $V_{required}$ | Margin at 24 V |
| --- | --- | --- | --- | --- |
| Zener barrier ($340\ \Omega$), $250\ \Omega$ receiver | $630\ \Omega$ | 22 mA | $10.5 + 13.86 = 24.36\ \text{V}$ | $-0.36\ \text{V}$ (fails) |
| Zener barrier, $250\ \Omega$ receiver | $630\ \Omega$ | 20 mA | $10.5 + 12.60 = 23.10\ \text{V}$ | $+0.90\ \text{V}$ (thin; fails at 21.6 V) |
| Zener barrier, $100\ \Omega$ receiver | $480\ \Omega$ | 22 mA | $10.5 + 10.56 = 21.06\ \text{V}$ | $+2.94\ \text{V}$ |
| Galvanic repeater supply ($\ge 16\ \text{V}$ at 20 mA) | Cable only | 20 mA | $10.5 + 0.8 = 11.3\ \text{V}$ | $+4.7\ \text{V}$ (on 16 V available) |

The Zener barrier loop is marginal with a $250\ \Omega$ receiver on a $24\ \text{V}$ supply. Typical remedies are a lower-resistance receiver, a transmitter with lower minimum voltage, a supply voltage within the barrier's working limits, or a galvanic isolator. For HART communication, a minimum loop resistance (about $230\ \Omega$) is required, which conflicts with the use of very low receiver resistance unless the barrier's own series resistance is counted or the isolator supplies the required impedance.

#### HART Through Barriers and Isolators

HART (Highway Addressable Remote Transducer) superimposes a frequency-shift-keyed digital signal (1200 Hz and 2200 Hz, about 0.5 mA peak-to-peak) on the 4–20 mA loop. For correct HART operation through IS barriers and isolators:

- Use **HART-transparent** isolators or barriers; some standard analog isolators filter out the FSK signal.
- Maintain a total loop resistance within the HART physical-layer limits (commonly cited as about $230$–$1100\ \Omega$), and keep total loop capacitance within limits so the signal is not attenuated.
- Verify the barrier's series impedance, capacitance, and inductance in its HART specification.
- A HART handheld communicator used in the hazardous area must itself be IS certified, and its entity parameters ($C_i$, $L_i$) must be included in the loop analysis.
- Maximum cable lengths for HART may be shorter than for pure analog operation because of capacitance.

#### Analog Outputs to IS Valve Positioners

Isolating drivers supply a 4–20 mA output to current-to-pressure (I/P) converters and positioners in the hazardous area. Key checks are the driver's **output compliance** (maximum load resistance at 20 mA) against the positioner's load voltage and cable resistance, HART pass-through in both directions, and entity matching of the positioner.

#### Discrete Signals: NAMUR Sensors and Switch Contacts

NAMUR sensors (per EN 60947-5-6) are two-wire proximity sensors powered from a nominal $8.2\ \text{V}$ source with $1\ \text{k}\Omega$ internal resistance. The sensor's current changes with target state, and the isolator interprets current ranges. Typical interpretations (vendor-dependent):

| Condition | Approximate Current | Interpretation |
| --- | --- | --- |
| Open circuit (wire break) | Below about 0.1 mA | Line fault |
| Target present / absent (low state) | Below about 1.2 mA | Output OFF |
| Hysteresis band | About 1.2 to 2.1 mA | Undefined (switching threshold) |
| Target absent / present (high state) | Above about 2.1 mA | Output ON |
| Short circuit | Above about 6 mA | Line fault |

For a **mechanical contact** to support line fault detection, a resistor network is added at the contact: typically $1\ \text{k}\Omega$ in series with the contact and $10\ \text{k}\Omega$ across it.

**Example**

With the $8.2\ \text{V}$, $1\ \text{k}\Omega$ source and the typical contact network:

| State | Total Circuit Resistance | Current |
| --- | --- | --- |
| Contact closed | $1 + 1 = 2\ \text{k}\Omega$ | $\approx 4.1\ \text{mA}$ |
| Contact open | $1 + 1 + 10 = 12\ \text{k}\Omega$ | $\approx 0.68\ \text{mA}$ |
| Wire break | Infinite | $\approx 0\ \text{mA}$ |
| Short circuit | $1\ \text{k}\Omega$ | $\approx 8.2\ \text{mA}$ |

All four states land in distinct current ranges, so the isolator can distinguish normal states from wiring faults.

**Solenoid valves and alarms** in the hazardous area must be IS-rated with low power consumption (matching the barrier's $U_o$, $I_o$, $P_o$), and the driver must deliver enough current to actuate them.

#### Temperature Inputs (Thermocouple and RTD)

Temperature isolators and IS-rated temperature transmitters condition thermocouples (with cold-junction compensation) and RTDs (with lead-resistance compensation, in 2-, 3-, or 4-wire configuration). Thermocouples and RTDs are typically **simple apparatus** when used alone. Sensor break detection normally drives the output upscale or downscale according to NAMUR NE43.

#### Fieldbus: FISCO and FNICO

For digital fieldbuses (FOUNDATION Fieldbus H1 and PROFIBUS PA, which use the 31.25 kbit/s Manchester-coded physical layer), the **FISCO** model (Fieldbus Intrinsically Safe Concept, IEC 60079-27) simplifies verification. Instead of calculating cable $C$ and $L$ for each device, it constrains the power supply output, the cable parameter ranges, and the device parameters.

| Parameter | Typical FISCO Limit (IIC) |
| --- | --- |
| Supply output voltage $U_o$ | $\le 17.5\ \text{V}$ |
| Supply output current $I_o$ | $\le 360\ \text{mA}$ |
| Supply output power $P_o$ | $\le 2.52\ \text{W}$ |
| Cable resistance | $15$–$150\ \Omega/\text{km}$ |
| Cable inductance | $0.4$–$1\ \text{mH/km}$ |
| Cable capacitance | $45$–$200\ \text{nF/km}$ |
| Segment length (trunk and spurs) | up to about 1000 m for IIC (greater for IIB) |
| Spur length | up to about 60 m |
| Device $C_i$, $L_i$ | $\le 5\ \text{nF}$, $\le 10\ \mu\text{H}$ |

These are representative values; verify them against the current edition of the standard and the device certificates. **FNICO** is the corresponding concept for Zone 2 (Ex ic). The sum of device operating currents must not exceed the supply's output current capability, which limits the device count on an IS segment.

---

### Installation and Wiring Practices

**Segregation and Identification**

- Keep IS and non-IS wiring physically separate. Maintain at least **50 mm** between bare terminals of IS and non-IS circuits, or use a grounded partition (IEC 60079-14; confirm current requirements).
- Use the distinctive **light blue** color for IS terminals and cable sheaths where the standard or local practice requires it, and label IS enclosures clearly.
- Route IS cables separately from power cables. Where IS and non-IS circuits share a multicore cable, use cable types and insulation levels that satisfy IEC 60079-14.

**Earthing and Shields**

- For Zener barriers, provide a dedicated, low-resistance **IS earth** connected to the plant equipotential bonding system. Verify and periodically test its resistance.
- Galvanic isolators do not need an IS earth, but instrument shields and cabinet earthing still follow site rules.
- Shield earthing is commonly done at one point (usually the safe area) to prevent ground loops, unless good equipotential bonding along the route permits both ends. Follow IEC 60079-14 and the site standard.

**Documentation**

- Maintain **loop diagrams** (control drawings in North America) listing each barrier and field device, certificate numbers, entity parameters, cable data, and verification calculations.
- Record changes in a management-of-change process. Substituting a barrier or device without re-verification invalidates the IS assessment.

**Common Standards**

| Standard | Scope |
| --- | --- |
| IEC 60079-0 | General requirements for explosive-atmosphere equipment |
| IEC 60079-11 | Equipment protection by intrinsic safety "i" |
| IEC 60079-14 | Design, selection, and erection of electrical installations |
| IEC 60079-17 | Inspection and maintenance |
| IEC 60079-25 | Intrinsically safe electrical systems |
| IEC 60079-27 | FISCO and FNICO |
| ATEX Directive 2014/34/EU | European equipment requirements |
| IECEx scheme | International certification |
| NEC Articles 500–505 and ANSI/ISA-60079 series | North American installations and equipment |
| IEC 61508 / IEC 61511 | Functional safety of electrical systems and process safety |

---

### Functional Safety Considerations

Barriers and isolators in a **safety instrumented function (SIF)** contribute to its probability of failure on demand. Manufacturers publish FMEDA data (failure rates, safe failure fraction, and a SIL capability claim per IEC 61508). For a single-channel (1oo1) architecture, the average probability of failure on demand is approximated by:

$$PFD_{avg} \approx \frac{\lambda_{DU} \cdot T_i}{2}$$

where $\lambda_{DU}$ is the dangerous undetected failure rate and $T_i$ is the proof-test interval.

**Example**

Assume $\lambda_{DU} = 50\ \text{FIT}$ ($50 \times 10^{-9}\ \text{h}^{-1}$) and $T_i = 8760\ \text{h}$ (1 year):

$$PFD_{avg} \approx \frac{50\times10^{-9} \times 8760}{2} \approx 2.2 \times 10^{-4}$$

This single component's contribution is small in absolute terms. The whole loop (sensor, isolator, logic solver, final element) must be evaluated together. Line fault detection and diagnostic coverage in galvanic isolators can improve the detected-failure share, but the claimed values are product-specific.

---

### Testing, Commissioning, and Maintenance

**Commissioning Checklist**

- Confirm that the barrier and field device certificates match the loop diagram (type, version, and marking).
- Verify entity compatibility, including cable parameters and any handheld devices.
- Measure the **IS earth resistance** for Zener barriers.
- Confirm supply voltage, loop compliance, and the correct signal at 4, 12, and 20 mA (or equivalent points).
- Test line fault detection by simulating an open and short circuit.
- Verify HART communication, if used, from both the safe area and (with certified tools) the field.

**Maintenance Practices**

- Do **not** apply insulation resistance testers (high-voltage "meggers") to IS circuits or across barriers unless the procedure explicitly permits it with the barrier disconnected.
- Use IS-certified calibrators and meters when connected in the hazardous area.
- Inspect Zener barrier earth connections regularly; corrosion or loosening degrades safety.
- Replace failed barriers as complete units and never repair them in the field. Replacement must be the same certified type.
- Follow IEC 60079-17 for inspection grades and intervals.

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Loop reads 0 mA through a Zener barrier | Blown fuse after an overvoltage event, or broken wiring | Inspect the barrier and wiring; replace the barrier if the fuse is open and investigate the cause |
| Loop cannot reach 20 mA | Insufficient compliance voltage | Recalculate the voltage budget; reduce receiver resistance, check supply and barrier resistance |
| HART communication fails | Non-HART-transparent isolator, loop resistance under about 230 Ω, or excessive capacitance | Use a HART-compatible isolator and verify loop impedance and cable length |
| Noisy or drifting readings | Poor shield termination, a ground loop (especially via a shared IS earth), or marginal isolation | Review shield and grounding; consider a galvanic isolator |
| Isolator fault LED on | Line fault detection (open or short) or loss of auxiliary supply | Check field wiring and 24 V supply |
| Reading below 3.6 mA | Sensor or wire fault signaled per NAMUR NE43 | Treat as a fault, not a valid low process value |
| Entity check fails on capacitance | Cable too long or too high in capacitance per meter | Shorten the cable, use lower-capacitance cable, or choose a barrier with a higher $C_o$ |
| Intermittent errors with a Zener barrier near the supply limit | Zener leakage near breakdown voltage | Lower the supply or choose a barrier with a higher working voltage |

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using a non-IS isolator in a hazardous-area circuit | No explosion protection, violation of code | Use only certified associated apparatus for IS circuits |
| Ignoring cable $C$ and $L$ | Invalid IS system | Always include cable parameters in the entity check |
| Poor or untested IS earth with Zener barriers | Loss of protection | Maintain and periodically test the earth resistance |
| Not budgeting loop voltage | Loop saturates below 20 mA | Compute $V_{required}$ at the highest expected current |
| Assuming any isolator passes HART | Lost digital communication | Select HART-transparent devices |
| Substituting a "similar" barrier | Invalid certification | Re-verify and update documentation on any change |
| Mixing IS and non-IS wiring | Loss of segregation | Observe separation distances and labeling |
| Treating test voltage as working voltage | Insufficient continuous insulation | Check the rated working voltage in the datasheet |
| Using high-voltage insulation tests across barriers | Damage to Zener diodes or isolation | Follow barrier-specific test procedures |

---

### Summary of Key Equations

| Quantity | Formula |
| --- | --- |
| Stored capacitive energy | $E_C = \tfrac{1}{2} C U^2$ |
| Stored inductive energy | $E_L = \tfrac{1}{2} L I^2$ |
| Zener barrier short-circuit current | $I_o = \dfrac{U_o}{R}$ |
| Maximum power (linear source) | $P_o = \dfrac{U_o I_o}{4}$ |
| Entity voltage, current, power | $U_o \le U_i,\ I_o \le I_i,\ P_o \le P_i$ |
| Entity capacitance and inductance | $C_o \ge C_i + C_{cable},\ L_o \ge L_i + L_{cable}$ |
| Capacitance-limited cable length | $L_{max,C} = \dfrac{C_o - C_i}{c'}$ |
| Loop voltage budget | $V_{supply,min} \ge V_{tx,min} + I_{max}(R_{barrier} + R_{cable} + R_{load})$ |
| Ground offset error (voltage input) | $\dfrac{\Delta V_{ground}}{V_{span}} \times 100\ \%$ |
| 1oo1 average PFD | $PFD_{avg} \approx \dfrac{\lambda_{DU} T_i}{2}$ |

---

**Conclusion**

Signal isolators and intrinsically safe barriers solve two different problems that frequently occur in the same loop. Isolation protects signal quality and equipment by breaking conductive paths between grounds and circuits. Intrinsic safety protects people and plant by limiting the energy that can reach a hazardous area. Zener barriers offer a simple, low-cost, accurate solution when a high-integrity IS earth is available and the loop voltage budget permits. Galvanic isolators remove the earthing dependency, break ground loops, support line fault detection and HART, and ease the voltage budget, at higher cost and heat. Successful design depends on matching certified entity parameters, including cable capacitance and inductance, calculating the loop voltage budget at the highest expected current, selecting HART-transparent devices where digital diagnostics are needed, and maintaining rigorous segregation, earthing, and documentation throughout the life of the installation.

**Related Topics**

- Hazardous Area Classification and Equipment Selection (Zones, Divisions, EPL)
- Types of Explosion Protection (Ex d, Ex e, Ex p, Ex n)
- HART Physical Layer and Loop Impedance Requirements
- NAMUR NE43 and NE107 Diagnostics
- FISCO, FNICO, and Fieldbus Segment Design
- Ethernet-APL and Two-Wire Intrinsically Safe Ethernet (2-WISE)
- Surge Protection and Lightning Protection for Instrument Loops
- Grounding, Bonding, and Shielding of Instrumentation Cables
- Functional Safety, SIL Verification, and Proof Testing of Loop Components
- Remote I/O and Intrinsically Safe Distributed I/O Systems