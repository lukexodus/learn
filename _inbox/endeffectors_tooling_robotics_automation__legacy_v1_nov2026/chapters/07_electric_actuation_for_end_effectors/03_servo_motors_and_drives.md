## Servo motors and drives


### Overview

A **servo** is a closed-loop motion system: a motor, a feedback device, and a drive that measures the motor's behavior and corrects it continuously. The "servo motor" is usually a permanent-magnet synchronous motor (PMSM, often called brushless DC or BLDC) with an encoder or resolver. The **servo drive** (servo amplifier) combines a power inverter with cascaded current, velocity, and position controllers and a command interface.

For end-effectors, servo actuation gives controllable position, speed, and torque (hence force) from a compact package. Typical uses include electric grippers, wrist and tool-head rotation, screw-driving and nutrunning tools, force-controlled finishing heads, tool-changer actuation, and the joints of dexterous hands.

**Key Points**

- Servo performance comes from the control loop and feedback, not from the motor type alone. A stepper with an encoder and closed-loop control is also a servo, and so is a hobby servo with a potentiometer.
- In a PMSM, torque is proportional to the quadrature-axis current, $T = K_t i_q$. Torque control therefore reduces to current control, which is the foundation for force control in grippers and tools.
- Control loops are nested: a fast current loop (kHz-class bandwidth), a velocity loop, and a slower position loop. Each loop should be several times faster than the loop outside it.
- Motor continuous torque is thermally limited, peak torque is current-limited, and top speed is limited by bus voltage and back-EMF.
- Regeneration, safety (safe torque off), holding behavior on power loss, and electromagnetic compatibility must be designed in, not added later.

### System Architecture

```mermaid
flowchart LR
    HOST["Cell controller, PLC, or robot controller"] -->|"Fieldbus: EtherCAT, CANopen, PROFINET"| DRV["Servo drive"]
    PSU["DC supply 24 or 48 V, or AC mains"] --> DRV
    DRV -->|"Three-phase PWM power"| MOT["Servo motor"]
    MOT --> RED["Reducer, screw, or belt"]
    RED --> TOOL["End-effector: jaws, spindle, wrist"]
    MOT --> ENC["Encoder or resolver"]
    ENC -->|"Position feedback"| DRV
    SAFE["Safety controller"] -->|"STO"| DRV
    BRK["Holding brake"] --- MOT
    FT["Force or torque sensor"] -->|"Optional force feedback"| HOST
```

Common packaging for end-effector axes:

| Packaging | Description | Typical use |
| --- | --- | --- |
| Separate motor and panel drive | Motor and drive connected by power and feedback cables | Larger tools, rotary tables, servo presses |
| Drive on a PCB or embedded module | Drive electronics integrated into the end-effector or joint electronics | Compact grippers, wrist modules |
| Integrated motor-drive (smart servo) | Motor, encoder, drive, and fieldbus interface in one housing | Gripper fingers, tool-changer actuators, small joints |
| Frameless motor kit | Stator and rotor delivered separately and built into the structure | Hollow-shaft joints, rotary heads |
| Hobby/RC servo | Small DC motor, gears, potentiometer, PWM command | Low-cost light-duty mechanisms [Inference: limited accuracy, force control, and life] |

### Servo Motor Types and Construction

| Type | Commutation | Strengths | Limitations |
| --- | --- | --- | --- |
| Brushed DC (iron-core or coreless) | Mechanical brushes | Simple drive, low cost, smooth at low speed | Brush wear, sparking, limited life and speed, EMI |
| BLDC with Hall sensors (trapezoidal) | Six-step from Hall signals | Simple, robust drive | Torque ripple, coarse position information |
| PMSM with sinusoidal field-oriented control | Encoder-based, sinusoidal currents | Smooth torque, high efficiency, precision | Needs good feedback and a capable drive |
| Frameless / kit motor | As PMSM | High torque density, hollow bore, integrates into joint | Customer must provide bearings, housing, and thermal path |
| Coreless / slotless brushless | As PMSM | Very low cogging, low inertia, fast response | Lower torque density, limited thermal capacity |
| Closed-loop stepper (hybrid servo) | Encoder-based field-oriented or step-based | Good torque at low speed, low cost | Torque falls at speed, noisier, higher heat at rest in some modes |
| Linear servo motor | As PMSM, linear | Direct drive, no backlash | See linear motor actuators |

Construction elements that matter for tooling:

- **Magnets**: NdFeB gives high torque density but has temperature limits that depend on grade. SmCo tolerates higher temperature at higher cost.
- **Magnet placement**: surface-mounted magnets (SPM) have nearly equal $d$ and $q$ inductances. Interior magnets (IPM) add reluctance torque and allow field weakening for higher speed.
- **Pole pairs $p$**: more pole pairs give higher torque per amp at a given size, with higher electrical frequency at a given speed.
- **Winding and slot/pole combination**: affects cogging, back-EMF waveform, and torque ripple.
- **Hollow shaft**: lets cables, air, or vacuum lines pass through the axis.
- **Holding brake**: usually a spring-applied, power-off brake, which keeps a load in place when power is lost.

### Motor Fundamentals

#### Torque and Back-EMF Constants

For a PMSM with permanent-magnet flux linkage $\lambda_{pm}$ per phase and $p$ pole pairs, using amplitude-invariant (peak-current) conventions:

$$K_t = \frac{3}{2}\,p\,\lambda_{pm}\quad[\mathrm{N\cdot m/A_{pk}}], \qquad k_{e,ph} = p\,\lambda_{pm}\quad[\mathrm{V\cdot s/rad}]$$

Datasheets may quote $K_t$ per RMS ampere, and back-EMF as a line-to-line RMS value in V per 1000 rpm. These differ from the above by factors of $\sqrt{2}$ and $\sqrt{3}$, so always check the convention before using a value.

#### Rotating-Frame (dq) Model

With electrical speed $\omega_e = p\,\omega_m$, the stator equations in the rotor reference frame are:

$$v_d = R\,i_d + L_d\frac{di_d}{dt} - \omega_e L_q i_q$$



$$v_q = R\,i_q + L_q\frac{di_q}{dt} + \omega_e\left(L_d i_d + \lambda_{pm}\right)$$



$$T = \frac{3}{2}\,p\left[\lambda_{pm}\,i_q + (L_d - L_q)\,i_d i_q\right]$$



$$J\frac{d\omega_m}{dt} = T - T_L - B\,\omega_m$$

For a surface-mounted motor ($L_d \approx L_q$), the controller sets $i_d = 0$ and torque is $K_t i_q$. For an interior-magnet motor, a negative $i_d$ adds reluctance torque and enables **field weakening** above base speed.

#### Power, Thermal Limits, and Motor Constant

Copper loss for a wye-connected motor with line-to-line resistance $R_{LL}$ and peak phase current $I_{pk}$ is

$$P_{cu} = \frac{3}{4}\,R_{LL}\,I_{pk}^2$$

Winding resistance rises with temperature:

$$R(T) = R_{25}\left[1 + \alpha_{Cu}(T - 25)\right], \qquad \alpha_{Cu} \approx 0.00393\ \mathrm{K^{-1}}$$

The steady-state temperature rise is $\Delta T = P_{cu}\,R_{th}$, where $R_{th}$ is the winding-to-ambient thermal resistance. Because $R$ depends on $\Delta T$, the two must be solved together (the example below does this). The **motor constant**

$$K_m = \frac{K_t}{\sqrt{\frac{3}{4}R_{LL}}}\quad[\mathrm{N\cdot m/\sqrt{W}}]$$

compares motors independent of winding choice. NdFeB remanence falls with temperature (on the order of −0.1 %/K), so a hot motor produces somewhat less torque per amp [Inference: exact figure depends on magnet grade and design].

#### Speed and Torque Limits

- **Continuous torque**: set by winding temperature rise at stated ambient and heat-sinking conditions.
- **Peak torque**: set by peak current, magnet demagnetization limits, and the drive's current rating, allowed only for short durations.
- **Maximum speed**: limited by the voltage available. With $i_d = 0$ and negligible resistive drop, the no-load limit is approximately

$$\omega_{max} \approx \frac{V_{bus}/\sqrt{3}}{k_{e,ph}}$$

[Inference: this ignores inductive drop, dead time, and PWM margin; real limits are lower]. The maximum phase-voltage amplitude from space-vector modulation in its linear range is $V_{bus}/\sqrt{3}$.

- **Acceleration capability**, ignoring friction: $\alpha_{max} = \dfrac{K_t I_{pk}}{J_M + J_{L,refl}}$.

#### Torque Quality

- **Cogging torque** arises from slot–magnet interaction and shows up at low speed. It is low in skewed, slotless, and coreless designs.
- **Torque ripple** comes from back-EMF harmonics, current-loop errors, encoder interpolation errors, and commutation offset errors.
- **Commutation offset error** reduces torque and wastes current. A 10° electrical error reduces torque to about 98.5 % (cosine of 10°) and puts current into the $d$ axis, as the later example shows.

### Feedback Devices

| Device | Output | Typical role | Notes |
| --- | --- | --- | --- |
| Incremental optical encoder (A/B/Z) | Digital quadrature pulses | Position and velocity | Needs an index or phase-finding routine at power-up |
| Sin/cos encoder (1 Vpp) | Analog sine and cosine | High-resolution position through interpolation | Resolution depends on interpolation and noise |
| Absolute serial encoder (e.g., BiSS-C, EnDat 2.2, Hiperface DSL, and manufacturer-specific protocols) | Digital serial data | Absolute position, often with temperature and diagnostics | Cable and protocol must match the drive |
| Multi-turn absolute encoder | Serial data with turn counter | Absolute position across several revolutions | Uses a battery, gear, or energy-harvesting turn counter |
| Resolver | Analog sine/cosine envelope | Robust position sensing in harsh environments | Needs a resolver-to-digital converter in the drive |
| Magnetic encoder (Hall-based IC) | SPI, PWM, or analog | Compact, low-cost joints | Accuracy affected by magnet alignment and stray fields |
| Hall sensors | Three digital signals | Coarse commutation, six states per electrical revolution | Not suited to precise positioning alone |
| Output-side encoder | As above, on the load side | Dual-loop control, joint angle measurement | Corrects for backlash and compliance of the drive train |
| Winding temperature sensor (PTC, NTC, KTY) | Resistance | Thermal protection and derating | Directly measures the limiting variable |

**Quantization.** For an encoder with $CPR$ counts per revolution (after quadrature decoding), the position resolution is $\Delta\theta = 2\pi/CPR$. A velocity estimate from a backward difference sampled at period $T_s$ has resolution

$$\Delta\omega = \frac{2\pi}{CPR\cdot T_s}$$

For example, a 4096-count encoder sampled at 1 kHz gives about 1.53 rad/s (about 14.6 rpm) of velocity quantization, so velocity loops often use higher-resolution sampling, filtering, or observers.

**Commutation initialization** (finding the rotor's electrical angle at start-up):

- Absolute encoder with a stored electrical offset (measured once at commissioning).
- Hall sensors for coarse alignment, refined by the encoder.
- Phase finding by injecting a current vector and letting the rotor settle, or by a small controlled search motion, which requires the axis to be free to move.
- Saliency-based methods that need no motion [Inference: availability and reliability depend on the drive and motor].

### Servo Drive Hardware

#### Power Stage and Protection

A drive converts a DC bus into three-phase PWM voltages:

- **Front end**: for AC-mains drives, a rectifier and pre-charge circuit. For low-voltage drives (commonly 12 to 60 V DC), a DC supply feeds the bus directly.
- **DC-link capacitors**: store energy, absorb ripple current, and absorb regenerated energy.
- **Inverter**: six power switches (MOSFETs at low voltage, IGBTs or SiC/GaN devices at higher voltage), gate drivers, and dead-time control.
- **Current sensing**: shunt resistors or inline sensors, sampled synchronously with the PWM.
- **Protection**: overcurrent, short circuit, over- and under-voltage, over-temperature, encoder fault, following-error, and I²t motor protection.
- **Brake chopper and resistor**: dissipate regenerated energy when the bus voltage rises above a threshold.
- **PWM frequency**: commonly in the 8 to 20 kHz range, higher (tens of kHz) for low-inductance motors to limit current ripple [Inference: depends on drive and motor].

#### Bus Voltage Choice

| Bus | Advantages | Considerations |
| --- | --- | --- |
| 24 V DC | Common in tooling and mobile systems, easy to source and isolate | Limited speed and power, high currents for a given power |
| 48 V DC | Lower current for the same power, more speed headroom | Still low-voltage, check applicable regulations for the installation |
| 200–480 V AC (rectified) | Higher power, long cables | Needs isolation, creepage and clearance, and more safety care |

#### Regeneration

When the load back-drives the motor during deceleration, energy flows back into the bus. If the supply cannot absorb it, the bus voltage rises. The voltage after absorbing energy $E$ into capacitance $C$ from initial voltage $V_0$ is

$$V_{peak} = \sqrt{V_0^2 + \frac{2E}{C}}$$

and the capacitance needed to limit the rise to $V_{max}$ is

$$C_{req} = \frac{2E}{V_{max}^2 - V_0^2}$$

Options when the bus rises too much include more capacitance, a brake chopper with resistor, a regenerative or bidirectional supply, or sharing a DC bus between axes so one drive's regeneration feeds another.

#### Safety Functions

**Safe torque off (STO)** removes the drive's ability to produce torque, typically through dual-channel hardware that blocks the gate-driver signals. Related functions include safe stop 1 and 2 (SS1, SS2), safely limited speed (SLS), and safe brake control (SBC). Relevant standards include IEC 61800-5-2 for drive safety functions and ISO 13849-1 for safety-related control system performance levels. For collaborative operation, ISO 10218 and ISO/TS 15066 apply at the system level. STO alone does not hold a load: a vertical axis or a gripper holding a part needs a brake, a self-locking mechanism, or a counterbalance.

### Control Architecture

#### Cascaded Loops

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 320" width="920" height="320" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="920" height="320" fill="#ffffff" />
<text x="460" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Cascaded Servo Control and Power Stage (svg_diagram)</text>
<line x1="60" y1="62" x2="60" y2="108" stroke="#222222" stroke-width="1.5" marker-end="url(#srv-arrow)" />
<text x="70" y="64" font-size="12" fill="#111111">θ* (plus ω*, i* feedforward)</text>
<rect x="10" y="110" width="100" height="60" fill="#f2c14e" stroke="#333333" />
<text x="60" y="136" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Position loop</text>
<text x="60" y="154" text-anchor="middle" font-size="12" fill="#111111">(P + FF)</text>
<rect x="150" y="110" width="100" height="60" fill="#f2c14e" stroke="#333333" />
<text x="200" y="136" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Velocity loop</text>
<text x="200" y="154" text-anchor="middle" font-size="12" fill="#111111">(PI + filters)</text>
<rect x="290" y="110" width="120" height="60" fill="#f2c14e" stroke="#333333" />
<text x="350" y="136" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Current loops</text>
<text x="350" y="154" text-anchor="middle" font-size="12" fill="#111111">id, iq (PI)</text>
<rect x="450" y="110" width="120" height="60" fill="#6aa84f" stroke="#333333" />
<text x="510" y="136" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Inv. Park +</text>
<text x="510" y="154" text-anchor="middle" font-size="12" fill="#111111">SVPWM</text>
<rect x="610" y="110" width="90" height="60" fill="#6aa84f" stroke="#333333" />
<text x="655" y="136" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">3-phase</text>
<text x="655" y="154" text-anchor="middle" font-size="12" fill="#111111">inverter</text>
<rect x="740" y="110" width="70" height="60" fill="#e07a5f" stroke="#333333" />
<text x="775" y="136" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Motor</text>
<text x="775" y="154" text-anchor="middle" font-size="12" fill="#111111">(PMSM)</text>
<rect x="830" y="110" width="80" height="60" fill="#8e9aa6" stroke="#333333" />
<text x="870" y="136" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Gear and</text>
<text x="870" y="154" text-anchor="middle" font-size="12" fill="#111111">tool</text>
<line x1="110" y1="140" x2="150" y2="140" stroke="#222222" stroke-width="1.5" marker-end="url(#srv-arrow)" />
<text x="130" y="132" text-anchor="middle" font-size="10" fill="#111111">ω*</text>
<line x1="250" y1="140" x2="290" y2="140" stroke="#222222" stroke-width="1.5" marker-end="url(#srv-arrow)" />
<text x="270" y="132" text-anchor="middle" font-size="10" fill="#111111">iq*</text>
<line x1="410" y1="140" x2="450" y2="140" stroke="#222222" stroke-width="1.5" marker-end="url(#srv-arrow)" />
<text x="430" y="132" text-anchor="middle" font-size="10" fill="#111111">vdq</text>
<line x1="570" y1="140" x2="610" y2="140" stroke="#222222" stroke-width="1.5" marker-end="url(#srv-arrow)" />
<text x="590" y="132" text-anchor="middle" font-size="10" fill="#111111">duty</text>
<line x1="700" y1="140" x2="740" y2="140" stroke="#222222" stroke-width="1.5" marker-end="url(#srv-arrow)" />
<text x="720" y="132" text-anchor="middle" font-size="10" fill="#111111">vabc</text>
<line x1="810" y1="140" x2="830" y2="140" stroke="#222222" stroke-width="1.5" marker-end="url(#srv-arrow)" />
<line x1="775" y1="170" x2="775" y2="236" stroke="#222222" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#srv-arrow)" />
<text x="781" y="206" font-size="10" fill="#111111">shaft</text>
<rect x="740" y="236" width="170" height="36" fill="#c3ccd5" stroke="#333333" />
<text x="825" y="259" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Encoder / resolver</text>
<line x1="740" y1="254" x2="60" y2="254" stroke="#222222" stroke-width="1.5" />
<line x1="60" y1="254" x2="60" y2="172" stroke="#222222" stroke-width="1.5" marker-end="url(#srv-arrow)" />
<line x1="200" y1="254" x2="200" y2="172" stroke="#222222" stroke-width="1.5" marker-end="url(#srv-arrow)" />
<line x1="350" y1="254" x2="350" y2="172" stroke="#222222" stroke-width="1.5" marker-end="url(#srv-arrow)" />
<text x="66" y="222" font-size="11" fill="#111111">θ</text>
<text x="206" y="222" font-size="11" fill="#111111">ω (estimated)</text>
<text x="356" y="222" font-size="11" fill="#111111">θe and sensed iabc</text>
<text x="460" y="302" text-anchor="middle" font-size="11" fill="#555555">Schematic simplified: phase currents are sensed inside the drive; filters, limits, and observers omitted.</text>
</svg>

Each loop assumes the one inside it responds much faster, so bandwidths are ordered: current loop (typically hundreds of Hz to a few kHz), then velocity loop, then position loop. A common rule of thumb is a factor of 3 to 10 between adjacent loops [Inference: depends on delays, resonances, and sensor quality].

#### Field-Oriented Control

**Field-oriented control (FOC)** transforms measured phase currents into a frame rotating with the rotor, so that the torque-producing current $i_q$ and flux-producing current $i_d$ become DC quantities that PI controllers can regulate.

- **Clarke transform** (amplitude-invariant): $i_\alpha = \dfrac{2i_a - i_b - i_c}{3}$, $\quad i_\beta = \dfrac{i_b - i_c}{\sqrt{3}}$
- **Park transform**: $i_d = i_\alpha\cos\theta_e + i_\beta\sin\theta_e$, $\quad i_q = -i_\alpha\sin\theta_e + i_\beta\cos\theta_e$
- The inverse Park and Clarke transforms convert the controller's $v_d$, $v_q$ outputs into three-phase voltage commands, which **space-vector PWM (SVPWM)** turns into switch duty cycles.

The current-loop controller outputs $u_d$ and $u_q$ from the PI controllers. **Cross-coupling decoupling** feedforward adds the motion-induced terms:

$$v_d^* = u_d - \omega_e L_q i_q, \qquad v_q^* = u_q + \omega_e\left(L_d i_d + \lambda_{pm}\right)$$

**Current-loop tuning.** For a target current-loop bandwidth $\alpha_c$ (in rad/s) and a plant $1/(Ls + R)$, choose

$$K_p = \alpha_c L, \qquad K_i = \alpha_c R$$

so that the PI zero cancels the plant pole and the ideal closed loop is first-order with time constant $1/\alpha_c$. In practice, PWM and computation delay, voltage saturation, and parameter errors limit the usable bandwidth, which is typically set to a fraction of the sampling frequency [Inference: often one tenth or less].

#### Velocity and Position Loops

For total inertia $J_{tot}$ reflected to the motor shaft, a velocity-loop bandwidth $\omega_v$ (rad/s) suggests gains, in units of amps of torque-producing current per rad/s:

$$K_{p,v} = \frac{J_{tot}\,\omega_v}{K_t}, \qquad K_{i,v} = K_{p,v}\,\frac{\omega_v}{4}$$

where the integral zero sits at one quarter of the bandwidth [Inference: a rule of thumb that trades phase margin against disturbance rejection]. A proportional position loop with gain $K_{p,p} \approx \omega_v/5$ (1/s) is a common starting point [Inference]. Drives often scale gains in their own units, so convert accordingly.

**Feedforward** removes most of the command effort from the feedback loops:

$$i_{q,ff} = \frac{J_{tot}\,\alpha_{ref} + B\,\omega_{ref} + T_{fric}\,\mathrm{sgn}(\omega_{ref}) + T_{grav}}{K_t}$$

Velocity and acceleration feedforward greatly improve tracking, and gravity feedforward matters on vertical and tilted axes.

**Filters and robustness.**

- A **notch filter** suppresses a structural or drive-train resonance at $\omega_n$:

$$H(s) = \frac{s^2 + 2\zeta_z\omega_n s + \omega_n^2}{s^2 + 2\zeta_p\omega_n s + \omega_n^2}, \qquad \zeta_z < \zeta_p$$

- Low-pass filtering on velocity feedback reduces quantization noise at the cost of phase lag.
- **Anti-windup** (clamping or back-calculation) prevents integrator buildup when current or voltage saturates.
- **Observers** (velocity, disturbance, load-torque) can improve robustness when sensor resolution is limited.

#### Control Modes

| Mode | Controlled variable | Typical end-effector use |
| --- | --- | --- |
| Torque (current) mode | $i_q$, hence torque or force | Gripping force, constant-force contact, screw-driving torque |
| Velocity mode | Shaft speed | Spindles, conveyors, rotary tools |
| Position mode | Shaft angle | Jaw position, wrist angle, indexing |
| Position with torque limit | Angle, with a current clamp | Gripping with force limit, hard-stop homing |
| Impedance / admittance | Virtual spring-damper | Compliant contact, hand guiding |
| Cascaded dual-loop | Motor and load encoders | Drive trains with compliance or backlash |

### Drive Communication and Profiles

Servo drives receive commands over fieldbuses or point-to-point links (EtherCAT, CANopen, PROFINET, EtherNet/IP, Modbus, RS-485, analog ±10 V, step/direction, PWM). Many industrial drives implement the **CiA 402** drive profile (also standardized as IEC 61800-7-201), which defines a state machine, modes of operation, and a common object dictionary.

| Common object | Purpose |
| --- | --- |
| 0x6040 / 0x6041 | Controlword / statusword |
| 0x6060 / 0x6061 | Modes of operation / modes of operation display |
| 0x607A | Target position |
| 0x60FF | Target velocity |
| 0x6071 | Target torque |
| 0x6064 / 0x606C / 0x6077 | Actual position / velocity / torque |
| 0x6072 | Maximum torque |
| 0x6065 | Following-error window |

Common modes of operation values are 1 (profile position), 3 (profile velocity), 4 (profile torque), 6 (homing), 8 (cyclic synchronous position, CSP), 9 (cyclic synchronous velocity, CSV), and 10 (cyclic synchronous torque, CST). Which objects and modes a drive supports varies by manufacturer.

```mermaid
stateDiagram-v2
    [*] --> NotReady
    NotReady --> SwitchOnDisabled: automatic
    SwitchOnDisabled --> ReadyToSwitchOn: Shutdown
    ReadyToSwitchOn --> SwitchedOn: Switch on
    SwitchedOn --> OperationEnabled: Enable operation
    OperationEnabled --> SwitchedOn: Disable operation
    OperationEnabled --> QuickStopActive: Quick stop
    QuickStopActive --> SwitchOnDisabled: Disable voltage
    OperationEnabled --> FaultReaction: Fault detected
    FaultReaction --> Fault: Reaction complete
    Fault --> SwitchOnDisabled: Fault reset
```

### Sizing and Selection

1. **Define the motion profile**: distance, move time, acceleration, dwell, orientation, and process loads (friction, process torque, gravity).
2. **Choose a transmission**: ratio $N$ and efficiency $\eta$. Reflect the load inertia to the motor as $J_L/N^2$, and aim for a reflected-to-rotor inertia ratio appropriate to the control quality required.
3. **Compute motor torque in each phase**, including rotor inertia and the direction of power flow:
   - Motoring: $T_m = \dfrac{T_{out}}{N\eta} + J_M\,\alpha_m$
   - Regenerating ($T_{out}\,\omega_{out} < 0$): $T_m = \dfrac{T_{out}\,\eta}{N} + J_M\,\alpha_m$
4. **Compute RMS and peak motor torque** over the whole duty cycle:

$$T_{rms} = \sqrt{\frac{1}{T_c}\int_0^{T_c} T_m^2\,dt}$$

5. **Check the motor** against its continuous torque (above $T_{rms}$ at actual ambient), peak torque, and maximum speed.
6. **Check thermal limits**: solve winding temperature with temperature-dependent resistance and compare with the insulation class and the thermal-protection setting.
7. **Check the voltage budget** at the worst point of the profile: $\sqrt{v_d^2 + v_q^2} \le V_{bus}/\sqrt{3}$ with margin.
8. **Check the drive**: continuous and peak current ratings (including allowed peak duration), bus voltage, feedback interface, fieldbus, safety features.
9. **Check regeneration**: energy per deceleration, bus capacitance, brake chopper or supply sinking capability.
10. **Check mechanics**: bearing loads, holding behavior on power loss, brake size, cable routing, and environment.

**Example**

A servo axis rotates a tool head through a 10:1 reducer (efficiency 0.9). The load inertia is $0.002\ \mathrm{kg\cdot m^2}$, the move is 180° in 0.25 s with 0.05 s acceleration and deceleration, followed by a 0.35 s dwell. The candidate motor and drive parameters are illustrative values, not vendor data, and the current values are peak amplitudes.

```python
import math

ALPHA_CU = 0.00393   # 1/K copper temperature coefficient

# ---- Axis: servo motor -> reducer -> tool (rotary) ----
N, eta   = 10.0, 0.90
J_L, J_M = 0.002, 2.5e-5          # kg m^2 (load at output, rotor)
d, T_move, t_a, t_dwell = math.pi, 0.25, 0.05, 0.35   # rad, s, s, s
T_f, T_proc, T_hold = 0.1, 0.3, 0.2                   # N m at output

# ---- Candidate motor + 24 V drive (illustrative values) ----
Kt, R_LL, L_ph, p_pairs = 0.045, 0.8, 0.6e-3, 5   # N m/A_pk, ohm, H, pole pairs
Rth, V_bus, C_bus = 6.0, 24.0, 1000e-6            # K/W, V, F

# Trapezoidal profile with equal accel/decel times
w_o = d / (T_move - t_a)          # output cruise speed, rad/s
a_o = w_o / t_a                   # output acceleration, rad/s^2
w_m, a_m = N * w_o, N * a_o       # motor-side speed and acceleration

def motor_torque(T_out, w_out, a_motor):
    """Motor torque including rotor inertia; efficiency applied by power-flow direction."""
    T_load = T_out / (N * eta) if T_out * w_out >= 0 else T_out * eta / N
    return T_load + J_M * a_motor

# name, output torque (N m), mean output speed (rad/s), motor accel, duration (s)
phases = [("accel",  J_L * a_o + T_f,  w_o / 2,  a_m, t_a),
          ("cruise", T_f + T_proc,     w_o,      0.0, T_move - 2 * t_a),
          ("decel", -J_L * a_o + T_f,  w_o / 2, -a_m, t_a),
          ("dwell",  T_hold,           0.0,      0.0, t_dwell)]

T_cycle = sum(ph[4] for ph in phases)
Tm = {ph[0]: motor_torque(ph[1], ph[2], ph[3]) for ph in phases}
T_rms = math.sqrt(sum(Tm[ph[0]]**2 * ph[4] for ph in phases) / T_cycle)
T_pk = max(abs(v) for v in Tm.values())

print(f"w_out={w_o:.2f} rad/s ({w_o*60/(2*math.pi):.0f} rpm), a_out={a_o:.1f} rad/s^2, "
      f"motor speed {w_m*60/(2*math.pi):.0f} rpm, cycle {T_cycle:.2f} s")
for name, T in Tm.items():
    print(f"  {name:7s} motor torque {T:+.4f} N m")
print(f"Motor T_rms={T_rms:.4f} N m, T_peak={T_pk:.4f} N m")

# Currents and self-consistent winding temperature (P = 3/4 R_LL I_pk^2)
I_rms_eq, I_pk = T_rms / Kt, T_pk / Kt
A = Rth * 0.75 * R_LL * I_rms_eq**2
dT = A / (1 - A * ALPHA_CU)
R_hot = R_LL * (1 + ALPHA_CU * dT)
P_cu = 0.75 * R_hot * I_rms_eq**2
print(f"I_rms-equivalent={I_rms_eq:.2f} A_pk, I_peak={I_pk:.2f} A_pk, "
      f"dT={dT:.1f} K, P_cu={P_cu:.2f} W")

# Voltage check at end of accel (full speed, accel torque), id = 0
lam = Kt / (1.5 * p_pairs)                  # PM flux linkage, Wb
we = p_pairs * w_m                          # electrical speed, rad/s
I_acc = Tm["accel"] / Kt
vq = (R_hot / 2) * I_acc + we * lam
vd = -we * L_ph * I_acc
V_need, V_lim = math.hypot(vd, vq), V_bus / math.sqrt(3)
print(f"Phase voltage needed={V_need:.2f} V_pk vs limit {V_lim:.2f} V_pk "
      f"(margin x{V_lim / V_need:.2f})")

# Regenerated energy during decel and bus-voltage rise (upper bound)
E_mech = abs(Tm["decel"]) * (w_m / 2) * t_a
E_net = E_mech - 0.75 * R_hot * (Tm["decel"] / Kt)**2 * t_a
V_peak = math.sqrt(V_bus**2 + 2 * E_net / C_bus)
C_req = 2 * E_net / ((V_bus + 3.0)**2 - V_bus**2)
print(f"Regen energy mech={E_mech:.3f} J, net of copper={E_net:.3f} J")
print(f"Bus rise with {C_bus*1e3:.1f} mF: {V_bus:.1f} -> {V_peak:.1f} V; "
      f"C for +3 V rise = {C_req*1e3:.1f} mF")

# Servo gripper: jaw force from motor current via a lead screw (N = 1)
lead, eta_s, i_grip = 0.005, 0.85, 3.0
F = 2 * math.pi * eta_s * Kt * i_grip / lead
print(f"Gripper force at {i_grip} A_pk, lead {lead*1e3:.0f} mm, eta {eta_s}: {F:.0f} N")
```

**Output**



```
w_out=15.71 rad/s (150 rpm), a_out=314.2 rad/s^2, motor speed 1500 rpm, cycle 0.60 s
  accel   motor torque +0.1595 N m
  cruise  motor torque +0.0444 N m
  decel   motor torque -0.1261 N m
  dwell   motor torque +0.0222 N m
Motor T_rms=0.0650 N m, T_peak=0.1595 N m
I_rms-equivalent=1.44 A_pk, I_peak=3.54 A_pk, dT=7.7 K, P_cu=1.29 W
Phase voltage needed=6.39 V_pk vs limit 13.86 V_pk (margin x2.17)
Regen energy mech=0.495 J, net of copper=0.252 J
Bus rise with 1.0 mF: 24.0 -> 32.9 V; C for +3 V rise = 3.3 mF
Gripper force at 3.0 A_pk, lead 5 mm, eta 0.9: 144 N
```

Interpretation:

- The candidate motor needs about 0.065 N·m continuous and 0.16 N·m peak. The peak current is about 3.5 A, so the drive must support that for the 0.05 s acceleration phase, and the winding temperature rise is modest (about 8 K).
- The 24 V bus gives about 2.2 times voltage margin at the end of acceleration, so the motor does not run out of voltage.
- The deceleration returns about 0.25 J net of copper loss. If nothing else on the bus absorbs it, a 1 mF bus would rise from 24 V to about 33 V (an upper bound, since converter and capacitor losses are ignored). That likely exceeds the overvoltage limit of a 24 V drive, so the design needs about 3.3 mF or more, a brake chopper, or a supply that can accept regeneration.
- The last line shows how a servo gripper converts current into jaw force. In the printed line the efficiency appears as 0.9 because of rounding to one decimal in the format string, and the actual value used is 0.85. Results depend on the real motor constants, friction, and drive behavior.

### End-Effector Application Patterns

#### Servo-Electric Grippers

A motor drives jaws through a lead screw, rack and pinion, cam, or linkage. For a lead screw with lead $l$ (m/rev), transmission ratio $N$ ahead of the screw, and screw efficiency $\eta_s$, the axial force is

$$F = \frac{2\pi\,\eta_s\,N\,K_t\,i_q}{l}$$

Design considerations:

- **Force control**: command $i_q$ directly (torque mode), or use position mode with a current clamp so the jaws close until contact and then limit force. Current-based force is approximate because friction, temperature, and efficiency change it, so a load cell or strain sensor improves accuracy where required.
- **Holding on power loss**: use a self-locking screw (which has low efficiency), a power-off brake, or a mechanical latch. STO alone does not hold a part.
- **Homing and calibration**: close slowly against a hard stop with a low current limit, detect the stop by current threshold plus following-error, and set the reference position.
- **Grip detection**: a part is detected by position stall at a plausible width, a current rise, or both. Failed grips are detected by an unexpected position (fully closed) or loss of force.
- **Holding heat**: holding a force through current produces continuous heat, so use a lower holding current, a mechanical lock, or a brake.

#### Rotary Tool Heads and Wrist Axes

A servo drives a tool or a wrist joint through a reducer. Priorities are inertia matching, torsional stiffness, backlash, and thermal limits. Hollow-shaft frameless motors allow cables, air, or vacuum to pass through the axis, and a dual-encoder setup removes the effect of transmission compliance from position feedback.

#### Screw-Driving and Torque-Angle Monitoring

The tool measures torque (from current or a transducer) against angle (from the encoder), and checks that the **torque–angle signature** stays inside a window, detecting cross-threading, missing parts, and stripped threads. Current-based torque is useful for low-cost monitoring, while an inline torque transducer is typically used where traceability or accuracy is required.

#### Force-Controlled Contact Tools

For polishing, deburring, and insertion, the servo regulates current or uses impedance control to maintain contact force while another axis supplies coarse motion. Low-friction, back-drivable drive trains work best, since friction in a high-ratio reducer hides small contact forces from current-based estimation.

#### Smart and Miniature Servos

Compact integrated servos combine a motor, gear train, encoder, drive, and a serial bus (RS-485, CAN, or similar). They offer position, velocity, and current (torque) modes and report temperature, voltage, and load. They suit fingers, small grippers, and light wrist joints, but their gear trains limit stiffness and torque accuracy [Inference: depends on the product].

### Commissioning and Tuning

```mermaid
flowchart TD
    A["Verify wiring, supply, STO, and brake function"] --> B["Enter motor and encoder parameters"]
    B --> C["Set current, temperature, and following-error limits"]
    C --> D["Commutation: phase finding or stored offset"]
    D --> E["Tune the current loop"]
    E --> F["Identify inertia and friction"]
    F --> G["Tune the velocity loop"]
    G --> H["Tune the position loop"]
    H --> I["Add feedforward and notch filters"]
    I --> J["Validate: tracking, stall, thermal, E-stop, power loss"]
```

**Example**

The script below demonstrates the Clarke and Park transforms, the effect of a commutation-angle error, the current-loop PI design for a first-order phase model (an example phase of $R = 1.0\ \Omega$, $L = 0.6\ \mathrm{mH}$), and the velocity and position gains for the axis sized above.

```python
import math

# ---------- Clarke/Park (amplitude-invariant) ----------
def clarke(ia, ib, ic):
    return (2 * ia - ib - ic) / 3, (ib - ic) / math.sqrt(3)

def park(al, be, th):
    return al * math.cos(th) + be * math.sin(th), -al * math.sin(th) + be * math.cos(th)

def inv_park_clarke(d, q, th):
    al = d * math.cos(th) - q * math.sin(th)
    be = d * math.sin(th) + q * math.cos(th)
    return al, -al / 2 + math.sqrt(3) / 2 * be, -al / 2 - math.sqrt(3) / 2 * be

th = 1.0
ia, ib, ic = inv_park_clarke(0.0, 3.0, th)
d, q = park(*clarke(ia, ib, ic), th)
print(f"abc = ({ia:.3f}, {ib:.3f}, {ic:.3f}) A, sum={ia+ib+ic:.1e}")
print(f"dq (correct angle)  : id={d:.3f}, iq={q:.3f} A")
err = math.radians(10)
d2, q2 = park(*clarke(ia, ib, ic), th + err)
print(f"dq (10 deg offset)  : id={d2:.3f}, iq={q2:.3f} A, "
      f"torque factor cos(10)={math.cos(err):.3f}")

# ---------- Current-loop PI tuning and step response ----------
R, L = 1.0, 0.6e-3            # phase resistance (ohm), inductance (H)
fs, f_bw = 20e3, 1000.0       # PWM/sample rate, target current bandwidth (Hz)
V_lim, i_ref = 24.0 / math.sqrt(3), 3.0
dt = 1 / fs
alpha = 2 * math.pi * f_bw
kp, ki = alpha * L, alpha * R   # zero cancels the plant pole R/L

a = math.exp(-R * dt / L)       # exact discretization of the RL plant
b = (1 - a) / R
i = integ = v_applied = 0.0
trace = []
for k in range(400):
    err = i_ref - i
    u = kp * err + integ
    u_sat = min(max(u, -V_lim), V_lim)
    if u == u_sat or (u - u_sat) * err < 0:   # conditional-integration anti-windup
        integ += ki * err * dt
    i = a * i + b * v_applied                  # one-sample computation delay
    v_applied = u_sat
    trace.append(i)

t10 = (next(k for k, x in enumerate(trace) if x >= 0.1 * i_ref) + 1) * dt
t90 = (next(k for k, x in enumerate(trace) if x >= 0.9 * i_ref) + 1) * dt
over = (max(trace) - i_ref) / i_ref * 100
last_out = max(k for k, x in enumerate(trace) if abs(x - i_ref) > 0.02 * i_ref)
print(f"Kp={kp:.3f} V/A, Ki={ki:.0f} V/(A s), tau={1e6/alpha:.0f} us, "
      f"ideal 10-90% rise={2.2/alpha*1e6:.0f} us")
print(f"Simulated rise (10-90%)={(t90 - t10)*1e6:.0f} us, overshoot={over:.1f} %, "
      f"2% settling={(last_out + 2)*dt*1e6:.0f} us")

# ---------- Velocity and position loop gains from bandwidths ----------
Kt, N, J_L, J_M = 0.045, 10.0, 0.002, 2.5e-5
J_tot = J_M + J_L / N**2
w_v = 2 * math.pi * 100.0           # velocity-loop bandwidth, rad/s
kp_v = J_tot * w_v / Kt             # A per (rad/s)
ki_v = kp_v * w_v / 4               # PI zero at a quarter of the bandwidth
kp_p = w_v / 5                      # position loop at one fifth of velocity bandwidth
print(f"J_tot={J_tot*1e6:.1f}e-6 kg m^2, Kp_v={kp_v:.3f} A/(rad/s), "
      f"Ki_v={ki_v:.1f} A/rad, Kp_p={kp_p:.1f} 1/s")
```

**Output**



```
abc = (-2.524, 2.666, -0.142) A, sum=0.0e+00
dq (correct angle)  : id=0.000, iq=3.000 A
dq (10 deg offset)  : id=0.521, iq=2.954 A, torque factor cos(10)=0.985
Kp=3.770 V/A, Ki=6283 V/(A s), tau=159 us, ideal 10-90% rise=350 us
Simulated rise (10-90%)=150 us, overshoot=2.1 %, 2% settling=450 us
J_tot=45.0e-6 kg m^2, Kp_v=0.628 A/(rad/s), Ki_v=98.7 A/rad, Kp_p=125.7 1/s
```

Interpretation:

- The three phase currents sum to zero, and the forward transform recovers the commanded $i_d = 0$, $i_q = 3$ A.
- A 10° angle error leaves 98.5 % of the torque but moves about 0.52 A into the $d$ axis, so current is wasted as heat without producing torque. The sign convention of the error depends on how the offset is defined.
- The "ideal" rise time of 350 µs applies to a perfect first-order loop. The simulated loop includes a one-sample computation delay and a discrete integrator, so the response is not exactly first-order and differs in shape: the 10 to 90 % rise is shorter because the response starts late, and a small overshoot appears. Treat the first-order formula as a design target, and verify with measured step responses.
- For this axis, the total inertia at the motor is $45\times10^{-6}\ \mathrm{kg\cdot m^2}$, of which the reflected load inertia is about 80 %. The velocity and position gains depend on the drive's unit scaling and on resonances in the real system.

### Integration Considerations

#### Wiring and Electromagnetic Compatibility

- Use shielded motor cables with 360° shield termination at both ends, and keep power and feedback cables separated.
- Use twisted, shielded pairs for encoder signals, and respect cable-length limits specified for the encoder protocol.
- Fast PWM edges (high dv/dt) cause common-mode currents and reflected-wave overvoltages on long cables, so keep cables short or add output filters where required [Inference: severity depends on cable length, bus voltage, and switching devices].
- Provide a single-point ground strategy and avoid ground loops between drive, motor, and sensors.
- On rotating joints, use routing through hollow shafts, flexible cable chains rated for the flex cycles, or slip rings, remembering that slip rings can add noise to encoder lines.

#### Power Supply Sizing

Size the supply for peak current (not only average), and consider voltage sag under peak loads, inrush on start-up, and the regeneration path. Use bulk capacitance near the drive, and add transient protection where regeneration or long supply leads can cause voltage spikes.

#### Thermal and Environmental

- Monitor winding temperature, not only drive temperature, and derate for ambient temperature and enclosure conditions.
- Heat from the motor and reducer near the tool tip can cause thermal growth that affects accuracy, so use conduction paths, forced air, or liquid cooling where needed.
- For washdown, food, or medical settings, specify the ingress protection (IP) rating, materials, seals, and lubricants accordingly. For vacuum and cleanroom use, pay attention to outgassing, particle generation from bearings and brushes, and motor heating without convection.

#### Brakes and Holding

Spring-applied brakes engage when power is removed and hold the load, but they are generally intended for holding, not for repeated dynamic stopping. Size the brake for the static torque at the motor shaft (output torque divided by ratio, adjusted for efficiency), and keep brake release timing coordinated with drive enable and disable in the controller sequence.

### Failure Modes and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Drive trips on overcurrent at start | Wrong motor parameters, commutation error, short or ground fault | Verify wiring and parameters, repeat phase finding, check insulation |
| Motor runs away or oscillates at start | Wrong encoder direction or commutation offset | Verify encoder polarity and offset at low current |
| Overvoltage fault on deceleration | Regenerated energy not absorbed | Add capacitance, brake chopper, or regenerative supply; slow deceleration |
| Overheating | $T_{rms}$ too high, holding load with current, poor heat sinking | Add counterbalance or lock, larger motor, cooling, duty reduction |
| Position jitter at standstill | Encoder noise, low resolution, loop gain too high, backlash | Check shielding and grounding, filter velocity feedback, reduce gains, add output encoder |
| Audible whine or vibration | Resonance, high gain, PWM-related noise | Add notch filters, reduce bandwidth, adjust PWM frequency |
| Following-error fault | Insufficient current limit, jammed mechanism, aggressive profile | Check limits and mechanics, reduce acceleration |
| Grip force varies between cycles | Temperature change in resistance and magnets, friction variation | Use a force sensor, temperature compensation, or recalibration |
| Axis drops on power loss | No brake or self-locking mechanism | Add brake, counterbalance, or mechanical stop |
| Intermittent communication faults | EMI, wiring, termination, or timing issues | Check shielding, terminations, cable routing, bus configuration |
| Position drift after power cycle | Incremental encoder without reference, battery loss in multi-turn encoder | Re-home, replace battery, use absolute encoder |

**Conclusion**

Servo motors and drives turn electrical power into controllable position, speed, and torque by combining a permanent-magnet motor, a feedback device, and a drive that runs nested current, velocity, and position loops. For end-effectors, the most valuable property is that torque follows current, which gives practical force control for grippers, screw-driving, and contact tools. Successful designs size the motor from the RMS and peak torque of the real duty cycle, verify voltage, thermal, and regeneration limits, and match the feedback and control architecture to the accuracy and stiffness required. They also treat safety functions, holding behavior on power loss, wiring and electromagnetic compatibility, and commissioning order (limits, commutation, current loop, inertia, velocity, position, filters, validation) as part of the design from the start.

**Related Topics**

- Harmonic, planetary, and cycloidal gear reducers
- Voice coil and linear motor actuators
- Stepper motors and closed-loop stepper systems
- Lead screws, ball screws, and belt drives for gripper mechanisms
- Force/torque sensing and load cell integration
- Impedance and admittance control for contact tasks
- Dual-encoder and output-side feedback control
- Motor thermal modeling and derating
- Regenerative energy handling and DC bus design
- EtherCAT, CANopen, and CiA 402 drive integration
- Functional safety for drives and end-effectors
- Integrated smart actuators and joint modules