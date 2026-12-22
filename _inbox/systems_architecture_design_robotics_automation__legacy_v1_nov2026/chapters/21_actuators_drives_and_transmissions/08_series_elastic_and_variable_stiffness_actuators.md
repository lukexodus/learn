## Series Elastic and Variable Stiffness Actuators


Rigid, high-ratio joints are stiff, precise, and poorly suited to contact with unknown environments or people. Compliant actuation intentionally places elasticity between the motor and the load, either at a fixed stiffness (Series Elastic Actuators, SEA) or at an adjustable stiffness (Variable Stiffness Actuators, VSA). In Systems Architecture & Design for Robotics & Automation, these architectures are used for collaborative robots, legged locomotion, exoskeletons, prosthetics, rehabilitation devices, and grippers. This reference covers the physics, modeling, control, design, and selection of compliant actuators.

### 1. Motivation and Fundamentals

**Key Points**

- A conventional geared joint has high reflected inertia (the motor rotor inertia multiplied by the square of the gear ratio $N$, i.e. $N^2 J_m$) and high friction. Force control through such a joint is difficult because small position errors produce large force errors, and impacts are transmitted directly to the gearbox.
- Inserting a compliant element of stiffness $k$ in series between the motor and the load converts force control into position control of the spring deflection. The spring acts as a force sensor, a low-pass filter on impact forces, and an energy store.
- Compliant actuation addresses several needs:
  - Force and torque sensing: with Hooke's law, $\tau = k(\theta_m - \theta_l)$, where $\theta_m$ is the motor-side (gear output) angle and $\theta_l$ is the link-side angle.
  - Shock tolerance: the spring absorbs impact energy and protects the gearbox.
  - Safe interaction: the spring decouples the reflected motor inertia from the environment at high frequency.
  - Energy storage and recovery: useful in walking, running, and cyclic tasks.
  - Stable contact: a lower interface stiffness widens the stability margin of force control.
- The central trade-off is bandwidth versus compliance. A softer spring gives better force fidelity and impact protection but lowers the achievable force-control bandwidth and the position stiffness of the joint.

**Terminology**

| Term | Meaning |
| --- | --- |
| SEA | Series Elastic Actuator: fixed elastic element between the transmission output and the load |
| VSA | Variable Stiffness Actuator: stiffness is adjusted independently of position by a second motor or mechanism |
| VIA | Variable Impedance Actuator: a broader class that may also vary damping |
| PEA | Parallel Elastic Actuator: spring in parallel with the actuator, used for gravity compensation or energy storage |
| QDD / PA | Quasi-Direct-Drive or Proprioceptive Actuator: low-ratio drive that achieves compliance through backdrivability instead of a spring |
| Intrinsic compliance | Passive compliance from a physical elastic element |
| Active compliance | Compliance emulated by the controller (impedance or admittance control) |

### 2. Series Elastic Actuators (SEA)

**Architecture**

An SEA consists of a motor, a reduction stage, an elastic element (torsional spring, linear spring, or elastomer), and sensors to measure motor position and spring deflection. The load is attached to the far side of the spring.

```mermaid
flowchart LR
    MOT[Motor] --> GB[Gearbox]
    GB --> SP[Elastic element, stiffness k]
    SP --> LD[Load / link]
    ENC1[Motor encoder] --- MOT
    ENC2[Deflection or output encoder] --- SP
    CTRL[Torque controller] --> MOT
    ENC1 --> CTRL
    ENC2 --> CTRL
```

**Dynamic Model**

Define motor rotor inertia $J_m$ reflected through the gearbox to the spring input as $J_r = N^2 J_m$, load inertia $J_l$, spring stiffness $k$, and ignore damping initially. With motor-side angle $\theta_m$ (at the spring input) and link angle $\theta_l$:

$$J_r \ddot{\theta}_m = N\tau_m - k(\theta_m - \theta_l) - b_m \dot{\theta}_m$$



$$J_l \ddot{\theta}_l = k(\theta_m - \theta_l) - \tau_{ext} - b_l \dot{\theta}_l$$

where $\tau_m$ is motor torque, $b_m$ and $b_l$ are viscous damping terms, and $\tau_{ext}$ is the external torque from the environment.

The transmitted torque is:

$$\tau_s = k(\theta_m - \theta_l)$$

**Key Resonances**

With the output locked ($\theta_l = 0$), the motor-spring system has a natural frequency:

$$\omega_{locked} = \sqrt{\frac{k}{J_r}}$$

With the output free, the system has a lower resonance, using the series combination of inertias:

$$\omega_{free} = \sqrt{k\left(\frac{1}{J_r} + \frac{1}{J_l}\right)}$$

The achievable torque-control bandwidth is bounded by these resonances, so a stiffer spring raises bandwidth but reduces compliance and force resolution.

**Force Resolution and Stiffness Trade-offs**

- Force resolution: with deflection measured to resolution $\delta\theta$, torque resolution is $\delta\tau = k\,\delta\theta$. A softer spring gives finer torque resolution from the same encoder, which is a key advantage of SEAs.
- Maximum torque: $\tau_{max} = k\,\Delta\theta_{max}$, where $\Delta\theta_{max}$ is the maximum permissible deflection (set by the spring's travel or strain limit and the sensor range).
- Spring energy storage: $E = \tfrac{1}{2}k\,\Delta\theta^2$.
- A common design approach is to choose $k$ so that the required peak torque corresponds to a deflection spanning most of the sensor range, balancing resolution, bandwidth, and energy storage.

**Spring Types and Construction**

| Spring Type | Description | Considerations |
| --- | --- | --- |
| Torsion bar / torsion spring | Metal bar or coil twisted by torque | Simple, linear, low hysteresis, can be bulky |
| Planar / spiral spring | Machined flat spring with spiral arms | Compact, hollow-shaft capable, good linearity, requires careful fatigue design |
| Linear compression spring (with lever or cam) | Coil springs loaded through lever arm | Easy to tune, packaging can be complex |
| Elastomer (rubber, polyurethane) | Rubber elements between plates | Compact, adds damping, but nonlinear and temperature-sensitive with hysteresis |
| Leaf / flexure | Beam bending elements | Good for prosthetics and linear SEAs |
| Pneumatic / fluid | Air or oil compliance | Tunable, but with leakage and lower fidelity |

**Torque Sensing in SEAs**

Deflection can be measured with:

- Two encoders (one on the motor side, one on the link side), using the difference as deflection.
- A single differential encoder or magnetic sensor across the spring.
- Strain gauges on the flexure (accurate but sensitive to wiring and temperature drift).
- Linear potentiometer or linear variable differential transformer (LVDT) for linear SEAs.

**Control Architecture**

A cascaded structure is typical:

1. Inner loop: motor velocity or current control that makes the motor behave closer to an ideal velocity or torque source.
2. Torque loop: compares desired torque $\tau_d$ with measured spring torque $\tau_s = k\Delta\theta$ and commands motor motion.
3. Outer loop: impedance, admittance, or position control for the task.

A common torque controller for the SEA is a PI or PID with a feedforward and disturbance observer. A representative velocity-source formulation:

$$\dot{\theta}_{m,cmd} = K_p(\tau_d - \tau_s) + K_i\int(\tau_d - \tau_s)\,dt + \frac{\dot{\tau}_d}{k} + \dot{\theta}_l$$

where the feedforward terms compensate for the spring's rate of deflection change and the link velocity. [Inference] Exact gain structures vary by implementation, and tuning must account for the motor loop bandwidth and spring dynamics.

Further techniques:

- Disturbance observer (DOB): estimates and cancels friction and unmodeled torque so that the motor presents a cleaner torque source.
- Passivity-based control: ensures stable interaction with unknown environments (important for human contact).
- Impedance control on top of the torque loop: renders a desired virtual stiffness $K_d$ and damping $B_d$, with $\tau_d = K_d(\theta_{des} - \theta_l) + B_d(\dot{\theta}_{des} - \dot{\theta}_l)$.
- Resonance damping: add active damping using the measured deflection rate, or notch filters near $\omega_{locked}$.

**Example: Sizing a Torsional SEA for an Exoskeleton Knee**

Given: peak joint torque 60 Nm, desired maximum deflection of 0.12 rad at peak torque, link-side encoder resolution of 0.0001 rad (deflection resolution assumed equal to this for simplicity), and reflected rotor inertia $J_r = 0.01$ kg·m².

1. Spring stiffness: $k = \dfrac{\tau_{max}}{\Delta\theta_{max}} = \dfrac{60}{0.12} = 500$ Nm/rad.
2. Torque resolution: $\delta\tau = k\,\delta\theta = 500 \times 0.0001 = 0.05$ Nm.
3. Locked-output resonance: $\omega_{locked} = \sqrt{k/J_r} = \sqrt{500/0.01} = \sqrt{50000} \approx 223.6$ rad/s, which is $f \approx 35.6$ Hz.
4. Using a rule of thumb of one-third to one-fifth of the resonance, the torque loop bandwidth is around 7 to 12 Hz, which is adequate for human gait frequencies (typically under about 5 to 10 Hz for the dominant content). [Inference] Required bandwidth depends on task and user, so this should be verified with gait data.
5. Peak stored energy: $E = \tfrac{1}{2}(500)(0.12)^2 = 3.6$ J.

**Output**

A spring of about 500 Nm/rad with a deflection sensor resolving 0.0001 rad or better, a torque-control bandwidth of around 10 Hz, and a spring rated for at least 60 Nm with fatigue margin.

**Strengths and Weaknesses**

- Strengths: accurate and low-noise torque sensing, impact tolerance, stable contact, energy storage, low output impedance at high frequencies, and the ability to use a high-ratio gearbox while still performing good force control.
- Weaknesses: lower control bandwidth, added size and mass, resonance that complicates control, limited position stiffness (poor for precision positioning), spring fatigue and hysteresis, and the need for an additional sensor.

### 3. Variable Stiffness Actuators (VSA)

**Motivation**

A fixed spring is a compromise: a soft spring is safe and efficient for cyclic motion but imprecise, while a stiff spring is precise but unsafe at high speed. A VSA adds a second degree of actuation to change joint stiffness online, so the joint can be soft near humans or during impact and stiff for precise tasks. This also mirrors human muscle co-contraction, where stiffness is modulated independently of position.

**Safety versus Performance**

For a link of effective inertia $J$ moving at velocity $\dot{\theta}$, impact injury risk relates to the collision energy and the peak force transmitted. With a compliant element of stiffness $k$ in series between the reflected rotor and the environment, the peak force during a collision scales roughly with $\sqrt{k}$ for a given kinetic energy:

$$F_{peak} \approx \dot{\theta}\sqrt{k\,J_{eff}}$$

where $J_{eff}$ is the effective inertia seen at the impact point. [Inference] This is a simplified undamped model that ignores contact stiffness and geometry, and real impact analysis requires full dynamic modeling and relevant injury criteria. A lower $k$ reduces peak force but also reduces tracking accuracy, which motivates adjustable stiffness.

**Actuation Principles**

Most VSAs have two motors (or one motor and one stiffness-setting actuator), an antagonistic or serial arrangement, and a nonlinear spring.

| Architecture | Description | Characteristics |
| --- | --- | --- |
| Antagonistic | Two motors act against each other through nonlinear springs, like opposing muscles | Position set by the difference of motor angles, stiffness set by their sum or co-contraction. Both motors share load, but both consume energy to maintain stiffness |
| Structure-controlled stiffness (mechanically adjustable) | A mechanism changes the effective spring lever arm, preload, or active length | Position motor and stiffness motor are decoupled. Stiffness adjustment can be done with small energy |
| Mechanically adjustable compliance and controllable equilibrium position (MACCEPA) | A lever and spring where a servo adjusts spring pretension | Simple, linear-like, low-cost |
| Variable lever arm | Lever pivot position moves to alter transmission ratio of spring force to joint | High stiffness range, can reach near-rigid |
| Variable effective spring length | Moving a support point changes active coil or beam length | Compact, used in flexure-based designs |
| Jackshaft-based | Preload adjustment with a rotating shaft against cams | Fast stiffness changes, can be energy-efficient |
| Fluidic and electro-rheological | Pneumatic or fluid pressure changes compliance | Smooth adjustment, with leakage and complexity |
| Jamming / layer-based | Variable-stiffness materials (e.g. granular or layer jamming) | Used in soft robotics and grippers |

```mermaid
flowchart LR
    subgraph ANT[Antagonistic VSA]
        M1[Motor 1] --> S1[Nonlinear spring 1]
        M2[Motor 2] --> S2[Nonlinear spring 2]
        S1 --> OUT1[Output link]
        S2 --> OUT1
    end
    subgraph SER[Structure-controlled VSA]
        MP[Position motor] --> SPR[Spring with adjustable preload or lever]
        MS[Stiffness motor] --> SPR
        SPR --> OUT2[Output link]
    end
```

**Antagonistic VSA Model**

Two motors with angles $q_1$ and $q_2$ connect through identical nonlinear springs to the output link angle $\theta$. For a quadratic spring characteristic:

$$\tau_i = \alpha\,\delta_i^2 \,\text{sgn}(\delta_i), \qquad \delta_1 = q_1 - \theta, \quad \delta_2 = q_2 + \theta$$

A common choice of exponential or quadratic springs yields a joint torque and stiffness of:

$$\tau = \tau_1 - \tau_2, \qquad K = \frac{\partial \tau}{\partial \theta} = \frac{\partial \tau_1}{\partial \delta_1} + \frac{\partial \tau_2}{\partial \delta_2}$$

For quadratic springs with $\delta_i > 0$, $\tau_i = \alpha\delta_i^2$, so $\partial \tau_i/\partial \delta_i = 2\alpha\delta_i$ and:

$$K = 2\alpha(\delta_1 + \delta_2)$$

Stiffness grows with the sum of the deflections (co-contraction), and the equilibrium position is set by their difference. Defining equilibrium position $q = (q_1 - q_2)/2$ and preset stiffness through $q_1 + q_2$, the two commands can be decoupled in the controller, giving independent position and stiffness control.

**Key Points**

- Nonlinear (progressive) springs are essential for antagonistic VSAs, because linear springs in antagonistic arrangement give constant stiffness regardless of co-contraction.
- Stiffness range: the ratio between maximum and minimum stiffness. Practical designs aim for a wide range (for example 10:1 or more), but achievable values depend on mechanism and manufacturing.
- Stiffness-adjustment speed: the time to change from soft to stiff. It matters for tasks such as hitting, throwing, and impact preparation.
- Energy for stiffness: antagonistic VSAs spend energy to hold a stiffness, while some structure-controlled designs can hold stiffness with little power.
- Position-stiffness decoupling: some designs have coupled position and stiffness mechanical paths, which complicate control.
- Added mass, complexity, and cost over simple SEAs are the primary drawbacks.

**Control of VSAs**

- Two-input, two-output control: choose the desired equilibrium position and stiffness as references, and map them to motor commands through the actuator's inverse model.
- Feedback linearization or backstepping: handles the elastic coupling, using link position, motor positions, and their derivatives (or deflection measurements).
- Optimal control for explosive tasks: stiffness is varied over time to store and release elastic energy for high-speed motion such as throwing and hammering. Solutions often use optimization for the stiffness trajectory. [Inference] Results depend strongly on actuator limits and model accuracy.
- Impedance control with variable physical stiffness: the physical stiffness provides a passive first layer of safety, and the controller adds active damping and shaping of the desired impedance.
- Safety-oriented stiffness scheduling: reduce stiffness as speed increases or as a human approaches, based on injury-risk models, speed limits, and collision detection.

**Example: Stiffness Range for an Antagonistic VSA**

Given: quadratic springs with $\alpha = 80$ Nm/rad² and a deflection range per spring of $\delta_i \in [0.05, 0.40]$ rad.

1. Minimum stiffness occurs at the smallest deflections: $K_{min} = 2\alpha(\delta_1 + \delta_2) = 2 \times 80 \times (0.05 + 0.05) = 16$ Nm/rad.
2. Maximum stiffness at the largest deflections: $K_{max} = 2 \times 80 \times (0.40 + 0.40) = 128$ Nm/rad.
3. Stiffness range: $K_{max}/K_{min} = 8$.
4. At $\delta_1 = 0.40$ and $\delta_2 = 0.05$, the output torque is $\tau = \alpha(\delta_1^2 - \delta_2^2) = 80 \times (0.16 - 0.0025) = 12.6$ Nm, with stiffness $K = 2 \times 80 \times 0.45 = 72$ Nm/rad. This shows that position (torque offset) and stiffness are set by the pair of deflections.

**Output**

A set of two motor commands $(q_1, q_2)$ that realizes any chosen torque and stiffness within the actuator's range, subject to the deflection limits. [Inference] This neglects spring hysteresis, gravity, and motor dynamics, which would need compensation in a real controller.

**Strengths and Weaknesses**

- Strengths: adjustable safety and performance trade-off, ability to exploit energy storage in explosive motion, human-like impedance modulation, and potential energy savings in cyclic tasks.
- Weaknesses: mechanical complexity, higher cost and mass, two actuators to control and power, more sensors, calibration of nonlinear springs, and harder modeling.

### 4. Comparison with Alternative Approaches

| Property | Rigid geared joint | SEA | VSA | Quasi-direct-drive (PA) | Active impedance on rigid joint |
| --- | --- | --- | --- | --- | --- |
| Intrinsic compliance | None | Fixed | Adjustable | Low ratio, small reflected inertia | None |
| Force sensing | Separate sensor or current estimate | Via deflection | Via deflection | Via motor current | Separate sensor |
| Impact tolerance | Poor | Good | Good, adjustable | Moderate | Poor (limited by control bandwidth) |
| Control bandwidth | High | Moderate | Moderate | High | Limited by sensing |
| Complexity | Low | Moderate | High | Low | Moderate |
| Position precision | High | Moderate | Adjustable | Moderate | High |
| Energy storage | None | Yes | Yes (tunable) | None | None |

[Inference] Ratings above are qualitative, and the best choice depends on the specific application and constraints.

### 5. Design Considerations

**Key Points**

- Spring selection: choose stiffness from required peak torque, deflection range, sensor resolution, and desired bandwidth. Check strength, fatigue life, and hysteresis. Linear, hysteresis-free springs (steel) are preferred for precision torque sensing.
- Packaging: planar springs and hollow-shaft layouts suit joints that route cables through the axis, while linear SEAs suit linear joints and prosthetic ankles.
- Deflection sensing: choose sensor resolution and range with torque resolution in mind. Noise in the deflection signal passes directly into the torque estimate, and derivative operations amplify it.
- Hard stops and overload protection: limit spring deflection to protect the spring and sensors, and limit the energy stored during failure.
- Thermal behavior: spring materials and elastomers change stiffness with temperature, and sensors drift, so recalibrate or compensate.
- Friction and backlash in the transmission still affect torque ripple even with a spring. High-quality low-friction gearing improves performance, but the spring isolates some of the effects.
- Safety considerations: stored elastic energy can be released suddenly on failure, so design for safe failure modes and add brakes or locks if needed.
- Calibration: determine the spring stiffness curve experimentally, preferably across the full torque and deflection range, and check for hysteresis and temperature dependence.

**Common Failure Modes**

- Spring fatigue cracking at stress concentrations.
- Sensor drift or loss of calibration, causing torque error.
- Instability from an aggressive torque loop near spring resonance.
- Elastomer creep and aging changing stiffness over time.
- Mechanical overload beyond hard stops.

### 6. Applications

| Application | Preferred Approach | Reason |
| --- | --- | --- |
| Collaborative robot joints | SEA or high-quality torque-sensing joint | Safety and force control near humans |
| Legged robots | SEA, parallel elasticity, or QDD | Impact absorption, energy recovery, and torque control |
| Exoskeletons and prosthetics | SEA (often linear) | Safe interaction, torque control, and energy storage |
| Rehabilitation robots | SEA or VSA | Adjustable assistance and safe contact |
| Throwing and explosive motion | VSA | Energy storage and release with tunable stiffness |
| Robotic hands and grippers | SEA, VSA, or soft variable-stiffness elements | Adaptive grasp and gentle contact |
| Precision machining and assembly | Rigid joint with dual encoders | Stiffness and positioning accuracy dominate |

### 7. Selection Workflow

```mermaid
flowchart TD
    A[Define task: contact type, torque, speed, safety needs] --> B{Need high positioning stiffness?}
    B -->|Yes| C[Rigid joint with torque sensing or dual encoders]
    B -->|No| D{Need adjustable safety or explosive motion?}
    D -->|Yes| E[Variable stiffness actuator]
    D -->|No| F{Need impact tolerance and accurate torque?}
    F -->|Yes| G[Series elastic actuator]
    F -->|No| H[Quasi-direct-drive with active impedance]
    E --> I[Size springs, range, and bandwidth]
    G --> I
    H --> J[Check backdrivability and motor thermal limits]
    I --> K[Select sensors and control architecture]
    J --> K
    C --> K
```

**Conclusion**: SEAs are the default choice when accurate torque control, impact tolerance, and energy storage are needed with manageable complexity. VSAs are justified when a single fixed stiffness cannot meet both safety and performance requirements, at the price of added mechanical and control complexity.

### 8. Common Pitfalls

- Choosing a spring that is too stiff, losing the force resolution and shock-absorption benefits, or too soft, collapsing control bandwidth and position stiffness.
- Ignoring the motor-spring resonance in torque-loop tuning, leading to oscillation.
- Treating the spring as perfectly linear and hysteresis-free without calibration.
- Using linear springs in an antagonistic VSA and expecting stiffness adjustment.
- Neglecting the lower precision of compliant joints in tasks requiring accurate end-effector positioning, and omitting link-side position sensing.
- Underestimating spring fatigue under cyclic loading.
- Assuming intrinsic compliance alone guarantees safety, since a heavy link at high speed can still cause dangerous impacts. Speed limiting and collision detection remain necessary.
- Behavior, ratings, and life estimates vary with manufacturer, materials, temperature, and operating conditions, so confirm with datasheets and bench testing.

**Related Topics**

- Impedance and admittance control
- Disturbance observers and torque-loop design
- Parallel elastic actuators and gravity compensation
- Quasi-direct-drive and proprioceptive actuator design
- Variable damping and variable impedance actuators
- Soft robotic actuators and jamming-based stiffness
- Human-robot collision safety standards and injury criteria
- Passivity-based control and stability of physical interaction
- Energy-efficient cyclic motion and elastic energy recovery
- System identification of elastic joints and resonance suppression