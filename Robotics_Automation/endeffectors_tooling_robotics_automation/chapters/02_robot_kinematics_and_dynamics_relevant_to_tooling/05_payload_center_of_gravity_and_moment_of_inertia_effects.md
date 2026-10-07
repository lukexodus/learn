## Payload, Center of Gravity, and Moment of Inertia Effects


### Overview

Every end-effector, tool, and workpiece attached to a robot flange changes the mass properties of the last link of the kinematic chain. Three quantities describe this contribution:

- **Payload mass** $m$: the total mass carried beyond the mechanical interface (tool changer, gripper, sensors, cabling share, workpiece).
- **Center of gravity (CoG)** $\mathbf{r}_c$: the position of the combined mass centroid, expressed in the flange (tool0) frame.
- **Moment of inertia tensor** $\mathbf{I}$: the rotational inertia of the payload about its CoG (or about the flange), expressed in a defined frame.

These parameters determine joint torque demand, achievable acceleration, deflection, vibration behavior, dynamic model accuracy, and safety-related force/torque limits. Incorrect values are among the most common causes of overload faults, tracking error, poor collision detection, and premature gearbox wear.

**Key Points**

- Payload rating on a datasheet is valid only for a specified CoG envelope (often a load diagram) and speed/acceleration class.
- Torque contributions scale linearly with mass, with lever arm, and with angular acceleration through inertia.
- Wrist joints (axes 4-6 on a 6-axis articulated arm) are the most sensitive to CoG offset and inertia because their own inertia is small compared to the load.
- Controller payload parameters feed gravity compensation, inverse dynamics feedforward, collision detection thresholds, and speed limiting; they are not merely informational.

### Notation and Frames

| Symbol | Meaning | Unit |
| --- | --- | --- |
| $m$ | Payload mass | kg |
| $\mathbf{r}_c = [x_c, y_c, z_c]^T$ | CoG position in flange frame | m |
| $\mathbf{I}_c$ | Inertia tensor about CoG, in payload-aligned axes | kg·m² |
| $\mathbf{I}_f$ | Inertia tensor about flange origin | kg·m² |
| $\mathbf{g}$ | Gravity vector | m/s² |
| $\boldsymbol{\omega}, \boldsymbol{\alpha}$ | Angular velocity, acceleration of flange | rad/s, rad/s² |
| $\mathbf{a}$ | Linear acceleration of flange | m/s² |

The inertia tensor is symmetric:

$$\mathbf{I} = \begin{bmatrix} I_{xx} & -I_{xy} & -I_{xz} \\ -I_{xy} & I_{yy} & -I_{yz} \\ -I_{xz} & -I_{yz} & I_{zz} \end{bmatrix}$$

with principal moments $I_{xx} = \int (y^2 + z^2)\,dm$, $I_{yy} = \int (x^2 + z^2)\,dm$, $I_{zz} = \int (x^2 + y^2)\,dm$, and products of inertia $I_{xy} = \int xy\,dm$, etc.

**Convention warning:** Vendors differ on whether products of inertia are stored with or without the leading minus sign, and on whether inertia is given about the CoG or about the flange. Verify the convention in the controller manual before entry. [Unverified for any specific controller; check vendor documentation.]

### Combined Mass Properties of a Tool Assembly

A tool is typically an assembly of $n$ bodies (adapter plate, gripper body, fingers, sensor, workpiece). The combined properties are computed as follows.

**Total mass:**

$$m = \sum_{i=1}^{n} m_i$$

**Combined CoG** (all positions in the flange frame):

$$\mathbf{r}_c = \frac{1}{m}\sum_{i=1}^{n} m_i \,\mathbf{r}_i$$

**Combined inertia about the combined CoG** using the parallel axis theorem (generalized Steiner theorem). Let $\mathbf{d}_i = \mathbf{r}_i - \mathbf{r}_c$, and $\mathbf{R}_i$ the rotation from body $i$'s frame to the reference frame:

$$\mathbf{I}_c = \sum_{i=1}^{n}\left[ \mathbf{R}_i \mathbf{I}_{i}\mathbf{R}_i^T + m_i\left( (\mathbf{d}_i^T\mathbf{d}_i)\,\mathbf{E}_3 - \mathbf{d}_i\mathbf{d}_i^T \right) \right]$$

where $\mathbf{E}_3$ is the $3\times3$ identity matrix and $\mathbf{I}_i$ is body $i$'s inertia about its own CoG.

**Inertia about the flange origin** (often what the controller wants):

$$\mathbf{I}_f = \mathbf{I}_c + m\left( (\mathbf{r}_c^T\mathbf{r}_c)\,\mathbf{E}_3 - \mathbf{r}_c\mathbf{r}_c^T \right)$$

**Example: gripper plus workpiece**

Given, in the flange frame (z along the flange normal, pointing away from the robot):

| Body | $m_i$ (kg) | $\mathbf{r}_i$ (m) | Self inertia about own CoG |
| --- | --- | --- | --- |
| Adapter plate | 0.40 | (0, 0, 0.010) | negligible |
| Gripper body | 1.60 | (0, 0, 0.070) | diag(0.0020, 0.0022, 0.0008) |
| Workpiece | 2.00 | (0.030, 0, 0.180) | diag(0.0040, 0.0040, 0.0010) |

Total mass: $m = 0.40 + 1.60 + 2.00 = 4.00$ kg.

CoG z-coordinate:

$$z_c = \frac{0.40(0.010) + 1.60(0.070) + 2.00(0.180)}{4.00} = \frac{0.004 + 0.112 + 0.360}{4.00} = 0.119\ \text{m}$$

CoG x-coordinate:

$$x_c = \frac{2.00(0.030)}{4.00} = 0.015\ \text{m}$$

So $\mathbf{r}_c = (0.015,\ 0,\ 0.119)$ m. The workpiece offset in x pulls the CoG off the flange axis, which produces a static moment about the wrist axes even in a stationary pose.

### Effect of Payload on Joint Torque

The robot dynamic model in joint space is:

$$\boldsymbol{\tau} = \mathbf{M}(\mathbf{q})\ddot{\mathbf{q}} + \mathbf{C}(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + \mathbf{G}(\mathbf{q}) + \mathbf{F}(\dot{\mathbf{q}})$$

The payload adds terms to each component:

- $\mathbf{G}(\mathbf{q})$: gravitational torque, $\boldsymbol{\tau}_g = \mathbf{J}_c(\mathbf{q})^T\, m\,\mathbf{g}$ where $\mathbf{J}_c$ is the linear Jacobian at the payload CoG.
- $\mathbf{M}(\mathbf{q})$: added inertia $\Delta\mathbf{M} = m\,\mathbf{J}_{v}^T\mathbf{J}_{v} + \mathbf{J}_{\omega}^T\,\mathbf{I}_c\,\mathbf{J}_{\omega}$ (translational plus rotational part), with Jacobians evaluated at the CoG.
- $\mathbf{C}(\mathbf{q},\dot{\mathbf{q}})$: Coriolis and centrifugal terms, including gyroscopic coupling $\boldsymbol{\omega}\times(\mathbf{I}_c\boldsymbol{\omega})$.

**Static torque on a single wrist joint**

For a joint whose axis is perpendicular to gravity, with the CoG at perpendicular distance $\ell$ from the axis:

$$\tau_g = m\,g\,\ell$$

For the example above (4.00 kg, $\ell = 0.119$ m with the wrist axis horizontal and the tool pointing horizontally):

$$\tau_g = 4.00 \times 9.81 \times 0.119 \approx 4.67\ \text{N·m}$$

Comparing against, say, a wrist joint rated for continuous torque of a few N·m to tens of N·m depending on robot size, this shows why lever arm matters as much as mass. [Inference: joint torque ratings vary widely by robot class; consult the specific datasheet.]

**Dynamic torque from rotational acceleration**

For rotation about a fixed axis through the flange, with the payload inertia $I_a$ about that axis:

$$\tau_{dyn} = I_a\,\alpha, \qquad I_a = I_{c,a} + m\,d_a^2$$

where $d_a$ is the perpendicular distance from the CoG to the axis and $I_{c,a}$ is the inertia about the parallel axis through the CoG.

**Example: axis 6 acceleration**

Rotation about the flange z-axis, payload from the previous example. The inertia about z through the CoG is approximately the sum of the self inertias about z: $0.0008 + 0.0010 = 0.0018$ kg·m² (plus a small contribution from the 0.40 kg plate, neglected). The CoG offset from the axis is $d = x_c = 0.015$ m, but the workpiece offset (0.030 m) contributes through the parallel axis term. Using the direct sum:

$$I_z = 0.0008 + 0.0010 + 1.60(0)^2 + 2.00(0.030)^2 = 0.0018 + 0.0018 = 0.0036\ \text{kg·m}^2$$

For $\alpha = 50$ rad/s²:

$$\tau_{dyn} = 0.0036 \times 50 = 0.18\ \text{N·m}$$

Small in absolute terms, but the ratio of tool inertia to the motor-reflected inertia of axis 6 determines control stability (see the inertia ratio section below).

### Effect of CoG Offset

**Static moment on the flange**

The payload exerts a force $\mathbf{F} = m\mathbf{g}$ at $\mathbf{r}_c$, producing a moment at the flange:

$$\mathbf{M}_f = \mathbf{r}_c \times m\mathbf{g}$$

If the flange z-axis is vertical (tool pointing down) and $\mathbf{g} = (0,0,-g)$ in the flange frame, then the moment is $\mathbf{M}_f = m g\,(0.015\,\hat{x}\times(-\hat{z})) = m g\,(0.015\,\hat{y})$, which is nonzero. The wrist axes must hold this moment against gravity continuously.

**Load diagrams**

Manufacturers publish load diagrams (also called load charts or payload envelopes) that plot permissible payload mass versus CoG distance, commonly along the flange normal ($L_z$) and lateral ($L_{xy}$) directions. A typical shape shows that the permitted mass decreases as CoG distance increases, reflecting a constant-moment limit at the wrist:

$$m\,\ell \le M_{max}$$

Rated payload alone is insufficient; check that the point $(m, \ell)$ lies inside the envelope. A tool that is within the rated mass but with a long extension can exceed the wrist moment limit.

**Consequences of CoG error**

| Error | Typical consequence |
| --- | --- |
| CoG underestimated (too close to flange) | Gravity compensation undershoots; tracking error on wrist axes, brake slip, sag when servo is released |
| CoG overestimated | Overcompensation; drift in the opposite direction, unnecessary torque draw |
| CoG lateral error | Pose-dependent error that varies as wrist orientation changes |
| CoG error on a hand-guided or force-controlled robot | Bias in estimated external force/torque, causing drift in compliance or hand-guiding |

### Effect of Moment of Inertia

**Inertia mismatch and control bandwidth**

For a geared servo axis, the load inertia reflected to the motor shaft is:

$$J_{L,refl} = \frac{J_{L}}{N^2}$$

where $N$ is the gear ratio. The inertia ratio is commonly evaluated as:

$$\rho = \frac{J_{L,refl}}{J_{M}}$$

with $J_M$ the motor rotor inertia. Very high $\rho$ reduces the achievable closed-loop bandwidth and can lower the frequency of the drive-train resonance. Rules of thumb for acceptable $\rho$ vary by drive type, gearbox stiffness, and controller; some sources cite single-digit to low-double-digit ratios for servo systems, while highly geared robot joints often tolerate much larger nominal values. [Speculation: a single universal threshold does not exist; validate against the manufacturer's inertia limits and commissioning data.]

**Manufacturer inertia limits**

Robot datasheets frequently specify a maximum permitted moment of inertia at the flange (or for wrist axes 4, 5, 6 individually). Exceeding it can trigger overload faults, forced speed reduction, or void gearbox lifetime calculations.

**Gyroscopic effects**

A spinning or rapidly rotating tool (for example a deburring spindle, or a rapidly rotated asymmetric part) produces gyroscopic torque:

$$\boldsymbol{\tau}_{gyro} = \boldsymbol{\omega}\times(\mathbf{I}_c\boldsymbol{\omega})$$

If the tool spins about a principal axis, the torque is zero when $\boldsymbol{\omega}$ is aligned with that axis, but any reorientation of the spin axis creates torque $\mathbf{I}_c\,\boldsymbol{\omega}_s\times\boldsymbol{\omega}_p$ (spin rate crossed with precession rate). For high-speed spindles this is not negligible.

**Elastic deflection and vibration**

Tool mass and inertia lower the natural frequency of the flange-to-tool structure:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k}{m_{eff}}}$$

where $k$ is the effective structural stiffness (including joint and link compliance) and $m_{eff}$ the effective modal mass, which grows with payload. A heavier or longer tool pulls the first mode down, which can interact with trajectory frequency content and cause residual vibration after stops. [Inference: the exact shift depends on robot posture and modal shape.]

### Payload Identification

There are three main approaches to obtaining accurate mass properties.

**1. CAD-based calculation**

Export mass, CoG, and inertia from the CAD assembly with material densities assigned. Advantages: available before the tool exists. Limitations: excludes cables, hoses, fasteners, adhesives, and sensor internals unless modeled; density assumptions for printed or composite parts may be off.

**2. Physical measurement**

- Mass: scale.
- CoG: suspension method (hang from two or more points and intersect the plumb lines), knife-edge balancing, or multi-point scale reactions.
- Inertia: torsional pendulum (measure oscillation period), bifilar pendulum, or dedicated inertia measurement machines.

For a torsional pendulum with known torsional stiffness $k_t$:

$$I = \frac{k_t\,T^2}{4\pi^2}$$

where $T$ is the measured oscillation period.

**3. Robot self-identification**

Controllers provide routines that move the robot through a set of poses or a trajectory while measuring joint torques or motor currents, then estimate $m$, $\mathbf{r}_c$, and sometimes $\mathbf{I}$ via least squares. Because the dynamics are linear in the inertial parameters, the regression form is:

$$\boldsymbol{\tau} = \mathbf{Y}(\mathbf{q},\dot{\mathbf{q}},\ddot{\mathbf{q}})\,\boldsymbol{\pi}$$

where $\boldsymbol{\pi}$ is the vector of standard inertial parameters $[m,\ m\mathbf{r}_c,\ \text{vech}(\mathbf{I}_f)]$ and $\mathbf{Y}$ is the regressor matrix. The estimate is:

$$\hat{\boldsymbol{\pi}} = (\mathbf{Y}^T\mathbf{Y})^{-1}\mathbf{Y}^T\boldsymbol{\tau}$$

Identification quality depends on excitation: trajectories must include diverse orientations and sufficient accelerations, otherwise the regressor is poorly conditioned. Mass and CoG are usually identifiable with reasonable accuracy; the full inertia tensor is much harder to identify because inertial torques are small relative to gravity and friction torques. [Inference: generally reported in the identification literature; results depend on robot and sensor noise.]

**Example: pseudocode for a payload identification routine**

```python
import numpy as np

def identify_payload(poses, joint_torques, regressor_fn):
    """
    poses: list of joint configurations (N x dof)
    joint_torques: measured torques with payload minus torques without payload
    regressor_fn: returns Y matrix rows for a given configuration
    """
    Y_stack = []
    tau_stack = []
    for q, tau in zip(poses, joint_torques):
        Y = regressor_fn(q)          # shape (dof, n_params)
        Y_stack.append(Y)
        tau_stack.append(tau)
    Y_all = np.vstack(Y_stack)
    tau_all = np.hstack(tau_stack)

    # Least-squares solution for [m, m*cx, m*cy, m*cz]
    pi_hat, residuals, rank, sv = np.linalg.lstsq(Y_all, tau_all, rcond=None)

    m = pi_hat[0]
    r_c = pi_hat[1:4] / m
    cond = sv[0] / sv[-1]
    return m, r_c, cond   # check cond to assess excitation quality
```

**Output**

For a well-excited static-pose dataset, the function returns the estimated mass, CoG vector in the flange frame, and the condition number of the regressor. A very large condition number indicates that the pose set does not excite all parameters and the estimate should not be trusted.

### Controller Configuration

Most industrial controllers expose a tool or payload data structure. Representative forms (field names differ by vendor; verify in the current manual):

| Vendor family | Typical data structure | Contents |
| --- | --- | --- |
| ABB RAPID | `loaddata` | mass, CoG (x, y, z), orientation of inertia axes, inertia $I_x, I_y, I_z$ |
| KUKA KRL | `LOAD_DATA` | mass, CoG position and orientation (frame), inertia $J_x, J_y, J_z$ |
| FANUC | Payload schedules | mass, CoG (x, y, z), inertia $I_x, I_y, I_z$ |
| Universal Robots | Payload and CoG settings | mass, CoG offset (x, y, z), optionally inertia matrix in newer software |
| Yaskawa | Tool load information | weight, CoG, moment of inertia |

**Example: ABB RAPID load definition**

```rapid
PERS loaddata tool_load := [4.0, [15, 0, 119], [1, 0, 0, 0], 0.0018, 0.0022, 0.0036];
! Fields: mass [kg], cog [x,y,z] in mm relative to tool0,
! axes-of-moment orientation quaternion, then Ix, Iy, Iz in kg*m^2
```

(Verify the ordering of `loaddata` fields and the units against the controller's software version. [Unverified for versions other than those documented.])

**Best practices**

- Define separate load data for each distinct grip state (empty gripper, gripper with part, gripper with heavier part) and switch during the program at the moment of pickup and release.
- Update payload data at the exact program point where the state changes; otherwise gravity compensation is wrong during that motion segment.
- For multi-payload cells, use payload selection by index or dynamic identification of part type from vision or barcodes.
- Include the mass of dress packs, cables, and tool-mounted hoses, or use the vendor's recommended allocation between the forearm/axis-3 load and flange load.

### Impact on Safety and Collision Detection

Sensorless collision detection typically compares expected motor torque (from the dynamic model, including payload parameters) with measured torque. The residual is:

$$\mathbf{r} = \boldsymbol{\tau}_{meas} - \hat{\boldsymbol{\tau}}_{model}(\hat{m}, \hat{\mathbf{r}}_c, \hat{\mathbf{I}})$$

A wrong payload creates a systematic residual that either:

- triggers false-positive stops (payload underestimated, so the robot appears to push against something), or
- masks real collisions when thresholds must be raised to compensate (payload overestimated or thresholds desensitized).

For collaborative applications following risk-assessment frameworks such as those described in ISO/TS 15066 (power and force limiting), the effective mass of the moving system contributes to the transferred energy and the permissible contact force/pressure. Payload mass directly alters that effective mass. [Inference: the exact calculation is defined in the standard and should be taken from the current published version.]

For force/torque sensors mounted at the flange, gravity compensation of the tool requires $m$ and $\mathbf{r}_c$ relative to the sensor frame:

$$\mathbf{F}_{ext} = \mathbf{F}_{meas} - \mathbf{R}^T m\mathbf{g} - \mathbf{F}_0, \qquad
\mathbf{T}_{ext} = \mathbf{T}_{meas} - \mathbf{r}_c\times(\mathbf{R}^T m\mathbf{g}) - \mathbf{T}_0$$

where $\mathbf{R}$ is the rotation from the base frame to the sensor frame and $\mathbf{F}_0$, $\mathbf{T}_0$ are sensor biases. Errors in $\mathbf{r}_c$ show up as orientation-dependent torque error.

### Design Guidelines for Tooling

**Minimizing mass and inertia**

- Use topology-optimized or lattice structures, aluminum or carbon-fiber composite for large brackets, and hollow sections where stiffness allows.
- Place heavy components (valves, motors, electronics) as close to the flange as possible; distal mass has a disproportionate effect since inertia scales with $d^2$.
- For vacuum grippers, size manifold and vacuum generator placement to keep the CoG near the flange axis.

**Balancing the CoG**

- Add counterweights or symmetric component layout to bring the CoG close to the flange axis when the geometry is inherently asymmetric.
- Prefer designs where the CoG lies inside the load diagram's most favorable region rather than merely inside the boundary.

**Tool changer considerations**

Tool changers add their own mass and extend the lever arm. Count both master and tool sides in the payload calculation. Choose the lightest changer that meets moment, force, and repeatability requirements, and check its rated static and dynamic moments against $m\,g\,\ell$ plus acceleration terms.

**Dynamic (inertial) loading margin**

For the tool-changer or gripper mounting interface, moment demand under acceleration should include the inertial term:

$$M_{req} = m\,\ell\,(g + a_{peak}) + I_a\,\alpha_{peak}$$

where $a_{peak}$ and $\alpha_{peak}$ are worst-case flange accelerations along the loading direction. Apply a safety factor consistent with the application, commonly 1.5 to 3 or more. [Inference: the factor depends on duty cycle, shock loading, and the interface manufacturer's guidance.]

**Trajectory adaptation**

Because inertia and CoG limit the allowable acceleration, planners can:

- scale acceleration and jerk limits per payload state (fast when empty, slower when loaded),
- use time-optimal path parameterization with payload-dependent torque limits, and
- reduce wrist rotation speeds when the payload inertia is near the datasheet limit.

**Example: payload-dependent acceleration limit**

For a wrist joint with continuous torque limit $\tau_{max}$, gravity torque $\tau_g$ at the worst pose, and payload inertia $I_a$ about the axis, the available acceleration is bounded by:

$$\alpha_{max} \approx \frac{\tau_{max} - \tau_g - \tau_f}{I_a + I_{arm}}$$

with $\tau_f$ the friction torque and $I_{arm}$ the remaining arm inertia about that axis. Increasing $I_a$ or $\tau_g$ reduces $\alpha_{max}$ directly.

### Diagrams

**Load path from payload to joint torque**

```mermaid
flowchart TD
    A[Payload properties: m, r_c, I_c] --> B[Combined tool mass properties at flange]
    B --> C[Dynamic model: M, C, G terms]
    C --> D[Joint torque demand]
    D --> E{Within motor and gearbox limits?}
    E -- Yes --> F[Trajectory executes at planned speed]
    E -- No --> G[Reduce acceleration, redesign tool, or reposition CoG]
    B --> H[Gravity compensation and feedforward]
    B --> I[Collision detection thresholds]
    B --> J[Force/torque sensor compensation]
```

**CoG offset and flange moment (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 340" width="520" height="340" font-family="sans-serif" font-size="12">
<title>CoG offset and flange moment (svg_diagram)</title>
<text x="260" y="22" text-anchor="middle" font-weight="bold">CoG offset and flange moment (svg_diagram)</text>
<rect x="60" y="60" width="40" height="220" fill="#d9d9d9" stroke="#333" />
<text x="80" y="300" text-anchor="middle">Flange</text>
<line x1="100" y1="170" x2="400" y2="170" stroke="#333" stroke-dasharray="6,4" />
<text x="250" y="160" text-anchor="middle">Tool axis (z)</text>
<rect x="140" y="150" width="120" height="40" fill="#b3cde3" stroke="#333" />
<text x="200" y="175" text-anchor="middle">Gripper</text>
<rect x="300" y="110" width="60" height="120" fill="#fbb4ae" stroke="#333" />
<text x="330" y="175" text-anchor="middle">Part</text>
<circle cx="290" cy="200" r="7" fill="#c00" />
<text x="290" y="222" text-anchor="middle" fill="#c00">CoG</text>
<line x1="290" y1="200" x2="290" y2="270" stroke="#c00" marker-end="url(#arr)" />
<text x="300" y="268" fill="#c00">m·g</text>
<line x1="100" y1="250" x2="290" y2="250" stroke="#333" marker-start="url(#arr2)" marker-end="url(#arr)" />
<text x="195" y="245" text-anchor="middle">ℓ (lever arm)</text>
<text x="130" y="325">Moment at flange: M = ℓ × m·g</text>
</svg>

### Worked Example: Verifying a Tool Against Robot Limits

**Scenario:** A 6-axis robot has a rated payload of 10 kg, a maximum wrist moment of 12 N·m at axis 5 (quasi-static), and a permitted flange inertia of 0.30 kg·m² about axis 6. A new tool has $m = 6.5$ kg with $\ell = 0.14$ m from axis 5, and $I_{z,f} = 0.045$ kg·m² about axis 6.

**Step 1: Mass check**

$6.5\ \text{kg} < 10\ \text{kg}$: passes.

**Step 2: Static moment check (axis 5, worst case with horizontal tool)**

$$M = m\,g\,\ell = 6.5 \times 9.81 \times 0.14 \approx 8.93\ \text{N·m}$$

$8.93 < 12$: passes with margin of about 26 percent.

**Step 3: Dynamic moment check with $a_{peak} = 5$ m/s² along the loading direction**

$$M_{dyn} = m\,\ell\,(g + a_{peak}) = 6.5 \times 0.14 \times 14.81 \approx 13.48\ \text{N·m}$$

$13.48 > 12$: fails under the assumed acceleration. Either limit $a_{peak}$ (for example to about 3.3 m/s² so that $6.5\times0.14\times(9.81 + a) \le 12$, giving $a \le 3.37$ m/s²), shorten $\ell$, or reduce mass.

**Step 4: Inertia check**

$0.045 < 0.30$ kg·m²: passes with a comfortable margin.

**Conclusion**

The tool is acceptable statically but needs acceleration limiting on wrist motions unless redesigned. Update the controller payload data with $m = 6.5$ kg, the measured CoG, and inertia $I_z = 0.045$ kg·m² so that gravity compensation and collision thresholds match the real tool.

### Common Errors and Diagnostics

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Axis 4/5/6 overload alarm during fast moves | Inertia or CoG offset exceeds limit | Compare $I_a$ and $m\ell$ to datasheet; reduce acceleration |
| Robot sags when servos released or brakes tested | CoG or mass set too low | Re-measure; check brake holding torque versus $m\,g\,\ell$ |
| False collision stops with a part gripped | Load data not switched after pickup | Verify payload update occurs at the grip event |
| Drift during hand guiding | Wrong CoG or F/T sensor bias | Re-run sensor gravity compensation at multiple orientations |
| Vibration after stops with long tools | Low first natural frequency from added mass and length | Shorten or stiffen the tool; apply input shaping or lower jerk |
| Payload identification returns unstable values | Poor excitation, high regressor condition number | Add more diverse poses; ensure static torque measurements are filtered |

### Summary of Governing Relationships

| Effect | Governing expression | Dominant sensitivity |
| --- | --- | --- |
| Gravity torque | $\tau_g = m\,g\,\ell$ | Mass and lever arm |
| Added joint inertia | $I_a = I_{c,a} + m\,d_a^2$ | Distance squared |
| Dynamic torque | $\tau = I_a\,\alpha$ | Acceleration |
| Gyroscopic torque | $\boldsymbol{\omega}\times(\mathbf{I}_c\boldsymbol{\omega})$ | Spin rate times reorientation rate |
| Structural frequency | $f_n = \frac{1}{2\pi}\sqrt{k/m_{eff}}$ | Effective mass |
| Reflected inertia ratio | $\rho = J_L/(N^2 J_M)$ | Load inertia and gear ratio |

**Conclusion**

Payload, center of gravity, and moment of inertia are not passive datasheet entries; they are inputs to the dynamic model that governs torque, speed, accuracy, vibration, and safety behavior. Accurate determination by CAD, measurement, or identification, correct entry into the controller for each grip state, and a design that keeps mass low and the CoG close to the flange axis together maximize performance and component life. Behavior and limits vary by robot model, controller version, and application, so all limits and conventions should be verified against the manufacturer's current documentation.

**Related Topics**

- Load diagrams and wrist moment envelopes for specific robot series
- Inverse dynamics and the Newton-Euler formulation with tool loads
- Dynamic parameter identification and excitation trajectory design
- Force/torque sensor gravity compensation and calibration
- Tool changer moment ratings and static/dynamic load capacity
- Time-optimal trajectory planning with payload-dependent torque limits
- Input shaping and vibration suppression for long tools
- Collaborative robot power and force limiting with payload effects
- Counterbalance systems and gravity compensation mechanisms
- Structural stiffness, modal analysis, and end-effector deflection