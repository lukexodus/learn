## Brakes, Clutches and Holding Systems


### Overview

Brakes, clutches, and holding systems control the transfer, interruption, and retention of mechanical energy in robotic and automated machines. A **brake** dissipates kinetic energy or holds a load stationary. A **clutch** selectively couples or decouples two rotating elements, and may also limit transmitted torque. A **holding system** is any mechanism (a brake, a self-locking transmission, a mechanical lock, or an actively controlled actuator) that keeps an axis in position when the drive is not producing torque.

In robotics, these devices are central to functional safety, energy efficiency, and system architecture. A vertical axis such as a robot shoulder or a Z-axis must not fall when power is removed. A collaborative robot must stop predictably. A series-elastic or variable-stiffness actuator may use a clutch to store energy or change stiffness.

**Key Points**

- Brakes are classified by function: **holding (parking)** brakes are intended to hold a stationary load, while **dynamic (service)** brakes are designed to decelerate a moving load. Using a holding brake for repeated dynamic stops accelerates wear and may exceed its rating.
- Most servo-motor brakes are **power-off (spring-applied, electrically released)**, so loss of power results in the brake engaging. This is the fail-safe default for gravity-loaded axes.
- Clutches serve three roles: engagement/disengagement, torque limiting (overload protection), and mode switching in hybrid or compliant drives.
- A brake's torque rating is specified at the brake shaft. The effective torque at the load is multiplied or divided by the transmission ratio and affected by efficiency.
- Brake and clutch behavior depends on friction coefficients, temperature, wear, contamination, and engagement history, so published values are nominal and vary by manufacturer and conditions.

### Fundamental Physics

#### Friction Torque

For a friction device with normal clamping force $F_n$, friction coefficient $\mu$, and effective friction radius $r_m$, the transmitted torque is:

$$T = n \cdot \mu \cdot F_n \cdot r_m$$

where $n$ is the number of friction surface pairs.

For an annular friction face with outer radius $r_o$ and inner radius $r_i$, the effective radius depends on the wear assumption:

- **Uniform pressure**: $r_m = \dfrac{2}{3}\cdot\dfrac{r_o^3 - r_i^3}{r_o^2 - r_i^2}$
- **Uniform wear**: $r_m = \dfrac{r_o + r_i}{2}$

The uniform-wear assumption is generally used for design of worn-in clutches and brakes because it yields a conservative torque estimate relative to the uniform-pressure case.

#### Stopping Dynamics

For a rotating system with total reflected inertia $J$ (motor, brake hub, transmission, and load reflected to the brake shaft), initial angular velocity $\omega_0$, braking torque $T_b$, and opposing load torque $T_L$ (positive when it assists deceleration):

$$t_{stop} = \frac{J\,\omega_0}{T_b + T_L}$$

The stopping angle is:

$$\theta_{stop} = \frac{J\,\omega_0^2}{2\,(T_b + T_L)}$$

For a vertical axis moving downward, gravity opposes deceleration, so the sign of $T_L$ becomes negative:

$$t_{stop} = \frac{J\,\omega_0}{T_b - T_{gravity}}$$

This is why the brake must be sized for the worst-case direction, which is typically downward motion with the maximum payload.

#### Reflected Inertia and Load Torque

For a transmission with ratio $N$ (motor speed divided by load speed) and efficiency $\eta$:

$$J_{reflected} = \frac{J_{load}}{N^2}$$



$$T_{motor-side} = \frac{T_{load}}{N\,\eta}$$

Because a brake mounted on the motor shaft sees load torque divided by the ratio, motor-side brakes can be small even on high-torque joints. However, the brake then depends on the integrity of the entire transmission between the brake and the load, since a failure in the gearbox bypasses the brake.

#### Energy Dissipation

Kinetic energy that must be absorbed in a stop:

$$E = \frac{1}{2} J\,\omega_0^2$$

Thermal rise in the friction components, assuming adiabatic absorption over a single stop:

$$\Delta T = \frac{E}{m\,c_p}$$

where $m$ is the mass of the heat-absorbing components and $c_p$ is their specific heat. For repeated stops, the average power dissipated must be dissipated by conduction, convection, and radiation. Manufacturers specify maximum energy per engagement and maximum average power; both must be checked.

#### Sizing Procedure Summary

1. Compute the maximum static holding torque including payload, gravity, process forces, and a safety factor.
2. Compute the dynamic stopping requirement (stopping time or distance, stopping energy).
3. Reflect all torques and inertias to the brake shaft.
4. Select the brake with a rated torque above the larger of the two requirements, with a margin accounting for friction coefficient scatter and wear.
5. Verify energy per stop, repetition rate, response time, and thermal capacity.
6. Verify mounting, backlash, and the load path between brake and load.

### Brake Types

#### Friction Brakes

**Spring-applied, electromagnetically released (power-off) brakes**

The most common brake in servo motors and robot joints. Springs press a friction disc between an armature plate and a mounting plate. When the coil is energized, magnetic flux pulls the armature against the spring force, releasing the disc.

- Fail-safe: engages on power loss.
- Typically intended for holding with limited emergency stops.
- Requires a controlled release voltage and often a reduced "hold" voltage (power-saving or PWM economizing) after release.
- Release time and engagement time are specified separately, and the engagement time is typically slower for DC-side switching than for AC-side or fast-quenched switching because of coil inductance.

**Permanent magnet brakes**

A permanent magnet holds the armature to the brake body to generate holding torque, and the coil, when energized, cancels the magnet flux to release. Compared with spring-applied designs, they can offer compact size and low release power, with no springs and typically low residual torque. Behavior depends on the design, and manufacturers publish specific characteristics.

**Power-on (electromagnetically applied) brakes**

Energizing the coil applies the brake. Used where brake action is intermittent or where fail-open behavior is acceptable (for example, a non-safety-critical axis or a dynamic service brake with an independent holding mechanism). Not suitable as the sole retention on gravity-loaded axes.

**Multi-disc brakes**

Multiple friction discs in parallel increase torque for a given diameter. Used in compact high-torque applications and sometimes in oil-bathed form for heat dissipation.

**Caliper and disc brakes**

A caliper clamps a disc, using hydraulic, pneumatic, spring, or electromechanical actuation. Used on large axes, gantries, linear axis rails (as rail clamps), and mobile robots.

**Drum and band brakes**

Less common in modern robotics. Present in some legacy or heavy-duty mechanisms.

**Electromechanical (EMB) and electro-hydraulic brakes**

Used in vehicles and larger mobile platforms, where actuated brake torque is modulated rather than binary.

#### Non-Friction Dynamic Braking

**Dynamic (resistive) braking**

The motor is operated as a generator and the energy is dissipated in a resistor connected across the drive's DC bus (via a brake chopper) or across motor windings. It slows the motor but cannot hold a stationary load, since it produces no torque at zero speed.

**Regenerative braking**

Energy returns to the DC bus or the mains (with a regenerative front end) or is stored in capacitors or batteries. Preferred in multi-axis systems where one axis's braking energy can supply another.

**Short-circuit braking (motor windings shorted)**

For permanent-magnet motors, shorting the phases produces braking torque proportional to speed, and it works without any control power. Torque falls to zero at standstill. It is sometimes used as an additional safe-stop layer. Peak currents and demagnetization risk must be checked against motor ratings.

**Eddy-current and hysteresis brakes**

Contactless brakes producing torque from induced currents or magnetic hysteresis. Hysteresis brakes provide controllable torque independent of speed and are used in tension control and test equipment. Neither can hold at standstill.

**Magnetic particle brakes and clutches**

A magnetic powder between rotor and stator forms chains under a magnetic field, giving torque that is approximately proportional to coil current. Used for tension control and smooth torque limiting.

#### Braking Methods Comparison

| Method | Holds at zero speed | Fail-safe when unpowered | Typical role |
| --- | --- | --- | --- |
| Spring-applied friction (power-off) | Yes | Yes | Holding, emergency stop |
| Permanent magnet friction | Yes | Yes (design-dependent) | Holding, compact joints |
| Power-on friction | Yes (while powered) | No | Service braking, non-critical axes |
| Dynamic / resistive braking | No | Not without control power | Deceleration |
| Regenerative braking | No | No | Energy recovery |
| Short-circuit braking (PM motors) | No | Yes (with passive wiring) | Auxiliary safe deceleration |
| Eddy-current / hysteresis | No | Varies | Torque control, loading |

### Brake Placement in a Drivetrain

```mermaid
flowchart LR
    M[Motor] --> B1[Motor-side Brake]
    B1 --> G[Gearbox / Transmission]
    G --> B2[Output-side Brake]
    B2 --> L[Load / Joint]
    E1[Motor Encoder] -.-> M
    E2[Output Encoder] -.-> L
```

**Motor-side (high-speed side) brake**

- Requires low torque because load torque is reduced by the gear ratio.
- Compact and common in servo motors.
- Dissipates more energy per stop at high speed.
- Does not protect against failures in the gearbox or couplings between brake and load.
- Backlash and compliance in the gearbox allow some load movement when the brake engages. This "brake sag" is significant for high-ratio, compliant transmissions (for example, strain wave gears).

**Output-side (low-speed side) brake**

- Requires high torque, so it is larger and heavier.
- Holds the load directly, independent of gearbox integrity.
- Can provide redundancy in safety-critical systems.
- Lower energy per stop because speed is low.

**Redundant dual brakes**

Two independent brakes (often one on the motor and one on the output) can satisfy safety requirements for suspended loads or hazardous environments. Common-cause failures (shared power supply, shared control signal, shared contamination) must be addressed in the design.

### Clutch Types

#### Friction Clutches

**Single- and multi-plate dry clutches**

Torque is controlled by clamping force. Used in engagement/disengagement and slip applications. Multi-plate designs increase torque in a small envelope.

**Wet clutches**

Plates run in oil for heat removal and smooth engagement. Common in heavy machinery and drives requiring frequent engagement.

**Electromagnetic (EM) clutches**

An electromagnet pulls an armature against a friction rotor. Fast, simple, and controllable through an electrical signal. Frequently paired with brakes in combined clutch-brake modules for rapid start-stop indexing.

**Magnetic particle and hysteresis clutches**

Provide smooth, controllable slip torque proportional to current, used for tension control and soft starting.

**Centrifugal clutches**

Engage automatically above a speed threshold. Used in simple drives and small engines.

#### Positive (Form-Locking) Clutches

**Dog (jaw) clutches and tooth clutches**

Transmit torque through mechanical engagement without slip. Engagement must be performed at low relative speed or with synchronization to avoid impact. They provide the highest torque density and no wear during transmission.

**Electromagnetic tooth clutches**

Combine electromagnetic actuation with tooth engagement, offering high torque, zero slip, and compact size. Some designs offer backlash-free engagement.

#### One-Way Clutches (Freewheels / Overrunning Clutches)

**Sprag clutches, roller clutches, and ratchet mechanisms**

Transmit torque in one rotational direction and free-wheel in the other. Applications include backstopping (preventing reverse rotation of conveyors and lifts), indexing, and overrunning protection in dual-drive systems.

**Backstop**

A special one-way clutch that blocks reverse rotation, holding a load against gravity without electrical power.

#### Torque Limiters (Safety Clutches)

Torque limiters disconnect or slip when torque exceeds a preset value. Types include:

- **Ball-detent torque limiters**: spring-loaded balls seat in detents and disengage on overload. They can be set to disengage fully (disconnect and require resetting) and offer precise trip torque.
- **Friction-based slip clutches**: continuously slip at the preset torque, absorbing overloads without disconnecting.
- **Shear-pin couplings**: sacrificial elements that break on overload (single-use).
- **Magnetic torque limiters**: contact-free, wear-free torque transmission through magnetic coupling, with slip beyond the rated torque, useful in sealed or clean environments.

In robots, torque limiters are used at joints and end effectors to prevent damage from collisions, to limit forces for human safety, and to protect gear trains. A friction torque limiter can introduce uncertainty into position accuracy (slip), so encoders on the output side are usually required to detect slip events.

#### Clutches in Robotics Architectures

- **Variable stiffness and series-elastic actuators**: clutches or locking mechanisms can engage or disengage springs to change effective stiffness or store and release energy.
- **Clutched parallel elastic actuators**: a spring in parallel with the motor carries a portion of the load during parts of the gait or cycle, reducing motor torque and power. Engagement is controlled by a clutch.
- **Exoskeletons and legged robots**: clutches allow passive energy-storing elements to be switched in or out at specific phases (for example, stance versus swing).
- **Multi-joint actuation**: a single motor can drive several joints sequentially through clutches, trading speed for fewer actuators.
- **Tool changers and quick-disconnect couplings**: mechanical locking systems that connect tools to the robot flange, which are holding systems in the broader sense.

### Holding Systems Beyond Brakes

#### Self-Locking Transmissions

Some mechanisms resist back-driving because of friction.

- **Worm gears**: self-locking occurs when the lead angle $\lambda$ is less than the friction angle $\phi = \arctan\mu$:

$$\tan\lambda < \mu \quad \Rightarrow \quad \text{self-locking (static condition)}$$

- **Lead screws and ACME screws**: similarly self-locking when the lead angle is below the friction angle. Ball screws are typically not self-locking.

Self-locking is a statically valid condition but is not a reliable safety mechanism: vibration can reduce effective friction and allow creep or back-driving, and the efficiency of self-locking systems is low (below 50 percent when the self-locking condition holds). Safety-critical lifts normally require a dedicated brake in addition to any self-locking behavior.

#### Backdrivability and Holding

A high-ratio, low-friction transmission is backdrivable: external load can rotate the motor. This is desirable for compliance and force sensing but means a holding mechanism is necessary for static retention. A non-backdrivable transmission holds without power but gives poor force transparency and shock tolerance.

#### Mechanical Locks and Pins

- **Locking pins and bolts**: solenoid, pneumatic, or motor-actuated pins engaging holes in a disc or ring. Provide positive, high-torque retention with discrete positions.
- **Ratchet and pawl mechanisms**: hold in discrete increments and prevent reverse motion.
- **Detent mechanisms**: spring-loaded ball or plunger positioning for repeatable index positions.
- **Wedge, cam, and toggle-lock mechanisms**: amplify clamping forces with self-holding behavior when geometry is past a dead-center point.

#### Linear Axis Clamping and Braking

- **Rail clamps**: spring-applied, pneumatically or hydraulically released clamps acting on profile rails or round rods. They hold vertical axes (gantry Z-axes) and provide emergency braking.
- **Rod locks**: clamp a cylinder rod or guide rod mechanically.
- **Pneumatic and hydraulic cylinder locks**: mechanical locks integrated in cylinders, engaging on loss of pressure.
- **Hydraulic holding with check valves and pilot-operated valves**: trapping fluid in a cylinder holds a load, though leakage and thermal expansion cause slow drift.

#### Counterbalance and Gravity Compensation

Reducing the static torque that a drive and its brake must resist is itself a holding strategy.

- **Spring counterbalance**: mechanical springs offset gravity torque on a link. A well-designed spring mechanism can nearly cancel the gravity load over a range of motion.
- **Gas springs and pneumatic balancers**: provide near-constant force for vertical loads.
- **Counterweights**: simple and robust but add mass and inertia.
- **Active gravity compensation**: the controller commands motor torque to cancel gravity, which draws continuous current and does not hold if power is lost.

Counterbalancing lowers motor peak torque, brake torque requirements, and energy consumption, but it changes failure behavior: if a spring breaks or a payload is released, the axis may accelerate unexpectedly.

#### Electrical Holding

- **Servo hold (position control at standstill)**: the drive actively maintains position using motor current. It provides stiffness and compensates for disturbances but consumes continuous power, generates heat, and relies on a functioning drive and control loop. It is not equivalent to a mechanical brake for functional safety.
- **Stepper motor holding torque**: steppers have a detent and holding torque when powered and a lower detent torque when unpowered. Holding at standstill uses full current unless reduced by the driver (current reduction at idle).

### Electrical Control of Brakes

#### Brake Drive Circuits

Electromagnetic brakes are driven by DC coils, typically 24 V DC in robotics. A rectifier is used when supplied from AC.

- **Over-excitation / economizing drivers**: apply a higher voltage briefly for fast release, then drop to a lower holding voltage to reduce heating.
- **Fast engagement**: switching the DC side with a suppression circuit that allows fast current decay shortens engagement time, while a free-wheeling diode slows decay and delays engagement. This trade-off affects stopping distance.

**Coil suppression**

Inductive turn-off generates voltage spikes that damage contacts and electronics. Suppression options include:

- Free-wheeling diode (slowest engagement, simplest).
- Zener-diode or diode-plus-Zener (faster decay).
- Varistor (voltage clamping).
- Bridge rectifier AC-side switching (slow when the DC coil collapses through the rectifier).

#### Sequencing Between Drive and Brake

A correct brake release and engagement sequence prevents load sag and wear.

**Release sequence**

1. Enable the drive and establish holding torque (apply torque matching the load).
2. Release the brake.
3. Wait for the specified brake release time.
4. Begin motion commands.

**Engage sequence**

1. Command zero velocity and decelerate under drive control.
2. Maintain holding torque.
3. Engage the brake.
4. Wait for the engagement time.
5. Disable the drive torque.

```mermaid
sequenceDiagram
    participant C as Motion Controller
    participant D as Servo Drive
    participant B as Brake
    participant A as Axis
    C->>D: Enable drive
    D->>A: Apply holding torque
    C->>B: Release command
    B-->>A: Brake released (after release time)
    C->>D: Start motion
    D->>A: Move
    C->>D: Stop at zero speed
    C->>B: Engage command
    B-->>A: Brake applied (after engagement time)
    C->>D: Disable drive
```

Releasing the brake without torque pre-load on a vertical axis can cause the load to drop momentarily. Disabling the drive before the brake has fully engaged also causes a drop. Many servo drives include a configurable brake-control function with delay parameters for both transitions.

#### Brake Wear and Run-In

- **Burnishing (bedding-in)**: new friction surfaces typically need run-in to reach the nominal torque. Initial torque may be lower than specified.
- **Wear**: the air gap grows as friction material wears. When it exceeds the permissible limit, the coil can no longer pull in the armature, or the torque drops. Some brakes allow air-gap adjustment, and others must be replaced.
- **Contamination**: oil, grease, or dust on friction surfaces reduces torque substantially and unpredictably.
- **Holding torque degradation**: repeated emergency stops and slip at the brake generate heat and glazing, reducing torque.

#### Brake Testing and Diagnostics

Regular testing verifies that the brake still holds its rated torque.

- **Brake holding test**: with the brake engaged and the drive applying a test torque (typically a defined fraction or multiple of the required holding torque), the encoder verifies the axis does not move beyond a small threshold.
- **Brake release verification**: current monitoring or a brake status feedback contact confirms the coil is energized and the brake is released.
- **Condition monitoring**: air-gap sensing, coil resistance and inductance trends, and engagement time trends.
- **Safety-related tests**: periodic proof tests are required by many safety standards for brakes used as safety devices, with intervals determined by risk assessment.

### Safety and Standards

- **Safe Brake Control (SBC)** and **Safe Brake Test (SBT)** are functions defined in drive safety standards. SBC provides a safe output to control the brake, and SBT verifies brake function periodically. Safety functions are defined in the IEC 61800-5-2 standard for adjustable-speed electrical power drive systems.
- **Functional safety standards** such as ISO 13849-1 (performance levels) and IEC 62061 / IEC 61508 (SIL) govern the design of safety-related control of brakes.
- **ISO 10218-1/-2** specify safety requirements for industrial robots, including requirements on stopping and holding of axes. **ISO/TS 15066** addresses collaborative robot operation.
- **Stop categories** (defined in IEC 60204-1): Category 0 is an uncontrolled stop by removing power immediately, Category 1 is a controlled stop with power available to achieve the stop and then power removal, and Category 2 is a controlled stop with power maintained. The brake engages on Category 0 and typically after standstill in Category 1.
- **Gravity-loaded axes** typically need a mechanical holding system whose failure modes are analyzed, with redundancy if required by the risk assessment.
- **Brake torque margin and safety factors**: practice varies, and manufacturers' recommendations and applicable standards must be followed [Unverified: specific required factors depend on the standard, application, and jurisdiction].

### Design Considerations in Robotic Joints

#### Compactness and Integration

Robot joint modules, especially those used in collaborative arms and humanoids, integrate a thin brake into the actuator housing between motor and gearbox or at the motor rear. Requirements include thin profile, low drag torque when released, low heat, and low noise. Permanent-magnet and compact spring-applied designs are common choices. Manufacturers publish specific series with data on torque, size, and release time.

#### Brake Drag and Residual Torque

When released, there should be no contact between the friction disc and the plates. Residual drag torque reduces efficiency and causes heating. Proper air-gap setting and flat, parallel mating surfaces are needed.

#### Backlash, Compliance, and Brake Sag

When a brake engages at the motor side of a compliant, backlashed gearbox, the load can still move by the amount of the gearbox windup and backlash. For precision assembly or surgical robots, the axis may need an output-side brake or brake engagement preceded by pre-loading in a consistent direction.

#### Noise, Vibration, and Engagement Shock

Spring-applied brakes engage with an audible click and a torque impulse that may excite vibration. Soft-engagement strategies (reducing velocity to zero before engagement and using damped designs) reduce shock loads on gears.

#### Thermal Limits

Repeated dynamic stops overheat a holding brake. Energy ratings (per stop and per hour) must be verified, and thermal models may be used for duty cycle design.

#### Environmental Factors

Temperature affects friction coefficient and coil resistance. Humidity, dust, oil mist, and washdown conditions require sealed, corrosion-resistant versions. Vacuum and cleanroom applications need low-outgassing, particle-controlled brakes.

### Clutch and Brake Design Equations

#### Torque Capacity with Safety Factor

$$T_{rated} \geq S_f \cdot T_{required}$$

with $S_f$ chosen according to duty, uncertainty of friction coefficient, shock loading, and applicable standards.

#### Slip Energy During Clutch Engagement

For engagement of a clutch between a driving inertia $J_1$ at speed $\omega_1$ and a driven inertia $J_2$ initially at rest, with constant clutch torque, the energy dissipated in the clutch is:

$$E_{slip} = \frac{1}{2}\cdot\frac{J_1 J_2}{J_1 + J_2}\,\omega_1^2$$

This holds when the driving speed stays constant or when the driving inertia is isolated, with the effective inertia ratio determining the loss. Where the driver is maintained at constant speed by a motor, additional energy is supplied by the motor during slip, and the clutch dissipates energy equal to the kinetic energy gained by the driven mass plus the additional work done against the relative slip. This simple expression applies to a free two-inertia system with no external torque [Unverified: applicability depends on the exact boundary conditions].

#### Engagement Time

For a clutch with torque $T_c$ accelerating a driven inertia $J_2$ against a load torque $T_L$:

$$t_{engage} = \frac{J_2\,\omega}{T_c - T_L}$$

Engagement torque must exceed the load torque or the driven mass will not accelerate.

#### Worked Example: Vertical Axis Brake Sizing

A vertical robot axis has a payload plus link mass producing a gravity torque of $T_g = 40\ \text{N·m}$ at the joint, a gear ratio $N = 100$, gearbox efficiency $\eta = 0.85$, and a motor-side brake.

- Required static brake torque at the motor side (when the load is holding, the gearbox is driven backward by load, so efficiency works in favor of holding):

$$T_{brake,min} = \frac{T_g \cdot \eta}{N} = \frac{40 \cdot 0.85}{100} = 0.34\ \text{N·m}$$

The back-driven efficiency reduces the torque seen at the brake, and using the more conservative expression without efficiency gives $0.40\ \text{N·m}$. Conservative design uses the latter. With a safety factor of 2: $T_{brake,rated} \approx 0.8\ \text{N·m}$.

- Dynamic check: motor speed $3000\ \text{rpm}$ gives $\omega_0 = 314.2\ \text{rad/s}$. Total reflected inertia $J = 1.5 \times 10^{-4}\ \text{kg·m}^2$. Downward stop with the brake engaged:

$$t_{stop} = \frac{J\,\omega_0}{T_b - T_{gravity,motor}} = \frac{1.5 \times 10^{-4}\cdot 314.2}{0.8 - 0.40} \approx 0.118\ \text{s}$$

- Stopping energy:

$$E = \tfrac{1}{2}(1.5 \times 10^{-4})(314.2)^2 \approx 7.4\ \text{J}$$

This must be compared with the brake's rated emergency-stop energy. A holding brake with a low per-stop energy rating may not survive repeated emergency stops from full speed [Unverified: actual ratings depend on the product]. If the brake is not rated for the stop, the drive must perform a controlled deceleration before engagement.

### Application Patterns

- **Vertical axes and robot shoulders**: power-off brake on motor, torque-sag consideration, controlled sequencing, periodic brake test.
- **Collaborative robot joints**: compact permanent-magnet or spring-applied brake, monitored release, and safe stop functions integrated in the drive.
- **Gantry Z-axes (ball screw)**: motor brake plus rail clamp or secondary brake because ball screws are not self-locking.
- **Mobile robots and AGVs**: parking brake on drive wheels, regenerative braking for service braking, and an independent emergency brake.
- **Indexing tables and press feeds**: clutch-brake units for rapid start/stop with defined positions.
- **Tension control and winding**: magnetic particle or hysteresis brakes and clutches.
- **Exoskeletons and prosthetics**: clutched elastic elements, one-way clutches, locking mechanisms for energy-efficient standing.
- **Overload protection of end effectors and tools**: breakaway couplings and torque limiters that disengage on collision.

### Troubleshooting

- **Axis drops at brake release**: drive torque not established before release, incorrect sequence timing, or insufficient brake release delay settings.
- **Brake does not release**: coil open circuit, supply voltage too low, excessive air gap from wear, or wiring fault.
- **Brake fails to hold**: contaminated or worn friction surface, torque degraded by repeated dynamic braking, insufficient run-in, or mismatched sizing.
- **Overheating coil**: continuous full voltage without economizing, high ambient temperature, or incorrect voltage.
- **Slow engagement and long stopping distance**: slow-decay suppression circuit (free-wheeling diode), AC-side switching, or high inductance coils.
- **Noise and chatter**: worn friction faces, loose mounting, or excessive air gap.
- **Position drift in hold**: brake slip, transmission creep, or hydraulic leakage in fluid-based holding.
- **Clutch slips unexpectedly**: friction surface wear, contamination, insufficient clamping force, or an overload beyond torque capacity.
- **Clutch drag when disengaged**: residual magnetism, air-gap issues, or viscous drag in wet designs.

Behavior varies by manufacturer, product series, and operating conditions. Consult the specific datasheet and installation manual for each component.

### Selection Checklist

- Required holding torque and safety factor.
- Required dynamic stopping torque, energy per stop, and stop frequency.
- Power-off versus power-on behavior and fail-safe requirement.
- Placement in the drivetrain (motor-side versus output-side) and impact on compliance.
- Voltage, current draw, release and engagement times.
- Size, mass, thickness, hollow-shaft compatibility, and mounting interface.
- Environmental ratings (temperature, ingress protection, washdown, vacuum, hazardous areas).
- Safety certification, diagnostics, brake testing support, and redundancy.
- Service life (number of engagements, wear limit), maintenance accessibility, and replacement strategy.
- Noise, vibration, and residual drag.

### Emerging Trends

- **Integrated brake and actuator modules** with embedded driver electronics, position sensing, and diagnostic data (current, temperature, engagement count) communicated over fieldbus.
- **Smart brakes with air-gap and torque sensing** to support predictive maintenance.
- **Electrically controllable clutches and variable-stiffness mechanisms** for energy-efficient legged robots and exoskeletons, including low-power clutch designs such as electroadhesive and electrostatic clutches [Unverified: maturity and commercial availability vary].
- **Magnetorheological (MR) and electrorheological (ER) clutches and brakes** providing continuously variable torque with fast response, studied for human-safe actuators [Unverified: performance and commercial adoption vary].
- **Backdrivable direct-drive and quasi-direct-drive joints** that rely on compact brakes only for static holding.
- **Safety-rated integrated brake control** in servo drives with safe brake test automation.

### Conclusion

Brakes, clutches, and holding systems determine whether a robotic machine is safe, efficient, and controllable. A well-engineered system selects the correct device for each role (holding, dynamic stopping, torque limiting, or mode switching), sizes it from static and dynamic torque, energy, and thermal requirements, positions it appropriately in the drivetrain, sequences it correctly with the drive, and verifies its health through testing and diagnostics. For gravity-loaded and safety-critical axes, a fail-safe mechanical holding element, supported by redundancy and periodic proof testing as the risk assessment demands, is the foundation of safe design.

**Related Topics**

- Safe torque off (STO), safe brake control (SBC), and drive-integrated safety functions
- Functional safety design with ISO 13849-1 and IEC 62061
- Series elastic actuators and variable stiffness actuators
- Clutched parallel elastic actuators for legged locomotion
- Torque limiting and collision protection for robot end effectors
- Magnetorheological and electroadhesive clutches
- Gearbox selection: strain wave, cycloidal, and planetary transmissions
- Gravity compensation mechanisms and counterbalance design
- Regenerative drives, DC-bus management, and braking resistors
- Predictive maintenance and condition monitoring of electromechanical brakes