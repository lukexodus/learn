## Diodes, Transistors, and Basic Semiconductors


### Overview

Almost every functional block of a PLC is built from semiconductor devices:

- **Input circuits** use resistors, diodes, and optocouplers to detect 24 V DC signals safely.
- **Output circuits** use transistors, triacs, or relays to switch field loads.
- **Power supplies** use rectifier diodes, regulators, and switching transistors to convert mains to logic-level voltages.
- **The CPU, memory, and communications** use integrated circuits built from billions of transistors.

Electricians and automation technicians rarely design these circuits, but they must understand how the devices behave to wire sensors correctly, protect outputs, interpret datasheets, and diagnose failures.

**Key Points**

- A semiconductor conducts better than an insulator but worse than a conductor, and its conductivity can be controlled by doping, voltage, light, or temperature.
- A diode conducts in one direction only, and a transistor uses a small control signal to switch or amplify a larger current.
- Sinking and sourcing I/O, PNP and NPN sensors, flyback diodes, and optical isolation are all direct applications of these devices.
- Semiconductor outputs have limited current and voltage ratings and fail in characteristic ways: shorted, open, or leaky.

---

### Semiconductor Fundamentals

#### Conductors, Insulators, and Semiconductors

| Class | Resistivity (approx.) | Examples | Role in PLC systems |
| --- | --- | --- | --- |
| Conductor | $10^{-8}$ Ω·m | Copper, aluminum | Wiring, busbars, PCB traces |
| Semiconductor | $10^{-5}$ to $10^{3}$ Ω·m (tunable) | Silicon, germanium, GaAs, SiC, GaN | Diodes, transistors, ICs |
| Insulator | $>10^{8}$ Ω·m | PVC, ceramic, glass | Cable jackets, terminal blocks |

Silicon is by far the dominant material. Silicon carbide (SiC) and gallium nitride (GaN) appear in high-efficiency power conversion, including some drives and power supplies.

#### Intrinsic and Doped Silicon

Pure (intrinsic) silicon has few free charge carriers at room temperature. Manufacturers add small amounts of impurity atoms, a process called **doping**, to control conductivity:

- **N-type**: doped with a pentavalent element such as phosphorus or arsenic. Extra electrons are the majority carriers.
- **P-type**: doped with a trivalent element such as boron. Missing electrons ("holes") are the majority carriers.

#### The PN Junction

Joining P-type and N-type material forms a **PN junction**. Electrons diffuse from N to P and holes from P to N. This leaves a **depletion region** near the boundary with no free carriers, and it builds an internal electric field that opposes further diffusion. This field produces a **barrier potential** of roughly:

- About 0.6 to 0.7 V for silicon.
- About 0.2 to 0.3 V for germanium and many Schottky devices.

Temperature affects every semiconductor parameter. For a silicon diode, the forward voltage drop falls by roughly 2 mV per °C. A common rule of thumb says reverse leakage current roughly doubles for each 10 °C rise, though the exact figure varies by device.

---

### Diodes

#### Operation

A diode has an **anode (A)** and a **cathode (K)**. The cathode is marked by a stripe on axial parts.

- **Forward bias**: the anode is more positive than the cathode by more than the threshold voltage. The depletion region shrinks and current flows, with only a small voltage drop across the device.
- **Reverse bias**: the cathode is more positive than the anode. The depletion region widens, and only a tiny leakage current flows (nanoamps to microamps for small-signal silicon).
- **Breakdown**: a large enough reverse voltage causes avalanche or Zener breakdown. This destroys an ordinary diode, but Zener and TVS diodes are designed to operate there.

The ideal-diode shape is captured by the Shockley diode equation:

$$I_D = I_S\left(e^{V_D/(nV_T)} - 1\right)$$

Here $I_S$ is the saturation current, $n$ is the ideality factor (typically 1 to 2), and $V_T$ is the thermal voltage:

$$V_T = \frac{kT}{q} \approx 25.85\ \text{mV at } 300\ \text{K}$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 380" width="620" height="380" font-family="Arial, sans-serif" font-size="13">
<rect width="620" height="380" fill="#ffffff" />
<text x="310" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Silicon Diode I-V Characteristic (svg_diagram)</text>
<line x1="40" y1="260" x2="590" y2="260" stroke="#333333" stroke-width="2" />
<line x1="240" y1="350" x2="240" y2="45" stroke="#333333" stroke-width="2" />
<text x="575" y="280" fill="#333333">+V_D</text>
<text x="45" y="280" fill="#333333">-V_D</text>
<text x="250" y="58" fill="#333333">+I_D</text>
<text x="250" y="345" fill="#333333">-I_D</text>
<path d="M 240 260 C 330 260, 370 258, 385 235 S 405 110, 412 60" fill="none" stroke="#1565c0" stroke-width="3" />
<path d="M 240 260 L 100 262 C 90 263, 86 290, 85 335" fill="none" stroke="#c62828" stroke-width="3" />
<line x1="380" y1="255" x2="380" y2="265" stroke="#333333" stroke-width="2" />
<text x="380" y="283" text-anchor="middle" fill="#333333">~0.7 V (knee)</text>
<text x="440" y="130" fill="#1565c0">Forward region</text>
<text x="440" y="147" fill="#1565c0">(conducting)</text>
<text x="60" y="235" fill="#c62828">Reverse region (blocking,</text>
<text x="60" y="252" fill="#c62828">leakage only)</text>
<text x="100" y="335" fill="#c62828">Breakdown (avalanche / Zener)</text>
</svg>

#### Diode Types and Their Roles

| Type | Typical Part | Key Characteristic | Typical Use in Automation |
| --- | --- | --- | --- |
| General rectifier | 1N4001–1N4007 | 1 A average, up to 1000 V reverse, slow recovery | Mains rectification, flyback diodes on DC coils |
| Small-signal | 1N4148 | Fast switching, about 100–200 mA | Logic steering, signal clamps |
| Schottky | 1N5819, SB560 | Forward drop about 0.2–0.45 V, very fast, higher leakage | Switch-mode supplies, low-loss reverse-polarity and OR-ing diodes |
| Fast/ultrafast recovery | UF4007, MUR series | Short reverse recovery time ($t_{rr}$) | High-frequency rectification |
| Zener | 1N47xx series, BZX | Controlled reverse breakdown voltage $V_Z$ | Voltage reference, clamping, simple regulation |
| TVS | SMBJ series | Very fast clamping of transients | Protecting I/O, communication lines, and supplies |
| LED | Various | Emits light, forward drop about 1.8–3.3 V | Status indication on I/O modules |
| Photodiode / phototransistor | Various | Light-controlled current | Optocoupler receivers |
| Bridge rectifier | KBPC, DB107 | Four diodes in one package | AC-to-DC conversion |

#### Important Datasheet Ratings

- **$V_F$**: forward voltage drop at a stated current.
- **$I_{F(AV)}$**: maximum average forward current.
- **$I_{FSM}$**: peak surge current (non-repetitive).
- **$V_{RRM}$**: maximum repetitive peak reverse voltage.
- **$I_R$**: reverse leakage current.
- **$t_{rr}$**: reverse recovery time.
- **Power dissipation**: $P = V_F \times I_F$. A 1 A diode at 0.7 V dissipates about 0.7 W.

#### Rectification

Rectifier diodes convert AC to pulsating DC. A full-wave **bridge rectifier** uses four diodes, and two conduct during each half-cycle. The peak DC voltage is:

$$V_{peak} = V_{rms}\sqrt{2} - 2V_F$$

A filter capacitor smooths the output. The approximate peak-to-peak ripple is:

$$V_{ripple} \approx \frac{I_{load}}{f_r C}$$

where $f_r$ is the ripple frequency (twice the line frequency for full-wave rectification: 100 Hz on 50 Hz mains, 120 Hz on 60 Hz mains).

**Example**

A transformer secondary delivers 18 V AC (RMS) to a bridge rectifier feeding a 0.5 A load with a 1000 µF capacitor on a 60 Hz supply.

**Output**

- $V_{peak} = 18 \times 1.414 - 2(0.7) \approx 24.1$ V
- $f_r = 120$ Hz
- $V_{ripple} \approx \dfrac{0.5}{120 \times 0.001} \approx 4.2$ V

A downstream regulator would be needed to produce a clean 24 V. Values are approximate, and actual results depend on transformer regulation and component tolerances.

#### Flyback (Freewheeling) Diodes

Inductive loads such as relay coils, solenoids, contactor coils, and brake coils store energy in their magnetic field. When a transistor output switches off, the current cannot change instantly. The inductor generates a reverse voltage:

$$v_L = -L\frac{di}{dt}$$

Without protection, this spike can reach hundreds of volts, enough to damage the output transistor or cause electrical noise that disturbs other equipment.

A **flyback diode** placed across the coil, with its **cathode toward the positive supply side**, gives the current a path to circulate and decay safely.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 330" width="560" height="330" font-family="Arial, sans-serif" font-size="13">
<rect width="560" height="330" fill="#ffffff" />
<text x="280" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Flyback Diode Across a DC Inductive Load (svg_diagram)</text>
<line x1="120" y1="60" x2="460" y2="60" stroke="#333333" stroke-width="2" />
<text x="125" y="52" fill="#333333">+24 V DC</text>
<line x1="280" y1="60" x2="280" y2="100" stroke="#333333" stroke-width="2" />
<rect x="260" y="100" width="40" height="80" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="195" y="135" text-anchor="end" fill="#1565c0">Coil / solenoid</text>
<text x="195" y="152" text-anchor="end" fill="#1565c0">(inductance L)</text>
<line x1="280" y1="180" x2="280" y2="240" stroke="#333333" stroke-width="2" />
<circle cx="280" cy="210" r="4" fill="#333333" />
<line x1="280" y1="60" x2="380" y2="60" stroke="#333333" stroke-width="2" />
<circle cx="280" cy="60" r="4" fill="#333333" />
<line x1="380" y1="60" x2="380" y2="125" stroke="#c62828" stroke-width="2" />
<polygon points="365,160 395,160 380,130" fill="#ffebee" stroke="#c62828" stroke-width="2" />
<line x1="365" y1="130" x2="395" y2="130" stroke="#c62828" stroke-width="3" />
<line x1="380" y1="160" x2="380" y2="210" stroke="#c62828" stroke-width="2" />
<line x1="280" y1="210" x2="380" y2="210" stroke="#c62828" stroke-width="2" />
<text x="405" y="140" fill="#c62828">Flyback diode</text>
<text x="405" y="157" fill="#c62828">(cathode to +24 V)</text>
<rect x="235" y="240" width="90" height="45" fill="#f1f8e9" stroke="#2e7d32" stroke-width="2" />
<text x="280" y="260" text-anchor="middle" fill="#2e7d32">PLC NPN</text>
<text x="280" y="276" text-anchor="middle" fill="#2e7d32">output</text>
<line x1="280" y1="285" x2="280" y2="305" stroke="#333333" stroke-width="2" />
<line x1="250" y1="305" x2="310" y2="305" stroke="#333333" stroke-width="2" />
<text x="320" y="310" fill="#333333">0 V</text>
</svg>

**Design considerations**

- Select a diode with $V_{RRM}$ above the supply voltage with margin (a 1N4007 at 1000 V is a common choice for 24 V coils) and with $I_{F}$ at least equal to the coil's steady-state current.
- Installing the diode backwards creates a short circuit across the supply when the output turns on. Always verify polarity.
- A flyback diode **delays release** of a relay or solenoid, because the coil current decays slowly through the diode loop. The delay can matter for fast or safety-relevant actuators. A diode in series with a Zener diode, or an RC snubber, trades some suppression for faster drop-out. The magnitude of the delay varies with the device and should be verified on the actual load.
- For **AC coils**, a diode cannot be used. Use an RC snubber or a metal-oxide varistor (MOV) across the coil.
- Many PLC transistor output modules include internal clamping, but its energy capacity is limited and varies by manufacturer. Check the module datasheet and add external suppression for large inductive loads.

#### LEDs on I/O Modules

LEDs indicate I/O state. The series resistor sets the current:

$$R = \frac{V_{supply} - V_{LED}}{I_{LED}}$$

**Example**

An LED with $V_{LED} = 2.0$ V is driven at 10 mA from a 24 V supply.

**Output**

- $R = \dfrac{24 - 2.0}{0.010} = 2200\ \Omega$
- Power in the resistor: $P = I^2R = (0.010)^2 \times 2200 = 0.22$ W, so use a 0.5 W resistor, or choose a higher value (such as 4.7 kΩ) for a lower current and cooler operation.

#### Zener Diodes and Simple Regulation

A Zener diode operates in reverse breakdown and holds a nearly constant voltage $V_Z$. In a shunt regulator, a series resistor $R_S$ limits the current:

$$R_S = \frac{V_{in} - V_Z}{I_Z + I_{load}}$$

**Example**

A 24 V supply is regulated to 12 V (12 V Zener) for a 10 mA load, with a minimum Zener current of 5 mA.

**Output**

- $R_S = \dfrac{24 - 12}{0.005 + 0.010} = 800\ \Omega$. The nearest standard value is 750 Ω.
- With 750 Ω, total current is 16 mA, Zener current is 6 mA with the load connected, and the Zener must handle up to 16 mA if the load is disconnected: $P_Z = 12 \times 0.016 = 0.19$ W. A 0.5 W Zener is adequate.

Shunt Zener regulation is inefficient and suitable only for small loads. Real PLC supplies use dedicated regulator ICs or switch-mode converters.

#### Other Diode Applications

- **Reverse-polarity protection**: a series diode blocks a wrongly connected supply but wastes about 0.7 V (Schottky about 0.3 V). Lower-loss designs use a P-channel MOSFET instead.
- **Diode OR-ing for redundant supplies**: two 24 V supplies each connect through a diode to a common bus. The higher supply carries the load, and a failure in one does not back-feed the other. Dedicated redundancy modules are standard practice in industrial panels.
- **Transient suppression (TVS)**: bidirectional or unidirectional TVS diodes clamp surges from long cables, lightning-induced transients, and switching noise at I/O, communication ports, and supply inputs.
- **Signal steering and clamping**: small-signal diodes limit analog or logic inputs to safe levels.

---

### Bipolar Junction Transistors (BJTs)

#### Structure and Operation

A BJT has three terminals: **base (B)**, **collector (C)**, and **emitter (E)**. It is either NPN or PNP.

- **NPN**: a small current flowing into the base lets a larger current flow from collector to emitter. The base must be about 0.7 V above the emitter.
- **PNP**: a small current flowing out of the base lets a larger current flow from emitter to collector. The base must be about 0.7 V below the emitter.

Fundamental relationships:

$$I_E = I_B + I_C \qquad I_C = \beta I_B \ \text{(active region)}$$

where $\beta$ (also $h_{FE}$) is the current gain, typically 50 to 300 for small-signal devices but widely variable between parts and with temperature and current.

#### Operating Regions

| Region | Base-Emitter Junction | Base-Collector Junction | Behavior |
| --- | --- | --- | --- |
| Cutoff | Not forward biased | Reverse biased | Switch OFF, $I_C \approx 0$ |
| Active | Forward | Reverse | Linear amplifier, $I_C = \beta I_B$ |
| Saturation | Forward | Forward | Switch ON, $V_{CE(sat)} \approx 0.1$–0.3 V |

For switching duty (the case in PLC outputs), the transistor is driven between cutoff and saturation.

#### Designing a Saturated Switch

To guarantee saturation despite $\beta$ variation, designers use a **forced beta** much lower than the datasheet minimum (commonly 10):

$$I_B = \frac{I_C}{\beta_{forced}} \qquad R_B = \frac{V_{drive} - V_{BE}}{I_B}$$

**Example**

An NPN transistor switches a 24 V relay coil with a 480 Ω coil resistance, driven from a 5 V logic signal.

**Output**

- $I_C = \dfrac{24}{480} = 50$ mA
- $I_B = \dfrac{50\ \text{mA}}{10} = 5$ mA
- $R_B = \dfrac{5 - 0.7}{0.005} = 860\ \Omega$, so choose a standard 820 Ω
- Dissipation in the transistor when saturated: $P \approx V_{CE(sat)} \times I_C = 0.2 \times 0.05 = 10$ mW
- A flyback diode across the coil is required. The transistor's collector-emitter voltage rating must exceed 24 V with margin.

#### Darlington Pairs

Two cascaded BJTs give a combined gain on the order of thousands, allowing very small input currents to drive larger loads. The trade-offs are a higher saturation voltage (about 0.9–1.2 V or more) and slower turn-off. Darlington arrays such as the ULN2003 integrate seven drivers with built-in flyback diodes.

---

### MOSFETs

#### Operation

A metal-oxide-semiconductor field-effect transistor (MOSFET) has a **gate (G)**, **drain (D)**, and **source (S)**. It is **voltage controlled**: the gate draws almost no steady-state current, and its voltage creates a conductive channel between drain and source.

- **N-channel enhancement MOSFET**: turns on when $V_{GS}$ exceeds the threshold voltage $V_{GS(th)}$. It is commonly used for low-side switching.
- **P-channel enhancement MOSFET**: turns on when $V_{GS}$ is sufficiently negative. It is used for high-side switching.

#### Key Parameters

- **$R_{DS(on)}$**: on-state resistance, which sets conduction loss: $P = I^2 R_{DS(on)}$.
- **$V_{GS(th)}$**: gate threshold. "Logic-level" MOSFETs are specified to be fully on at 4.5 V or even 2.5 V gate drive.
- **$V_{DSS}$**: maximum drain-source voltage.
- **$I_D$**: maximum continuous drain current.
- **$Q_g$**: total gate charge, which influences switching speed and driver requirements.
- **Body diode**: an intrinsic diode between source and drain that conducts when the device is reverse biased. It matters for inductive loads and bridge circuits.

**Example**

A logic-level N-channel MOSFET with $R_{DS(on)} = 0.022\ \Omega$ switches a 2 A load.

**Output**

- Conduction loss: $P = (2)^2 \times 0.022 = 0.088$ W. Little heat is produced, which is why MOSFETs dominate modern transistor outputs.

#### BJT vs. MOSFET Comparison

| Attribute | BJT | MOSFET |
| --- | --- | --- |
| Control | Current (base current) | Voltage (gate voltage) |
| Drive power | Continuous base current needed | Near zero at steady state |
| On-state drop | $V_{CE(sat)}$ about 0.1–0.3 V (fixed offset) | $I \times R_{DS(on)}$ (can be milliohms) |
| Switching speed | Moderate | Fast |
| Typical PLC use | Small-signal switching, sensor outputs, drivers | Output modules, power conversion |

#### Other Power Devices

- **IGBT (insulated-gate bipolar transistor)**: combines MOSFET gate drive with BJT-like high-current capability. It is common in motor drives and inverters.
- **SCR (thyristor)**: latches ON after a gate pulse and stays on until current falls below the holding current. It is used in DC drives and heating control.
- **TRIAC**: a bidirectional AC switch. It is used in AC output modules and solid-state relays (SSRs). Zero-cross-switching types reduce electrical noise.

---

### Optocouplers

An **optocoupler** (optoisolator) combines an LED and a phototransistor (or photodiode, or triac driver) in one package. A signal crosses the gap as light with no electrical connection, so field-side voltage spikes and ground differences cannot reach the PLC's logic circuitry.

$$CTR = \frac{I_C}{I_F} \times 100\%$$

CTR is the current transfer ratio, which typically falls over the device's life, especially at high LED currents and temperatures. Isolation voltage ratings are commonly in the range of 2.5 kV to 5 kV for industrial parts, and the exact figure depends on the part.

#### Use in PLC I/O

- **Digital inputs**: the field signal drives the optocoupler's LED through a resistor (and often an additional LED for the front-panel indicator). The phototransistor signals the CPU.
- **Transistor outputs**: the CPU drives an optocoupler LED, and the optocoupler drives the power MOSFET or transistor.
- **Solid-state relay outputs**: an optocoupler or similar isolator drives a triac or back-to-back MOSFETs.

```mermaid
flowchart LR
    A["Field sensor 24 V DC"] --> B["Input resistor and filter"]
    B --> C["Optocoupler LED"]
    C -. "light, galvanic isolation" .-> D["Phototransistor"]
    D --> E["PLC logic and CPU"]
    E --> F["Output driver"]
    F --> G["Optocoupler LED"]
    G -. "light, galvanic isolation" .-> H["Output transistor or triac"]
    H --> I["Field load"]
```

---

### Transistors as PLC Interfaces: Sinking and Sourcing

Transistor-based I/O introduces two conventions. The terminology is frequently confused, so always confirm with the specific module datasheet because vendors describe them differently.

#### Digital Outputs

| Type | Transistor | Behavior | Load Connection |
| --- | --- | --- | --- |
| **Sourcing output** (PNP, high-side) | PNP BJT or P-MOSFET (or an N-MOSFET with a high-side driver) | Output terminal supplies +V to the load when ON | Load between output terminal and 0 V |
| **Sinking output** (NPN, low-side) | NPN BJT or N-MOSFET | Output terminal connects the load to 0 V when ON | Load between +V and output terminal |

#### Digital Inputs and Sensors

| Device | Meaning | Output when active |
| --- | --- | --- |
| **PNP sensor** (sourcing) | Switches +V to the signal wire | Signal wire goes high |
| **NPN sensor** (sinking) | Switches the signal wire to 0 V | Signal wire goes low |

Standard 24 V DC inputs that follow the IEC 61131-2 convention are **current sinking**: current flows into the input terminal from a positive source, and the **matching sensor is PNP (sourcing)**. An NPN (sinking) sensor requires a **current-sourcing input** module. Mixing them incorrectly results in an input that never turns on, so check the module's wiring diagram.

#### Typical IEC 61131-2 Digital Input Thresholds (24 V DC)

| Input Type | ON-State Voltage | OFF-State Voltage |
| --- | --- | --- |
| Type 1 | 15 to 30 V | −3 to 5 V |
| Type 3 | 11 to 30 V | −3 to 5 V |

[Unverified] These figures are summarized from commonly published values. Confirm the exact limits, including current thresholds, against the standard and the specific module datasheet.

#### Output Technology Comparison

| Output Type | Switching Device | Load Type | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Relay | Electromechanical contacts | AC or DC | Isolated, handles mixed voltages, tolerant of surges | Mechanical wear, slow, contact bounce, limited life |
| Transistor | BJT or MOSFET | DC only | Fast, silent, long life | DC only, limited current per point, needs flyback protection |
| Triac | Thyristor | AC only | Silent, long life | Leakage current when OFF, minimum load current, AC only |

Typical current ratings (relay around 2 A per point, transistor around 0.5 A per point, triac around 0.5 to 2 A) vary considerably between products and should be verified in the datasheet.

```mermaid
flowchart TD
    A["Load to switch"] --> B{"AC or DC?"}
    B -->|DC| C{"Fast or frequent switching?"}
    C -->|Yes| D["Transistor output, add flyback diode if inductive"]
    C -->|No or mixed voltage| E["Relay output"]
    B -->|AC| F{"Load current and switching rate"}
    F -->|"Light load, frequent switching"| G["Triac output, check leakage and snubber"]
    F -->|"Heavy load or high inrush"| H["Interposing relay or contactor"]
    D --> I["Check current per point and total per common"]
    E --> I
    G --> I
    H --> I
```

---

### Basic Integrated Semiconductors in PLC Systems

#### Voltage Regulators

- **Linear regulators** (for example, 7805, LM317, LDOs) drop excess voltage as heat. Dissipation is:

$$P_D = (V_{in} - V_{out}) \times I_{load}$$

Dropping 24 V to 5 V at 100 mA dissipates about 1.9 W, so thermal limits matter.

- **Switching regulators** use a MOSFET, an inductor, and a diode (or synchronous MOSFET) to convert voltage efficiently, typically 80 to 95 percent. PLC power supplies (mains to 24 V DC) are switch-mode designs, commonly using an optocoupler and a shunt reference IC for isolated feedback.

#### Operational Amplifiers and Comparators

Op-amps condition analog signals: amplifying, filtering, and converting. Comparators produce a digital output when an input crosses a threshold, as in sensor level detection and over-temperature trips.

#### Analog I/O Conditioning

A 4–20 mA analog input commonly uses a precision shunt resistor to convert current to voltage. With a 250 Ω shunt:

$$V = I \times R: \quad 4\ \text{mA} \to 1\ \text{V}, \quad 20\ \text{mA} \to 5\ \text{V}$$

An op-amp buffers the voltage and an analog-to-digital converter (ADC) digitizes it. TVS diodes and series resistors protect the inputs. Analog outputs use a digital-to-analog converter (DAC) with an op-amp and transistor stage to produce a regulated current.

#### Microcontrollers, Memory, and Communication ICs

The CPU, flash and RAM memory, Ethernet PHYs, and fieldbus transceivers (such as RS-485 drivers) are all integrated circuits built from MOSFETs. Their logic levels (commonly 3.3 V or 5 V) are far below the 24 V field signals, which is why level conversion, isolation, and protection circuitry sit between them and the terminals.

---

### Structured Text Link to Hardware

In a PLC program, a Boolean output variable is mapped to a physical output point. When the variable is TRUE, the CPU commands the output driver to turn the transistor ON.

```iecst
(* Start/stop latch driving a 24 V DC solenoid through a transistor output *)
%Q0.0 := (%I0.0 OR %Q0.0) AND NOT %I0.1;
```

- When `%Q0.0` is TRUE, the output transistor conducts and the solenoid energizes.
- The flyback diode across the solenoid (or inside the output module) absorbs the inductive spike on turn-off.
- The semiconductor ratings, not the program, limit what load the output can drive.

---

### Testing and Troubleshooting

#### Multimeter Diode Test

Set the meter to the diode-test range. The meter drives a small current and displays the voltage drop.

| Test Condition | Healthy Silicon Diode Reading | Fault Indication |
| --- | --- | --- |
| Red on anode, black on cathode (forward) | About 0.5 to 0.7 V | 0.000 V indicates a short, and OL indicates open |
| Red on cathode, black on anode (reverse) | OL (over-limit) | A low reading indicates leakage or a short |

A Schottky diode reads lower in the forward direction (about 0.2 to 0.4 V). Test components out of circuit or with power removed, because parallel paths can distort readings.

#### BJT Quick Check

An NPN transistor behaves like two diodes sharing a base. Test base-to-emitter and base-to-collector in diode mode, and both should read like a forward diode drop with the red probe on the base. Collector-to-emitter should read OL in both directions. Meter results may vary with transistor type and meter design.

#### Typical Failure Symptoms

| Symptom | Possible Semiconductor Cause |
| --- | --- |
| Output stuck ON, no response to the program | Output transistor shorted, often from overcurrent or a missing flyback diode |
| Output never turns ON, status LED lit | Output transistor open or a blown output protection fuse |
| Load glows dimly or buzzes when "OFF" | Leakage current from a triac output or solid-state relay, or from a two-wire sensor |
| Input reads ON with the sensor disconnected | Sensor leakage current, noise, or a damaged input optocoupler |
| Input never turns ON | Sinking and sourcing mismatch, or wrong sensor polarity |
| Relay chatters or controller resets when a coil de-energizes | Inductive spike on a coil without suppression |
| Power supply overheating | Failed rectifier diode, shorted regulator transistor, or overloaded output |

#### Leakage Current Remedy

A bleeder (load) resistor across the load or input provides a path for leakage current so it does not hold the load or input above its OFF threshold. Size it so that:

$$V_{leak} = I_{leak} \times R_{bleeder}$$

stays below the OFF-state voltage of the receiving device. The appropriate value depends on the specific leakage current and load.

---

### Protection and Good Practice

1. **Observe ratings**: never exceed voltage, current, and power limits, and derate for ambient temperature.
2. **Suppress inductive loads**: use a flyback diode (DC), RC snubber, or MOV (AC) on every coil.
3. **Protect against reverse polarity** on supplies and sensor connections.
4. **Use fuses and current limiting** on outputs, with attention to total current per common group.
5. **Apply TVS diodes** on long cable runs or noisy environments.
6. **Maintain isolation**: keep field wiring separate and use optically isolated I/O.
7. **Control static electricity**: observe electrostatic discharge (ESD) precautions when handling modules, which contain static-sensitive semiconductors.
8. **Verify against the manufacturer's documentation**: behavior and ratings vary between products and versions.

---

**Conclusion**

Diodes, transistors, and related semiconductors form the electronic foundation of every PLC. Diodes rectify, clamp, protect, and indicate. Bipolar and MOSFET transistors switch field loads and signals. Optocouplers isolate the logic from the field. Understanding the forward drop, saturation, sinking versus sourcing conventions, and inductive switching protection lets technicians select compatible sensors and loads, wire I/O correctly, and diagnose faults methodically.

**Related Topics**

- Resistors, capacitors, and inductors: behavior in RC filters and input conditioning
- Ohm's law, power calculations, and DC circuit analysis
- Sinking and sourcing wiring for NPN and PNP sensors
- Relay, contactor, and solid-state relay selection and wiring
- Surge suppression: RC snubbers, MOVs, and TVS devices
- Power supply design: linear versus switch-mode, redundancy modules
- Analog signal conditioning: 4–20 mA loops, op-amps, ADCs, and DACs
- Optical isolation and grounding practices
- Electrostatic discharge protection and handling