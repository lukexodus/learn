## Wrist Force Torque Sensing


### Overview

A **wrist force/torque (F/T) sensor** is a multi-axis transducer mounted between the robot flange and the end effector that measures the **wrench** (three force components and three torque components) transmitted between the robot and the tool or workpiece. The measured wrench is expressed in the sensor's own coordinate frame:

$$\mathbf{w} = \begin{bmatrix} F_x & F_y & F_z & M_x & M_y & M_z \end{bmatrix}^T$$

It gives a robot the sense of touch at the tool: the ability to detect contact, regulate contact force, guide the arm by hand, verify assembly success, and protect itself and its surroundings.

**Key Points**

- A 6-axis F/T sensor measures the **total** wrench at the wrist, including tool weight, inertial loads, and contact loads. Isolating the contact wrench requires **gravity and inertia compensation**.
- Most sensors use an elastic structure (a flexure) whose strain or deflection is measured by strain gauges, capacitive plates, optical elements, or other transducers, and a **calibration matrix** converts raw channel readings to a wrench.
- Selection depends on **range, resolution, stiffness, overload capacity, bandwidth, noise, thermal stability, and interface**. These requirements pull against each other, notably range against resolution and stiffness against sensitivity.
- Quality depends on the whole signal chain: mechanical mounting, cabling, analog front end, filtering, bias (zero) handling, temperature compensation, and software compensation.
- Wrist sensing is distinct from **joint torque sensing** (inside the robot), **fingertip or tactile sensing** (at the contact), and **motor-current estimation**. Each has different trade-offs in location, accuracy, and cost.

### Sensing Principles and Transducer Technologies

| Technology | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| **Foil strain gauge** | Resistance change of a bonded gauge under strain, read via Wheatstone bridge | Mature, accurate, good linearity | Limited stiffness–sensitivity trade-off, temperature drift, fatigue |
| **Semiconductor (silicon) strain gauge** | Piezoresistive effect with a much higher gauge factor | High sensitivity allows a stiffer sensor body, high resolution | Strong temperature dependence, brittleness, fragility under overload |
| **Capacitive** | Capacitance change as plates move relative to each other | High resolution, low drift, compact | Sensitive to electromagnetic interference and moisture, needs good shielding and electronics |
| **Optical (e.g., photodiode or light-intensity or deflection based)** | Light intensity or position change through a deforming structure | Immune to electromagnetic interference, low noise potential | Mechanical and optical alignment, ambient light handling |
| **Piezoelectric** | Charge generated under dynamic load | Excellent for dynamic and impact signals, very stiff | Poor static measurement (charge leakage), not suited to holding a steady load |
| **Magnetic / Hall-effect (magnet and Hall array on an elastic body)** | Field change from relative displacement | Compact, low cost | Calibration, interference from ferromagnetic tools |
| **Fiber Bragg grating** | Wavelength shift with strain | Immune to electromagnetic interference, multiplexing | Specialized interrogator, higher cost, mostly research or niche |

#### Mechanical Structure

The elastic element defines how an applied wrench is distributed into measurable strains. Common geometries:

- **Spoked (Maltese-cross or three/four-beam) structures:** beams deflect under load; gauges at beam roots measure strain. Compact and widely used.
- **Stewart-platform-like (hexapod) structures:** six struts each carry mostly axial load; the six axial forces map to the wrench. Provides good decoupling in principle, at the cost of size.
- **Monolithic machined flexures:** a single metal body (aluminum, steel, or titanium) minimizes hysteresis and relaxation.

**Design trade-off.** For a given geometry, strain $\varepsilon$ under load is inversely related to stiffness. Higher sensitivity (larger strain per unit load) implies a more compliant structure, which lowers natural frequency and increases deflection. A designer therefore balances **sensitivity** against **stiffness and bandwidth**:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k}{m}}$$

where $k$ is the sensor's stiffness along the axis and $m$ is the effective mass of the tool attached to it. A heavy tool on a compliant sensor lowers $f_n$ and can limit usable bandwidth for force control.

### Measurement Model and Calibration

#### Calibration Matrix

A 6-axis sensor typically has $n \ge 6$ raw channels (often 6 bridges, sometimes more for redundancy or temperature compensation). The wrench is obtained as a linear map of the channel readings (an approximation that holds for the sensor's calibrated range):

$$\mathbf{w} = C\,(\mathbf{v} - \mathbf{v}_0)$$

where $\mathbf{v}$ is the vector of channel outputs (e.g., volts or digital counts), $\mathbf{v}_0$ is the bias (zero or offset) vector, and $C$ is the $6 \times n$ **calibration matrix** obtained by applying known loads and solving a least-squares problem:

$$C = W V^{+}$$

Here $W$ collects the applied reference wrenches column-wise, $V$ the corresponding channel readings (after bias subtraction), and $V^{+}$ the pseudoinverse. The manufacturer typically supplies $C$ per unit.

#### Cross-Talk (Coupling)

Off-diagonal terms in $C$ represent **cross-talk**: a load along one axis produces a reading in another. Cross-talk is characterized as a percentage of full-scale and is typically small for good designs. The condition number of $C$ indicates how well-conditioned the sensor is: large condition numbers amplify noise in some directions.

#### Isotropy and Anisotropy

F/T sensors usually have **different sensitivities and ranges** for force versus torque axes, and for in-plane versus axial directions (for example, higher range in $F_z$ than in $F_x$ and $F_y$). Check the datasheet for each axis rather than assuming a single value.

#### Key Performance Specifications

| Specification | Meaning | Notes |
| --- | --- | --- |
| **Rated capacity (range)** | Maximum per-axis load for specified accuracy | Per-axis and combined-load rules apply |
| **Overload capacity** | Load the sensor survives without permanent damage | Often several times the rated capacity statically; may be lower for dynamic or impact loading, so verify |
| **Resolution** | Smallest detectable change | Depends on noise, filtering, and ADC |
| **Noise floor** | RMS noise in the measurement | Depends on bandwidth: lower bandwidth reduces noise |
| **Accuracy / nonlinearity / hysteresis** | Deviation from ideal response | Expressed as a percentage of full scale |
| **Crosstalk** | Axis coupling | Compensated in the calibration matrix, but residual error remains |
| **Stiffness** | Deflection per unit load | Affects positioning error, bandwidth, and sensitivity |
| **Bandwidth / sampling rate** | Highest frequency content measurable | Limited by mechanics, electronics, and output rate |
| **Temperature coefficient / drift** | Change in output with temperature and time | Important for long-duration tasks |
| **Ingress protection / EMC** | Environmental robustness | Matters for welding, machining, washdown |

Values vary widely by manufacturer and model, so confirm all specifications against the datasheet for the selected unit.

#### Dynamic Range and Resolution

The usable **dynamic range** of a sensor is the ratio of full-scale range to noise floor:

$$DR = \frac{F_{FS}}{F_{noise,rms}}$$

**Example:** a sensor with $F_{FS} = 200\ \text{N}$ and an effective noise of $0.05\ \text{N}$ RMS in the chosen bandwidth has $DR = 4000$. If the task needs to detect a 0.5 N contact force, the signal-to-noise ratio is 10 at this bandwidth. A heavier tool whose weight consumes a large part of the range reduces the headroom left for process forces.

### Load Components at the Wrist

The wrench measured at the wrist is the sum of several contributions:

$$\mathbf{w}_{meas} = \mathbf{w}_{bias} + \mathbf{w}_{gravity} + \mathbf{w}_{inertial} + \mathbf{w}_{contact} + \mathbf{w}_{disturbance}$$

| Component | Source | Treatment |
| --- | --- | --- |
| **Bias (offset)** | Sensor zero offset, thermal drift, cable strain | Estimate with the tool in a known pose, subtract; re-zero periodically |
| **Gravity** | Weight of tool and payload mounted after the sensor | Compensate using mass and center of mass |
| **Inertial** | Tool acceleration, centripetal and Coriolis effects | Compensate using kinematic acceleration estimates, or avoid by slow motion |
| **Contact** | Interaction with environment (the signal of interest) | Remainder after compensation |
| **Disturbance** | Cable drag, hoses, vibration, thermal gradients, electromagnetic noise | Cable management, shielding, filtering |

### Gravity and Load Identification

#### Gravity Compensation

Let the sensor frame be $\{S\}$ and the world frame $\{W\}$, with the rotation from world to sensor $R_{SW}$ obtained from the robot's forward kinematics. For a tool of mass $m$ whose center of mass lies at $\mathbf{r}_c$ in the sensor frame, the gravity wrench in the sensor frame is:

$$\mathbf{F}_g = m\, R_{SW}\,\mathbf{g}_W, \qquad \mathbf{M}_g = \mathbf{r}_c \times \mathbf{F}_g$$

with $\mathbf{g}_W = [0,\ 0,\ -g]^T$. The compensated wrench is then:

$$\mathbf{w}_{contact} \approx \mathbf{w}_{meas} - \mathbf{w}_{bias} - \begin{bmatrix}\mathbf{F}_g \\ \mathbf{M}_g\end{bmatrix}$$

#### Load Identification Procedure

The unknowns are the bias (6), mass (1), and center of mass (3), which are 10 parameters. They can be estimated using a **least-squares fit** over several static poses with different tool orientations (at least three well-spread orientations are recommended, with more improving robustness).

For each static pose $i$:

$$\mathbf{F}_i = \mathbf{F}_{0} + m\, R_i\,\mathbf{g}_W$$



$$\mathbf{M}_i = \mathbf{M}_{0} + \mathbf{r}_c \times (m\, R_i\,\mathbf{g}_W)$$

Stack the equations and solve for $[\mathbf{F}_0,\ \mathbf{M}_0,\ m,\ m\mathbf{r}_c]$ (a linear problem in these combined variables). The mass appears in the force equations and the first moment $m\mathbf{r}_c$ in the torque equations, so $\mathbf{r}_c$ follows after dividing by $m$.

```mermaid
flowchart TD
    A[Move robot to N static poses with varied orientation] --> B[Wait for settling, average sensor samples]
    B --> C[Record wrench and flange rotation R_i]
    C --> D{All poses collected?}
    D -- No --> A
    D -- Yes --> E[Stack linear equations]
    E --> F[Solve least squares for bias, mass, first moment]
    F --> G[Compute center of mass]
    G --> H[Validate: check residuals on held-out pose]
    H --> I[Store parameters with tool ID]
```

#### Dynamic (Inertial) Compensation

When the tool accelerates, the sensor reads inertial forces:

$$\mathbf{F}_{inertial} = m\,(\mathbf{a}_c)$$



$$\mathbf{M}_{inertial} = I_c\,\dot{\boldsymbol{\omega}} + \boldsymbol{\omega}\times(I_c\,\boldsymbol{\omega}) + \mathbf{r}_c \times \mathbf{F}_{inertial}$$

where $\mathbf{a}_c$ is the linear acceleration of the tool center of mass, $I_c$ is its inertia tensor, and $\boldsymbol{\omega}$ the angular velocity. Accurate compensation requires good acceleration estimates (from the planned trajectory or from differentiated joint data) and identified inertial parameters. In practice, many applications limit acceleration during force-critical phases, or use compensation only for gravity and apply a deadband.

**Example:** a 4 kg tool at 5 m/s² produces about 20 N of inertial force. If the contact force of interest is on the order of a few newtons, uncompensated acceleration will dominate the reading.

#### Pseudocode Example: Gravity Compensation

```python
# Illustrative gravity and bias compensation for a wrist F/T sensor.
# R_sw: rotation of the sensor frame relative to the world frame (from kinematics).

import numpy as np

G_W = np.array([0.0, 0.0, -9.81])  # gravity in world frame (m/s^2)

def compensate(wrench_raw, R_sw, params):
    """
    wrench_raw: (6,) measured [Fx, Fy, Fz, Mx, My, Mz] in the sensor frame
    R_sw: (3,3) rotation taking world vectors into the sensor frame
    params: dict with 'bias' (6,), 'mass' (float), 'com' (3,) in sensor frame
    """
    F_raw, M_raw = wrench_raw[:3], wrench_raw[3:]
    F_bias, M_bias = params["bias"][:3], params["bias"][3:]

    F_g = params["mass"] * (R_sw @ G_W)
    M_g = np.cross(params["com"], F_g)

    F_contact = F_raw - F_bias - F_g
    M_contact = M_raw - M_bias - M_g
    return np.concatenate([F_contact, M_contact])
```

### Frame Transformations

The wrench measured in the sensor frame often must be expressed at another point, such as the **TCP** (tool center point) or the contact point. A wrench transforms between frames $\{A\}$ and $\{B\}$ with rotation $R_{AB}$ and position vector $\mathbf{p}_{AB}$ (origin of $\{B\}$ expressed in $\{A\}$) using the **wrench transformation (adjoint transpose)**:

$$\begin{bmatrix}\mathbf{F}_A \\ \mathbf{M}_A\end{bmatrix} = \begin{bmatrix} R_{AB} & 0 \\ [\mathbf{p}_{AB}]_\times R_{AB} & R_{AB}\end{bmatrix}\begin{bmatrix}\mathbf{F}_B \\ \mathbf{M}_B\end{bmatrix}$$

where $[\mathbf{p}]_\times$ is the skew-symmetric matrix of $\mathbf{p}$. Moving the reference point away from the sensor introduces **moment arms**: a pure force at the tool tip appears as a force plus a torque at the sensor, and vice versa, so an error in the TCP offset produces a torque error proportional to the force and the offset error.

**Example:** a contact force of 10 N applied at a tip 0.15 m from the sensor origin, perpendicular to the lever arm, produces a measured moment of $10 \times 0.15 = 1.5\ \text{N·m}$. A 5 mm error in the assumed tip location changes the estimated contact moment by $10 \times 0.005 = 0.05\ \text{N·m}$.

### Signal Chain and Electronics

```mermaid
flowchart LR
    A[Elastic Structure + Transducers] --> B[Analog Front End: Excitation, Amplifier, Filter]
    B --> C[ADC]
    C --> D[Digital Processing: Calibration Matrix, Temperature Compensation, Filtering]
    D --> E[Interface: EtherCAT / Ethernet / CAN / USB / Analog]
    E --> F[Robot Controller / PC]
    F --> G[Compensation: Bias, Gravity, Inertia]
    G --> H[Force Control / Monitoring / Logging]
```

#### Sampling and Filtering

- **Sampling rate:** high enough for the control loop and for anti-aliasing (the Nyquist criterion: sample at more than twice the highest frequency of interest; practical systems oversample).
- **Analog and digital low-pass filtering** reduces noise but adds **phase lag**, which affects stability of closed-loop force control. A lower cutoff gives cleaner data but slower response.
- **Notch filters** can remove known disturbances such as mains pickup or a spindle or structural resonance.
- **Noise-bandwidth relation:** for white noise, RMS noise scales approximately with the square root of bandwidth:

$$\sigma_F \propto \sqrt{B}$$

Halving the bandwidth lowers noise by about 30% (a factor of $1/\sqrt{2}$), which is a useful rule for trading noise against responsiveness.

#### Interfaces

| Interface | Typical Use | Notes |
| --- | --- | --- |
| Analog voltage | Legacy or simple integration | Susceptible to noise and ground loops; needs an external ADC |
| USB / Serial | Lab and development | Convenient; real-time determinism varies |
| Ethernet (UDP/TCP, proprietary) | PC-based control | Moderate latency; jitter depends on the network |
| EtherCAT | Industrial real-time control | Deterministic, low jitter; common for tight force loops |
| PROFINET / EtherNet/IP | PLC-integrated cells | Cycle times depend on configuration |
| CAN / CANopen | Embedded and mobile robots | Limited bandwidth versus Ethernet |
| Integrated in robot (e.g., cobot toolflange sensors) | Plug-and-play | Tied to the robot vendor's controller and software |

Latency from sensor to control loop (sensing delay, communication delay, filter delay) directly limits achievable force-control bandwidth.

### Installation and Integration

#### Mechanical Mounting

- Place the sensor **between the flange and the end effector** (and between the flange and any tool changer, or just after the tool changer's master side, depending on what must be measured). Decide whether the tool changer's weight is inside or outside the measurement. Weight and compliance of intermediate parts change the load identification.
- Use the specified **bolt pattern, torque, and dowel pins**; uneven or over-tightened bolts introduce bias and hysteresis.
- Ensure the **mounting surfaces are flat and clean**, since distortion leads to preload and offsets.
- Keep the **moment arm** of the tool short: a long tool lever increases moment loads at the sensor for a given tip force, reducing available range for the force component of interest.
- Protect from **overload**: collisions can exceed capacity. Pair the sensor with a **collision protection device** or software force limits (see the stack-up discussion below).

#### Cabling

- Use strain-relieved, flexible, shielded cable; route with a service loop at the wrist so that robot motion does not tug the cable.
- **Cable drag** produces force-like disturbances that vary with pose; reduce with slack, supports, and consistent routing.
- Maintain separation from high-current and high-voltage lines, and ground the shield per the manufacturer's guidance to avoid ground loops.

#### Stack-Up Effects

Adding a sensor to the flange:

$$m_{tool,max} = m_{robot\ rated} - m_{sensor} - m_{changer} - m_{protector} - m_{tool} - m_{workpiece}$$

and increases the flange-to-TCP distance, which raises moments on the robot's wrist. Check the complete assembly against the robot manufacturer's load chart.

#### Environmental Considerations

| Condition | Effect | Mitigation |
| --- | --- | --- |
| Temperature changes and gradients | Zero drift, sensitivity change | Warm-up period, re-zeroing, temperature compensation, thermal isolation |
| Electromagnetic interference (welding, motors) | Noise on the signal | Shielding, grounding, optical or digital-output sensors |
| Coolant, dust, spatter | Ingress damage | Sealed housings with suitable IP ratings, protective covers |
| Vibration | Noise or false trips | Filtering, mechanical isolation (if bandwidth permits) |
| Humidity | Drift in some technologies (e.g., capacitive) | Sealed units, conformal coating |

### Use Cases and Control Strategies

#### Contact Detection and Force Thresholds

The simplest use: monitor a force component and react when it exceeds a threshold (for example, touch-off on a surface or detecting a jam). A **threshold with hysteresis** and a **debounce time** reduces false triggers from noise and inertial effects.

#### Admittance Control (Force-Following Motion)

For position-controlled industrial robots, a common scheme maps measured force error to a motion command:

$$M_d\,\ddot{x}_c + D_d\,\dot{x}_c + K_d\,x_c = F_{ext} - F_{des}$$

where $x_c$ is the compliant offset added to the nominal trajectory, $F_{ext}$ is the compensated contact force, and $F_{des}$ is the desired force. The gains $M_d$, $D_d$, and $K_d$ set how the robot yields. Stability depends on the environment's stiffness, the sensor's stiffness and delay, and the robot's position loop.

#### Hybrid Force/Position Control

A **selection matrix** $S$ splits task directions into force-controlled and position-controlled:

$$\mathbf{u} = S\,\mathbf{u}_{F} + (I - S)\,\mathbf{u}_{P}$$

For example, in surface finishing, force is regulated along the surface normal while position is controlled along the surface tangent.

#### Hand Guiding (Lead-Through Programming)

The operator pushes on a handle attached after the sensor, and the controller maps the measured wrench to a commanded velocity:

$$\dot{\mathbf{x}}_{cmd} = A\,\mathbf{w}_{contact}$$

(with a diagonal gain matrix $A$, with deadband and saturation). Good gravity compensation is essential; otherwise the tool drifts when released. A **deadman switch** and speed limits are used for safety.

#### Force-Guided Assembly

Assembly tasks use the force signature to guide and verify insertion, such as detecting chamfer contact, hole entry, bottoming, or snap-fits via characteristic force-versus-displacement curves.

| Task | Signal Used |
| --- | --- |
| Peg-in-hole | Lateral forces and moments during search; axial force when seated |
| Snap-fit connector | Force peak and drop at snap; compare with a template |
| Press-fit | Force versus insertion depth envelope |
| Screw start | Axial force and reaction torque |

#### Surface Finishing (Grinding, Polishing, Deburring)

Regulate normal force along the surface for uniform material removal, with the robot following a nominal path. A passive constant-force device can substitute where bandwidth demands exceed what the active loop can provide.

#### Weighing and Payload Verification

The sensor can estimate the mass of a picked object from the change in the gravity-compensated vertical force:

$$m_{obj} \approx \frac{F_{z,after} - F_{z,before}}{g}$$

(for a vertical $z$ axis aligned with gravity; otherwise use the full gravity-vector projection). Useful for detecting missed picks, double picks, or dropped parts. Accuracy depends on resolution, drift, and the absence of dynamic loads during measurement.

#### Collision and Anomaly Detection

Comparing the measured wrench against the expected wrench from a model flags unexpected contact. Thresholds must account for inertial effects and process forces. This is a supplementary function and not a substitute for a safety-rated protective measure unless it is specifically assessed as one.

#### Pseudocode Example: Admittance-Controlled Surface Contact

```python
# Illustrative 1-axis admittance controller along the surface normal.
# Runs in a real-time loop at dt seconds; gains require tuning for the actual system.

def admittance_step(state, f_meas, f_des, cfg, dt):
    """
    state: dict with 'x_c' (compliant offset, m) and 'v_c' (m/s)
    f_meas: compensated normal force (N), positive = pushing on the tool
    f_des: desired contact force (N)
    cfg: M (kg), D (N*s/m), K (N/m), limits
    """
    f_err = f_meas - f_des

    # M*a + D*v + K*x = f_err  ->  solve for acceleration
    a = (f_err - cfg.D * state["v_c"] - cfg.K * state["x_c"]) / cfg.M
    state["v_c"] += a * dt
    state["x_c"] += state["v_c"] * dt

    # Clamp the offset to protect against runaway
    state["x_c"] = max(-cfg.x_limit, min(cfg.x_limit, state["x_c"]))
    return state["x_c"]   # added to the nominal position command along the normal
```

### Stability and Performance Considerations

- **Delay and filter lag** limit gain: force loops with high stiffness environments can become unstable if the effective loop delay exceeds a fraction of the dominant period. Reduce gain, reduce delay, or add damping.
- **Environment stiffness:** stiffer contact needs lower control gains for stability, as the same position error produces a larger force.
- **Sensor stiffness** adds a series compliance that tends to improve stability but reduces bandwidth.
- **Contact transitions:** moving from free space to contact creates an impact; approach slowly at a velocity set by the sensor noise, the desired detection threshold, and the system's ability to stop.
- **Windup and clamping:** clamp integrators and offsets to prevent runaway during loss of contact.
- **Limit cycles** from friction, backlash, or sensor deadband can occur at low forces; add damping or a small dither if needed. [Inference: the best remedy depends on the specific robot and process.]

### Comparison With Other Force-Sensing Approaches

| Approach | Location | Strengths | Limitations |
| --- | --- | --- | --- |
| **Wrist 6-axis F/T sensor** | Between flange and tool | Direct measurement of tool wrench, high accuracy, flexible to different tools | Added cost, mass, and length; sensitive to overload; needs compensation |
| **Joint torque sensors** | In each robot joint | Integrated, collision detection along the whole arm | Lower accuracy for tool-tip forces; affected by link dynamics and friction |
| **Motor current estimation** | Drive electronics | No added hardware | Poor accuracy due to friction, gearing, and model errors |
| **Fingertip / tactile sensors** | At the contact | Local contact geometry, slip detection | Limited range, small area, wiring complexity |
| **Base F/T sensor** | Robot base | Measures total interaction | Mixed with whole-arm dynamics, poorly suited to tool-tip accuracy |
| **Compliance devices (passive)** | At the tool | Fast, no control needed | No measurement, fixed behavior |

A wrist sensor is typically the preferred option when **accurate tool-tip force/torque** is needed.

### Selection Procedure

1. **Define the task wrenches:** maximum and minimum contact forces and torques, process loads, and required resolution.
2. **Add static and dynamic loads:** tool weight, payload, and expected acceleration loads, then **check range headroom** after subtracting those from capacity.
3. **Set bandwidth and latency requirements** from the control scheme (monitoring versus fast force control).
4. **Choose range and resolution** with attention to overload: select an overload rating that covers credible collisions, or add a mechanical or software protection layer.
5. **Check stiffness** against positioning accuracy and stability needs.
6. **Evaluate environment:** temperature, electromagnetic interference, contamination, IP rating, and cabling.
7. **Select the interface** to match the controller (EtherCAT, Ethernet, analog) and consider latency and determinism.
8. **Verify mechanical interface:** flange standard (for example, ISO 9409-1 family or robot-specific), mass and length budget, tool changer compatibility.
9. **Plan software:** drivers, bias handling, gravity compensation, logging, and diagnostics.
10. **Validate on the target setup** with calibrated reference loads, repeated-pose tests, and process trials.

### Calibration, Verification, and Maintenance

- **Factory calibration** is stored in the sensor or its controller; verify the matrix is loaded correctly and that units and axis conventions match the software.
- **Bias (zero) update:** re-zero in a known pose or without contact before each critical operation; verify drift over time and temperature.
- **Reference-load checks:** hang known masses at known lever arms to confirm force and moment readings. A periodic check catches drift or damage after overload.
- **Orientation checks:** a set of tool orientations should give gravity-compensated outputs near zero. Residuals indicate load identification errors or sensor drift.
- **Re-identification after changes:** any change to the tool, cabling, or mounting calls for repeating the load identification.
- **Recalibration interval:** follow the manufacturer's guidance and the application's criticality. Sensors that have suffered overloads should be rechecked or recalibrated.
- **Diagnostics:** monitor saturation flags, noise levels, and communication errors; trend baselines to detect degradation.

### Common Failure Modes and Mitigations

| Failure | Likely Cause | Mitigation |
| --- | --- | --- |
| Force reading drifts over time | Temperature change, creep, cable strain | Warm-up, periodic re-zeroing, temperature compensation, cable management |
| Readings change with robot pose | Poor gravity compensation (wrong mass or center of mass), cable drag | Redo load identification, improve cable routing |
| Noisy signal | Electromagnetic interference, grounding, vibration | Shielding, proper grounding, filtering, mechanical isolation |
| Spurious spikes during motion | Inertial loads not compensated | Add inertial compensation or lower acceleration, use blanking windows |
| Saturation | Overrange from tool weight or collision | Choose a higher range, add overload protection, limit tool weight |
| Permanent offset after collision | Plastic deformation or damaged gauges | Replace or recalibrate, add collision protection |
| Unstable force control | Delay, high gains, stiff contact | Reduce gains, minimize latency, increase damping |
| Wrong force direction | Frame misalignment or axis convention error | Verify frame definitions and mounting orientation |
| Inaccurate contact torque | Wrong TCP offset | Re-calibrate TCP and recompute the wrench at the contact point |
| Intermittent communication errors | Cable fatigue, connector wear | Use flex-rated cable, strain relief, replace on schedule |

### Safety and Standards

- **Collaborative operation:** ISO 10218-1/-2 and ISO/TS 15066 govern force and pressure limits for collaborative operation (verify current editions). A wrist F/T sensor can support **power and force limiting** but is not automatically a certified safety device. Safety functions require components and architecture assessed for the necessary **performance level** per ISO 13849-1 or IEC 62061, based on the risk assessment.
- **Redundancy and diagnostics:** safety-related sensing typically needs redundancy and cross-checking; a single-channel sensor with no diagnostics may be insufficient for a safety function.
- **Overload hazards:** an overloaded sensor may read incorrectly, so use limits and monitoring to stop the robot safely when readings are out of range.
- **Hand-guiding:** requires an enabling device, speed limits, and defined safe states per the relevant standards.
- **Behavior disclaimer:** specifications, accuracy, drift, and failure behavior vary by product and installation, and must be validated through testing and the application's risk assessment.

### Example Application Scenarios

**Example 1: Hand guiding for teaching waypoints**

A handle mounted after a wrist F/T sensor lets an operator move the arm by hand. Gravity compensation holds the arm still when released, a deadband prevents drift, and an enabling switch authorizes motion. Waypoints are recorded at button presses.

**Example 2: Force-controlled polishing**

A robot follows a nominal path over a curved surface while an admittance loop regulates the normal force to a setpoint. The compensated normal force is the feedback signal, and logged force data supports quality traceability.

**Example 3: Connector insertion with force signature check**

The robot inserts a snap-fit connector, and the controller checks the force-versus-depth curve for the expected peak and drop. A missing peak indicates a failed engagement, and the part is flagged for rework.

**Example 4: Pick verification by weighing**

After picking, the robot pauses briefly in a known orientation and measures the change in vertical force. A weight outside the expected window flags a missed pick, a double pick, or the wrong part.

**Example 5: Machining or deburring with adaptive feed**

Force components from the sensor are used to adjust the feed rate, which keeps cutting load within limits. The robot slows when force rises (for example, at a burr) and speeds up where force is low.

### Conclusion

Wrist force/torque sensing gives a robot a direct measurement of the wrench at the tool, enabling contact detection, force-controlled processing, hand guiding, assembly verification, and payload checks. Reliable use depends on choosing the sensor for the task's range, resolution, stiffness, bandwidth, and environment, then building a sound signal chain: calibration matrix, bias handling, gravity and inertial compensation, correct frame transformations, appropriate filtering, and low-latency integration with the controller. Mechanical installation, cable management, thermal behavior, and overload protection strongly influence real-world accuracy. Where the measurement feeds a safety function, the architecture must be assessed against the applicable standards, since actual performance varies with the specific hardware, tool, and installation.

**Related Topics**

- Impedance, Admittance, and Hybrid Force/Position Control
- Compliance Devices and Collision Protection
- Tool Center Point (TCP) Calibration
- Load Identification and Dynamic Parameter Estimation
- Tactile and Fingertip Sensing
- Joint Torque Sensing and Collision Detection in Cobots
- Hand Guiding and Lead-Through Programming
- Force-Guided Assembly and Peg-in-Hole Strategies
- Safety-Rated Force Limiting and Performance Level Assessment