## Ball Screws, Linear Motors and Linear Actuators


Linear motion is the backbone of Cartesian robots, gantries, pick-and-place axes, machine tools, wafer stages, and the prismatic joints of robot arms. In Systems Architecture & Design for Robotics & Automation, the choice of linear actuation technology sets the achievable speed, thrust, positioning accuracy, stiffness, bandwidth, stroke, and cost of an axis. This reference covers three families: ball screws (rotary-to-linear mechanical transmissions), linear motors (direct-drive electromagnetic actuators), and packaged linear actuators (electric, pneumatic, and hydraulic).

### 1. Fundamentals of Linear Axis Design

**Key Points**

- A linear axis converts a motor's rotary or electromagnetic output into translation of a carriage. Its performance is governed by thrust (force), velocity, acceleration, stroke, accuracy, repeatability, stiffness, and duty cycle.
- Thrust required for an axis moving a mass $m$ with acceleration $a$:

$$F = m a + F_{friction} + F_{gravity} + F_{process}$$

where $F_{gravity} = m g \sin\theta$ for an axis inclined at angle $\theta$ (full $mg$ for a vertical axis), and $F_{process}$ includes cutting, pressing, or payload-interaction forces.

- Accuracy is the deviation between commanded and actual position. Repeatability is the spread of positions achieved on repeated moves to the same target, and is usually much tighter than accuracy.
- Resolution is the smallest commanded increment, determined by the feedback device (encoder or linear scale) and the transmission.
- Axis stiffness is a series combination of component stiffnesses (screw, nut, bearings, couplings, mounts):

$$\frac{1}{k_{total}} = \frac{1}{k_{screw}} + \frac{1}{k_{nut}} + \frac{1}{k_{bearing}} + \frac{1}{k_{coupling}} + \frac{1}{k_{housing}}$$

The softest element dominates, so a very stiff nut does not help if the coupling is compliant.

- First resonance of the mechanical axis is approximated by $f_n = \frac{1}{2\pi}\sqrt{k_{total}/m}$, and the servo position-loop bandwidth must stay well below it (a common rule of thumb is one-third to one-fifth).
- Duty cycle and thermal limits matter as much as peak ratings: continuous (RMS) force sets motor and drive sizing, while peak force sets the transmission and structural limits.

**Comparison of the Three Families (typical ranges; vary by manufacturer and size)**

| Property | Ball Screw | Linear Motor | Packaged Electric / Pneumatic / Hydraulic Actuator |
| --- | --- | --- | --- |
| Drive principle | Rotary motor + screw/nut | Direct electromagnetic force | Varies (screw, belt, rod, fluid) |
| Typical stroke | Up to ~4 to 6 m (limited by whip) | Practically unlimited (modular magnet track) | Short to medium |
| Positioning accuracy | High (micrometers with ground screws and compensation) | Very high (set by linear scale) | Moderate to high |
| Peak speed | Moderate (screw critical speed limit) | Very high (several m/s) | Low to moderate |
| Continuous thrust | High (kN to tens of kN) | Moderate (tens to thousands of N) | Wide range (hydraulic highest) |
| Stiffness | High (mechanical) | Moderate (set by servo gain, no mechanical stiffness) | Varies |
| Backlash | Low with preload | None (no transmission) | Varies |
| Maintenance | Lubrication, wear | Minimal (non-contact motor) | Seals, lubrication, fluid |
| Relative cost | Low to moderate | High | Low to moderate |

[Inference] These values are representative orders of magnitude; actual figures depend on vendor, frame size, preload, and operating conditions, and should be verified on datasheets.

### 2. Ball Screws

**Principle of Operation**

A ball screw consists of a threaded screw shaft, a nut with a matching helical raceway, and recirculating steel balls that roll between them. Rolling contact replaces the sliding contact of a lead screw, which greatly reduces friction. Balls travel along the raceway and return to the start via a return tube, end-cap, or internal deflector.

The lead $l$ is the axial travel per screw revolution. For a rotary input at speed $\omega$ (rad/s):

$$v = \frac{l \, \omega}{2\pi}$$

The torque required to produce axial force $F$ (ideal, then with efficiency $\eta$):

$$\tau_{drive} = \frac{F \, l}{2\pi \, \eta}$$

Typical forward efficiency is 90 to 96%. Because efficiency is high, ball screws are generally backdrivable: an axial load can spin the screw. Vertical axes therefore need a brake or counterbalance.

Effective reflected inertia seen by the motor, for a screw of lead $l$ and load mass $m$:

$$J_{reflected} = J_{screw} + J_{coupling} + m \left(\frac{l}{2\pi}\right)^2$$

```mermaid
flowchart LR
    MOT[Servo motor] --> CPL[Coupling]
    CPL --> SCR[Ball screw shaft]
    SCR --> NUT[Ball nut with recirculating balls]
    NUT --> CAR[Carriage / load]
    SB[Fixed-end bearing block] --- SCR
    SS[Support-end bearing] --- SCR
    ENC[Rotary encoder] --- MOT
    LIN[Optional linear scale] --- CAR
```

**Key Points**

- Screw grades: rolled (C7 to C10) screws are cheaper with lead error of tens of micrometers per 300 mm, while ground (C0 to C5) screws achieve much tighter lead accuracy for precision positioning. [Inference] Exact tolerance values depend on the standard (JIS, ISO, DIN) and vendor.
- Preload eliminates axial backlash and raises stiffness. Methods include double-nut preload (spacer, offset-lead, or spring), oversize-ball preload, and single-nut offset (lead-shift) preload. Preload raises friction, heat, and wear, so it is typically specified as a fraction of the dynamic load (often cited around 5 to 10%).
- Axial stiffness of the nut and screw depends on preload, size, and shaft length, and the screw stiffness varies with the unsupported length:

$$k_{screw} = \frac{E A}{L}$$

where $E$ is Young's modulus (about 200 GPa for steel), $A$ is the root-diameter cross-section, and $L$ is the length between the nut and the fixed bearing. Stiffness is lowest when the nut is at the far end of travel.

**Critical Limits**

1. Critical speed (whirling): a long, slender screw rotating near its lateral natural frequency whips violently. The permissible rotational speed depends on the end-support condition and unsupported length:

$$N_{cr} = \frac{\lambda \, d_r}{L_{b}^2} \times 10^{7}$$

where $d_r$ is the root diameter (mm), $L_b$ is the distance between supports (mm), and $\lambda$ is a support-condition factor (commonly cited as about 15.1 for fixed-free, 21.9 for simply supported, 34.1 for fixed-simply supported, and 47.3 for fixed-fixed). A safety factor of around 0.8 is typically applied. [Inference] Constants vary by catalog convention, so use the supplier's formula where available.

2. DN value: the product of screw nominal diameter (mm) and rotational speed (rpm) limits ball recirculation and heat generation. Typical catalog limits are in the range of 70,000 to 150,000 for standard designs, and higher for high-speed designs. [Inference] Verify against the specific product.
3. Buckling (column load): long screws under compressive axial load can buckle. The Euler critical load is:

$$P_{cr} = \frac{\mu \, \pi^2 E I}{L_b^2}$$

with $I = \pi d_r^4 / 64$ and $\mu$ a factor depending on end fixity (for example, 0.25 for fixed-free, 1 for simply supported, 2 for fixed-fixed, with a safety factor applied).

4. Life: basic dynamic load rating $C_a$ (the axial load for which 90% of a group of screws reach $10^6$ revolutions) gives the rated life:

$$L_{10} = \left(\frac{C_a}{F_m}\right)^3 \times 10^6 \text{ revolutions}$$

where $F_m$ is the mean equivalent load over the duty cycle:

$$F_m = \sqrt[3]{\frac{\sum F_i^3 \, n_i \, t_i}{\sum n_i \, t_i}}$$

Static load rating $C_{0a}$ limits permissible shock and standstill loads to avoid brinelling of the raceways.

**Mounting Configurations**

| Configuration | Fixed end | Support end | Typical use |
| --- | --- | --- | --- |
| Fixed-Free | Angular-contact pair | None | Short, light axes |
| Fixed-Simple | Angular-contact pair | Radial bearing | General purpose |
| Fixed-Fixed | Angular-contact pair | Angular-contact pair | Long, high-speed, high-precision |

Fixed-fixed mounting maximizes critical speed and buckling load but requires thermal-growth management (pre-tensioning the screw to compensate for expansion).

**Example: Ball Screw and Motor Sizing for a Horizontal Axis**

Given: carriage plus payload $m = 40$ kg, peak acceleration $a = 8$ m/s², friction coefficient (linear guides) $\mu = 0.01$, screw lead $l = 10$ mm, efficiency $\eta = 0.9$, and a required top speed of 0.5 m/s.

1. Required thrust at peak acceleration: $F = m a + \mu m g = 40 \times 8 + 0.01 \times 40 \times 9.81 \approx 320 + 3.9 = 323.9$ N.
2. Screw speed at top speed: $n = \dfrac{v}{l} = \dfrac{0.5}{0.010} = 50$ rev/s $= 3000$ rpm.
3. Screw torque at peak acceleration: $\tau = \dfrac{F l}{2\pi \eta} = \dfrac{323.9 \times 0.010}{2\pi \times 0.9} \approx 0.573$ Nm.
4. Reflected load inertia: $m (l/2\pi)^2 = 40 \times (0.010/6.283)^2 \approx 1.01 \times 10^{-4}$ kg·m².
5. Add the screw and coupling inertia (for example, $0.5 \times 10^{-4}$ kg·m² for a 16 mm screw about 0.6 m long), giving a total of about $1.5 \times 10^{-4}$ kg·m².

**Output**

A servo motor with peak torque above about 0.6 Nm plus the torque to accelerate its own rotor inertia and the screw inertia, a rated speed above 3000 rpm, and a rotor inertia within a recommended ratio of the reflected load inertia (a common guideline is a load-to-motor inertia ratio below roughly 3:1 to 10:1 depending on the desired dynamics). [Inference] The inertia ratio guideline varies by servo vendor and application.

**Strengths and Weaknesses**

- Strengths: high thrust, high efficiency, high stiffness with preload, good accuracy and repeatability, compact, relatively low cost, and mature supply chain.
- Weaknesses: limited travel and speed due to whip, lubrication and wear maintenance, noise, backdrivability requiring brakes on vertical axes, thermal growth affecting accuracy, and contamination sensitivity (bellows or covers needed).

### 3. Linear Motors

**Principle of Operation**

A linear motor is the electromagnetic equivalent of a rotary motor "unrolled" into a flat or tubular geometry. A primary (forcer or coil assembly) interacts with a secondary (magnet track or reaction plate) and produces thrust directly, with no intermediate transmission. Because nothing converts rotation to translation, there is no backlash, no windup, and almost no friction beyond the guide system.

The Lorentz-force relationship for a permanent-magnet synchronous linear motor:

$$F = K_f \, I$$

where $K_f$ is the force constant (N/A) and $I$ is the current. The back-EMF is $e = K_e \, v$, with $K_e$ (V·s/m) equal to $K_f$ in consistent SI units for a motor with sinusoidal commutation.

The thermal limit follows from copper losses:

$$P_{loss} = I^2 R = \left(\frac{F}{K_f}\right)^2 R$$

The motor constant, which expresses force produced per square root of power dissipated, is a figure of merit:

$$K_m = \frac{K_f}{\sqrt{R}} \quad \left[\text{N}/\sqrt{\text{W}}\right]$$

Larger $K_m$ means more force per unit of heat generated.

**Types of Linear Motor**

| Type | Construction | Characteristics |
| --- | --- | --- |
| Iron-core (ironcore) | Coils wound around laminated iron teeth, facing a magnet track | High force density, strong attraction between forcer and magnets (several times the rated thrust), cogging force |
| Ironless (air-core) | Coils in an epoxy body, moving between or over magnets | No cogging, very smooth motion, low force density, no attractive force, ideal for precision |
| Slotless | Coils in a non-slotted structure, often U-channel | Very smooth, good for scanning and inspection |
| Tubular | Cylindrical forcer sliding over a magnet rod | Compact, self-contained, no attractive force, good for short strokes |
| Linear induction / reaction plate | Induction principle with conductive plate | Robust, long strokes, lower efficiency and precision |
| Voice coil (limited stroke) | Single coil in a magnet gap | Very fast, short stroke, high bandwidth |
| Piezo and other (not electromagnetic) | Included for context | Nanometer resolution at very short stroke |

```mermaid
flowchart LR
    CMD[Position command] --> CTRL[Servo controller]
    CTRL --> AMP[Servo amplifier, 3-phase commutation]
    AMP --> FRC[Forcer / coil assembly]
    MAG[Magnet track] --- FRC
    FRC --> GUIDE[Linear guide / air bearing]
    GUIDE --> LOAD[Carriage + payload]
    SCALE[Linear encoder] --> CTRL
    LOAD --- SCALE
    HALL[Hall sensors for commutation] --> AMP
```

**Key Points**

- Direct drive: no transmission means no backlash, no wear in the drive train, high accuracy limited by the linear encoder, very high speeds and accelerations, and a high servo bandwidth because there are no compliant mechanical elements in the force path.
- Feedback: a linear scale (optical, magnetic, or laser interferometer) is mandatory, since there is no gear reduction to hide encoder resolution. Resolution can reach the nanometer level with interpolated optical scales.
- Commutation: three-phase motors require knowledge of the magnet position relative to the coils. Methods include Hall sensors, or sensorless phase-finding routines at startup (which may require small motion).
- Cooling: because there is no gearbox to isolate heat, the forcer can heat the machine structure. Water cooling or a thermal-isolation design is common for high-duty axes, and temperature rise causes thermal drift in precision systems.
- Attractive force: iron-core motors produce a strong magnetic attraction between forcer and magnet track (often several times the continuous thrust). Bearings and structure must be sized for this load, and the force also affects preload on guides and the rolling friction.
- Cogging (detent) force: caused by interaction of the iron teeth with the magnets, producing a periodic force ripple that degrades smoothness at low speed. It is mitigated by skewed magnets, tooth shaping, or feedforward compensation.
- Vertical axes: with no self-locking, loss of power drops the load. Use a counterbalance (pneumatic or spring), a mechanical brake, or a safe-torque-off strategy that holds the axis.
- Safety and handling: strong permanent magnets present a pinching hazard and attract ferrous debris, and magnetic fields can affect pacemakers and sensitive instruments.
- Multi-forcer and gantry designs: long-stroke systems can use many forcers along a single track, and dual-drive gantries use two parallel motors synchronized by the controller to avoid racking.

**Design Considerations**

- Peak force versus continuous force: continuous force is limited by thermal dissipation, while peak force is limited by drive current, saturation of the iron, and demagnetization risk. The continuous-force rating depends on cooling and mounting heat sinking.
- Guide system: linear motors are commonly combined with recirculating-ball or crossed-roller guides for machine tools and automation, and with air bearings or magnetic levitation for ultra-precision stages. Guide friction and stiffness directly affect settling time.
- Stiffness: a linear motor has no inherent mechanical stiffness, and apparent stiffness at the load comes from the servo loop. Disturbance rejection depends on the gain and bandwidth, so high-gain loops with feedforward are used.
- Dynamics and settling: with $F = m a$ the motor can reach very high accelerations (several g for light carriages). The limit is typically the structural resonance of the base, the carriage, and the reaction forces transmitted to the machine frame.
- Reaction force management: high acceleration of the carriage excites the base. Techniques include counter-mass (momentum compensation) and isolating the frame.

**Example: Sizing a Linear Motor for a Pick-and-Place Axis**

Given: moving mass $m = 5$ kg (carriage plus payload), a required move of 200 mm in 80 ms using a triangular velocity profile (accelerate for half the time, decelerate for half the time), and friction negligible.

1. Half-move: $d = 0.1$ m in $t = 0.04$ s with constant acceleration from rest: $d = \tfrac{1}{2} a t^2$, so $a = \dfrac{2d}{t^2} = \dfrac{2 \times 0.1}{0.04^2} = 125$ m/s² (about 12.7 g).
2. Peak velocity: $v = a t = 125 \times 0.04 = 5$ m/s.
3. Peak force: $F = m a = 5 \times 125 = 625$ N.
4. For a cycle with moves repeated at a steady rate, the RMS force is computed over the cycle, including the dwell time, and compared against the continuous force rating.

**Output**

A motor with a peak force rating above 625 N, a continuous force above the cycle RMS force, and an amplifier able to supply the required peak current and bus voltage for 5 m/s (back-EMF $K_e v$ must remain below the available bus voltage). The feasibility of the profile should be validated against the structure's resonance and the guide system's speed rating. [Inference] The 125 m/s² requirement is aggressive and, in practice, would likely demand an optimized lightweight carriage and a counter-mass or heavy base.

**Strengths and Weaknesses**

- Strengths: highest speed and acceleration, very high precision with a good scale, no backlash, low wear, long strokes through modular tracks, high servo bandwidth, quiet operation (ironless).
- Weaknesses: high cost (magnets and scales), heat generation at the carriage, strong magnetic attraction (iron-core), cogging, no inherent holding force or self-locking, sensitivity to contamination by ferrous particles, and the need for linear encoders.

### 4. Linear Actuators

**Overview**

A linear actuator is a packaged unit combining a prime mover, a transmission or working medium, a guide or rod, and often sensors, in a single mountable product. This category includes electromechanical, pneumatic, and hydraulic devices.

**4.1 Electromechanical Linear Actuators**

These integrate a motor (stepper, brushed DC, or brushless servo) with a lead screw, ball screw, belt, or rack-and-pinion mechanism.

| Variant | Mechanism | Characteristics |
| --- | --- | --- |
| Lead-screw (ACME) actuator | Sliding nut on a trapezoidal screw | Low cost, often self-locking at low leads, lower efficiency (roughly 30 to 60%), quiet, lower duty cycle |
| Ball-screw actuator | Recirculating ball nut | High efficiency, high thrust, precise, usually backdrivable |
| Roller-screw actuator | Planetary rollers instead of balls | Highest thrust, shock tolerance, and life, higher cost |
| Belt-driven actuator | Toothed belt and carriage on a profile | Long stroke, high speed, moderate accuracy, low stiffness |
| Rack-and-pinion actuator | Gear on a toothed rack | Long stroke, high force, backlash must be managed |
| Rod-style / rodless | Thrust tube or profile with slider | Rod-style for direct thrust, rodless for compact length |
| Tubular linear motor actuator | Direct-drive tubular motor | High dynamics, no mechanical transmission |

Key design points:

- Self-locking: lead screws with a low lead angle can hold a load without power when the friction angle exceeds the lead angle. This depends on lubrication, vibration, and wear, so it should not be relied on as the only safety mechanism. [Inference] Vibration can cause creeping of self-locking screws, so a brake is recommended for safety-critical vertical loads.
- Stepper-driven actuators: open-loop operation is simple and cost-effective, but the motor can lose steps if the load exceeds the torque margin at a given speed. Closed-loop steppers or servo-driven units provide step-loss protection and higher efficiency.
- Efficiency and duty cycle: sliding screws heat up and wear faster, so they are rated for a limited duty cycle (often 25% or lower for some designs).
- Position feedback: potentiometers, Hall sensors, encoders, and limit switches are integrated into many units.
- Lead-screw efficiency relationship (for a power screw with lead angle $\lambda$ and friction angle $\phi$):

$$\eta = \frac{\tan \lambda}{\tan(\lambda + \phi)}$$

with $\phi = \arctan\mu$. Self-locking occurs when $\lambda < \phi$, which implies $\eta < 50\%$.

**4.2 Pneumatic Actuators**

Compressed air acts on a piston in a cylinder. Characteristics include:

- Low cost, simple, high speed, high power-to-weight ratio at the actuator, clean and explosion-safe in certain environments.
- Force: $F = P A$ (with $P$ gauge pressure and $A$ piston area), minus friction. For example, a 40 mm bore at 6 bar gauge: $A = \pi (0.020)^2 = 1.257 \times 10^{-3}$ m², $F = 6 \times 10^5 \times 1.257 \times 10^{-3} \approx 754$ N (theoretical).
- Compressibility of air gives inherent compliance, which is useful for gripping and soft contact but limits stiffness and positioning accuracy. Servo-pneumatic systems with proportional valves and position feedback achieve intermediate positioning, though precision and bandwidth remain limited.
- Typical use: two-position (end-to-end) motion, grippers, clamps, pushers, and sorting. Cushioning and flow control manage end-of-stroke impact.
- Running cost: compressed-air generation is energy-inefficient, so total cost of ownership can exceed that of electric actuators over time. [Inference] Efficiency comparisons depend on the facility, air-leak rates, and duty cycle.

**4.3 Hydraulic Actuators**

Pressurized oil acts on a piston.

- Very high force density (tens to hundreds of kN from small cylinders), stiff because oil is nearly incompressible, and good for heavy payloads, construction and mining robots, and legged robots demanding high power density.
- Force: $F = P A$, with pressures commonly 100 to 350 bar (system-dependent). Servo-valve or proportional-valve control provides precise force and position.
- Requires a hydraulic power unit (pump, reservoir, filtration, cooling), plumbing, and maintenance, and has risks of leakage, noise, and heat.
- Electro-hydrostatic actuators (EHA) combine a local electric pump and cylinder in a closed circuit, reducing plumbing and used in aerospace. [Inference] Adoption in robotics is growing but remains specialized.

**Comparison of Actuator Media**

| Property | Electromechanical | Pneumatic | Hydraulic |
| --- | --- | --- | --- |
| Force density | Moderate to high | Low to moderate | Very high |
| Controllability | Excellent | Limited | Very good (servo-valve) |
| Positioning accuracy | High | Low to moderate | Moderate to high |
| Energy efficiency | High | Low | Moderate |
| Infrastructure | Electrical supply | Compressed air | Hydraulic power unit |
| Compliance | Low (can be added) | Inherently compliant | Low (stiff) |
| Cleanliness | Clean | Clean (exhaust air) | Leak risk |

**Example: Selecting an Actuator for a Vertical Lifting Axis**

Requirement: lift a 15 kg payload 300 mm vertically in 1 s, with positioning accuracy of 0.1 mm and safe holding on power loss.

1. Force: with peak acceleration of, for example, 2 m/s², $F = m(g + a) = 15 \times (9.81 + 2) \approx 177$ N.
2. Option A: ball-screw actuator with a servo motor and a spring-applied holding brake, giving high accuracy and efficiency, with the brake handling power loss.
3. Option B: lead-screw actuator with a stepper motor, which is lower cost and self-locking at low leads, but the efficiency, duty cycle, and the accuracy over life must be checked.
4. Option C: pneumatic cylinder, which is quick and cheap, but 0.1 mm positioning requires servo-pneumatic control and a lock cylinder for holding, and so it is less suitable.

**Conclusion**: Option A best satisfies accuracy, efficiency, and safety, while Option B is a lower-cost alternative when duty cycle is light and brake-backed safety is added.

### 5. Selection and System Integration

**Key Points**

- Step 1: define the motion profile (stroke, velocity, acceleration, dwell, cycle time) and compute the peak and RMS force, including gravity and process loads.
- Step 2: pick the technology by priority: speed and precision favor linear motors, force and stiffness at moderate cost favor ball screws, simplicity and compliance favor pneumatics, and extreme force favors hydraulics.
- Step 3: check mechanical limits, including critical speed, buckling, DN value, life ($L_{10}$), and permissible loads on the guides.
- Step 4: verify thermal behavior using RMS thrust or torque, duty cycle, and ambient conditions.
- Step 5: choose feedback (rotary encoder, linear scale, dual-loop), and plan for commissioning (commutation, tuning, homing).
- Step 6: design safety functions, including brakes for vertical axes, hard stops, limit switches, safe torque off, and force limiting for collaborative operation.

Rough decision matrix:

| Priority | Suggested Option |
| --- | --- |
| Highest speed and acceleration, nanometer-level precision | Linear motor (ironless or slotless) |
| High thrust and good stiffness at moderate cost | Ball screw |
| Very high thrust, shock loads, long life | Roller screw or hydraulic |
| Low cost, light duty, self-locking holding | Lead-screw actuator |
| Simple two-position, compliant gripping | Pneumatic cylinder |
| Long stroke, moderate accuracy | Belt-driven axis or rack-and-pinion |

**Dual-Loop and Semi-Closed Control with Ball Screws**

- Semi-closed loop (motor encoder only): the controller sees motor angle, so errors from screw lead error, thermal growth, and torsional or axial compliance are invisible.
- Full-closed loop (linear scale on the carriage): the controller measures the actual load position and compensates for lead error and thermal expansion, at the cost of potential stability issues, because mechanical compliance enters the loop. Dual-loop designs use the motor encoder for the fast inner loop and the linear scale for the slow outer loop to retain both stability and accuracy.

```mermaid
flowchart TD
    A[Define motion profile and loads] --> B{Required speed and accuracy}
    B -->|Very high speed, nm precision| C[Linear motor]
    B -->|High thrust, moderate speed| D[Ball screw or roller screw]
    B -->|Extreme force| E[Hydraulic actuator]
    B -->|Simple, low cost| F[Lead screw or pneumatic]
    C --> G[Check cooling, guides, reaction forces]
    D --> H[Check critical speed, buckling, life, thermal growth]
    E --> I[Check power unit, leakage, servo valve]
    F --> J[Check duty cycle, holding, accuracy]
    G --> K[Select feedback, drive, safety functions]
    H --> K
    I --> K
    J --> K
```

### 6. Common Pitfalls

- Selecting a ball screw by static load alone, and overlooking critical speed, buckling, and life limits for long or fast axes.
- Ignoring axial stiffness of supports, couplings, and housings, which often dominates the total stiffness.
- Underestimating thermal growth in screws, which can shift position by tens of micrometers per degree-meter, and ignoring it in precision axes. [Inference] Steel's expansion coefficient is roughly 11 to 12 µm/m/°C, so a 1 m screw warming by 5 °C grows by about 55 to 60 µm.
- Over-preloading screws, which raises friction, heat, and wear.
- Omitting a brake or counterbalance on vertical axes that use backdrivable ball screws or linear motors.
- Neglecting the attractive force of iron-core linear motors in guide and structure sizing.
- Underestimating heat flow from linear motor forcers into the machine structure and process.
- Using open-loop steppers without checking torque margin at speed, causing lost steps.
- Treating pneumatic compliance as precision positioning ability.
- Ignoring contamination, with chips, dust, and ferrous particles harming screws, scales, and magnet tracks, and not providing bellows, wipers, or covers.
- Behavior, ratings, and life estimates vary with manufacturer, lubrication, temperature, mounting, and operating conditions, so always confirm with datasheets and, where possible, bench testing.

**Related Topics**

- Linear guides, crossed-roller bearings, and air bearings
- Roller screws and planetary roller screw design
- Rack-and-pinion drives and backlash elimination
- Servo motor sizing, inertia matching, and thermal derating
- Servo tuning, feedforward, and notch filtering for axis resonance
- Thermal error compensation and laser interferometer calibration
- Gantry synchronization and dual-drive axis control
- Voice coil actuators, piezo stages, and nanopositioning
- Servo-pneumatic and electro-hydrostatic actuation
- Safety functions for vertical axes (STO, SBC, brakes, counterbalance)