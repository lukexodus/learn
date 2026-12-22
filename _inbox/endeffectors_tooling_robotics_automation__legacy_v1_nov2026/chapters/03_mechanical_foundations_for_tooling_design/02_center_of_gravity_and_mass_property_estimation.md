## Center of Gravity and Mass Property Estimation


### Purpose and Scope

Every end-effector adds mass to the end of a robot arm. The robot's controller, drive sizing, payload rating, vibration behavior, collision-detection thresholds, and force-sensor compensation all depend on a small set of numbers: **mass**, **center of gravity (COG)**, and the **inertia tensor** of the complete tool-plus-payload assembly. Wrong values cause path error, protective stops, reduced accuracy, and accelerated wear. Right values come from a disciplined estimation process.

This reference covers:

- Definitions of mass, center of mass, centroid, and the inertia tensor
- The composite-body method for assemblies
- Primitive shape formulas and the parallel axis theorem
- Principal axes and tensor rotation
- CAD-based estimation and its pitfalls
- Experimental determination by weighing, tilting, pendulum, and trifilar methods
- Identification using a force/torque sensor or robot joint data
- Uncertainty propagation
- Reporting properties to a robot controller
- Handling variable configurations (open/closed gripper, empty/loaded)
- A Python implementation with a worked example

Terms used throughout:

- **Flange frame**: the coordinate frame at the robot's mechanical interface (for example an ISO 9409-1 flange), with the $z$ axis conventionally pointing outward along the tool axis.
- **COG**: the point where the resultant gravitational force acts. In a uniform gravity field it coincides with the center of mass.
- **Inertia tensor**: the $3\times3$ symmetric matrix describing a body's resistance to angular acceleration about axes through a reference point.
- **Payload**: the part or workpiece held by the tool. The **tool mass** is everything permanently mounted on the flange.

---

### Why Mass Properties Matter in Tooling

| Consumer of the data | What it uses | Consequence of error |
| --- | --- | --- |
| Robot dynamic model (feed-forward, servo tuning) | $m$, COG, inertia | Tracking error, overshoot, path deviation at speed |
| Payload and load-diagram verification | $m$, COG distance from flange | Overload of wrist axes, shortened gearbox life |
| Wrist inertia limits | Moments of inertia about wrist axes | Axis alarms, forced speed reduction |
| Collision and contact detection (especially collaborative robots) | Dynamic model from payload data | Nuisance stops or missed detections |
| Force/torque sensor gravity compensation | $m$, COG | Phantom contact forces that vary with orientation |
| Structural and bolted-joint checks | Weight and inertial loads at the COG | Under-designed members and fasteners |
| Counterbalance or spring-assist design | $m$, COG in each orientation | Wrong spring preload |

Overestimating the payload costs cycle time because controllers limit acceleration conservatively. Underestimating it risks overload. Neither error is neutral.

---

### Foundational Definitions

#### Mass, Center of Mass, Centroid

For a body of density $\rho(\vec r)$:

$$m=\int\rho\,dV,\qquad \vec r_{cg}=\frac{1}{m}\int\vec r\,\rho\,dV$$

- **Centroid** is the geometric center of a shape's volume. It equals the center of mass only for uniform density.
- **Center of gravity** equals the center of mass for any tool at the scale of a robot, because gravity is uniform over it.

#### Composite Bodies

For an assembly of $n$ parts with masses $m_i$ and COG positions $\vec r_i$ in a common frame:

$$M=\sum_{i=1}^{n}m_i,\qquad \vec r_{cg}=\frac{\sum m_i\vec r_i}{M}$$

A cavity, drilled hole, or pocket is handled by assigning it a **negative mass** equal to the material removed, located at the cavity's own COG. The same sums then apply without modification.

#### Inertia Tensor

About a point $O$ with axes $x,y,z$, the moments and products of inertia are:

$$I_{xx}=\int(y^2+z^2)\,dm,\quad I_{yy}=\int(x^2+z^2)\,dm,\quad I_{zz}=\int(x^2+y^2)\,dm$$



$$I_{xy}=\int xy\,dm,\quad I_{xz}=\int xz\,dm,\quad I_{yz}=\int yz\,dm$$

The inertia tensor assembles these as:

$$\mathbf{I}=\begin{bmatrix}I_{xx}&-I_{xy}&-I_{xz}\\-I_{xy}&I_{yy}&-I_{yz}\\-I_{xz}&-I_{yz}&I_{zz}\end{bmatrix}$$

Note the minus signs on the off-diagonal entries. Some CAD systems and robot controllers report the **products of inertia** (positive integrals) while others report the **tensor entries** (negated). Mixing the two flips the sign of every off-diagonal term.

The tensor governs rotational dynamics:

$$T_{rot}=\tfrac{1}{2}\vec\omega^{T}\mathbf{I}\vec\omega,\qquad \mathbf{I}\dot{\vec\omega}+\vec\omega\times(\mathbf{I}\vec\omega)=\vec\tau$$

The moment of inertia about any unit axis $\hat a$ through the same point is:

$$I_a=\hat a^{T}\mathbf{I}\,\hat a$$

#### Radius of Gyration

$$k=\sqrt{I/m}$$

This is the distance from the axis at which the entire mass could be concentrated to give the same moment of inertia. It is useful for quick checks: for compact tools $k$ is typically a modest fraction of the tool length.

#### Principal Axes

Because $\mathbf{I}$ is symmetric, there is a rotation to axes where all products vanish. The eigenvalues of $\mathbf{I}$ are the **principal moments** $I_1,I_2,I_3$ and the eigenvectors are the **principal axes**. The principal moments obey the triangle inequalities, for example $I_1+I_2\ge I_3$, which gives a useful sanity check on any measured or computed tensor.

---

### Parallel Axis Theorem and Tensor Rotation

#### Generalized Parallel Axis Theorem

If $\mathbf{I}_G$ is the tensor about the body's own COG and $\vec d$ is the vector from the COG to the new reference point $O$ (expressed in the same axes, pointing from the COG to the point where the tensor is wanted, or equivalently its negative since the formula is quadratic in $\vec d$), then:

$$\mathbf{I}_O=\mathbf{I}_G+m\left(\|\vec d\|^2\,\mathbf{E}_3-\vec d\,\vec d^{\,T}\right)$$

where $\mathbf{E}_3$ is the $3\times3$ identity matrix. In components, for example:

$$I_{xx,O}=I_{xx,G}+m(d_y^2+d_z^2),\qquad I_{xz,O}^{\text{tensor}}=I_{xz,G}^{\text{tensor}}-m\,d_xd_z$$

To move a tensor from one non-COG point to another, first move to the COG (subtract the term) and then to the new point (add the term). Never shift directly between two non-COG points with a single parallel-axis step.

#### Rotating the Tensor to Another Frame

If a component's inertia tensor $\mathbf{I}_c$ is given in its own frame and $R$ rotates component-frame vectors into the assembly frame:

$$\mathbf{I}'=R\,\mathbf{I}_c\,R^{T}$$

This is needed whenever a part is mounted at an angle to the flange axes.

#### Composite Inertia

For a composite assembly, the tensor about the assembly COG is:

$$\mathbf{I}_{cg}=\sum_{i=1}^{n}\left[R_i\mathbf{I}_{c,i}R_i^{T}+m_i\left(\|\vec d_i\|^2\mathbf{E}_3-\vec d_i\vec d_i^{\,T}\right)\right],\qquad \vec d_i=\vec r_i-\vec r_{cg}$$



---

### Primitive Shape Library

Inertia about the shape's own COG, with axes aligned to the shape as described.

| Shape | COG | $I_{xx}$ | $I_{yy}$ | $I_{zz}$ |
| --- | --- | --- | --- | --- |
| Rectangular block, sides $a,b,c$ along $x,y,z$ | Geometric center | $\dfrac{m(b^2+c^2)}{12}$ | $\dfrac{m(a^2+c^2)}{12}$ | $\dfrac{m(a^2+b^2)}{12}$ |
| Solid cylinder, radius $r$, length $h$, axis $z$ | Midpoint of axis | $\dfrac{m(3r^2+h^2)}{12}$ | $\dfrac{m(3r^2+h^2)}{12}$ | $\dfrac{mr^2}{2}$ |
| Hollow cylinder (tube), radii $r_o,r_i$, length $h$, axis $z$ | Midpoint of axis | $\dfrac{m\left(3(r_o^2+r_i^2)+h^2\right)}{12}$ | same as $I_{xx}$ | $\dfrac{m(r_o^2+r_i^2)}{2}$ |
| Solid sphere, radius $r$ | Center | $\dfrac{2mr^2}{5}$ | $\dfrac{2mr^2}{5}$ | $\dfrac{2mr^2}{5}$ |
| Slender rod, length $L$ along $z$ | Midpoint | $\dfrac{mL^2}{12}$ | $\dfrac{mL^2}{12}$ | approximately 0 |
| Solid cone, base radius $r$, height $h$, axis $z$ | $h/4$ from the base along the axis | $m\left(\dfrac{3r^2}{20}+\dfrac{3h^2}{80}\right)$ | same as $I_{xx}$ | $\dfrac{3mr^2}{10}$ |
| Point mass | Its position | 0 | 0 | 0 |

**Practical sources for non-primitive parts**

- **Extruded aluminum profiles and standard sections**: catalog mass per meter multiplied by length gives mass, and the COG is at the section centroid and mid-length.
- **Sheet-metal and plate parts**: mass is area times thickness times density, and the COG is at the area centroid. Subtract holes as negative masses.
- **Purchased components (grippers, valves, sensors, cylinders)**: use the manufacturer's stated mass. If CAD models exist, check whether their internal density assumptions reproduce the stated mass, since simplified vendor models often do not.
- **Cables, hoses, and fittings**: apportion their mass between the tool and the arm. A common treatment assigns the portion hanging from the tool as a point mass at its attachment point [Inference]; the correct split depends on the routing and varies with robot pose.

---

### Estimation Workflow

```mermaid
flowchart TD
    A["Define states: empty tool, each payload, open and closed"] --> B["Build mass model: parts, masses, COG, inertia"]
    B --> C["Choose reference frame: flange or TCP frame"]
    C --> D["Compose with parallel axis theorem"]
    D --> E["Cross-check against weighed mass"]
    E --> F{"Mass and COG agree within tolerance?"}
    F -->|No| G["Audit model: missing parts, wrong density, cables, fasteners"]
    G --> B
    F -->|Yes| H["Measure COG and inertia on hardware if critical"]
    H --> I["Enter m, COG, inertia into robot controller using its convention"]
    I --> J["Validate: gravity compensation, F/T zeroing, motion test"]
    J --> K{"Tracking and payload checks acceptable?"}
    K -->|No| L["Refine with identification routine or re-measure"]
    L --> B
    K -->|Yes| M["Archive mass property record per configuration"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="100%" role="img" font-family="sans-serif" font-size="12" fill="currentColor">
<title>Composite COG Shift Between Empty and Loaded Tool (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold">Composite COG Shift: Empty vs Loaded Tool (svg_diagram)</text>
<rect x="40" y="90" width="20" height="160" fill="currentColor" fill-opacity="0.25" stroke="currentColor" />
<text x="50" y="82" text-anchor="middle" font-size="11">Flange</text>
<rect x="60" y="110" width="36" height="120" fill="currentColor" fill-opacity="0.10" stroke="currentColor" />
<text x="78" y="262" text-anchor="middle" font-size="10">Adapter</text>
<rect x="96" y="125" width="120" height="90" fill="currentColor" fill-opacity="0.12" stroke="currentColor" />
<text x="156" y="175" text-anchor="middle" font-size="11">Gripper body</text>
<rect x="216" y="128" width="192" height="20" fill="currentColor" fill-opacity="0.18" stroke="currentColor" />
<rect x="216" y="192" width="192" height="20" fill="currentColor" fill-opacity="0.18" stroke="currentColor" />
<text x="312" y="122" text-anchor="middle" font-size="10">Finger</text>
<text x="312" y="226" text-anchor="middle" font-size="10">Finger</text>
<rect x="264" y="148" width="144" height="44" fill="currentColor" fill-opacity="0.30" stroke="currentColor" />
<text x="336" y="175" text-anchor="middle" font-size="11">Payload</text>
<line x1="60" y1="170" x2="470" y2="170" stroke="currentColor" stroke-dasharray="3 3" stroke-opacity="0.6" marker-end="url(#ah)" />
<text x="476" y="174" font-size="12">z (tool axis)</text>
<line x1="168" y1="98" x2="168" y2="250" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 3" />
<circle cx="168" cy="170" r="4" />
<text x="168" y="92" text-anchor="middle" font-size="11">COG empty</text>
<text x="168" y="106" text-anchor="middle" font-size="10">z = 45.0 mm</text>
<line x1="225" y1="98" x2="225" y2="290" stroke="currentColor" stroke-width="1.5" />
<circle cx="225" cy="170" r="5" />
<text x="225" y="304" text-anchor="middle" font-size="11">COG loaded, z = 68.9 mm</text>
<text x="620" y="60" text-anchor="middle" font-size="11">Lateral dimensions not to scale</text>
<text x="620" y="78" text-anchor="middle" font-size="11">z positions drawn to scale (2.4 px per mm)</text>
</svg>

---

### Worked Example: Composite Mass Properties of a Gripper and Payload

**Example**

An aluminum adapter, a vendor gripper body, two fingers, and a steel payload are mounted along the flange $z$ axis. All inertia tensors are taken with axes parallel to the flange frame. Values are illustrative.

| Component | Mass (kg) | COG in flange frame (m) | Own inertia basis |
| --- | --- | --- | --- |
| Adapter, aluminum disc, diameter 100 mm, thickness 15 mm, $\rho=2700\ \text{kg/m}^3$ | 0.318 | $(0,0,0.0075)$ | Solid cylinder |
| Gripper body (vendor mass), envelope $80\times60\times50$ mm | 1.200 | $(0,0,0.040)$ | Block approximation |
| Finger left, $12\times30\times80$ mm | 0.150 | $(0.031,0,0.105)$ | Block |
| Finger right | 0.150 | $(-0.031,0,0.105)$ | Block |
| Payload, steel block $50\times40\times60$ mm, $\rho=7850\ \text{kg/m}^3$ | 0.942 | $(0.004,0,0.115)$ | Block |

The payload COG is offset 4 mm in $x$, which could result from an off-center feature in the part.

**Step 1: Total mass**

$$M=0.318+1.200+0.150+0.150+0.942=2.760\ \text{kg}$$

**Step 2: Composite COG**

$$x_{cg}=\frac{0.150(0.031)+0.150(-0.031)+0.942(0.004)}{2.760}\approx0.00137\ \text{m}$$



$$z_{cg}=\frac{0.318(0.0075)+1.200(0.040)+0.300(0.105)+0.942(0.115)}{2.760}=\frac{0.1902}{2.760}\approx0.0689\ \text{m}$$

So $\vec r_{cg}\approx(1.4,\;0,\;68.9)$ mm. For comparison, the empty tool (adapter, body, and fingers only) has $M=1.818$ kg and $z_{cg}=0.0450$ m, so grasping the part shifts the COG by about 24 mm along the tool axis and adds 0.942 kg.

**Step 3: Block inertias about own COG (kg·m²)**

- Gripper body: $I_{xx}=6.1\times10^{-4}$, $I_{yy}=8.9\times10^{-4}$, $I_{zz}=1.0\times10^{-3}$
- Each finger: $I_{xx}=9.1\times10^{-5}$, $I_{yy}=8.2\times10^{-5}$, $I_{zz}=1.3\times10^{-5}$
- Payload: $I_{xx}=4.08\times10^{-4}$, $I_{yy}=4.79\times10^{-4}$, $I_{zz}=3.22\times10^{-4}$
- Adapter: $I_{xx}=I_{yy}=2.05\times10^{-4}$, $I_{zz}=3.98\times10^{-4}$

**Step 4: Parallel axis transfer to the composite COG** (offsets $\vec d_i=\vec r_i-\vec r_{cg}$, all with $d_y=0$)

The parallel-axis terms dominate: the payload alone contributes about $2.0\times10^{-3}$ kg·m² to $I_{xx}$ because it sits 46 mm from the composite COG, compared with only $4.1\times10^{-4}$ kg·m² of own inertia.

**Result** (rounded)

$$\mathbf{I}_{cg}\approx\begin{bmatrix}6.00\times10^{-3}&0&-1.74\times10^{-4}\\0&6.63\times10^{-3}&0\\-1.74\times10^{-4}&0&2.04\times10^{-3}\end{bmatrix}\ \text{kg·m}^2$$

The $xz$ coupling term is small because the left and right finger contributions nearly cancel, leaving the payload's 4 mm offset as the main source. Diagonalizing the $xz$ block gives principal moments of about $6.01\times10^{-3}$, $6.63\times10^{-3}$, and $2.04\times10^{-3}$ kg·m², with the principal axes tilted about 2.5° from the flange axes about $y$.

**Key Points**

- The moment of inertia about the tool axis ($I_{zz}$) is about three times smaller than the transverse moments, because mass is spread along the axis rather than around it.
- A long, offset payload dominates the transverse inertia through the parallel-axis term. Shortening the tool or moving mass toward the flange reduces it quickly, since the term grows with the square of the distance.
- Mass and COG should be re-evaluated for each grasp state, because the COG moved 24 mm.

---

### CAD-Based Estimation

CAD mass-property tools integrate density over the modeled solid geometry and are the usual first source of data.

**Procedure**

1. Assign a material and density to every part. A forgotten default (often steel) on an aluminum part is a frequent cause of error.
2. For purchased components with simplified geometry, **override** the computed mass with the vendor value and, if available, the vendor's COG.
3. Include all hardware that affects mass: fasteners, dowel pins, cable glands, sensors, covers, seals, adhesive, and lubricants where significant.
4. Model or add as point masses the cables and hoses attached to the tool.
5. Select the **output coordinate system** to be the flange frame (or the controller's required tool frame), not the CAD default origin.
6. Record whether the reported values are inertia **about the COG** or **about the output origin**, and whether off-diagonal values are **products** or **tensor entries**.
7. Compute properties for each configuration: finger positions, any moving axes, empty and loaded.

**Common CAD errors**

| Error | Effect |
| --- | --- |
| Missing fasteners, cables, adhesive, seals | Mass underestimated, COG biased toward modeled parts |
| Suppressed features or simplified vendor geometry | Wrong mass and inertia |
| Wrong density or unit system | Proportional scaling error on every property |
| Output frame left at assembly origin | Offsets applied about the wrong point |
| Hollow parts modeled solid, or the reverse | Large error for castings and thin-walled housings |
| Products of inertia sign convention mismatch | Off-diagonal terms reversed in the controller |

Behavior varies between CAD packages, so confirm each package's reporting convention in its documentation before transcribing numbers into a controller.

---

### Experimental Determination

Measurement is the way to confirm a CAD model and the only reliable route for parts whose geometry or internals are unknown.

#### Mass

Weigh the assembly on a calibrated scale. The scale reading is the reference against which the CAD total is reconciled. Weigh the tool alone and, separately, representative payloads.

#### COG by Reaction Weighing

Support the body on $n\ge3$ non-collinear load cells (or one scale moved between positions with a tared fixture) at known plan positions $\vec p_i$. With reactions $R_i$ read after zeroing the fixture:

$$W=\sum R_i,\qquad \vec r_{cg,xy}=\frac{\sum R_i\,\vec p_i}{\sum R_i}$$

Repeat with the body in a second orientation (for example rotated 90° about a horizontal axis) to obtain the third coordinate.

#### COG Height by the Tilt Method

Support the body on a fixed pivot $A$ and a scale at support $B$, separated by distance $L$ along the line $AB$ in the body. Measure the scale reaction $R_{B0}$ with $AB$ level and $R_{B\theta}$ after tilting so that $B$ rises by an angle $\theta$. Moment balance about $A$ gives:

$$R_{B}(\theta)=\frac{W\,(x-z\tan\theta)}{L}$$

where $x$ is the COG distance from $A$ along $AB$ and $z$ is its height above the line $AB$. Solving:

$$z=\frac{L\,(R_{B0}-R_{B\theta})}{W\tan\theta}$$

Use the actual geometry of the support contacts (knife edges or rollers) so that $L$ and $\theta$ refer to the correct points. The method amplifies scale error at small $\theta$, so choose a moderate tilt angle [Inference: 10 to 30 degrees is a common practical range].

#### COG by Suspension

Hang the body from a point and let it settle. The COG lies on the vertical line through the suspension point. Repeat from a second and third non-collinear suspension point. The lines intersect at the COG. This is simple and needs no scale, but it is less accurate for heavy or awkward assemblies.

#### Moment of Inertia by Oscillation

**Compound pendulum.** Suspend the body from a pivot at distance $d$ from its COG and measure the small-angle oscillation period $T$:

$$I_{pivot}=\frac{m\,g\,d\,T^2}{4\pi^2},\qquad I_{G}=I_{pivot}-m\,d^2$$

**Torsional pendulum.** Mount the body on a torsion wire or rod with the axis of interest along the wire. Calibrate with a reference body of known inertia $I_{ref}$:

$$\kappa=\frac{4\pi^2I_{ref}}{T_{ref}^2-T_0^2},\qquad I_x=\frac{\kappa\left(T_x^2-T_0^2\right)}{4\pi^2}$$

where $T_0$ is the period of the empty fixture, $T_{ref}$ the period with the reference body, and $T_x$ the period with the test body.

**Trifilar pendulum.** Suspend a platform from three equal wires of length $L$ at radius $R$ from the platform center. For small twist amplitude:

$$I=\frac{m\,g\,R^2\,T^2}{4\pi^2L}$$

where $m$ is the total suspended mass (platform plus test object). Subtract the empty platform's own inertia to isolate the test object, and align the object's COG with the platform center.

**Full tensor from axis measurements.** The inertia about any axis is $I_a=\hat a^{T}\mathbf{I}\hat a$, which is linear in the six independent tensor entries. Measure $I_a$ about at least six distinct axes through the COG and solve the linear least-squares system for $\mathbf{I}$. Use more than six axes if possible to average out noise, then check that the result is positive definite and satisfies the triangle inequalities.

**Comparison of measurement methods**

| Method | Yields | Strengths | Limitations |
| --- | --- | --- | --- |
| Scale weighing | Mass | Simple, traceable | None for mass |
| Multi-point reaction weighing | COG (2 axes) | Accurate with good load cells | Needs fixture and tare |
| Tilt method | COG height | Single scale | Sensitive to small tilt angles and support geometry |
| Compound pendulum | Inertia about one axis | Cheap apparatus | Friction and large-amplitude error |
| Torsional or trifilar pendulum | Inertia about one axis | Good repeatability | Needs alignment and platform calibration |
| Six-axis tensor reconstruction | Full tensor | Complete result | Laborious, error propagation matters |

---

### Identification with a Force/Torque Sensor or Robot Joint Data

#### Static Identification of Mass and COG

A force/torque sensor mounted between the flange and the tool measures the weight and gravity moment of everything beyond it. Place the tool in $N$ diverse orientations, hold still, and read the six-axis wrench in the sensor frame. For orientation $i$, let $\vec g_i=R_i^{T}\vec g$ be gravity expressed in the sensor frame, with $R_i$ mapping sensor-frame vectors to the world frame. The measured force and torque obey:

$$\vec f_i=m\,\vec g_i+\vec f_0,\qquad \vec\tau_i=\vec c\times\vec g_i+\vec\tau_0=-[\vec g_i]_\times\vec c+\vec\tau_0$$

where $\vec c=m\,\vec r_{cg}$ is the first moment, $[\cdot]_\times$ is the skew-symmetric cross-product matrix, and $\vec f_0,\vec\tau_0$ are sensor biases. The unknown vector $[m,\vec f_0,\vec c,\vec\tau_0]$ has 10 entries and enters linearly. Stacking the equations for all poses yields an ordinary least-squares problem, after which $\vec r_{cg}=\vec c/m$.

Requirements and cautions:

- The poses must vary the direction of gravity in the sensor frame in at least two independent ways. Rotating only about the gravity direction makes the problem unobservable.
- Sign conventions differ between sensors (load on sensor versus sensor on load), so check the sensor's documentation and negate if needed.
- This method gives mass and COG, not inertia.

#### Dynamic Identification

The inertia tensor requires angular acceleration. Robot vendors provide payload identification routines, and research literature describes regressor-based identification from excitation trajectories using joint torques or an F/T sensor. These methods fit a linear-in-parameters model (mass, first moment, and six inertia terms) to measured torques. Accuracy depends on the excitation trajectory, joint friction modeling, and filtering, and implementations vary by vendor and firmware version. Treat identified inertia as an estimate to be compared with CAD values.

---

### Uncertainty and Sensitivity

#### Composite COG Uncertainty

Assuming independent errors, the standard uncertainty of a composite COG coordinate $r$ is approximately:

$$\sigma_r\approx\sqrt{\sum_i\left[\left(\frac{m_i}{M}\right)^2\sigma_{r_i}^2+\left(\frac{r_i-r_{cg}}{M}\right)^2\sigma_{m_i}^2\right]}$$

which follows from the partial derivatives $\partial r_{cg}/\partial r_i=m_i/M$ and $\partial r_{cg}/\partial m_i=(r_i-r_{cg})/M$. Heavy parts with uncertain COG, and parts far from the composite COG with uncertain mass, dominate the budget. Spend measurement effort there.

#### Effect on Robot Loading

The gravity moment at a wrist axis from the tool and payload is roughly $m\,g\,L_{\perp}$, where $L_{\perp}$ is the horizontal distance from the axis to the COG. A 0.2 kg mass error at 0.3 m arm gives a moment error of $0.2\times9.81\times0.3\approx0.59$ N·m. The same relative error in the COG distance produces the same relative error in the moment.

#### Inertia Uncertainty

Inertia is the least certain property from CAD alone, and its effect on the controller depends on speed and on the ratio of tool inertia to the robot's own link inertia. For small tools and moderate speed the controller is often insensitive to inertia errors, while for heavy or long tools at high acceleration it is not [Inference]. Conservative practice is to overestimate neither mass nor inertia, and to validate by motion test.

---

### Configuring the Robot Controller

A controller typically accepts a **load record** containing:

1. Mass $m$
2. COG position $(x,y,z)$ in the flange or tool frame
3. Inertia values, either as moments about the COG in tool-parallel axes, or as principal moments with an orientation of the principal axes

**Conventions vary by vendor and model**, including the reference frame (flange versus TCP versus user-defined tool frame), whether inertia is about the COG or about the flange origin, whether products of inertia are accepted, the units (often kg·m² or kg·mm² or kg·cm²), and the direction of the axes. Read the manufacturer's manual for the exact model, and do not assume that a record from one vendor transfers to another.

Operating practices:

- Define **separate load records** for each tool-payload state (empty, loaded, large part, small part) and switch the active record in the program at the instant of grasp and release.
- If the robot is rated by a load diagram (mass versus COG distance) and an inertia limit about the wrist axes, check all three against the rated envelope at each state.
- For collaborative applications, configure the payload in the safety-related settings per the system risk assessment, since collision-detection thresholds depend on it.
- Run a validation motion: check that F/T sensor readings are near zero after gravity compensation in several orientations, that path tracking does not degrade, and that protective stops do not trigger spuriously.

---

### Variable and Reconfigurable Tools

- **Moving gripper elements**: fingers, slides, and rotating jaws shift mass. Compute properties at the extremes of stroke (open and closed) and, if the controller uses a single record, choose the record that bounds the worst load.
- **Changing payloads**: each part type, and each fill state for tanks or magazines, needs its own record.
- **Tool changers**: compute properties for each tool, with and without the changer's tool-side and robot-side halves included according to where the controller's flange reference is defined.
- **Consumables**: weld wire, adhesive, and fluids change mass during a shift. Use the maximum, or update the record when the quantity changes significantly.
- **Dress pack**: cable and hose mass depends on routing. Treat the portion carried by the tool as a point mass and verify with weighing if it is significant.

---

### Python Implementation

**Example**

The following code reproduces the composite calculation above and provides a least-squares F/T load identification routine. Behavior may vary by NumPy version and numerical precision.

```python
import numpy as np

def skew(v):
    x, y, z = v
    return np.array([[0.0, -z,  y],
                     [ z, 0.0, -x],
                     [-y,  x, 0.0]])

def parallel_axis(I_cg, m, d):
    """Tensor about a point offset d from the COG, in the same axes."""
    d = np.asarray(d, dtype=float)
    return I_cg + m * (np.dot(d, d) * np.eye(3) - np.outer(d, d))

def box_inertia(m, a, b, c):
    """Block with side lengths a, b, c along x, y, z, about its own COG."""
    return np.diag([m * (b*b + c*c) / 12.0,
                    m * (a*a + c*c) / 12.0,
                    m * (a*a + b*b) / 12.0])

def cylinder_inertia(m, r, h):
    """Solid cylinder with axis along z, about its own COG."""
    ixy = m * (3*r*r + h*h) / 12.0
    return np.diag([ixy, ixy, 0.5 * m * r * r])

class Body:
    """Mass m, COG r in the flange frame, own tensor I_cg in the body frame,
    and R rotating body-frame vectors into the flange frame.
    A negative m represents a removed cavity."""
    def __init__(self, name, m, r, I_cg, R=None):
        R = np.eye(3) if R is None else np.asarray(R, dtype=float)
        self.name, self.m = name, float(m)
        self.r = np.asarray(r, dtype=float)
        self.I = R @ I_cg @ R.T

def compose(bodies):
    M = sum(b.m for b in bodies)
    r_cg = sum(b.m * b.r for b in bodies) / M
    I = sum(parallel_axis(b.I, b.m, b.r - r_cg) for b in bodies)
    return M, r_cg, I

rho_al, rho_st = 2700.0, 7850.0
m_adapter = rho_al * np.pi * 0.05**2 * 0.015
m_payload = rho_st * 0.050 * 0.040 * 0.060

bodies = [
    Body("adapter",  m_adapter, [0.0, 0.0, 0.0075], cylinder_inertia(m_adapter, 0.05, 0.015)),
    Body("gripper",  1.2,       [0.0, 0.0, 0.040],  box_inertia(1.2, 0.08, 0.06, 0.05)),
    Body("finger_L", 0.15,      [ 0.031, 0.0, 0.105], box_inertia(0.15, 0.012, 0.030, 0.080)),
    Body("finger_R", 0.15,      [-0.031, 0.0, 0.105], box_inertia(0.15, 0.012, 0.030, 0.080)),
    Body("payload",  m_payload, [0.004, 0.0, 0.115], box_inertia(m_payload, 0.050, 0.040, 0.060)),
]

M, r_cg, I_cg = compose(bodies)
w, V = np.linalg.eigh(I_cg)

np.set_printoptions(precision=3, suppress=False)
print(f"mass          : {M:.3f} kg")
print("r_cg [mm]     :", np.round(r_cg * 1000, 1))
print("I_cg [kg m^2] :\n", I_cg)
print("principal I   :", w)
print("triangle ok   :", w[0] + w[1] >= w[2])


def identify_load(R_list, f_list, t_list, g=9.81):
    """Least-squares mass, COG, and sensor biases from static F/T readings.
    R_list : rotations mapping sensor-frame vectors to the world frame
    f_list, t_list : measured force and torque in the sensor frame
    Unknown vector x = [m, f0(3), c(3) = m*r_cg, t0(3)]."""
    A, b = [], []
    for R, f, t in zip(R_list, f_list, t_list):
        gs = R.T @ np.array([0.0, 0.0, -g])          # gravity in sensor frame
        A.append(np.hstack([gs.reshape(3, 1), np.eye(3),
                            np.zeros((3, 3)), np.zeros((3, 3))]))
        b.append(f)
        A.append(np.hstack([np.zeros((3, 1)), np.zeros((3, 3)),
                            -skew(gs), np.eye(3)]))
        b.append(t)
    x, *_ = np.linalg.lstsq(np.vstack(A), np.hstack(b), rcond=None)
    m = x[0]
    return m, x[4:7] / m, x[1:4], x[7:10]   # mass, r_cg, force bias, torque bias
```

**Output** (representative, rounded; exact digits may vary slightly)



```
mass          : 2.760 kg
r_cg [mm]     : [ 1.4  0.  68.9]
I_cg [kg m^2] :
 [[ 5.999e-03  0.000e+00 -1.736e-04]
 [ 0.000e+00  6.629e-03  0.000e+00]
 [-1.736e-04  0.000e+00  2.044e-03]]
principal I   : [2.036e-03 6.007e-03 6.629e-03]
triangle ok   : True
```

The `identify_load` routine expects at least several poses with varied gravity directions. Check the sensor's sign convention and zero the sensor in a known state before collecting data.

---

### Common Pitfalls

- Omitting adapters, fasteners, cables, hoses, and sensors from the mass model.
- Reporting inertia about the CAD origin instead of the COG, or the reverse, relative to what the controller expects.
- Mixing products of inertia with tensor entries, which reverses the off-diagonal signs.
- Shifting an inertia tensor directly between two non-COG points instead of passing through the COG.
- Treating a payload as symmetric when its COG is offset.
- Using one load record for both empty and loaded states.
- Trusting vendor CAD geometry for mass instead of the stated mass.
- Unit mix-ups between kg·m², kg·cm², and kg·mm², which differ by factors of $10^{4}$ and $10^{6}$.
- Leaving a force sensor's bias unmodeled, so that mass and COG fits absorb the bias.
- Applying identification only in orientations that rotate about the gravity axis.
- Forgetting that the COG of the tool changes when fingers or slides move.

---

### Verification Checklist

1. Does the CAD or analytical total mass match the weighed mass within a justified tolerance?
2. Are all hardware, cables, and consumables included?
3. Are the output frame, the reference point (COG or origin), and the off-diagonal sign convention recorded and consistent with the controller?
4. Is the inertia tensor symmetric, positive definite, and does it satisfy the triangle inequalities?
5. Have all configurations (empty, loaded, open, closed, each payload) been computed?
6. Do the mass, COG distance, and wrist inertia stay inside the manufacturer's rated envelope for every configuration?
7. Does gravity compensation of the F/T sensor read near zero in several orientations?
8. Has a motion test confirmed that tracking and protective-stop behavior are acceptable?

---

### Conclusion

Mass property estimation turns a physical tool into the three data items that every downstream calculation needs: mass, COG, and inertia tensor. The composite-body method combined with the parallel axis theorem handles any assembly, CAD supplies a first estimate, weighing and pendulum tests confirm it, and force-sensor or joint-torque identification closes the loop on the real hardware. The largest errors normally come from omitted parts, wrong reference conventions, and failing to track the changes between configurations rather than from the integral formulas. A documented record per state, with a weighed-mass cross-check and an uncertainty budget, makes the data trustworthy.

**Related Topics**

- Payload and load-diagram verification for robot wrists
- Newton-Euler dynamics of end-effectors
- Statics and free body analysis of tooling loads
- Counterbalance and spring-assist design
- Lightweighting and topology optimization for tooling
- Force/torque sensor calibration and gravity compensation
- Robot dynamic parameter identification and excitation trajectories
- Tool changer mass budgeting and interface loads
- Vibration modes and natural frequency of cantilevered tooling