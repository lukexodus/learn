## Galvanic Isolation and Optocouplers


**Galvanic isolation** is the separation of two electrical circuits so that no direct conductive path exists between them, while signal or power can still be transferred across the gap by non-conductive means such as light, magnetic fields, or electric fields. An **optocoupler** (also called an optoisolator or photocoupler) is the classic device for signal isolation: an LED on the input side emits light that is detected by a photosensitive element on the output side, so information crosses the barrier optically and no electrical current does. In industrial networks, isolation interrupts ground loops, protects electronics and people from hazardous voltages and surges, and lets nodes with different ground potentials or voltage domains exchange data safely.

### 1. Why Isolation Is Needed

#### 1.1 Problems Solved by Isolation

| Problem | How isolation helps |
| --- | --- |
| **Ground loops** | Removes the conductive return path that carries equalizing current between separately grounded devices |
| **Large ground potential differences (GPD)** | The potential difference appears across the barrier instead of across the receiver input, so it cannot exceed the receiver's common-mode range |
| **Common-mode noise** | The barrier blocks DC and low-frequency CM currents, reducing conversion to differential noise |
| **Surges and transients** | The barrier withstands high voltage, limiting what reaches downstream circuitry |
| **Safety (shock hazard)** | Separates hazardous mains-referenced circuits from user-accessible low-voltage circuits |
| **Level shifting between voltage domains** | A 24 V field circuit can drive a 3.3 V logic circuit without a shared reference |
| **Fault containment** | A short or overvoltage on one side does not propagate to the other |

#### 1.2 What Isolation Does Not Do

- It does not remove noise that is **differential** on the signal itself.
- It is not perfect at high frequency: every barrier has parasitic capacitance, so fast common-mode transients still couple across as displacement current $I = C\,dV/dt$.
- It does not by itself provide safety certification. Safety depends on the insulation class, creepage and clearance distances, and the tested ratings of the whole assembly.
- Isolating the signal does not isolate the **power**. The isolated side needs its own supply, usually an isolated DC/DC converter or a separate source.

(svg_diagram) An isolated interface, with signal and power both crossing the barrier by non-conductive means:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" role="img">
<title>Isolated Interface Architecture (svg_diagram)</title>
<rect width="800" height="340" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Isolated Interface Architecture (svg_diagram)</text>
<rect x="30" y="60" width="300" height="230" rx="8" fill="#eaf2f8" stroke="#2471a3" stroke-width="2" />
<text x="180" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Side A (Domain 1)</text>
<rect x="470" y="60" width="300" height="230" rx="8" fill="#fef5e7" stroke="#d68910" stroke-width="2" />
<text x="620" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Side B (Domain 2)</text>
<rect x="360" y="60" width="80" height="230" fill="#fdecea" stroke="#c0392b" stroke-width="2" stroke-dasharray="8,5" />
<text x="400" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c0392b">Isolation barrier</text>
<rect x="55" y="110" width="120" height="50" rx="5" fill="#ffffff" stroke="#2471a3" stroke-width="1.5" />
<text x="115" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Signal circuit A</text>
<rect x="625" y="110" width="120" height="50" rx="5" fill="#ffffff" stroke="#d68910" stroke-width="1.5" />
<text x="685" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Signal circuit B</text>
<rect x="55" y="210" width="120" height="50" rx="5" fill="#ffffff" stroke="#2471a3" stroke-width="1.5" />
<text x="115" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Supply A</text>
<rect x="625" y="210" width="120" height="50" rx="5" fill="#ffffff" stroke="#d68910" stroke-width="1.5" />
<text x="685" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Supply B (isolated)</text>
<line x1="175" y1="135" x2="623" y2="135" stroke="#1f618d" stroke-width="2.5" marker-end="url(#arrIso)" />
<text x="400" y="127" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f618d">light / field</text>
<line x1="175" y1="235" x2="623" y2="235" stroke="#1f618d" stroke-width="2.5" marker-end="url(#arrIso)" />
<text x="400" y="227" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f618d">magnetic (DC/DC)</text>
<text x="400" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">No conductive path crosses the barrier. Parasitic capacitance Cio remains.</text>
</svg>

**Key Points**

- Isolation converts a conductive connection into a non-conductive one, so potential differences stop at the barrier.
- Both signal and power must be isolated when the goal is a fully separated domain.
- The parasitic barrier capacitance $C_{io}$ is the main imperfection and sets transient immunity limits.

### 2. Isolation Methods

| Method | Medium across barrier | Typical devices | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| **Optical** | Light | Optocouplers, fiber-optic links | Mature, high isolation voltage, low cost, immune to magnetic fields | LED aging, limited speed (typical devices), temperature dependence |
| **Magnetic (transformer)** | Magnetic flux | Pulse transformers, on-chip transformer isolators, isolated DC/DC | High speed, power transfer capability | Sensitive to strong external magnetic fields in some designs, DC needs encoding |
| **Capacitive** | Electric field through dielectric | Silicon-dioxide capacitive digital isolators | High speed, long life, small size | Sensitive to high dv/dt if not well designed, rely on encoding schemes |
| **Giant magnetoresistive (GMR)** | Magnetic field sensed by GMR element | Some digital isolators | Fast, compact | Specific to certain vendors |
| **Hall-effect** | Magnetic field sensed via Hall element | Isolated current sensors | Passes analog values | Moderate bandwidth |
| **Relay (electromechanical or solid-state)** | Coil or LED/photovoltaic to contact | Reed relays, SSRs | Isolates power-level circuits | Slow, wear, bounce |
| **Fiber-optic** | Light through glass or plastic fiber | Media converters, optical transceivers | Very high isolation, immune to EMI, long distance | Cost, conversion hardware |

[Inference: Typical comparisons are generalizations, and specific devices vary widely in speed, lifetime, and immunity. Verify with the datasheet.]

### 3. Optocoupler Fundamentals

#### 3.1 Construction and Operation

An optocoupler packages an **input emitter** (usually an infrared LED, typically GaAs or AlGaAs) and an **output detector** (photodiode, phototransistor, photo-Darlington, photo-thyristor, or an IC receiver) in one housing, separated by a transparent insulating medium such as a clear silicone or an air gap with a molded dielectric.

Operation:

1. Input current $I_F$ flows through the LED, which emits light proportional to the current.
2. The light crosses the insulating gap and strikes the detector.
3. The detector generates an output current (or switches an output stage), electrically unrelated to the input side.

(svg_diagram) Basic phototransistor optocoupler:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img">
<title>Phototransistor Optocoupler Structure (svg_diagram)</title>
<rect width="760" height="300" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Phototransistor Optocoupler Structure (svg_diagram)</text>
<rect x="150" y="50" width="460" height="200" rx="10" fill="#f4f6f7" stroke="#566573" stroke-width="2" />
<line x1="380" y1="50" x2="380" y2="250" stroke="#c0392b" stroke-width="2" stroke-dasharray="8,5" />
<text x="380" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">Insulating gap (isolation barrier)</text>
<polygon points="240,120 240,180 290,150" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<line x1="290" y1="120" x2="290" y2="180" stroke="#c0392b" stroke-width="2" />
<text x="265" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">IR LED</text>
<line x1="150" y1="110" x2="265" y2="110" stroke="#111111" stroke-width="2" />
<line x1="150" y1="190" x2="265" y2="190" stroke="#111111" stroke-width="2" />
<text x="130" y="114" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">Anode (pin 1)</text>
<text x="130" y="194" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">Cathode (pin 2)</text>
<line x1="310" y1="135" x2="430" y2="135" stroke="#d68910" stroke-width="2" marker-end="url(#arrOpt)" />
<line x1="310" y1="155" x2="430" y2="155" stroke="#d68910" stroke-width="2" marker-end="url(#arrOpt)" />
<line x1="310" y1="175" x2="430" y2="175" stroke="#d68910" stroke-width="2" marker-end="url(#arrOpt)" />
<text x="370" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#d68910">light</text>
<circle cx="500" cy="150" r="42" fill="#ffffff" stroke="#2471a3" stroke-width="2" />
<line x1="475" y1="130" x2="475" y2="170" stroke="#2471a3" stroke-width="3" />
<line x1="475" y1="140" x2="515" y2="115" stroke="#2471a3" stroke-width="2" />
<line x1="475" y1="160" x2="515" y2="185" stroke="#2471a3" stroke-width="2" />
<line x1="515" y1="115" x2="515" y2="100" stroke="#2471a3" stroke-width="2" />
<line x1="515" y1="185" x2="515" y2="200" stroke="#2471a3" stroke-width="2" />
<text x="500" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Phototransistor</text>
<line x1="515" y1="100" x2="515" y2="80" stroke="#111111" stroke-width="2" />
<line x1="515" y1="80" x2="610" y2="80" stroke="#111111" stroke-width="2" />
<line x1="515" y1="200" x2="515" y2="220" stroke="#111111" stroke-width="2" />
<line x1="515" y1="220" x2="610" y2="220" stroke="#111111" stroke-width="2" />
<text x="630" y="84" font-family="Arial, sans-serif" font-size="12" fill="#111111">Collector (pin 5)</text>
<text x="630" y="224" font-family="Arial, sans-serif" font-size="12" fill="#111111">Emitter (pin 4)</text>
</svg>

#### 3.2 Detector Types

| Detector | Output behavior | Speed (typical order of magnitude) | Typical use |
| --- | --- | --- | --- |
| **Phototransistor** | Collector current proportional to light, current gain | Microseconds to tens of microseconds | General-purpose digital and slow analog isolation, PLC input modules |
| **Photo-Darlington** | Very high current transfer ratio | Slower, tens of microseconds | Low LED current, relay and load driving |
| **Photodiode (with external amplifier)** | Linear photocurrent | Fast, nanoseconds to microseconds | Linear isolation amplifiers, analog signals |
| **Photodiode with integrated amplifier and logic output** | Digital output stage (often open-collector or push-pull) | Tens of ns to a few hundred ns (for example 10 MBd class) | High-speed digital isolation such as RS-485, CAN, fieldbus interfaces |
| **Photo-triac / photo-SCR** | Triggers AC switching device | Zero-cross variants for AC loads | Isolated AC switching, solid-state relays |
| **Photovoltaic (photo-voltaic output)** | Generates voltage from the light for driving MOSFET gates | Slow | Solid-state relays, gate drive without external supply |

[Inference: Speed ranges are indicative of the device classes. Actual figures depend on bias, load resistance, and part selection.]

#### 3.3 Current Transfer Ratio (CTR)

The key parameter of a transistor-output optocoupler is the **current transfer ratio**, the ratio of output collector current to input LED forward current:

$$CTR = \frac{I_C}{I_F}\times100\%$$

Properties:

- CTR is specified at a given $I_F$, $V_{CE}$, and temperature, and is typically given as a **minimum-maximum band** (for example 50% to 600%, with binning options).
- It **varies with $I_F$**: it is typically highest in a mid-range of forward current and falls at very low or very high currents.
- It **decreases with temperature** at higher temperature and with **LED aging** over operating hours.
- It is spread across production lots, so designs must use the **minimum** CTR over temperature and end-of-life.

**LED aging.** Over thousands of hours at current, LED light output declines, which reduces CTR. Datasheets and application notes often recommend a design end-of-life derating (for example 50% of initial CTR) [Inference: derating factors differ by manufacturer and by operating $I_F$ and temperature, so confirm with the manufacturer's reliability data].

#### 3.4 Key Electrical Parameters

| Parameter | Symbol | Meaning |
| --- | --- | --- |
| Forward voltage | $V_F$ | LED forward drop, typically about 1.0 to 1.6 V for infrared LEDs |
| Forward current | $I_F$ | LED drive current |
| Collector-emitter breakdown | $V_{CEO}$ | Maximum output transistor voltage |
| Saturation voltage | $V_{CE(sat)}$ | Output low-state voltage when fully on |
| Current transfer ratio | CTR | $I_C/I_F$ |
| Isolation voltage | $V_{ISO}$ | Rated withstand voltage between input and output over a test time (commonly 1 minute, in V rms) |
| Working (maximum repetitive) isolation voltage | $V_{IORM}$ | Peak repetitive voltage the barrier is rated to continuously withstand |
| Surge isolation voltage | $V_{IOSM}$ | Peak surge withstand |
| Isolation capacitance | $C_{IO}$ | Parasitic capacitance across the barrier, typically about 0.5 to 2 pF for standard parts |
| Isolation resistance | $R_{IO}$ | Very high, typically greater than $10^{11}\ \Omega$ |
| Propagation delay | $t_{PLH}$, $t_{PHL}$ | Input-to-output delay for low-to-high and high-to-low transitions |
| Common-mode transient immunity | CMTI (or CMR) | Maximum $dV/dt$ the barrier tolerates without output error, in kV/µs |

### 4. Designing with Optocouplers

#### 4.1 Input Side: LED Drive

The input resistor sets the LED current:

$$R_{in} = \frac{V_{drive} - V_F - V_{OL,driver}}{I_F}$$

**Example:** a 5 V logic output (with 0.4 V output-low or similar headroom neglected here) driving an LED with $V_F = 1.2\ \text{V}$ at $I_F = 10\ \text{mA}$:

$$R_{in} = \frac{5 - 1.2}{0.010} = 380\ \Omega$$

so a standard 390 Ω resistor is chosen and gives $I_F \approx 9.7\ \text{mA}$.

For a 24 V industrial input, the series resistor dissipates a significant power:

$$R_{in} = \frac{24 - 1.2}{0.005} = 4.56\ \text{k}\Omega,\qquad P = I_F^2 R = (0.005)^2(4560) \approx 114\ \text{mW}$$

A 4.7 kΩ resistor with a power rating of at least 0.25 W is appropriate. Industrial PLC digital input modules typically add a reverse-polarity diode, a filter capacitor for debounce and noise rejection, and sometimes a constant-current stage so that the input current stays in the specified range over the allowed voltage band.

**Protecting the LED.** The LED reverse breakdown voltage is low (typically about 5 V), so protection against reverse voltage is needed for AC or bipolar inputs: a series or anti-parallel diode, or a bidirectional LED optocoupler.

#### 4.2 Output Side: Detector Load

For a phototransistor in a common-emitter configuration with a pull-up resistor $R_L$ to $V_{CC}$:

$$I_{C,max,sat} = \frac{V_{CC} - V_{CE(sat)}}{R_L}$$

For reliable saturation, the available collector current at the worst-case minimum CTR must exceed the current the pull-up demands:

$$I_F \cdot CTR_{min} \ge \frac{V_{CC} - V_{CE(sat)}}{R_L}$$

**Example:** $V_{CC} = 3.3\ \text{V}$, $R_L = 4.7\ \text{k}\Omega$, $V_{CE(sat)} = 0.3\ \text{V}$: required $I_C \approx 0.64\ \text{mA}$. With $I_F = 5\ \text{mA}$ and worst-case $CTR_{min} = 50\%$ (end-of-life derated to 25%), available $I_C = 2.5\ \text{mA}$ initially and 1.25 mA after derating, both above 0.64 mA, so the output saturates with margin.

#### 4.3 Speed vs Load Resistance

Phototransistor optocouplers are slow because of the large base-collector capacitance and the Miller effect, and the output rise time is dominated by $R_L C_{out}$, where $C_{out}$ includes the transistor and load capacitance:

$$t_{rise} \approx 2.2\,R_L\,C_{total}$$

A smaller $R_L$ gives faster switching but needs more LED current to keep saturation. High-speed digital optocouplers integrate a photodiode, a high-gain amplifier, and a logic output stage, which removes the phototransistor limitation.

**Example:** $R_L = 4.7\ \text{k}\Omega$ and $C_{total} = 20\ \text{pF}$ give $t_{rise} \approx 2.2\times4700\times20\times10^{-12} \approx 207\ \text{ns}$ for the load-limited edge alone. The phototransistor's own response time adds a far larger term, typically microseconds.

The achievable maximum data rate for a slow phototransistor part is therefore around tens of kbit/s to a few hundred kbit/s [Inference: depends heavily on bias and load], while integrated high-speed parts reach 1 to 50 MBd or more.

#### 4.4 Linear (Analog) Optocoupler Isolation

Analog isolation with a single optocoupler is poor because LED-to-detector transfer is nonlinear and temperature dependent. The usual solution is a **feedback topology** using two matched photodiodes: one monitors the LED on the input side (feedback), the other receives the same light on the output side. Because the two photodiodes share the same optical path characteristics, nonlinearity and drift cancel to first order, and the output follows the input with good linearity. Commercial linear optocouplers (for example servo-type devices) implement this.

Alternatively, convert the analog signal to a **frequency (V/F)** or **PWM** signal, pass it through a digital isolator, and reconstruct on the other side, or use an **isolation amplifier** IC that does the conversion internally.

#### 4.5 Complete Circuit Example: Isolated Digital Input

A 24 V DC field signal to a 3.3 V microcontroller input:

```mermaid
flowchart LR
    F["24 V field signal"] --> R["Series resistor 4.7 kOhm"]
    R --> D["Reverse-protection diode"]
    D --> L["Optocoupler LED"]
    L -. "light, isolation barrier" .-> T["Phototransistor"]
    T --> P["Pull-up 4.7 kOhm to 3.3 V"]
    P --> M["Microcontroller input"]
    C["Filter capacitor across LED<br/>(optional debounce / noise)"] --> L
```

Design points:

- **Input threshold.** The LED turns on when the input current rises above a threshold, so the effective logic threshold of the field input is set by $V_F$ plus the series resistor drop, not by the microcontroller.
- **Debounce and noise.** A small capacitor across the LED (with a series resistor limiting current) forms an RC low-pass that filters short noise pulses, at the cost of added delay.
- **Software filtering.** Sample and debounce in firmware, as an additional barrier to noise.

### 5. Isolation Ratings, Creepage, and Safety Standards

#### 5.1 Isolation Voltage and Working Voltage

A rating such as **5000 V rms for 1 minute** is a **withstand test** voltage, not a working voltage. A device tested at 5 kV rms is not intended to operate continuously at that level. The continuous voltage the barrier can sustain is described by the **working voltage** (for example $V_{IORM}$, repetitive peak isolation voltage), which is much lower, and by partial-discharge testing for reinforced insulation.

Distinguish the types of insulation:

| Insulation class | Description |
| --- | --- |
| **Functional** | Needed for proper operation only, offers no protection against shock |
| **Basic** | Provides basic protection against electric shock |
| **Supplementary** | Independent insulation added to basic, giving protection if basic fails |
| **Double** | Basic plus supplementary |
| **Reinforced** | A single insulation system equivalent to double, tested to a higher level |

#### 5.2 Creepage and Clearance

- **Clearance:** the shortest distance through air between two conductive parts.
- **Creepage:** the shortest distance along the surface of an insulating material between two conductive parts.

Required distances depend on working voltage, **pollution degree** (1 to 4), **overvoltage category** (I to IV), and **material group** (comparative tracking index, CTI). In practice, a wider-body package (for example an 8 mm creepage package) is used for reinforced isolation in mains-connected equipment, while narrow-body packages (for example 4 mm) are used where less isolation is required.

PCB layout must maintain the creepage and clearance required, including **slots** cut in the board under the barrier to increase surface distance, and must **keep the isolation gap free** of copper, silkscreen traces, and components that bridge it.

#### 5.3 Relevant Standards

| Standard | Scope |
| --- | --- |
| **IEC 60664-1** | Insulation coordination: clearances, creepage, pollution degrees, overvoltage categories |
| **IEC 60747-5-5 (DIN EN 60747-5-5, formerly VDE 0884-10)** | Safety and isolation requirements for optoelectronic couplers |
| **IEC 62368-1** | Safety of audio/video, information, and communication technology equipment |
| **IEC 61010-1** | Safety requirements for electrical equipment for measurement, control, and laboratory use |
| **IEC 60601-1** | Medical electrical equipment safety (isolation termed means of patient protection) |
| **UL 1577** | Optical isolator component test standard (isolation test voltage) |
| **IEC 61131-2** | PLC equipment requirements, including I/O isolation |

[Inference: Specific voltage and distance requirements depend on the standard edition, the application, and the certification body. Always check the applicable edition and the manufacturer's certification documents.]

### 6. Common-Mode Transient Immunity (CMTI)

#### 6.1 The Mechanism

A fast common-mode voltage step between the two sides of an isolator drives displacement current through the barrier capacitance:

$$I_{CM} = C_{IO}\frac{dV_{CM}}{dt}$$

This current can flow into the detector or amplifier input and cause a **false output transition**. CMTI is the maximum $dV_{CM}/dt$ the device tolerates without such error, usually specified in kV/µs (minimum, with a stated step amplitude, such as 1 kV, and test conditions).

**Example:** $C_{IO} = 1\ \text{pF}$ and $dV/dt = 10\ \text{kV/µs}$ give $I = 10^{-12}\times10^{10} = 10\ \text{mA}$. That current is comparable to the LED drive current used by the optocoupler, so it can interfere with the intended signal unless the device is designed to reject it.

#### 6.2 Improvements in Optocoupler Design

- **Faraday (electrostatic) shield** between the LED and detector, which diverts displacement current to the output ground (integrated into high-CMTI optocouplers).
- **Differential or balanced detection** in IC-output couplers that treats CM current as common to both inputs.
- **Higher LED drive current** (more signal over the CM-induced disturbance).
- **Low pull-up impedance and local bypassing** on the detector side.
- **Symmetric drive** of the LED to avoid unbalanced coupling.

Typical standard phototransistor optocouplers offer CMTI in the range of about 1 to 10 kV/µs, while high-CMTI optocouplers and digital isolators offer 25 to 100+ kV/µs [Inference: part-dependent, always verify on the datasheet].

#### 6.3 Why It Matters in Industrial Drives

PWM motor drives and inverter gate drives generate dv/dt edges of several kV/µs to tens of kV/µs. A gate-driver optocoupler or digital isolator that misses a transition, or generates a false one, can cause shoot-through in a half-bridge. Gate-drive isolators therefore carry explicit high-CMTI specifications (commonly 50 kV/µs or higher).

### 7. Limitations and Failure Modes of Optocouplers

| Limitation | Effect | Mitigation |
| --- | --- | --- |
| **LED aging** | CTR falls over time and at temperature | Design with end-of-life CTR margin, lower LED current for longer life, or use digital isolators |
| **CTR variation** | Production spread, binning | Use worst-case minimum CTR, select binned parts |
| **Speed** | Propagation delay, pulse-width distortion, skew | Use high-speed IC optocouplers or digital isolators |
| **Temperature drift** | CTR and delay vary | Derate and verify across the operating range |
| **Pulse-width distortion** | $t_{PLH} \ne t_{PHL}$ distorts bit timing | Choose parts with specified pulse-width distortion and skew |
| **Power consumption** | LED current of several mA per channel | Use low-power digital isolators for multi-channel and battery designs |
| **CMTI limits** | False transitions during fast transients | Choose high-CMTI parts, add filtering |
| **Barrier degradation** | Partial discharge or dielectric aging under high working voltage | Respect working voltage ratings and certified creepage |
| **Reverse LED voltage** | LED damage | Add protection diode |

### 8. Optocouplers Compared with Other Isolators

| Feature | Optocoupler | Capacitive digital isolator | Magnetic digital isolator | Transformer (pulse) |
| --- | --- | --- | --- | --- |
| Typical maximum data rate | kbit/s to about 50 MBd (class dependent) | 100 Mbit/s to 150 Mbit/s or more | 100 Mbit/s to 150 Mbit/s or more | Depends on design (for example Ethernet magnetics at 100 Mbit/s to 10 Gbit/s) |
| Propagation delay | Tens to hundreds of ns (IC types), µs (transistor types) | A few to tens of ns | A few to tens of ns | Low, design dependent |
| Lifetime and aging | LED degradation | Long, silicon dioxide dielectric | Long | Long |
| Power per channel | Several mA at LED | Low | Low | Not applicable to the transformer itself |
| CMTI | Moderate, high for special parts | High (commonly 50 to 100 kV/µs and above) | High | Moderate, depends on construction |
| Isolation voltage | Up to several kV rms, higher for special parts | Commonly 2.5 to 5 kV rms, reinforced types up to about 5 to 10 kV rms | Similar to capacitive | Design dependent |
| DC signal passing | Yes (continuous LED current) | Yes, via internal modulation and refresh | Yes, via internal modulation | No (needs encoding) |
| Fail-safe state | Output off when LED off | Defined by the part's default output when input is lost | Same | Not applicable |
| Cost | Low for basic types | Moderate | Moderate | Low to moderate |

[Inference: These are typical ranges. Many product families overlap or exceed them, so choose using the datasheets of the candidate parts.]

Practical outcome: modern designs of high-speed or multi-channel isolators, and long-life industrial products, tend to use **digital isolators**, while **optocouplers** remain widely used for cost-sensitive, lower-speed, high-voltage, and legacy designs, and for PLC input modules and solid-state relays.

### 9. Isolation in Industrial Communication Interfaces

#### 9.1 Isolated RS-485 and CAN Transceivers

An isolated transceiver comprises three parts: an isolation barrier for TXD/RXD/direction signals, a transceiver on the bus side, and an isolated power supply for the bus side.

```mermaid
flowchart LR
    MCU["Microcontroller<br/>(logic domain)"] --> ISO["Digital isolator<br/>or optocouplers<br/>(TXD, RXD, DE)"]
    PS["Logic supply"] --> DCDC["Isolated DC/DC converter<br/>(transformer)"]
    ISO --> XCVR["RS-485 / CAN transceiver<br/>(bus domain)"]
    DCDC --> XCVR
    XCVR --> BUS["Differential bus A / B<br/>plus isolated reference"]
```

Key considerations:

- **Isolated power supply.** The bus-side transceiver needs its own supply, typically from an isolated DC/DC converter that has its own isolation rating, which must match or exceed the signal isolator's.
- **Total isolation rating** is the lowest of the isolator, DC/DC converter, and PCB creepage.
- **Delay and bit timing.** The barrier adds propagation delay in both TX and RX paths, which reduces the maximum bus length or data rate for protocols with strict timing (CAN bit timing, PROFIBUS).
- **CAN arbitration.** CAN requires that the loop delay (TXD to RXD through the isolator and transceiver) fits within the bit time, so very high data rates need fast digital isolators.
- **Bus reference.** Isolated nodes should tie their bus-side reference conductor appropriately, for example to the bus reference or local ground through a resistor, so the CM voltage stays inside the transceiver's range.

#### 9.2 PLC Digital Input and Output Modules

- **Inputs:** field voltage (24 V DC or 120/230 V AC) → current limiting and rectification → LED of an optocoupler (often bidirectional LED for AC) → logic. IEC 61131-2 defines input types (1, 2, 3) with specific current and voltage threshold windows, and the input circuit design aims to meet them.
- **Outputs:** logic → optocoupler or isolator → transistor, relay, or triac output stage. A **photo-triac or photoMOS/solid-state relay** provides isolation and load switching in one package.

#### 9.3 Analog Signal Isolation

4–20 mA loop isolators, thermocouple isolators, and isolated analog input modules use transformer, capacitive, or optical coupling combined with modulation (for example $\Sigma\Delta$ modulators, V/F converters) to transmit the analog value across the barrier. Isolation typically separates the **input**, the **output**, and the **power** (three-port isolation).

#### 9.4 Ethernet Magnetics

Ethernet PHYs use **pulse transformers (magnetics)** to provide galvanic isolation, usually rated at 1500 V rms (IEEE 802.3 requires 1500 V rms isolation for most twisted-pair PHYs). The isolation is functional for common-mode and ground-potential differences, and it is not a substitute for safety-rated isolation. Where safety isolation or higher surge protection is needed, add external protection and consider fiber.

#### 9.5 Fiber Optics as Isolation

Fiber-optic links give essentially unlimited galvanic isolation, free of capacitance across the barrier at signal frequencies, and are the preferred solution for inter-building runs, high-voltage environments, and electrically hostile locations such as substations and large drive installations.

### 10. Isolated Power Transfer

Signal isolation alone does not isolate the system. The side-B circuit still needs a supply. Common options:

| Method | Description | Notes |
| --- | --- | --- |
| **Isolated DC/DC converter module** | Transformer-based converter (flyback, push-pull, or similar) with rated isolation | Most common. Check isolation voltage, output ripple, EMI, and efficiency |
| **Integrated isolators with on-chip DC/DC** | Digital isolator plus isolated power in one package | Compact, convenient, higher radiated emission, so layout matters |
| **Separate isolated supply** | Mains-derived supply or field supply on the other side | Used where the field side has its own power source |
| **Photovoltaic coupler** | Light-driven photodiode array producing a small voltage and current | Gate driving and very low power |
| **Bootstrap or charge-pump gate drive** | Not galvanic, but used in non-isolated gate drivers | Mentioned for contrast, offers no galvanic separation |

**Note on EMC:** the transformer in an isolated DC/DC converter has interwinding capacitance (commonly tens of picofarads), which is far larger than the signal isolator's capacitance, so the converter is often the dominant path for high-frequency common-mode current across the barrier. Filtering, a Y-capacitor across the barrier (subject to safety limits), or a low-capacitance converter may be needed to pass EMC tests.

### 11. Worked Examples

#### 11.1 Example: LED Current and Pull-Up Sizing with Aging

**Given**

- Phototransistor optocoupler, $CTR_{min} = 80\%$ at $I_F = 5\ \text{mA}$ at 25 °C.
- Over temperature and end of life, the design factor is 50% (so effective CTR = 40%) [Inference: factor illustrative].
- $V_{CC} = 5\ \text{V}$, $V_{CE(sat)} = 0.4\ \text{V}$.
- Required logic-low at the microcontroller: below 0.8 V.

**Steps**

1. Effective $CTR = 0.8\times0.5 = 0.4$ (40%).
2. Available collector current: $I_C = I_F\times CTR = 5\ \text{mA}\times0.4 = 2.0\ \text{mA}$.
3. Maximum pull-up that still saturates: $R_L \le (5 - 0.4)/0.002 = 2.3\ \text{k}\Omega$.
4. Choose $R_L = 2\ \text{k}\Omega$ (standard value), giving required $I_C = 2.3\ \text{mA}$, which exceeds 2.0 mA. Increase the LED current to 8 mA: available $I_C = 3.2\ \text{mA}$, margin is adequate.

[Inference: CTR changes with $I_F$, so the 80% specification at 5 mA does not apply at 8 mA exactly, so always reread the CTR-versus-$I_F$ curve.]

#### 11.2 Example: Propagation Delay in an Isolated CAN Node

**Given:** CAN at 500 kbit/s (bit time 2 µs). Digital isolator delay of 20 ns per direction (two crossings in the loop: TXD→transceiver and transceiver→RXD), transceiver loop delay of 150 ns.

**Steps**

1. Added delay from the isolator: $2\times20 = 40\ \text{ns}$.
2. Total node loop delay: $150 + 40 = 190\ \text{ns}$.
3. At 500 kbit/s, the sample point lies around 75% to 87.5% of the 2 µs bit, and the propagation segment must accommodate twice the one-way bus delay plus node loop delay. For a 100 m bus (about 5 ns/m, one way about 500 ns), the loop budget is about $2\times500 + 190 = 1190\ \text{ns}$, which fits inside the propagation and phase segments for a 2 µs bit with appropriate bit-timing configuration.

**Result:** with a fast digital isolator the delay is small. A transistor-output optocoupler with a 3 µs delay would not work at 500 kbit/s, which is why CAN designs use high-speed couplers. [Inference: exact bit-timing configuration depends on the controller and sample-point settings.]

#### 11.3 Example: Python Optocoupler Design Calculator

```python
import math


def led_resistor(v_drive, v_f, i_f, v_driver_drop=0.0):
    """Series resistor for the optocoupler LED."""
    return (v_drive - v_driver_drop - v_f) / i_f


def resistor_power(i_a, r_ohm):
    return i_a ** 2 * r_ohm


def max_pullup(vcc, vce_sat, i_f, ctr_min, aging_factor=1.0):
    """Largest pull-up resistor that still allows output saturation."""
    ic_avail = i_f * ctr_min * aging_factor
    return (vcc - vce_sat) / ic_avail


def displacement_current(c_io_f, dv_dt):
    return c_io_f * dv_dt


def rise_time_rc(r_ohm, c_f):
    return 2.2 * r_ohm * c_f


# 24 V input, 5 mA LED current, Vf = 1.2 V
r = led_resistor(24, 1.2, 0.005)
p = resistor_power(0.005, r)
print(f"24 V input resistor: {r:.0f} Ohm, power {p * 1e3:.0f} mW")

# 5 V logic, 10 mA
r5 = led_resistor(5, 1.2, 0.010)
print(f"5 V logic resistor: {r5:.0f} Ohm")

# Pull-up with aging: CTR_min = 80 %, aged factor 0.5
rl = max_pullup(5.0, 0.4, 0.005, 0.80, 0.5)
print(f"Max pull-up (aged): {rl:.0f} Ohm")

# Displacement current across the barrier
i = displacement_current(1e-12, 10e9)
print(f"CM displacement current (1 pF, 10 kV/us): {i * 1e3:.1f} mA")

# Load-limited rise time
t = rise_time_rc(4700, 20e-12)
print(f"Load-limited rise time (4.7 kOhm, 20 pF): {t * 1e9:.0f} ns")
```

**Output**

```text
24 V input resistor: 4560 Ohm, power 114 mW
5 V logic resistor: 380 Ohm
Max pull-up (aged): 2300 Ohm
CM displacement current (1 pF, 10 kV/us): 10.0 mA
Load-limited rise time (4.7 kOhm, 20 pF): 207 ns
```

### 12. Selection Checklist

| Area | Questions to answer |
| --- | --- |
| **Safety class** | Is functional, basic, or reinforced isolation required? Which standard applies (IEC 62368-1, IEC 61010-1, IEC 60601-1)? |
| **Working voltage** | What is the continuous working voltage and the required surge level? Does the device have rated $V_{IORM}$ and $V_{IOSM}$? |
| **Creepage and clearance** | Does the package and PCB layout meet the requirement for the pollution degree and overvoltage category? |
| **Speed** | What are the data rate, maximum propagation delay, and pulse-width distortion budgets? |
| **CMTI** | What dv/dt will the barrier see? Does the part's CMTI exceed it with margin? |
| **Lifetime** | Is LED aging acceptable for the product life, or should a digital isolator be used? |
| **Channels and power** | How many channels and what quiescent power budget? |
| **Fail-safe state** | What is the output state when the input loses power or signal? |
| **Temperature** | Does the rating cover the operating range, with CTR and delay verified at extremes? |
| **EMC** | Is the barrier capacitance and any isolated DC/DC converter compatible with emission limits? |
| **Isolated power** | Is the isolated supply rated to the same level as the signal path? |
| **Certification** | Are required approvals available (UL 1577, VDE, CSA, IEC)? |

### 13. Common Pitfalls

- Treating the 1-minute isolation test voltage as a continuous working voltage.
- Using a signal isolator with a high rating alongside an isolated DC/DC converter or PCB layout with a much lower rating, so the weakest element sets the real isolation level.
- Violating creepage and clearance by routing copper, vias, or silkscreen across the barrier, or by pollution and contamination on the board.
- Designing with typical CTR, ignoring minimum CTR, temperature, and LED aging.
- Driving the LED at too low a current for reliable switching, or at a current that shortens life.
- Using a slow phototransistor optocoupler in a timing-critical fieldbus interface.
- Forgetting that isolated sides need their own supplies and a defined reference, which leaves the isolated side floating at an indeterminate common-mode voltage.
- Ignoring CMTI in drive environments, so fast transients cause false switching.
- Bridging the barrier unintentionally with a shield, a test point, a metal enclosure, or a Y-capacitor that exceeds the allowed value.
- Assuming isolation removes **all** noise. Differential noise on the signal itself and noise injected on the isolated side's own wiring remain.
- Assuming Ethernet magnetics provide safety isolation, when they provide functional isolation only.

**Conclusion**

Galvanic isolation removes the conductive path between circuits, so ground loops are broken, ground potential differences stop at the barrier, and hazardous or surge voltages are kept away from sensitive electronics and people. Optocouplers implement this with an LED-and-detector pair, and their design hinges on current transfer ratio with aging and temperature margins, correct LED drive and output loading, adequate speed, rated isolation voltage and creepage, and sufficient common-mode transient immunity for the environment. Modern capacitive and magnetic digital isolators, transformers, and fiber links complement or replace optocouplers where higher speed, lower power, or longer life is needed, while optocouplers stay common in PLC I/O, solid-state relays, and cost-sensitive or high-voltage designs. A complete isolated interface must also isolate power, maintain a defined reference on each side, and be rated end to end, because the weakest element of signal path, power path, and PCB layout sets the real protection level.

**Related Topics**

- Digital Isolators: Capacitive, Magnetic, and GMR Technologies
- Isolated RS-485 and CAN Transceivers
- Isolated DC/DC Converters and Isolated Power Design
- Common-Mode Transient Immunity (CMTI) and Gate Driver Isolation
- Creepage, Clearance, and Insulation Coordination (IEC 60664-1)
- Optoelectronic Coupler Safety Standards (IEC 60747-5-5, UL 1577)
- PLC Digital Input and Output Module Design (IEC 61131-2)
- Analog Isolation: Isolation Amplifiers and 4–20 mA Loop Isolators
- Ethernet Magnetics and Bob Smith Termination
- Fiber-Optic Links and Media Converters for Industrial Networks
- Solid-State Relays and Photo-Triac Drivers
- Ground Loops and Potential Equalization