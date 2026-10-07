## Force-Controlled Assembly and Insertion


Force-controlled assembly and insertion is the use of tool-mounted force/torque (F/T) feedback to guide a robot through mating operations such as peg-in-hole, connector mating, snap-fit, press-fit, screw starting, and gear meshing. Instead of relying only on positional accuracy, the robot **senses the contact wrench** and adjusts its motion, so that lateral and angular errors between the parts are corrected through the contact itself. The approach handles tight clearances, part-to-part variation, and fixture error that pure position control cannot, while limiting contact forces to values the parts can tolerate.

### Purpose and Context

Assembly tolerances are often tighter than robot absolute accuracy and sometimes tighter than repeatability once fixture, part, and grip variation are added. A position-controlled robot commanding a peg toward a hole with a small misalignment builds up contact force rapidly, because the contact stiffness is high relative to the positioning error:

$$F \approx k_{contact}\,\delta_{err}$$

where $k_{contact}$ is the effective contact stiffness (robot, tool, sensor, and parts in series) and $\delta_{err}$ is the position error along the constrained direction. A 0.1 mm error against a contact stiffness of $10^{6}$ N/m produces about 100 N. Force feedback (active compliance) converts this into a bounded, regulated interaction.

**Key Points**

- Force control does not replace good part design. **Chamfers, lead-ins, and guided features** reduce the force-control burden and should be specified first.
- Force-controlled assembly has four functional layers: **approach and contact detection**, **alignment or search**, **insertion with force regulation**, and **verification** (success detection and quality monitoring).
- Passive compliance (see remote center compliance devices) and active compliance are complementary. Passive devices respond instantly, while active control adapts, searches, and logs data.
- The wrench must be **compensated** (gravity, inertial, bias) and **referenced to the correct point** (the tool center point) before it is a valid basis for control.

### Insertion Mechanics

#### Contact States

During peg-in-hole insertion the peg passes through recognizable contact states, each with a distinct force signature:

| State | Description | Typical Force Signature |
| --- | --- | --- |
| Free space | No contact | Near zero after compensation |
| Surface contact | Peg tip touches the part face | Step in axial force $F_z$, small lateral forces |
| Search | Peg slides on the surface looking for the hole | Approximately constant $F_z$, friction-related lateral force |
| Chamfer or edge engagement | Peg tip enters the chamfer or hole edge | Drop in $F_z$, growth in lateral force and moments |
| One-point contact | Peg touches one side of the hole | Lateral force in one direction, moment about the perpendicular axis |
| Two-point contact | Peg touches opposite sides of the hole at different depths | Opposing lateral forces, high moment, risk of wedging |
| Full insertion | Peg advances with sliding friction | Steady $F_z$ from friction, small lateral and moment signals |
| Bottoming or seating | Peg reaches a hard stop | Sharp rise in $F_z$ |

State recognition from the wrench is the basis of many strategies, because the appropriate action differs per state.

#### Wedging and Jamming

**Wedging** is a geometric condition in which a tilted peg contacts the hole at two points, and friction prevents it from advancing. **Jamming** is a force-balance condition in which the applied force cannot overcome the friction and constraint forces even without geometric wedging. For a rigid peg of diameter $d$ inserted to depth $\ell$ with friction coefficient $\mu$ and no lateral compliance, a simplified planar analysis gives a tendency to wedge when:

$$\frac{\ell}{d} \gtrsim \frac{1}{2\mu}$$

under an unfavorable point of force application [Inference: simplified planar approximation; real behavior depends on chamfers, clearance, and where the force acts]. The practical lesson is that insertion succeeds when the applied force acts at a location that keeps the contact forces inside the friction cone, which is what a well-placed compliance center or an appropriately tuned controller achieves.

#### Clearance and Tilt Limits

With radial clearance $c$ per side and engagement length $\ell_{eng}$, the maximum tilt at which the peg can still enter is approximately:

$$\theta_{max} \approx \frac{2c}{\ell_{eng}}$$

Tight clearances and long engagement lengths make angular alignment critical. For an insertion with $c = 0.02$ mm and $\ell_{eng} = 20$ mm:

$$\theta_{max} \approx \frac{2\times0.02}{20} = 0.002\ \text{rad} \approx 0.11^\circ$$

**Output:** The peg must be aligned within about 0.1 degrees over a 20 mm engagement. Robot orientation error, grip tilt, and part tilt often exceed this, which is why insertion of deep tight fits relies on compliance or force-guided alignment rather than positioning alone.

#### Lateral Capture Range

A chamfer of width $w_c$ extends the lateral capture range approximately to:

$$\Delta_{capture} \approx c + w_c$$

If the combined lateral position uncertainty exceeds $\Delta_{capture}$, a search strategy is required. If it lies within, a compliant or force-guided straight insertion suffices.

### Architecture of a Force-Controlled Assembly System

```mermaid
flowchart LR
    A[Task Planner and Program] --> B[Motion Generator: approach, search, insertion trajectories]
    B --> C[Force Controller: admittance, impedance, or hybrid]
    C --> D[Robot Motion Interface]
    D --> E[Robot and Tool]
    E --> F[Contact with Parts]
    F --> G[Six-Axis F/T Sensor]
    G --> H[Compensation: bias, gravity, inertial, TCP transfer]
    H --> I[Filtering]
    I --> C
    I --> J[State Detector: contact, entry, seated, jam]
    J --> A
    E --> K[Position Feedback]
    K --> J
    K --> C
    J --> L[Quality Monitor: force-displacement signature, logging]
```

Requirements for the architecture to work:

- **Low and deterministic latency** between sensing and command. Delay and jitter reduce stability margin in stiff contact.
- **Synchronized force and position data**, needed for state detection and force-displacement signatures.
- **A valid compensated wrench at the TCP**, not the raw sensor reading.
- **Bounded actions**: force, velocity, and displacement limits on every commanded correction.

### Control Strategies

#### Position-Based Compliance via Admittance Control

Admittance control converts measured force into a commanded motion by emulating a virtual mass-spring-damper. The robot is position-controlled at the inner level, which is the common structure for industrial robots that accept position or velocity commands:

$$M_d\,\ddot{\mathbf{x}}_c + D_d\,\dot{\mathbf{x}}_c + K_d\,\mathbf{x}_c = \mathbf{F}_{ext} - \mathbf{F}_{des}$$

where $\mathbf{x}_c$ is the commanded offset from the reference trajectory, $M_d$, $D_d$, $K_d$ are the virtual inertia, damping, and stiffness (diagonal matrices in the task frame), $\mathbf{F}_{ext}$ is the measured contact wrench, and $\mathbf{F}_{des}$ is the desired contact wrench. A low $K_d$ makes the robot yield to lateral forces (soft in lateral directions), while a higher value along the insertion axis maintains the push.

Design notes:

- Choose $D_d$ for a damping ratio near or above 1 in contact directions to avoid oscillation, computed against the estimated contact stiffness [Inference: the appropriate ratio depends on contact stiffness and delay].
- Stability degrades as environment stiffness rises and as loop delay grows, so tune on the real parts and verify at worst-case stiffness [Inference: behavior depends on the robot's inner loop and interface].

**Example: Lateral Admittance Gain**

A peg-in-hole task requires the robot to yield laterally so that 1 N of lateral force produces about 0.2 mm/s of corrective velocity in steady state. With a pure damper ($K_d = 0$), the steady-state velocity is:

$$\dot{x}_c = \frac{F}{D_d} \;\Rightarrow\; D_d = \frac{1\ \text{N}}{0.0002\ \text{m/s}} = 5000\ \text{N·s/m}$$

**Output:** A lateral virtual damping of about 5000 N·s/m gives the requested response. A 5 N lateral force would then command 1 mm/s. Higher damping is more stable but corrects slowly, while lower damping corrects faster but risks oscillation.

#### Impedance Control

Impedance control regulates the relationship between motion error and force at the joint or Cartesian level, and is natural on robots with torque-controlled joints:

$$\mathbf{F}_{ext} = M_d\,\ddot{\tilde{\mathbf{x}}} + D_d\,\dot{\tilde{\mathbf{x}}} + K_d\,\tilde{\mathbf{x}}, \qquad \tilde{\mathbf{x}} = \mathbf{x} - \mathbf{x}_{ref}$$

It gives a well-defined stiffness in each direction without an outer force loop, and works with or without a wrist F/T sensor (joint torque sensing may replace it).

#### Hybrid Force/Position Control

Hybrid control splits the task frame into **force-controlled** and **position-controlled** directions using a selection matrix $\mathbf{S}$:

$$\mathbf{u} = \mathbf{S}\,\mathbf{u}_{force} + (\mathbf{I} - \mathbf{S})\,\mathbf{u}_{position}$$

For peg-in-hole with the task frame $z$ axis along the hole axis:

| Direction | Control Mode | Typical Objective |
| --- | --- | --- |
| $z$ (insertion axis) | Force or velocity with force limit | Push at a target force, or advance at a set speed while limiting force |
| $x, y$ (lateral) | Force (target near zero) | Comply with lateral contact forces |
| $\theta_x, \theta_y$ (tilt) | Moment (target near zero) | Self-align to the hole axis |
| $\theta_z$ (twist about hole axis) | Position or torque | Rotate to match keyed features, or comply if symmetric |

A force-controlled direction commanded to zero force behaves as a **compliant direction**: the robot moves until the contact force vanishes.

#### Force Regulation Along the Insertion Axis

A common law for the axial direction is a proportional-integral force controller producing a velocity command:

$$v_z = K_p\,(F_{des} - F_z) + K_i\int (F_{des} - F_z)\,dt$$

with saturation limits on $v_z$ and on the integrator (anti-windup). Guidance:

- Use **velocity limits** near contact so that the impact force stays bounded. The approximate peak force from a contact at speed $v$ into an effective stiffness $k$ with effective mass $m$ is $F_{peak} \approx v\sqrt{k\,m}$, so:

$$v_{contact} \le \frac{F_{allow}}{\sqrt{k\,m}}$$

- Use **integral action carefully**: it helps hold a target force against friction but can wind up during jams, so clamp it.
- Consider **feed-forward** of the expected friction force to improve tracking.

**Example: Approach Speed Limit**

Effective stiffness $k = 2\times10^{5}$ N/m, effective moving mass $m = 1.5$ kg, allowable contact force $F_{allow} = 10$ N.

$$v_{contact} \le \frac{10}{\sqrt{2\times10^{5}\times1.5}} = \frac{10}{547.7} \approx 0.018\ \text{m/s}$$

**Output:** Approach speed at first contact should be about 18 mm/s or lower to keep the impact spike within 10 N. The robot should switch to this speed just before the expected contact height, using a guard distance based on the position uncertainty.

### Contact Detection

Reliable contact detection triggers the switch from free motion to compliant behavior.

| Method | Description | Considerations |
| --- | --- | --- |
| Force threshold | $\lVert\mathbf{F}\rVert$ or $F_z$ exceeds a threshold | Simplest, threshold must exceed noise and residual compensation error |
| Force rate threshold | $\dot{F}$ exceeds a limit | Faster detection, needs a filtered derivative |
| Position deviation | Actual position differs from commanded | Requires accurate kinematics and tracking |
| Combined with hysteresis | Separate on and off thresholds | Avoids chatter |
| Motor current or joint torque | Uses drive signals | Useful as a backup, lower sensitivity |

Set the threshold from the measured noise and compensation error, for example:

$$F_{th} \ge n_\sigma\,\sigma_F + \delta F_{comp}$$

where $\sigma_F$ is the RMS force noise, $n_\sigma$ is a safety multiple (commonly 4 to 6), and $\delta F_{comp}$ is the residual gravity and bias compensation error [Inference: multiple depends on the required false-trigger rate].

### Alignment and Search Strategies

When the position uncertainty may exceed the capture range, the robot searches for the hole while maintaining light contact.

#### Spiral Search

The tool moves outward along a spiral while pressing lightly along $z$. In Cartesian coordinates, an Archimedean spiral:

$$x(t) = \frac{p}{2\pi}\,\theta(t)\cos\theta(t), \qquad y(t) = \frac{p}{2\pi}\,\theta(t)\sin\theta(t)$$

where $p$ is the radial pitch per revolution. Choose $p$ smaller than the capture diameter (so no hole location is skipped), commonly $p \le 1$ to $1.5$ times the capture radius [Inference: depends on chamfer geometry and the reliability of hole detection]. The hole is detected by a drop in $F_z$ or a change in the vertical position of the tool, since the peg tip moves down into the hole.

**Example: Spiral Search Time**

Search radius $R = 3$ mm, pitch $p = 0.5$ mm, tangential speed $v_t = 2$ mm/s.

- Number of turns: $N = R/p = 6$
- Approximate path length: $L \approx \pi N (R) = \pi \times 6 \times 3 \times \frac{1}{1}\ \text{mm}$ where the mean radius is $R/2$, so $L \approx 2\pi\,\bar{r}\,N = 2\pi\times1.5\times6 \approx 56.5$ mm
- Worst-case time: $t \approx L/v_t = 56.5/2 \approx 28$ s

**Output:** A worst-case search of about 28 s. To reduce cycle time, improve the initial position estimate with vision or reduce the search radius, and use a higher speed if the force signature can still be detected at that speed.

#### Raster and Grid Search

Systematic scanning along parallel lines, with line spacing chosen from the capture range. It is simple and deterministic, but slower than a spiral for symmetric uncertainty distributions.

#### Tilt and Rock (Wiggle) Strategies

The tool applies small angular oscillations about lateral axes while pressing along the axis. The tilt helps the leading edge find the hole and can free a partially wedged peg. Amplitudes should be small and bounded by the clearance-derived tilt limit.

#### Force-Guided Alignment from Moments

When the peg is in one-point contact, the measured moment and force direction indicate which way the hole lies. For a lateral contact force $F_\perp$ and moment $M_\perp$ measured at the TCP, the contact location relative to the axis can be estimated in a simplified model. A correction motion is then commanded to reduce the moment:

$$\Delta\boldsymbol{\theta} = -K_\theta\,\mathbf{M}_{\perp}$$

with $K_\theta$ chosen small enough for stability and saturated to the tilt limit. This is a form of moment-nulling alignment and works best when the wrench is accurately referenced to the peg tip.

#### Learning-Based Approaches

Reinforcement learning and imitation learning policies map force, position, and sometimes vision to motion commands for insertion. They can handle complex geometry and variation, but performance varies with training data, sensing, and task variation, and they require careful validation, safety limits, and monitoring before production use [Inference: reliability depends on training coverage and the deployment domain].

### Insertion Phase

After alignment, the robot advances the part with regulated axial force and compliant lateral and tilt directions.

#### Managing Friction and Interference Fits

For clearance fits, insertion force is dominated by friction from residual contact. For interference (press) fits, insertion force rises with the interference and engagement length, and the force-displacement curve is a quality signal. A simple estimate of press-in force is:

$$F_{press} \approx \mu\,p_c\,\pi\,d\,\ell_{eng}$$

where $p_c$ is the contact pressure at the interface (from the interference, materials, and geometry via thick-walled cylinder theory), $d$ is the diameter, and $\ell_{eng}$ is the engaged length [Inference: a first-order estimate that depends on the contact pressure model and friction assumptions; validate by measurement].

#### Vibratory and Dither Assistance

A small oscillation superimposed on the insertion motion (translational or rotational) reduces effective friction and helps the peg seat. Amplitude and frequency must stay within the compliance and clearance of the joint. This can be implemented as a sinusoidal offset added to the admittance output.

#### Rotational Insertion (Threads and Bayonets)

For screwing and threaded parts, the axial force is regulated to maintain thread engagement while the torque about the axis is monitored:

- **Thread start detection**: axial force drops or the tool advances as the first thread engages
- **Cross-threading detection**: torque rises before the expected axial advance
- **Torque-angle signature**: the torque as a function of rotation angle characterizes seating and final tightening

Monitor $M_z$ along the twist axis, which must be well calibrated for this application because of cross-talk considerations.

### Application Patterns

| Task | Force Strategy | Typical Key Signals |
| --- | --- | --- |
| Peg-in-hole, close clearance | Admittance or hybrid control with moment nulling, spiral search if needed | $F_z$ drop at entry, lateral force and tilt moments |
| Connector mating | Compliant lateral directions, controlled axial push, detect latch click | Force peak at latch, position advance |
| Snap-fit | Push to a force limit, detect the snap as a force drop with displacement | Force-displacement peak and drop |
| Press-fit (bearing, bushing) | Position-controlled advance with force monitoring and limit | Force ramp and final seating step |
| Screw starting | Axial preload, slow rotation, thread engagement detection | $F_z$, $M_z$, angle |
| Gear meshing | Rotational search about the gear axis under light axial force | Torque fluctuation, axial position drop |
| Hose or flexible part insertion | Compliant guidance, low force limits, reactive alignment | Lateral drift, buckling force signature |
| Battery or module insertion | Guided by rails, force-limited push, detect end-stop | Axial force step at seating |

### Success Detection and Quality Monitoring

The F/T sensor also verifies the assembly.

- **Seating detection**: a sharp rise in axial force at a known depth, or the achievement of a target position at a force limit
- **Snap detection**: characteristic force peak followed by a drop, at the expected displacement
- **Force-displacement signature**: compare the measured force versus position curve against a reference envelope. Deviations indicate defects such as a missing seal, a damaged pin, or a wrong part.

An envelope check can be expressed as:

$$F_{low}(z) \le F_{meas}(z) \le F_{high}(z) \quad \forall z \in [z_0, z_1]$$

- **Time and travel limits**: abort if the insertion takes longer than expected or the travel exceeds the maximum depth without seating
- **Data logging**: store the signature with the part ID for traceability and trend analysis

**Example: Snap-Fit Verification**

A snap-fit clip requires a peak insertion force between 8 N and 14 N occurring between 2.0 and 3.5 mm of travel, followed by a drop of at least 30 percent within 0.5 mm.

- Measured: peak 11.2 N at 2.7 mm, dropping to 6.1 N at 3.1 mm
- Drop: $(11.2 - 6.1)/11.2 = 45.5\%$ within 0.4 mm

**Output:** The signature meets all criteria, so the clip is classified as seated. If the peak were below 8 N, the clip could be undersized or misaligned, and if there were no drop, the latch may not have engaged.

### Force Limits and Protective Behavior

- **Hard force limits**: abort or retreat if any force component or moment exceeds a maximum, chosen below the lowest damage threshold of the parts, tool, and sensor overload rating
- **Timeout and travel limits** on every phase
- **Retry logic** with a bounded number of attempts, retreating along a known-clear direction and re-approaching with a different search offset
- **Jam detection**: sustained high axial force with little advance, or growing lateral force with no alignment progress
- **Backstop with passive protection**: use a collision or overload device to limit transmitted load in the event of a controller fault or an unexpected crash

```mermaid
stateDiagram-v2
    [*] --> Approach
    Approach --> ContactDetected: force above threshold
    Approach --> Fault: travel limit exceeded
    ContactDetected --> Search: hole not found at nominal position
    ContactDetected --> Insert: within capture range
    Search --> Insert: hole detected by force or position drop
    Search --> Retry: search area exhausted
    Insert --> Verify: target depth or seating force reached
    Insert --> Recover: jam or force limit exceeded
    Recover --> Retry: retreat completed
    Retry --> Approach: attempts remaining
    Retry --> Fault: attempts exhausted
    Verify --> Done: signature within envelope
    Verify --> Fault: signature out of envelope
    Done --> [*]
    Fault --> [*]
```

### Sizing and Setup Procedure

1. **Define the error budget**: robot repeatability, fixture location, part tolerance, and grip variation, combined by root-sum-square for random sources:

$$e_{total} = \sqrt{e_{robot}^2 + e_{fixture}^2 + e_{part}^2 + e_{grip}^2}$$

2. **Compare to the capture range** $c + w_c$. If the uncertainty is within it, straight compliant insertion is feasible. If not, plan a search or improve pre-alignment (vision, better fixturing).
3. **Define force limits** from the part, joint, and sensor ratings.
4. **Select a sensor range and resolution** to cover the process forces with margin while resolving the smallest force change that matters.
5. **Mount and calibrate the sensor**, including gravity compensation and TCP calibration, since moment-based alignment depends on an accurate lever arm.
6. **Configure filtering** to balance noise and delay for the force loop.
7. **Tune the controller** at low speed and low gains first, with force limits in place, increasing stepwise.
8. **Validate with extremes**: run at the extremes of the error budget, with deliberately offset parts.
9. **Record signatures** of good assemblies to define quality envelopes.
10. **Monitor and maintain**: watch for drift, wear, and changes in the force signature.

**Example: Tuning Sequence**

1. With the peg above the hole, verify that the compensated force reads near zero in the insertion pose and in the other orientations used.
2. Set axial target force to a low value (for example, 5 N), lateral admittance stiff, and approach speed low.
3. Increase lateral compliance until lateral offsets of the expected size are corrected without oscillation.
4. Increase approach speed until the contact force peak nears 50 percent of the allowable limit.
5. Test at offsets of 50, 100, and 150 percent of the expected error to find the failure boundary.

**Output:** The tuning yields a controller whose success boundary is known and documented, and whose parameters retain margin relative to the actual error budget.

### Integration with Passive Compliance

Active force control has limited bandwidth because of sensor filtering, bus latency, and robot interface rates. Passive compliance devices absorb fast transients at first contact, before the controller can respond.

| Aspect | Passive Compliance | Active Force Control |
| --- | --- | --- |
| Response speed | Instant, mechanical | Limited by control bandwidth and delay |
| Adjustability | Fixed or manual | Software-tunable |
| Data and diagnostics | None | Force data for quality and state detection |
| Large or unknown errors | Limited by travel | Handled with search strategies |
| Complexity | Low | Higher (sensor, tuning, software) |

A hybrid design uses passive compliance for initial contact and small-error correction and active control for slow force regulation, search, and quality monitoring. Stack considerations: the compliance element sits between the sensor and the part contact or on the tool side, and it lowers the effective stiffness seen by the sensor, which may reduce sensitivity of the measured force to contact but improves stability.

### Error Sources and Pitfalls

| Pitfall | Effect | Mitigation |
| --- | --- | --- |
| Uncompensated gravity or bias | False force reading, wrong alignment corrections | Identify tool parameters, verify with orientation sweep |
| TCP error | Wrong moment at the peg tip, misdirected alignment | Calibrate TCP, tip force test |
| Excess filter delay | Oscillation in stiff contact | Reduce filter order or cutoff lag, verify loop delay |
| High approach speed | Force spikes at contact | Guard-distance speed reduction, contact-speed limit |
| Cable forces on the tool | Pose-dependent false forces | Re-route cables, anchor with slack |
| Integrator windup | Force overshoot after jams | Clamp integrator, reset on state change |
| Overly aggressive admittance | Oscillation or chatter | Increase damping, reduce gain |
| Overly soft admittance | Insertion stalls, drift | Increase stiffness or axial feed-forward |
| Search step too coarse | Hole missed | Reduce pitch, improve pre-alignment |
| Friction variation (lubrication, wear) | Varying insertion forces | Use adaptive thresholds, monitor trends |
| Thermal drift of sensor | Slow offset | Warm-up, periodic re-zero in free air |
| Neglecting part compliance | Wrong contact stiffness model | Measure or estimate, tune on real parts |

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Peg stalls at the hole edge | Insufficient chamfer, tilt error, stiff lateral behavior | Add chamfer, increase lateral compliance, add tilt correction |
| Peg wedges deeper as force increases | Two-point contact, axial force too high, moment not nulled | Reduce axial force, enable moment nulling, back off and retry |
| Oscillation during contact | Excess gain, delay, low damping | Increase damping, reduce gain, reduce filter lag |
| Search never finds the hole | Search area smaller than position error, pitch too large, false detection threshold | Enlarge area, reduce pitch, retune detection criteria |
| False hole detection | Threshold near noise, surface features | Raise threshold, add position confirmation |
| Insertion works in one orientation but not another | Gravity compensation error | Re-identify tool parameters and sensor orientation |
| High force at first contact | Approach speed too high, insufficient guard distance | Reduce contact speed, extend slow zone |
| Inconsistent seating detection | Signature envelope too tight or drift | Widen envelope to observed variation, re-zero sensor |
| Part damaged during insertion | Force limit too high, jam not detected | Lower limits, add jam detection, add passive overload protection |
| Success rate falls over time | Fixture wear, sensor drift, tool wear | Trend the signatures, recalibrate, service fixtures |
| Long cycle time | Search too slow, conservative speeds | Improve pre-alignment with vision, optimize search speed and pattern |
| Force controller unstable on stiff parts | Contact stiffness higher than tuning assumed | Retune at worst-case stiffness, add passive compliance |

### Safety and Reliability Considerations

- Force-controlled assembly using a standard F/T sensor is an **equipment and process function**. It is generally **not safety-rated**. Where force limiting protects people, such as in collaborative cells, the performance level and architecture must be established by risk assessment, for example under ISO 13849-1, with robot and collaborative requirements per ISO 10218 and ISO/TS 15066 [verify current editions and applicability].
- Filter and bus delay lengthen the reaction to over-force events, so include them in the reaction time budget for any force limit that matters for safety or damage.
- Detect and react safely to invalid sensor data (saturation, stale samples, open circuits, communication loss), by holding, retreating, or reverting to position control [Inference: appropriate response depends on the application risk assessment].
- Restrict search and retry motions with **workspace, force, and velocity limits**, so that a failed search cannot drive the tool into unintended regions.
- Learning-based insertion policies should operate within an independent, deterministic safety envelope (force, velocity, and workspace limits) that the policy cannot override [Inference: recommended practice, dependent on risk assessment].
- Manufacturer specifications for sensors and robots vary by model, so validate range, latency, and interface behavior on the actual installation.

### Implementation Checklist

1. Specify chamfers and lead-ins in the part design where possible.
2. Build the error budget and compare it with the capture range.
3. Select sensor range, resolution, and overload capacity, and mount it with correct calibration and gravity compensation.
4. Verify the TCP and the compensated wrench at the peg tip.
5. Choose the control structure (admittance, impedance, or hybrid) supported by the robot interface.
6. Implement contact detection with a threshold based on noise and compensation error.
7. Implement the search strategy sized to the position uncertainty.
8. Regulate axial force with velocity limits, anti-windup, and friction feed-forward as needed.
9. Add success detection, quality envelopes, and logging.
10. Add force, time, and travel limits, jam detection, and bounded retries.
11. Add passive compliance and overload protection where transients or faults are a risk.
12. Validate across the extremes of the error budget and monitor performance over time.

### Conclusion

Force-controlled assembly and insertion turns contact from a hazard into a source of information. By measuring the compensated wrench at the tool center point, the controller can detect contact, infer the direction of misalignment, search for the hole, regulate the insertion force, and confirm seating through characteristic force signatures. Success depends on a clear error budget compared with the capture range, well-chosen control structure (admittance, impedance, or hybrid) tuned for the actual contact stiffness and loop delay, disciplined limits on speed, force, time, and travel, and accurate sensor mounting, calibration, and gravity compensation. Combining passive compliance for fast transients with active control for regulation, search, and quality monitoring gives the most robust results, and continuous logging of force signatures both verifies each assembly and reveals drift in fixtures, tools, and parts before it causes failures.

**Related Topics**

- Selecting compliance devices for insertion tasks
- Six-axis force/torque sensor principles
- Sensor mounting, calibration, and gravity compensation
- Signal conditioning, filtering, and noise management
- Admittance and impedance control design and stability analysis
- Hybrid force/position control and task frame formalism
- Search strategies for blind and large-error insertion
- Vision-guided pre-alignment for assembly
- Force-displacement signature analysis for quality control
- Learning-based insertion policies and safe deployment