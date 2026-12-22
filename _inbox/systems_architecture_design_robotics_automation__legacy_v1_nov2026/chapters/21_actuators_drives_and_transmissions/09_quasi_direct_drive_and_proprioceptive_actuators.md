## Quasi Direct Drive and Proprioceptive Actuators


Quasi-Direct-Drive (QDD) actuators pair a high-torque-density motor with a low-ratio transmission (typically about 6:1 to 10:1) so that the joint stays highly backdrivable, has low reflected inertia, and can estimate its own output torque from motor current. Proprioceptive actuators (PA) are the design philosophy built on this property: the actuator "feels" contact through its own motor signals, so no dedicated torque sensor is needed. In Systems Architecture & Design for Robotics & Automation, QDD/PA joints dominate dynamic legged robots, agile manipulators, and research platforms where transparency, impact tolerance, and high control bandwidth matter more than raw positioning stiffness.

### 1. Fundamentals and Motivation

**Key Points**

- Reflected inertia: a rotor of inertia $J_m$ behind a reduction of ratio $N$ appears at the output as $N^2 J_m$. High ratios (harmonic or cycloidal drives at 50:1 to 100:1 or more) therefore make a joint inertially heavy and hard to backdrive, so contact forces cannot move the joint and are not visible to the motor.
- Output impedance: the apparent mass at the output is approximately $N^2 J_m$ (plus link inertia), and the apparent friction is the motor and gearbox friction reflected through $N$. Lowering $N$ reduces both.
- Torque transparency: with low $N$ and low-friction gearing, the output torque is well approximated by the motor torque:

$$\tau_{out} \approx \eta\,N\,K_t\,i_q - J_{eff}\ddot{\theta}_{out} - \tau_{friction}$$

where $K_t$ is the motor torque constant, $i_q$ is the quadrature (torque-producing) current, and $\eta$ is efficiency. In a PA, the controller treats $N K_t i_q$ as the torque estimate.

- Impact tolerance: a low-ratio gear train suffers smaller shock torques at the tooth mesh, since the output can be pushed back (backdriven) and the energy absorbed by the motor inertia and controller rather than transmitted as a stiff load path.
- Because force control is performed by current control at the motor, the torque loop bandwidth can reach hundreds of hertz, far above that of series elastic joints, which are limited by spring-motor resonance.

**Definitions**

| Term | Meaning |
| --- | --- |
| Direct drive (DD) | Motor connected directly to the load, ratio 1:1, no transmission |
| Quasi-direct drive (QDD) | Low-ratio transmission (commonly 4:1 to 10:1) retaining backdrivability |
| Proprioceptive actuator (PA) | Actuator whose joint torque and contact are inferred from motor current and encoder, with no dedicated force sensor |
| Backdrivability | Ease with which output motion or torque drives the input |
| Transparency | How faithfully the output reproduces the commanded torque, with minimal friction and inertia distortion |
| Torque density | Continuous output torque per unit mass, in Nm/kg |

### 2. Torque, Speed, and the Motor Choice

The core design trade-off is that low gear ratio sacrifices torque multiplication, so the motor itself must supply high torque at moderate speed. This favors specific motor types.

**Key Points**

- Motor type: high-pole-count, outrunner-style or frameless permanent-magnet synchronous motors (PMSM, also called brushless DC with field-oriented control) have high torque density at low speed. Large-diameter, short-axial-length ("pancake") rotors give a large air-gap radius and thus high torque for a given mass.
- Torque scales with air-gap radius squared times stack length. Doubling the rotor radius at constant length roughly quadruples the torque, which is why wide, flat motors are preferred.
- The key figure of merit is the motor constant:

$$K_m = \frac{K_t}{\sqrt{R}} \quad [\text{Nm}/\sqrt{\text{W}}]$$

A larger $K_m$ yields more torque per unit of resistive heat. Copper loss is:

$$P_{loss} = i^2 R = \left(\frac{\tau_m}{K_t}\right)^2 R = \frac{\tau_m^2}{K_m^2}$$

- Because QDD must produce torque by current rather than gearing, resistive losses at stall or low speed are high. A joint holding a static load (for example, a standing legged robot's knee) dissipates $\tau^2/K_m^2$ of heat while doing no mechanical work, so thermal management is a primary constraint.
- Gear-ratio selection: the effect of ratio on required motor torque and heat is quadratic. For fixed output torque $\tau_{out}$, motor torque is $\tau_m = \tau_{out}/(\eta N)$, so loss scales as $1/N^2$. Raising $N$ from 6 to 12 reduces static heating by about a factor of four (at the cost of increased reflected inertia and decreased backdrivability).

**Choosing the Ratio**

A common heuristic is to match reflected motor inertia to the link inertia for peak acceleration, $N_{opt} = \sqrt{J_{load}/J_m}$. For legged and manipulation tasks, designers often pick a ratio below this optimum to keep the actuator transparent, accepting reduced peak acceleration for lower impedance. [Inference] The best ratio depends on gait, payload, and thermal budget, and is typically found by simulating a representative duty cycle.

**Example: Static Heating at Different Ratios**

Given: required holding torque 30 Nm, motor constant $K_m = 0.20$ Nm/√W, efficiency $\eta = 0.9$.

1. At $N = 6$: $\tau_m = \dfrac{30}{0.9 \times 6} = 5.56$ Nm, so $P_{loss} = \dfrac{5.56^2}{0.20^2} \approx 773$ W.
2. At $N = 9$: $\tau_m = \dfrac{30}{0.9 \times 9} = 3.70$ Nm, so $P_{loss} = \dfrac{3.70^2}{0.04} \approx 342$ W.
3. At $N = 15$: $\tau_m = \dfrac{30}{0.9 \times 15} = 2.22$ Nm, so $P_{loss} \approx 123$ W.

**Conclusion**: sustained holding at low ratios is thermally severe, so designs either pick a higher ratio, add a brake or parallel elastic element to carry static load, or restrict the pose set that requires large static torque. These figures are idealized and ignore saturation of the motor and thermal limits of the windings.

### 3. Architecture of a Proprioceptive Actuator

```mermaid
flowchart LR
    CTRL[Joint controller] --> FOC[FOC current loop]
    FOC --> INV[Inverter / motor driver]
    INV --> MOT[Outrunner or frameless PMSM]
    MOT --> RED[Low-ratio reducer, 6:1 to 10:1]
    RED --> OUT[Output flange / link]
    ENC[Motor encoder] --> CTRL
    MOT --- ENC
    CUR[Phase current sensing] --> FOC
    INV --- CUR
    OUT -. contact torque, backdrive .-> RED
```

**Core Components**

| Component | Role | Design Notes |
| --- | --- | --- |
| Rotor/stator (PMSM) | Torque production | High pole count, large air-gap radius, low cogging, high $K_m$ |
| Low-ratio reducer | Torque multiplication, small inertia increase | Planetary (most common), cycloidal, or belt; low friction and low backlash |
| Motor encoder | Rotor angle for commutation and position/velocity | High-resolution magnetic or optical, ideally with low latency |
| Output encoder (optional) | Direct joint angle, absolute position, backlash detection | Often added for absolute referencing or dual-loop control |
| Current sensors | Phase currents for torque estimation and FOC | Accuracy and bandwidth directly set torque transparency |
| Driver (inverter) | Three-phase switching, current regulation | High switching frequency (for example, 20 to 40 kHz), low-latency loop |
| Thermal sensing | Winding or housing temperature | Needed for derating and for temperature-dependent $K_t$ |
| Housing and bearings | Structure and load path | Integrated output bearings (cross-roller) handle moment loads |

**Transmission Choices for QDD**

- Single-stage planetary: most widely used because it offers 3:1 to 10:1 in one stage, coaxial layout, and good efficiency. Spur gears are common, and helical gears are used where noise matters. Gear-tooth friction is the main source of nonlinearity.
- Compound planetary: gives higher ratio in a compact stage while remaining relatively backdrivable.
- Cycloidal (low ratio) and belt or cable stages: used where lower noise or lower friction is needed, with the trade-off of added size or reduced stiffness.
- Gear material: steel for strength, with plastics (for example, nylon or polyoxymethylene) sometimes used in low-torque or low-cost designs for noise and weight, at the cost of strength and wear. [Inference] Material choice affects efficiency and life, which should be verified through testing.

### 4. Field-Oriented Control and Torque Estimation

A PMSM is typically driven using field-oriented control (FOC), which transforms the three-phase currents into a rotating $d$–$q$ frame aligned with the rotor flux.

**Clarke and Park Transforms**

$$\begin{bmatrix} i_\alpha \\ i_\beta \end{bmatrix} = \begin{bmatrix} 1 & 0 & 0 \\ 0 & \tfrac{1}{\sqrt{3}} & -\tfrac{1}{\sqrt{3}} \end{bmatrix}\begin{bmatrix} i_a \\ i_b \\ i_c \end{bmatrix}$$



$$\begin{bmatrix} i_d \\ i_q \end{bmatrix} = \begin{bmatrix} \cos\theta_e & \sin\theta_e \\ -\sin\theta_e & \cos\theta_e \end{bmatrix}\begin{bmatrix} i_\alpha \\ i_\beta \end{bmatrix}$$

where $\theta_e = p\,\theta_m$ is the electrical angle, with $p$ the number of pole pairs and $\theta_m$ the mechanical angle. The Clarke form above is the amplitude-invariant version for a balanced system.

**Key Points**

- Torque production: for a surface-mounted PMSM, electromagnetic torque is:

$$\tau_m = \frac{3}{2}\,p\,\lambda_{pm}\,i_q = K_t\,i_q$$

with $\lambda_{pm}$ the permanent-magnet flux linkage. The $d$-axis current is normally held at zero (except for field weakening at high speed). Here $K_t$ is expressed in the amplitude-invariant convention used above.

- Current loops: PI regulators on $i_d$ and $i_q$ run at the inverter's switching or sampling rate, typically 10 to 40 kHz, and produce voltage commands $v_d, v_q$ that are converted to PWM by space-vector modulation.
- Voltage limit and speed: back-EMF grows with speed ($e = K_e\,\omega_m$), and torque is available only while the supply voltage can overcome it, so the usable torque-speed envelope shrinks at high speed. Field weakening (negative $i_d$) extends speed range at the cost of efficiency.
- Torque estimate: the joint output torque estimate is:

$$\hat{\tau}_{out} = N\,\eta\,K_t\,i_q$$

Inaccuracies arise from $K_t$ variation with temperature (magnet flux drops as magnets warm), current-sensor offset and gain error, saturation of the stator iron, gearbox friction, and unmodeled dynamics. A calibrated friction model improves estimates.

- Friction compensation: model gear and bearing friction (Coulomb, viscous, Stribeck) and add a feedforward to correct the torque estimate. A simple form:

$$\tau_{fric} = \tau_c\,\text{sgn}(\dot{\theta}) + b\,\dot{\theta}$$

- Because the estimate is based on current, the torque control bandwidth is bounded by the current-loop bandwidth, which is typically in the kilohertz range and so sits well above the position and impedance loops.

### 5. Impedance Control and Transparency

PA joints realize compliance through active impedance control, relying on high torque bandwidth and low intrinsic impedance.

**Joint-Level Impedance (Virtual Spring-Damper)**

$$\tau_{cmd} = K_p(\theta_{des} - \theta) + K_d(\dot{\theta}_{des} - \dot{\theta}) + \tau_{ff}$$

where $K_p$ and $K_d$ are the virtual stiffness and damping, and $\tau_{ff}$ is a feedforward torque (gravity, inertial, or model-based terms). The commanded joint torque is converted to motor current as:

$$i_{q,cmd} = \frac{\tau_{cmd}}{N\,\eta\,K_t}$$

**Key Points**

- Many QDD systems execute this loop directly in the motor driver at 1 to 10 kHz or more, with reference positions, velocities, and feedforward torques sent from a higher-level controller at a slower rate (for example, 200 Hz to 1 kHz). This "MIT-style" command packet (position, velocity, $K_p$, $K_d$, feedforward torque) is common. [Inference] Exact command formats vary by driver firmware.
- Stability: the digital loop delay and sensor quantization limit the maximum stable $K_p$ and $K_d$. A rough guide is that the impedance loop must be well below the sampling rate and the current-loop bandwidth. Excess gain produces high-frequency oscillation.
- Whole-body and operational-space control: QDD joints suit whole-body controllers (for legged robots) because the commanded joint torques are realized with minimal distortion.
- Force control without a force sensor: the torque estimate is used for contact detection, force regulation, and payload estimation, and a disturbance observer improves robustness to friction and modeling error.

**Disturbance Observer (DOB) for Contact Estimation**

A momentum-based observer estimates external joint torque without differentiating velocity. For generalized momentum $p = M(q)\dot{q}$ with dynamics:

$$\dot{p} = \tau + C^T(q,\dot{q})\dot{q} - g(q) + \tau_{ext}$$

the observer is:

$$\hat{\tau}_{ext}(t) = K_O\left[p(t) - \int_0^t \left(\tau + C^T\dot{q} - g + \hat{\tau}_{ext}\right) ds\right]$$

where $K_O > 0$ is the observer gain, and the estimate behaves as a first-order low-pass of the true external torque, $\dot{\hat{\tau}}_{ext} = K_O(\tau_{ext} - \hat{\tau}_{ext})$. [Inference] Accuracy depends on model fidelity (inertia, friction, gravity) and current-sensing quality.

**Example: Virtual Spring Rendering**

Given: virtual stiffness $K_p = 20$ Nm/rad, damping $K_d = 0.5$ Nm·s/rad, a position error of 0.1 rad, velocity error of $-0.2$ rad/s, gear ratio $N = 9$, efficiency $\eta = 0.9$, torque constant $K_t = 0.1$ Nm/A.

1. Commanded joint torque: $\tau_{cmd} = 20(0.1) + 0.5(-0.2) = 2.0 - 0.1 = 1.9$ Nm.
2. Required motor current: $i_{q,cmd} = \dfrac{1.9}{9 \times 0.9 \times 0.1} = \dfrac{1.9}{0.81} \approx 2.35$ A.

**Output**

A $q$-axis current reference of about 2.35 A, which the current loop tracks. The joint then behaves like a spring of 20 Nm/rad about the desired position within the bandwidth of the loops.

### 6. Comparison with Other Actuation Architectures

| Property | High-ratio geared (harmonic/cycloidal) | Series elastic (SEA) | QDD / PA | Direct drive |
| --- | --- | --- | --- | --- |
| Gear ratio | 30:1 to 160:1+ | Any | ~4:1 to 10:1 | 1:1 |
| Reflected inertia ($N^2 J_m$) | High | High (isolated by spring) | Low | Lowest |
| Backdrivability | Poor | Good at output (spring) | Good | Excellent |
| Torque sensing | Dedicated sensor or poor current estimate | Spring deflection | Motor current | Motor current |
| Force-control bandwidth | Limited by sensing | Limited by spring resonance | High | Highest |
| Positioning stiffness | High | Low to moderate | Moderate (via control gains) | Moderate (via control gains) |
| Torque density | High | Moderate | Moderate | Low (needs large motor) |
| Static holding efficiency | Good (high ratio) | Good | Poor (high $I^2R$) | Poorest |
| Impact tolerance | Poor | Good | Good | Good (no gear to damage) |
| Cost and complexity | High | High | Low to moderate | Moderate to high |

[Inference] Ratings are qualitative. Actual performance depends on the specific design, motor selection, and control implementation.

### 7. Design Procedure

**Key Points**

- Step 1: derive joint requirements from the task, including peak torque, continuous (RMS) torque, peak speed, and impact or collision loads.
- Step 2: choose a gear ratio balancing thermal limits (favoring higher $N$) against transparency and impact response (favoring lower $N$). Evaluate the $N^2 J_m$ output inertia against the link inertia.
- Step 3: select a motor with high $K_m$ and sufficient continuous torque at the chosen ratio, ensuring the speed and back-EMF margins fit the supply voltage.
- Step 4: select the transmission type, tooth profile, backlash, and efficiency, with attention to noise and shock loading of the first (high-speed) stage.
- Step 5: choose sensing, including encoder resolution (torque estimation needs good velocity and position data), current sensing accuracy, and temperature sensors.
- Step 6: design the thermal path. Winding heat must conduct to the housing and then to a heat sink or airflow, and thermal derating should be modeled.
- Step 7: design the driver and communication, including a low-latency fieldbus (for example CAN, CAN-FD, or EtherCAT) and a driver able to run the current and impedance loops at the required rate.
- Step 8: calibrate $K_t$, friction, current offsets, and encoder alignment, then validate torque estimation against a reference torque sensor on a test bench.

**Calibration Items**

| Item | Method |
| --- | --- |
| Encoder-to-electrical angle offset | Align rotor to a known $d$-axis position and record the offset |
| Current sensor offset and gain | Zero-current measurement and comparison to a reference ammeter |
| Torque constant $K_t$ | Apply known loads or use a torque sensor, across current and temperature |
| Friction map | Slow and fast constant-velocity sweeps in both directions |
| Backlash and compliance | Dither or torque ramp at locked output, measure angular deflection |
| Thermal model | Step-power tests with embedded temperature sensing |

**Example: Quick Torque-Density Comparison**

Given: a QDD actuator of mass 0.55 kg delivering 18 Nm peak and 6 Nm continuous at the output, and a harmonic-drive joint of mass 0.9 kg delivering 35 Nm peak and 18 Nm continuous.

1. QDD: peak $18/0.55 \approx 32.7$ Nm/kg, continuous $6/0.55 \approx 10.9$ Nm/kg.
2. Harmonic: peak $35/0.9 \approx 38.9$ Nm/kg, continuous $18/0.9 = 20$ Nm/kg.

**Conclusion**: the harmonic joint has higher continuous torque density, while the QDD joint offers far lower reflected inertia and transparency. The numbers are illustrative, not vendor data.

### 8. Applications

| Application | Why QDD/PA fits |
| --- | --- |
| Quadruped and biped legged robots | High-bandwidth torque control, impact absorption on landing, force-sensor-free contact detection |
| Dynamic manipulators and robotic hands | Low-impedance, safe interaction, fast reaction to contact |
| Exoskeletons and wearable robots | Transparent behavior when the user drives the joint, controllable assistance |
| Haptic devices and teleoperation | Accurate force rendering and low friction |
| Research platforms and low-cost robot arms | Simple mechanics, open-source drivers, easy to modify |
| Humanoid joints needing agility | Fast torque response, agile balance control |

[Inference] Many commercial legged robots use actuators in this family, though specific ratios and designs vary across products and are not always fully documented.

### 9. Limitations and Mitigations

- Thermal limits: holding torque is expensive, so use parallel elasticity, mechanical brakes, or pose planning to unload joints. Add active cooling where the duty cycle demands it.
- Lower peak torque for the same mass compared with high-ratio gearing: use larger motors, multi-stage compound planetary reducers, or accept the lower torque and plan motions accordingly.
- Torque estimation error: temperature-dependent $K_t$, magnet demagnetization at high temperature, saturation at high current, and friction uncertainty. Mitigate with temperature compensation, calibration, and observers.
- Gear noise and shock: the first stage of a low-ratio gearbox runs at motor speed, producing audible noise and wear. Helical gears, damping, and good lubrication help.
- Position holding and precision: lower stiffness than high-ratio drives, with accuracy limited by encoder resolution and by controller gains. Dual encoders and careful tuning improve this.
- Regeneration and bus effects: rapid deceleration and impacts can push energy back onto the DC bus, raising voltage. Use braking resistors, bus capacitors, or regenerative supplies.
- Safety on power loss: QDD joints are backdrivable and fall under gravity when unpowered, so vertical or load-bearing axes need brakes, locks, or passive support.
- Control stability: delays and quantization limit achievable gains. Keep the inner loops fast and apply filtering carefully.
- Behavior, ratings, and life estimates vary with manufacturer, design, temperature, and operating conditions, so confirm with datasheets and bench testing.

### 10. Selection Workflow

```mermaid
flowchart TD
    A[Define task: contact, impacts, torque, duty cycle] --> B{Need high transparency and force bandwidth?}
    B -->|Yes| C{Large sustained static torque?}
    B -->|No| D[High-ratio geared joint or harmonic drive]
    C -->|No| E[QDD / proprioceptive actuator]
    C -->|Yes| F{Can unload with brake or parallel spring?}
    F -->|Yes| E
    F -->|No| G[Higher-ratio gearing or SEA]
    E --> H[Select motor Km, ratio, transmission]
    G --> H
    D --> H
    H --> I[Design thermal path, sensing, driver, calibration]
```

**Conclusion**: QDD and proprioceptive actuators trade static torque efficiency and some peak torque density for transparency, high torque-control bandwidth, impact tolerance, and sensor-free force awareness. They are the preferred option when dynamic interaction matters more than holding heavy static loads, provided the thermal design, calibration, and safety on power loss are handled deliberately.

**Related Topics**

- Field-oriented control implementation and current-loop tuning
- Motor sizing, thermal modeling, and derating
- Impedance and admittance control
- Disturbance observers and momentum-based collision detection
- Whole-body and operational-space control for legged robots
- Parallel elastic actuators and gravity compensation
- Series elastic and variable stiffness actuators
- Friction identification and compensation
- Low-latency fieldbuses (CAN-FD, EtherCAT) for joint drivers
- Contact estimation and state estimation for legged locomotion