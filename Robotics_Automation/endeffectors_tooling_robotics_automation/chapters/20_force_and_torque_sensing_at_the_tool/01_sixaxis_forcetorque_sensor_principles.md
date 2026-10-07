## Six-Axis Force/Torque Sensor Principles


A six-axis force/torque (F/T) sensor is a transducer, usually mounted between the robot flange and the end-effector, that measures the three orthogonal force components ($F_x, F_y, F_z$) and the three orthogonal moment components ($M_x, M_y, M_z$) transmitted through it. The output is a **wrench**, a six-element vector describing the complete mechanical interaction between the tool and its environment. Wrench measurement underpins force-controlled assembly, polishing, deburring, contact detection, collision detection, hand guiding, and process quality monitoring.

### Purpose and Context

A **wrench** combines force and moment about a defined origin:

$$\mathbf{w} = \begin{bmatrix} F_x & F_y & F_z & M_x & M_y & M_z \end{bmatrix}^T$$

The sensor reports the wrench in its own **sensor coordinate frame**, whose origin is typically at the geometric center of the sensing element. Useful robot behavior generally requires expressing that wrench at the tool contact point and in the robot base or task frame, so the principles below cover both the measurement physics and the frame handling.

**Key Points**

- A six-axis sensor is a **multi-axis load cell**: a stiff elastic structure whose small, measurable deformation is converted to electrical signals.
- Six or more independent strain or displacement channels are combined through a **calibration matrix** to recover the six wrench components.
- Raw output always includes **gravity, inertial, and thermal contributions** that must be compensated before it represents true contact load.
- Every sensor trades **stiffness, resolution, range, and overload capacity** against each other.

### Measurement Chain

```mermaid
flowchart LR
    A[Applied Wrench at Tool] --> B[Elastic Structure Deforms]
    B --> C[Transducer Elements: strain gauges, capacitive plates, optical sensors]
    C --> D[Signal Conditioning: bridge excitation, amplification, filtering]
    D --> E[ADC]
    E --> F[Calibration Matrix Multiplication]
    F --> G[Bias, Temperature, Gravity Compensation]
    G --> H[Wrench in Sensor Frame]
    H --> I[Frame Transformation to Tool or Base Frame]
    I --> J[Robot Controller or Process Logic]
```

### Physical Principles

#### Elastic Deformation

Load applied to the sensor body produces strain in a purpose-designed flexure structure. For a linear elastic element:

$$\varepsilon = \frac{\sigma}{E}, \qquad \sigma = \frac{F}{A} \text{ (axial)}, \qquad \sigma = \frac{M y}{I} \text{ (bending)}$$

where $\varepsilon$ is strain, $\sigma$ is stress, $E$ is Young's modulus, $A$ is cross-sectional area, $M$ is bending moment, $y$ is distance from the neutral axis, and $I$ is the second moment of area. Sensor bodies are typically machined from aluminum, steel, or titanium alloys chosen for a linear, low-hysteresis response and stable modulus.

#### Structural Topologies

Common flexure arrangements distribute the load among several beams so that different load components deform different subsets of beams:

| Topology | Description | Characteristics |
| --- | --- | --- |
| Spoked / radial beams (Stewart-like or hub-and-spoke) | Central hub connected to an outer ring by beams | Compact, common in commercial flange-mounted units |
| Cross-beam | Orthogonal beam pairs carrying strain gauges | Good decoupling, moderate stiffness |
| Stewart-platform-type (six-strut) | Six axial struts in a parallel arrangement | Each strut measures axial load only, simple math, higher structural coupling |
| Monolithic ring / tripod | Single machined body with three or more legs | Rugged, low hysteresis |

The specific geometry determines the **sensitivity distribution** across axes, the natural frequency, and the degree of **cross-talk** between channels.

### Transduction Technologies

#### 1. Strain Gauge (Metallic Foil and Semiconductor)

The resistance change of a gauge is proportional to strain:

$$\frac{\Delta R}{R} = GF \cdot \varepsilon$$

where $GF$ is the gauge factor (approximately 2 for metallic foil and substantially higher for semiconductor gauges). Gauges are wired into **Wheatstone bridges** to convert small resistance changes into a voltage and to reject common-mode effects such as temperature.

For a full bridge with excitation voltage $V_{ex}$ and four active gauges:

$$\frac{V_{out}}{V_{ex}} = GF \cdot \varepsilon$$

(for an ideal arrangement in which all four gauges contribute equally in sign-consistent positions). Sensitivity is often quoted in mV/V at rated load.

- **Metallic foil**: stable, low noise, moderate sensitivity, widely used in high-accuracy sensors.
- **Semiconductor (silicon)**: much higher gauge factor and thus higher resolution or stiffer structures for the same signal, but stronger temperature sensitivity and nonlinearity that require compensation.

#### 2. Capacitive Sensing

Deflection changes the gap $g$ between plates, altering capacitance:

$$C = \frac{\varepsilon_0 \varepsilon_r A_p}{g}$$

where $A_p$ is the plate overlap area. Capacitive designs offer high sensitivity and low drift, and they can be made compact. They require careful shielding and electronics to control parasitic capacitance and noise.

#### 3. Optical (Photo-Interrupter or Reflective) Sensing

Deflection modulates light intensity, position on a detector, or interference. Advantages include electrical immunity and low crosstalk to electromagnetic noise. Performance depends on the optical alignment stability and light source aging [Inference: behavior varies by design].

#### 4. Piezoelectric

Quartz or piezoceramic elements generate charge proportional to applied load. They are very stiff and suited to dynamic and impact measurements, but they are generally **not suitable for true static measurements** because the charge leaks away over time.

#### 5. Motor-Current and Joint-Torque Estimation (Related, Not a Dedicated Sensor)

Joint-level torque sensing or motor-current-based estimation can approximate the wrench at the tool through the Jacobian, but with lower accuracy, and the result mixes friction and dynamics. It is a complement to, not equivalent to, a dedicated tool-mounted six-axis sensor.

### Comparison of Transduction Approaches

| Attribute | Foil Strain Gauge | Semiconductor Strain Gauge | Capacitive | Optical | Piezoelectric |
| --- | --- | --- | --- | --- | --- |
| Static measurement | Yes | Yes | Yes | Yes | No (drifts) |
| Sensitivity | Moderate | High | High | High | High (dynamic) |
| Temperature sensitivity | Low to moderate | High | Moderate | Design-dependent | Moderate |
| Structural stiffness | Moderate | Can be very stiff | Lower to moderate | Lower to moderate | Very stiff |
| Noise immunity | Good with shielding | Good with shielding | Needs shielding | Excellent for EMI | Needs charge amplifier |
| Typical use | General-purpose robotics | High-resolution, stiff sensors | Compact, low-drift | Harsh EMI environments | Impact and dynamic events |

### The Calibration Matrix

#### Linear Model

For small deformations, the sensor is treated as linear. If the sensor has $n \ge 6$ raw channels (for example, strain gauge bridge outputs) collected in vector $\mathbf{s}$, the wrench is:

$$\mathbf{w} = \mathbf{C}\,(\mathbf{s} - \mathbf{s}_0)$$

where $\mathbf{C}$ is the $6 \times n$ **calibration matrix** and $\mathbf{s}_0$ is the zero-load (bias) reading. For a sensor with exactly six channels, $\mathbf{C}$ is a square matrix. With more than six channels, $\mathbf{C}$ is typically obtained by least squares:

$$\mathbf{C} = \mathbf{W}\,\mathbf{S}^T\left(\mathbf{S}\,\mathbf{S}^T\right)^{-1}$$

where $\mathbf{W}$ contains a set of known applied wrenches (columns) and $\mathbf{S}$ contains the corresponding raw channel readings (columns), each after bias removal.

#### Cross-Talk (Coupling)

In an ideal sensor, $\mathbf{C}$ would be diagonal, so each channel responds to exactly one axis. Real sensors show **cross-talk**: a pure force in $x$ creates apparent outputs in other axes. The off-diagonal terms of the calibration matrix correct for this. Cross-talk is commonly specified as a percentage of full scale and is one of the key accuracy specifications.

#### Condition Number and Isotropy

The **condition number** of the calibration matrix indicates how uniformly the sensor responds to loads of different directions and how much measurement noise is amplified:

$$\kappa(\mathbf{C}) = \frac{\sigma_{max}(\mathbf{C})}{\sigma_{min}(\mathbf{C})}$$

where $\sigma_{max}$ and $\sigma_{min}$ are the largest and smallest singular values. A value close to 1 indicates near-isotropic behavior. Because force and moment have different units, practical analysis often normalizes moment components by a characteristic length before computing this metric.

**Example: Stewart-Platform-Type Six-Strut Sensor**

In a six-strut design, each strut measures only its axial force $f_i$. The wrench is a linear combination:

$$\mathbf{w} = \mathbf{J}^T \mathbf{f}$$

where $\mathbf{f} = [f_1, \dots, f_6]^T$ and $\mathbf{J}^T$ is the $6\times6$ matrix whose columns contain each strut's unit direction vector $\hat{\mathbf{u}}_i$ and the moment arm term $\mathbf{r}_i \times \hat{\mathbf{u}}_i$:

$$\mathbf{J}^T = \begin{bmatrix} \hat{\mathbf{u}}_1 & \cdots & \hat{\mathbf{u}}_6 \\ \mathbf{r}_1 \times \hat{\mathbf{u}}_1 & \cdots & \mathbf{r}_6 \times \hat{\mathbf{u}}_6 \end{bmatrix}$$

**Output:** Measured strut forces $\mathbf{f}$ map directly to the wrench through this geometry matrix. Strut arrangements that make $\mathbf{J}^T$ well-conditioned give balanced sensitivity across force and moment axes.

### Sensor Frame and Frame Transformations

#### Transferring a Wrench Between Points

A wrench measured at the sensor origin $S$ can be expressed at another point $P$ (for example, the tool center point) displaced by a vector $\mathbf{r}$ from $S$ to $P$. The force is unchanged, and the moment changes by the lever-arm term:

$$\mathbf{F}_P = \mathbf{F}_S, \qquad \mathbf{M}_P = \mathbf{M}_S - \mathbf{r} \times \mathbf{F}_S$$

In matrix form, using the wrench transformation:

$$\begin{bmatrix}\mathbf{F}_P \\ \mathbf{M}_P\end{bmatrix} = \begin{bmatrix}\mathbf{I} & \mathbf{0} \\ -[\mathbf{r}]_\times & \mathbf{I}\end{bmatrix}\begin{bmatrix}\mathbf{F}_S \\ \mathbf{M}_S\end{bmatrix}$$

where $[\mathbf{r}]_\times$ is the skew-symmetric matrix of $\mathbf{r}$. This is why **the accuracy of the tool center point (TCP) offset directly affects the reported contact moment**.

#### Rotation to Another Frame

To express the wrench in the base frame using the rotation matrix $\mathbf{R}$ from sensor to base:

$$\begin{bmatrix}\mathbf{F}_B \\ \mathbf{M}_B\end{bmatrix} = \begin{bmatrix}\mathbf{R} & \mathbf{0} \\ \mathbf{0} & \mathbf{R}\end{bmatrix}\begin{bmatrix}\mathbf{F}_S \\ \mathbf{M}_S\end{bmatrix}$$

The rotation $\mathbf{R}$ comes from the robot's forward kinematics (and the fixed mounting orientation of the sensor), so orientation errors in the robot model or sensor mounting convert to wrench errors.

**Example: Contact Moment Shift**

A lateral force of $F_x = 10$ N is measured at the sensor. The tool tip (TCP) lies 0.15 m along the sensor $z$ axis from the sensor origin: $\mathbf{r} = [0, 0, 0.15]^T$ m.

- $\mathbf{r} \times \mathbf{F}_S = [0,0,0.15] \times [10,0,0] = [0,\ 1.5,\ 0]$ N·m
- With $\mathbf{M}_S = [0, 1.5, 0]$ N·m (as would arise from a pure tip force), $\mathbf{M}_P = \mathbf{M}_S - \mathbf{r}\times\mathbf{F}_S = [0, 0, 0]$ N·m

**Output:** At the tool tip the contact wrench is a pure 10 N force with zero moment, consistent with a point contact at the tip. A wrong TCP offset would leave a spurious residual moment.

### Load Compensation

The raw sensor reading includes loads that are not contact loads. Compensation isolates the external contact wrench.

#### Gravity Compensation

A tool of mass $m$ with center of mass at $\mathbf{c}$ (in the sensor frame) contributes, in the sensor frame:

$$\mathbf{F}_g = m\,\mathbf{R}_{S}^{T}\,\mathbf{g}, \qquad \mathbf{M}_g = \mathbf{c} \times \mathbf{F}_g$$

where $\mathbf{g}$ is the gravity vector in the base frame and $\mathbf{R}_S$ is the sensor-to-base rotation. Because the gravity vector's direction in the sensor frame changes with robot posture, gravity compensation must be recomputed as the robot moves.

#### Inertial Compensation

During acceleration, the tool's inertia produces additional apparent loads:

$$\mathbf{F}_{i} = -m\,\mathbf{a}_{c}, \qquad \mathbf{M}_{i} = -\mathbf{I}_c\,\boldsymbol{\alpha} - \boldsymbol{\omega}\times(\mathbf{I}_c\,\boldsymbol{\omega}) - \mathbf{c}\times m\,\mathbf{a}$$

where $\mathbf{a}_c$ is the linear acceleration of the tool's center of mass, $\mathbf{I}_c$ is its inertia tensor, $\boldsymbol{\omega}$ is angular velocity, and $\boldsymbol{\alpha}$ is angular acceleration. In slow, force-controlled contact tasks these terms are small, but they matter for fast motions and collision detection.

#### Complete Contact Wrench Estimate

$$\mathbf{w}_{contact} = \mathbf{w}_{raw} - \mathbf{w}_{bias} - \mathbf{w}_{gravity} - \mathbf{w}_{inertial}$$

#### Tool Parameter Identification

The parameters $m$, $\mathbf{c}$, and $\mathbf{w}_{bias}$ can be identified by placing the robot in several static orientations without contact and fitting the model by least squares. The measurement is linear in these unknowns:

$$\mathbf{F}_{raw} = \mathbf{F}_0 + m\,\mathbf{R}_S^T\mathbf{g}, \qquad \mathbf{M}_{raw} = \mathbf{M}_0 + \mathbf{c}\times\left(m\,\mathbf{R}_S^T\mathbf{g}\right)$$

Using poses that span different tool orientations ensures the mass and center-of-mass estimates are well-conditioned.

**Example: Simple Tool Weight Check**

A tool weighing 2 kg is mounted with its sensor $z$ axis pointing straight down. With gravity along $-z$ of the base frame and sensor aligned to base:

$$F_z = -m g = -2 \times 9.81 = -19.6\ \text{N}$$

**Output:** The sensor reads about −19.6 N in $z$ before any contact. Rotating the tool so the sensor $z$ axis points horizontally moves this reading into $F_x$ or $F_y$, demonstrating why compensation depends on orientation. Bias removal ("zeroing") in one pose is therefore insufficient for tasks that rotate the tool.

### Key Performance Specifications

| Specification | Meaning | Design Consideration |
| --- | --- | --- |
| Measurement range (rated capacity) | Maximum load per axis in normal operation | Select above peak process loads, with margin |
| Resolution | Smallest distinguishable load change, limited by noise | Determines fine force control ability |
| Noise floor | RMS noise, often per axis | Affects low-force tasks such as sanding or delicate assembly |
| Accuracy / nonlinearity | Deviation from ideal, as percent of full scale | Includes nonlinearity, hysteresis, and cross-talk |
| Hysteresis | Difference between loading and unloading readings | Matters in cyclic contact |
| Cross-talk | Response of one axis to load in another | Corrected by the calibration matrix, residual remains |
| Overload capacity | Maximum load without permanent damage, often expressed as a multiple of rated range | Crash protection consideration |
| Stiffness | Load per deflection, per axis | Affects positioning accuracy and structural dynamics |
| Natural frequency | Lowest structural resonance of sensor plus tool | Limits usable bandwidth |
| Sample rate / bandwidth | Output data rate and analog bandwidth | Must exceed control loop needs |
| Temperature coefficient | Drift of zero and sensitivity with temperature | Requires warm-up or compensation |
| Creep | Output drift under constant load | Matters in long-hold measurements |
| Interface | Analog, EtherCAT, Ethernet, CAN, RS-485, USB | Determines latency and integration effort |
| Protection rating | Ingress protection class | Environment and cleaning requirements |
| Mass and height | Stack contribution | Adds payload and moment arm |

#### Range Versus Resolution

Sensors typically have a **dynamic range** relationship: resolution is limited to a fraction of full scale determined by noise and ADC resolution.

$$\text{Dynamic range} \approx \frac{F_{max}}{F_{noise,rms}}$$

Selecting a very high-range sensor for a low-force process reduces effective resolution, while selecting too low a range risks saturation or overload during unexpected contact. The **overload rating** is the parameter that protects against the second case.

**Example: Range Selection**

A polishing task has a nominal normal force of 20 N with peaks up to 60 N, and requires regulation within ±0.5 N. The tool weighs 3 kg (about 29 N along the sensor axis in some orientations). Peak collision loads could reach several hundred newtons.

- Required measurement range: at least peak process load plus gravity component, so roughly 90 N with margin, suggesting a 100 to 200 N class sensor
- Required resolution: well below 0.5 N (for example, noise floor of 0.05 to 0.1 N or lower)
- Overload capacity must exceed credible crash loads, or an upstream collision device must limit transmitted load

**Output:** Select a sensor with a rated force range near 100 to 200 N, noise below about 0.1 N, and overload capacity matched to the crash-protection strategy. Verify against the manufacturer's datasheet.

### Error Sources and Compensation

| Error Source | Effect | Mitigation |
| --- | --- | --- |
| Zero offset / bias | Constant error in all axes | Zero (tare) without contact, re-zero periodically |
| Temperature drift | Zero and sensitivity change with temperature | Warm-up period, on-board temperature compensation, avoid thermal gradients |
| Thermal gradients | Uneven expansion creates false load | Shield from heat sources, allow thermal equilibrium |
| Gravity and orientation | Posture-dependent apparent load | Gravity compensation using identified tool parameters |
| Inertial loads | False loads during acceleration | Inertial compensation, or use slow motion for measurement |
| Cable and hose forces | Dress-pack tension acts on the tool side | Route cables with slack, mount strain relief on the tool side of the sensor when possible |
| Cross-talk | Off-axis contamination | Full calibration matrix, periodic recalibration |
| Hysteresis and creep | Reading depends on load history | Choose low-hysteresis designs, allow settling before critical measurement |
| Mounting stress | Flange flatness or bolt torque induces strain | Follow specified torque and flatness, use provided locating features |
| Electromagnetic interference | Noise on analog signals | Shielding, differential signaling, digital output near the sensor |
| Vibration | Noise and aliasing | Filtering, mechanical isolation, adequate sampling |
| TCP error | Wrong contact moment | Calibrate TCP, verify with known-load test |
| Sensor aging | Gradual sensitivity change | Periodic verification against reference weights |

### Signal Processing

- **Sampling**: sample at least at twice the highest frequency of interest (Nyquist criterion) and apply an analog anti-aliasing filter before the ADC where the hardware allows.
- **Low-pass filtering**: reduces noise but adds phase lag, which matters in force control loops. A simple first-order discrete filter is:

$$y_k = \alpha\,x_k + (1-\alpha)\,y_{k-1}, \qquad \alpha = \frac{\Delta t}{\tau + \Delta t}$$

where $\tau = 1/(2\pi f_c)$ is the time constant for cutoff frequency $f_c$.

- **Notch filtering**: removes narrowband disturbances such as spindle rotation or structural resonance.
- **Averaging for tare**: average many samples during zeroing to reduce noise in the bias estimate.
- **Contact detection**: threshold on the filtered force magnitude $\lVert\mathbf{F}\rVert$ with hysteresis to avoid chatter.

The trade-off is fundamental: stronger filtering improves resolution but reduces bandwidth and adds delay, which can destabilize contact control loops [Inference: stability impact depends on the control law and contact stiffness].

### Structural Dynamics of the Sensor and Tool

The sensor's elasticity and the tool's mass form a mass-spring system with natural frequency:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k_s}{m_{tool}}}$$

where $k_s$ is the sensor stiffness along the axis of interest. To avoid exciting this mode, the control bandwidth and filter design should remain well below $f_n$. Heavier tools lower $f_n$ and reduce usable bandwidth. Stiffer sensors raise $f_n$ but typically reduce sensitivity for a given transducer.

**Example**

A sensor with axial stiffness $k_s = 5 \times 10^7$ N/m carries a 2 kg tool:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{5\times10^7}{2}} \approx 796\ \text{Hz}$$

**Output:** The structural resonance sits near 800 Hz, which is comfortably above typical robot force control bandwidths. Actual values from the datasheet should replace this estimate.

### Mounting and Integration

```mermaid
flowchart TD
    A[Robot Flange] --> B[Adapter Plate if needed]
    B --> C[Six-Axis F/T Sensor]
    C --> D[Tool Changer Master or Adapter]
    D --> E[Tool Side / End-Effector]
    C -. "signal cable" .-> F[Interface Box or Controller]
    E -. "process cables and hoses: strain relief on tool side" .-> G[Dress Pack]
```

Practical guidance:

- **Mounting location**: between the flange and the tool places the sensor closest to the contact, so it measures the tool wrench directly. The sensor then carries the full tool weight and must be rated accordingly.
- **Relative to a tool changer**: mounting the sensor on the robot side of the changer keeps a single sensor for all tools, but then tool weight and center of gravity change with each tool, and each tool needs its own load parameters.
- **Relative to a collision device**: a crash protection device between the sensor and tool limits transmitted load, but adds compliance and lowers the stiffness seen by the sensor.
- **Cables**: route with adequate slack and secure them so that cable tension does not act as a load on the sensor.
- **Mounting torque and flatness**: follow the manufacturer's bolt pattern, torque, and surface flatness specifications, and use locating pins where provided.
- **Update robot data**: include the sensor's mass and thickness in the payload and TCP definitions.
- **Coordinate convention**: confirm the sensor's axis directions and origin location from the datasheet and verify with a known applied load, as sign and axis conventions differ between manufacturers.

### Calibration and Verification

#### Factory Calibration

Manufacturers apply a set of known wrenches across the range and directions, record the channel outputs, and compute the calibration matrix (and often temperature compensation terms). The matrix is stored in the sensor or its interface electronics.

#### In-Field Verification Procedure

1. **Zero check**: with the tool unloaded and the robot stationary, confirm readings are near the expected gravity contribution after compensation.
2. **Known-weight test**: apply a calibrated mass at a known location, for example hanging a weight on a tool-mounted hook, and confirm the force and computed moment match expectations.
3. **Axis and sign check**: apply small manual pushes along each axis and rotations about each axis, and confirm the reported sign and axis are consistent with the intended convention.
4. **Repeatability check**: load and unload several times to check hysteresis and return to zero.
5. **Orientation test**: rotate the tool through several orientations without contact and confirm the compensated output stays near zero.
6. **Dynamic check**: tap the tool and confirm the resonance and damping behavior match expectations.

**Example: Known-Weight Moment Check**

A 5 N calibrated weight hangs 0.10 m from the sensor $z$ axis, so it produces a moment:

$$M = F \cdot d = 5 \times 0.10 = 0.5\ \text{N·m}$$

**Output:** The sensor should report a 5 N force along the weight direction and a 0.5 N·m moment about the perpendicular axis. Deviations beyond the accuracy specification indicate a calibration, mounting, or frame convention problem.

### Applications and How Principles Map to Them

| Application | Key Sensor Requirement | Relevant Principle |
| --- | --- | --- |
| Force-controlled polishing, sanding | Low noise, good low-range resolution | Range versus resolution, filtering |
| Peg-in-hole and connector insertion | Fast response, low cross-talk | Bandwidth, calibration matrix |
| Hand guiding and lead-through teaching | Accurate gravity compensation, low drift | Load identification, bias handling |
| Deburring and grinding | Robust to vibration, adequate range | Filtering, structural dynamics |
| Collision and contact detection | High bandwidth, overload tolerance | Thresholding, overload rating |
| Weighing and part verification | Low creep and drift | Temperature compensation, hysteresis |
| Screwdriving and torque monitoring | Good $M_z$ accuracy | Cross-talk on the torsional axis |
| Quality monitoring (press-fit signatures) | Repeatable force-displacement traces | Sample rate, synchronization with position |

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Reading drifts after power-up | Thermal warm-up | Allow warm-up, re-zero after stabilization |
| Force changes when tool rotates without contact | Incorrect tool mass or center of gravity | Re-identify load parameters, check sensor orientation data |
| Large moment error at contact | Wrong TCP offset | Recalibrate TCP, verify transformation |
| Axis appears swapped or sign reversed | Frame convention mismatch | Check datasheet axes, correct mounting rotation |
| Noisy readings | EMI, vibration, grounding, low-range sensor | Improve shielding and grounding, filter, isolate vibration |
| Sudden offset shift | Overload or impact, loosened mounting | Inspect, re-zero, check bolts, recalibrate if needed |
| Non-repeatable readings | Cable tension, mounting stress, hysteresis | Add strain relief, check mounting torque and flatness |
| Saturation | Range too low, unexpected contact | Select higher range, add crash protection |
| Control loop oscillation | Filter lag, sensor resonance, high contact stiffness | Lower gain, adjust filter, verify structural frequency |
| Poor low-force performance | Range too high for task | Choose a lower-range sensor or improve noise handling |
| Slow drift under constant load | Creep | Wait for settling, use a low-creep design, compensate |
| Dropped or delayed samples | Communication interface load | Use a deterministic interface, check network configuration |

### Safety and Reliability Considerations

- A standard six-axis F/T sensor is generally an **equipment and process sensor**, and it is **not by default a safety-rated device**. Using it for a safety function (such as force limiting for human contact) requires a risk assessment and components and architectures that meet the required performance level, for example under ISO 13849-1, with collaborative-operation limits addressed per ISO 10218 and ISO/TS 15066 [verify current editions and applicability].
- Sensor readings can be wrong from faults (open bridge, communication loss). Force-controlled robot behavior should define safe reactions to invalid or stale data, such as stopping or reverting to position control [Inference: required response depends on the application risk assessment].
- Overload can permanently change the sensor calibration without visible damage, so severe collision events should trigger verification.
- Manufacturer specifications (range, accuracy, overload, temperature performance) vary by model, so validate on the actual installation.

### Conclusion

A six-axis force/torque sensor converts the six components of the tool wrench into electrical signals through a stiff elastic structure and a transduction method such as strain gauges, capacitive, optical, or piezoelectric elements. A calibration matrix removes cross-talk and maps raw channels to the wrench, while bias, temperature, gravity, and inertial compensation isolate the true contact load. Correct use also requires accurate frame handling, including the TCP offset and orientation, since the moment depends on the lever arm to the contact point. Selecting a sensor is a balance between range, resolution, stiffness, bandwidth, and overload capacity, and reliable performance depends on careful mounting, cable management, filtering, and periodic verification.

**Related Topics**

- Strain gauge bridge design and signal conditioning
- Sensor calibration procedures and calibration matrix identification
- Gravity and inertial load compensation for tool payloads
- Admittance and impedance control using force feedback
- Contact detection and collision detection with F/T sensing
- Joint-torque sensing versus tool-mounted F/T sensing
- Wrench transformation, screw theory, and frame conventions
- Filtering, bandwidth, and stability in force control loops
- Tool-mounted sensor integration with tool changers and crash protection devices