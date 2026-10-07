## Dynamic Loading on Wrist Joints


### Overview

The wrist of a serial articulated robot is the set of the last two to three joints (axes 4, 5, and 6 on a typical 6-axis arm) that orient the end-effector. Wrist joints use small motors and compact gearboxes because they must keep the mass distal to the arm low. This design choice makes them the most load-sensitive joints in the kinematic chain: their own link inertia is small, so tool and workpiece mass properties dominate the dynamic demand.

**Dynamic loading** refers to all time-varying loads a wrist joint carries during motion, as distinct from the static holding load. These include inertial torque from angular acceleration, Coriolis and centrifugal effects, gyroscopic coupling, gravity moments that vary with pose, friction, process forces (machining, pressing, screwing), and shock loads from impact or emergency stops. Together they determine motor sizing, gearbox life, permissible speed and acceleration, achievable accuracy, and vibration behavior.

**Key Points**

- Wrist loading is governed by the payload's mass, center of gravity (CoG) offset, and inertia tensor about each wrist axis, plus the trajectory's velocity and acceleration profile.
- Inertia scales with the square of distance from the axis; a small increase in tool length has a disproportionate effect on wrist torque.
- Wrist axes are dynamically coupled: rotation about one axis changes the effective load on the others through Coriolis and gyroscopic terms.
- Datasheet wrist limits (moment, inertia, torque) are conditional; they assume specified duty cycles, CoG envelopes, and often specific orientations.
- Gearbox life is governed by torque history, not peak torque alone; cyclic loading is evaluated with an equivalent (root-mean-cube) torque.

### Wrist Architectures and Their Loading Implications

The joint layout determines how loads are shared and where singularities and coupling arise.

| Architecture | Axis arrangement | Loading characteristics |
| --- | --- | --- |
| Spherical wrist (roll-pitch-roll) | Three axes intersect at a common point | Decoupled position and orientation kinematics; axis 5 (pitch) typically carries the largest gravity moment; axis 4 and 6 (rolls) carry mainly inertial and process torque about the tool axis |
| Offset (non-spherical) wrist | Axes do not intersect | Larger lever arms between axes; higher coupling; commonly seen on cobots and compact designs |
| Hollow-wrist | Cables routed through joint bores | Larger bearing diameters give higher moment stiffness, but cable torsion adds a small parasitic load that depends on twist angle |
| Parallel or delta-type wrist | Closed-chain mechanisms | Load shared among several actuators; different force distribution and stiffness properties [Inference: behavior varies by design] |

**Typical axis roles in a roll-pitch-roll spherical wrist (tool pointing along axis 6):**

- **Axis 4** (forearm roll): rotates the whole wrist and tool about the forearm axis. Sees the inertia of everything distal, including axes 5 and 6 housings.
- **Axis 5** (wrist pitch/bend): experiences the largest gravity moment when the tool is horizontal. Carries the payload's moment $m\,g\,\ell$ plus the inertia of the tool rotating about the axis 5 line.
- **Axis 6** (tool roll): rotates only the tool and workpiece. Sees the smallest inertia in most designs, but is critical for process torque (screwdriving, grinding reaction, deburring).

### Load Components

The joint-space dynamics with tool load are:

$$\boldsymbol{\tau} = \mathbf{M}(\mathbf{q})\ddot{\mathbf{q}} + \mathbf{C}(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + \mathbf{G}(\mathbf{q}) + \mathbf{F}_{f}(\dot{\mathbf{q}}) + \mathbf{J}^T\mathbf{F}_{ext}$$

For wrist joints, each term has a characteristic form.

#### 1. Gravity Load

For a wrist joint with axis unit vector $\hat{\mathbf{a}}_j$ passing through a point $\mathbf{p}_j$, and a distal mass $m$ with CoG at $\mathbf{r}_c$ (in the base frame):

$$\tau_{g,j} = \hat{\mathbf{a}}_j \cdot \left[(\mathbf{r}_c - \mathbf{p}_j)\times m\mathbf{g}\right]$$

This is pose-dependent: the same tool produces zero gravity torque about axis 5 when the tool points vertically (CoG on the gravity line through the axis) and maximum torque when the tool is horizontal.

#### 2. Inertial Load

The joint torque needed to accelerate distal inertia about the axis is:

$$\tau_{i,j} = I_j\,\ddot{q}_j, \qquad I_j = \hat{\mathbf{a}}_j^T\,\mathbf{I}_{c}\,\hat{\mathbf{a}}_j + m\,d_j^2$$

where $d_j$ is the perpendicular distance from the CoG to the axis (parallel axis theorem). In a multi-axis motion, the effective inertia is a configuration-dependent element of the mass matrix $\mathbf{M}(\mathbf{q})$, and the off-diagonal terms transmit acceleration of one joint into torque demand on another.

#### 3. Coriolis and Centrifugal Load

Terms of the form $h_{jkl}\,\dot{q}_k\dot{q}_l$ arise from configuration-dependent inertia. For wrist axes at high speed these can be significant for tools with large offset inertia. For example, in a two-axis wrist the coupling torque on axis 5 due to rotation of axis 4 and axis 6 involves products like $\dot{q}_4\dot{q}_6$ scaled by the tool's products of inertia.

#### 4. Gyroscopic Load

A rotating body with angular momentum $\mathbf{H} = \mathbf{I}_c\boldsymbol{\omega}$ that is reoriented at angular rate $\boldsymbol{\Omega}$ imposes a reaction torque:

$$\boldsymbol{\tau}_{gyro} = \boldsymbol{\Omega}\times\mathbf{H} + \mathbf{I}_c\dot{\boldsymbol{\omega}}$$

For a tool spinning about its principal axis at speed $\omega_s$ with axial inertia $I_s$, precessed at rate $\Omega_p$ about a perpendicular axis:

$$\tau_{gyro} = I_s\,\omega_s\,\Omega_p$$

**Example:** A deburring spindle with $I_s = 0.0008$ kg·m² at 12 000 rpm ($\omega_s \approx 1257$ rad/s) reoriented at $\Omega_p = 2$ rad/s:

$$\tau_{gyro} = 0.0008 \times 1257 \times 2 \approx 2.01\ \text{N·m}$$

This torque acts on the wrist axis perpendicular to both the spin and precession axes. It is comparable to gravity torque for a light tool and is often overlooked in sizing. [Inference: the spindle inertia here is illustrative; use the manufacturer's value.]

#### 5. Friction Load

Joint friction includes Coulomb, viscous, and Stribeck components, and is temperature- and speed-dependent:

$$\tau_f = \tau_c\,\text{sgn}(\dot{q}) + b\,\dot{q} + (\tau_s - \tau_c)\,e^{-(\dot{q}/\dot{q}_s)^2}\text{sgn}(\dot{q})$$

Harmonic-drive and cycloidal gearboxes exhibit noticeable torque ripple and hysteresis, and friction rises at low temperature. [Inference: magnitude varies by gearbox model and lubricant condition.]

#### 6. External Process Load

Contact and process forces map to joint torques through the Jacobian transpose. For a force and moment wrench $\mathbf{w} = [\mathbf{f}^T\ \mathbf{n}^T]^T$ at the tool center point (TCP):

$$\boldsymbol{\tau}_{ext} = \mathbf{J}^T(\mathbf{q})\,\mathbf{w}$$

Typical process loads:

| Process | Dominant wrist effect |
| --- | --- |
| Screwdriving / nutrunning | Reaction torque about axis 6 equal to fastening torque |
| Grinding, deburring | Radial and axial force at TCP produces axis 5 and axis 4 moments via lever arm |
| Drilling, milling | Thrust along tool axis and reaction torque; cutting force vibrations excite wrist compliance |
| Press-fit, insertion | Axial force with possible lateral misalignment moment |
| Spot welding gun | Large reaction force and moment from electrode force; heavy gun inertia |
| Palletizing / pick and place | Mainly inertial and gravity loads from part mass |

#### 7. Impact and Shock Load

Collisions, sudden stops (Category 0 or 1 stops), gripper closing on rigid parts, and tool crashes generate short-duration peak torques. An approximate impulse-based estimate for a payload of mass $m$ stopped from speed $v$ over a distance or time determined by structural compliance:

$$F_{peak} \approx \frac{m\,v}{\Delta t}$$

with $\Delta t$ the effective stopping time. Because $\Delta t$ is highly dependent on compliance and controller behavior, peak values should come from measurement or manufacturer guidance. [Speculation: no general closed form; treat as an order-of-magnitude estimate only.]

### Worked Example: Wrist Torque Budget for a Pick-and-Place Move

**Given** (illustrative values):

- Tool + part: $m = 5.0$ kg, CoG offset from axis 5: $\ell = 0.15$ m along the tool axis, tool axis horizontal at the worst pose.
- Inertia of tool + part about axis 5 at the CoG: $I_{c5} = 0.020$ kg·m².
- Axis 5 peak angular acceleration during move: $\alpha_5 = 30$ rad/s².
- Friction torque on axis 5: $\tau_f = 1.5$ N·m.
- Axis 5 continuous torque limit (at joint output): $\tau_{cont} = 18$ N·m; peak limit: $\tau_{peak} = 45$ N·m.

**Step 1: Gravity torque**

$$\tau_g = m\,g\,\ell = 5.0 \times 9.81 \times 0.15 = 7.36\ \text{N·m}$$

**Step 2: Total inertia about axis 5**

$$I_5 = I_{c5} + m\,\ell^2 = 0.020 + 5.0 \times 0.15^2 = 0.020 + 0.1125 = 0.1325\ \text{kg·m}^2$$

**Step 3: Inertial torque**

$$\tau_i = I_5\,\alpha_5 = 0.1325 \times 30 = 3.98\ \text{N·m}$$

**Step 4: Total peak demand** (worst case, all terms aligned; ignoring Coriolis and assuming the motion decelerates against gravity):

$$\tau_{total} = \tau_g + \tau_i + \tau_f = 7.36 + 3.98 + 1.5 = 12.84\ \text{N·m}$$

**Step 5: Check against limits**

- Peak: $12.84 < 45$ N·m, passes with wide margin.
- Continuous: needs the root-mean-square (RMS) torque over the full cycle; if this move is repeated with idle intervals, RMS will be lower than the peak. If the tool is held horizontal for long dwell periods, the gravity torque of 7.36 N·m is present continuously and must be below 18 N·m: passes.

**Output**

The wrist axis operates at roughly 71 percent of its continuous limit only in the worst-case instant ($12.84/18$); with duty cycle averaging, the RMS demand is lower. Gravity contributes 57 percent of the peak, so reducing CoG distance is more effective than reducing acceleration.

### Duty-Cycle Analysis and Equivalent Loads

Motor thermal limits depend on RMS torque; gearbox fatigue life depends on a cubic-weighted average. For a repeating cycle divided into $n$ segments with torque $\tau_k$, duration $t_k$, and speed $\omega_k$:

**RMS torque (thermal):**

$$\tau_{rms} = \sqrt{\frac{\sum_{k=1}^{n}\tau_k^2\,t_k}{\sum_{k=1}^{n}t_k}}$$

**Average output speed:**

$$\bar{\omega} = \frac{\sum_{k=1}^{n}|\omega_k|\,t_k}{\sum_{k=1}^{n}t_k}$$

**Equivalent (average) gearbox torque for fatigue life** (the exponent 10/3 is used for roller bearing-based reducers; some vendors specify 3 for gear-only calculations. Verify with the gearbox manufacturer):

$$\tau_{avg} = \left[\frac{\sum_{k=1}^{n}|\omega_k|\,t_k\,|\tau_k|^{10/3}}{\sum_{k=1}^{n}|\omega_k|\,t_k}\right]^{3/10}$$

**Example: three-segment cycle**

| Segment | Duration $t_k$ (s) | Speed $|\omega_k|$ (rpm at output) | Torque $|\tau_k|$ (N·m) |

|---|---|---|---|

| Accelerate | 0.3 | 5 | 14 |

| Constant velocity | 0.6 | 10 | 8 |

| Decelerate | 0.3 | 5 | 6 |

| Dwell (holding) | 0.8 | 0 | 8 |

RMS torque:

$$\tau_{rms} = \sqrt{\frac{14^2(0.3) + 8^2(0.6) + 6^2(0.3) + 8^2(0.8)}{2.0}} = \sqrt{\frac{58.8 + 38.4 + 10.8 + 51.2}{2.0}} = \sqrt{79.6} \approx 8.92\ \text{N·m}$$

Since $8.92 < 18$ N·m, the thermal limit is satisfied. The dwell segment contributes to RMS because a holding torque still draws motor current (unless a brake holds the load).

### Effects on Accuracy and Dynamics

**Compliance and deflection**

Wrist joints and gearboxes have finite torsional stiffness $k_t$. Under a moment $M$, the angular deflection is:

$$\delta\theta = \frac{M}{k_t}$$

The corresponding TCP error at tool length $L$ is approximately $\delta x \approx L\,\delta\theta$ for small angles. Load-induced deflection is pose-dependent, so it cannot be fully removed by a single calibration offset.

**Example:** With $k_t = 20\,000$ N·m/rad on axis 5, a moment of 12 N·m gives:

$$\delta\theta = \frac{12}{20\,000} = 6\times10^{-4}\ \text{rad}$$

At $L = 0.25$ m: $\delta x \approx 0.15$ mm. [Inference: joint stiffness values vary widely by robot and are typically obtained from measurement or the manufacturer.]

**Vibration and resonance**

The wrist-tool subsystem behaves as a torsional or bending oscillator with natural frequency:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k_t}{I_{eff}}}$$

Adding tool inertia lowers $f_n$. If trajectory or process excitation (for example, tooth-passing frequency in milling) approaches $f_n$, amplified vibration results. Robot machining is particularly sensitive because process forces are periodic. Mitigation options include stiffer tooling, lower inertia, input shaping, jerk-limited trajectories, and avoiding poses near singularities where stiffness drops.

**Backlash and lost motion**

Under dynamic loads that reverse sign (for example a load torque that changes direction during a move), backlash in the wrist gearbox produces position error and impact. Harmonic drives have low but nonzero lost motion; cycloidal drives similar. Pre-loading or unidirectional approach strategies reduce the effect. [Inference: effect is dependent on gearbox type and wear state.]

### Wrist Singularities and Load Amplification

At a wrist singularity (for a roll-pitch-roll wrist, when axis 5 is near 0 degrees, aligning axes 4 and 6), the Jacobian loses rank. Consequences for loading:

- Small Cartesian motions demand very large joint velocities on axes 4 and 6, raising Coriolis and inertial demands.
- Joint torques for a given tool wrench become poorly conditioned.
- Speed limiting or trajectory blending is commonly imposed by controllers near singularities.

**Condition-based indicator:** The manipulability measure $w = \sqrt{\det(\mathbf{J}\mathbf{J}^T)}$ drops toward zero at singularities. Path planning should keep wrist configurations away from low-manipulability regions where loads become unpredictable.

### Manufacturer Ratings and How to Read Them

Datasheets and application manuals usually publish some combination of:

| Parameter | Meaning | Usage note |
| --- | --- | --- |
| Rated payload at wrist | Maximum mass at a reference CoG | Valid only within the load diagram envelope |
| Permissible moment on axis 4/5/6 | Maximum static or quasi-static moment | Compare to $m\,g\,\ell$ plus inertial terms |
| Permissible moment of inertia on axis 4/5/6 | Maximum load inertia about each axis | Exceeding it may force speed reduction |
| Max speed per axis | Nominal angular velocity limit | Reduced with heavy loads on some controllers |
| Repeat torque / average torque | Gearbox catalog parameters | Used in life calculations |
| Load chart | 2D plot of allowed mass versus CoG distance | Must include the tool changer and cable mass |

**Static versus dynamic moment:** Static limits describe holding capacity; dynamic limits include acceleration and are lower or require de-rating. Always include the acceleration component:

$$M_{req} = m\,\ell\,(g + a_n) + I_a\,\alpha$$

where $a_n$ is the peak acceleration component normal to the lever arm. Apply a safety factor per the application's duty and shock exposure. [Inference: typical factors range from about 1.5 to 3; confirm with the manufacturer.]

### Measurement and Monitoring

**Motor current based torque estimation**

Joint torque can be approximated from motor current:

$$\tau_{joint} \approx N\,\eta\,K_t\,i - J_m\,N\,\ddot{q}_m\,N$$

Precisely: $\tau_{joint} = N\,\eta\,(K_t\,i - J_m\,\ddot{\theta}_m) - \tau_{f}$, where $N$ is the gear ratio, $\eta$ efficiency, $K_t$ the motor torque constant, $i$ current, $J_m$ rotor inertia, and $\theta_m$ motor angle. Friction and efficiency uncertainty limit accuracy. [Inference: accuracy varies; often within roughly 10 to 20 percent without joint torque sensors.]

**Joint torque sensors**

Collaborative robots often integrate strain-gauge based torque sensors at each joint, giving direct measurement of loads including external contact, and enabling accurate payload estimation and collision detection.

**Flange F/T sensors**

A six-axis force/torque sensor at the flange measures wrench directly, including tool gravity and inertial reaction. To extract the process wrench, compensate:

$$\mathbf{w}_{proc} = \mathbf{w}_{meas} - \mathbf{w}_{grav}(m,\mathbf{r}_c,\mathbf{R}) - \mathbf{w}_{inertial}(m,\mathbf{I}_c,\mathbf{a},\boldsymbol{\alpha},\boldsymbol{\omega}) - \mathbf{w}_0$$

Neglecting the inertial term causes acceleration-dependent error, which matters for fast motions.

**Condition monitoring**

Trending motor current, torque ripple, vibration spectrum, and temperature by axis can detect gearbox wear, lubricant degradation, or a change in tool mass (for example, a mis-set payload or a dropped part). Wrist axis current rising for the same program at constant tool mass is a wear indicator. [Inference: thresholds are application-specific.]

### Design and Mitigation Strategies

**Reduce load at the source**

- Minimize tool mass and keep the CoG close to the flange and near the axis 5 and axis 4 lines. Inertia grows as $d^2$.
- Locate heavy components (valves, controllers, motors) proximally or on the forearm rather than distal to the flange.
- Route cables and hoses to minimize torsional resistance and drag; use rotary unions or slip rings for continuous rotation tools.

**Balance and counterweight**

- Symmetric tool layouts and counterweights reduce static moment. Adding counterweight raises total mass and inertia, so it is a trade-off; evaluate on both the gravity and inertial terms.
- Some robots have gas-spring or mechanical counterbalance on axes 2 and 3 but not on wrist joints, so wrist balancing relies on tool design.

**Trajectory and control-level mitigation**

- Scale acceleration and jerk limits based on payload state (empty versus loaded).
- Orient the tool to reduce gravity moment during long dwell or slow moves (vertical tool axis reduces axis 5 gravity torque).
- Use model-based feedforward with accurate payload data so tracking error and vibration are minimized.
- Apply input shaping or notch filtering at the first wrist-tool resonance.
- Use time-optimal parameterization with joint torque constraints computed from the current payload.

**Structural measures**

- Increase tool stiffness to raise $f_n$; use hollow or composite structures for high stiffness-to-mass ratio.
- Add mechanical compliance (compliant wrist, remote center compliance device) when contact tasks would otherwise transmit large shock loads to the wrist gearbox.
- Use overload protection: breakaway (crash-protection) couplings, torque limiters, or collision sensors between flange and tool.

### Diagrams

**Wrist load sources and paths**

```mermaid
flowchart LR
    A[Trajectory: velocity, acceleration, jerk] --> D[Wrist joint torque demand]
    B[Tool mass properties: m, CoG, inertia] --> D
    C[Process forces and torques at TCP] --> D
    E[Gravity and pose] --> D
    D --> F[Motor current and thermal load]
    D --> G[Gearbox torque and fatigue life]
    D --> H[Structural deflection and vibration]
    F --> I{Within limits?}
    G --> I
    H --> I
    I -- No --> J[Reduce acceleration, redesign tool, adjust pose, add compliance]
    I -- Yes --> K[Approve program and tool]
```

**Roll-pitch-roll wrist load schematic (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 320" width="560" height="320" font-family="sans-serif" font-size="12">
<title>Roll-pitch-roll wrist load schematic (svg_diagram)</title>
<text x="280" y="22" text-anchor="middle" font-weight="bold">Roll-pitch-roll wrist load schematic (svg_diagram)</text>
<rect x="40" y="130" width="110" height="50" fill="#d9d9d9" stroke="#333" />
<text x="95" y="160" text-anchor="middle">Forearm</text>
<circle cx="190" cy="155" r="26" fill="#ccebc5" stroke="#333" />
<text x="190" y="159" text-anchor="middle">A4</text>
<text x="190" y="205" text-anchor="middle">Roll</text>
<circle cx="270" cy="155" r="26" fill="#b3cde3" stroke="#333" />
<text x="270" y="159" text-anchor="middle">A5</text>
<text x="270" y="205" text-anchor="middle">Pitch</text>
<circle cx="350" cy="155" r="26" fill="#fed9a6" stroke="#333" />
<text x="350" y="159" text-anchor="middle">A6</text>
<text x="350" y="205" text-anchor="middle">Tool roll</text>
<line x1="150" y1="155" x2="164" y2="155" stroke="#333" />
<line x1="216" y1="155" x2="244" y2="155" stroke="#333" />
<line x1="296" y1="155" x2="324" y2="155" stroke="#333" />
<rect x="376" y="145" width="90" height="20" fill="#fbb4ae" stroke="#333" />
<text x="421" y="159" text-anchor="middle">Tool</text>
<circle cx="450" cy="155" r="6" fill="#c00" />
<text x="450" y="185" text-anchor="middle" fill="#c00">CoG</text>
<line x1="450" y1="161" x2="450" y2="240" stroke="#c00" />
<polygon points="450,248 445,236 455,236" fill="#c00" />
<text x="462" y="245" fill="#c00">m·g</text>
<line x1="270" y1="270" x2="450" y2="270" stroke="#333" />
<text x="360" y="288" text-anchor="middle">ℓ (lever arm about A5)</text>
<text x="280" y="310" text-anchor="middle">Loads: gravity moment, inertial torque, gyroscopic and process reaction</text>
</svg>

### Common Failure Modes and Diagnostics

| Symptom | Likely cause | Diagnostic and remedy |
| --- | --- | --- |
| Axis 5 overload or overtemperature alarms | RMS torque above thermal limit; excess CoG distance | Compute RMS with actual payload; shorten tool; reduce dwell holding torque or use brake |
| Premature wrist gearbox wear or backlash growth | Sustained overload, shock loads, inadequate lubrication | Trend torque and vibration; review crash history; evaluate equivalent torque against rated life |
| Position error that varies with wrist orientation | Load-dependent compliance or wrong payload data | Recalibrate payload; consider stiffness compensation; compare error against $M/k_t$ |
| Vibration or chatter during process | Excitation near wrist-tool natural frequency | Change spindle speed or feed; stiffen tool; apply damping or input shaping |
| Axis 6 stalls during screwdriving | Reaction torque exceeds axis 6 torque limit | Compare fastening torque to axis rating; use torque-limited tool or reduce torque setpoint |
| Cable wear or twisting near wrist | Excessive rotation range or poor dress-pack routing | Respect cable rotation limits; reroute; use rotary joint |
| False collision detection during fast wrist moves | Coriolis or gyroscopic terms not modeled; payload error | Re-identify payload; adjust thresholds cautiously; reduce speed |

### Summary of Key Relationships

| Load type | Expression | Main drivers |
| --- | --- | --- |
| Gravity | $\tau_g = m\,g\,\ell\sin\theta$ (with $\theta$ the angle between the lever arm and gravity direction) | Mass, CoG distance, pose |
| Inertial | $\tau_i = (I_c + m\,d^2)\,\alpha$ | Distal inertia, acceleration |
| Gyroscopic | $\tau_{gyro} = I_s\,\omega_s\,\Omega_p$ | Spin speed, reorientation rate |
| Process | $\boldsymbol{\tau}_{ext} = \mathbf{J}^T\mathbf{w}$ | TCP force, tool geometry |
| Equivalent for thermal | $\tau_{rms}$ | Duty cycle |
| Equivalent for fatigue | $\tau_{avg}$ (exponent 10/3 or 3) | Torque history, speed |
| Deflection | $\delta\theta = M/k_t$ | Joint stiffness, moment |
| Natural frequency | $f_n = \frac{1}{2\pi}\sqrt{k_t/I_{eff}}$ | Stiffness, inertia |

**Conclusion**

Wrist joints are the limiting elements in most tooling designs because their compact drives must handle the full gravity, inertial, gyroscopic, and process loads of the end-effector. Accurate dynamic loading analysis combines the tool's mass properties, the pose and trajectory profile, and the process forces into a torque history, then evaluates that history against thermal (RMS), fatigue (equivalent torque), stiffness, and resonance limits. Designing for low, well-centered tool mass, entering correct payload data in the controller, adapting trajectories to the loaded state, and adding compliance or overload protection where impacts are possible together preserve accuracy and gearbox life. Numerical limits, exponents, and stiffness values vary by robot model, gearbox type, and controller version, and must be confirmed against manufacturer documentation.

**Related Topics**

- Payload, center of gravity, and moment of inertia identification and controller entry
- Newton-Euler and Lagrangian formulations of manipulator dynamics
- Gearbox selection, rated life, and equivalent-torque calculations for harmonic and cycloidal drives
- Joint stiffness identification and compliance compensation
- Robotic machining dynamics and chatter avoidance
- Singularity analysis and manipulability for wrist configurations
- Compliant wrists, remote center compliance, and overload protection couplings
- Sensorless and torque-sensor-based collision detection
- Force/torque sensor gravity and inertial compensation
- Time-optimal trajectory planning with torque and thermal constraints