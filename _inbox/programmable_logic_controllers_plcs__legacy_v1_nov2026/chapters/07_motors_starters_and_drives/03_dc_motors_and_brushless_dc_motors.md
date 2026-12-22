## DC Motors and Brushless DC Motors


A DC motor converts direct-current electrical power into mechanical rotation. In a brushed DC motor, a mechanical commutator and carbon brushes reverse the armature current at the right rotor positions so that torque keeps the same direction. A brushless DC (BLDC) motor moves that switching function into electronics: permanent magnets sit on the rotor, the windings sit on the stator, and an electronic controller energizes the phases in sequence using rotor position information. Both motor families offer a direct, nearly linear relationship between voltage, speed, and torque, which is why they have long been used where precise speed and torque control matter. For PLC practitioners, these motors appear in servo and positioning axes, conveyors, fans and pumps, actuators, robotics, and small machinery. They are controlled through DC drives, PWM amplifiers, or BLDC/servo drives that the PLC commands over discrete signals, analog signals, or a fieldbus.

**Key Points**

- Brushed DC motor torque is proportional to armature current and flux, and speed is proportional to back-EMF divided by flux. This gives simple, wide-range control of both speed and torque.
- The commutator and brushes of a brushed motor wear, create sparking and electrical noise, and require periodic maintenance. BLDC motors eliminate them by using electronic commutation.
- BLDC motors need a drive (an electronic commutator) with position feedback, either Hall sensors, an encoder, or sensorless back-EMF estimation. They cannot be run directly from a DC supply.
- A BLDC motor is, electrically, a permanent-magnet synchronous machine. The "DC" in its name refers to the drive method and trapezoidal back-EMF design, while a sinusoidal-back-EMF version is often called a PMSM or AC servo motor.
- Motor constants relate electrical and mechanical quantities: the torque constant $K_t$ and the back-EMF constant $K_e$ are equal in consistent SI units.
- Protection and braking require attention: stall current is limited only by winding resistance and drive current limit, so drives must provide current limiting, thermal protection, and a plan for regenerative energy.
- Always verify ratings, wiring, and parameters against the motor and drive manufacturer's documentation.

### Fundamental Principles

#### Torque Production

A current-carrying conductor in a magnetic field experiences a force (the Lorentz force). In a DC machine, armature conductors carrying current in the field of the stator (or rotor) magnets produce torque. For a motor with flux per pole $\Phi$ and armature current $I_a$:

$$T = K_\phi\, \Phi\, I_a$$

where $K_\phi$ is a machine construction constant (conductors, poles, and winding arrangement). For a permanent-magnet motor, flux is essentially constant, so this simplifies to:

$$T = K_t\, I_a$$

where $K_t$ is the torque constant in N·m/A.

#### Back-EMF

A conductor moving through a magnetic field generates a voltage opposing the applied voltage. This back-EMF is proportional to speed (and to flux):

$$E_b = K_e\, \omega$$

where $\omega$ is angular speed in rad/s and $K_e$ is the back-EMF constant in V·s/rad. In SI units, $K_t = K_e$ (numerically, when $K_e$ is expressed in V·s/rad and $K_t$ in N·m/A). Datasheets often give $K_e$ in V per 1000 rpm, which must be converted:

$$K_e\ (\text{V·s/rad}) = \frac{K_e\ (\text{V/krpm})}{1000}\cdot\frac{60}{2\pi} = \frac{K_e\ (\text{V/krpm})}{104.72}$$

**Example**

A motor datasheet lists $K_e = 12.0\ \text{V/krpm}$.

$$K_e = \frac{12.0}{104.72} = 0.1146\ \text{V·s/rad} \qquad K_t \approx 0.1146\ \text{N·m/A}$$

#### Voltage Equation and Steady-State Speed

For a brushed permanent-magnet DC motor (and approximately for a BLDC motor viewed as an equivalent DC machine), the armature circuit obeys:

$$V = I_a R_a + L_a\frac{dI_a}{dt} + K_e\,\omega$$

In steady state ($dI_a/dt = 0$):

$$\omega = \frac{V - I_a R_a}{K_e}$$

Substituting $I_a = T/K_t$ gives the speed-torque characteristic:

$$\omega = \frac{V}{K_e} - \frac{R_a}{K_e K_t}\,T$$

This is a straight line: the no-load speed is $V/K_e$, and speed droops linearly with torque. The stall torque (at $\omega = 0$) is:

$$T_{stall} = \frac{K_t\, V}{R_a}$$

and the stall current is:

$$I_{stall} = \frac{V}{R_a}$$

**Example**

A motor has $V = 24\ \text{V}$, $R_a = 0.8\ \Omega$, $K_e = K_t = 0.05$ in SI units.

$$\omega_{no\text{-}load} = \frac{24}{0.05} = 480\ \text{rad/s} \approx 4584\ \text{rpm}$$



$$I_{stall} = \frac{24}{0.8} = 30\ \text{A} \qquad T_{stall} = 0.05 \times 30 = 1.5\ \text{N·m}$$

**Output**

| Quantity | Value |
| --- | --- |
| No-load speed | About 4584 rpm |
| Stall current | 30 A |
| Stall torque | 1.5 N·m |

The stall current is much higher than the rated current of most motors of this size. A drive must limit current, or the winding will overheat.

#### Power and Efficiency

$$P_{elec} = V\,I_a \qquad P_{mech} = T\,\omega$$

Losses include armature copper loss ($I_a^2 R_a$), brush voltage drop (brushed motors), core loss, friction, and windage:

$$\eta = \frac{P_{mech}}{P_{elec}}$$

Maximum mechanical power occurs near half the stall torque and half the no-load speed for a simple linear model, but maximum efficiency occurs at a much lower torque and higher speed. Continuous operation near maximum power is usually thermally unsuitable.

#### Dynamic Model

The motor's electrical and mechanical equations together form a second-order system:

$$L_a\frac{dI_a}{dt} = V - R_a I_a - K_e\,\omega$$



$$J\frac{d\omega}{dt} = K_t I_a - B\,\omega - T_{load}$$

where $J$ is total inertia and $B$ is viscous friction. When the electrical time constant $\tau_e = L_a/R_a$ is much smaller than the mechanical time constant, the response is approximately first order with mechanical time constant:

$$\tau_m \approx \frac{J\,R_a}{K_e K_t}$$

[Inference] The first-order approximation is common for small motors with low inductance, but it can be inaccurate when the drive current loop or inductance is significant.

### Brushed DC Motor Types

#### Construction

A brushed DC motor has a stator that supplies the field (permanent magnets or wound field coils), and a rotor (armature) with wound coils connected to a segmented commutator. Spring-loaded carbon brushes press against the commutator and carry current to the armature.

| Component | Function |
| --- | --- |
| Stator field (magnets or field coils) | Produces the main magnetic flux |
| Armature (rotor) | Carries the current-carrying conductors that produce torque |
| Commutator | Segmented copper ring that reverses armature coil current at the right moment |
| Brushes | Carbon contacts that deliver current to the rotating commutator |
| Brush holders and springs | Maintain contact pressure |
| Interpoles and compensating windings (larger machines) | Improve commutation and counter armature reaction |

#### Types by Field Excitation

| Type | Field Source | Speed-Torque Behavior | Typical Use |
| --- | --- | --- | --- |
| Permanent magnet (PMDC) | Magnets | Linear droop, constant flux | Small drives, servos, automotive, actuators |
| Separately excited | Independent field supply | Adjustable by armature voltage and field current | Industrial DC drives, rolling mills, test stands |
| Shunt-wound | Field in parallel with armature | Nearly constant speed | Fans, machine tools |
| Series-wound | Field in series with armature | Very high starting torque, speed rises sharply with light load | Traction, hoists, starters |
| Compound-wound | Series and shunt fields | Intermediate behavior | Presses, shears |

**Important Note:** A series-wound motor can reach dangerously high speeds if the load is removed, because the field weakens as current falls. Series motors should be coupled directly to a load, and not run uncoupled or driven by belts that might break.

#### Speed Control Methods for Brushed Motors

For a separately excited motor, the speed relation is:

$$\omega = \frac{V - I_a R_a}{K_\phi\,\Phi}$$

| Method | Parameter Varied | Region | Characteristic |
| --- | --- | --- | --- |
| Armature voltage control | $V$ | Below base speed | Constant-torque region; high efficiency with chopper or SCR drive |
| Field weakening | $\Phi$ | Above base speed | Constant-power region; torque falls as speed rises |
| Armature resistance | $R_a$ | Below base speed | Simple but wasteful; rarely used today |

Standard industrial practice combines armature voltage control below base speed with field weakening above it.

```mermaid
flowchart LR
    A["Zero to base speed: raise armature voltage, full field"] --> B["Base speed: rated voltage reached"]
    B --> C["Above base speed: weaken field, voltage constant"]
    C --> D["Maximum speed: limited by commutation and mechanical limits"]
```

| Region | Armature Voltage | Field | Available Torque | Power |
| --- | --- | --- | --- | --- |
| Below base speed | Rises with speed | Full | About constant | Rises with speed |
| Above base speed | Rated | Reduced | Falls roughly as $1/\omega$ | About constant |

#### Commutation, Brushes, and Maintenance

Commutation is the process of reversing current in an armature coil as it passes between brushes. Imperfect commutation causes sparking, brush wear, commutator damage, and radio-frequency noise. Contributing factors include armature reaction, high load current, brush grade, brush pressure, and contamination.

| Maintenance Item | What to Check |
| --- | --- |
| Brush length | Replace before the minimum length marked by the manufacturer |
| Commutator surface | Even, polished film; no grooves, flats, or high mica |
| Brush pressure and seating | Per manufacturer's data |
| Dust accumulation | Carbon dust can cause tracking and flashover; clean periodically |
| Bearings and cooling | Lubrication and clear airflow |

Brushes and commutators are wear items. Life depends on load, speed, environment, and brush grade, so replacement intervals must come from manufacturer data and inspection history.

### Brushless DC (BLDC) Motors

#### Construction

A BLDC motor places permanent magnets on the rotor and the three-phase windings on the stator. The absence of a commutator and brushes removes the main wear parts and allows heat to flow out through the stator housing, which is more thermally favorable than conducting heat out of a rotating armature.

| Configuration | Description | Characteristics |
| --- | --- | --- |
| Inner-rotor | Magnets on an inner rotor, windings on the outer stator | Low rotor inertia, good heat dissipation, high speed and fast response |
| Outer-rotor | Magnets on an outer rotating shell around the stator | Higher inertia, high torque at low speed, common in fans, drones, gimbals |
| Slotted stator | Windings in slots | Higher torque density, some cogging torque |
| Slotless stator | Windings in the air gap | Very low cogging, smoother motion, higher cost and lower torque density |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="100%" role="img" aria-label="Brushless DC motor structure concept (svg_diagram)">
<title>Brushless DC Motor Structure Concept (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Brushless DC Motor Structure Concept (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<circle cx="190" cy="195" r="140" />
<circle cx="190" cy="195" r="95" />
<circle cx="190" cy="195" r="25" />
<rect x="170" y="62" width="40" height="38" rx="3" />
<rect x="285" y="175" width="38" height="40" rx="3" />
<rect x="170" y="290" width="40" height="38" rx="3" />
<rect x="57" y="175" width="38" height="40" rx="3" />
<rect x="246" y="96" width="38" height="38" rx="3" />
<rect x="246" y="256" width="38" height="38" rx="3" />
<rect x="96" y="256" width="38" height="38" rx="3" />
<rect x="96" y="96" width="38" height="38" rx="3" />
<path d="M190 100 L190 170 M190 220 L190 290" stroke-dasharray="3 5" />
<rect x="120" y="165" width="140" height="60" rx="30" stroke-dasharray="6 4" />
</g>
<g fill="currentColor" stroke="none" font-family="sans-serif" font-size="12">
<text x="430" y="90" font-weight="bold">Labels</text>
<text x="430" y="120">Outer ring: stator laminations</text>
<text x="430" y="145">Rectangles in ring: stator coils (phases A, B, C)</text>
<text x="430" y="170">Middle ring: air gap and rotor magnet ring</text>
<text x="430" y="195">Dashed bar: alternating N and S magnet poles</text>
<text x="430" y="220">Center circle: shaft</text>
<text x="430" y="245">Hall sensors or encoder sit near the rotor</text>
<text x="430" y="285">Simplified, not to scale. Coil and pole counts are illustrative.</text>
</g>
</svg>

#### Electronic Commutation

A three-phase BLDC drive uses a bridge of six switches (MOSFETs or IGBTs) driving phases A, B, and C. In the common six-step (trapezoidal) scheme, at each 60 electrical degrees the controller energizes two phases and leaves the third floating, so current flows into one phase and out of another. Position information selects which pair to energize.

```mermaid
flowchart TD
    A["Read rotor position: Hall sensors, encoder, or back-EMF estimate"] --> B["Look up commutation sector (six per electrical revolution)"]
    B --> C["Close high-side switch of one phase and low-side switch of another"]
    C --> D["Third phase floats"]
    D --> E["Torque produced by interaction of stator current and rotor magnets"]
    E --> F{"Rotor reaches next 60 degree sector?"}
    F -- "No" --> E
    F -- "Yes" --> A
```

Typical six-step commutation table for one Hall-sensor sequence and rotation direction. The actual Hall pattern and switching sequence depend on the motor's wiring and sensor placement, so use the manufacturer's data:

| Sector | Hall A | Hall B | Hall C | High-Side On | Low-Side On | Phase Floating |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 1 | 0 | 1 | A | B | C |
| 2 | 1 | 0 | 0 | A | C | B |
| 3 | 1 | 1 | 0 | B | C | A |
| 4 | 0 | 1 | 0 | B | A | C |
| 5 | 0 | 1 | 1 | C | A | B |
| 6 | 0 | 0 | 1 | C | B | A |

[Inference] This table is one typical arrangement. Hall pattern assignments, phase labeling, and direction vary between motors and drives, so verify against the motor's datasheet and the drive's documentation. Wrong phase-to-Hall assignment is a common cause of poor performance.

#### Electrical Speed and Pole Pairs

Electrical frequency relates to mechanical speed by the number of pole pairs $p$:

$$f_e = \frac{p\, N}{60} \qquad \omega_e = p\,\omega_m$$

where $N$ is mechanical speed in rpm. A motor with 4 pole pairs (8 poles) at 3000 rpm has an electrical frequency of $4 \times 3000/60 = 200\ \text{Hz}$.

#### Equations of the BLDC Motor

Using the line-to-line representation (two phases conducting at a time), the equivalent DC-machine model applies with line-to-line resistance and back-EMF constant:

$$V_{DC} \approx I\,R_{LL} + K_{e,LL}\,\omega + V_{drop}$$



$$T = K_t\, I$$

where $R_{LL}$ is the line-to-line winding resistance, $K_{e,LL}$ is the line-to-line back-EMF constant, and $V_{drop}$ accounts for switch voltage drops. [Inference] The relationship $K_t = K_e$ holds in matching units for the line-to-line constants of an ideal trapezoidal motor, but real motors show deviations from winding geometry, magnet shape, and measurement method. Use the manufacturer's stated constants.

For a PWM drive with duty cycle $D$ and DC bus voltage $V_{bus}$, the average voltage applied to the conducting pair is approximately:

$$V_{avg} \approx D\,V_{bus}$$

so speed is commanded by $D$ in open loop, and torque is commanded by regulating current.

**Example**

A BLDC motor has $K_{e,LL} = 0.04\ \text{V·s/rad}$ and $R_{LL} = 0.5\ \Omega$ on a 48 V bus. Ignore switch drops.

$$\omega_{no\text{-}load} = \frac{48}{0.04} = 1200\ \text{rad/s} \approx 11{,}459\ \text{rpm}$$



$$I_{stall} = \frac{48}{0.5} = 96\ \text{A}$$

**Output**

| Quantity | Value |
| --- | --- |
| Ideal no-load speed | About 11,459 rpm |
| Stall current at full bus voltage | 96 A (current limiting required) |

A drive normally limits peak current to a safe value for the motor and switches, so the motor never reaches that stall figure.

#### Trapezoidal Versus Sinusoidal Commutation

| Feature | Trapezoidal (six-step) | Sinusoidal / Field-Oriented Control (FOC) |
| --- | --- | --- |
| Back-EMF shape | Trapezoidal | Sinusoidal (PMSM) |
| Position feedback | Hall sensors or sensorless | Encoder or resolver (or sensorless estimator) |
| Torque ripple | Higher, at commutation instants | Low |
| Drive complexity | Lower | Higher (current loops, coordinate transforms) |
| Efficiency | Good | Typically higher at low speed and smooth torque |
| Typical use | Fans, pumps, power tools | Servo axes, robotics, precision positioning |

In FOC, three-phase currents are transformed into rotating-frame components $I_d$ (flux-producing) and $I_q$ (torque-producing). For a surface-mount permanent-magnet motor, torque is:

$$T = \frac{3}{2}\,p\,\lambda_m\, I_q$$

where $\lambda_m$ is the permanent-magnet flux linkage and $p$ is the number of pole pairs. Setting $I_d = 0$ gives the maximum torque per ampere for surface-mount magnets. [Inference] Interior-magnet (IPM) motors also produce reluctance torque and use non-zero $I_d$ for best efficiency, with details dependent on the motor design.

#### Position Sensing Options

| Sensor | Resolution | Strengths | Limitations |
| --- | --- | --- | --- |
| Hall-effect sensors | 6 states per electrical revolution | Low cost, simple, robust | Coarse resolution, torque ripple, limited low-speed smoothness |
| Incremental encoder | High (hundreds to thousands of counts per revolution) | Precise speed and position | Needs commutation initialization (unless Hall tracks are also provided) |
| Absolute encoder | High, absolute position | No homing needed | Higher cost |
| Resolver | Analog, high ruggedness | Robust in heat, vibration, contamination | Needs resolver-to-digital conversion |
| Sensorless (back-EMF) | Estimated | No sensors, lower cost, robust | Does not work at zero or very low speed, needs a startup routine |

Sensorless operation detects the zero-crossing of the back-EMF on the floating phase. Because back-EMF is proportional to speed, it is too small to detect near standstill, so the motor is started open-loop (forced alignment and ramping) and then handed over to back-EMF detection. That makes sensorless control a poor choice for applications needing full torque at zero speed or precise positioning.

#### Cogging and Torque Ripple

Cogging torque arises from the attraction between rotor magnets and stator slots, and appears even with no current. Torque ripple also arises from commutation, back-EMF shape, and current regulation. Mitigation includes skewed stator slots or magnets, slotless designs, fractional-slot windings, and FOC with sinusoidal currents.

### Comparison: Brushed and Brushless DC Motors

| Criterion | Brushed DC | BLDC |
| --- | --- | --- |
| Commutation | Mechanical (commutator and brushes) | Electronic (drive and position sensing) |
| Maintenance | Brush and commutator wear | Bearings only (typically) |
| Lifetime | Limited by brush wear | Limited by bearings and insulation |
| Electrical noise and sparking | Present (EMI, ignition risk) | Low (switching noise from the drive) |
| Efficiency | Lower (brush drop, friction) | Typically higher |
| Speed range | Limited by commutation | Wide |
| Heat removal | Through rotor, harder | Through stator housing, easier |
| Torque-speed curve | Linear | Linear (trapezoidal) with controller-defined limits |
| Control | Simple: voltage varies speed | Needs drive with commutation logic |
| Cost (motor) | Often lower | Often higher (magnets, sensors) |
| Cost (system) | Drive often simpler | Drive more complex |
| Hazardous atmospheres | Sparking is a concern | Better suited (still needs certified enclosure) |
| Direct connection to DC supply | Yes | No, requires an electronic drive |

[Inference] Relative cost depends on volume, rating, and market, and for low-power applications brushed motors are often cheapest overall. For long-life, high-duty-cycle, or maintenance-sensitive applications, BLDC systems are often preferred.

### Drives and Power Electronics

#### Brushed DC Drives

| Drive Type | Description | Notes |
| --- | --- | --- |
| Phase-controlled SCR drive | Thyristor bridge converts AC to variable DC | Common in legacy industrial installations; generates harmonics and lagging power factor at low speed |
| Four-quadrant regenerative SCR drive | Dual bridge allows motoring and regeneration | Returns energy to the AC line |
| PWM chopper (H-bridge) | Switches the DC supply at high frequency | Common for small and servo motors; smooth current, fast response |

An H-bridge provides four-quadrant operation:

| Quadrant | Speed | Torque | Mode |
| --- | --- | --- | --- |
| I | Positive | Positive | Forward motoring |
| II | Positive | Negative | Forward braking (regeneration) |
| III | Negative | Negative | Reverse motoring |
| IV | Negative | Positive | Reverse braking (regeneration) |

Four-quadrant control is needed for reversing, positioning, and tight deceleration control.

#### Cascaded Control Loops

A typical DC or BLDC servo drive uses nested control loops, with the innermost loop the fastest:

```mermaid
flowchart LR
    A["Position command"] --> B["Position loop (P or PI)"]
    B --> C["Speed command"]
    C --> D["Speed loop (PI)"]
    D --> E["Current (torque) command"]
    E --> F["Current loop (PI, fastest)"]
    F --> G["PWM power stage"]
    G --> H["Motor"]
    H --> I["Encoder or Hall feedback"]
    I --> B
    I --> D
    H --> J["Current sensing"]
    J --> F
```

The current loop bandwidth is normally several times the speed loop bandwidth, which is several times the position loop bandwidth. [Inference] The common rule of thumb is a separation of roughly 3 to 10 times between adjacent loops, and the exact choice depends on the mechanical system, the feedback resolution, and the drive manufacturer's tuning guidance.

#### Regeneration and Braking

When the load drives the motor or the motor decelerates a high-inertia load, energy flows back to the drive. The energy available from decelerating inertia $J$ from speed $\omega$ is:

$$E_{kin} = \frac{1}{2}\,J\,\omega^{2}$$

**Example**

A load with $J = 0.02\ \text{kg·m}^2$ decelerates from 3000 rpm (314.2 rad/s):

$$E_{kin} = \frac{1}{2}\times 0.02\times 314.2^{2} \approx 987\ \text{J}$$

Options for handling regenerated energy:

| Method | Description |
| --- | --- |
| Bus capacitance | Absorbs a small amount of energy and raises the DC bus voltage |
| Braking resistor (dynamic brake) | Chopper switches a resistor across the DC bus to dissipate energy as heat |
| Regenerative front end | Returns energy to the AC supply |
| Bus sharing | Several drives share one DC bus, so one's regenerated energy feeds another's motoring |
| Short-circuit (dynamic) braking of the motor | Shorts the windings or armature through a resistor to brake quickly |

If a drive cannot absorb the regenerated energy, the DC bus rises and the drive trips on overvoltage. Verify the bus voltage rise and braking resistor rating against the drive's data.

### Interfacing with a PLC

#### Common Control Interfaces

| Interface | Signals | Typical Use |
| --- | --- | --- |
| Discrete I/O | Run, stop, direction, enable, fault, ready | Basic on/off and direction control |
| Analog output | 0 to 10 V or 4 to 20 mA speed or torque reference | Speed or torque command to a DC or BLDC drive |
| Analog input | Speed or current feedback signals from the drive | Monitoring |
| Pulse and direction | Step-like pulse train and direction bit | Positioning with some drives |
| Encoder feedback to PLC | A/B/Z quadrature | Axis position in the PLC or a motion module |
| Fieldbus or industrial Ethernet | Control word, status word, setpoints, diagnostics (for example CANopen, EtherCAT, PROFINET, EtherNet/IP, Modbus) | Coordinated motion and rich diagnostics |

A fieldbus-controlled drive typically follows a drive profile (for example CiA 402 for CANopen and EtherCAT drives), which defines a state machine (switch-on disabled, ready to switch on, operation enabled, fault, and so on) and standard control and status words. [Inference] Implementation details vary by drive manufacturer, so rely on the drive's documentation.

#### Scaling an Analog Speed Reference

Convert a PLC speed command in rpm to an analog output, given a 0 to 10 V reference corresponding to 0 to maximum speed:

$$V_{ref} = 10\cdot\frac{N_{cmd}}{N_{max}}$$

```iecst
(* N_CMD  : speed command (rpm)
   N_MAX  : speed at 10 V reference (rpm), configuration constant
   AO_RAW : raw analog output value, 0 to 27648 (typical scaling for some platforms) *)

IF N_MAX > 0.0 THEN
    SPD_FRAC := LIMIT(0.0, N_CMD / N_MAX, 1.0);
ELSE
    SPD_FRAC := 0.0;
END_IF;

AO_RAW := REAL_TO_INT(SPD_FRAC * 27648.0);
```

**Important Note:** The raw output range (27648 here) is specific to certain platforms and module types. Other platforms use different raw ranges, such as 0 to 32767 or 0 to 65535. Scale according to the actual module's documentation.

#### Run/Enable Logic with Fault Handling

The drive enable should be conditioned on permissives, and fail-safe wiring should be used for stop and fault signals so that a broken wire results in a stop:

```iecst
(* STOP_OK, DRV_OK : NC-wired or healthy-high signals, TRUE = healthy
   PB_START        : start pushbutton
   DRV_READY, DRV_RUNNING : drive status feedback *)

RUN_REQ := (PB_START OR RUN_REQ) AND STOP_OK AND DRV_OK AND NOT FB_FAULT;

Q_ENABLE := RUN_REQ;          (* drive enable *)
Q_RUN_CMD := RUN_REQ AND DRV_READY;

FB_TMR(IN := Q_RUN_CMD AND NOT DRV_RUNNING, PT := T#2s);   (* TON *)
FB_FAULT := FB_TMR.Q;
```

**Important Note:** The logic is illustrative. Software enable and stop commands do not replace hardwired emergency-stop circuits or the drive's own safe torque off (STO) function. For safety functions, use certified safety components and architectures.

#### Typical Signals to Monitor

| Signal | Purpose |
| --- | --- |
| Motor current | Load monitoring, overload and jam detection |
| Winding temperature (PTC, NTC, or KTY sensor) | Thermal protection and derating |
| DC bus voltage | Overvoltage and undervoltage diagnosis |
| Drive heatsink temperature | Thermal management |
| Speed and position error | Tuning and fault detection (following error) |
| Fault and warning codes | Diagnostics |

### Motor Selection and Sizing

#### Required Torque and Speed

Determine the continuous (RMS) and peak torque the application demands over its duty cycle. For a variable duty cycle with torque segments $T_i$ over times $t_i$, the RMS torque is:

$$T_{rms} = \sqrt{\frac{\sum_i T_i^{2}\, t_i}{\sum_i t_i}}$$

The motor's continuous rated torque should exceed $T_{rms}$, with margin, and its peak torque capability should exceed the maximum demanded torque. The motor heats approximately in proportion to the square of the current, and current is proportional to torque.

**Example**

A motion axis runs a cycle of 0.5 s accelerating at 4 N·m, 1.0 s constant speed at 1 N·m, 0.5 s decelerating at 3 N·m, and 3.0 s dwell at 0 N·m:

$$T_{rms} = \sqrt{\frac{4^{2}(0.5) + 1^{2}(1.0) + 3^{2}(0.5) + 0^{2}(3.0)}{0.5 + 1.0 + 0.5 + 3.0}} = \sqrt{\frac{8 + 1 + 4.5}{5.0}} = \sqrt{2.7} \approx 1.64\ \text{N·m}$$

**Output**

| Quantity | Value |
| --- | --- |
| RMS torque | About 1.64 N·m |
| Peak torque | 4 N·m |

The motor needs a continuous torque rating above about 1.64 N·m and a peak rating above 4 N·m at the required speeds, plus margin. Speed requirements are checked against both the motor's maximum speed and the drive's available bus voltage, because back-EMF rises with speed and limits the maximum achievable speed at a given supply voltage.

#### Inertia Matching

With a gearbox of ratio $i$ (motor turns per load turn), load inertia reflected to the motor shaft is:

$$J_{ref} = \frac{J_{load}}{i^{2}}$$

A low ratio of reflected load inertia to motor inertia generally gives easier tuning and better dynamic response. [Inference] Many guidelines suggest keeping the ratio within single digits for high-performance axes, but acceptable ratios depend on the drive, feedback resolution, and mechanical stiffness.

Torque required for acceleration:

$$T_{acc} = (J_{motor} + J_{ref})\,\alpha$$

where $\alpha$ is the angular acceleration in rad/s². Total motor torque includes load torque, friction, and acceleration torque.

#### Thermal and Environmental Considerations

- Continuous torque ratings assume a defined ambient temperature, mounting heat sink, and cooling condition. Above those, derate.
- Permanent magnets can be demagnetized by excessive temperature or by large peak currents. Stay within the manufacturer's peak current and temperature limits.
- Brushed motors have a maximum commutation limit and need clear cooling and clean air to avoid carbon dust problems.
- Select enclosure and sealing (IP rating) for dust, moisture, and washdown requirements.
- Hazardous locations need explicitly certified motors. Brushed motors in particular produce sparks and should be used there only if certified for the area.

### Common Applications

| Application | Typical Motor and Reason |
| --- | --- |
| Servo axes, robotics, CNC | BLDC/PMSM with encoder and FOC: smooth torque, fast response |
| Conveyors with precise speed control | BLDC or brushed DC with drive, depending on duty and maintenance preferences |
| Fans, blowers, and pumps (small and medium) | BLDC: efficiency, long life, variable speed |
| Power tools and portable equipment | Brushless for long life, brushed for low-cost designs |
| Electric vehicles, e-bikes, AGVs | BLDC hub or traction motors with regenerative braking |
| Rolling mills, test stands, cranes (legacy and heavy) | Separately excited DC with SCR drives |
| Valve actuators and small positioning | Brushed or BLDC gearmotors |
| Hard disk and precision spindles | BLDC with fine speed control |

### Commissioning

1. **Lock out and tag out** before wiring, and verify absence of voltage. A PLC output, stop button, or software interlock is not an energy-isolating device. Discharge the DC bus and wait the manufacturer's stated time before touching terminals.
2. **Read the nameplate and datasheet**: rated voltage, continuous current, peak current, rated speed, $K_t$, $K_e$, resistance, inductance, pole count, and sensor type.
3. **Check insulation and winding resistance**, and confirm that the three phases (BLDC) are balanced.
4. **Verify the wiring**: motor phases, Hall or encoder lines, shield and ground, thermal sensor, and brake if fitted. A swapped Hall or phase wire commonly causes high current with little torque, or rough running.
5. **Enter motor parameters** into the drive and set current limits at or below the motor's continuous and peak ratings.
6. **Check the direction of rotation** with the load uncoupled, at low speed and low current limit.
7. **Run the drive's tuning or auto-tune routine** where available, following the manual. Some routines rotate the motor and need the load to be free.
8. **Tune loops from the inside out**: current loop first, then speed loop, then position loop.
9. **Test limits and protections**: overcurrent, overvoltage, undervoltage, overtemperature, following error, encoder loss, and safe torque off.
10. **Verify the response to loss of enable, loss of control power, and emergency stop**, including any holding brake behavior and coast or braked stop.

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Brushed motor sparks heavily | Worn brushes, dirty or damaged commutator, overload | Inspect brushes and commutator, check load current |
| Brushed motor speed unstable | Poor brush contact, feedback problems, drive tuning | Check brushes, tach or encoder, drive tuning |
| BLDC motor will not start, buzzes or vibrates | Incorrect Hall or phase wiring, bad Hall sensor, wrong commutation offset | Verify Hall sequence and phase connections, check sensor supply |
| BLDC motor runs rough or noisy at low speed | Hall-sensor misalignment, coarse feedback, poorly tuned current loop | Check sensor alignment, consider encoder with FOC, retune |
| High current with low torque | Phase-sensor mismatch, wrong commutation angle | Recheck wiring and commutation setup |
| Drive overcurrent trip at start | Current limit too high, short circuit, mechanical jam, wrong motor data | Check wiring insulation, motor data, and mechanical freedom |
| Overvoltage trip on deceleration | Regenerated energy raising DC bus | Lengthen deceleration, add braking resistor or regeneration |
| Motor overheating | Overload, high RMS torque, poor cooling, high ambient | Compare RMS current with continuous rating, improve cooling |
| Following-error fault | Mechanical binding, insufficient torque, loop gain too low, encoder issue | Check load, torque limits, tuning, and feedback |
| Position drift or lost counts | Encoder noise, loose coupling, grounding or shielding issues | Check shields, grounding, coupling, and encoder supply |
| Erratic behavior near the drive | Electrical noise (PWM switching) coupling into signals | Separate power and signal cables, use shielded cables, ground properly |
| Demagnetization suspected (BLDC) | Excess temperature or peak current exceeding limits | Compare $K_t$ with datasheet, check operating history |

### Safety Considerations

- **Stored energy:** Drive DC bus capacitors can hold dangerous voltage after power is removed. Follow the manufacturer's discharge wait time and verify with a meter.
- **Back-EMF while coasting:** A permanent-magnet motor generates voltage when its shaft is turned, even with the drive unpowered. At high speed, the generated voltage can exceed the drive's bus rating or present a shock hazard at the terminals, and a shorted motor can brake violently. [Inference] Limits depend on the motor's voltage constant, so compute the open-circuit voltage at the maximum possible shaft speed.
- **Unexpected motion:** A drive that is enabled can move at any time. Use a controlled enable, interlocks, and a safety function such as Safe Torque Off (STO) from a certified drive or safety system, and never depend on a standard PLC output alone for personnel protection.
- **Holding brakes:** Many motors include a spring-applied brake that releases when energized. Coordinate brake release and drive enable so the brake releases before motion and sets after motion has stopped. Vertical loads need particular care.
- **Hot surfaces and rotating parts:** Keep guards in place and allow cooling before service.
- **Magnet hazards:** Strong rare-earth magnets can cause pinching injuries and affect pacemakers and sensitive devices. Handle and disassemble the motor per the manufacturer's procedure.
- **Qualified persons:** Installation, wiring, and commissioning should be done by qualified personnel under the applicable codes and standards.

### Common Mistakes

- Connecting a BLDC motor directly to a DC supply, which does not work, and can damage the motor or supply.
- Mixing up motor phase wires or Hall-sensor wires and assuming the motor or drive is faulty.
- Setting the drive's current limit above the motor's rating, which risks overheating or demagnetizing the magnets.
- Sizing a motor on peak torque alone and neglecting RMS torque over the duty cycle.
- Ignoring back-EMF limits, so the motor cannot reach the required speed at the available bus voltage.
- Neglecting regenerated energy, causing overvoltage trips or damage to the supply.
- Using sensorless control for applications that need full torque at standstill or precise positioning.
- Running a series-wound brushed motor with no load, risking overspeed.
- Routing motor power cables beside encoder and analog signal cables without shielding or separation.
- Assuming a PLC stop or disable command is an energy-isolating device or a safety function.
- Overlooking inertia mismatch, leading to poor tuning and oscillation.
- Using a brushed motor in a spark-sensitive atmosphere without suitable certification.
- Confusing line-to-line and phase values for resistance and back-EMF constants when entering motor parameters.

**Conclusion**

DC motors produce torque in proportion to current, generate back-EMF in proportion to speed, and therefore give a straightforward, nearly linear speed-torque relationship that is easy to control. Brushed motors do this with a mechanical commutator that is simple and inexpensive but subject to wear, sparking, and maintenance. Brushless DC motors move commutation into a drive using position feedback, which brings long life, high efficiency, and good thermal behavior at the cost of a more complex electronic controller. Correct application depends on reading the motor constants and ratings, sizing for RMS and peak torque with the load's inertia and duty cycle, matching the drive's current limit and bus voltage to the motor, handling regenerated energy, wiring and tuning feedback and control loops carefully, and keeping safety functions independent of standard PLC logic. This material is educational; real installations must be designed, validated, and maintained by qualified persons under the applicable codes, standards, and regulations.

**Related Topics**

- AC induction motor principles and the torque-speed curve
- Permanent-magnet synchronous motors and field-oriented control
- Servo drives, cascaded control loops, and tuning methods
- Encoders, resolvers, and Hall-sensor feedback
- DC drives: SCR phase control, four-quadrant operation, and regeneration
- PWM, H-bridge, and three-phase inverter power stages
- Braking resistors, regenerative drives, and DC bus sharing
- Safe Torque Off (STO) and drive-based safety functions
- Stepper motors and stepper drives
- Motion control with PLCs: CiA 402, EtherCAT, and PLCopen motion blocks
- Motor thermal protection and RMS duty-cycle sizing
- Holding brakes and vertical-load handling