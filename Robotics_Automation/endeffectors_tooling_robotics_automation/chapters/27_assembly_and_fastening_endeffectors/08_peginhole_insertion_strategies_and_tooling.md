## Peg-in-Hole Insertion Strategies and Tooling


### Overview

**Peg-in-hole insertion** is the canonical robotic assembly task: a male part (peg, pin, shaft, connector, plug, screw shank) must be placed into a female feature (hole, bore, socket, receptacle) with small radial clearance. The task is difficult because the clearance is often smaller than the robot's absolute positioning error, so a purely position-controlled approach fails by jamming or by missing the hole.

**Strategies** are the planning and control methods used to bring the peg into the hole: passive mechanical compliance, active force control, search motions, vision or tactile correction, and learning-based methods. **Tooling** is the hardware that supports these strategies: grippers, compliance devices, force/torque sensors, chamfer-bearing guides, and fixtures.

**Key Points**

- Success depends on the ratio of positioning uncertainty to available clearance and chamfer capture range.
- Two failure modes dominate: **jamming** (peg binds with two-point contact and friction) and **wedging** (peg is tilted and locked in the hole).
- Passive compliance (remote center compliance) handles small errors at high speed with no control loop; active force control handles larger errors and tight clearances.
- Search strategies are used when position uncertainty exceeds the capture range.
- Part design (chamfers, lead-ins, clearance) affects success at least as much as robot control.
- Force signatures during insertion enable detection of success, jamming, and misalignment.

### Task Geometry and Terminology

For a peg of diameter $d_p$ and a hole of diameter $d_h$, the **diametral clearance** is $c = d_h - d_p$ and the **clearance ratio** is $c/d_p$. Industrial peg-in-hole tasks range from loose fits to tight tolerances (for example, H7/h6-class fits with clearances of a few to a few tens of micrometers), while true interference fits are covered by press-fit tooling.

Insertion proceeds through phases:

```mermaid
flowchart LR
    A[Approach: position peg above hole] --> B[Search: reduce lateral error]
    B --> C[Chamfer contact: lead-in engagement]
    C --> D[Alignment: peg enters hole, tilt corrected]
    D --> E[Insertion: advance along hole axis]
    E --> F[Seating: bottom or shoulder contact]
    B -. error exceeds capture .-> X[Miss: peg lands on surface]
    D -. two-point contact .-> Y[Jam or wedge]
```

**Error sources** include robot absolute accuracy, part and fixture location tolerance, gripper slip and peg-in-gripper offset, thermal drift, and calibration error. The total lateral uncertainty $e_{tot}$ is often estimated by combining independent contributions:

$$e_{tot} \approx \sqrt{e_{robot}^{2} + e_{fixture}^{2} + e_{grip}^{2} + e_{cal}^{2}}$$

[Inference] Root-sum-square combination assumes independent, roughly random errors; worst-case stacking is more conservative.

### Mechanics of Insertion

#### Chamfer Capture Range

A peg with a chamfer, or a hole with a lead-in chamfer of width $w_c$, can accept lateral error up to approximately:

$$e_{capture} \approx \frac{c}{2} + w_c$$

where $c/2$ is the radial clearance. Insertion without any search is feasible if $e_{tot} < e_{capture}$ with margin.

**Example**

A peg of 10.00 mm diameter enters a 10.02 mm hole with a 0.5 mm × 45° chamfer on the hole. Then $c = 0.02$ mm and:

$$e_{capture} \approx \frac{0.02}{2} + 0.5 = 0.51\ \text{mm}$$

A robot with total lateral uncertainty of 0.3 mm can in principle capture, whereas a robot with 1 mm uncertainty needs a search or sensing step. [Inference] This is a first-order geometric estimate; tilt, friction, and gripper stiffness reduce the effective capture range.

#### Jamming and Wedging

Consider a rigid peg inserted a depth $\ell$ into a hole, with tilt angle $\theta$ in a plane. Geometric contact occurs at two points (the peg tip against one wall, a point on the peg body against the opposite wall) when:

$$\theta \approx \frac{c}{\ell}\ \ \text{(small-angle two-point contact condition)}$$

Whitney's classic analysis shows that for a rigid peg and rigid hole, the contact forces at the two points must lie within their friction cones, with friction coefficient $\mu$, or the peg wedges. Approximate conditions:

- **Wedging** (peg locks even with force along the axis) tends to occur when the insertion depth-to-diameter ratio is large relative to the friction:

$$\frac{\ell}{d_p} \gtrsim \frac{1}{2\mu}\ \text{(approximate)}$$

- **Jamming** (peg binds because the applied force direction and compliance center are misplaced relative to the contact) depends on the position of the compliance center along the peg and the lateral stiffness.

[Inference] These conditions are simplified two-dimensional, rigid-body results; real parts have elastic deformation, three-dimensional contact, and non-uniform friction. Practical design relies on testing.

#### Insertion Force Model

With a compliant support of lateral stiffness $k_\ell$, angular stiffness $k_\theta$, lateral offset $e$, and tilt $\theta$, the lateral restoring force and moment on the peg are approximately:

$$F_\ell = k_\ell\,e, \qquad M = k_\theta\,\theta$$

The axial force needed to advance the peg is dominated by friction at the contact points:

$$F_{ax} \approx \mu\,(N_1 + N_2)$$

where $N_1$ and $N_2$ are the normal forces at the two contact points. If the robot pushes too hard with a stiff support, normal forces rise and jamming is promoted; a compliant support lets the peg slide toward alignment under lighter normal forces.

**Example**

A support has $k_\ell = 5\ \text{N/mm}$ and the peg is laterally offset by 0.2 mm from the hole axis at chamfer contact. The lateral force is:

$$F_\ell = 5 \cdot 0.2 = 1.0\ \text{N}$$

which is low enough for the chamfer to steer the peg without wedging. With $k_\ell = 100\ \text{N/mm}$ the same offset gives 20 N, a stiff condition more likely to jam or damage the chamfer.

### Strategy Classes

```mermaid
flowchart TD
    A[Peg-in-Hole Strategies] --> B[Passive Compliance]
    A --> C[Active Force Control]
    A --> D[Search Strategies]
    A --> E[Sensing-Based Correction]
    A --> F[Learning-Based Methods]
    A --> G[Part and Fixture Design Aids]
    B --> B1[Remote center compliance RCC]
    B --> B2[Floating plates and springs]
    B --> B3[Compliant fingers and wrists]
    C --> C1[Admittance / impedance control]
    C --> C2[Hybrid force-position control]
    C --> C3[Force-guided alignment]
    D --> D1[Spiral search]
    D --> D2[Raster / random dither]
    D --> D3[Tilt-and-wiggle]
    E --> E1[Vision hole localization]
    E --> E2[Tactile or touch probing]
    E --> E3[Force-signature state machine]
    F --> F1[Reinforcement learning]
    F --> F2[Learning from demonstration]
    G --> G1[Chamfers and lead-ins]
    G --> G2[Funnels and guide cones]
    G --> G3[Self-centering fixtures]
```

### Passive Compliance Strategies

#### Remote Center Compliance (RCC)

An RCC device is a mechanical compliance element, typically built from elastomeric shear pads or parallel flexures, designed so that its **compliance center** (the point about which a lateral force produces pure translation and a moment produces pure rotation) lies at or near the peg tip. A lateral force at the peg tip then produces lateral translation without rotation, so the peg slides toward the hole axis; a tilt moment produces rotation about the tip, so the peg realigns without dragging laterally.

Typical performance (product dependent): lateral capture ranges on the order of a few tenths of a millimeter to a few millimeters, and angular capture of a few degrees. [Inference] Specific ranges depend on the device model and payload.

Advantages and limits:

| Attribute | Passive RCC |
| --- | --- |
| Speed | Very fast; no sensing or control delay |
| Cost | Low to moderate |
| Control complexity | None |
| Adjustability | Fixed compliance, tuned by pad stiffness or by choosing a device |
| Limitations | Limited capture range; compliance center is fixed relative to the device so it fits one peg length best; stiffness can reduce positional accuracy for non-insertion moves |
| Typical clearances | Works for clearances down to about tens of micrometers in well-aligned setups [Inference] |

A **lockable** RCC allows the tool to be rigid during transport and positioning, then compliant during insertion.

#### Floating Plates and Spring-Loaded Fixtures

Lateral float using a ball-transfer plate, air-bearing slider, or spring mounts permits lateral shift while keeping the tool axis parallel. Pneumatic centering returns the float to neutral between cycles. Floating units are good for lateral errors but do not correct angular misalignment as well as an RCC.

#### Compliant Gripper Fingers and Wrist Elements

Flexible fingers, rubber pads, or deliberately compliant fingertips allow the peg to shift or rotate within the grip under contact load. Compliant grippers are simple but the peg's position in the gripper becomes less predictable, and large forces can cause slipping.

#### Instrumented Compliance

Some RCC or floating devices include displacement sensors (LVDT, Hall, or optical) that measure lateral and angular deflection. The deflection signal indicates the direction of misalignment and can drive corrective robot motion, combining the speed of passive compliance with the information of active sensing.

### Active Force-Control Strategies

#### Impedance and Admittance Control

Admittance control makes the robot behave as a virtual mass-spring-damper driven by measured contact force:

$$M\,\ddot{x} + B\,\dot{x} + K\,x = F_{ext}$$

where $x$ is the deviation from the commanded pose, $M$, $B$, and $K$ are virtual mass, damping, and stiffness, and $F_{ext}$ is the force measured by a wrist force/torque sensor. Low $K$ in the lateral directions lets the peg yield to chamfer contact, while high $K$ along the insertion axis maintains forward progress. Selective stiffness per axis is the central tuning idea.

[Inference] Stability depends on robot dynamics, sensor bandwidth and noise, and contact stiffness; high admittance gains with a rigid environment can cause oscillation or bouncing, and gains should be validated experimentally.

#### Hybrid Force-Position Control

The task space is split with a selection matrix: **force-controlled** directions (lateral, rotation about lateral axes) are driven to a target force (often near zero), and **position-controlled** directions (insertion axis, rotation about axis) follow the planned motion. This replaces compliance hardware with software, at the cost of control latency.

#### Force-Guided Alignment

When the peg touches the chamfer or surface edge, the lateral force and moment direction indicate which way the hole lies. The robot moves laterally to reduce the lateral force. With a pure lateral force $F_x, F_y$, a simple correction law is:

$$\Delta x = -K_c\,F_x,\qquad \Delta y = -K_c\,F_y$$

where $K_c$ is a compliance gain (mm per newton).

**Example**

With $K_c = 0.05$ mm/N and a measured lateral force $F_x = 4$ N at chamfer contact, the lateral correction is $\Delta x = -0.2$ mm toward relieving the force.

#### Moment-Based Tilt Correction

Measured moments $M_x$ and $M_y$ at the sensor, combined with the sensor-to-tip lever arm $h$, indicate tilt. A tilt correction proportional to moment can be applied about the peg tip:

$$\Delta\theta_x = -K_\theta\,M_x,\qquad \Delta\theta_y = -K_\theta\,M_y$$

Correcting about the tip, not about the sensor frame, avoids introducing lateral error.

### Search Strategies

When position uncertainty exceeds the capture range, the robot searches for the hole while maintaining a light axial contact force.

| Strategy | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Spiral search | Archimedean spiral motion at constant light axial force until the peg drops into the hole | Covers area systematically; simple | Time grows with search area; speed limited by contact dynamics |
| Raster search | Linear sweeps across a rectangular area | Predictable coverage | Slower for circular uncertainty regions |
| Random or dither search | Randomized lateral motion or sinusoidal dithering | Robust for unknown error direction | Less efficient |
| Blind probing with force feedback | Slide peg across surface, detect hole edge by force drop | Uses physical feedback | Needs surface contact and a precise force signature |
| Tilt-and-wiggle | Tilt the peg, find the hole edge, rotate it upright into the bore | Helps tight clearances | Needs hole tolerance for tilt entry |
| Vision-assisted search | Camera estimates hole position first, then reduced local search | Fast with good vision | Occlusion, lighting, calibration error |

A spiral search path with pitch $p$ can be written in polar form:

$$r(\phi) = \frac{p}{2\pi}\,\phi$$

The pitch is typically set smaller than the hole capture diameter, so that the spiral cannot step over the hole. Search time to cover a radius $R$ at path speed $v_s$ is approximately:

$$t_{search} \approx \frac{\pi R^{2}}{p\,v_s}$$

**Example**

For $R = 3$ mm, $p = 0.5$ mm, and $v_s = 5$ mm/s:

$$t_{search} \approx \frac{\pi \cdot 9}{0.5 \cdot 5} \approx 11.3\ \text{s}$$

[Inference] Cycle-time cost motivates reducing initial uncertainty through better calibration, fixturing, or vision rather than relying on long searches.

### Detection of Hole Entry and Insertion State

A force-based finite-state machine monitors the insertion:

```mermaid
flowchart TD
    S0[Approach until axial contact force reached] --> S1[Search with light axial force and lateral motion]
    S1 --> D1{Axial position drop beyond threshold?}
    D1 -- Yes --> S2[Hole entered: switch to compliant insertion]
    D1 -- No --> T1{Search timeout or area exhausted?}
    T1 -- Yes --> F1[Fault: retry, re-measure, or reject]
    T1 -- No --> S1
    S2 --> S3[Advance along axis with low lateral stiffness]
    S3 --> D2{Axial force spike without progress?}
    D2 -- Yes --> R1[Jam recovery: back off, re-center, wiggle]
    D2 -- No --> D3{Reached target depth or hard stop?}
    R1 --> S3
    D3 -- No --> S3
    D3 -- Yes --> OK[Success: verify force and position, release]
```

Typical indicators:

| Signal | Interpretation |
| --- | --- |
| Axial position drop at constant force | Peg has dropped into the hole (or onto a step) |
| Lateral force spike at chamfer | Chamfer contact; direction gives correction |
| Rising axial force with no progress | Jam or wedge |
| Moment spike | Tilt, two-point contact |
| Force decreases as depth increases | Clearance fit sliding freely |
| Force plateau then rise at end | Bottom or shoulder reached |

#### Jam Recovery

When a jam is detected: reduce axial force, retract slightly, re-center laterally by relieving lateral force, apply a small tilt or rotation wiggle, and retry. Limited retry counts avoid damaging parts. Some systems add vibration or small-amplitude oscillations along the axis to break friction (a "shaking" or "tapping" method). [Inference] Vibration amplitude and frequency must be tuned to avoid galling or part damage.

### Sensing and Perception

| Sensor | Role in peg-in-hole |
| --- | --- |
| Six-axis force/torque sensor | Contact detection, lateral and moment feedback, jam detection |
| Wrist-mounted camera or fixed camera | Hole location and orientation; peg pose in gripper |
| Laser line or 3D scanner | Hole position, countersink, surface normal |
| Tactile sensors (fingertip) | Peg slip, in-hand pose, contact location |
| Inductive or capacitive proximity | Hole presence, metal edge detection |
| Position encoders on compliance device | Lateral and angular deflection |
| Linear displacement sensor at tool | Depth of insertion, seating |
| Acoustic or vibration sensor | Contact transitions and friction events [Inference] |

**Peg-in-gripper offset.** Even a perfect hole location estimate fails if the peg shifts in the gripper. Measuring the peg pose in the gripper (for example, by a camera looking at the tip or by touching the peg on a reference) removes a large error contribution. Self-centering grippers and nests reduce this error.

**Hand-eye calibration.** Errors in the camera-to-tool transform produce systematic lateral error; calibration accuracy should be a fraction of the clearance and capture range, validated with test insertions.

### Learning-Based Methods

| Approach | Description | Considerations |
| --- | --- | --- |
| Reinforcement learning | A policy maps force and pose observations to motion commands, trained by trial and reward | Needs many trials; often trained in simulation then transferred; safety during training |
| Learning from demonstration | Human guides the robot (kinesthetic teaching) or provides teleoperation data; a policy imitates | Data quality and coverage matter |
| Residual learning | A learned correction is added to a conventional force-control policy | Combines predictability of classical control with adaptivity |
| Learned vision pose estimation | Neural networks estimate hole pose from images | Training data and lighting generalization |
| Bayesian or model-based estimation | Estimates hole position from force/position measurements during search | Computation at runtime, needs good models |

[Inference] Learning-based approaches can reduce manual tuning, but robustness outside the training distribution, safety validation, and certification effort remain practical concerns in industrial use, and many production cells still use classical compliance plus force control.

### Tooling Hardware

#### Grippers for Peg Handling

| Gripper type | Characteristics for insertion |
| --- | --- |
| Parallel two-finger | Common; centers peg in one axis; needs good finger alignment |
| Three-finger self-centering | Centers round pegs on the axis; good for shafts |
| Expanding mandrel (internal) | For tubes and rings gripped from inside |
| Soft or compliant fingers | Allow small peg motion under contact; reduced position certainty |
| Pin-vise or collet | Very concentric grip for precision pegs |
| Vacuum or magnetic | For flat or ferrous parts; poor lateral rigidity |
| Dedicated nest with pusher | Peg rests in a nest and a pusher drives it; reduces gripper influence |

Gripper stiffness and the peg's overhang from the fingers determine the effective lateral and angular compliance of the peg; a long overhang increases angular compliance and the lever arm for jamming moments.

#### Compliance Devices

| Device | Principle | Notes |
| --- | --- | --- |
| Elastomer-shear RCC | Parallelogram or pad-based design with a remote compliance center | Classic passive solution |
| Flexure-based RCC | Metal flexures; lower hysteresis and precise center location | Higher accuracy, higher cost |
| Floating compensation plate | Lateral freedom on bearings or springs | Lateral correction only |
| Air-bearing float | Very low friction lateral float | Needs clean air; low stiffness |
| Variable-stiffness actuators | Stiffness changed in software or by pneumatic pressure [Inference] | Flexible but more complex |
| Series elastic wrist elements | Spring in series with actuator with sensed deflection | Compliance and force sensing in one |

#### Guide and Funnel Tooling

- **Guide cones and funnels** on the fixture or tool nose increase capture range by providing a large entrance that narrows to the hole.
- **Chamfered or tapered pegs** (bullet nose) make the tip smaller than the hole.
- **Pilot pins** with a smaller, longer lead engage first and guide the main body.
- **Alignment sleeves and bushings** on the fixture constrain the peg's approach.
- **Self-centering fixtures** (spring-loaded or tapered locating pins) reduce the hole position error before insertion.

#### Force/Torque Sensors

Wrist-mounted six-axis sensors are the standard way to implement active strategies. Selection considerations: force range matched to insertion forces (resolution of a fraction of a newton is often needed for fine insertion), bandwidth, overload protection, temperature drift, cable routing, and compatibility with the robot controller. Gravity and tool-weight compensation must be applied so that the measured forces represent contact only:

$$\mathbf{F}_{contact} = \mathbf{F}_{meas} - \mathbf{F}_{bias} - m\,\mathbf{R}^{T}\mathbf{g}$$

where $m$ is the tool mass, $\mathbf{R}$ is the sensor orientation, and $\mathbf{g}$ is gravity.

### Strategy Comparison

| Attribute | Passive RCC | Floating plate | Admittance/force control | Search plus force control | Vision plus compliance | Learned policy |
| --- | --- | --- | --- | --- | --- | --- |
| Cycle time | Fast | Fast | Moderate | Slower | Fast to moderate | Varies |
| Capture range | Small | Small to moderate | Moderate | Large | Large | Moderate to large |
| Tolerance for tight clearance | Moderate | Low to moderate | High | High | High with good calibration | Potentially high |
| Added hardware | Compliance device | Float device | F/T sensor | F/T sensor | Camera plus lighting | Sensors plus compute |
| Programming effort | Low | Low | Moderate to high | Moderate to high | Moderate | High (training) |
| Robustness to angular error | Good | Poor | Good | Good | Depends | Depends |
| Cost | Low to moderate | Low | Moderate to high | Moderate to high | Moderate to high | High |

### Selection Workflow

```mermaid
flowchart TD
    A[Define clearance, peg length, chamfer, and force limits] --> B[Estimate total lateral and angular uncertainty]
    B --> C{Uncertainty below capture range?}
    C -- Yes --> D{Cycle time critical and tolerances moderate?}
    D -- Yes --> E[Passive RCC or floating compensation]
    D -- No --> F[Force-controlled insertion with compliant stiffness]
    C -- No --> G{Can vision or fixturing reduce uncertainty?}
    G -- Yes --> H[Vision correction or self-centering fixture, then compliance]
    G -- No --> I[Search strategy with force-based entry detection]
    E --> J[Add jam detection and recovery]
    F --> J
    H --> J
    I --> J
    J --> K[Trial at tolerance extremes; log force and position curves]
    K --> L[Set recipes, limits, and monitoring]
```

### Process Parameters

| Parameter | Influence |
| --- | --- |
| Approach speed | Too fast causes impact and bounce; too slow lengthens cycle |
| Contact (preload) force during search | Too high causes friction drag and edge damage; too low loses contact feedback |
| Insertion speed | Lower speed reduces jamming and impact; very low speed may cause stick-slip |
| Lateral stiffness (virtual or physical) | Low enables self-alignment; excessive compliance allows wander |
| Axial stiffness | Sets how firmly the peg is advanced |
| Search pitch and speed | Must ensure coverage without stepping over the hole |
| Maximum force limits | Protect parts and tooling |
| Retry count and backoff distance | Controls recovery behavior |
| Tool center point (TCP) accuracy | Peg tip location must be known to compute tip-centered corrections |
| Lubrication | Reduces friction coefficient and jam probability; must suit the application |
| Part temperature | Thermal expansion changes clearance |

**Example**

A simplified insertion program using force-controlled alignment:



```
1. Verify peg in gripper (sensor or vision), measure peg offset
2. Move to approach pose 5 mm above the hole, tool axis parallel to hole axis
3. Apply tool-weight compensation; zero force sensor
4. Descend at low speed until axial contact force reaches 5 N
5. If vision available, apply lateral correction from hole detection
6. Spiral search with 5 N axial force until axial drop detected (hole entered)
7. Switch to low lateral stiffness; advance at insertion speed along the axis
8. Monitor lateral force and moments; apply tip-centered corrections
9. If axial force exceeds limit without progress, back off 1 mm, wiggle, retry (max 3)
10. Stop at target depth or hard stop; check depth and force profile
11. Release peg (open gripper), retract, log force-displacement record
```

### Design for Automated Insertion

Part design strongly affects success.

- **Chamfers and lead-ins:** generous, typically 30° to 45° from the axis, with width exceeding expected misalignment.
- **Clearance:** the loosest clearance the function allows.
- **Length-to-diameter ratio:** shorter engagement lengths reduce jamming risk; use staged diameters (a small pilot first, then the main diameter).
- **Hole depth access:** through-holes or vented blind holes avoid trapped air pressure.
- **Surface finish and burrs:** deburr hole edges; burrs and chips are a common cause of jamming.
- **Material pairs:** avoid galling pairs; lubricated or coated surfaces ease insertion.
- **Tapered or bullet-nosed pegs:** reduce effective tip diameter.
- **Locating features:** include fixture features that fix the hole position relative to the robot.

[Inference] Concrete chamfer sizes and clearance ratios vary by product; values should follow the design standard or test results.

### Variations and Special Cases

| Case | Considerations |
| --- | --- |
| Multiple pegs and holes (pin arrays, connectors) | Over-constrained; alignment of one pin conflicts with others; use compliance and lead-in on all pins, or insert sequentially |
| Blind holes | Air compression and no visual access; vented design and depth sensing |
| Threaded parts and screws | Peg-in-hole followed by rotation; start detection from torque and axial force (thread engagement) |
| Flexible pegs, cables, and wires | Peg deflects; strategies use buckling detection, guide tubes, and lower insertion forces |
| Flexible or deformable holes (seals, grommets) | Hole shape varies; force profile less distinct |
| Rotated or keyed features | Orientation alignment first (rotational search), then axial insertion |
| Large or heavy pegs | Inertia and gravity dominate; payload-limited robot, balancers, or dedicated tools |
| Very small pegs (micro-assembly) | Sub-millimeter, vision and micro-positioners, delicate force sensing |
| Dual-arm insertion | Two arms hold peg and hole part, using relative motion and shared compliance |
| Moving workpiece (conveyor tracking) | Tracking and synchronization add lateral error; compliance critical |

### Quality Control and Data

| Measurement | Use |
| --- | --- |
| Force-displacement curve | Success signature, jam detection |
| Peak lateral force and moment | Misalignment severity |
| Insertion time and search count | Efficiency and uncertainty trend |
| Final depth | Seating verification |
| Success rate and retry rate | Process capability |
| Hole position drift (from vision) | Fixture or calibration drift |
| Wear indicators on tooling | Replacement scheduling |

Statistical tracking of search time and retry counts can reveal calibration drift and fixture wear before failures occur. [Inference] Thresholds and trend rules need baselining on the specific process.

### Common Problems and Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Peg misses hole | Uncertainty beyond capture range, calibration error | Improve calibration, add vision, add search, enlarge chamfer |
| Peg jams partway in | Tilt, two-point contact, high lateral stiffness, burrs | Lower lateral stiffness, align axis, deburr, reduce speed, adjust compliance center |
| Wedged peg that will not release | Excess axial force after jam | Retract, relieve force, wiggle, limit axial force |
| Peg slips in gripper | Low grip force, oily peg | Increase grip, change finger material, use nest or collet |
| Oscillation or chatter during insertion | Admittance gains too high, stiff contact | Reduce gains, add damping, lower speed |
| Force drift or false contact | Sensor drift, uncompensated tool weight | Re-zero, recompute tool-weight compensation, thermal stabilization |
| Search never finds hole | Search area too small or pitch too large, hole obstructed | Increase area, reduce pitch, check hole presence and cleanliness |
| Edge damage or scratching | Excess preload during search, sharp peg tip | Reduce preload force, add chamfer, polish tips |
| Inconsistent results between parts | Part tolerance variation, peg offset in gripper | Measure peg pose, tighten part tolerances, use self-centering gripper |
| RCC does not center peg | Compliance center mismatch with peg length, wrong stiffness | Adjust or select device for peg geometry, change pad stiffness |
| Cycle time too long | Long searches, slow speeds | Reduce initial error with vision or fixtures, optimize path |
| False success detected | Force signature ambiguous (soft stop) | Add displacement or vision verification |

### Safety Considerations

- **Pinch and crush:** insertion tooling can trap fingers between peg, gripper, and workpiece; use guarding, light curtains, or force-limited collaborative operation per risk assessment.
- **Unexpected motion on jam recovery:** retry and wiggle motions must remain within validated speed and force limits, especially near people.
- **Collaborative operation:** contact force and pressure limits for human contact must be verified against applicable collaborative robot guidance; sharp peg tips need guarding.
- **Sensor failure:** loss of force signal during force-controlled insertion can cause uncontrolled pushing; use independent force limits and safe-stop behavior.
- **Stored energy:** release pneumatic pressure in compliance and gripper circuits before maintenance.
- **Ejected parts:** a peg released under spring force or stored elastic energy can fly out; shield the area.
- **Verification:** safety requirements vary by region, machine, and application; consult manufacturer documentation and applicable machinery safety standards for the installation.

### Applications

- Automotive: pin and shaft insertion, valve and sensor installation, bolt starting.
- Electronics: connector pins, board standoffs, and cable terminals.
- Aerospace: fastener and bushing insertion into drilled holes, with tight tolerances.
- Industrial machinery: dowel pins, shafts into bearings and housings.
- Consumer products: pins, hinges, and axles.
- Medical devices and precision instruments: small pins and guide components.
- Semiconductor and optics: fiber-to-ferrule and micro-pin insertion.

### Conclusion

Peg-in-hole insertion is a problem of reconciling positioning uncertainty with clearance. The core mechanics, chamfer capture, jamming, and wedging, show that success depends on supplying lateral and angular compliance at the peg tip, applying only modest axial force during alignment, and keeping the contact forces inside friction cones. Passive compliance such as RCC devices gives fast, simple insertion for moderate errors. Active force control, hybrid control, and search strategies extend capability to tighter clearances and larger uncertainties, supported by force/torque feedback and state-machine logic for entry detection and jam recovery. Vision, tactile sensing, and learning methods reduce initial uncertainty or adapt behavior. The most robust solutions combine well-designed parts (chamfers, pilots, generous clearance) with appropriate compliance tooling, accurate calibration of the peg pose in the gripper, monitored force-displacement signatures, and guarded operation.

**Related Topics**

- Remote center compliance and floating compensation devices
- Admittance and impedance control for contact-rich assembly
- Force/torque sensor calibration and gravity compensation
- Vision-guided hole localization and hand-eye calibration
- Reinforcement learning and learning from demonstration for assembly
- Threaded fastener starting and screw-driving tooling
- Press-fit and insertion tooling
- Tactile sensing and in-hand pose estimation