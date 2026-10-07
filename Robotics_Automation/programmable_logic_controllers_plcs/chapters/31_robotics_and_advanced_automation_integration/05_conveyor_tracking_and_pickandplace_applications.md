## Conveyor tracking and pick-and-place applications


Conveyor tracking lets a robot or motion-controlled picker grasp, and sometimes place, products while they move on a belt, without stopping the line. A tracking system continuously converts the belt's measured travel into a moving coordinate frame. Each detected product keeps a fixed position in that frame, so the robot can reach it as if it were stationary. In a PLC-based line, the PLC usually owns the encoder, product detection or vision data, the object queue, line coordination, and the handshake with the robot. The robot controller or the PLC's motion runtime performs the time-varying coordinate transformation and the motion.

**Key Points**

- Tracking accuracy is set by **how precisely belt position is measured at the instant a product is detected**, not by how fast the PLC scans.
- A **hardware encoder latch** (capture) at the detection event removes scan-time and communication latency from the position error.
- Each product is stored as a **static position in the belt frame plus the encoder count at detection**. Its current position is recomputed from the live encoder count.
- The robot works inside a **tracking window** bounded by upstream and downstream limits. Window length and belt speed determine the time available to pick.
- **Throughput sizing** comes from product arrival rate, robot cycle time, and target utilization, which determine the number of robots.
- A robust design handles **queue management, load balancing between robots, fault recovery, conveyor stops, and restart**, not just the pick motion.
- Vacuum or mechanical **end-of-arm tooling** limits the achievable acceleration and cycle time as much as the robot does.
- Any line with people access must be safeguarded by safety-rated components. Tracking logic is standard control logic and never performs a safety function.

---

### Application Overview and Use Cases

| Application | Typical product | Typical robot | Notes |
| --- | --- | --- | --- |
| Food and confectionery packaging | Biscuits, chocolates, sachets | Delta (parallel) robot | High rates, light payloads, vacuum or soft grippers |
| Pharmaceutical and medical | Blister packs, vials, syringes | Delta, SCARA | Hygiene, traceability, gentle handling |
| Beverage and bottling | Bottles, cans, cartons | 6-axis, delta, gantry | Multi-pick grippers, tray or case packing |
| Electronics | Components, PCBs | SCARA, Cartesian | High placement precision, vision alignment |
| Logistics and parcel sorting | Parcels, polybags | 6-axis with 3D vision | Random pose, mixed sizes, deep-learning vision |
| Automotive and metals | Stamped parts, castings | 6-axis | Heavy payloads, lower rates, mechanical grippers |

Typical work patterns:

1. **Pick from a moving belt, place into stationary containers** (trays, cartons, pallets).
2. **Pick from a moving belt, place onto a second moving conveyor** (both belts tracked independently).
3. **Pick from a stationary position, place onto a moving belt** (for example filling moving carriers).
4. **Sort and reject:** classify products by vision and divert defective or off-type items to a reject location.

---

### Terminology

| Term | Meaning |
| --- | --- |
| Tracking | Continuously following a moving belt by updating the robot's reference frame from the encoder |
| Belt (conveyor) frame | A coordinate frame attached to the belt whose x-axis points along the direction of travel |
| Encoder count $E$ | Accumulated pulses (usually quadrature, 4× decoded) from the belt-mounted encoder |
| Scale $k$ | Belt travel per encoder count, in mm/count |
| Latch (capture, registration) | A hardware function that stores the encoder count at the instant of an input edge |
| Snapshot count $E_{snap}$ | The latched encoder count at the moment of detection or image exposure |
| Tracking window | The belt segment where the robot may pick, bounded by upstream limit $X_{up}$ and downstream limit $X_{down}$ |
| Object queue | An ordered list of detected products awaiting assignment to a robot |
| Pitch | Distance between consecutive products on the belt |
| Hand-eye calibration | Determination of the transform between camera and robot or belt frame |
| Pick-to-place cycle | The full robot motion sequence: approach, grip, lift, transfer, release, return |
| Lost (missed) product | A product that leaves the last robot's window without being picked |
| Utilization $\rho$ | Fraction of robot capacity used, arrival rate divided by capacity |

---

### System Architecture

#### Components

| Component | Role |
| --- | --- |
| Conveyor with VFD or servo drive | Transports products, speed controlled by the PLC or line master |
| Incremental encoder (measuring wheel or roller shaft) | Measures actual belt travel |
| Detection device (photoelectric sensor or vision system) | Finds products and reports position, orientation, and type |
| PLC | Reads encoder, latches counts, manages the queue, coordinates the line, and communicates with robots |
| Robot controller | Executes tracking motion, gripper control, and place patterns |
| End-of-arm tooling | Vacuum cups, mechanical fingers, or soft grippers |
| HMI and diagnostics | Recipes, counters, alarms, and trend data |
| Safeguarding | Guards, light curtains, and safety controller for the cell |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" role="img" aria-label="Conveyor Tracking Cell Layout (svg_diagram)">
<title>Conveyor Tracking Cell Layout (svg_diagram)</title>
<rect x="0" y="0" width="900" height="520" fill="#ffffff" stroke="#999999" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Conveyor Tracking Cell Layout (svg_diagram)</text>

<rect x="440" y="50" width="400" height="32" fill="#eeeeee" stroke="#666666" />
<text x="640" y="71" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Output conveyor / cartons (place)</text>

<rect x="40" y="200" width="820" height="90" fill="#dddddd" stroke="#555555" stroke-width="2" />
<text x="290" y="250" font-family="Arial, sans-serif" font-size="12" fill="#222222">Belt travel →</text>

<rect x="150" y="120" width="60" height="30" fill="#e8f0fe" stroke="#1e6fd9" stroke-width="2" />
<text x="180" y="139" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Camera</text>
<line x1="180" y1="150" x2="180" y2="196" stroke="#1e6fd9" stroke-width="2" />
<rect x="100" y="196" width="170" height="98" fill="none" stroke="#1e6fd9" stroke-width="2" stroke-dasharray="8,5" />
<text x="190" y="190" font-family="Arial, sans-serif" font-size="11" fill="#222222">Vision FOV</text>
<text x="230" y="132" font-family="Arial, sans-serif" font-size="11" fill="#222222">Trigger: latch encoder count</text>

<rect x="70" y="300" width="40" height="26" fill="#cccccc" stroke="#555555" />
<text x="90" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Enc</text>
<text x="118" y="318" font-family="Arial, sans-serif" font-size="12" fill="#222222">Encoder (wheel)</text>
<line x1="90" y1="300" x2="90" y2="290" stroke="#555555" stroke-width="2" />
<line x1="90" y1="326" x2="90" y2="400" stroke="#555555" stroke-width="2" />

<circle cx="490" cy="120" r="26" fill="#f4a300" stroke="#8a5a00" stroke-width="2" />
<text x="490" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">R1</text>
<circle cx="710" cy="120" r="26" fill="#f4a300" stroke="#8a5a00" stroke-width="2" />
<text x="710" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">R2</text>
<line x1="490" y1="94" x2="490" y2="82" stroke="#f4a300" stroke-width="2" />
<line x1="710" y1="94" x2="710" y2="82" stroke="#f4a300" stroke-width="2" />
<line x1="490" y1="146" x2="490" y2="196" stroke="#f4a300" stroke-width="2" />
<line x1="710" y1="146" x2="710" y2="196" stroke="#f4a300" stroke-width="2" />

<rect x="400" y="196" width="180" height="98" fill="none" stroke="#2a9d8f" stroke-width="2" stroke-dasharray="8,5" />
<rect x="620" y="196" width="180" height="98" fill="none" stroke="#2a9d8f" stroke-width="2" stroke-dasharray="8,5" />
<text x="490" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">R1 tracking window</text>
<text x="710" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">R2 tracking window</text>
<text x="400" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">X_up</text>
<text x="580" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">X_down</text>
<text x="620" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">X_up</text>
<text x="800" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">X_down</text>

<circle cx="130" cy="235" r="10" fill="#8ecae6" stroke="#1d3557" />
<circle cx="215" cy="262" r="10" fill="#8ecae6" stroke="#1d3557" />
<circle cx="345" cy="225" r="10" fill="#8ecae6" stroke="#1d3557" />
<circle cx="440" cy="240" r="10" fill="#8ecae6" stroke="#1d3557" />
<circle cx="530" cy="262" r="10" fill="#8ecae6" stroke="#1d3557" />
<circle cx="650" cy="232" r="10" fill="#8ecae6" stroke="#1d3557" />
<circle cx="760" cy="258" r="10" fill="#8ecae6" stroke="#1d3557" />

<rect x="40" y="400" width="180" height="70" fill="#e8f0fe" stroke="#1e6fd9" stroke-width="2" />
<text x="130" y="425" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">PLC</text>
<text x="130" y="447" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Queue, handshake, line control</text>
<rect x="300" y="400" width="200" height="70" fill="#fdecea" stroke="#d62828" stroke-width="2" />
<text x="400" y="425" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Robot controller</text>
<text x="400" y="447" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Tracking, motion, gripper</text>
<line x1="220" y1="435" x2="300" y2="435" stroke="#555555" stroke-width="2" />
<text x="260" y="428" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Fieldbus</text>

<text x="40" y="500" font-family="Arial, sans-serif" font-size="11" fill="#444444">Dashed blue = camera field of view. Dashed green = robot tracking windows. Vision results carry the latched encoder count to the PLC or robot controller.</text>
</svg>

#### Integration Architectures

| Architecture | Where tracking runs | Strengths | Limitations |
| --- | --- | --- | --- |
| Robot-controller-centric | Robot controller reads the encoder and performs tracking. The PLC supplies targets, recipes, and line coordination | Mature vendor tracking options, tested motion and calibration tools | Encoder must reach both PLC and robot, cross-vendor data exchange needed |
| PLC-centric motion | PLC motion runtime performs kinematics and tracking with the belt encoder as a master axis | One engineering environment, tight synchronization with line axes | Requires kinematic function licenses and careful cycle-time and jitter design |
| Hybrid | PLC handles queue and line coordination. Robot controller handles tracking and motion | Common in retrofits and multi-vendor lines | Interface design and handshake robustness are critical |

Vendor examples include conveyor-tracking options on major industrial robot controllers and kinematics or robotics function libraries on major PLC and motion platforms. Product names, licensing, and capabilities vary by controller generation, so confirm against the current vendor documentation.

---

### Coordinate Frames and Tracking Mathematics

#### Encoder Scaling

For an incremental encoder with $N$ pulses per revolution, quadrature multiplier $m$ (4 for 4× decoding), gear ratio $i$ (encoder revolutions per roller or wheel revolution), and a roller or measuring wheel of diameter $D$:

$$k = \frac{\pi D}{N \cdot m \cdot i}\ \text{mm/count}$$

**Example**

A measuring wheel with $D = 100$ mm and an encoder with $N = 1024$ PPR mounted directly on the wheel shaft ($i = 1$):

$$k = \frac{\pi \cdot 100}{1024 \cdot 4 \cdot 1} = \frac{314.159}{4096} = 0.0767\ \text{mm/count}$$

This is about 13.04 counts/mm. At a belt speed of 600 mm/s the count rate is:

$$f = \frac{v}{k} = \frac{600}{0.0767} \approx 7823\ \text{counts/s}$$

Resolution is rarely the limiting factor. Calibration error, belt slip, and latch timing usually dominate.

#### Position of a Product in the Belt Frame

A product detected at belt-frame position $(x_0, y_0)$ with latched count $E_{snap}$ has the current position:

$$x(t) = x_0 + k\,\big(E(t) - E_{snap}\big), \qquad y(t) = y_0$$

The y-coordinate (across the belt) stays constant because the belt moves in a straight line. The orientation angle $\theta$ also stays constant unless the product rotates.

#### Belt Frame to Robot Base Frame

$$\mathbf{p}_{robot}(t) = \mathbf{R}_{rb}\,\Big(\mathbf{p}_{belt,0} + k\,\big(E(t)-E_{snap}\big)\,\hat{\mathbf{u}}\Big) + \mathbf{t}_{rb}$$

- $\mathbf{R}_{rb}$ and $\mathbf{t}_{rb}$ are the fixed rotation and translation between belt frame and robot base frame (determined by belt-frame calibration).
- $\hat{\mathbf{u}} = (1,0,0)^T$ is the belt travel direction in belt-frame coordinates.

The robot controller (or PLC motion runtime) evaluates this transform every servo cycle. From the robot's viewpoint, the pick target is static in the moving belt frame, which is why motion can be planned like a normal move to a fixed point.

#### Predicting Encoder Values Across a Network

If the robot obtains the encoder value over a network with a known timestamp, the value at the current instant can be extrapolated:

$$\hat{E}(t) = E_{last} + \dot{E}\,(t - t_{last})$$

The extrapolation error from belt acceleration $a$ over interval $\Delta t$ is approximately $\tfrac{1}{2}a\,\Delta t^2$. With $a = 1$ m/s² and $\Delta t = 4$ ms, this is 0.008 mm, negligible. Jitter and unknown latency are far more harmful than extrapolation.

#### Position Error Budget

Worst-case linear sum:

$$\Delta x = v\,\Delta t + \epsilon_{enc} + \epsilon_{cal} + \epsilon_{det}$$

For independent random contributions, a root-sum-square estimate is more realistic:

$$\Delta x_{RSS} = \sqrt{(v\,\Delta t)^2 + \epsilon_{enc}^2 + \epsilon_{cal}^2 + \epsilon_{det}^2}$$

where $\Delta t$ is the timing uncertainty between the true detection instant and the instant the encoder count is recorded, $\epsilon_{enc}$ is the encoder quantization (one count, 0.0767 mm in the example above), $\epsilon_{cal}$ covers scale and frame calibration error, and $\epsilon_{det}$ is the detection or vision localization error.

**Example**

At $v = 600$ mm/s:

| Latch method | $\Delta t$ | $v\,\Delta t$ |
| --- | --- | --- |
| Software sampling in a 10 ms PLC scan | up to 10 ms | up to 6 mm |
| Software sampling in a 2 ms fast task | up to 2 ms | up to 1.2 mm |
| Hardware latch on a fast sensor input | about 50 µs | about 0.03 mm |
| Camera trigger with hardware latch | about 100 µs | about 0.06 mm |

A 6 mm error is fatal for a small vacuum cup. This is why high-accuracy tracking always uses a hardware capture function (also called latch, registration, or measuring input, depending on the platform).

---

### Encoder Integration

#### Mounting and Selection

- Prefer a **spring-loaded measuring wheel** or an encoder on a **non-driven idler roller**. Motor-shaft encoders ignore belt slip and stretch.
- Use a wheel material with good traction (polyurethane or knurled) and make sure it stays in contact at all belt speeds.
- Choose a resolution that keeps $k$ well below the required positioning accuracy, but confirm the maximum count rate stays within the counter input specification.
- Use differential (RS-422 or line driver) encoder outputs with shielded cable for noise immunity in electrically noisy cells.

#### Distributing the Encoder Signal

| Method | Description | Consideration |
| --- | --- | --- |
| Hardware splitter or dual-output encoder | Same pulse train wired to PLC and robot controller | Lowest latency, no network dependence, extra wiring |
| PLC master, value over fieldbus | PLC reads the encoder and sends timestamped counts to the robot | Requires clock synchronization or extrapolation, jitter must be characterized |
| Robot controller master, value to PLC | Robot reads the encoder and shares it | Symmetric problem, PLC-side latches need the same care |
| Synchronized network time (for example EtherCAT distributed clocks, PROFINET IRT, or IEEE 1588-based time sync) | Devices share a common time base and timestamp captures | Enables accurate cross-device latches when both sides support it |

Rule: **The device that performs the pick motion must have access to the encoder count that corresponds to the detection instant.** The snapshot count travels with every target, so the robot never has to guess when the product was detected.

#### Encoder Plausibility Monitoring

Compare the encoder-derived speed with the drive's speed feedback or commanded speed. A persistent disagreement indicates a slipping wheel, broken coupling, wiring fault, or lost counts.

```pascal
// Scale calculation and plausibility check (conceptual)
MmPerCount := (3.14159265 * WheelDia_mm) / (EncPPR * 4.0 * GearRatio);

// Speed from encoder, computed over a fixed sampling interval
EncSpeed_mm_s := (DINT_TO_REAL(EncNow - EncPrev) * MmPerCount) / SampleTime_s;

// Flag if encoder speed and drive speed disagree beyond tolerance
SpeedMismatch := ABS(EncSpeed_mm_s - DriveSpeed_mm_s) > MismatchTol_mm_s
                 AND DriveSpeed_mm_s > MinSpeedForCheck_mm_s;
```

Integer subtraction across the 32-bit counter boundary behaves differently between platforms. Confirm wrap-around behavior in the target PLC before relying on it (see the queue example later for a wrap-safe approach).

---

### Detection Methods

#### Photoelectric Sensor Tracking

A single-lane line with uniformly oriented products can be tracked with a fast photoelectric sensor at a known distance upstream of the robot.

- On the **leading edge**, latch the encoder count $E_{rise}$.
- On the **trailing edge**, latch $E_{fall}$.
- Product length and center follow from encoder counts:

$$L = k\,(E_{fall} - E_{rise}), \qquad x_{center} = x_{sensor} + \frac{L}{2}\ \text{(at latch time, in belt frame)}$$

- Use the length measurement to reject double products (two products touching) or undersized items.
- The y-position and orientation must be constant by design. Otherwise use vision.

Sensor requirements: response time well below the latch accuracy needed (sub-millisecond for high-speed belts), a repeatable detection threshold, and mounting that keeps the beam clear of dust and spillage.

#### Vision-Guided Detection

Vision provides position $(x, y)$, orientation $\theta$, product type, and quality classification. A camera trigger tied to belt travel keeps image coverage consistent at any speed.

**Encoder-based image triggering**

Trigger an image every $S_{trig}$ mm of belt travel, corresponding to:

$$N_{trig} = \left\lfloor \frac{S_{trig}}{k} \right\rfloor \ \text{counts}$$

To avoid gaps, the trigger step must satisfy:

$$S_{trig} \le L_{FOV} - L_{obj,max} - M_{overlap}$$

**Example**

Field of view along the belt $L_{FOV} = 400$ mm, largest product length 80 mm, overlap margin 20 mm:

$$S_{trig} \le 400 - 80 - 20 = 300\ \text{mm}$$



$$N_{trig} = \lfloor 300 / 0.0767 \rfloor = 3911\ \text{counts}$$

At $v = 600$ mm/s, this is one image every 0.5 s, so the vision system must sustain at least 2 images/s with its processing time included.

**Latching at exposure**

Latch the encoder count at the camera trigger or exposure signal (hardware latch), and attach that count to every detection from that image. Because the count is latched at exposure, image processing time and network latency do not corrupt the position. They only reduce the distance available before the product reaches the robot.

**Minimum camera-to-robot distance**

$$D_{min} = v\,(t_{proc} + t_{comm} + t_{plan}) + L_{obj} + M$$

**Example**

Processing 120 ms, communication 20 ms, planning and queue update 50 ms, belt at 600 mm/s, object length 60 mm, margin 40 mm:

$$D_{min} = 600 \cdot 0.19 + 60 + 40 = 214\ \text{mm}$$

**Motion blur**

$$blur = v \cdot t_{exp}$$

With $t_{exp} = 200\ \mu s$ and $v = 600$ mm/s, blur is 0.12 mm. Strobed lighting with short exposure keeps blur negligible at high speeds.

**Duplicate suppression**

Overlapping images or repeated triggers can detect the same product twice. Before adding a detection to the queue, project all queued products to the same instant using their snapshot counts and reject any candidate within a duplicate radius $r_{dup}$ of an existing entry (with matching type and similar orientation). Choose $r_{dup}$ from localization repeatability and product size (a fraction of the smallest product dimension is a common starting point [Inference: tune to the application]).

**Vision options**

| Type | Use case |
| --- | --- |
| 2D grayscale or color | Flat products, known height, high speed |
| 2D with pattern matching or blob analysis | Consistent shapes and contrast |
| 3D (structured light, stereo, ToF) | Stacked or randomly oriented items, height-dependent picking |
| Deep-learning detection | Variable, deformable, or overlapping products (for example produce, poultry, bulk parcels) |

---

### Calibration and Setup

#### Encoder Scale Verification

1. Mark a reference position on the belt.
2. Jog the belt a measured distance (use a long tape or laser distance meter, several meters if possible).
3. Compare the encoder count change with the expected count. Adjust $k$ (or wheel diameter) until the measured and calculated distances agree.
4. Repeat at multiple speeds to check slip.

#### Robot-to-Belt Frame Calibration

Typical procedure on a robot controller with a tracking option:

1. Define the belt frame origin by touching the tool center point (TCP) to a reference mark on the belt while recording the encoder count.
2. Teach a second point further along the belt travel direction to define the x-axis.
3. Teach a third point across the belt to define the y-axis and belt plane.
4. Teach the upstream and downstream window limits by jogging the robot to the desired positions (or by entering distances).
5. Verify by tracking a marked point at several belt speeds.

#### Camera-to-Belt Calibration

1. Place a calibration target on the belt and capture an image, latching $E_1$.
2. Advance the belt by a known distance and capture again, latching $E_2$.
3. The target displacement in image coordinates gives the belt direction vector and scale. Check that:

$$\lVert \mathbf{p}_2 - \mathbf{p}_1 \rVert \approx k\,(E_2 - E_1)$$

4. Complete a hand-eye calibration by touching known target positions with the robot TCP, which maps camera coordinates to belt or robot coordinates.
5. Validate with test pieces at multiple belt positions across the full belt width.

#### Measuring Fixed Latency

A speed-dependent pick offset reveals an uncompensated delay. Run the belt at two speeds and measure the along-belt offset:

$$t_{delay} = \frac{\Delta x_2 - \Delta x_1}{v_2 - v_1}$$

**Example**

Offset is 1.0 mm at 200 mm/s and 9.0 mm at 600 mm/s:

$$t_{delay} = \frac{9.0 - 1.0}{600 - 200} = 0.020\ \text{s} = 20\ \text{ms}$$

The speed-independent offset is $1.0 - 200 \times 0.020 = -3.0$ mm, which points to a static calibration error. Correct the timing (a latch or trigger delay parameter) and the static offset separately.

---

### Tracking Window Design and Robot Sizing

#### Window Length and Time

The time a product spends inside a robot's tracking window is:

$$t_w = \frac{L_w}{v}$$

The window must be long enough for the robot to reach, synchronize with, grip, and lift the product:

$$L_w \ge v\,(T_{reach} + T_{pick}) + L_{obj} + M$$

**Example**

$T_{reach} = 0.25$ s, $T_{pick} = 0.10$ s (including vacuum build), $v = 600$ mm/s, $L_{obj} = 60$ mm, margin $M = 40$ mm:

$$L_w \ge 600\,(0.35) + 60 + 40 = 310\ \text{mm}$$

In practice, the window is made longer than this minimum, so the robot can also choose the best target and recover from slightly late assignments.

Window limits also depend on reach. The tool must remain within the robot's reachable workspace with enough dexterity across the entire window. Downstream limits should also leave room for the robot to finish a pick that starts near the end.

#### Arrival Rate, Capacity, and Robot Count

Mean arrival rate and pitch:

$$\lambda = \frac{v}{p}\ \text{(products/s)}, \qquad p = \frac{v}{\lambda}$$

Robot capacity:

$$R_r = \frac{1}{T_c}$$

where $T_c$ is the average pick-to-place cycle time. Utilization with $N$ robots:

$$\rho = \frac{\lambda}{N\,R_r}$$

The number of robots for a target maximum utilization $\rho_{max}$:

$$N \ge \frac{\lambda}{\rho_{max}\,R_r}$$

Target $\rho_{max}$ of 0.8 to 0.9 is a common design range [Inference: depends on how much randomness in product arrival and how costly a missed pick is]. Running near 100% utilization guarantees lost products whenever arrival randomness creates a burst.

#### Cycle Time Composition

$$T_c = T_{approach} + T_{sync} + T_{grip} + T_{lift} + T_{transfer} + T_{release} + T_{return}$$

| Component | Typical drivers |
| --- | --- |
| Approach | Distance to target, axis dynamics, rotation about Z |
| Sync | Matching belt velocity before contact |
| Grip | Vacuum build or finger closing, part settling |
| Lift and transfer | Path length, acceleration limits, product stability |
| Release | Blow-off, finger opening |
| Return | Distance back to the next pick region |

#### Robot Types

| Type | Strengths | Limitations |
| --- | --- | --- |
| Delta (parallel) | Very high speed and acceleration, light payloads, small footprint above belt | Limited payload, limited work envelope, usually 3 or 4 DoF |
| SCARA | Fast planar motion, good repeatability, compact | Limited vertical stroke, reach in a plane |
| 6-axis articulated | Flexible orientation, large payloads, wide reach | Slower cycle for light payloads, singularities |
| Cartesian or gantry | Long stroke, large work areas, easy multi-pick | Lower dynamics for large moving masses |

Typical rates and payloads differ widely by product, gripper mass, and stroke, so treat catalog figures as application-specific.

---

### Object Queue Management

#### Object Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Free
    Free --> Queued: Detection stored with E_snap
    Queued --> Assigned: Robot acknowledges target Id
    Queued --> Lost: Position passes downstream limit
    Assigned --> Free: Pick and place complete
    Assigned --> Free: Pick failed and released
    Lost --> Free: Counted and cleared
```

#### Selection Policies

| Policy | Behavior | When to use |
| --- | --- | --- |
| Most downstream first (oldest first) | Picks the product closest to the downstream limit | Default choice, minimizes lost products |
| Closest to robot | Picks the product with the shortest reach | Maximizes speed, risks losing older products |
| Type priority | Picks specific types first | Mixed-product sorting |
| Lane priority | Alternates or prioritizes lanes | Multi-lane belts |
| Skip strategy | An upstream robot intentionally skips products to leave work for downstream robots | Load balancing between robots |

Line balancing matters. Without a strategy, the first robot sees the highest load and the last robot sees leftovers. Options are lane-based assignment, skipping every nth product on upstream robots, or dynamic assignment by the PLC based on each robot's status.

#### Queue Handling Example

The following conceptual Structured Text sketch stores detections, retires products that pass the downstream limit, and offers the most downstream eligible product to a robot. The PLC uses computed positions only for window checks and lost-product detection. The robot recomputes the final pick position itself from the snapshot count and coordinates, so PLC scan delay does not affect pick accuracy. Product Ids must start at 1, because Id 0 means "no acknowledgment" in the handshake inputs.

```pascal
TYPE ST_PickTarget :
STRUCT
    Id        : UDINT;   // Unique product Id, starts at 1
    Kind      : INT;     // Product type or recipe index
    X_mm      : REAL;    // Along-belt position at snapshot (belt frame)
    Y_mm      : REAL;    // Across-belt position at snapshot
    Rz_deg    : REAL;    // Orientation about the belt normal
    EncSnap   : DINT;    // Encoder count latched at detection or exposure
    State     : INT;     // 0 = free, 1 = queued, 2 = assigned
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_PickQueue
VAR_INPUT
    EncNow       : DINT;    // Live encoder count
    MmPerCount   : REAL;    // Belt scale k
    UpLimit_mm   : REAL;    // Upstream window limit (belt frame)
    DownLimit_mm : REAL;    // Downstream window limit (belt frame)
    Margin_mm    : REAL;    // Do not offer targets closer than this to the downstream limit
    NewTargetReq : BOOL;    // Vision or sensor result is valid
    NewTarget    : ST_PickTarget;
    AckId        : UDINT;   // Id echoed by robot when it accepts a target
    DoneId       : UDINT;   // Id echoed by robot when pick and place completed
    FailId       : UDINT;   // Id echoed by robot when the pick failed
END_VAR
VAR_OUTPUT
    TargetValid   : BOOL;
    Target        : ST_PickTarget;
    Target_X_Now  : REAL;   // Diagnostic only
    QueueDepth    : UINT;
    LostCount     : UDINT;
    FailCount     : UDINT;
    OverflowCount : UDINT;
END_VAR
VAR
    Queue      : ARRAY[0..31] OF ST_PickTarget;
    rNew       : R_TRIG;
    i          : INT;
    sel        : INT;
    stored     : BOOL;
    xNow       : REAL;
    xBest      : REAL;
    diffCounts : LINT;
    depth      : UINT;
END_VAR

rNew(CLK := NewTargetReq);

// 1) Store a new detection in the first free slot
IF rNew.Q THEN
    stored := FALSE;
    FOR i := 0 TO 31 DO
        IF (NOT stored) AND (Queue[i].State = 0) THEN
            Queue[i] := NewTarget;
            Queue[i].State := 1;
            stored := TRUE;
        END_IF;
    END_FOR;
    IF NOT stored THEN
        OverflowCount := OverflowCount + 1;
    END_IF;
END_IF;

// 2) Process robot handshake echoes
FOR i := 0 TO 31 DO
    IF (Queue[i].State = 1) AND (AckId <> 0) AND (Queue[i].Id = AckId) THEN
        Queue[i].State := 2;               // Robot has taken the target
    ELSIF (Queue[i].State = 2) AND (DoneId <> 0) AND (Queue[i].Id = DoneId) THEN
        Queue[i].State := 0;               // Completed, free the slot
    ELSIF (Queue[i].State = 2) AND (FailId <> 0) AND (Queue[i].Id = FailId) THEN
        Queue[i].State := 0;               // Failed, release and count
        FailCount := FailCount + 1;
    END_IF;
END_FOR;

// 3) Update positions, retire lost products, select the best target
sel := -1;
xBest := -1.0E9;
depth := 0;

FOR i := 0 TO 31 DO
    IF Queue[i].State = 1 THEN
        // Wrap-safe signed difference of two 32-bit counters using 64-bit arithmetic
        diffCounts := DINT_TO_LINT(EncNow) - DINT_TO_LINT(Queue[i].EncSnap);
        IF diffCounts > LINT#2147483647 THEN
            diffCounts := diffCounts - LINT#4294967296;
        ELSIF diffCounts < LINT#-2147483648 THEN
            diffCounts := diffCounts + LINT#4294967296;
        END_IF;

        xNow := Queue[i].X_mm + LINT_TO_REAL(diffCounts) * MmPerCount;

        IF xNow > DownLimit_mm THEN
            Queue[i].State := 0;           // Left the window unpicked
            LostCount := LostCount + 1;
        ELSE
            depth := depth + 1;
            IF (xNow >= UpLimit_mm) AND (xNow <= (DownLimit_mm - Margin_mm))
               AND (xNow > xBest) THEN
                xBest := xNow;
                sel := i;
            END_IF;
        END_IF;
    END_IF;
END_FOR;

QueueDepth := depth;
IF sel >= 0 THEN
    Target := Queue[sel];
    Target_X_Now := xBest;
    TargetValid := TRUE;
ELSE
    TargetValid := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

**Notes on the example**

- `LINT` literals and 64-bit types depend on the platform. Verify support and literal syntax in the target PLC.
- One queue per robot is common. In a multi-robot line, the PLC passes items that a robot did not take (past its downstream limit) on to the next robot's queue instead of counting them lost. Only the last robot's leftovers are true losses.
- Add a watchdog for targets stuck in the assigned state (no done or fail echo within a timeout) so a robot fault cannot leak queue slots.
- The dynamic behavior and handshake edge cases (for example a robot echoing an Id twice) vary by robot interface, so test them explicitly.

---

### PLC–Robot Interface

#### Typical Signals

| Direction | Signal | Purpose |
| --- | --- | --- |
| PLC to robot | Cell enable, start, stop, reset | Basic run control |
| PLC to robot | Recipe or product type | Gripper and place pattern selection |
| PLC to robot | Target valid and target data (Id, X, Y, Rz, Kind, E_snap) | Delivers the pick target |
| PLC to robot | Conveyor running and speed valid | Allows tracking |
| PLC to robot | Place slot index or pattern step | Selects the destination |
| Robot to PLC | Ready, in auto, tracking active | Robot state |
| Robot to PLC | Target acknowledge (Id) | Target accepted, PLC marks it assigned |
| Robot to PLC | Pick complete (Id) or pick failed (Id) | Closes the handshake |
| Robot to PLC | Placed count, cycle time, gripper status | Line counting and diagnostics |
| Robot to PLC | Fault code, warning, request to slow or stop the belt | Fault handling and flow control |

Typical transports are PROFINET, EtherNet/IP, EtherCAT, or Modbus TCP for cyclic data. Use cyclic I/O for handshake and status. Use acyclic or message-based exchange (or fast cyclic blocks) for larger target payloads and recipes.

#### Handshake Principles

- **Id-based acknowledgment:** The robot echoes the target Id it accepted. The PLC never assumes a target was taken because a bit changed.
- **Level plus Id, not pulses:** Handshake signals should survive a missed scan or network cycle.
- **Data valid before valid flag:** The PLC writes all target fields, then sets the valid flag (or increments a counter), so the robot never reads half-updated data. Use a sequence counter or double-buffering if the interface is not atomic.
- **Timeouts:** Every wait has a timeout that raises a diagnosable fault.

```mermaid
sequenceDiagram
    participant ENC as Encoder and counter
    participant CAM as Vision system
    participant PLC as PLC
    participant RC as Robot controller
    ENC->>CAM: Trigger image every N counts
    ENC->>PLC: Latch E_snap at exposure
    CAM->>PLC: Detections with X, Y, angle, type
    PLC->>PLC: Add to queue with E_snap and remove duplicates
    PLC->>RC: Target Id with X, Y, angle, E_snap and valid flag
    RC->>PLC: Acknowledge Id
    RC->>RC: Compute live position from E_snap and track
    RC->>RC: Approach, grip, lift, transfer, release
    RC->>PLC: Pick complete Id
    PLC->>PLC: Free queue slot and update counters
```

---

### Pick Cycle Flow

```mermaid
flowchart TD
    A["Robot idle and ready"] --> B{"Target offered by PLC?"}
    B -- No --> A
    B -- Yes --> C["Acknowledge target Id"]
    C --> D["Compute live position from E_snap and current count"]
    D --> E{"Reachable within window before downstream limit?"}
    E -- No --> F["Release target and report as missed"]
    F --> A
    E -- Yes --> G["Move to approach point in belt frame"]
    G --> H["Descend and synchronize with belt velocity"]
    H --> I["Close gripper or enable vacuum"]
    I --> J{"Grip confirmed within timeout?"}
    J -- No --> K["Release target as failed and retry with next target"]
    K --> A
    J -- Yes --> L["Lift and transfer to place position"]
    L --> M["Place and release"]
    M --> N{"Release confirmed?"}
    N -- No --> O["Raise fault and hold"]
    N -- Yes --> P["Report pick complete Id"]
    P --> A
```

---

### End-of-Arm Tooling and Pick Physics

#### Gripper Types

| Type | Strengths | Considerations |
| --- | --- | --- |
| Vacuum cups | Fast, flexible, good for flat or smooth products | Needs a good seal, vacuum build time, filters, and cup wear management |
| Mechanical fingers | Positive grip, handles porous products | Needs clearance, slower motion, wear |
| Soft or compliant fingers | Handles delicate, irregular items (produce, bakery) | Lower grip force, lower speed |
| Needle or specialty grippers | Textiles, foam, food sheets | Application-specific |
| Multi-pick heads | Several products per cycle | Requires product spacing control and matched place pattern |

#### Vacuum Sizing (Simplified)

Holding force from $n$ cups of diameter $d$ at effective vacuum $\Delta P$:

$$F_{hold} = \frac{n\,\Delta P\,\pi d^2}{4\,SF}, \qquad F_{req} = m\,(g + a)\,SF$$

where $m$ is product mass, $g$ is gravity, $a$ is the tool acceleration during transfer, and $SF$ is a safety factor.

**Example**

Product mass 0.2 kg, transfer acceleration 30 m/s², $SF = 2$, effective vacuum 60 kPa (single cup, perfect seal assumed):

$$F_{req} = 0.2\,(9.81 + 30)\,2 = 15.9\ \text{N}$$



$$A = \frac{15.9}{60000} = 2.65 \times 10^{-4}\ \text{m}^2 \ \Rightarrow\ d \approx 18.4\ \text{mm}$$

Real cups lose force to leakage, surface texture, product flex, and off-center contact. Real-world sizing uses supplier data, tilting and shear loads, and test runs. Behavior varies with product surface, cup design, and vacuum generator.

#### Vacuum Timing and Verification

- **Vacuum build time:** The robot must track the product for the vacuum-build time without lifting. Add a pressure or vacuum switch and require a confirmed grip before lifting.
- **Blow-off:** Use a short blow-off pulse at release for a clean drop, and verify it does not disturb neighboring products.
- **Vacuum loss monitoring:** Continuous monitoring during transfer detects dropped products. A drop event should be reported to the PLC.
- **Grip fault handling:** Distinguish "no product picked" (retry) from "vacuum lost during transfer" (product may lie in the cell, possible hazard or contamination).

---

### Place Strategies

| Strategy | Description | Key requirements |
| --- | --- | --- |
| Static tray or carton placement | Place into a fixed position from a pattern table | Pattern index, slot fill state, carton presence sensing |
| Tracked carton placement | Cartons on a second conveyor are tracked independently | Second encoder or shared encoder, second frame, carton detection |
| Palletizing or layer building | Repeated patterns with layer logic | Pattern generator, pallet presence, layer sheet handling |
| Multi-pick to multi-place | Grip several items and place each into its own slot | Pitch matching, gripper with individual valves |
| Sorting and reject | Route items by type or quality | Vision classification, multiple destinations |

**Pattern management**

- Store patterns as arrays of (x, y, z, rotation) offsets per slot with a slot-state array in the PLC.
- The PLC assigns the next free slot, and the robot reports which slot was filled.
- After a pick failure or product drop, the slot stays free.
- Update slot status only when a placement is confirmed.

**Placing onto a moving conveyor**

The place target is also defined in the moving frame of the destination conveyor. Timing must cover the place tracking window, the carton position, and the release moment. Verify that a robot controller supports two independent tracked conveyors, or implement the second frame in the PLC motion runtime.

---

### Line Coordination and Flow Control

#### Line Coordination

- **Starved and blocked states:** A robot line with no incoming products (starved) or with no free destination (blocked) should signal upstream and downstream equipment and enter an idle or suspended state.
- **PackML state alignment:** Machines built on the PackML state model map naturally onto Idle, Starting, Execute, Held, Suspended (starved or blocked), Stopping, and Aborting states, with the robot cell reporting its own state to the line controller.
- **Recipe changeover:** Recipe data covers product type, gripper configuration, pattern, window limits, speed limits, and vision job selection.

#### Belt Speed Control

The PLC can adjust belt speed to match robot capacity:

- Slow the belt when queue depth rises or lost-product count increases.
- Speed up when robots are under-utilized.
- Use hysteresis and ramp limits to prevent oscillation, and keep belt acceleration within limits so products do not slip or shift on the belt.

A simple rule is a speed setpoint $v_{set} = v_{nom}\,f(\rho)$, where $f$ decreases above the desired utilization and recovers with a delay. Because tracking is encoder-based, changing belt speed does not by itself break tracking, but the robot's dynamic reserve and gripper limits still apply.

#### Diagnostics and Key Performance Indicators

| Indicator | Meaning |
| --- | --- |
| Detected products per minute | Vision or sensor throughput |
| Picked products per minute | Actual robot output |
| Pick success rate | Picked divided by attempted |
| Lost product rate | Products leaving the last window unpicked |
| Average and peak queue depth | Buffer stress and burst behavior |
| Robot utilization | Time spent in active cycle |
| Grip failure rate | Vacuum or gripper reliability |
| Vision yield | Valid detections per image, false detections |
| Cycle time distribution | Reveals slowdowns and outliers |

---

### Fault Handling and Recovery

| Event | Effect on tracking | Recommended reaction |
| --- | --- | --- |
| Planned belt stop | Encoder stops, products frozen in belt frame | Allow the robot to finish or continue picking static products, keep the queue |
| Robot stopped while belt runs | Products keep moving and may pass the window | On restart, discard or re-validate queue entries and re-image if positions are uncertain |
| Safety stop of the cell | Same as above, plus possible belt stop | Restart only through a defined reset and restart sequence |
| Encoder failure (no counts, belt running) | All positions invalid | Detect with plausibility check, stop picking, raise fault |
| Encoder direction reversal | Counts decrease, positions move backward | Disable picking when speed is negative, or handle deliberate reverse explicitly |
| Vision or camera failure | No new targets | Alarm, slow or stop the belt, optionally divert products |
| Queue overflow | New detections dropped | Alarm and slow the belt, enlarge or tune the queue |
| Repeated pick failures | Vacuum or gripper problem | Raise a warning after a threshold and stop before quality escapes |
| Communication loss PLC-robot | Handshake interrupted | Robot finishes or aborts the cycle safely, PLC invalidates assigned targets |

Restart strategies:

1. **Flush and re-image:** Clear the queue and rely on new detections after restart. Safest, but products already past the camera will not be picked.
2. **Keep queue while belt stopped:** If the belt stopped at the same time as the robot, positions are still valid and picking can continue.
3. **Re-validate with a downstream sensor:** Use a downstream photoelectric check or second camera to confirm positions after an interruption.

---

### Safety Considerations

Robot cells with conveyors have hazards from robot motion, pinch and shear points on belts and rollers, product ejection, and unexpected start-up. Safety functions must be implemented in safety-rated hardware and logic. The tracking and queue logic described here is standard control logic and must never be relied on for safety.

- **Guarding and access:** Perimeter guarding with interlocked doors, plus protection at conveyor openings (tunnels or light curtains sized so a person cannot reach the hazard zone through the opening).
- **Stopping:** A protective stop of the robot does not stop a running belt. Decide deliberately whether the belt stops too, and design the restart sequence as described in the fault handling table.
- **Speed and force limits:** Reduced speed for teaching and commissioning inside the cell, with enabling devices where required.
- **Conveyor hazards:** Pinch points at rollers, return rollers, and transfer points need guards or covers.
- **Muting:** Allowing products through a protective opening while blocking people is done with certified muting logic, not standard PLC logic.

The applicable requirements depend on the standards and regulations for the machine's location and use, and a competent safety engineer must validate the design.

---

### Worked Example: Four-Robot Packaging Line

**Requirements**

- Target throughput 360 products/min ($\lambda = 6$ products/s).
- Belt speed 600 mm/s.
- Delta robots with an average cycle $T_c = 0.5$ s ($R_r = 2$ picks/s) [illustrative value, real cycle times depend on payload, stroke, and gripper].
- Target maximum utilization 0.85.

**Step 1: Mean pitch**

$$p = \frac{v}{\lambda} = \frac{600}{6} = 100\ \text{mm}$$

**Step 2: Robots required**

$$N \ge \frac{6}{0.85 \times 2} = 3.53 \ \Rightarrow\ N = 4$$

**Step 3: Utilization with four robots**

$$\rho = \frac{6}{4 \times 2} = 0.75$$

**Step 4: Window sizing**

From the earlier window formula, the minimum window is about 310 mm. Choose 550 mm windows for margin. Four robots need roughly $4 \times 550 = 2200$ mm of belt plus spacing between robot bases.

**Step 5: Camera placement**

With $D_{min} \approx 214$ mm, place the camera field of view so its downstream edge is at least about 250 mm upstream of the first robot's upstream limit.

**Step 6: Camera trigger**

Field of view 400 mm, trigger step 300 mm, giving $N_{trig} = 3911$ counts (one image every 0.5 s).

**Step 7: Load balancing**

The first robot would see the highest utilization if it picked everything it could. Assign a skip or lane strategy, or cap each robot's share so the load is close to $6/4 = 1.5$ picks/s per robot.

**Output:** A four-robot line with 550 mm windows, camera-triggered every 300 mm of belt travel, targeting 75% average utilization. The design leaves headroom for bursts, recovers missed products at the next robot, and counts only products leaving the fourth window as lost.

---

### Commissioning Procedure

1. **Mechanical checks:** Belt tracking, encoder wheel contact, camera and lighting mounting, robot mounting, and gripper installation.
2. **Encoder verification:** Confirm scale, direction, and count stability at multiple speeds. Confirm that the plausibility check works.
3. **Detection setup:** Configure the sensor or vision job, verify hardware latch behavior, and confirm detection at all belt positions and speeds.
4. **Frame calibration:** Calibrate belt frame, tracking limits, and camera-to-belt relationship.
5. **Latency and offset measurement:** Measure speed-dependent and static offsets and correct them separately.
6. **Static pick tests:** Pick with the belt stopped to prove the robot and tool positions.
7. **Low-speed tracking tests:** Pick at low belt speed, then increase in steps to full speed while recording pick accuracy.
8. **Handshake tests:** Force timeouts, duplicate Ids, and lost acknowledgments and check the PLC and robot reactions.
9. **Load tests:** Run at maximum arrival rate and burst patterns while monitoring queue depth and lost products.
10. **Fault and restart tests:** Test e-stop recovery, belt stop, vision loss, encoder loss, and communication loss.
11. **Acceptance:** Record pick success rate, lost rate, cycle time, and product quality over an agreed run length.

---

### Troubleshooting

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Pick offset along the belt that grows with belt speed | Uncompensated latency in latch, trigger, or network | Latency test at two speeds, hardware latch configuration, camera trigger delay |
| Constant along-belt offset at any speed | Static calibration error | Belt frame origin, camera calibration, tool center point |
| Consistent across-belt offset | Y calibration or belt frame rotation | Frame axes, belt direction vector, TCP |
| Offset that varies with distance traveled | Wrong encoder scale or slip | Scale verification over a long distance, wheel contact, drive vs encoder speed |
| Random scatter in pick position | Latch jitter, product sliding on belt, vision noise | Latch method, product stability, lighting and exposure |
| Misses at higher speed only | Window too short or robot dynamics limit | Window length calculation, cycle time, target selection policy |
| Double picks or ghost picks | Duplicate detections | Duplicate radius, trigger step vs field of view, queue removal on pick |
| Products picked late or lost at start | Camera too close to window, or vision too slow | Minimum camera distance calculation, processing time |
| Grip failures | Vacuum leak, wrong cup size, insufficient dwell | Vacuum verification, tool sizing, dwell time, product surface |
| Tracking breaks after a stop | Stale queue or wrong restart strategy | Restart logic, queue flush rules |
| Encoder speed disagrees with drive speed | Slip, wrong scale, coupling issue | Measuring wheel, gear ratio, scale entry |
| Handshake hangs | Missing acknowledgment or non-atomic data update | Id echo, valid flag ordering, timeouts |

---

### Common Pitfalls

- Using **software sampling in the PLC scan** instead of a hardware latch for the detection instant.
- **Not storing the encoder count** with each product and instead using the time of arrival at the PLC.
- Designing windows from the **average** arrival rate and ignoring bursts.
- Running robots near 100% utilization.
- Letting the first robot pick everything possible without any **load balancing**.
- Mounting the encoder on the **motor shaft** and ignoring belt slip and stretch.
- Ignoring **encoder wrap-around** or direction reversal in position math.
- Skipping **duplicate suppression** when image fields of view overlap.
- Neglecting **vacuum build time and grip verification** in the cycle time.
- Sizing vacuum cups for static holding only and ignoring **dynamic loads** during fast transfer.
- Forgetting the **restart behavior** after a robot stop while the belt kept moving.
- Treating tracking or queue logic as if it were a **safety function**.
- Testing only at low speed and assuming accuracy scales.

**Conclusion**

Conveyor tracking works by making product position a function of encoder count. Each detection is stored as a static position plus a hardware-latched count, and each robot recomputes the live position and moves within a tracking window sized for belt speed and cycle time. A dependable pick-and-place line combines that accurate measurement with disciplined queue management, robot sizing from arrival rate and utilization, a robust handshake between the PLC and robot, and tested fault and restart behavior. Achievable accuracy and throughput depend on the specific belt, product, gripper, robot, and vision system, so confirm them through measurement during commissioning.

**Related Topics**

- Hardware capture (latch) configuration on PLC counter and motion modules
- Delta robot kinematics and PLC-based kinematic transformation
- Hand-eye calibration methods and 3D vision for random bin and belt picking
- Multi-robot task allocation and load balancing algorithms
- Queueing theory for buffer and robot sizing
- Vacuum gripper design, vacuum generators, and grip verification
- Palletizing patterns and layer-building logic
- Time synchronization with EtherCAT distributed clocks, PROFINET IRT, and IEEE 1588
- PackML state model integration for robotic packaging lines
- Safeguarding conveyor openings and muting design
- Vision-based quality inspection and reject handling
- OEE monitoring and predictive maintenance for pick-and-place cells