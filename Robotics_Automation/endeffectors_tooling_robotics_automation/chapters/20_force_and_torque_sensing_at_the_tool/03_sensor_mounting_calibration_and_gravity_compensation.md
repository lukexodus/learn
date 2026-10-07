## Sensor Mounting, Calibration, and Gravity Compensation


Sensor mounting, calibration, and gravity compensation are the three practices that turn a six-axis force/torque (F/T) sensor from a raw transducer into a trustworthy measurement of contact load at the tool. **Mounting** determines how loads enter the sensor and whether the mechanical interface introduces error. **Calibration** establishes the mathematical map from raw channel signals to a wrench and identifies the sensor's bias and the tool's load parameters. **Gravity compensation** removes the posture-dependent weight and inertial contributions of the tool so that the remaining signal represents only external contact. Errors in any one of the three degrade every downstream function, including force control, hand guiding, contact detection, and process monitoring.

### Purpose and Context

A six-axis F/T sensor reports a **wrench** $\mathbf{w} = [F_x\ F_y\ F_z\ M_x\ M_y\ M_z]^T$ in its own coordinate frame. The reading contains several contributions:

$$\mathbf{w}_{raw} = \mathbf{w}_{contact} + \mathbf{w}_{gravity} + \mathbf{w}_{inertial} + \mathbf{w}_{bias} + \mathbf{w}_{disturbance}$$

where $\mathbf{w}_{disturbance}$ collects cable tension, mounting stress, thermal effects, and drift. Only $\mathbf{w}_{contact}$ is usually of interest. The practices in this item exist to isolate it.

**Key Points**

- A perfect calibration cannot compensate for a poor mounting interface, because mounting stress and cable forces are load paths the calibration never saw.
- Bias removal ("zeroing") in a single posture is **not** gravity compensation. Weight projects differently onto the sensor axes as the tool orientation changes.
- Gravity compensation depends on three tool parameters (mass, center of mass, bias) plus an accurate knowledge of the sensor orientation relative to gravity.
- Contact moments depend on the lever arm to the contact point, so the tool center point (TCP) definition is part of the calibration chain.

### Overall Workflow

```mermaid
flowchart TD
    A[Select sensor and verify range, overload, interface] --> B[Mechanical mounting: flange, adapter, torque, cabling]
    B --> C[Define sensor frame and verify axis and sign convention]
    C --> D[Update robot payload and TCP data]
    D --> E[Warm-up and thermal stabilization]
    E --> F[Load parameter identification: mass, center of mass, bias]
    F --> G[Gravity and inertial compensation active]
    G --> H[Verification: known weight, orientation sweep, contact test]
    H --> I{Within specification?}
    I -- "No" --> J[Diagnose: mounting, frame, parameters, drift]
    J --> B
    I -- "Yes" --> K[Release to production]
    K --> L[Periodic re-verification and re-zero]
    L --> H
```

### Mechanical Mounting

#### Mounting Position in the Tool Stack

The sensor is normally placed between the robot flange (or tool changer master plate) and the tool. Typical stack:

```mermaid
flowchart LR
    A[Robot Flange] --> B[Adapter Plate if needed]
    B --> C[Six-Axis F/T Sensor]
    C --> D[Adapter Plate if needed]
    D --> E[Tool Changer or Tool]
    E --> F[Contact Point / TCP]
    C -. "signal cable, strain relief" .-> G[Interface Electronics]
```

Design consequences of the position:

| Placement | Advantage | Consideration |
| --- | --- | --- |
| Between flange and tool changer master | One sensor serves every tool | Tool weight and center of mass change per tool, so each tool needs its own load parameters |
| Between tool changer tool plate and tool | Sensor travels with the tool, load parameters are fixed per tool | One sensor per tool, more cost |
| Inside the tool (near contact) | Shortest load path, best sensitivity to contact | Custom integration, exposed to process environment |
| Wrist-mounted below a crash device | Sensor is protected from crash overload | Compliance of the crash device lowers the effective stiffness and bandwidth |

Anything mounted **on the robot side** of the sensor (for example a changer master plate) is not measured. Anything **on the tool side**, including cables and hoses attached to the tool, contributes to the reading.

#### Interface Requirements

Follow the manufacturer's documented values for each item below and treat the following as categories to check rather than universal numbers [verify against manufacturer documentation]:

- **Bolt pattern and flange standard**: many robot flanges follow ISO 9409-1, and adapter plates convert to the sensor's pattern.
- **Locating features**: use the provided dowel pins or spigots to fix rotational orientation, which keeps the sensor axes aligned to a known direction relative to the robot flange.
- **Fastener grade, length, and torque**: fasteners must not bottom out in the sensor body, and torque should be applied evenly in a star pattern to the specified value. Uneven torque preloads the flexure and creates an offset that changes over time.
- **Mating surface flatness and cleanliness**: a warped or dirty adapter plate transmits bending strain into the sensor. Use adapters machined to the flatness specified by the manufacturer.
- **Adapter stiffness**: a thin or compliant adapter reduces the overall stiffness of the stack and lowers the natural frequency.
- **Thermal isolation**: hot process tools (welding torches, heated spindles) create thermal gradients across the sensor. Use an insulating spacer or a heat shield where needed.

#### Stiffness and Natural Frequency of the Stack

The sensor, adapters, and tool form a mass-spring system with a natural frequency:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k_{stack}}{m_{tool}}}$$

where $k_{stack}$ is the combined stiffness of the sensor and interfaces along the axis of interest (series combination) and $m_{tool}$ is the tool mass. Series stiffness is:

$$\frac{1}{k_{stack}} = \frac{1}{k_{sensor}} + \frac{1}{k_{adapter}} + \frac{1}{k_{joints}}$$

The softest element dominates. Force-control bandwidth and filter cutoffs should remain well below $f_n$ [Inference: separation by a factor of 3 or more is a common rule of thumb, not a standard requirement].

**Example: Stack Natural Frequency**

A sensor with axial stiffness $k_{sensor} = 5\times10^{7}$ N/m, an adapter of $2\times10^{8}$ N/m, and joint stiffness of $1\times10^{8}$ N/m carries a 3 kg tool.

$$\frac{1}{k_{stack}} = \frac{1}{5\times10^{7}} + \frac{1}{2\times10^{8}} + \frac{1}{1\times10^{8}} = 2.0\times10^{-8} + 0.5\times10^{-8} + 1.0\times10^{-8} = 3.5\times10^{-8}$$



$$k_{stack} \approx 2.86\times10^{7}\ \text{N/m}, \qquad f_n = \frac{1}{2\pi}\sqrt{\frac{2.86\times10^{7}}{3}} \approx 491\ \text{Hz}$$

**Output:** The stack resonance is near 490 Hz, lower than the sensor alone would suggest (about 650 Hz) because the adapter and joints are in series. Real values should be taken from datasheets and measured on the assembled unit.

#### Load Rating and Overload

- The sensor carries the **full tool weight plus process loads plus inertial loads**. Check that the static tool weight consumes only a modest fraction of the rated range, since it reduces the usable range for contact:

$$F_{usable} \approx F_{rated} - m\,g - m\,a_{peak}$$

- Check the **moment** from tool weight when the center of mass is offset from the sensor axis: $M = m\,g\,d_c$.
- Verify that the **overload rating** exceeds credible crash loads, or place a collision/overload device on the tool side to limit transmitted load. After any severe overload, re-verify zero and sensitivity, since calibration can shift without visible damage.

#### Cable and Hose Management

Cables and hoses attached to the tool side create forces on the sensor that vary with robot pose.

- Route cables with a **service loop** and slack so that tension is small and pose-independent.
- Anchor cables to the **tool side** at a fixed point, so that cable forces are internal to the tool, or anchor to the robot side so that the cable does not load the sensor. Do not let a cable bridge across the sensor in a way that lets it carry load in parallel.
- Use a **strain relief** at the sensor connector.
- Where pneumatic or process hoses cannot be avoided, keep them soft, and identify their effect through a pose-sweep test (see verification).

#### Axis Convention and Frame Definition

- Confirm the sensor **origin location** and **axis directions** from the datasheet, since sign and axis conventions differ between manufacturers.
- Record the **fixed rotation** from the robot flange frame to the sensor frame, determined by the mounting orientation and dowel pin position.
- Verify by applying small pushes along each axis and moments about each axis, and confirm that reported signs match the intended convention.
- Update the robot's **payload and TCP** to include the sensor's mass and thickness, since the sensor lengthens the tool.

### Calibration

Calibration has three layers: the sensor's intrinsic calibration (matrix and temperature terms), the installation calibration (frame and bias), and the tool load calibration (mass, center of mass). They are distinct and are performed at different times.

#### Layer 1: Intrinsic Sensor Calibration

The intrinsic calibration relates raw channel readings $\mathbf{s}$ to the wrench through a calibration matrix $\mathbf{C}$:

$$\mathbf{w} = \mathbf{C}\,(\mathbf{s} - \mathbf{s}_0)$$

Commercial sensors are calibrated by the manufacturer using known applied wrenches, and the matrix is stored in the sensor or its interface electronics. If a matrix must be identified (for example, for a custom-built sensor), apply a set of $N$ known wrenches and record the channel readings. Stacking the wrenches as columns of $\mathbf{W}$ (size $6\times N$) and the bias-removed readings as columns of $\mathbf{S}$ (size $n\times N$), the least-squares solution is:

$$\mathbf{C} = \mathbf{W}\,\mathbf{S}^T\left(\mathbf{S}\,\mathbf{S}^T\right)^{-1}$$

Practical requirements for a good identification:

- Apply loads spanning **all six axes and combined loads**, not only single-axis loads, so cross-talk terms are observable.
- Use **enough load levels** to check linearity, and both loading and unloading to see hysteresis.
- Use **traceable reference masses** and a **precisely known lever arm** for moment loads.
- Control **temperature** and record it, since $\mathbf{C}$ can vary with temperature.
- Check the fit residuals and the **condition number** of $\mathbf{C}$:

$$\kappa(\mathbf{C}) = \frac{\sigma_{max}(\mathbf{C})}{\sigma_{min}(\mathbf{C})}$$

A high condition number indicates that some load directions are poorly observed and that noise is amplified in those directions. Because forces and moments have different units, practical evaluation normalizes the moment rows by a characteristic length first.

**Example: Single-Axis Sensitivity Check**

Apply a calibrated 20 N weight along $+z$ and record the reported wrench (after bias removal):

| Axis | Applied | Reported |
| --- | --- | --- |
| $F_z$ | 20.0 N | 19.8 N |
| $F_x$ | 0 | 0.15 N |
| $F_y$ | 0 | -0.10 N |

- Sensitivity error on $F_z$: $(19.8 - 20.0)/20.0 = -1.0\%$
- Cross-talk into $F_x$: $0.15/20 = 0.75\%$

**Output:** Compare these values with the datasheet accuracy and cross-talk specification. Deviations beyond the specification point to a mounting problem, a frame convention error, or drift, and should prompt recalibration or manufacturer service.

#### Layer 2: Installation Calibration (Bias and Frame)

**Bias (zero offset).** The unloaded sensor output is not exactly zero even after intrinsic calibration, because of mounting preload, tool weight, and drift. Bias is estimated by averaging many samples in a static condition:

$$\hat{\mathbf{w}}_0 = \frac{1}{N}\sum_{k=1}^{N}\mathbf{w}_{raw,k}$$

Averaging reduces the noise in the estimate by roughly $1/\sqrt{N}$. Important cautions:

- A bias measured in one posture **includes the tool's gravity contribution in that posture**. It is only a valid gravity-free zero if the tool is removed or if gravity is modeled separately.
- Bias drifts with **temperature** and **time**, so re-zero after warm-up and at defined intervals.
- Never zero while the tool is in contact or moving.

**Frame calibration.** Determine the rotation $\mathbf{R}_{fs}$ from the robot flange frame to the sensor frame, and the position of the sensor origin relative to the flange. Methods:

1. **Mechanical**: use the datasheet and dowel-pin geometry (adequate when the mounting is locked by pins).
2. **Load-based**: apply a known force in a known robot direction (for example, a hanging weight with the robot in a known orientation) and solve for the rotation that aligns the measured force vector with the expected one.
3. **Gravity-based**: use the gravity identification data (below), since the measured weight vector in several postures constrains the sensor orientation.

#### Layer 3: Tool Load Identification

Identify the tool's mass $m$, center of mass $\mathbf{c}$ (in the sensor frame), and the bias, from contact-free measurements in several orientations. This is the core of gravity compensation and is covered in the next section.

#### TCP Calibration and Wrench Transfer

Contact moments depend on where contact occurs. A wrench measured at the sensor origin $S$ is expressed at a contact point $P$ displaced by $\mathbf{r}$ from $S$:

$$\mathbf{F}_P = \mathbf{F}_S, \qquad \mathbf{M}_P = \mathbf{M}_S - \mathbf{r}\times\mathbf{F}_S$$

so any error in $\mathbf{r}$ (the TCP offset) creates a spurious moment $\delta\mathbf{M} = -\delta\mathbf{r}\times\mathbf{F}_S$. Calibrate the TCP with the robot's standard TCP procedure, then check with a known applied force at the tip (see verification).

### Gravity Compensation

#### Physical Model

In the sensor frame, gravity acts on the tool as a force at its center of mass. Let $\mathbf{g}_B$ be the gravity vector in the robot base frame and $\mathbf{R}_{BS}$ the rotation from the sensor frame to the base frame. Then the gravity vector in the sensor frame is $\mathbf{g}_S = \mathbf{R}_{BS}^T\,\mathbf{g}_B$, and the gravity wrench in the sensor frame is:

$$\mathbf{F}_g = m\,\mathbf{g}_S, \qquad \mathbf{M}_g = \mathbf{c}\times\mathbf{F}_g$$

Because $\mathbf{R}_{BS}$ changes with robot posture (from forward kinematics), $\mathbf{g}_S$ changes, and the compensation must be recomputed continuously as the robot moves.

#### Inertial (Dynamic) Compensation

When the tool accelerates, its inertia adds apparent loads. For the tool's center of mass acceleration $\mathbf{a}_c$, angular velocity $\boldsymbol{\omega}$, angular acceleration $\boldsymbol{\alpha}$, and inertia tensor $\mathbf{I}_c$ about the center of mass:

$$\mathbf{F}_i = -m\,\mathbf{a}_c$$



$$\mathbf{M}_i = -\mathbf{I}_c\,\boldsymbol{\alpha} - \boldsymbol{\omega}\times\left(\mathbf{I}_c\,\boldsymbol{\omega}\right) - \mathbf{c}\times m\,\mathbf{a}_c$$

(with $\mathbf{a}_c$ measured relative to the sensor origin and expressed in the sensor frame, and sign conventions depending on how the frame acceleration is defined). Inertial terms matter for fast motion and collision detection, and they are small in slow force-controlled contact. Accelerations come from the robot's kinematic model or from an IMU mounted on the tool [Inference: accuracy depends on the availability and quality of acceleration data].

#### Complete Compensation

$$\mathbf{w}_{contact} = \mathbf{w}_{raw} - \hat{\mathbf{w}}_0 - \mathbf{w}_{gravity} - \mathbf{w}_{inertial}$$

#### Linear-in-Parameters Identification

With the sensor stationary and no contact, the inertial term vanishes, and the measurement is linear in the unknown parameters. Define $\mathbf{f}_g = m\,\mathbf{g}_S$ (which is the gravity force in the sensor frame). The model is:

$$\mathbf{F}_{raw} = \mathbf{F}_0 + m\,\mathbf{g}_S$$



$$\mathbf{M}_{raw} = \mathbf{M}_0 + \mathbf{c}\times\left(m\,\mathbf{g}_S\right) = \mathbf{M}_0 - \left[m\,\mathbf{g}_S\right]_\times\mathbf{c}$$

where $[\cdot]_\times$ denotes the skew-symmetric matrix. Unknowns are $m$, $\mathbf{c}$ (three components), $\mathbf{F}_0$ (three), and $\mathbf{M}_0$ (three), a total of 10 parameters. Stack measurements from $N$ postures into a linear system and solve by least squares:

$$\mathbf{A}\,\boldsymbol{\theta} = \mathbf{b}, \qquad \boldsymbol{\theta} = [\,m,\ m c_x,\ m c_y,\ m c_z,\ F_{0x},\ F_{0y},\ F_{0z},\ M_{0x},\ M_{0y},\ M_{0z}\,]^T$$



$$\hat{\boldsymbol{\theta}} = \left(\mathbf{A}^T\mathbf{A}\right)^{-1}\mathbf{A}^T\mathbf{b}$$

Rows of $\mathbf{A}$ are built from $\mathbf{g}_S$ at each posture:

- Force rows: $\left[\ \mathbf{g}_S,\ \ \mathbf{0}_{3\times3},\ \ \mathbf{I}_3,\ \ \mathbf{0}_{3\times3}\ \right]$
- Moment rows: $\left[\ \mathbf{0}_{3\times1},\ \ -[\mathbf{g}_S]_\times,\ \ \mathbf{0}_{3\times3},\ \ \mathbf{I}_3\ \right]$

The center of mass is recovered as $\mathbf{c} = (m c_x, m c_y, m c_z)/m$.

#### Choosing Postures

The identification is only well-conditioned if the gravity vector in the sensor frame takes **diverse directions**.

- Use at least 3 postures in which the sensor $z$ axis points in clearly different directions (for example, down, horizontal, and up), and preferably 6 or more spanning rotations about each axis.
- Rotations about a single axis (for example, only wrist joint 6 spinning about the sensor $z$ axis) leave the component of $\mathbf{c}$ along that axis unobservable, and leave the corresponding bias component confounded with gravity.
- Wait for the robot to settle and vibration to decay before sampling, and average many samples per posture.
- Check the **condition number** of $\mathbf{A}$, and examine the residuals $\lVert\mathbf{A}\hat{\boldsymbol{\theta}} - \mathbf{b}\rVert$ as a quality indicator.

```mermaid
flowchart TD
    A[Mount tool, set nominal TCP and payload] --> B[Select postures with diverse gravity directions]
    B --> C[Move to posture, stop, wait for settling]
    C --> D[Average N raw wrench samples]
    D --> E[Compute gravity vector in sensor frame from kinematics]
    E --> F{More postures?}
    F -- "Yes" --> C
    F -- "No" --> G[Solve least squares for mass, center of mass, bias]
    G --> H[Check residuals and condition number]
    H --> I{Acceptable?}
    I -- "No" --> B
    I -- "Yes" --> J[Store parameters with the tool ID]
    J --> K[Enable real-time compensation]
```

**Example: Identification With Three Postures (Force Only)**

Consider the force part only and assume $\mathbf{F}_0 = \mathbf{0}$ for illustration. A tool of unknown mass is placed with the sensor aligned to the base frame in three orientations. In the sensor frame the measured force is:

| Posture | Sensor $z$ axis direction | $\mathbf{g}_S$ (m/s²) | Measured $\mathbf{F}_{raw}$ (N) |
| --- | --- | --- | --- |
| 1 | Down | $[0,\ 0,\ -9.81]$ | $[0,\ 0,\ -19.62]$ |
| 2 | Horizontal ($+x_B$) | $[0,\ 0,\ -9.81]$ mapped to $-x_S$ | $[-19.62,\ 0,\ 0]$ |
| 3 | Up | $[0,\ 0,\ +9.81]$ | $[0,\ 0,\ +19.62]$ |

Each measurement satisfies $\lVert\mathbf{F}_{raw}\rVert = m\,g$, so:

$$m = \frac{19.62}{9.81} = 2.0\ \text{kg}$$

**Output:** The tool mass is 2.0 kg. The magnitude is the same in every posture, and the direction rotates with orientation, which demonstrates why a single-posture zero cannot compensate gravity. In practice the bias $\mathbf{F}_0$ is unknown too, and the least-squares system with diverse postures separates it from the gravity term (the bias stays fixed in the sensor frame while gravity rotates).

**Example: Center of Mass From Moments**

With the sensor $z$ axis horizontal and gravity along $-y_S$, the tool weight $mg = 19.62$ N acts at a center of mass offset $c_z = 0.06$ m along the sensor $z$ axis. The moment about the sensor $x$ axis is:

$$M_x = c_y F_z - c_z F_y = -c_z F_y = -(0.06)(-19.62) = +1.18\ \text{N·m}$$

**Output:** The sensor reports $M_x \approx 1.18$ N·m. Solving in reverse, $c_z = M_x / (-F_y) = 1.18/19.62 = 0.06$ m. The measured moment divided by the weight gives the lever arm of the center of mass.

#### Practical Considerations for Compensation

- **Sensor orientation accuracy**: the rotation $\mathbf{R}_{BS}$ comes from robot kinematics plus the mounting orientation. An error of $\delta\phi$ in tilt produces a residual force of about $m\,g\,\delta\phi$. For a 3 kg tool and 1° (0.0175 rad) error, this is $3\times9.81\times0.0175 \approx 0.51$ N, which can exceed the force resolution needed for delicate tasks.
- **Robot base tilt**: if the robot base is not level (floor-mounted with tilt, or mounted on a wall, ceiling, or mobile platform), the gravity vector in the base frame is not $[0,0,-g]$. Configure the mounting angles in the robot controller, or measure gravity direction with the identification procedure.
- **Mobile bases**: for mobile manipulators, the base attitude changes, so an IMU or the platform's orientation estimate should feed the gravity vector.
- **Payload changes**: whenever the tool picks up or releases a part, the effective mass and center of mass change. Either re-identify with the part, or treat the part as a known additional load and update $m$ and $\mathbf{c}$ by combining:

$$m_{tot} = m_{tool} + m_{part}, \qquad \mathbf{c}_{tot} = \frac{m_{tool}\mathbf{c}_{tool} + m_{part}\mathbf{c}_{part}}{m_{tot}}$$

- **Tool reconfiguration**: adjustable fingers, extended axes, or loaded magazines alter the parameters. Store parameter sets per configuration.
- **Real-time implementation**: compute $\mathbf{g}_S$ from the current joint angles at the control rate. The compensation thus tracks posture changes without user action.
- **Hose and cable pose dependence**: pose-dependent cable forces appear as a residual that gravity compensation cannot remove and that grows with pose. Diagnose with the orientation sweep, then fix with cable routing.

### Verification and Validation

Perform the following after installation, after tool changes, after any severe overload, and on a maintenance schedule.

1. **Zero check**: with the tool unloaded and the robot stationary, the compensated output should be near zero within the noise floor.
2. **Orientation sweep**: move the tool through many orientations (a full sweep of tilt angles) without contact, and record the compensated output. Residual force should remain within the specification for the task. A residual that varies with orientation indicates incorrect mass, center of mass, sensor orientation, or cable forces.
3. **Known-weight test**: hang a calibrated mass at a known distance from a tool-mounted hook, and compare the reported force and moment against $F = mg$ and $M = mgd$.
4. **Axis and sign check**: push along each axis and twist about each axis, and confirm the reported directions.
5. **Tip force test**: apply a known force at the TCP (for example, pressing against a calibrated scale or hanging a weight from the tip), and confirm the reported contact moment is near zero at the TCP, which confirms the TCP offset.
6. **Repeatability**: return to the same posture several times and confirm consistent compensated output.
7. **Dynamic check**: move at working accelerations without contact and confirm that residuals are within tolerance, otherwise enable inertial compensation or reduce acceleration.
8. **Thermal check**: monitor the zero over the warm-up period and during operation.

**Example: Orientation Sweep Acceptance**

Task requirement: regulate contact force within ±0.5 N. Acceptance criterion: compensated no-contact residual below 0.15 N (assumed, about 30% of the tolerance) across the tool orientations used in the process.

| Orientation | Residual $\lVert\mathbf{F}\rVert$ (N) | Pass |
| --- | --- | --- |
| Sensor $z$ down | 0.04 | Yes |
| Sensor $z$ horizontal | 0.09 | Yes |
| Sensor $z$ up | 0.07 | Yes |
| Tilted 45° | 0.21 | No |

**Output:** The 45° posture fails. A residual that is small at cardinal postures but large at intermediate angles often indicates a sensor orientation error or a mislocated center of mass. Re-identify with more diverse postures, check the mounting rotation, and re-test.

### Drift Management and Re-Zeroing

| Effect | Consequence | Practice |
| --- | --- | --- |
| Thermal warm-up of the sensor and electronics | Zero and sensitivity drift over the first period after power-up | Allow warm-up, then zero |
| Ambient temperature change | Slow zero and sensitivity drift | Re-zero at intervals, use on-board temperature compensation |
| Process heat | Thermal gradient across the sensor | Add insulation, shield, wait for equilibrium |
| Creep under sustained load | Slow output change with constant load | Let the reading settle before critical measurements |
| Long-term aging | Gradual sensitivity change | Periodic verification with reference weights |

Re-zero strategy: use a **defined free-air pose** in the cycle (for example, a safe pose with no contact) where a short averaging window updates the bias, in combination with gravity compensation. Automatic re-zeroing must reject samples during motion, vibration, or possible contact, otherwise real contact load is absorbed into the bias [Inference: safe rejection criteria depend on the application].

### Error Budget

The residual contact-force error after compensation can be estimated by combining independent sources in root-sum-square form:

$$\delta F_{total} = \sqrt{\delta F_{noise}^2 + \delta F_{bias}^2 + \delta F_{mass}^2 + \delta F_{orient}^2 + \delta F_{cable}^2 + \delta F_{temp}^2}$$

with typical contributions:

| Source | Approximate contribution |
| --- | --- |
| Noise | Sensor RMS noise after filtering |
| Bias | Zero drift since last zero |
| Mass error | $\delta m\,g$ |
| Orientation error | $m\,g\,\delta\phi$ |
| Cable force | Pose-dependent, measured by sweep |
| Temperature | Zero drift coefficient times temperature change |

**Example**

A 3 kg tool with mass error 0.02 kg, orientation error 0.3° (0.0052 rad), noise 0.03 N, bias drift 0.05 N, cable 0.05 N, and temperature 0.03 N:

- $\delta F_{mass} = 0.02 \times 9.81 = 0.196$ N
- $\delta F_{orient} = 3 \times 9.81 \times 0.0052 = 0.153$ N

$$\delta F_{total} = \sqrt{0.03^2 + 0.05^2 + 0.196^2 + 0.153^2 + 0.05^2 + 0.03^2} = \sqrt{0.0009 + 0.0025 + 0.0384 + 0.0234 + 0.0025 + 0.0009} \approx 0.26\ \text{N}$$

**Output:** About 0.26 N total, dominated by mass error and orientation error. Improving identification and mounting orientation yields more benefit than reducing sensor noise.

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Compensated force changes as the tool rotates without contact | Wrong mass or center of mass, poor posture diversity in identification, wrong sensor orientation | Re-identify with diverse postures, verify mounting rotation |
| Residual grows with distance traveled or posture | Cable or hose forces | Re-route with slack, anchor properly, measure with sweep |
| Constant offset appears after zeroing in one pose | Bias included gravity in that pose | Use full gravity compensation, not a single-pose zero |
| Large moment error at contact | TCP error | Recalibrate TCP, run the tip force test |
| Axis swapped or sign reversed | Frame convention or mounting rotation error | Check datasheet axes, dowel pin orientation, and configured rotation |
| Reading shifts after tool change | Load parameters not updated | Load the tool-specific parameter set, re-identify if needed |
| Reading shifts after picking up a part | Payload changed | Update mass and center of mass or re-identify |
| Offset after collision | Overload shifted calibration or loosened bolts | Inspect, re-torque, re-zero, re-verify, recalibrate if needed |
| Drift during the first minutes | Thermal warm-up | Wait for stabilization before zeroing |
| Noisy compensated signal | Vibration, EMI, or low filter cutoff | Improve shielding and grounding, isolate vibration, filter within control needs |
| Compensation error at high acceleration | Inertial terms not compensated | Enable inertial compensation, reduce acceleration, or use acceleration feedback |
| Identification gives unrealistic mass or center of mass | Poor conditioning, contact during measurement, unsettled robot | Add postures, ensure no contact, wait for settling, check residuals |
| Mounted on a tilted base, gravity error persists | Base tilt not configured | Configure mounting angles or identify the gravity direction |
| Non-repeatable readings | Uneven bolt torque, non-flat adapter, cable tension | Re-torque in a star pattern, check flatness, add strain relief |

### Safety and Reliability Considerations

- Standard F/T sensors are generally equipment and process sensors and are **not safety-rated by default**. Where a force measurement contributes to a safety function (such as force limiting for human contact), the required performance level and architecture must be established by risk assessment, for example under ISO 13849-1, with robot and collaborative requirements per ISO 10218 and ISO/TS 15066 [verify current editions and applicability].
- Compensation errors directly bias the force the robot believes it applies. In force-limited applications, an uncompensated gravity or bias error can cause the robot to apply more force than intended, so validate the compensation across the full range of orientations used.
- Define safe reactions to invalid data, such as a stale, saturated, or disconnected sensor (stop, hold, or revert to position control) [Inference: the required response depends on the application risk assessment].
- Hand-guiding functions depend heavily on accurate gravity compensation, because a compensation error makes the tool drift or feel heavy. Verify before enabling.
- Overload can change calibration without visible damage. After severe collisions, repeat the verification procedure before resuming force-dependent operations.
- Manufacturer specifications (range, accuracy, overload, temperature behavior, mounting torque) vary by model. Validate on the actual installation.

### Implementation Checklist

1. Confirm sensor range, overload, interface, and environmental rating against process and crash loads.
2. Mount with the specified adapter, flatness, fasteners, torque pattern, and locating pins.
3. Route cables with slack and strain relief, and anchor them consistently.
4. Verify sensor axes and signs, and configure the flange-to-sensor rotation.
5. Update the robot payload, tool mass, and TCP to include the sensor.
6. Allow thermal warm-up before any zeroing or identification.
7. Configure the robot base mounting attitude so the gravity vector is correct.
8. Identify mass, center of mass, and bias with diverse postures, and check residuals and conditioning.
9. Enable real-time gravity compensation, and add inertial compensation if the motion is dynamic.
10. Verify with the zero check, orientation sweep, known-weight test, and tip force test.
11. Store parameter sets per tool and per payload configuration.
12. Define a re-zero and periodic verification schedule, plus a re-verification trigger after overload events.

### Conclusion

Reliable force and torque measurement at the tool depends on the whole chain from the mechanical interface to the compensated wrench. Correct mounting preserves the load path, protects the sensor from mounting stress and cable forces, and fixes the axis convention. Layered calibration supplies the intrinsic calibration matrix, the installation bias and frame, and the TCP definition. Gravity compensation removes the posture-dependent weight by identifying mass, center of mass, and bias from contact-free measurements in diverse orientations, and by tracking the sensor orientation from robot kinematics in real time, with inertial compensation for dynamic motion. Residual error is usually dominated by mass and orientation errors rather than sensor noise, so effort is best spent on diverse-posture identification, accurate mounting orientation, and disciplined verification, repeated after tool changes, payload changes, thermal shifts, and overload events.

**Related Topics**

- Six-axis force/torque sensor principles
- Strain gauge, capacitive, and optical sensing technologies
- Wrench transformation and screw theory for TCP offsets
- Payload identification and robot dynamic parameter estimation
- Inertial measurement units for dynamic compensation
- Admittance and impedance control using compensated force feedback
- Hand guiding and lead-through teaching
- Thermal drift compensation and re-zeroing strategies
- Cable management and dress packs for tool-mounted sensors
- Overload protection for force/torque sensors