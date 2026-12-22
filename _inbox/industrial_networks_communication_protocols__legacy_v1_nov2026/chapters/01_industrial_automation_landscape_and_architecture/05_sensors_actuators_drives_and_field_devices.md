## Sensors, Actuators, Drives, and Field Devices


### Overview and Architectural Placement

Field devices are the components that interact directly with the physical process or machine. **Sensors** convert physical quantities (temperature, pressure, position, flow) into signals. **Actuators** and **drives** convert control signals into physical action (valve movement, motor rotation, linear force). In the ISA-95 / Purdue Reference Model, these devices sit at **Level 0 (the physical process)**, and they are wired or networked to **Level 1 (basic control)** devices such as PLCs, DCS controllers, and RTUs.

| Purdue Level | Function | Typical Components |
| --- | --- | --- |
| Level 0 | Physical process, sensing, actuation | Sensors, transmitters, valves, motors, drives, I/O-Link devices |
| Level 1 | Basic control | PLC, DCS controller, RTU, safety controller |
| Level 2 | Supervisory control | HMI, SCADA, engineering workstation |
| Level 3 | Site operations | MES, historian, batch management |
| Level 3.5 | Industrial DMZ | Firewalls, jump hosts, data diodes |
| Levels 4–5 | Enterprise | ERP, business networks |

The industrial network's job at this boundary is to move three kinds of data between field devices and controllers: **process data** (cyclic measurements and commands), **parameter/configuration data** (acyclic), and **diagnostic/maintenance data** (events, alarms, health status).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260" width="100%" role="img" aria-label="Field device signal chain">
<title>Field Device Signal Chain (svg_diagram)</title>
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#888888">Field Device Signal Chain (svg_diagram)</text>
<text x="450" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#888888">Level 0 (process) to Level 1 (basic control) and back</text>
<rect x="15" y="90" width="120" height="60" rx="6" fill="#EEEEEE" stroke="#555555" stroke-width="1.5" />
<text x="75" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Process</text>
<text x="75" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Variable</text>
<rect x="165" y="90" width="120" height="60" rx="6" fill="#E6F4EA" stroke="#2E7D32" stroke-width="1.5" />
<text x="225" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Sensor /</text>
<text x="225" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Transmitter</text>
<rect x="315" y="90" width="120" height="60" rx="6" fill="#E8F1FB" stroke="#2B5C9A" stroke-width="1.5" />
<text x="375" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Input Module</text>
<text x="375" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">/ Remote I/O</text>
<rect x="465" y="90" width="120" height="60" rx="6" fill="#FFF4D6" stroke="#B8860B" stroke-width="1.5" />
<text x="525" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Controller</text>
<text x="525" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">PLC / DCS</text>
<rect x="615" y="90" width="120" height="60" rx="6" fill="#E8F1FB" stroke="#2B5C9A" stroke-width="1.5" />
<text x="675" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Output Module</text>
<text x="675" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">/ Fieldbus</text>
<rect x="765" y="90" width="120" height="60" rx="6" fill="#FDECEA" stroke="#C62828" stroke-width="1.5" />
<text x="825" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Actuator /</text>
<text x="825" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Drive / Motor</text>
<line x1="135" y1="120" x2="163" y2="120" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="285" y1="120" x2="313" y2="120" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="435" y1="120" x2="463" y2="120" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="585" y1="120" x2="613" y2="120" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="735" y1="120" x2="763" y2="120" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<path d="M 825 150 L 825 205 L 75 205 L 75 152" fill="none" stroke="#444444" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr)" />
<text x="450" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#888888">Physical feedback: the actuator changes the process, and the sensor measures the result</text>
</svg>

### Core Terminology

| Term | Definition |
| --- | --- |
| **Sensor** | Element that responds to a physical quantity (the sensing principle itself, e.g., an RTD element). |
| **Transducer** | Device converting one form of energy to another (e.g., pressure to voltage). |
| **Transmitter** | Sensor plus signal conditioning that outputs a standardized signal (e.g., 4–20 mA, HART, PROFIBUS PA, Ethernet-APL). |
| **Actuator** | Device that converts a control signal and energy source into mechanical motion or force. |
| **Final control element** | The device that directly manipulates the process (e.g., control valve with actuator and positioner). |
| **Drive** | Power electronics and control that regulate a motor's speed, torque, or position (VFD, servo drive, soft starter). |
| **Field device** | Any instrument, actuator, drive, or I/O node installed in the plant or machine and connected to a controller. |
| **Smart/intelligent device** | Field device with an embedded microprocessor providing digital communication, diagnostics, and configuration. |

### Sensors

#### Performance Characteristics

| Characteristic | Meaning |
| --- | --- |
| Range / Span | Lower and upper measurable limits (LRV, URV); span = URV − LRV |
| Accuracy | Maximum deviation from the true value, often in % of span or % of reading |
| Resolution | Smallest detectable change |
| Repeatability | Agreement across repeated measurements under identical conditions |
| Linearity | Deviation of the response from an ideal straight line |
| Hysteresis | Difference in output for the same input approached from opposite directions |
| Response time | Time to reach a given fraction (often 63.2% or 90%) of a step change |
| Drift | Slow change in output over time or with temperature |
| Turndown ratio | Ratio of maximum calibrated range to minimum usable range of a smart transmitter |

#### Discrete (Binary) Sensors

Discrete sensors output an ON/OFF state.

| Type | Principle | Notes |
| --- | --- | --- |
| Inductive proximity | Eddy-current damping of an oscillator | Metals only; sensing distance depends on target material (correction factors vary by vendor) |
| Capacitive proximity | Change in dielectric/capacitance | Detects non-metals, liquids, granules; sensitive to buildup and humidity |
| Photoelectric | Through-beam, retro-reflective, diffuse, background suppression | Highest range; sensitive to contamination |
| Ultrasonic | Time-of-flight of sound | Works with transparent objects |
| Magnetic / reed / Hall | Magnetic field detection | Common for cylinder position |
| Limit switch | Mechanical contact | Robust but wears |
| Pressure/level/flow switch | Setpoint-based contact or electronic output | Often used for protection or safety interlocks |

**Output configurations**

- **PNP (sourcing)**: output switches +24 V to the load when active.
- **NPN (sinking)**: output switches 0 V (ground) to the load when active.
- **NO / NC**: normally open / normally closed contact behavior. Normally closed wiring enables wire-break detection because a broken wire looks like an active trip.
- **2-wire, 3-wire, 4-wire**: wire count; 4-wire devices often provide complementary outputs.
- **IO-Link in SIO mode**: the same pin acts as a standard binary output when no IO-Link master negotiation is active.

A PLC input module must match the sensor: a **sinking input** accepts a PNP sensor, and a **sourcing input** accepts an NPN sensor. Mismatch is a common commissioning fault.

#### Analog Sensors by Measured Variable

| Variable | Common Technologies | Typical Output |
| --- | --- | --- |
| Temperature | RTD (Pt100/Pt1000), thermocouple, thermistor, infrared | Resistance, mV, 4–20 mA via transmitter |
| Pressure | Piezoresistive, capacitive, strain gauge | 4–20 mA, 0–10 V, digital |
| Differential pressure | Capacitive cell | 4–20 mA + HART |
| Flow | Magnetic, Coriolis, vortex, ultrasonic, thermal mass, orifice/DP | 4–20 mA, pulse, digital |
| Level | Radar (FMCW, guided wave), ultrasonic, hydrostatic, capacitance, vibrating fork | 4–20 mA, digital, switch |
| Position / displacement | LVDT, potentiometer, magnetostrictive, laser triangulation | Analog, SSI, digital |
| Speed / rotation | Incremental/absolute encoder, resolver, tacho | Pulses, SSI, BiSS, EnDat |
| Force / weight | Load cell (strain gauge bridge) | mV/V, amplified analog, digital |
| Analytical | pH, conductivity, dissolved oxygen, gas | 4–20 mA + HART, digital |
| Vision / identification | Cameras, barcode, RFID | Ethernet, discrete I/O |

#### Temperature Measurement Details

**RTD (Pt100)** resistance for $T \ge 0\,^\circ\mathrm{C}$ follows the Callendar–Van Dusen simplification:

$$R(T) = R_0\left(1 + A\,T + B\,T^2\right)$$

with $R_0 = 100\ \Omega$, $A = 3.9083\times10^{-3}\ ^\circ\mathrm{C}^{-1}$, $B = -5.775\times10^{-7}\ ^\circ\mathrm{C}^{-2}$ (IEC 60751). At $100\,^\circ\mathrm{C}$, $R \approx 138.51\ \Omega$.

- **2-wire**: lead resistance adds directly to error.
- **3-wire**: assumes equal lead resistances and compensates them.
- **4-wire**: eliminates lead resistance effects (best accuracy).

**Thermocouples** generate a voltage from the Seebeck effect between two dissimilar metals. Output is a few tens of µV per °C and requires **cold-junction compensation** and linearization. Common types are K (general purpose), J, T, E, N, and S/R/B (high temperature, platinum-based). Thermocouple extension wire must match the thermocouple type.

#### Flow, Pressure, and Level Relationships

**Differential-pressure flow (orifice plate)**:

$$Q = C_d\,\epsilon\,\frac{\pi d^2}{4}\sqrt{\frac{2\,\Delta P}{\rho\,(1-\beta^4)}}$$

where $C_d$ is the discharge coefficient, $\epsilon$ the expansibility factor, $d$ the orifice diameter, $\beta = d/D$, and $\rho$ the fluid density. Flow is proportional to $\sqrt{\Delta P}$, so many DP transmitters offer square-root extraction.

**Magnetic flowmeter (Faraday's law)**: the induced voltage is proportional to mean velocity,

$$U = k\,B\,D\,\bar{v}$$

with $B$ the magnetic flux density, $D$ the pipe diameter, and $k$ a calibration constant. The fluid must be electrically conductive.

**Hydrostatic level**:

$$h = \frac{P}{\rho g}$$

#### Position and Speed Sensors (Encoders)

| Type | Characteristics |
| --- | --- |
| Incremental (A/B/Z) | Quadrature pulses; position is lost at power-down; needs homing |
| Absolute single-turn | Unique code per angle within one revolution |
| Absolute multi-turn | Tracks revolutions (mechanical gearing or battery/energy-harvesting) |
| Resolver | Robust analog rotary transformer; used in harsh environments |
| Interfaces | SSI, BiSS-C, EnDat, HIPERFACE, and fieldbus-integrated encoders (e.g., PROFINET, EtherCAT) |

With 4× quadrature decoding, counts per revolution = $4 \times \text{PPR}$. A 1024 PPR encoder yields 4096 counts per revolution. An absolute encoder with $n$ bits of single-turn resolution yields $2^n$ positions per revolution.

#### Safety Sensors

Safety-related sensors (light curtains per IEC 61496, safety laser scanners, safety door switches, e-stops per ISO 13850, safety mats) typically use redundant channels, cross-monitoring, and test pulses. They connect via safety relays, safety I/O, or safety protocols (PROFIsafe, CIP Safety, Safety over EtherCAT/FSoE), which rely on the **black channel** principle (IEC 61784-3), where the safety layer detects any corruption introduced by the underlying network.

**Key Points**

- A sensor is only as good as its signal chain: sensing element, conditioning, conversion, transmission, and scaling all contribute to uncertainty.
- Choose normally-closed or live-zero signaling wherever wire-break detection matters.
- Always confirm that sensor output type (PNP/NPN, voltage/current) matches the input module type.

### Analog Signaling: 4–20 mA and HART

#### Current Loop Fundamentals

The 4–20 mA loop is the dominant analog standard. It transmits a process variable as current, which is robust against voltage drop and noise. The **live zero** (4 mA) allows distinguishing a true 0% measurement from a broken wire (0 mA).

Scaling from current to engineering units:

$$PV = LRV + \frac{I - 4}{16}\,(URV - LRV)$$

and the inverse:

$$I = 4 + 16\,\frac{PV - LRV}{URV - LRV}\ \text{mA}$$

**Example**

A pressure transmitter is ranged 0–10 bar. At $I = 12$ mA:

$$PV = 0 + \frac{12-4}{16}\times 10 = 5\ \text{bar}$$

At $I = 16.8$ mA: $PV = \frac{12.8}{16}\times10 = 8\ \text{bar}$.

#### NAMUR NE43 Failure Signaling

NAMUR NE43 defines signal ranges so that failures can be distinguished from valid measurements:

| Signal Range | Meaning |
| --- | --- |
| 3.8 – 20.5 mA | Valid measurement information (including limited over/underrange) |
| < 3.6 mA | Failure (downscale alarm) |
| > 21.0 mA | Failure (upscale alarm) |

Transmitter alarm direction (upscale/downscale) is configurable and should be selected to match the process's safe state.

#### Loop Types and Powering

| Type | Description |
| --- | --- |
| 2-wire (loop-powered) | Transmitter draws power from the signal loop (most common; typically 24 VDC supply) |
| 3-wire | Separate supply wire; signal referenced to common |
| 4-wire (active) | Separate power and signal wires; required for high-power devices |

Maximum loop resistance for a loop-powered transmitter:

$$R_{max} = \frac{V_{supply} - V_{min,tx}}{I_{max}}$$

**Example**: With a 24 V supply, a transmitter minimum operating voltage of 12 V, and a worst-case current of 22 mA, $R_{max} = \frac{24-12}{0.022} \approx 545\ \Omega$. Cable resistance, safety barriers, and the input resistor all count against this budget.

A $250\ \Omega$ precision resistor converts 4–20 mA into 1–5 V.

#### ADC Resolution

$$\text{LSB} = \frac{\text{Full Scale Span}}{2^n}$$

A 12-bit converter mapping the 16 mA span (4–20 mA) gives $16/4096 \approx 3.9\ \mu\text{A}$ per count, about 0.024% of span. Raw count scaling conventions are vendor-specific (for example, some PLC families use 0–27648 counts for the nominal range).

#### HART Overlay

HART (Highway Addressable Remote Transducer) superimposes a digital signal on the 4–20 mA loop using **Bell 202 FSK**: 1200 Hz represents logic 1 and 2200 Hz represents logic 0, at 1200 bit/s, with approximately ±0.5 mA amplitude. Because the average of the FSK waveform is zero, the analog signal remains unaffected.

- The loop requires a minimum loop impedance (commonly satisfied by a 250 Ω resistor).
- **Multidrop mode** places several devices on one pair with the analog current fixed (typically 4 mA each); address range depends on HART revision.
- **Variables**: PV, SV, TV, QV, plus device status, diagnostics, and configuration.
- **WirelessHART (IEC 62591)** uses 2.4 GHz IEEE 802.15.4 radios in a time-synchronized mesh.
- **HART-IP** carries HART commands over Ethernet.

### Actuators

#### Classification by Energy Source

| Energy | Examples | Strengths | Limitations |
| --- | --- | --- | --- |
| Electric | Motors, electric linear actuators, solenoids, multi-turn valve actuators | Precise, clean, easy integration | Lower force density than hydraulics |
| Pneumatic | Cylinders, diaphragm actuators, air motors | Simple, fast, intrinsically safe, low cost | Compressibility limits stiffness; requires air supply |
| Hydraulic | Cylinders, proportional/servo valves | Very high force density | Leaks, maintenance, noise, heat |

#### Control Valves

A control valve assembly consists of a **valve body** (globe, ball, butterfly, rotary plug), an **actuator** (spring-and-diaphragm, piston, or electric), and usually a **positioner**.

**Positioners**

- **Analog positioner**: takes 4–20 mA, uses a pneumatic mechanism and feedback linkage.
- **Smart (digital) positioner**: microprocessor-based, supports HART/FF/PROFIBUS PA/APL, auto-calibration, valve signature diagnostics, and **partial stroke testing (PST)** for safety valves.
- **I/P converter**: converts a current signal (I) into a pneumatic pressure (P), typically 3–15 psi or 0.2–1.0 bar.

**Fail-safe action** is defined by spring position on loss of signal or air: **fail-open**, **fail-closed**, or **fail-in-place (last position)**. It must be chosen from a process-safety standpoint.

**Flow capacity** (liquids, simplified, US units):

$$Q = C_v\sqrt{\frac{\Delta P}{SG}}$$

with $Q$ in gpm, $\Delta P$ in psi, and $SG$ the specific gravity. For water ($SG=1$), $\Delta P = 4$ psi, and $Q = 100$ gpm, the required $C_v = 100/\sqrt{4} = 50$. Valve sizing in practice follows IEC 60534 and accounts for choked flow, cavitation, and viscosity.

**Inherent characteristics**: linear, equal-percentage, and quick-opening. These describe flow versus stroke at constant pressure drop; the installed characteristic differs.

#### Solenoid Valves and Valve Terminals

- **Direct-acting** solenoid valves move the seal directly with the coil.
- **Pilot-operated** valves use line pressure assisted by a small pilot, enabling larger flow.
- Coil voltages are typically 24 VDC, 110/230 VAC; DC coils can be driven directly from PLC outputs through suitable output modules.
- **Valve terminals/islands** group many solenoid valves behind a single fieldbus or industrial Ethernet node, reducing wiring.

#### Pneumatic Cylinders

Theoretical force on the extend stroke:

$$F = P \cdot A = P \cdot \frac{\pi D^2}{4}$$

**Example**: a 50 mm bore cylinder at 6 bar (600 kPa) gives $A = \frac{\pi (0.05)^2}{4} \approx 1.96\times10^{-3}\ \text{m}^2$ and $F \approx 1178\ \text{N}$. Actual force is lower due to friction and the back-pressure on the rod side.

#### Other Final Elements

| Device | Use |
| --- | --- |
| Electromechanical relay / contactor | Switching high-current loads, motor starting |
| Solid-state relay (SSR) / thyristor power controller | Fast, silent heater switching and power control |
| Electric valve actuator (on/off, modulating) | Large valves, remote sites |
| Proportional/servo hydraulic valve | Precise hydraulic motion control |
| Signal lamps, beacons, horns | Operator signaling |
| Stack lights with IO-Link | Networked status indication |

### Motors and Drives

#### Motor Types

| Motor | Characteristics |
| --- | --- |
| AC induction (squirrel-cage) | Rugged, low cost; dominant for pumps, fans, conveyors |
| Permanent-magnet synchronous (PMSM) | High efficiency and torque density; servo and high-efficiency drives |
| Brushless DC (BLDC) | Trapezoidal commutation; compact drives |
| Stepper | Open-loop positioning; low cost; can lose steps without feedback |
| Brushed DC | Simple control; brush maintenance |

Synchronous speed of an AC machine:

$$n_s = \frac{120\,f}{p}\ \text{rpm}$$

where $f$ is the supply frequency (Hz) and $p$ the number of poles. For a 4-pole motor at 50 Hz, $n_s = 1500$ rpm; at 60 Hz, 1800 rpm. Induction motor slip:

$$s = \frac{n_s - n}{n_s}$$

At 3% slip on 50 Hz, a 4-pole motor runs at about 1455 rpm.

#### Variable Frequency Drives (VFDs)

A VFD consists of a **rectifier** (AC to DC), a **DC bus** with capacitors (and optionally chokes), and an **inverter** (IGBT-based PWM output that synthesizes variable-frequency, variable-voltage AC).

**Control methods**

- **Scalar V/f**: keeps the voltage-to-frequency ratio roughly constant to maintain flux; simple, adequate for fans and pumps.
- **Sensorless vector / field-oriented control (FOC)**: decouples torque- and flux-producing current components for better low-speed torque and dynamics.
- **Closed-loop vector**: uses an encoder for high accuracy at near-zero speed.
- **Direct torque control (DTC)**: a vendor-specific torque-based alternative.

**Affinity laws** for centrifugal loads (ideal, ignoring static head and efficiency changes):

$$\frac{Q_2}{Q_1} = \frac{N_2}{N_1},\qquad \frac{H_2}{H_1} = \left(\frac{N_2}{N_1}\right)^2,\qquad \frac{P_2}{P_1} = \left(\frac{N_2}{N_1}\right)^3$$

**Example**: a 15 kW pump slowed to 80% speed requires ideally $15 \times 0.8^3 = 7.68$ kW. Systems with significant static head save less than this ideal figure.

**Other starting methods**: direct-on-line (DOL), star-delta, and soft starters (thyristor voltage ramping) provide lower-cost starting without speed control.

#### Servo Drives

A servo system uses cascaded control loops:

1. **Current (torque) loop**: innermost, fastest.
2. **Velocity loop**: middle.
3. **Position loop**: outermost, slowest.

Typical update rates fall in the tens of kHz for current loops and in the low kHz range for velocity and position loops, but values vary by vendor and drive class [Inference]. Feedback devices include incremental encoders, resolvers, and digital absolute encoders (EnDat, HIPERFACE, BiSS). Motion networks (EtherCAT, PROFINET IRT, SERCOS III, CIP Motion) provide **synchronized** setpoints across axes, commonly using distributed clocks or equivalent time synchronization.

#### Drive Communication Profiles

Drive profiles standardize how a controller commands drives regardless of vendor.

| Profile | Used With | Description |
| --- | --- | --- |
| **PROFIdrive** | PROFIBUS, PROFINET | Standard telegrams carry control/status words and setpoints/actuals |
| **CiA 402 (IEC 61800-7-201/301)** | CANopen, EtherCAT (CoE), others | Standardized state machine and operating modes |
| **ODVA AC/DC Drive profile** | DeviceNet, EtherNet/IP | CIP objects for drive control |
| **SERCOS** | SERCOS III | Real-time motion with IDN-based parameters |
| **Vendor register maps** | Modbus RTU/TCP | Control/status registers defined by each manufacturer |

**PROFIdrive Standard Telegram 1** (speed control, 2 words in and 2 words out):

- Controller to drive: `STW1` (control word 1) and `NSOLL_A` (speed setpoint).
- Drive to controller: `ZSW1` (status word 1) and `NIST_A` (speed actual).
- Speed values are normalized: `0x4000` (16384) corresponds to 100% of the configured reference speed.
- Selected `STW1` bits: bit 0 ON/OFF1, bit 1 OFF2 (coast to stop), bit 2 OFF3 (quick stop), bit 3 enable operation, bit 6 enable setpoint, bit 7 acknowledge fault, bit 10 control by PLC.

**CiA 402 core objects**

| Object | Name |
| --- | --- |
| `0x6040` | Controlword |
| `0x6041` | Statusword |
| `0x6060` / `0x6061` | Modes of operation / display |
| `0x607A` | Target position |
| `0x60FF` | Target velocity |
| `0x6071` | Target torque |

Operating modes include Profile Position (PP), Profile Velocity (PV), Profile Torque (TQ), Homing (HM), and Cyclic Synchronous Position/Velocity/Torque (CSP/CSV/CST).

```mermaid
stateDiagram-v2
    [*] --> NotReadyToSwitchOn
    NotReadyToSwitchOn --> SwitchOnDisabled: automatic
    SwitchOnDisabled --> ReadyToSwitchOn: Shutdown 0x06
    ReadyToSwitchOn --> SwitchedOn: Switch on 0x07
    SwitchedOn --> OperationEnabled: Enable operation 0x0F
    OperationEnabled --> SwitchedOn: Disable operation 0x07
    SwitchedOn --> ReadyToSwitchOn: Shutdown 0x06
    ReadyToSwitchOn --> SwitchOnDisabled: Disable voltage 0x00
    OperationEnabled --> QuickStopActive: Quick stop 0x02
    QuickStopActive --> SwitchOnDisabled: Stop complete or disable voltage
    OperationEnabled --> FaultReactionActive: Fault detected
    FaultReactionActive --> Fault: automatic
    Fault --> SwitchOnDisabled: Fault reset bit 7 rising edge
```

Statusword state decoding (masks per CiA 402):

| State | Mask | Value |
| --- | --- | --- |
| Not ready to switch on | `0x004F` | `0x0000` |
| Switch on disabled | `0x004F` | `0x0040` |
| Ready to switch on | `0x006F` | `0x0021` |
| Switched on | `0x006F` | `0x0023` |
| Operation enabled | `0x006F` | `0x0027` |
| Quick stop active | `0x006F` | `0x0007` |
| Fault reaction active | `0x004F` | `0x000F` |
| Fault | `0x004F` | `0x0008` |

#### Drive Safety Functions (IEC 61800-5-2)

| Function | Meaning |
| --- | --- |
| **STO** (Safe Torque Off) | Removes torque-producing energy from the motor |
| **SS1 / SS2** (Safe Stop 1/2) | Controlled stop followed by STO (SS1) or safe operating stop (SS2) |
| **SLS** (Safely Limited Speed) | Speed is monitored and limited |
| **SBC** (Safe Brake Control) | Safe control of a holding brake |
| **SDI / SLP** | Safe direction / safely limited position |

STO is typically implemented through dedicated hardwired safety inputs on the drive or via a safety protocol (PROFIsafe, CIP Safety, FSoE).

**Key Points**

- Drives are both field devices and network nodes: they expose a control interface (state machine plus setpoints) and a rich parameter/diagnostic interface.
- Standard profiles (PROFIdrive, CiA 402) allow interchangeable drives; vendor register maps over Modbus require device-specific documentation.
- VFD energy savings on centrifugal loads follow the cube law in ideal conditions.

### Field Device Connectivity

#### Connectivity Options

| Technology | Medium | Typical Role for Field Devices |
| --- | --- | --- |
| Hardwired discrete I/O | 24 VDC pairs | Binary sensors, solenoids, contactors |
| Hardwired analog I/O | 4–20 mA, 0–10 V, RTD, TC | Process transmitters, analog actuators |
| HART | FSK on 4–20 mA | Smart instrument configuration and diagnostics |
| IO-Link (IEC 61131-9) | 3-wire point-to-point | Smart sensors/actuators at the machine edge |
| AS-Interface | 2-wire flat cable (power + data) | Simple sensors/actuators, safety (ASi Safe) |
| PROFIBUS DP | RS-485 | Remote I/O, drives |
| PROFIBUS PA / FOUNDATION Fieldbus H1 | 31.25 kbit/s, IEC 61158-2, bus-powered | Process instrumentation, intrinsically safe segments |
| Modbus RTU | RS-485 | Meters, VFDs, simple devices |
| CANopen / DeviceNet | CAN | Machine devices, drives |
| PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, POWERLINK, CC-Link IE | Ethernet | I/O, drives, motion, controllers |
| Ethernet-APL (10BASE-T1L, IEEE 802.3cg) | Single twisted pair, 10 Mbit/s | Process instruments with power and data over one pair, up to 1000 m, usable in hazardous areas |
| WirelessHART, ISA100.11a | 2.4 GHz mesh | Retrofit monitoring |
| OPC UA | Ethernet | Information-model access to device data |

```mermaid
flowchart TB
    PLC["Controller: PLC or DCS"]
    ETH["Industrial Ethernet: PROFINET, EtherNet/IP, EtherCAT, Modbus TCP"]
    RIO["Remote I/O Block"]
    IOLM["IO-Link Master"]
    DRV["Drive: VFD or Servo"]
    APL["Ethernet-APL Field Switch"]
    VT["Valve Terminal"]
    ISEN["Smart Sensor via IO-Link"]
    BSEN["Binary Sensor 24 V PNP"]
    TXA["Process Transmitter via APL"]
    MOT["Motor"]
    HIO["Analog Input with HART"]
    TXH["4-20 mA HART Transmitter"]

    PLC --> ETH
    PLC --> HIO
    ETH --> RIO
    ETH --> IOLM
    ETH --> DRV
    ETH --> APL
    RIO --> BSEN
    RIO --> VT
    IOLM --> ISEN
    DRV --> MOT
    APL --> TXA
    HIO --> TXH
```

#### IO-Link in Detail

IO-Link (IEC 61131-9) is a point-to-point digital interface between an **IO-Link master** (with one or more ports) and an **IO-Link device**.

| Parameter | Value |
| --- | --- |
| Cable | Standard unshielded 3-wire (L+, L−, C/Q), up to 20 m |
| Connectors | M12 (A-coded, common), M8, M5 |
| Transmission rates | COM1: 4.8 kbaud, COM2: 38.4 kbaud, COM3: 230.4 kbaud |
| Process data | Cyclic, up to 32 bytes per direction |
| On-request data | Acyclic parameters via ISDU (Indexed Service Data Unit) |
| Events | Diagnostics and notifications |
| Port Class A | 3 wires used (plus optional DI on pin 2); standard supply current limits |
| Port Class B | Additional power pair for actuators needing more power |
| Device description | **IODD** (IO Device Description) XML file |
| Minimum cycle time | On the order of 400 µs at COM3 for small payloads; device-dependent |

The master connects upstream via a fieldbus or industrial Ethernet. A port can operate in **SIO mode** as a conventional binary I/O. IO-Link provides parameter server functionality, enabling automatic device replacement without manual reconfiguration.

#### AS-Interface

AS-Interface uses a single yellow two-wire cable carrying both power and data. Version-dependent addressing supports up to 31 (standard) or 62 (A/B addressing) slaves per master. Typical cycle times are around 5 ms (31 slaves) and 10 ms (62 slaves). ASi Safety allows safe devices on the same cable.

#### PROFIBUS PA and FOUNDATION Fieldbus H1

Both use the IEC 61158-2 physical layer (MBP: Manchester Bus Powered) at 31.25 kbit/s. They provide bus power and data over a twisted pair and support intrinsically safe installation via FISCO/entity concepts. Segment length, device count, and current budget depend on the barrier or power conditioner and the cable.

#### Ethernet-APL

Ethernet-APL extends Ethernet to the process field using a two-wire 10 Mbit/s full-duplex link (10BASE-T1L) with power delivered over the same pair (SPoE). Cable lengths of up to 1000 m and hazardous-area protection (intrinsically safe variants) are specified. Field switches connect trunk and spur segments to a standard Ethernet backbone running PROFINET, EtherNet/IP, HART-IP, or OPC UA.

#### Remote and Distributed I/O

- **Cabinet-mounted (IP20)** modules sit in control or junction cabinets.
- **Field-mounted (IP65/IP67)** blocks sit on the machine, reducing cable runs.
- **Hot-swap and redundancy** options exist for process-industry rack designs.

### Hazardous Areas, Protection, and Safety Integrity

| Topic | Summary |
| --- | --- |
| **Intrinsic safety (Ex i)** | Limits electrical energy to below ignition levels; uses zener barriers or galvanic isolators |
| **Other protection types** | Flameproof (Ex d), increased safety (Ex e), pressurization (Ex p), encapsulation (Ex m) |
| **Zone system (ATEX/IECEx)** | Gas: Zone 0, 1, 2; Dust: Zone 20, 21, 22 |
| **North American system** | Class / Division (or Zone) |
| **Ingress Protection (IP)** | IEC 60529 (e.g., IP67 = dust-tight, temporary immersion) |
| **NEMA** | North American enclosure types |
| **Functional safety** | IEC 61508 / IEC 61511 (SIL); ISO 13849 (PL); IEC 62061 (SIL for machinery) |

Safety-instrumented functions use field devices (sensors, logic solver, final elements) with certified failure data; the whole loop's probability of failure on demand (PFD) must meet the required SIL. Proof testing intervals for valves and sensors are a design parameter.

### Device Descriptions, Diagnostics, and Asset Management

| Technology | Purpose |
| --- | --- |
| **GSDML** | Device description for PROFINET |
| **GSD** | Device description for PROFIBUS |
| **EDS** | Electronic Data Sheet for EtherNet/IP, DeviceNet, CANopen |
| **ESI** | EtherCAT Slave Information XML |
| **IODD** | IO-Link device description |
| **EDDL / FDT-DTM / FDI (IEC 62769)** | Process-device integration and configuration frameworks |

**NAMUR NE107** standardizes device diagnostic status classes:

| Status | Typical Color | Meaning |
| --- | --- | --- |
| Failure (F) | Red | Output invalid due to malfunction |
| Function check (C) | Orange | Temporarily unavailable (e.g., maintenance work) |
| Out of specification (S) | Yellow | Operating outside specified conditions |
| Maintenance required (M) | Blue | Output valid, but maintenance should be planned |

Diagnostic data supports condition monitoring, predictive maintenance, and valve signature analysis. The **NAMUR Open Architecture (NOA)** concept provides a secondary path for monitoring data without interfering with the core automation channel.

### Timing and Latency Considerations

End-to-end loop latency is the sum of contributions:

$$t_{loop} = t_{sensor} + t_{filter} + t_{bus,in} + t_{PLC\ scan} + t_{bus,out} + t_{actuator}$$

Sensor response time, input filtering, network cycle time, controller scan time, and actuator/drive response all matter. A fast fieldbus does not compensate for a slow sensor or a heavily filtered input. For sampled control, the sampling period should be chosen relative to the process dynamics; as a common guideline, sample at least several times faster than the dominant process time constant [Inference; process-specific].

| Layer | Typical Considerations |
| --- | --- |
| Discrete I/O | Input filter times (ms) |
| Analog I/O | Conversion time and integration time (noise rejection of 50/60 Hz) |
| Fieldbus/Ethernet | Update/cycle time, jitter |
| Motion control | Isochronous (synchronized) mode, microsecond-level jitter requirements |
| Valve/actuator | Stroking time, deadband, stiction |

### Wiring, EMC, and Grounding Practices

- Separate power cables (motor, VFD output) from low-level signal cables; cross at right angles when unavoidable.
- Use **shielded, twisted-pair** cable for analog and encoder signals; ground the shield per the manufacturer and plant policy (often one end for low-frequency analog, both ends or 360° bonding for high-frequency EMC), noting the ground-loop trade-off.
- VFD output cables require **shielded motor cable** and proper 360° shield termination to limit conducted and radiated noise and bearing currents; line/motor reactors or filters may be needed.
- Use **galvanic isolation** (isolators, isolated I/O) to break ground loops and protect inputs.
- 24 VDC supplies for field devices should follow SELV/PELV practice and be adequately protected and sized.
- Label and document every loop (instrument index, loop sheets, I/O lists).

### Cybersecurity Considerations

Many legacy field devices lack authentication or encryption. Recommended practices (aligned with IEC 62443 concepts of zones and conduits) include:

- Segment field networks from supervisory and enterprise networks using firewalls.
- Disable unused services and ports; change default credentials.
- Control access to engineering tools and device configuration (for example, write-protect switches and role-based access where supported).
- Keep firmware inventory and apply vendor updates under change management.
- Prefer devices with secure protocols (e.g., OPC UA security, secured PROFINET/CIP features) where available. Support varies by device and vendor.

### Selection and Integration Checklist

| Criterion | Questions to Ask |
| --- | --- |
| Measurement/actuation requirements | Range, accuracy, speed, torque, force, duty cycle |
| Environment | Temperature, vibration, ingress protection, chemical compatibility, hazardous area rating |
| Signal/interface | Discrete, analog, HART, IO-Link, fieldbus, Ethernet, APL |
| Power | 24 VDC loop-powered, separate supply, AC, drive ratings |
| Safety | SIL/PL requirements, certified components, safe-state definition |
| Diagnostics | NE107 support, parameter server, predictive features |
| Integration | Device description files, PLC library/function blocks, engineering tool support |
| Lifecycle | Availability, spare parts, replaceability, calibration intervals |
| Cost of ownership | Wiring, commissioning, maintenance, energy |

### Practical Examples

#### Example 1: 4–20 mA Scaling with NE43 Diagnostics (Python)

```python
def scale_4_20(i_ma: float, lrv: float, urv: float):
    """Convert a 4-20 mA reading to engineering units with NE43-style checks."""
    if i_ma < 3.6:
        return None, "FAILURE: downscale (possible wire break)"
    if i_ma > 21.0:
        return None, "FAILURE: upscale (transmitter alarm)"
    if i_ma < 3.8 or i_ma > 20.5:
        status = "SATURATED: outside valid measurement band"
    else:
        status = "OK"
    pv = lrv + (i_ma - 4.0) / 16.0 * (urv - lrv)
    return pv, status

for current in (2.0, 3.7, 4.0, 12.0, 16.8, 20.0, 22.0):
    print(current, scale_4_20(current, 0.0, 10.0))
```

**Output**

```text
2.0 (None, 'FAILURE: downscale (possible wire break)')
3.7 (-0.1875, 'SATURATED: outside valid measurement band')
4.0 (0.0, 'OK')
12.0 (5.0, 'OK')
16.8 (8.0, 'OK')
20.0 (10.0, 'OK')
22.0 (None, 'FAILURE: upscale (transmitter alarm)')
```

#### Example 2: CiA 402 Enable Sequence (IEC 61131-3 Structured Text)

The sequence below drives a CiA 402 drive from fault or disabled state to Operation Enabled using the controlword and statusword. PDO mapping and object addresses are device-specific.

```pascal
FUNCTION_BLOCK FB_Cia402Enable
VAR_INPUT
    bEnable      : BOOL;   (* request drive enable *)
    bFaultReset  : BOOL;   (* request fault reset *)
    wStatusword  : WORD;   (* object 0x6041 *)
END_VAR
VAR_OUTPUT
    wControlword : WORD;   (* object 0x6040 *)
    bOpEnabled   : BOOL;
    bFault       : BOOL;
END_VAR

bOpEnabled := FALSE;
bFault     := FALSE;

IF NOT bEnable THEN
    wControlword := 16#0000;                         (* Disable voltage *)
ELSIF (wStatusword AND 16#004F) = 16#0008 THEN       (* Fault *)
    bFault := TRUE;
    IF bFaultReset THEN
        wControlword := 16#0080;                     (* Fault reset, bit 7 *)
    ELSE
        wControlword := 16#0000;
    END_IF
ELSIF (wStatusword AND 16#004F) = 16#0040 THEN       (* Switch on disabled *)
    wControlword := 16#0006;                         (* Shutdown *)
ELSIF (wStatusword AND 16#006F) = 16#0021 THEN       (* Ready to switch on *)
    wControlword := 16#0007;                         (* Switch on *)
ELSIF (wStatusword AND 16#006F) = 16#0023 THEN       (* Switched on *)
    wControlword := 16#000F;                         (* Enable operation *)
ELSIF (wStatusword AND 16#006F) = 16#0027 THEN       (* Operation enabled *)
    wControlword := 16#000F;
    bOpEnabled   := TRUE;
END_IF
END_FUNCTION_BLOCK
```

Fault reset is edge-triggered on bit 7, so the controlword should return to a state with bit 7 cleared after the fault condition is gone. Vendor implementations may include additional requirements or timing constraints.

#### Example 3: Modbus RTU Request Frame for a Drive or Meter (Python)

Register addresses and scaling are vendor-specific and must be taken from the device manual. This example reads 10 holding registers starting at address 0 from slave 1.

```python
def crc16_modbus(data: bytes) -> bytes:
    crc = 0xFFFF
    for byte in data:
        crc ^= byte
        for _ in range(8):
            if crc & 0x0001:
                crc = (crc >> 1) ^ 0xA001
            else:
                crc >>= 1
    return crc.to_bytes(2, "little")   # Modbus RTU sends CRC low byte first

def read_holding_request(slave: int, start: int, count: int) -> bytes:
    pdu = bytes([slave, 0x03]) + start.to_bytes(2, "big") + count.to_bytes(2, "big")
    return pdu + crc16_modbus(pdu)

print(read_holding_request(1, 0, 10).hex(" "))
```

**Output**

```text
01 03 00 00 00 0a c5 cd
```

#### Example 4: Decoding IO-Link Process Data (Python)

IO-Link process data layouts are defined by each device's IODD. This sketch assumes a hypothetical distance sensor with a 16-bit process data word, where the upper 14 bits hold the value in 0.1 mm units and the lowest two bits hold status flags. IO-Link integers are transmitted most-significant byte first.

```python
import struct

def decode_pd(raw: bytes):
    (word,) = struct.unpack(">H", raw)       # big-endian
    value_mm = (word >> 2) * 0.1
    out_of_range = bool(word & 0x02)
    switching_state = bool(word & 0x01)
    return value_mm, out_of_range, switching_state

print(decode_pd(bytes([0x0F, 0xA1])))
```

**Output**

```text
(99.2, False, True)
```

#### Example 5: Pump Speed Control Loop

1. A magnetic flowmeter (4–20 mA HART or Ethernet-APL) measures flow.
2. The PLC reads the value, scales it, and runs a PID algorithm.
3. The PID output becomes a speed reference sent to a VFD via PROFIdrive Telegram 1 (`NSOLL_A`), where `0x4000` represents 100% reference speed.
4. The VFD drives the motor, changing pump speed and flow.
5. The flowmeter measures the new flow, closing the loop.

Because flow is proportional to speed (ideal affinity law), reducing flow by 20% lowers ideal power consumption to roughly $0.8^3 = 51.2\%$ of the full-speed value, versus throttling with a control valve, which wastes energy as pressure drop.

### Common Pitfalls

- **PNP/NPN mismatch** between sensor and input module.
- **Ground loops** from multiple shield or signal grounds; use isolation where appropriate.
- **Incorrect alarm direction** on a transmitter, causing an unsafe state on failure.
- **Ignoring loop resistance budget**, leading to transmitter saturation or brownout near 20 mA.
- **Wrong fail-safe valve action** relative to the process safe state.
- **Unsynchronized scaling**: different range settings between transmitter, input module, and PLC logic.
- **Unshielded or poorly terminated VFD cables**, injecting noise into encoder and analog signals.
- **Overlooking sensor response time and filtering** when tuning fast loops.
- **Treating field devices as trusted**: legacy devices often have weak or no security.

**Conclusion**

Sensors, actuators, drives, and field devices form the physical interface of every industrial automation system. Their signaling method (discrete, 4–20 mA, HART, IO-Link, fieldbus, Ethernet-APL), electrical characteristics, hazardous-area ratings, safety capabilities, and diagnostic functions shape the architecture and performance of the industrial network. Sound design couples correct device selection and wiring practice with the right communication technology and a clear view of timing, safety, and security.

**Related Topics**

- Purdue Model and ISA-95 functional hierarchy
- Discrete and analog I/O module design (sinking/sourcing, isolation, filtering)
- HART, WirelessHART, and HART-IP in detail
- IO-Link master configuration, IODD usage, and parameter servers
- PROFIBUS DP/PA, FOUNDATION Fieldbus, and Modbus RTU
- PROFINET, EtherNet/IP, EtherCAT, and other industrial Ethernet protocols
- Ethernet-APL and 10BASE-T1L
- PROFIdrive and CiA 402 drive profiles
- Motion control networks and time synchronization
- Functional safety: IEC 61508/61511, ISO 13849, PROFIsafe, CIP Safety, FSoE
- Intrinsic safety and hazardous-area installation
- NAMUR NE107, NOA, and predictive maintenance
- Device integration: GSDML, EDS, ESI, FDI
- IEC 62443 industrial cybersecurity for field devices