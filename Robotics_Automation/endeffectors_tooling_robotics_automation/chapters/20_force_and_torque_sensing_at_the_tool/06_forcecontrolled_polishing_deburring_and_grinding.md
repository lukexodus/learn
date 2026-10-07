## Force-Controlled Polishing, Deburring, and Grinding


Force-controlled polishing, deburring, and grinding are surface-finishing and material-removal processes in which a robot holds a tool (or a workpiece) against a surface while a tool-mounted force/torque (F/T) sensor, or an equivalent force-regulating device, keeps the contact force close to a target value. Material removal, surface finish, and tool wear in these processes depend strongly on contact force. A position-controlled robot cannot hold force constant over a real part because of part geometry variation, fixture error, tool wear, and the limited absolute accuracy of the robot. Force control replaces exact positioning with regulated interaction, so the tool follows the surface and removes material consistently.

### Purpose and Context

In abrasive and finishing processes, the removal rate and the resulting surface depend on the **normal contact force**, **relative velocity**, **tool condition**, and **contact geometry**. Small position errors translate into large force errors because the contact is stiff:

$$\Delta F \approx k_{eff}\,\Delta z$$

where $k_{eff}$ is the effective stiffness of the robot, tool, abrasive, and workpiece in series and $\Delta z$ is the position error along the surface normal. With $k_{eff} = 10^{5}$ N/m, a 0.2 mm error produces about 20 N, which can be larger than the entire target force of a polishing process.

**Key Points**

- Force control makes the process **repeatable across part-to-part variation and tool wear**, which position control alone cannot do.
- The controlled variable is usually the **normal force** at the tool center point (TCP). Feed velocity and tool speed are separate process parameters that are held constant or scheduled.
- Robot-based finishing has **limited stiffness** compared with machine tools, so vibration and chatter are more limiting than in CNC machining.
- The force signal must be **compensated** (gravity, inertia, bias) and **filtered** so that process vibration is not fed back into the force loop.
- Passive compliance (floating heads, pneumatic actuators) and active force control (F/T sensor plus controller) are complementary. Many production cells use both.

### Process Fundamentals

#### Material Removal and Contact Force

A widely used empirical description of abrasive material removal is Preston's equation:

$$\frac{dh}{dt} = K_p\,p\,v_{rel}$$

where $dh/dt$ is the removal rate (depth per unit time), $p$ is the contact pressure, $v_{rel}$ is the relative sliding velocity between tool and surface, and $K_p$ is the Preston coefficient, which depends on the abrasive, workpiece material, lubricant, and temperature. Contact pressure is force divided by contact area:

$$p = \frac{F_n}{A_c}$$

Implications:

- At constant $v_{rel}$ and contact area, removal rate is proportional to $F_n$, so **holding force constant holds removal rate constant**.
- Contact area changes with surface curvature, tool deformation, and tool wear, so constant force does not always mean constant pressure. Compliant tools (flap wheels, foam pads, belts) change $A_c$ with force.
- Preston's equation is a first-order model. Real processes show threshold forces, saturation, and nonlinear dependence on $F_n$ [Inference: the linear form is a starting approximation and should be validated per process].

**Example: Removal Depth From Force and Speed**

A polishing pad with contact area $A_c = 400\ \text{mm}^2 = 4\times10^{-4}\ \text{m}^2$ presses with $F_n = 20$ N at a relative velocity $v_{rel} = 3$ m/s. Assume a Preston coefficient $K_p = 1\times10^{-13}\ \text{m}^2/\text{N}$ (assumed for illustration).

- Pressure: $p = 20 / (4\times10^{-4}) = 5\times10^{4}$ Pa
- Removal rate: $dh/dt = 10^{-13} \times 5\times10^{4} \times 3 = 1.5\times10^{-8}$ m/s = 0.015 µm/s

**Output:** About 0.9 µm per minute of dwell at a given point. If force drifts by ±30 percent, the local removal rate drifts by about the same fraction, which shows why force regulation directly controls finish uniformity.

#### Process Types and Force Regimes

| Process | Purpose | Typical Force Character | Key Sensitivities |
| --- | --- | --- | --- |
| Polishing | Reduce roughness, produce gloss | Low, steady normal force; fine abrasive or compound | Force uniformity, dwell time, temperature, pad loading |
| Sanding | Smooth or prepare surfaces | Low to moderate force, orbital or belt motion | Pad wear, paper loading, contact angle |
| Grinding (stock removal) | Remove significant material, shape edges or welds | Moderate to high force, high tool speed | Wheel wear, thermal damage, vibration, sparks |
| Deburring | Remove burrs and sharp edges | Variable, follows edge geometry, often low force with compliant tool | Burr size variation, edge location, tool deflection |
| Fettling and weld dressing | Remove casting flash or weld beads | High and variable force | Large geometry variation, tool wear, chatter |
| Belt finishing | Blend and finish surfaces | Force set by contact wheel and belt tension | Belt wear, contact wheel hardness |

### System Architecture

Two configurations are used, and the choice affects the force control design.

```mermaid
flowchart TD
    A{Configuration} --> B[Tool on robot: robot holds the tool and moves over a fixed part]
    A --> C[Part on robot: robot holds the part and presents it to a fixed tool or belt]
    B --> D[F/T sensor between flange and tool or in the tool]
    C --> E[F/T sensor between flange and gripper]
    B --> F[Good for large or heavy parts and fixed fixtures]
    C --> G[Good for small parts, fixed high-power abrasive stations, easier dust and coolant containment]
    D --> H[Sensor sees tool weight, tool reaction forces, and process vibration]
    E --> I[Sensor sees part weight, which changes with each part]
```

| Aspect | Tool on Robot | Part on Robot |
| --- | --- | --- |
| Load parameters | Fixed per tool (until wear changes mass) | Changes per part and after picking |
| Process hardware | Tool-mounted spindle or pneumatic head adds mass and length | Tool is fixed, can be heavy and powerful |
| Contamination | Sensor and robot near abrasive dust and sparks | Robot can be farther from the process |
| Path generation | Path follows the part surface, needs a CAD model or scan | Path follows the tool contact geometry, typically simpler |
| Force direction | Along the local surface normal | Along the fixed tool contact normal |

```mermaid
flowchart LR
    A[Path Planner: CAD, scan, or teach] --> B[Trajectory Generator: feed rate, tool orientation]
    B --> C[Force Controller: admittance, hybrid, or force-regulating actuator]
    C --> D[Robot Motion Interface]
    D --> E[Robot and Tool]
    E --> F[Contact Surface]
    F --> G[F/T Sensor]
    G --> H[Compensation: bias, gravity, inertial, TCP transfer]
    H --> I[Filtering: notch, low-pass]
    I --> C
    I --> J[Process Monitor: force, wear, anomaly detection]
    J --> A
    K[Tool Speed and Coolant Control] --> E
```

### Force Control Strategies

#### Hybrid Force/Position Control

The task frame is set with its $z$ axis along the local surface normal. The normal direction is force-controlled, and the tangential directions follow the programmed feed motion:

| Direction | Control Mode | Objective |
| --- | --- | --- |
| Normal ($z$) | Force | Regulate contact force to $F_{des}$ |
| Tangential along feed ($x$) | Position or velocity | Follow the programmed feed rate |
| Tangential across feed ($y$) | Position | Follow the path, or comply for edge tracking |
| Tilt ($\theta_x, \theta_y$) | Position or moment (near zero for flat pad contact) | Maintain orientation, or comply so a flat tool sits flat on the surface |
| Twist ($\theta_z$) | Position | Maintain orientation about the normal |

The command combines the two parts using a selection matrix $\mathbf{S}$:

$$\mathbf{u} = \mathbf{S}\,\mathbf{u}_{force} + (\mathbf{I}-\mathbf{S})\,\mathbf{u}_{position}$$

#### Normal Force Regulation (Admittance Form)

A common structure is a proportional-integral law that produces a velocity offset along the surface normal:

$$v_n = K_p\,(F_{des} - F_n) + K_i\int (F_{des} - F_n)\,dt$$

where $F_n$ is the measured normal force at the TCP. The offset is added to the nominal feed trajectory. Practical requirements:

- **Saturate** $v_n$ and the integral term (anti-windup), so a loss of contact (running off the edge of a part) does not cause the tool to plunge toward the surface at high speed.
- **Limit the position deviation** from the nominal path, because a drifting surface or a lost contact can otherwise drive the robot far from the planned path.
- Add **feed-forward** of the expected normal force from nominal geometry or a pre-scan where possible, to reduce the load on the feedback loop.

**Example: Loop Gain From a Contact Stiffness Estimate**

For the admittance velocity command $v_n = K_p (F_{des} - F_n)$ and an effective contact stiffness $k_{eff}$, the contact force changes at $\dot{F}_n = k_{eff}\,v_n$ (approximately, when the tool moves into the surface). The closed-loop force dynamics become:

$$\dot{F}_n = k_{eff}\,K_p\,(F_{des} - F_n)$$

which is a first-order response with time constant:

$$\tau_c = \frac{1}{k_{eff}\,K_p}$$

For $k_{eff} = 1\times10^{5}$ N/m and a desired $\tau_c = 0.05$ s:

$$K_p = \frac{1}{k_{eff}\,\tau_c} = \frac{1}{10^{5}\times0.05} = 2\times10^{-4}\ \text{m/(N·s)}$$

**Output:** A gain of $2\times10^{-4}$ m/s per N gives a 50 ms force response in the ideal model, meaning a 10 N error commands 2 mm/s. Real loops have delay from filtering, sensor latency, and the robot interface, so the achievable $\tau_c$ is bounded by the loop delay. Tune from a conservative gain and increase while watching for oscillation, because $k_{eff}$ is higher for stiff parts and lower for compliant abrasives [Inference: stability depends on the delay and the stiffness variation across the part].

#### Stability and Delay Considerations

The force loop closes through the contact stiffness, so the loop gain scales with $k_{eff}$. A gain tuned on a compliant pad may be unstable on a stiff surface or when the tool wears down to a stiff backing. Guidance:

- Tune at the **highest expected contact stiffness**.
- Include the **total loop delay** (sensor conversion, filter, bus, controller) in the stability estimate:

$$T_{delay} = T_{sensor} + T_{filter} + T_{bus} + T_{ctrl}$$

- Keep the loop crossover well below the frequency at which the delay consumes the phase margin. As a rough approximation for a pure integrator-plus-delay loop, the phase margin is $90^\circ - 360^\circ\,f_c\,T_{delay}$, where $f_c$ is the crossover frequency [Inference: simplified model, actual margin depends on the full loop].

#### Impedance and Compliance-Based Control

On torque-controlled robots, impedance control gives a virtual spring between the TCP and a reference surface offset below the true surface. The force then results from the penetration of the reference into the surface:

$$F_n \approx K_d\,\delta_{pen}$$

This yields a stable, force-limited interaction without an explicit outer force loop and is robust to loss of contact, but the force varies with the commanded penetration, so it is less accurate than closed-loop force regulation unless the penetration is adapted.

#### Active Force-Regulating End Effectors

Instead of asking the robot arm to regulate force, a small **actuated compliant tool head** (pneumatic cylinder with a proportional pressure regulator, voice coil, or servo-driven axis) regulates the normal force locally, with the robot providing coarse positioning:

$$F_n \approx P\,A_{cyl} - m_{head}\,g\cos\phi \;\;(\text{plus friction and spring terms})$$

where $P$ is the regulated air pressure, $A_{cyl}$ is the piston area, $m_{head}$ is the moving mass, and $\phi$ is the angle between the cylinder axis and vertical (gravity compensation depends on orientation). Advantages: much higher force bandwidth than the robot, because only the small head mass moves, and constant force without needing a wrist F/T sensor. Limitations: limited stroke, orientation-dependent gravity effects, friction in the cylinder, and lower accuracy at very small forces unless a low-friction design is used.

**Example: Pneumatic Head Sizing**

A pneumatic head with piston diameter 32 mm regulates air at 0.3 MPa, with a moving mass of 1.2 kg operating with the axis vertical and pressing downward.

- Piston area: $A_{cyl} = \pi (0.032)^2/4 = 8.04\times10^{-4}\ \text{m}^2$
- Pneumatic force: $P A_{cyl} = 3\times10^{5}\times8.04\times10^{-4} = 241$ N
- Weight of the moving mass: $1.2\times9.81 = 11.8$ N (adds to the downward force when pressing down)

**Output:** At 0.3 MPa the head produces about 241 N, far above a typical polishing force. For a target of 20 N, the cylinder needs a pressure near $(20-11.8)/8.04\times10^{-4} \approx 10{,}200$ Pa (about 0.01 MPa), a very low pressure that demands a precision regulator. A smaller-bore cylinder gives better resolution at low forces.

#### Hybrid Architecture: Robot Plus Compliant Head

A common high-performance arrangement puts a **fast, low-inertia force-regulating head** on the robot, with an outer robot loop that keeps the head near the middle of its stroke:

- The head handles fast disturbances (surface roughness, edges, vibration)
- The robot outer loop handles slow geometry variation by moving to keep the head displacement centered
- The F/T sensor (or head position) provides feedback for both loops

The two loops must be separated in bandwidth (the outer loop much slower than the inner) to avoid interaction [Inference: a bandwidth ratio of several times is common practice].

### Path Generation and Surface Following

#### Path Sources

| Source | Description | Considerations |
| --- | --- | --- |
| Manual teach | Operator jogs and records points | Simple, low accuracy on curved surfaces, time-consuming |
| CAD-based offline programming | Path generated from a model | Needs cell calibration, actual part deviates from CAD |
| 3D scan or vision-based | Path generated from measured geometry | Handles part variation, needs calibration and processing |
| Force-guided teach (hand guiding) | Operator guides the tool with force sensing | Fast for complex parts, depends on accurate gravity compensation |
| Adaptive online correction | Path corrected from force or laser sensors during the process | Robust to variation, more integration effort |

#### Orientation Control

Tool orientation relative to the surface normal strongly affects the process:

- **Flat pads and wheels**: keep the tool axis aligned with the surface normal so that the contact patch is uniform. Tilt errors concentrate pressure on an edge:

$$p_{edge} \gg p_{mean}\quad\text{for tilt}\ \theta > \theta_{tol}$$

- **Belt and contact wheel finishing**: the contact angle sets the effective radius and pressure distribution
- **Deburring tools** (rotary files, brushes, blades) require an orientation set by the edge geometry, and often a tilt to keep the cutting edge at the correct angle

Orientation compliance (moment nulling about the tangential axes) lets a flat pad settle onto the surface. The moment measured at the TCP indicates the tilt direction, and a small correction reduces it:

$$\Delta\boldsymbol{\theta} = -K_\theta\,\mathbf{M}_{\parallel}$$

where $\mathbf{M}_{\parallel}$ contains the moment components about axes tangent to the surface, referenced at the pad contact point. This depends on an accurate TCP definition, since the moment is referenced to it.

#### Normal Estimation

The surface normal can come from CAD, a scan, or estimated online from the force direction (the contact force from a frictionless tool lies along the normal, but friction adds a tangential component):

$$\mu_{app} = \frac{\lVert\mathbf{F}_t\rVert}{F_n}$$

where $\mathbf{F}_t$ is the tangential force component and $\mu_{app}$ is the apparent friction ratio. Friction in abrasive processes is significant, so the force direction alone is a biased normal estimate. Correction requires knowledge of the friction level, or a dither motion that averages the friction contribution [Inference: performance depends on friction stability and sensor accuracy].

### Compensation, Sensing, and Filtering

#### Wrench Compensation

The measured wrench must be converted to the contact wrench at the TCP:

$$\mathbf{w}_{contact} = \mathbf{w}_{raw} - \hat{\mathbf{w}}_0 - \mathbf{w}_{gravity} - \mathbf{w}_{inertial}$$

Gravity compensation is critical in finishing because the tool orientation changes across a curved part. A 3 kg tool with a 1 degree orientation error gives about $3\times9.81\times0.0175 \approx 0.5$ N of false force, which is significant for a 5 to 10 N polishing target. The tool mass changes with wear and with abrasive consumption, so periodic re-identification is needed [Inference: interval depends on wear rate].

Process-specific disturbances that add to the reading:

- **Tool weight change** from wear or abrasive removal
- **Hose and cable tension** (dust extraction, coolant, air lines) that varies with pose
- **Unbalanced rotating tools**, producing a once-per-revolution force disturbance
- **Reaction torque** from a spinning tool (about the tool axis), which is a real load but not a contact force to regulate

#### Vibration and Chatter in the Signal

Process vibration is large in grinding and deburring. Sources: tool imbalance, abrasive grain impacts, wheel out-of-roundness, gear meshing in the spindle, and robot structural modes. The tool speed and its harmonics appear as narrowband peaks in the force spectrum:

$$f_{rot} = \frac{N_{rpm}}{60}$$

**Example: Tool Speed Disturbance**

A grinding wheel spins at 6000 rpm, so $f_{rot} = 100$ Hz. The force loop bandwidth is 10 Hz.

- The 100 Hz component is 10 times above the loop bandwidth and should be removed from the feedback path, either by a notch filter at 100 Hz (and 200 Hz for the second harmonic) or by a low-pass filter with a cutoff between 10 Hz and 100 Hz.
- Placing a moving-average window equal to one revolution ($N = f_s/f_{rot}$ samples) nulls the disturbance and its harmonics. At $f_s = 1000$ Hz, $N = 10$ samples, with a delay of about $(N-1)/(2f_s) = 4.5$ ms.

**Output:** The rotation-frequency disturbance is removed with a filter that adds only a few milliseconds of delay, small compared with the 10 Hz loop's response time. If the spindle speed varies, adapt the notch or the moving-average length to the measured speed.

Filter choices trade noise against delay. Heavier filtering reduces feedback noise but adds phase lag that destabilizes the stiff contact loop, so keep the in-loop filter light and remove disturbances at the source where possible (balancing, dressing the wheel, isolating the spindle).

#### Sensor Selection Considerations

| Consideration | Guidance |
| --- | --- |
| Range | Cover peak process and gravity loads with margin, since finishing forces are usually modest compared with tool weight |
| Resolution and noise | Must resolve a small fraction of the target force, which favors lower-range, low-noise sensors when forces are small |
| Overload | Must exceed crash and stall loads, or use passive overload protection |
| Environment | Dust, coolant, sparks, and heat call for sealing, shielding, and thermal isolation |
| Bandwidth and interface | Deterministic, low-latency interface, sample rate well above loop bandwidth |
| Mounting | Consider thermal isolation from hot tools and protection from abrasive contamination |

### Process-Specific Guidance

#### Polishing

- Use **low, steady force** (often a few newtons to tens of newtons, depending on the tool and material) and constant pad speed
- Manage **pad loading and wear**: compound distribution and pad glazing change the effective friction and removal rate, so monitor tangential force and the ratio $\mu_{app}$ as a health signal
- Control **temperature**: excess dwell or force heats the surface and the pad, which can burn paint or discolor metal, so limit dwell time and force
- Maintain **overlapping passes** with constant feed rate. Removal depth per pass scales as $1/v_{feed}$ for a fixed force:

$$h_{pass} \propto \frac{F_n}{v_{feed}}$$

- Avoid **dwell at path start and end**, where the robot decelerates and accumulates extra removal; ramp force with velocity or lift the tool at path ends

#### Deburring

- Burrs vary in size and location, so **compliant tools** (floating spindles, radial-compliance heads, brushes) plus force control are common
- Use **edge tracking**: lateral force or tool deflection indicates the edge position, and the path is corrected to follow it
- Limit force to avoid **over-deburring** (removing base material or creating a chamfer of uncontrolled size)
- Detect **tool wear** by rising force needed for the same removal or by changing tangential force
- For rotary deburring tools, the cutting force reaction acts tangentially, so the force-controlled direction should be chosen to match the process (radial to the tool for edge deburring)

**Example: Deflection-Based Edge Following**

A radially compliant deburring spindle has lateral stiffness $k_r = 2$ N/mm. The desired contact force against the edge is 6 N.

- Nominal deflection: $\delta_{des} = F_{des}/k_r = 6/2 = 3$ mm
- If the measured deflection is 4.2 mm (from a displacement sensor), the force is $2\times4.2 = 8.4$ N, and the path is corrected by about 1.2 mm away from the edge.

**Output:** Holding deflection at 3 mm regulates the radial force at about 6 N, and any change in deflection indicates burr size or edge position variation. This gives force regulation with a displacement sensor instead of an F/T sensor, which is common in compliant deburring tools.

#### Grinding and Fettling

- **Higher forces** and material removal rates make thermal damage (burn, temper change) and wheel wear key concerns
- **Wheel wear** reduces diameter and changes the TCP. The relationship between wheel radius loss and TCP shift must be tracked, otherwise contact geometry and surface speed change:

$$v_s = \pi D_w N_{rpm}/60$$

where $D_w$ is the wheel diameter, so wear reduces surface speed at fixed rpm. Some systems increase rpm to compensate, within the wheel's rated maximum speed.

- Use **force control plus a feed-rate limit** so that stock removal per pass stays within the tool's and robot's capability
- **Dress or replace** wheels on a schedule based on measured force, power, or removed volume
- The sparks, dust, and heat require sealing and thermal management for the sensor and robot

Grinding force components:

$$F_n \approx \frac{F_t}{\mu_g}$$

where $F_t$ is the tangential (cutting) force and $\mu_g$ is the grinding force ratio (tangential to normal), which typically drops as the wheel dulls and rises for sharp grits [Inference: the ratio varies widely with the material and wheel]. Rising normal force for the same removal signals a dulling wheel.

#### Belt and Contact Wheel Finishing

- Belt tension, contact wheel hardness, and wrap angle set the contact pressure distribution
- In the part-on-robot configuration, the robot presses the part against the belt with regulated force and rolls the part edge across the contact wheel to blend curved surfaces
- Belt wear is monitored through force or removal per unit time, and belt changes are scheduled from that trend

### Wear Compensation and Process Monitoring

Tool wear changes geometry, cutting ability, and mass. Strategies:

| Strategy | Description | Notes |
| --- | --- | --- |
| Time or count based replacement | Change the tool after a fixed time or part count | Simple, may be wasteful or late |
| Force-based monitoring | Track normal force needed or tangential force for a reference operation | Requires a stable baseline |
| Power or current monitoring of the spindle | Rising power indicates a dull tool | Independent of the robot F/T sensor |
| TCP re-measurement | Touch probe or laser measures tool length or radius | Direct wear measurement |
| Removed-volume model | Estimate wear from the integrated removal | Model-dependent [Inference] |
| Surface inspection feedback | Measure roughness or gloss after the process | Closes the loop on quality, adds inspection time |

A simple health indicator is the ratio of tangential to normal force, which changes with tool condition:

$$\mu_{app} = \frac{F_t}{F_n}$$

Alarm when $\mu_{app}$ leaves a band established from good-tool baseline data, and log it with part ID and tool age.

**Force-Based Process Envelope**

Store the force signal along the path and compare it against an envelope learned from acceptable runs:

$$F_{low}(s) \le F_n(s) \le F_{high}(s)$$

where $s$ is the path parameter. Excursions flag geometry defects, fixture shifts, tool wear, or contact loss, and can trigger a rework, tool change, or stop.

### Safety and Protective Behavior

- **Hard limits** on force, moment, tool speed, and position deviation from the nominal path, with an immediate retreat on violation
- **Loss-of-contact handling**: when the force falls to zero (edge of part, part missing), the force controller must not drive the tool into free space at high speed. Saturate the velocity and the position offset, and add a **surface-lost timeout**
- **Stall and kickback**: grinding wheels and belts can catch on edges and produce sudden forces. Passive overload protection and a fast force-limit reaction help limit damage [Inference: reaction depends on filter and bus delay]
- **Rotating tool hazards**: guarding, tool speed interlocks, and rated wheel speed limits are governed by machinery safety practice and applicable standards for abrasive tools [verify applicable standards for your region, for example ISO 12100 and abrasive-product safety standards]
- **Sparks, dust, and fumes**: fire and explosion risk from combustible dust (aluminum, magnesium, titanium fines) requires extraction, dust management, and hazard assessment [verify local regulations]
- **Thermal and noise exposure** for personnel near the cell
- **Force-limited collaborative use** of finishing tools requires a full risk assessment, and standard F/T sensors are generally equipment and process sensors that are not safety-rated by default. Any safety function must meet the performance level required by the assessment, for example under ISO 13849-1, with robot and collaborative requirements per ISO 10218 and ISO/TS 15066 [verify current editions and applicability]
- Detect and react safely to **invalid sensor data** (saturation, stale samples, communication loss)
- Manufacturer specifications for sensors, tools, and robots vary, so validate on the actual installation with the process running

### Setup and Tuning Procedure

1. **Define the process window**: target normal force, tool speed, feed rate, tool orientation, and allowable ranges, from process trials or supplier guidance.
2. **Choose the configuration**: tool on robot or part on robot, and passive, active, or hybrid force regulation.
3. **Mount and calibrate the sensor**, including gravity compensation, TCP calibration, and a contact-free orientation sweep in the orientations used.
4. **Measure baseline noise** with the tool running (no contact) and identify spectral peaks (tool rpm, harmonics, structural modes).
5. **Configure filters**: notch or moving-average nulls at the tool rotation frequency, light low-pass in the loop.
6. **Tune the force loop** on a representative flat surface at low force, increasing gain stepwise until just below oscillation, then reduce gain for margin. Repeat at the stiffest expected contact.
7. **Add limits**: force, position offset, velocity, surface-lost timeout.
8. **Validate on real geometry**, including edges, curvature, and the extremes of part variation.
9. **Establish the process envelope** from good runs, and set monitoring alarms.
10. **Define maintenance**: sensor re-zero and gravity re-identification intervals, tool wear checks, and TCP re-measurement.

**Example: Force Tracking Acceptance Criteria**

A polishing task specifies a target force of 15 N with an acceptable band of ±3 N over 95 percent of the path.

- Acceptance metric: fraction of samples with $|F_n - F_{des}| \le 3$ N
- Measured over a test path: 4,760 of 5,000 samples in band, so 95.2 percent

**Output:** The loop meets the criterion. If the fraction were lower, examine whether the errors cluster at path corners (acceleration effects), on high-curvature regions (normal estimation errors), or at path start (contact transients), and tune the corresponding part of the controller.

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Force oscillates during contact | Loop gain too high for the contact stiffness, excess delay, low damping | Reduce gain, retune at the highest stiffness, lower filter lag |
| Force too noisy to regulate | Tool vibration, imbalance, EMI, low-range sensor mismatch | Balance the tool, notch the rotation frequency, improve shielding, isolate vibration |
| Uneven finish with stripes | Force ripple, feed rate variation, tool wear, path overlap error | Check force tracking, smooth the feed profile, adjust the overlap |
| Extra removal at path start or end | Deceleration dwell, force overshoot at contact | Ramp force with velocity, lift the tool at path ends, limit the contact transient |
| Tool leaves the surface on curved areas | Normal direction error, path deviation, slow loop | Improve the path source, add feed-forward, increase loop bandwidth if stable |
| Tool digs in at edges | Loss of contact followed by a plunge, integrator windup | Saturate velocity and offset, clamp the integrator, add edge detection |
| Force offset that changes with orientation | Gravity compensation error, cable forces | Re-identify tool parameters, re-route hoses and cables |
| Force drifts over a long run | Thermal drift of the sensor, tool wear changing mass | Warm-up, periodic free-air re-zero, mass update with wear |
| Flat pad wears on one edge | Tilt error, missing orientation compliance | Add moment nulling, correct the orientation reference, verify the TCP |
| Burn marks or discoloration | Excess force, dwell, or tool speed, dull tool, lack of coolant | Reduce force or dwell, dress or replace the tool, check coolant |
| Chatter marks | Robot structural mode excited by the process, wheel out-of-round | Change tool speed, stiffen the setup, balance or dress the wheel, reduce force |
| Rising force required over time | Tool wear or loading | Replace or dress the tool, update wear compensation |
| Missed burrs | Path error, force too low, tool worn | Improve edge localization, adjust the force, check the tool |
| Sensor readings jump after a stall or crash | Overload shifted the calibration, loosened mount | Inspect, re-torque, re-zero, re-verify, recalibrate if needed |
| Force control reacts late to edge impacts | Filter and bus delay | Shorten the delay, use a faster limit-checking path, add passive compliance |

### Implementation Checklist

1. Select the configuration (tool on robot or part on robot) and the force regulation approach (robot, active head, or hybrid).
2. Size the sensor for range, resolution, overload, and environment, and protect it from heat, dust, and sparks.
3. Mount and calibrate the sensor, and verify gravity compensation across the orientations used.
4. Calibrate the TCP and re-verify after tool changes or wear.
5. Characterize the process vibration spectrum and configure notch or moving-average filtering.
6. Tune the normal-force loop at the highest expected contact stiffness with saturation and anti-windup.
7. Implement orientation compliance for flat-pad processes and edge tracking for deburring.
8. Generate paths from a source suited to part variation, with feed-forward force where possible.
9. Implement loss-of-contact handling, force and offset limits, and fast retreat.
10. Establish force envelopes, wear indicators, and tool-change criteria.
11. Address dust, spark, thermal, and guarding hazards through a documented risk assessment.
12. Validate across the extremes of part and tool variation and schedule periodic re-verification.

### Conclusion

Force-controlled polishing, deburring, and grinding replace precise positioning with regulated contact, so that removal rate and surface quality stay consistent despite geometry variation, fixture error, and tool wear. Because removal depends on contact pressure, regulating the normal force at the TCP, while holding feed rate and tool speed, is the most direct way to control the process. Robust systems combine a properly mounted and compensated F/T sensor, filtering that removes tool-rotation disturbances without adding destabilizing delay, a loop tuned for the stiffest contact and bounded by saturation and loss-of-contact handling, and, often, a fast active or passive compliant head that absorbs disturbances faster than the robot can. Process monitoring through force envelopes and wear indicators extends the benefit beyond regulation to quality assurance and predictive tool replacement, while safety practice for rotating tools, dust, and sparks remains a separate, documented requirement.

**Related Topics**

- Six-axis force/torque sensor principles
- Sensor mounting, calibration, and gravity compensation
- Signal conditioning, filtering, and noise management
- Force-controlled assembly and insertion
- Floating heads and constant-force compliance tooling
- Hybrid force/position control and task frame formalism
- Chatter and vibration in robotic machining and grinding
- Path planning from CAD and 3D scans for surface finishing
- Tool wear monitoring and TCP compensation
- Combustible dust management and guarding for abrasive processes