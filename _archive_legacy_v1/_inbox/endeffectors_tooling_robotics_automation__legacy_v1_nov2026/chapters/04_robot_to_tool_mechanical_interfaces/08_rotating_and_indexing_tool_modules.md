## Rotating and Indexing Tool Modules


### Purpose and Scope

A rotating or indexing tool module is a powered rotary stage placed between the robot's mechanical interface (the tool flange or a tool-changer master plate) and the working tool. It adds one rotational degree of freedom, or a set of discrete orientations, that the robot arm cannot supply efficiently on its own. It exists to:

- **Reorient a part or tool** without moving the whole arm (flip, tilt, yaw, roll).
- **Present one of several tools or grippers** at a work position (turret or dual-gripper heads), which removes a tool-change trip.
- **Hold a precise angular position** under process loads (screwdriving, pressing, deburring, inspection).
- **Add continuous rotation** (spinning a gripper, dispensing head or camera) beyond the arm's own wrist range.
- **Decouple dynamics:** a small, fast rotary module can perform a motion that would otherwise require a heavy wrist axis to accelerate a large payload.

This reference covers module families, actuation and locking technologies, bearings, sensing, sizing equations, utility routing, robot integration, control and safety, a worked example, a calculator script, failure modes and maintenance.

> Figures here are representative. Torque, repeatability, speed, life and energy ratings vary by manufacturer, model, duty cycle and installation. Size against the vendor datasheet and validate on the real robot.

### Terminology

| Term | Meaning |
| --- | --- |
| **Rotating module** | A rotary stage that can turn through an arbitrary angle or continuously and is usually controlled in position or velocity. |
| **Indexing module** | A rotary stage that moves between a finite set of discrete angular stations (for example 0°/90°/180°/270°) and locks at each one. |
| **Station** | One discrete angular position, often carrying a tool, gripper or fixture. |
| **Index step** | Angular increment between adjacent stations, $360^\circ/N$ for $N$ equally spaced stations. |
| **Dwell** | Interval during which the output is stationary and locked. |
| **Turret** | Multi-station head that carries several tools on one rotating body. |
| **Flip unit (swing unit)** | Two-position (often 90° or 180°) rotary module for part reorientation. |
| **Limited-rotation module** | Rotation range below 360° (for example 90°, 180°, 270°), usually with adjustable hard stops. |
| **Continuous-rotation module** | Unlimited rotation. It needs a rotary union (a sealed rotating fluid transfer joint) and/or a slip ring (a sliding-contact rotating electrical joint) for utilities. |
| **Repeatability** | Spread of the achieved angle when returning to the same commanded or locked position from the same direction. |
| **Accuracy** | Deviation of the achieved angle from the true target. Repeatability is usually much better than accuracy. |
| **TCP** | Tool center point, the reference point at the working end of the tool. |

### Architecture and Placement

(svg_diagram) shows a functional stack on the left and a four-station turret on the right.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 430" width="780" height="430" role="img" aria-labelledby="rimTitle rimDesc">
<title id="rimTitle">Rotating and Indexing Tool Module Architecture (svg_diagram)</title>
<desc id="rimDesc">Left: side-view functional stack from robot flange adapter to tool interface. Right: top view of a four-station turret with an index pin.</desc>
<rect x="0" y="0" width="780" height="430" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Rotating and Indexing Tool Module Architecture (svg_diagram)</text>
<text x="170" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Side view: functional stack (svg_diagram)</text>
<rect x="40" y="66" width="260" height="42" fill="#d9d9d9" stroke="#444444" stroke-width="1.5" />
<text x="170" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Robot flange adapter (ISO 9409-1)</text>
<rect x="40" y="118" width="260" height="42" fill="#cfe2f3" stroke="#1f4e79" stroke-width="1.5" />
<text x="170" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Drive: motor + gearbox + brake</text>
<rect x="40" y="170" width="260" height="42" fill="#d9ead3" stroke="#38761d" stroke-width="1.5" />
<text x="170" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Feedback: encoder + home sensor</text>
<rect x="40" y="222" width="260" height="42" fill="#fff2cc" stroke="#7f6000" stroke-width="1.5" />
<text x="170" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Main bearing: cross-roller</text>
<rect x="40" y="274" width="260" height="42" fill="#fce5cd" stroke="#b45f06" stroke-width="1.5" />
<text x="170" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Index lock: pin or tooth coupling</text>
<rect x="40" y="326" width="260" height="42" fill="#ead1dc" stroke="#741b47" stroke-width="1.5" />
<text x="170" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Output plate + tool interface</text>
<line x1="318" y1="66" x2="318" y2="368" stroke="#888888" stroke-width="1.5" stroke-dasharray="6 4" />
<text transform="translate(336,217) rotate(-90)" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Utility path: hoses, cables, rotary union, slip ring</text>
<text x="580" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Top view: four-station turret (svg_diagram)</text>
<line x1="580" y1="225" x2="580" y2="105" stroke="#666666" stroke-width="2" />
<line x1="580" y1="225" x2="700" y2="225" stroke="#666666" stroke-width="2" />
<line x1="580" y1="225" x2="580" y2="345" stroke="#666666" stroke-width="2" />
<line x1="580" y1="225" x2="460" y2="225" stroke="#666666" stroke-width="2" />
<circle cx="580" cy="225" r="85" fill="#f3f3f3" stroke="#444444" stroke-width="1.5" />
<circle cx="580" cy="225" r="24" fill="#cfe2f3" stroke="#1f4e79" stroke-width="1.5" />
<text x="580" y="229" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Hub</text>
<rect x="557" y="82" width="46" height="46" fill="#d9ead3" stroke="#38761d" stroke-width="1.5" />
<text x="580" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">T1</text>
<rect x="677" y="202" width="46" height="46" fill="#d9ead3" stroke="#38761d" stroke-width="1.5" />
<text x="700" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">T2</text>
<rect x="557" y="322" width="46" height="46" fill="#d9ead3" stroke="#38761d" stroke-width="1.5" />
<text x="580" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">T3</text>
<rect x="437" y="202" width="46" height="46" fill="#d9ead3" stroke="#38761d" stroke-width="1.5" />
<text x="460" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">T4</text>
<rect x="636" y="152" width="9" height="16" fill="#000000" />
<line x1="676" y1="148" x2="648" y2="160" stroke="#333333" stroke-width="1.5" marker-end="url(#rimArr)" />
<text x="680" y="146" font-family="Arial, sans-serif" font-size="12" fill="#111111">Index pin</text>
<path d="M 520 225 A 60 60 0 0 1 580 165" fill="none" stroke="#b45f06" stroke-width="2.5" marker-end="url(#rimArr)" />
<text x="580" y="405" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Index step = 360 deg / N stations (N = 4 gives 90 deg)</text>
</svg>

#### Common Mounting Topologies

| Topology | Description | Typical use |
| --- | --- | --- |
| **In-line (coaxial) module** | Module axis coincides with the robot's sixth-axis (J6) flange axis. | Extra continuous roll, turret heads, part indexing |
| **Offset or perpendicular module** | Module axis is perpendicular or offset to the J6 axis. | Part flip (tilt), dual-gripper swing, "wrist-of-a-wrist" reorientation |
| **Between tool changer and tool** | Module sits on the tool side of the tool changer and travels with the tool. | Tool-specific rotation, with services passing through the changer |
| **Between flange and tool changer** | Module sits on the robot side. | Gives every changed tool a rotary axis, but adds mass to the wrist at all times |
| **Fixed-station module** | Module is not on the robot. The robot presents parts to a rotary stage. | Reference, for comparison with end-of-arm modules |

A **robot tool changer** (a master/tool coupling that lets the robot swap end-effectors automatically) passes air and electrical signals across a fixed, non-rotating coupling. If a rotary module sits on the tool side, the module's own rotation must be managed downstream of the changer.

### Module Families

| Family | Motion | Positions | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| **Pneumatic vane rotary actuator** | Limited rotation (typically up to about 270°, depending on vane count) | 2 (end stops) or adjustable | Compact, light, simple, inexpensive | Torque per size is modest, cushioning is limited, intermediate positions are hard |
| **Pneumatic rack-and-pinion actuator** | Limited rotation (commonly 90°, 180°, 270° or 360° variants) | 2 (end stops), adjustable stops | Higher torque per size than vane types, good stiffness | Larger and heavier, backlash in the gear pair |
| **Pneumatic indexing unit (rotary actuator + lock pin)** | 2 to several stations | Discrete | Positive locking with simple controls | Fixed station count, shock at stops |
| **Electric servo rotary module (geared)** | Unlimited or limited, any angle | Programmable | Flexible, smooth, feedback-controlled | Heavier and more costly, needs servo drive and cabling |
| **Direct-drive torque-motor module** | Any angle, high speed | Programmable | No gear backlash, high stiffness at the load, high dynamic response | Large diameter, cooling and holding-brake needs |
| **Stepper-driven module** | Any angle (open-loop or closed-loop) | Programmable | Low cost, good holding at standstill | Resonance and torque falloff at speed, step loss if open loop |
| **Mechanical cam indexer** | Discrete, one index step per input revolution | Fixed by cam | Very smooth acceleration, high speed, built-in dwell and lock | Fixed index pattern, needs a continuously running input drive, mass |
| **Geneva (Maltese-cross) mechanism** | Discrete | Fixed by slot count | Simple, positive lock during dwell | Acceleration discontinuity at entry and exit, limited speed |
| **Ratchet-and-pawl indexer** | Discrete | Fixed by tooth count | Very simple and cheap | Low accuracy, pawl wear, over-travel |
| **Turret head (multi-tool)** | Discrete, often servo or pneumatic driven | 2 to 8+ | Eliminates tool-change travel | Added mass and height, every station needs services |
| **Rotary gripper (rotation + grip in one body)** | Limited or continuous | Programmable or hard-stop | Integrated, compact | Payload limit set by gripper |

Cam indexers and Geneva mechanisms are more common in fixed machine rotary tables than on robot wrists because of mass, size and the need for a continuously running input shaft. Smaller versions exist, and the kinematics below are still useful for understanding indexing behavior.

### Actuation Technologies

#### Pneumatic Vane Rotary Actuators

A vane attached to the output shaft divides a sector-shaped chamber into two cavities. Pressure on one side drives the vane. The torque from a single vane of width $b$, housing bore radius $R_o$ and hub radius $R_i$ at pressure $p$ is:

$$T = \frac{p\,b\,(R_o^2 - R_i^2)}{2}\,\eta$$

where $\eta$ is mechanical efficiency. A double-vane design roughly doubles the torque and halves the available stroke.

#### Pneumatic Rack-and-Pinion Actuators

Linear pistons drive racks that mesh with a pinion on the output shaft. With $n_p$ pistons acting on the pinion, piston area $A_p$ and pinion pitch radius $r_p$:

$$T = n_p\,p\,A_p\,r_p\,\eta$$



$$A_p = \frac{\pi d_p^2}{4}$$

Torque is proportional to supply pressure, so an actuator that is marginal at a low supply pressure may fail under pressure sag when other circuits draw air.

#### Cushioning and End-of-Stroke Energy

At stroke end the rotating assembly must stop without damaging the actuator or the process. Kinetic energy at impact is:

$$E_k = \tfrac{1}{2} J \omega^2$$

The energy that must be absorbed includes $E_k$ plus any work the driving pressure still performs over the cushioning angle. Compare it with the vendor's allowable energy per cycle for the internal cushion, an external hydraulic shock absorber or an elastomer stop. Cushions are rated for energy per stroke, and the allowable energy usually also falls with cycle rate and with the lever arm of any external absorber. Adjustable stops and angle-limit screws are common ways to tune the stroke. They must never be used as the only means of holding against a sustained external torque unless the datasheet allows it.

**Speed control.** Meter-out flow controls (restricting exhaust air) generally give smoother, more stable speed than meter-in. Use quick-exhaust valves only where the actuator can tolerate the resulting speed.

#### Electric Servo Rotary Modules

A servo motor drives the output through a reduction stage, or directly in a torque-motor design.

| Reduction stage | Typical traits |
| --- | --- |
| **Harmonic (strain-wave) gear** | Near-zero backlash, high ratio in a compact stage, high torsional stiffness for its size, compliance in the flexspline |
| **Cycloidal reducer** | High shock-load capacity, low backlash, high stiffness |
| **Planetary gear** | Economical, moderate backlash, wide ratio range |
| **Worm gear** | Can be self-locking, lower efficiency, higher backlash |
| **Direct drive (torque motor)** | No backlash, high peak torque, needs larger diameter and good cooling |

Motor sizing starts from the load. With gear ratio $i$, efficiency $\eta$, load torque $T_L$ (which includes $J_L\alpha$), motor inertia $J_m$ and output acceleration $\alpha$:

$$T_m = \frac{T_L}{i\,\eta} + J_m\,i\,\alpha$$

The load inertia reflected to the motor is:

$$J_{refl} = \frac{J_L}{i^2}$$

Vendors specify allowable load-to-motor inertia ratios for stable, well-tuned servo control, and the guideline depends on the drive, the gearing and the required performance. Check the manufacturer's recommendation.

#### Servo Duty and Thermal Limits

Repeated indexing is a cyclic duty. The root-mean-square (RMS) torque over a cycle with torque levels $T_i$ held for times $t_i$ is:

$$T_{rms} = \sqrt{\frac{\sum_i T_i^2\,t_i}{\sum_i t_i}}$$

$T_{rms}$ (referred to the motor, with the dwell torque included) must stay below the continuous-rated torque at the actual ambient temperature. Peak torque must stay below the peak rating.

#### Stepper-Driven Modules

Steppers hold position without a brake in many cases but lose torque as speed rises and can resonate at certain speeds. Closed-loop variants add an encoder to detect lost steps. Stepper modules suit light, moderate-speed duty with limited moment loads.

#### Mechanical Cam Indexers

An input shaft turning at constant speed drives a cam that produces a stop-go output motion. Output motion is divided into an index period (output moves) and a dwell period (output locked by the cam geometry). The cycle time is $60/n_{in}$ seconds for input speed $n_{in}$ in rpm, and the index fraction of the cycle is the cam angle used for indexing divided by $360^\circ$.

The cam motion law sets the peak velocity and acceleration for an index move of angle $\theta$ completed in time $t$:

$$\omega_{max} = C_v \frac{\theta}{t} \qquad \alpha_{max} = C_a \frac{\theta}{t^2}$$

| Motion law | $C_v$ | $C_a$ | Notes |
| --- | --- | --- | --- |
| Modified trapezoid | 2.00 | 4.89 | Low peak acceleration, widely used |
| Modified sine | 1.76 | 5.53 | Low peak velocity, good for large inertias |
| Cycloidal | 2.00 | 6.28 | Smooth jerk, higher peak acceleration |

These are widely tabulated cam coefficients. Confirm them against the manufacturer's cam data.

#### Geneva Mechanisms

A driving crank with a pin engages radial slots in a driven wheel with $n$ slots. With the crank-to-center ratio:

$$\lambda = \frac{a}{C} = \sin\frac{\pi}{n}$$

where $a$ is the crank radius and $C$ the center distance, the driven angle for a crank angle $\theta$ (measured from the line of centers) is:

$$\varphi = \arctan\frac{\lambda \sin\theta}{1 - \lambda\cos\theta}$$

The driven wheel advances $360^\circ/n$ per crank revolution. The fraction of the cycle spent indexing is:

$$\frac{n-2}{2n}$$

and the peak driven-to-driving angular velocity ratio (at the line of centers) is:

$$\left.\frac{\omega_2}{\omega_1}\right|_{max} = \frac{\lambda}{1-\lambda}$$

The pin enters the slot with a step change in acceleration, so a Geneva mechanism imposes shock loads at entry and exit. That limits practical speed and makes it a poor match for delicate payloads.

#### Ratchet-and-Pawl Indexing

An actuator strokes a pawl across ratchet teeth, which advances the output by one tooth pitch, and a detent holds the position. Accuracy depends on tooth form, detent clearance and over-travel control. It is a low-cost choice where precision is moderate.

### Positioning and Locking Mechanisms

An indexing module has to do two jobs: move to a station, and hold that station against external loads. These are separate functions and are often performed by different components.

| Mechanism | How it holds | Typical repeatability (representative) | Holding capacity | Notes |
| --- | --- | --- | --- | --- |
| **Adjustable hard stop** | Output rests against a stop, driven by pressure or motor torque | About 0.05° to 0.2° | Limited to the actuating torque | Simple. Stop and cushion wear over time. |
| **Pin-in-bushing (or conical pin and seat)** | Hardened pin engages a bushing or cone at each station | About 0.005° to 0.02° | High (shear of the pin) | Pin must fully clear before rotation. Needs a pin-extended sensor. |
| **Ball detent** | Spring-loaded ball seats in a groove | Moderate | Low | Good for manual or light-duty positioning |
| **Tooth coupling (Hirth or curvic)** | Two face-toothed rings mesh under axial clamping force | A few arcseconds in precision machine-tool grade | Very high | Output must lift or release axially to rotate. Resolution is $360^\circ/z$ for $z$ teeth. |
| **Friction brake (spring-applied)** | Friction pads clamp a disc or the shaft | Position held to the servo's last position | Set by brake torque | Brake does not locate, it only holds. Also provides power-loss hold. |
| **Servo holding torque** | Closed-loop control with encoder | Set by gear and encoder | Limited by motor and drive | Consumes energy and heat at standstill, can fail with power loss |
| **Self-locking worm** | Gear geometry resists back-driving | Set by backlash | Limited, and can be overcome by shock or vibration | Not a safety lock |

Repeatability values are indicative only and vary widely by grade, size and load.

#### Designing a Reliable Lock

1. **Locate, then clamp.** A lock pin or tooth coupling locates the position, and a brake or clamp holds against load, so each function can be sized separately.
2. **Interlock motion with lock state.** Rotation should not start until the lock confirms "released", and in-position should not be reported until the lock confirms "engaged".
3. **Guide the lead-in.** Chamfers and tapers on pins or teeth tolerate residual position error at engagement. The servo target should stop within the lead-in capture range.
4. **Fail safe.** Spring-engaged, air-released pins or brakes keep the module locked when air or power is lost. This matters for rotating a part with gravity moment.
5. **Provide a manual release** where maintenance or recovery requires it, and make sure it cannot be used while the robot or tool is energized.

### Bearings and Load Capacity

The module's bearing carries the tool's weight, process forces and moment loads. Typical choices:

| Bearing | Characteristics |
| --- | --- |
| **Cross-roller bearing** | Carries radial, axial and moment loads in one compact ring, high stiffness |
| **Four-point contact ball bearing** | Carries combined loads, lighter than cross-roller, lower stiffness |
| **Paired angular-contact bearings** | High speed and precision, preload sets stiffness |
| **Plain or bushing support** | Used in small or low-speed pneumatic modules, limited moment capacity |

Manufacturers publish static and dynamic limits for radial force $F_r$, axial force $F_a$ and tilting moment $M$. A common first check uses the combined utilization:

$$\frac{F_r}{F_{r,max}} + \frac{F_a}{F_{a,max}} + \frac{M}{M_{max}} \le 1$$

Some vendors publish a different combined-load formula or a load-moment diagram. [Inference] The simple linear sum above is conservative for many catalogs, but use the vendor's own method when one is given.

A rotary module is not a structural substitute for a collision-protection device. A crash can brinell (dent) the raceway or damage the lock, so many cells add a breakaway or compliance device between the module and the tool.

### Feedback and Sensing

| Sensing need | Typical device |
| --- | --- |
| End-of-stroke or station presence (pneumatic modules) | Magnetic reed or Hall sensors on the actuator, inductive proximity sensors on the output |
| Lock engaged / released | Proximity sensor or integrated switch on the pin, tooth coupling or brake |
| Absolute angle (servo modules) | Absolute encoder (single-turn or multi-turn), resolver |
| Relative angle with homing | Incremental encoder plus a home sensor and index pulse |
| Torque or overload | Motor current, strain-gauge torque sensor, or a built-in torque limit |
| Temperature | Motor winding thermistor or thermal switch |
| Part or tool presence on each station | Gripper sensors, vacuum switches, proximity sensors |

**Single-turn versus multi-turn.** A single-turn absolute encoder reports the angle within one output revolution. A multi-turn absolute encoder also tracks the revolution count, which is valuable when the output can turn more than once. After a gear ratio, remember which shaft the encoder sits on, because the motor-shaft encoder's single-turn range may be many motor revolutions per output turn.

**IO-Link and fieldbus.** Many sensors and compact modules connect through IO-Link or a fieldbus, which reduces wiring through the rotating or moving stack and supports diagnostics.

### Utility Routing

A tool on a rotary module still needs air, vacuum, power and signals, and routing those across the rotation is the central design issue.

#### Wind-Up Budget

For a limited-rotation module, hoses and cables are routed as service loops. The module's required rotation must be less than the umbilical's allowable twist:

$$\theta_{req} \le \theta_{allow}$$

Use torsion-rated cable, observe the minimum bend radius, and avoid pulling the lines tight at the end of travel.

#### Continuous Rotation

For unlimited rotation, a rotary union passes fluids (air, vacuum, coolant) across the rotating joint using dynamic seals, and a slip ring passes electrical power and signals across the rotation with sliding contacts or a contactless coupler. Combined electro-fluidic units exist. Key rules:

- The union and slip ring must not carry structural loads from the tool.
- Use flexible hoses on the stationary side and a restrained housing.
- Match seal and contact technology to media, speed and signal type.
- A turret with several active stations needs a multi-passage union and a multi-circuit slip ring, or a design in which only the selected station is supplied.

#### Through-Bore and Hollow Shafts

Hollow-shaft modules let hoses and cables pass through the center of the rotation, which reduces wind-up and protects lines. A larger bore means a larger bearing diameter and more mass.

#### Turret Services

Every station that holds an active tool needs its services:

| Approach | Description | Trade-off |
| --- | --- | --- |
| **Fixed supply to selected station only** | A distribution valve block or coupling connects services to the station that is at the work position | Fewer rotating passages, but needs a connection mechanism at each index |
| **All stations always connected** | Every station is plumbed and wired through a multi-circuit rotary union and slip ring | Simple operation, more rotary passages and cost |
| **Self-contained tools** | Each station carries its own power source or controller | Added mass and complexity |

### Integration with the Robot

#### Mass, Inertia and Load Data

The robot controller needs accurate load data. The module adds mass, a shifted center of gravity and added inertia:

$$m_{total} = m_{module} + m_{tool} + m_{workpiece}$$

For a block of mass $m$ and edge lengths $a$ and $b$ rotating about an axis through its center and perpendicular to the $a$–$b$ plane:

$$J = \frac{m(a^2 + b^2)}{12}$$

For a solid cylinder about its own axis:

$$J = \tfrac{1}{2} m r^2$$

The parallel-axis theorem adds $m d^2$ for a mass offset by $d$ from the rotation axis. Enter the payload, center of gravity and inertia into the robot's load-data setup, and check them against the robot's allowable payload, moment and inertia limits. Include the worst-case configuration, which is usually the module at the station with the largest offset mass.

#### Reaction Torque

When the module accelerates its load, an equal and opposite torque acts on the robot wrist:

$$T_{react} = J\alpha$$

A fast module move on a flexible arm can excite arm vibration. Indexing while the arm is stationary or while it decelerates into position can reduce this, and so can smoothing the motion profile.

#### Hiding Index Time

If the module can index during robot transit (for example while the arm travels between pick and place), the index time costs no cycle time. This is a main reason to use a turret or flip unit. Confirm that the arm path and the module's motion do not exceed combined dynamic limits.

#### Tool Frames and Error Stack

Each station should have its own calibrated TCP (tool frame). The positional error at the TCP caused by an angular error $\Delta\theta$ at radius $r$ is:

$$e = r\,\Delta\theta$$

with $\Delta\theta$ in radians. One arcminute equals $2.909\times10^{-4}$ rad, so at $r = 0.30\ \text{m}$ one arcminute gives about $0.087\ \text{mm}$ of TCP error. Total error combines the index repeatability, the station-to-station calibration error, the lock clearance and the elastic deflection under load.

#### Flange and Envelope

Use an adapter that matches the robot's mechanical interface (commonly ISO 9409-1) with tight pilot fits. Include the module's swept volume in the cell's collision model and safety zones: a rotating turret or flipped part may sweep much farther than the retracted tool.

#### Settling Time

After the move ends the load oscillates on the drivetrain's torsional stiffness $k_t$. The natural frequency and a typical 2% settling time are:

$$\omega_n = \sqrt{\frac{k_t}{J}} \qquad t_s \approx \frac{4}{\zeta\,\omega_n}$$

where $\zeta$ is the damping ratio. For example, $k_t = 800\ \text{N·m/rad}$ and $J = 0.0325\ \text{kg·m}^2$ give $\omega_n \approx 157\ \text{rad/s}$, and with $\zeta = 0.1$, $t_s \approx 0.25\ \text{s}$. These inputs are illustrative. Include the settling time, or an in-position window, before releasing a part or starting a process step.

### Control and Safety

#### Control Modes

| Mode | Description | Typical use |
| --- | --- | --- |
| **Two-position (digital I/O)** | Valve solenoids or a digital command select position A or B, with end-position sensors | Pneumatic flip units |
| **Station select (digital or fieldbus)** | Command word selects the target station, module confirms in-position | Indexing turrets |
| **Point-to-point servo** | Controller sends a target angle and motion profile | Programmable orientation |
| **Velocity mode** | Continuous speed command | Spinning tools |
| **Torque mode** | Controlled torque, such as a compliant insert or screwdriving | Process tools |

Servo modules are commonly commanded through industrial networks, for example EtherCAT with the CiA 402 drive profile, or through the robot controller's external axis interface. Using the robot controller as the master makes the module part of the robot program and simplifies coordination and safety.

#### Handshake Sequence for an Indexing Move

1. Verify the tool or part is secured and the process is idle.
2. Command release of the lock, and wait for the "unlocked" feedback.
3. Command the move to the target station.
4. Wait for in-position within tolerance, and wait the settling time.
5. Command lock engagement, and wait for the "locked" feedback.
6. Report ready to the robot program.

```mermaid
sequenceDiagram
    participant R as Robot Program
    participant M as Module Controller
    participant L as Lock
    R->>M: Request station 3
    M->>L: Release lock
    L-->>M: Unlocked feedback
    M->>M: Move to station 3 with profile
    M->>M: In-position window and settle time
    M->>L: Engage lock
    L-->>M: Locked feedback
    M-->>R: Station 3 ready
```

#### Interlocks

- Do not rotate while the lock is engaged, and do not release the lock while the process is applying load.
- Do not open a gripper on the module unless the module is locked and in position.
- Hold the grip (use check valves or a spring-applied gripper) if air pressure is lost.
- Block rotation beyond the allowed angle or into a cable wind-up limit.
- Stop or ramp down if torque, temperature or following error exceeds a limit.

#### Safety Considerations

- **Stored energy and gravity.** A part offset from the axis creates a gravity moment. If the brake or lock releases without power, the load can swing. Use spring-applied brakes or pins that engage on loss of power or air.
- **Pinch and crush.** Rotating arms, turret stations and flipping parts create shear points. Use guarding, speed limits and a defined swept envelope.
- **Safe stop.** Servo drives commonly offer safe torque off (STO) and safe stop functions per IEC 61800-5-2. Confirm the stopping category and whether a brake is needed to hold the load after STO.
- **Collaborative operation.** A rotating tool or part extends the hazard. Evaluate contact forces and sharp or protruding geometry per ISO/TS 15066 and the cell risk assessment.
- **Standards.** ISO 10218-1 and ISO 10218-2 (industrial robot and robot system safety), ISO 13849-1 (safety-related control system parts), IEC 60204-1 (machine electrical equipment), ISO 4414 (pneumatic fluid power safety). Confirm applicable editions for the project.

### Selection Workflow

```mermaid
flowchart TD
    A["Define motion: angles, stations, cycle time, load"] --> B{"Arbitrary angles needed?"}
    B -->|Yes| C["Servo or direct-drive rotary module"]
    B -->|No| D{"Two positions or fixed few?"}
    D -->|Two| E["Pneumatic rotary actuator with adjustable stops"]
    D -->|Several| F{"High volume, fixed pattern, continuous input?"}
    F -->|Yes| G["Cam indexer or Geneva mechanism"]
    F -->|No| H["Servo module with lock, or pneumatic indexing unit"]
    C --> I{"Process loads at station?"}
    E --> I
    H --> I
    G --> I
    I -->|High| J["Add pin or tooth-coupling lock and brake"]
    I -->|Low| K["Hard stop or servo hold may suffice"]
    J --> L{"Continuous rotation?"}
    K --> L
    L -->|Yes| M["Add rotary union and slip ring or contactless coupler"]
    L -->|No| N["Service loops within twist budget"]
    M --> O["Check inertia, torque, energy, bearing loads, robot limits"]
    N --> O
    O --> P["Validate accuracy, settling, safety, then commission"]
```

### Sizing Procedure

1. **Define the move.** Angle $\theta$, time $t$, stations, dwell, cycle rate and orientation of the axis relative to gravity.
2. **Compute load inertia** $J_L$ about the module axis, including grippers, parts and tool structure, with the parallel-axis terms.
3. **Choose a motion profile.** For a trapezoidal profile with the move split equally into acceleration, constant speed and deceleration phases of $t/3$ each:

$$\omega_{pk} = \frac{1.5\,\theta}{t} \qquad \alpha = \frac{4.5\,\theta}{t^2}$$

4. **Compute torque.**

$$T_{peak} = J\alpha + m g d + T_f + T_{process}$$

where $m g d$ is the maximum gravity torque for a center of gravity offset $d$ from a horizontal axis, $T_f$ is friction, and $T_{process}$ is any external process torque. This sum assumes the worst phase alignment and is conservative.

5. **Apply a safety factor** (commonly 1.5 to 2, depending on uncertainty and consequences).

6. **Check kinetic energy** $E_k = \tfrac{1}{2}J\omega_{pk}^2$ against cushion or brake capacity.

7. **Select the drive.** Match peak and RMS torque, speed and inertia ratio for servo modules, or the available torque at the lowest supply pressure for pneumatic modules.

8. **Size the brake or lock:**

$$T_{brake} \ge SF \cdot T_{hold}$$

with $T_{hold}$ the maximum static gravity plus external torque.

9. **Check bearing loads** against the combined-load criterion.

10. **Check accuracy, settling and robot limits.**

### Worked Example: 180° Flip Module for a Dual-Gripper Head

**Requirements**

| Item | Value |
| --- | --- |
| Rotating mass (gripper plus part) | 3.0 kg |
| Block dimensions | 0.30 m × 0.10 m |
| Center of gravity offset from axis | 0.05 m |
| Axis orientation | Horizontal |
| Move | 180° in 0.6 s |
| Friction torque (assumed) | 0.20 N·m |
| Candidate drive | Servo with harmonic gear, ratio 50, efficiency 0.85 |
| Alternative | Rack-and-pinion pneumatic actuator, 25 mm bore, 12 mm pinion pitch radius, 0.5 MPa, two pistons, efficiency 0.9 |

**Calculation**

- Inertia: $J = 3.0\,(0.30^2 + 0.10^2)/12 + 3.0\,(0.05)^2 = 0.025 + 0.0075 = 0.0325\ \text{kg·m}^2$.
- Profile: $\omega_{pk} = 1.5\pi/0.6 \approx 7.85\ \text{rad/s}$ (about 75 rpm) and $\alpha = 4.5\pi/0.6^2 \approx 39.3\ \text{rad/s}^2$.
- Torque terms: $J\alpha \approx 1.28\ \text{N·m}$, gravity $\approx 1.47\ \text{N·m}$, friction $0.20\ \text{N·m}$, so $T_{peak} \approx 2.95\ \text{N·m}$. With a safety factor of 1.5 the design torque is about $4.4\ \text{N·m}$.
- Kinetic energy: about $1.0\ \text{J}$ at peak speed.
- Servo option: motor speed at peak is $75 \times 50 = 3750\ \text{rpm}$, reflected load inertia is $0.0325/50^2 \approx 1.3\times10^{-5}\ \text{kg·m}^2$, and motor torque is about $0.069\ \text{N·m}$ at peak before motor inertia acceleration.
- Pneumatic option: available torque is about $5.30\ \text{N·m}$ at 0.5 MPa, a margin of about 1.8 over the peak requirement. The 1.0 J of kinetic energy must be absorbed by the cushion or a shock absorber, so verify the energy rating at the planned cycle rate.
- Brake or lock: static gravity torque is 1.47 N·m, and with a factor of 2 the holding torque should be at least about 2.9 N·m.
- Accuracy: at a 0.30 m TCP radius, each arcminute of angular error gives about 0.087 mm of TCP error.

**Decision.** If only two orientations are needed and the end-stop repeatability meets the process tolerance, the pneumatic module is the simpler and lighter choice, provided the cushion handles the energy and a lock holds the gravity moment. If the process needs intermediate angles or tighter positioning, use the servo module with a spring-applied brake.

### Calculator Script

**Example**

```python
import math

G = 9.81

def j_block(m, a, b, d=0.0):
    return m * (a**2 + b**2) / 12.0 + m * d**2

def trapezoid_thirds(theta_rad, t):
    w_pk = 1.5 * theta_rad / t
    alpha = 4.5 * theta_rad / t**2
    return w_pk, alpha

def torque_budget(J, alpha, m, d, t_fric):
    t_acc = J * alpha
    t_grav = m * G * d
    return t_acc, t_grav, t_acc + t_grav + t_fric

def rack_pinion_torque(p_pa, bore_m, r_pinion_m, n_pistons=2, eff=0.9):
    area = math.pi * bore_m**2 / 4.0
    return n_pistons * p_pa * area * r_pinion_m * eff

def cam_peaks(theta_rad, t, cv, ca):
    return cv * theta_rad / t, ca * theta_rad / t**2

def geneva(n):
    lam = math.sin(math.pi / n)
    return lam, lam / (1.0 - lam), (n - 2) / (2.0 * n)

# Flip module example
J = j_block(3.0, 0.30, 0.10, 0.05)
w_pk, alpha = trapezoid_thirds(math.pi, 0.6)
t_acc, t_grav, t_peak = torque_budget(J, alpha, 3.0, 0.05, 0.20)
print(f"J = {J:.4f} kg*m^2")
print(f"Peak speed = {w_pk:.2f} rad/s ({w_pk * 60 / (2 * math.pi):.1f} rpm), alpha = {alpha:.1f} rad/s^2")
print(f"Torque: accel {t_acc:.2f}, gravity {t_grav:.2f}, peak {t_peak:.2f} N*m")
print(f"Kinetic energy = {0.5 * J * w_pk**2:.2f} J")

i, eta = 50, 0.85
print(f"Reflected inertia = {J / i**2:.2e} kg*m^2, motor speed = {w_pk * 60 / (2 * math.pi) * i:.0f} rpm")
print(f"Motor torque (load only) = {t_peak / (i * eta):.3f} N*m")

t_pneu = rack_pinion_torque(0.5e6, 0.025, 0.012)
print(f"Pneumatic torque = {t_pneu:.2f} N*m, margin = {t_pneu / t_peak:.2f}")

# Cam motion laws for a 90 degree index in 0.4 s
for name, cv, ca in (("Modified trapezoid", 2.00, 4.89),
                     ("Modified sine", 1.76, 5.53),
                     ("Cycloidal", 2.00, 2 * math.pi)):
    w, a = cam_peaks(math.pi / 2, 0.4, cv, ca)
    print(f"{name}: w_max = {w:.2f} rad/s, alpha_max = {a:.2f} rad/s^2")

# Geneva mechanisms
for n in (4, 6, 8):
    lam, ratio, frac = geneva(n)
    print(f"Geneva n={n}: lambda = {lam:.4f}, peak ratio = {ratio:.3f}, index fraction = {frac:.3f}")
```

**Output**

```text
J = 0.0325 kg*m^2
Peak speed = 7.85 rad/s (75.0 rpm), alpha = 39.3 rad/s^2
Torque: accel 1.28, gravity 1.47, peak 2.95 N*m
Kinetic energy = 1.00 J
Reflected inertia = 1.30e-05 kg*m^2, motor speed = 3750 rpm
Motor torque (load only) = 0.069 N*m
Pneumatic torque = 5.30 N*m, margin = 1.80
Modified trapezoid: w_max = 7.85 rad/s, alpha_max = 48.01 rad/s^2
Modified sine: w_max = 6.91 rad/s, alpha_max = 54.29 rad/s^2
Cycloidal: w_max = 7.85 rad/s, alpha_max = 61.69 rad/s^2
Geneva n=4: lambda = 0.7071, peak ratio = 2.414, index fraction = 0.250
Geneva n=6: lambda = 0.5000, peak ratio = 1.000, index fraction = 0.333
Geneva n=8: lambda = 0.3827, peak ratio = 0.620, index fraction = 0.375
```

All inputs are illustrative and must be replaced with datasheet and application values.

### Failure Modes and Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Module fails to reach the end position (pneumatic) | Low supply pressure, flow restrictors set too tight, excess load or friction | Check pressure at the actuator, open the flow controls, recheck the torque budget |
| Hard impact or bounce at stroke end | Cushion mis-set or overloaded, speed too high | Reduce speed, add an external shock absorber, verify energy capacity |
| Position drift or creep | Brake or lock worn or contaminated, servo hold disabled, pressure loss | Test brake torque, verify lock engagement, check the hold logic |
| Lock pin will not engage | Residual position error larger than lead-in capture, debris, bent pin | Tighten the in-position window, clean the bushing, replace the pin |
| Position error grows over time | Lost steps (stepper), encoder slip, loose coupling, wear in the gear | Re-home, tighten couplings, check encoder mounting, inspect gearing |
| Vibration or hunting at standstill | Poor servo tuning, high inertia ratio, low torsional stiffness | Retune, reduce load inertia, increase stiffness, apply notch filters |
| Overtemperature or drive fault | RMS torque above continuous rating, brake dragging, high ambient | Re-check the duty cycle, confirm brake release, improve cooling |
| Robot arm vibrates after an index | Reaction torque excites the arm | Soften the profile, index during arm settling, reduce inertia |
| Cable or hose damage | Wind-up beyond the twist budget, tight bend radius | Redesign service loops, add a rotary union or slip ring, use torsion-rated cable |
| Intermittent signals through a slip ring | Contamination, brush wear | Clean or replace the ring, add redundancy, verify shielding |
| Part dropped during rotation | Grip force too low for the centrifugal and inertial load, air loss | Increase grip force, add check valves or a fail-safe gripper, reduce acceleration |
| Backlash or play at the output | Wear in gear, bearing or lock | Measure free play, replace worn components, adjust preload where supported |

### Commissioning and Maintenance

1. **Mechanical inspection:** verify flange pilot fit, bolt torque, orientation, hose and cable routing, and that all moving envelopes are clear.
2. **Load data entry:** enter mass, center of gravity and inertia in the robot controller for each module position that changes them.
3. **Homing and range:** set the home position, software limits and hard-stop adjustments with the process unloaded.
4. **Slow-speed trial:** run at reduced speed and verify direction, lock sequencing, sensor feedback and absence of binding.
5. **Tune and profile:** tune the servo (or set pneumatic flow controls), then raise speed in steps and watch torque, temperature, following error and arm vibration.
6. **Accuracy verification:** measure station repeatability with a dial indicator, laser tracker or vision system, and calibrate the tool frame for each station.
7. **Safety verification:** test E-stop, STO, brake-on-power-loss, loss-of-air behavior and any speed or position monitoring.
8. **Preventive maintenance:** inspect bearings, lubrication, gear wear, seal condition, lock pin and bushing wear, brake torque and cable condition at intervals based on cycles or hours.
9. **Condition monitoring:** trend motor current, following error, settling time, temperature, vibration and pneumatic pressure. Rising values indicate wear.

### Best Practices Summary

**Key Points**

- Decide between a rotating module (arbitrary or continuous motion) and an indexing module (discrete locked stations) from the process requirements, not the other way around.
- Separate the functions of moving, locating and holding. A brake holds but does not locate, and a pin or tooth coupling locates and resists load.
- Size from inertia, motion profile and gravity torque, then verify RMS torque, kinetic energy, bearing loads and robot payload limits.
- Treat reaction torque, settling time and TCP error stack as part of the design, not as commissioning surprises.
- Route utilities within the wind-up budget, or add a rotary union and slip ring for continuous rotation.
- Make locks and brakes fail-safe, interlock motion with lock state, and keep gripped parts held on loss of air or power.
- Give each station its own calibrated tool frame, and verify repeatability on the real robot.
- Index during robot transit where possible to hide the move time.

**Conclusion**

Rotating and indexing tool modules extend the robot's end-effector with controlled rotation and repeatable station changes. A good design starts from the required motion and process loads, selects a drive and locking method that match them, and then integrates the module with the robot's payload limits, utility routing and safety system. The same module that saves cycle time can also cost accuracy, add mass and create new hazards, so the sizing calculations, the lock and interlock logic, and the commissioning checks carry as much weight as the choice of actuator.

**Related Topics**

- Rotary unions and slip rings for continuous-rotation tools
- Robot tool changers and utility pass-through modules
- Dual-gripper and multi-tool turret design
- Collision protection and compliance devices
- Servo tuning and inertia matching for end-of-arm axes
- Cam and Geneva indexing kinematics
- Payload, moment and inertia verification for robot wrists
- Machine safety functions for servo-driven end-effector axes