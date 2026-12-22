## Controller Digital and Analog Signals and Tool Interface Capabilities


### Overview

A robot controller exchanges information with the end effector through electrical signals. A tool can only do what the signal path allows: how many valves it can switch, how many sensors it can read, whether it can accept a proportional command, and whether it can be identified or safely released.

The relevant signal families are:

- **Digital I/O:** two-state signals, usually 24 V DC logic, for valves, sensors, and handshakes.
- **Analog I/O:** continuous signals, usually 0 to 10 V or 4 to 20 mA, for proportional valves, pressure or vacuum sensors, and force or temperature feedback.
- **Serial and fieldbus links:** RS-485 with Modbus RTU, IO-Link, EtherCAT, PROFINET, EtherNet/IP, and similar, for smart tools that exchange many values over a few wires.
- **Safety signals:** dual-channel, safety-rated signals (emergency stop, protective stop, safe tool state) that are kept separate from standard I/O.
- **Power:** a tool supply (commonly 24 V, and on some collaborative robots 12 V or 24 V selectable) that feeds coils, sensors, and electronics.

The **tool flange** is the mechanical and electrical interface at the end of the wrist. Its mechanical dimensions are commonly defined by ISO 9409-1. Its electrical interface (a connector on the wrist or forearm, a hollow-wrist pass-through, or the contacts of a tool changer) is manufacturer-specific.

**Key Points**

- Tool-flange I/O is usually far smaller than cabinet I/O. Count the signals a tool needs before choosing a robot or tool changer.
- Match the **logic type** (PNP sourcing or NPN sinking), **voltage**, **current rating**, and **input type** between controller and tool. A mismatch causes an inactive input or an output that cannot drive its load.
- A passing current check on each output is not enough. Check the total current drawn from the tool supply and the voltage at the tool after cable drop.
- Analog accuracy is set by the whole chain (sensor, cable, converter, scaling), not by converter resolution alone.
- Standard I/O is not safety-rated. A tool-held-part or tool-lock function that protects people needs a safety-rated implementation.
- Smart tools (IO-Link, serial, or fieldbus) reduce wire count and add diagnostics, but add latency, configuration steps, and cybersecurity considerations.
- All connector pin counts, bore sizes, current limits, and voltages here are indicative. Always use the manufacturer's data sheet.

### Terminology

| Term | Meaning |
| --- | --- |
| **DI / DO** | Digital input and digital output. |
| **AI / AO** | Analog input and analog output. |
| **PNP (sourcing)** | An output that switches the positive supply (+24 V) to the load, or an input that is activated by +24 V. |
| **NPN (sinking)** | An output that switches the load to 0 V, or an input that is activated by connecting it to 0 V. |
| **Tool supply** | Voltage and current provided by the controller at the tool connector. |
| **Pass-through module** | Electrical module on a tool changer that carries signals and power across the coupling. |
| **IO-Link** | A point-to-point communication standard (IEC 61131-9) that runs over standard 3-wire sensor cabling. |
| **Live zero** | A signal range whose minimum is not zero (for example 4 mA), so a broken wire (0 mA) is distinguishable from a valid minimum. |
| **LSB** | Least significant bit, the smallest step of a converter. |
| **Burden resistor** | A resistor that converts a current loop into a voltage for measurement. |
| **Flyback (freewheel) diode** | A diode that clamps the voltage spike produced when an inductive load such as a solenoid is switched off. |

### Signal Path from Controller to Tool

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="330" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Controller-to-Tool Signal Path (svg_diagram)</text>
<rect x="20" y="50" width="150" height="190" fill="#e8eef7" stroke="#444444" stroke-width="1.5" />
<rect x="210" y="50" width="110" height="190" fill="#eeeeee" stroke="#444444" stroke-width="1.5" />
<rect x="360" y="50" width="110" height="190" fill="#f6ead2" stroke="#444444" stroke-width="1.5" />
<rect x="510" y="50" width="110" height="190" fill="#e4f2e4" stroke="#444444" stroke-width="1.5" />
<text x="95" y="68" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Controller</text>
<text x="265" y="68" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Arm cabling</text>
<text x="415" y="68" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Tool flange</text>
<text x="565" y="68" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Tool</text>
<g font-size="11" fill="#111111">
<text x="30" y="104">Digital I/O</text>
<text x="30" y="134">Analog I/O</text>
<text x="30" y="164">Fieldbus / serial</text>
<text x="30" y="194">Safety I/O</text>
<text x="30" y="224">Tool power</text>
</g>
<g font-size="10" fill="#111111" text-anchor="middle">
<text x="265" y="104">Internal wiring</text>
<text x="265" y="134">or external</text>
<text x="265" y="164">dress pack,</text>
<text x="265" y="194">hollow wrist</text>
<text x="265" y="224">(bend, twist)</text>
<text x="415" y="104">Flange connector</text>
<text x="415" y="134">or changer</text>
<text x="415" y="164">pass-through</text>
<text x="415" y="194">module, contacts</text>
<text x="415" y="224">(pin count limits)</text>
</g>
<g font-size="10" fill="#111111">
<text x="516" y="104">Valves, LEDs</text>
<text x="516" y="134">Analog sensors</text>
<text x="516" y="164">Smart tool, IO-Link</text>
<text x="516" y="194">Lock, tool ID</text>
<text x="516" y="224">Coils, sensors</text>
</g>
<g stroke-width="2.5">
<line x1="170" y1="100" x2="210" y2="100" stroke="#2a4f9a" />
<line x1="320" y1="100" x2="360" y2="100" stroke="#2a4f9a" />
<line x1="470" y1="100" x2="510" y2="100" stroke="#2a4f9a" />
<line x1="170" y1="130" x2="210" y2="130" stroke="#d98a1a" />
<line x1="320" y1="130" x2="360" y2="130" stroke="#d98a1a" />
<line x1="470" y1="130" x2="510" y2="130" stroke="#d98a1a" />
<line x1="170" y1="160" x2="210" y2="160" stroke="#2a7a2a" />
<line x1="320" y1="160" x2="360" y2="160" stroke="#2a7a2a" />
<line x1="470" y1="160" x2="510" y2="160" stroke="#2a7a2a" />
<line x1="170" y1="190" x2="210" y2="190" stroke="#c02020" />
<line x1="320" y1="190" x2="360" y2="190" stroke="#c02020" />
<line x1="470" y1="190" x2="510" y2="190" stroke="#c02020" />
<line x1="170" y1="220" x2="210" y2="220" stroke="#111111" />
<line x1="320" y1="220" x2="360" y2="220" stroke="#111111" />
<line x1="470" y1="220" x2="510" y2="220" stroke="#111111" />
</g>
<g font-size="11" fill="#111111">
<line x1="40" y1="266" x2="70" y2="266" stroke="#2a4f9a" stroke-width="2.5" />
<text x="76" y="270">Digital</text>
<line x1="140" y1="266" x2="170" y2="266" stroke="#d98a1a" stroke-width="2.5" />
<text x="176" y="270">Analog</text>
<line x1="240" y1="266" x2="270" y2="266" stroke="#2a7a2a" stroke-width="2.5" />
<text x="276" y="270">Serial / fieldbus</text>
<line x1="390" y1="266" x2="420" y2="266" stroke="#c02020" stroke-width="2.5" />
<text x="426" y="270">Safety</text>
<line x1="490" y1="266" x2="520" y2="266" stroke="#111111" stroke-width="2.5" />
<text x="526" y="270">Power</text>
</g>
<text x="320" y="300" text-anchor="middle" font-size="11" fill="#111111">Every stage limits the signal count, current, and rotation allowance available to the tool.</text>
<text x="320" y="318" text-anchor="middle" font-size="10" fill="#555555">Schematic only. Not a specific product.</text>
</svg>

### Digital Signals

#### Electrical Basics

Most industrial robot I/O follows 24 V DC conventions based on IEC 61131-2 (programmable controllers, equipment requirements and tests). Typical characteristics:

| Item | Typical value or behavior | Note |
| --- | --- | --- |
| Nominal level | 24 V DC | Allowed supply range is roughly 20 to 29 V, with wider limits including ripple. Confirm with the controller manual. |
| Input type | Type 1, 2, or 3 per IEC 61131-2 | Defines the on and off voltage thresholds and the input current. Type 3 is the most tolerant of sensor leakage. Verify the exact thresholds in the standard and in the controller data sheet. |
| Output type | Transistor (PNP or NPN), relay, or solid-state | Transistor outputs are fast and silent. Relays isolate and handle higher or mixed voltages but are slower and wear. |
| Output rating | Commonly a few hundred mA per channel, with a total limit per group | [Inference: indicative only. Use the data sheet.] |
| Isolation | Opto-isolated groups with a common | Check which channels share a common and supply. |
| Input filter | Typically 1 to a few ms | Suppresses contact bounce and noise, but adds latency. |

#### Sourcing and Sinking

A **PNP (sourcing)** output connects the load between the output pin and 0 V. An **NPN (sinking)** output connects the load between +24 V and the output pin. Inputs follow the same naming: a PNP input is turned on by a +24 V signal, and an NPN input is turned on by a path to 0 V. PNP is traditionally the common choice with European-style controllers, and NPN is traditionally more common in some Asian-market equipment. [Inference: this is a regional tendency, not a rule.]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="340" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">PNP (Sourcing) and NPN (Sinking) Output Wiring (svg_diagram)</text>
<text x="160" y="46" text-anchor="middle" font-size="12" font-weight="bold" fill="#2a4f9a">PNP / sourcing output</text>
<text x="480" y="46" text-anchor="middle" font-size="12" font-weight="bold" fill="#a02020">NPN / sinking output</text>
<line x1="60" y1="70" x2="260" y2="70" stroke="#c02020" stroke-width="2" />
<text x="60" y="62" font-size="11" fill="#c02020">+24 V</text>
<line x1="60" y1="290" x2="260" y2="290" stroke="#111111" stroke-width="2" />
<text x="60" y="308" font-size="11" fill="#111111">0 V</text>
<line x1="160" y1="70" x2="160" y2="110" stroke="#111111" stroke-width="1.5" />
<rect x="125" y="110" width="70" height="50" fill="#b9d3ee" stroke="#444444" stroke-width="1.5" />
<text x="160" y="132" text-anchor="middle" font-size="10" fill="#111111">Output</text>
<text x="160" y="146" text-anchor="middle" font-size="10" fill="#111111">transistor</text>
<line x1="160" y1="160" x2="160" y2="210" stroke="#111111" stroke-width="1.5" />
<circle cx="160" cy="185" r="4" fill="#111111" />
<text x="172" y="189" font-size="10" fill="#111111">Output pin</text>
<rect x="135" y="210" width="50" height="50" fill="#e6b0a0" stroke="#444444" stroke-width="1.5" />
<text x="160" y="239" text-anchor="middle" font-size="11" fill="#111111">Load</text>
<line x1="160" y1="260" x2="160" y2="290" stroke="#111111" stroke-width="1.5" />
<line x1="380" y1="70" x2="580" y2="70" stroke="#c02020" stroke-width="2" />
<text x="380" y="62" font-size="11" fill="#c02020">+24 V</text>
<line x1="380" y1="290" x2="580" y2="290" stroke="#111111" stroke-width="2" />
<text x="380" y="308" font-size="11" fill="#111111">0 V</text>
<line x1="480" y1="70" x2="480" y2="110" stroke="#111111" stroke-width="1.5" />
<rect x="455" y="110" width="50" height="50" fill="#e6b0a0" stroke="#444444" stroke-width="1.5" />
<text x="480" y="139" text-anchor="middle" font-size="11" fill="#111111">Load</text>
<line x1="480" y1="160" x2="480" y2="210" stroke="#111111" stroke-width="1.5" />
<circle cx="480" cy="185" r="4" fill="#111111" />
<text x="492" y="189" font-size="10" fill="#111111">Output pin</text>
<rect x="445" y="210" width="70" height="50" fill="#b9d3ee" stroke="#444444" stroke-width="1.5" />
<text x="480" y="232" text-anchor="middle" font-size="10" fill="#111111">Output</text>
<text x="480" y="246" text-anchor="middle" font-size="10" fill="#111111">transistor</text>
<line x1="480" y1="260" x2="480" y2="290" stroke="#111111" stroke-width="1.5" />
<text x="160" y="330" text-anchor="middle" font-size="10" fill="#111111">Switch is on the +24 V side. Output pin is high when on.</text>
<text x="480" y="330" text-anchor="middle" font-size="10" fill="#111111">Switch is on the 0 V side. Output pin is low when on.</text>
</svg>

Rules of thumb:

- A PNP output must drive a load that returns to 0 V, and an NPN output must drive a load that is fed from +24 V.
- A PNP sensor works with a PNP (sourcing-activated) input. An NPN sensor needs an NPN-type input, or a controller whose inputs can be configured for either polarity.
- Do not mix polarities on a shared common without checking the wiring diagram.

#### Typical Digital Signal Uses at the Tool

| Signal | Direction | Typical use |
| --- | --- | --- |
| Valve command (open/close) | DO | Single-solenoid (spring-return) or dual-solenoid (bistable) pneumatic gripper valve |
| Vacuum on / blow-off | DO | Vacuum generator valve and release pulse |
| Position sensors (open, closed) | DI | Gripper finger end positions, magnetic reed or inductive sensors |
| Part-present | DI | Presence sensor or vacuum pressure switch |
| Tool-ID bits | DI | Binary-coded pins on a tool selecting the TCP and payload set |
| Changer locked / unlocked | DI | Position sensors of the tool changer |
| Changer lock / unlock | DO | Commands to the changer valve |
| Tool ready or fault | DI | Smart tools reporting status |
| Handshake (start/done) | DO and DI | Screwdriver, dispenser, or other self-contained tool |

#### Output Loads and Suppression

A solenoid coil of rated power $P$ at voltage $V$ has resistance and current:

$$R=\frac{V^{2}}{P},\qquad I=\frac{P}{V}$$

A 2 W, 24 V coil has $R=288\ \Omega$ and $I\approx 83.3$ mA.

Switching off an inductive load produces a voltage spike, $v=L\,\mathrm{d}i/\mathrm{d}t$, that can damage output transistors and generate electromagnetic noise. Many controller outputs include internal clamping, but not all. If the data sheet does not state it, add suppression at the coil: a flyback diode, a diode with a series Zener (faster turn-off), or an RC snubber for relays. A plain flyback diode slows the valve release slightly, which matters for fast blow-off or release pulses. Many valve connectors with LED indicators already contain suppression. [Inference: confirm for the specific connector.]

Other load considerations:

- **Inrush current:** incandescent lamps, large capacitive inputs on tool electronics, and some solenoids draw a short current peak above their steady value. Check peak ratings.
- **Short-circuit protection:** many outputs trip or limit on overload. A tripped output can look like a missing signal.
- **Output state on stop:** know what each output does when the program stops, the controller loses power, or an emergency stop occurs. For a gripper holding a part, this decides whether the part is dropped (see the safety section).
- **Relay outputs:** derate for inductive and DC loads. DC switching is harder on contacts than AC.

#### Sensor Connections

| Sensor type | Wires | Notes |
| --- | --- | --- |
| **3-wire PNP or NPN** (inductive, magnetic, photoelectric) | +24 V, 0 V, signal | Most common. Needs supply current (typically around 10 mA each, plus the load). |
| **2-wire** (reed switch, some proximity sensors) | Two, in series with the load | Reed switches have no leakage. Electronic 2-wire sensors have a residual (leakage) current in the off state and a voltage drop in the on state. |
| **Mechanical contact** | Two | Subject to bounce. Needs a debounce filter. |

A 2-wire electronic sensor's off-state leakage must stay below the input's maximum off-state current, otherwise the input can remain partially on. Controller inputs that follow Type 3 are more tolerant of this. Also check that the sensor's on-state output voltage still exceeds the input's on-threshold after its voltage drop.

#### Timing

Digital signal timing contains several parts that add up:

$$t_{total}=t_{out}+t_{valve}+t_{travel}+t_{sensor}+t_{filter}+t_{scan}$$

where $t_{out}$ is the controller output update delay, $t_{valve}$ is the valve response, $t_{travel}$ is the mechanical motion time, $t_{sensor}$ is the sensor response, $t_{filter}$ is the input debounce, and $t_{scan}$ is the controller input scan time. Programs should wait for the confirming input with a **timeout**, and not use a fixed delay alone.

### Analog Signals

#### Common Ranges

| Signal | Typical use | Notes |
| --- | --- | --- |
| **0 to 10 V** | Vacuum or pressure sensors, proportional valve commands | Simple. Cable resistance and induced noise affect accuracy. |
| **±10 V** | Bipolar commands, force feedback | Needs a bipolar converter. |
| **0 to 5 V / 1 to 5 V** | Sensor outputs, also the result of 4 to 20 mA across 250 Ω | The 1 to 5 V form has a live zero. |
| **4 to 20 mA** | Pressure, temperature, position transmitters | Live zero detects a broken wire (below about 3.6 mA by common convention, such as NAMUR NE43). Tolerant of long cables and noise. |
| **0 to 20 mA** | Some controllers and valves | No live zero, so a wire break reads as 0. |

Many controllers allow a configurable analog input mode (voltage or current) in software or by a jumper. Check which applies, and verify the input impedance: voltage inputs are high impedance (commonly tens of kΩ or more), while current inputs present a low impedance (commonly a few hundred ohms or less).

#### Resolution and Scaling

An $n$-bit converter spanning a full-scale voltage $V_{FS}$ has an LSB of:

$$LSB=\frac{V_{FS}}{2^{n}}$$

Linear scaling from a current signal $I$ to an engineering value $x$:

$$x=x_{min}+\frac{I-I_{min}}{I_{max}-I_{min}}\,(x_{max}-x_{min})$$

A current loop is converted to voltage by a burden resistor:

$$V=I\,R_{burden}$$

For a 250 Ω burden, 4 to 20 mA becomes 1 to 5 V.

#### Accuracy Is a Chain

| Contributor | Typical effect |
| --- | --- |
| Sensor accuracy and drift | Often the largest term, commonly 0.5 to 2 percent of full scale. [Inference: indicative.] |
| Converter resolution and linearity | Quantization is often negligible versus the sensor error with 12-bit or better converters. |
| Input offset and gain error | Calibrate out where possible. |
| Noise and interference | Reduce with shielded twisted pairs, differential inputs, and filtering. |
| Cable effects | Voltage-signal accuracy drops with long cables and shared grounds. Current loops are more tolerant. |
| Update rate | Analog values may be sampled every few ms. Fast processes need to account for this. |

The combined error of independent random contributions is commonly estimated by root-sum-square:

$$e_{total}=\sqrt{e_{sensor}^{2}+e_{ADC}^{2}+e_{noise}^{2}+\cdots}$$

#### Analog Outputs

Analog outputs command proportional valves (gripping force or vacuum level), speed or torque setpoints of motorized tools, and light intensity. Considerations:

- Confirm the output drive capability (maximum current for a voltage output, maximum loop resistance for a current output).
- Know the output value at controller start-up, stop, and fault. A proportional valve should fall to a safe value.
- Map engineering units (N, kPa, rpm) to the full-scale value and record the conversion in the tool documentation.

### Tool Interface Capabilities

#### What Is Usually Available

The table below describes broad categories. [Inference: indicative ranges only. Real counts, ratings, and connector types depend on the robot model and software version.]

| Platform | Typical tool-side electrical interface | Implication |
| --- | --- | --- |
| **Industrial 6-axis arm** | Controller cabinet I/O plus connectors and pass-through lines on the forearm or wrist, often a hollow wrist for dress packs | Many I/O points are available, but each passes through the dress pack, so cable count and bend radius matter. |
| **Collaborative robot** | Compact tool-flange connector (often an M8 or M12 style connector) with a small number of DI, DO, AI, power pins, and sometimes a serial line | Few signals directly at the tool. Use a tool changer pass-through, a serial or fieldbus gripper, or an I/O block on the tool when more are needed. |
| **SCARA** | I/O at the controller, with user wiring and tubing along the arm and through a hollow spline shaft | Wiring length and routing are the limit. Valve manifolds often sit on the arm. |
| **Delta / parallel** | I/O at the controller or at an external PLC, with light cables to the tool | Cable mass and drag matter more than count. Keep the tool light. |
| **Cartesian / gantry** | Usually PLC or motion-controller I/O or fieldbus, with energy-chain cables to the carriage | Count and current are easy to extend. Cable fatigue in the energy chain governs lifetime. |
| **Mobile manipulator** | Arm I/O plus platform I/O and a shared power source | Power budget (battery) and shared signals between platform and arm need care. |

#### Tool Power

The tool supply has limits on voltage, continuous current, and sometimes a separate limit for short peaks. Check:

- **Continuous current** of the tool supply against the sum of all tool loads.
- **Voltage selection** (12 V or 24 V, where offered) and whether it is switchable by software. Some controllers can cycle tool power, which is useful to reset a smart tool.
- **Voltage at the tool** after cable and connector drop.
- **Behavior during emergency stop** (whether tool power stays on or is removed).
- **Short-circuit and over-current response**, including whether the controller faults or silently limits.

The voltage drop along a copper conductor pair of length $\ell$ and cross-section $A$ carrying current $I$ is:

$$\Delta V=I\cdot\frac{2\,\rho\,\ell}{A},\qquad \rho_{Cu}\approx0.0172\ \Omega\,\text{mm}^2/\text{m at }20\,^\circ\text{C}$$

#### Serial and Fieldbus Links

| Link | Characteristics | Tooling implication |
| --- | --- | --- |
| **RS-485 serial (for example Modbus RTU)** | Differential, multi-drop, few wires | Used by some electric grippers and sensors at the tool flange. Needs a matching baud rate, parity, and addressing. Termination matters on long cables. |
| **IO-Link** | Point-to-point, 3-wire (L+, L−, C/Q), standard cabling, up to about 20 m. Data rates of 4.8, 38.4, or 230.4 kbaud depending on device. A port can also operate as a plain digital I/O (SIO mode). | Few wires with parameter and diagnostic data. Needs an IO-Link master. Allows tool-ID, parameter download, and condition monitoring. |
| **EtherCAT, PROFINET, EtherNet/IP, Modbus TCP** | Industrial Ethernet, higher bandwidth and determinism, depending on protocol | Needed for complex tools (smart servo grippers, vision, force/torque sensors). Cable and connector robustness inside the dress pack must be checked. |
| **Wireless links** | Used only where wires are impractical | Latency, reliability, and safety suitability must be verified. |

Smart-tool communication adds latency from the bus cycle and the controller's handling of the data. For fast hand-over signals, direct digital lines are often still preferred. [Inference: depends on controller and bus settings.]

#### Tool Changer Pass-Through

A tool changer carries signals across its coupling with electrical contacts or modules.

| Item | Consideration |
| --- | --- |
| **Signal count** | Pass-through modules come with a fixed pin count. Allocate pins for DI, DO, power, and spare. |
| **Contact ratings** | Current and voltage ratings per pin differ between signal and power contacts. Do not carry a coil load on a signal-rated pin. |
| **Contact resistance** | Adds to voltage drop and noise. Wear and contamination increase it over cycles. |
| **Hot-swap behavior** | Switch off tool power and outputs before decoupling to avoid arcing and spurious states. Check the manufacturer's requirement. |
| **Tool-present and lock sensing** | Use the changer's sensors to interlock the unlock command (for example, only unlock when the tool is on its stand and the gripper holds nothing). |
| **Tool ID** | Binary-coded pins or an IO-Link identity can select the TCP and payload set automatically. |
| **Shielding** | Keep analog and bus signals on shielded pairs and preserve the shield through the coupling where possible. |

### Safety-Related Signals

Standard I/O is not safety-rated. When a tool function protects people, the signal path has to follow a recognized safety standard.

| Topic | Guidance |
| --- | --- |
| **Safety standards** | ISO 13849-1 (safety-related parts of control systems, performance levels) and IEC 62061 or IEC 61508 for functional safety. Robot-cell safety follows ISO 10218-1 and ISO 10218-2 (revised editions were published in 2025, so check which edition your project uses). Collaborative operation is addressed by ISO/TS 15066. |
| **Dual-channel signals** | Safety inputs and outputs typically use two redundant channels with cross-checking and test pulses. A single wire carrying a safety function does not meet this. |
| **Tool power and emergency stop** | Know whether the tool supply is cut, held, or switched to a safe state when a protective stop or emergency stop occurs. |
| **Held-part behavior** | If a gripper must hold a part on power or air loss, use a design that keeps its holding state (for example a spring-closed gripper, a bistable valve, or a vacuum reservoir with a check valve). Standard outputs may drop to 0 V and release the part. |
| **Hazardous tool functions** | Spindles, lasers, cutting tools, and high-energy tools need their own safety-rated stop paths and enable signals, often through dedicated safety I/O and a risk assessment. |
| **Changer unlock** | Unlock must be interlocked so a tool or part cannot fall. Use safety-rated or at least redundant sensing as the risk assessment requires. |
| **Muting and enabling** | Any bypass of a safety function must be defined, controlled, and justified in the risk assessment. |

The standards cited above and their editions change over time, so verify the current applicable versions with a qualified safety engineer.

### Tool Signal Maps by Tool Type

| Tool | Typical digital | Typical analog | Typical serial or bus | Notes |
| --- | --- | --- | --- | --- |
| **Pneumatic parallel gripper** | 1 to 2 DO (valve), 2 DI (open and closed sensors) | None | None | Single-solenoid gives a defined state on loss of signal (spring return). Dual-solenoid holds its last state. |
| **Vacuum gripper** | 1 to 2 DO (vacuum, blow-off), 1 DI (pressure switch) | 1 AI (vacuum sensor) | Optional IO-Link | Analog vacuum feedback allows part-present, leak, and condition monitoring. |
| **Electric gripper** | 2 to 4 DI/DO (grip, release, status) | Optional AI/AO | Often RS-485 or industrial Ethernet | Force and position are often set over the bus. Digital lines give fast open/close. |
| **Screwdriver** | Start, reverse, OK, NOK, ready | Optional torque AI | Fieldbus or serial for programs and results | Handshake timing matters. |
| **Dispenser / glue valve** | Valve on/off, ready | AO for flow or pressure, AI for pressure feedback | Optional | Proportional control adds timing and calibration needs. |
| **Welding torch** | Start, gas, wire feed | AO/AI for voltage and current setpoints | Fieldbus to the power source | Usually through a power-source interface and dedicated cabling. |
| **Camera / vision** | Trigger, ready | None | Ethernet, USB | Cable type and shielding in the dress pack matter. |
| **Force/torque sensor** | None | Legacy analog outputs on some models | RS-485, USB, or Ethernet | Digital interfaces avoid analog noise. |
| **Deburring or machining spindle** | Enable, running | AO speed command | Fieldbus to the drive | Safety enabling and cooling signals. |

### Signal Handshake Example

```mermaid
sequenceDiagram
    participant P as Robot program
    participant C as Controller I/O
    participant V as Valve and gripper
    participant S as Sensors
    P->>C: Set DO Grip to 1
    C->>V: 24 V to grip valve coil
    V->>S: Fingers close on part
    S-->>C: DI Closed becomes 1
    C-->>P: Input filtered, value stable
    P->>P: Wait for DI Closed with timeout
    alt Closed seen in time
        P->>C: Continue motion
    else Timeout
        P->>C: Raise fault, stop, no blind retry
    end
```

Good practice for this handshake:

- Wait for the confirming input **with a timeout**, and do not rely on a fixed delay.
- Check for **both sensors** on (open and closed at the same time) as a fault.
- Distinguish "closed on part" from "closed on nothing" using position, vacuum level, or part-present sensors.
- Set a defined output state before any motion that depends on it.

### Design Workflow

```mermaid
flowchart TD
    A["List tool functions: actuators, sensors, ID, safety, process equipment"] --> B["Assign each to a signal type: DI, DO, AI, AO, serial, fieldbus, safety"]
    B --> C["Count signals and compare with controller and flange capability"]
    C --> D{"Enough signals at the flange?"}
    D -- No --> E["Add changer pass-through, I/O block, IO-Link master, or smart tool"]
    D -- Yes --> F["Check logic type, voltage and current for each channel"]
    E --> F
    F --> G["Tool supply budget and cable voltage drop"]
    G --> H{"Within ratings with margin?"}
    H -- No --> I["Reduce load, shorten or enlarge cable, separate supply, or relocate valves"]
    I --> G
    H -- Yes --> J["Define safe states, safety signals and power-loss behavior"]
    J --> K["Configure filters, scaling, timeouts and fault handling"]
    K --> L["Commission: test each signal, record pin map and settings"]
```

### Worked Example: Signal and Power Budget for a Vacuum and Gripper Tool

#### Scenario

A tool with a pneumatic gripper and vacuum function is connected through a 3 m cable to a controller's tool supply. All values are illustrative assumptions, not any specific product.

| Item | Value |
| --- | --- |
| Tool supply | 24 V, 0.600 A continuous limit |
| Grip valve, vacuum valve, blow-off valve | 24 V, 2.0 W each |
| Gripper open and closed sensors | 12 mA each (3-wire PNP) |
| Vacuum sensor | 0 to 10 V output for 0 to −100 kPa, 20 mA supply current |
| Cable | 3.0 m, 0.25 mm² copper, one supply pair carrying the full current |
| Coil minimum voltage | 90 percent of 24 V (21.6 V) |
| Analog input | 12-bit, 0 to 10 V |
| Hold threshold | Vacuum at or below −60 kPa |
| Second sensor type | 4 to 20 mA pressure transmitter, 0 to 10 bar, 250 Ω burden |

Timing assumptions (worst case): controller output update 8 ms, valve response 10 ms, cylinder travel 40 ms, sensor response 1 ms, input filter 2 ms, controller input scan 8 ms.

#### Calculations

Coil data: $R=24^2/2=288\ \Omega$ and $I=2/24=83.3$ mA per valve. Total current, assuming all three valves are on at once (conservative, since the grip and blow-off valves are normally not on together):

$$I_{tot}=3(0.0833)+2(0.012)+0.020=0.294\ \text{A}$$

Cable loop resistance and drop:

$$R_{loop}=\frac{2(3.0)(0.0172)}{0.25}=0.4128\ \Omega,\qquad \Delta V=0.294\times0.4128\approx0.121\ \text{V}$$

Analog scaling: $LSB=10/4096=2.441$ mV, which corresponds to $100/4096=0.0244$ kPa per count. A reading of 6.2 V gives code $\text{round}(6.2/10\times4096)=2540$, which is about −62.01 kPa.

#### Python Verification Script

```python
import math

# ---- Tool supply budget (illustrative) ----
SUPPLY_V, LIMIT_A = 24.0, 0.600
coils_w   = {"Grip valve": 2.0, "Vacuum valve": 2.0, "Blow-off valve": 2.0}
sensors_a = {"Open sensor": 0.012, "Closed sensor": 0.012, "Vacuum sensor": 0.020}

total = 0.0
for name, p in coils_w.items():
    i = p / SUPPLY_V
    total += i
    print(f"{name:<16}{i:.4f} A  (R = {SUPPLY_V**2 / p:.0f} ohm)")
for name, i in sensors_a.items():
    total += i
    print(f"{name:<16}{i:.4f} A")
print(f"{'Total current':<16}{total:.4f} A  ({100 * total / LIMIT_A:.1f} % of {LIMIT_A:.3f} A)")

# ---- Cable drop ----
RHO, AREA, LENGTH = 0.0172, 0.25, 3.0      # ohm*mm^2/m, mm^2, m
r_loop = 2 * LENGTH * RHO / AREA
drop = total * r_loop
v_tool = SUPPLY_V - drop
print(f"Loop resistance : {r_loop:.4f} ohm")
print(f"Voltage drop    : {drop:.3f} V ({100 * drop / SUPPLY_V:.2f} %)")
print(f"Voltage at tool : {v_tool:.2f} V (coil minimum {0.9 * SUPPLY_V:.1f} V)")

# ---- 0-10 V analog vacuum sensor, 12-bit input ----
BITS, V_FS, SPAN_KPA = 12, 10.0, 100.0
lsb_v = V_FS / 2**BITS
kpa_per_count = SPAN_KPA / 2**BITS
volts = 6.2
code = round(volts / V_FS * 2**BITS)
vac = -code / 2**BITS * SPAN_KPA
thr_code = math.ceil(6.0 / V_FS * 2**BITS)
print(f"LSB             : {lsb_v * 1000:.3f} mV = {kpa_per_count:.4f} kPa per count")
print(f"Code at {volts:.2f} V   : {code} -> {vac:.2f} kPa")
print(f"Hold threshold  : code >= {thr_code} (6.00 V = -60.0 kPa)")
print(f"Sensor +/-1 %FS : +/-1.00 kPa = {1.0 / kpa_per_count:.0f} counts")

# ---- 4-20 mA transmitter, 0-10 bar, 250 ohm burden ----
def loop(i_ma, lo=0.0, hi=10.0, burden=250.0):
    if i_ma < 3.6:
        return None, i_ma / 1000 * burden
    return lo + (i_ma - 4.0) / 16.0 * (hi - lo), i_ma / 1000 * burden

val, vb = loop(12.0)
print(f"Loop 12.0 mA    : {val:.2f} bar, {vb:.2f} V across 250 ohm")
val, vb = loop(2.0)
print(f"Loop 2.0 mA     : {'FAULT (wire break or sensor failure)' if val is None else val}")

# ---- Close-confirm timing, worst case (ms) ----
stages = {"Controller output update": 8.0, "Valve response": 10.0, "Cylinder travel": 40.0,
          "Sensor response": 1.0, "Input filter": 2.0, "Controller input scan": 8.0}
print(f"Worst-case close-confirm latency: {sum(stages.values()):.1f} ms")
```

**Output**

Values are rounded. Exact formatting depends on the Python version.



```
Grip valve      0.0833 A  (R = 288 ohm)
Vacuum valve    0.0833 A  (R = 288 ohm)
Blow-off valve  0.0833 A  (R = 288 ohm)
Open sensor     0.0120 A
Closed sensor   0.0120 A
Vacuum sensor   0.0200 A
Total current   0.2940 A  (49.0 % of 0.600 A)
Loop resistance : 0.4128 ohm
Voltage drop    : 0.121 V (0.51 %)
Voltage at tool : 23.88 V (coil minimum 21.6 V)
LSB             : 2.441 mV = 0.0244 kPa per count
Code at 6.20 V   : 2540 -> -62.01 kPa
Hold threshold  : code >= 2458 (6.00 V = -60.0 kPa)
Sensor +/-1 %FS : +/-1.00 kPa = 41 counts
Loop 12.0 mA    : 5.00 bar, 3.00 V across 250 ohm
Loop 2.0 mA     : FAULT (wire break or sensor failure)
Worst-case close-confirm latency: 69.0 ms
```

#### Interpretation

- **Power budget passes.** The worst-case total of 0.294 A is about 49 percent of the assumed 0.600 A limit. This ignores solenoid inrush, so check the controller's peak current rating if several valves switch together. [Inference: depends on the controller's current-limit behavior.]
- **Cable drop is small.** The tool sees about 23.88 V, well above the 21.6 V coil minimum. Drop grows linearly with length and current and inversely with conductor area, and copper resistance rises with temperature. Longer runs, smaller conductors, or heavy loads should be rechecked.
- **Converter resolution is not the limit.** One count is 0.0244 kPa, but the sensor's assumed ±1 percent full-scale accuracy is about 41 counts. Do not place the hold threshold tightly against the sensor's uncertainty. Leave margin or calibrate.
- **Current loops detect faults.** A reading of 2.0 mA is below the live-zero floor, so the program can flag a wire break, while a 0 to 10 V signal reading 0 V is ambiguous (it could be a valid zero or a broken wire).
- **Timing.** The 69 ms worst case should set the confirm timeout (with margin), not a fixed wait. The controller scan times dominate when the mechanical motion is fast, so faster I/O or a fieldbus update can help.

### EMC, Wiring, and Cable Practice

| Practice | Reason |
| --- | --- |
| Use shielded twisted pairs for analog and bus signals | Reduces coupling from motor and valve noise. |
| Ground the shield at one end for low-frequency analog signals, or follow the controller manual | Avoids ground loops. Some systems call for both ends with proper bonding at high frequency. |
| Separate signal cables from power and motor cables | Limits induced noise. |
| Use flex-rated (torsion- and bend-rated) cables in moving dress packs | Standard cables fatigue and break. |
| Keep common and supply references clear | Avoids ground offsets that distort analog readings. |
| Add suppression for inductive loads | Protects outputs and reduces noise. |
| Use locking, sealed connectors (such as M8 or M12 types) | Vibration and washdown reliability. Check the IP rating of the mated pair. |
| Label every wire and keep a pin map | Speeds commissioning and troubleshooting. |
| Avoid sharing a supply between safety circuits and noisy loads | Prevents nuisance trips and safety-function interference. |

### Troubleshooting Guide

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Output on, tool does not move | Polarity mismatch, supply off, coil open, output tripped | Measure the voltage at the tool, check supply and output status LEDs. |
| Input stays off | PNP/NPN mismatch, sensor not powered, wiring error | Check polarity and the voltage at the input terminal. |
| Input stays partly on | Leakage of 2-wire sensor or induced voltage | Check off-state current and input type, add a bleeder resistor if recommended by the manufacturer. |
| Intermittent signals | Cable fatigue, loose connector, contact wear in a changer | Flex-test, inspect contacts, check for shield damage. |
| Noisy analog reading | Ground loop, unshielded cable, nearby motor cable | Re-route, shield, add filtering, move to a current loop. |
| Drifting analog value | Sensor drift, temperature, supply variation | Calibrate, check supply stability. |
| Voltage dips when a valve switches | Supply sag, high cable resistance | Measure at the tool during switching, enlarge conductors or add local capacitance or a separate supply. |
| Valve releases late | Flyback diode delaying turn-off, slow air exhaust | Compare with a faster clamp, check exhaust flow. |
| Part dropped on stop | Output goes to 0 on stop, single-solenoid valve | Review the safe state and the valve type. |
| Serial or bus tool not responding | Wrong baud rate, address, termination | Verify settings and cable type, test with a bus monitor. |

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Assuming the flange has as many I/O as the cabinet | The tool cannot be fully wired without extra modules. |
| Mixing PNP and NPN devices on one common | Inputs and outputs never activate. |
| Checking per-channel current but not the total supply current | Supply overload, voltage sag, and trips. |
| Ignoring cable voltage drop on long runs | Valves operate unreliably at low supply. |
| Using a fixed delay instead of a confirming input with a timeout | Mis-grips and undetected failures. |
| Treating standard I/O as safety-rated | Unsafe behavior on failure. |
| Not defining the output state at stop, power loss, or emergency stop | Parts dropped or tools left energized. |
| Reading analog 0 to 10 V as a reliable fault-detecting signal | A broken wire reads as a plausible zero. |
| Skipping suppression on inductive loads | Noise, output damage, and nuisance faults. |
| Leaving the pin map undocumented | Long commissioning time and errors during tool replacement. |
| Switching tool power with the changer under load | Contact arcing and wear. |
| Ignoring latency of fieldbus tools in timing-critical steps | Late or missed handshake signals. |

### Best-Practice Checklist

- Start from the tool's signal list and compare it with the controller and flange capability before choosing the tool or changer.
- Match polarity (PNP or NPN), voltage, input type, and current ratings, and record the pin map.
- Budget the **total** tool supply current and the voltage at the tool, including peak currents and cable drop.
- Add suppression to inductive loads unless the output or connector provides it.
- Prefer current loops or digital links for noisy or long analog connections, and use shielded twisted pairs.
- Use confirming inputs with **timeouts**, plausibility checks (open and closed both on is a fault), and defined fault handling.
- Define and test the **safe state** for every output at stop, emergency stop, and power loss.
- Keep safety functions on safety-rated, redundant paths, and follow the applicable standards and a documented risk assessment.
- Interlock the changer unlock command with tool-on-stand and part-released conditions.
- Use tool-ID pins or IO-Link identity to select the TCP and payload set automatically.
- Document wiring, scaling, filters, thresholds, and firmware or parameter versions, and re-verify after any change.

**Conclusion**

Controller signals and the tool interface define the practical limits of an end effector: how many actuators it can command, how reliably it can confirm its state, and how safely it behaves when something fails. Digital I/O handles switching and handshakes, analog I/O handles proportional commands and measurements, and serial or fieldbus links carry richer data over fewer wires. A sound design counts signals early, matches logic polarity and ratings, budgets supply current and voltage drop, scales analog values with the whole accuracy chain in mind, and defines safe states and fault handling. It also documents the final pin map and settings.

**Related Topics**

- Tool changer selection and electrical pass-through modules
- IO-Link masters, devices, and parameter management for tooling
- Pneumatic valve manifolds and fieldbus nodes on end effectors
- Vacuum generators, vacuum sensing, and grip verification
- Safety-rated tool functions (ISO 13849-1, ISO 10218, ISO/TS 15066)
- Cable management, dress packs, and rotary couplings for end effectors
- Tool Center Point (TCP) definition and automatic tool identification
- Industrial Ethernet and fieldbus integration for smart tools
- Force/torque sensor interfaces and signal conditioning
- Electromagnetic compatibility and grounding for robot cells