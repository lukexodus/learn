## Payload Identification and Load Data Configuration


### Overview

Payload identification is the process of determining the inertial parameters of everything mounted beyond the robot's mechanical interface (flange): the end-effector, adapter plates, tool changer, dress pack portions carried by the tool, sensors, and the grasped workpiece. Load data configuration is the act of entering those parameters into the robot controller so that its dynamic model, motion planner, and safety functions can use them.

The controller relies on the load data for:

- Computing feedforward torques (gravity compensation, inertial and Coriolis terms) in the servo loop
- Limiting acceleration and velocity so joint torque and reducer limits are not exceeded
- Detecting collisions by comparing expected and measured motor torque or current
- Enabling hand guiding, force control, and compliance behavior
- Supporting monitoring functions such as safe payload limits and force/power limiting in collaborative applications

Incorrect load data typically produces symptoms such as sagging or drifting of the arm at rest, tracking errors, vibration, false collision or overload faults, missed collision detection, degraded path accuracy, and accelerated wear of gearboxes.

**Key Points**

- Load data comprises mass, center of gravity (CoG), and inertia tensor, each expressed in a defined coordinate frame.
- Tool load (permanent) and workpiece load (variable) are configured separately on most controllers.
- Nameplate or CAD values are a starting point; measured identification validates them.
- Errors in mass and CoG dominate the effect on gravity compensation; inertia errors mostly affect dynamic performance and collision sensitivity.
- Exact parameter names, sign conventions, and workflows vary by manufacturer and firmware version.

### Foundational Concepts

#### Inertial Parameters of a Rigid Payload

A rigid body attached at the flange has 10 standard inertial parameters:

| Parameter group | Symbol | Count | Meaning |
| --- | --- | --- | --- |
| Mass | $m$ | 1 | Total mass of the attached body |
| First moment (mass-weighted CoG) | $\mathbf{h} = m\,\mathbf{c}$ | 3 | Position of CoG $\mathbf{c}$ in the flange or tool frame |
| Inertia tensor about the origin | $I_{xx}, I_{yy}, I_{zz}, I_{xy}, I_{xz}, I_{yz}$ | 6 | Rotational inertia (symmetric matrix) |

The inertia tensor about the CoG expressed in a frame $\{C\}$ aligned with the reference frame is:

$$\mathbf{I}_C = \begin{bmatrix} I_{xx} & -I_{xy} & -I_{xz} \\ -I_{xy} & I_{yy} & -I_{yz} \\ -I_{xz} & -I_{yz} & I_{zz} \end{bmatrix}$$

Note that products of inertia sign conventions differ among vendors and textbooks (some store $I_{xy}$, others store $-I_{xy}$). The controller documentation must be consulted.

#### Parallel Axis Theorem

CAD packages usually report inertia about the CoG. Controllers may expect inertia about the CoG or about the flange origin, depending on the brand. To shift from the CoG to a point displaced by vector $\mathbf{c} = [c_x, c_y, c_z]^T$:

$$\mathbf{I}_O = \mathbf{I}_C + m\left(\lVert \mathbf{c} \rVert^2 \mathbf{E}_3 - \mathbf{c}\mathbf{c}^T\right)$$

where $\mathbf{E}_3$ is the $3\times 3$ identity matrix.

#### Payload Effect on Joint Dynamics

The manipulator equation with a payload is:

$$\boldsymbol{\tau} = \mathbf{M}(\mathbf{q})\ddot{\mathbf{q}} + \mathbf{C}(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + \mathbf{g}(\mathbf{q}) + \mathbf{f}(\dot{\mathbf{q}})$$

The payload contributes to $\mathbf{M}$, $\mathbf{C}$, and $\mathbf{g}$. The gravity term contribution of a payload with mass $m$ at position $\mathbf{p}_c(\mathbf{q})$ in the base frame is:

$$\mathbf{g}_{payload}(\mathbf{q}) = -J_{v,c}(\mathbf{q})^T\, m\,\mathbf{g}_0$$

where $J_{v,c}$ is the translational Jacobian at the payload CoG and $\mathbf{g}_0$ is the gravity vector. A mass error $\Delta m$ produces a gravity torque error of $J_{v,c}^T\,\Delta m\,\mathbf{g}_0$, and a CoG error $\Delta \mathbf{c}$ produces a torque error proportional to $m$ times the change in $J_{v,c}$ arm length.

#### Wrench at the Flange

A payload with acceleration $\mathbf{a}$ and angular velocity $\boldsymbol{\omega}$, angular acceleration $\boldsymbol{\alpha}$ produces the wrench on the flange (Newton–Euler):

$$\mathbf{f} = m(\mathbf{a} - \mathbf{g}_0) \qquad \boldsymbol{\eta} = \mathbf{I}_C\boldsymbol{\alpha} + \boldsymbol{\omega}\times(\mathbf{I}_C\boldsymbol{\omega}) + \mathbf{c}\times\mathbf{f}$$

This is the basis for both identification from force/torque data and for gravity compensation of wrist-mounted force/torque sensors.

### Sources of Load Data

| Source | Advantages | Limitations |
| --- | --- | --- |
| Manufacturer datasheet | Quick, reliable for catalog tools | Excludes adapters, cables, custom fingers |
| CAD mass properties | Full geometry, CoG, and inertia available before build | Depends on material density assumptions; omits fasteners, wiring, fluids |
| Physical weighing and balancing | Accurate mass; CoG by suspension or knife-edge methods | Inertia is harder to measure manually |
| Trapezoidal pendulum or torsional pendulum test | Measures inertia experimentally | Requires a fixture; time consuming |
| Controller built-in identification routine | Fast, in situ, includes real cabling and mounting | Accuracy depends on excitation motion and friction model |
| External F/T sensor identification | Direct measurement of static and dynamic wrench | Requires a sensor and proper frame calibration |

**Recommended practice:** use CAD or datasheet values to initialize, then verify against identification to catch omissions.

### Load Data Configuration in Practice

#### Tool Load vs. Workpiece Load

Most industrial controllers maintain two independent load definitions:

1. **Tool load (permanent):** end-effector plus adapters, defined once per tool and linked to a tool frame. Active whenever that tool is selected.
2. **Payload / workpiece load (variable):** parts picked and released. Activated after grasp and deactivated (or switched to a lighter load) after release.

Switching the load data at the correct instant matters: it should coincide with the moment the part becomes rigidly held (after gripper closure and vacuum build-up) and be reverted immediately after release. Switching too early or too late produces transient errors or nuisance collision stops.

#### Reference Frames

- **Mass and CoG** are typically specified relative to the flange frame or the tool frame; the controller documents which.
- The inertia tensor axes are usually aligned with the same frame; some controllers instead use principal axes with additional rotation parameters.
- Changing the TCP definition without updating a CoG that is expressed in the tool frame silently shifts the CoG in the flange frame.

#### Typical Parameter Set

A generic load definition contains:

| Field | Unit | Note |
| --- | --- | --- |
| Mass $m$ | kg | Include gripper body, fingers, adapter, and dress-pack share |
| CoG $c_x, c_y, c_z$ | mm or m | Relative to the specified reference frame |
| Inertia $I_{xx}, I_{yy}, I_{zz}$ (and products if supported) | kg·m² | Convention-dependent |
| Optional CoG orientation | deg or quaternion | Principal axes alignment |

**Example**

A generic, vendor-neutral load data record expressed as configuration data:

```yaml
tool_load:
  name: "vacuum_gripper_A"
  reference_frame: "flange"
  mass_kg: 2.35                 # gripper + adapter plate + bracket
  cog_m: [0.004, -0.002, 0.071] # measured from flange origin
  inertia_kgm2:                 # about CoG, axes parallel to flange frame
    Ixx: 0.0041
    Iyy: 0.0043
    Izz: 0.0012
    Ixy: 0.0
    Ixz: 0.0002
    Iyz: 0.0
workpiece_load:
  name: "part_bracket_small"
  reference_frame: "tool"
  mass_kg: 0.85
  cog_m: [0.0, 0.0, 0.045]      # relative to TCP
  inertia_kgm2: {Ixx: 0.0006, Iyy: 0.0006, Izz: 0.0002, Ixy: 0.0, Ixz: 0.0, Iyz: 0.0}
```

**Output**

The values above are illustrative only. When loaded into a controller, the effective combined load seen at the flange is the mass-weighted composition of the two entries, and exact behavior depends on the controller's handling of the tool and workpiece loads.

#### Combining Multiple Bodies

To merge several bodies into a single equivalent load (for example, gripper body, fingers, sensor, and adapter):

$$m_{tot} = \sum_i m_i \qquad \mathbf{c}_{tot} = \frac{1}{m_{tot}}\sum_i m_i\,\mathbf{c}_i$$



$$\mathbf{I}_{tot,C} = \sum_i \left[\mathbf{I}_{i,C_i} + m_i\left(\lVert \mathbf{d}_i \rVert^2 \mathbf{E}_3 - \mathbf{d}_i\mathbf{d}_i^T\right)\right], \qquad \mathbf{d}_i = \mathbf{c}_i - \mathbf{c}_{tot}$$

All $\mathbf{I}_{i,C_i}$ must first be expressed in a common orientation (rotated into the same reference frame) before summation.

```python
import numpy as np

def combine_loads(bodies):
    """bodies: list of dicts with m, c (3,), I_c (3x3 about own CoG, common orientation)."""
    m_tot = sum(b["m"] for b in bodies)
    c_tot = sum(b["m"] * np.asarray(b["c"]) for b in bodies) / m_tot
    I_tot = np.zeros((3, 3))
    for b in bodies:
        d = np.asarray(b["c"]) - c_tot
        I_tot += b["I_c"] + b["m"] * (d @ d * np.eye(3) - np.outer(d, d))
    return m_tot, c_tot, I_tot
```

### Payload Identification Methods

#### Static Identification (Mass and CoG)

Gravity torque at each joint depends linearly on $m$ and $m\mathbf{c}$. By holding the robot stationary in several orientations of the wrist and measuring joint torques (from motor currents) or flange forces (from an F/T sensor), the parameters are found by least squares.

For a wrist-mounted F/T sensor with force $\mathbf{f}_s$ and torque $\boldsymbol{\eta}_s$ measured in the sensor frame, and gravity direction $\hat{\mathbf{g}}_s$ expressed in that frame for each pose:

$$\mathbf{f}_s = m\,g\,\hat{\mathbf{g}}_s + \mathbf{f}_0 \qquad \boldsymbol{\eta}_s = m\,\mathbf{c}\times g\,\hat{\mathbf{g}}_s + \boldsymbol{\eta}_0$$

where $\mathbf{f}_0$ and $\boldsymbol{\eta}_0$ are sensor biases. Stacking poses gives a linear system in the unknown vector $\boldsymbol{\theta} = [m,\; m c_x,\; m c_y,\; m c_z,\; \mathbf{f}_0,\; \boldsymbol{\eta}_0]^T$, solved by ordinary least squares. Poses should span diverse orientations so the regressor matrix is well conditioned.

#### Dynamic Identification (Inertia)

To identify the inertia tensor, the robot executes excitation trajectories with significant angular velocity and acceleration of the wrist, and the measured wrench (or joint torque) is regressed on the Newton–Euler regressor. The identification is linear in the standard inertial parameters:

$$\boldsymbol{\tau} = \mathbf{Y}(\mathbf{q},\dot{\mathbf{q}},\ddot{\mathbf{q}})\,\boldsymbol{\pi}$$

where $\mathbf{Y}$ is the regressor matrix and $\boldsymbol{\pi}$ is the vector of the 10 payload inertial parameters (plus friction terms if not pre-identified). Excitation trajectories are often designed by minimizing the condition number of $\mathbf{Y}$ over the trajectory.

#### Physical-Consistency Constraints

Raw least-squares results can violate physics (negative mass, non-positive-definite inertia). Physically consistent identification enforces:

$$m > 0, \qquad \mathbf{I}_C \succ 0, \qquad \text{triangle inequalities: } I_{xx} + I_{yy} \ge I_{zz},\ \text{etc.}$$

using constrained optimization (for example, convex formulations with linear matrix inequalities on the pseudo-inertia matrix).

#### Controller-Built-In Identification

Many controllers offer an automated routine: the robot moves the wrist through a prescribed set of poses with the tool attached, records joint torque or current, and returns mass, CoG, and sometimes inertia. Typical requirements:

- Robot mounted and calibrated in its final installation orientation (floor, wall, ceiling)
- Axes unobstructed with a safe clearing area
- Lubrication warmed up (some controllers require warm-up cycles to stabilize friction)
- The tool at its final assembly state, including dress pack

Results are highly dependent on the quality of the joint friction model and torque estimation, so the procedure and achieved accuracy vary by manufacturer. [Inference] Accuracy of built-in routines is generally better for mass and CoG than for inertia.

#### Identification with an External Force/Torque Sensor

If a F/T sensor sits between the flange and the tool, its own gravity load compensation is a form of payload identification. After identification, the compensated reading should be near zero in free space at any orientation, which serves as a validation test.

### Workflow

```mermaid
flowchart TD
    A[Assemble final tool configuration] --> B[Collect initial data: datasheet and CAD mass properties]
    B --> C[Combine bodies into total mass, CoG, inertia]
    C --> D[Enter tool load data in controller]
    D --> E[Run controller identification or F/T-based identification]
    E --> F{Deviation from CAD within tolerance?}
    F -- No --> G[Investigate: missing components, cable drag, wrong frame or units]
    G --> C
    F -- Yes --> H[Adopt identified or verified values]
    H --> I[Define workpiece load sets per part type]
    I --> J[Program load switching at grasp and release]
    J --> K[Validation: hold pose drift, path tracking, collision threshold test]
    K --> L{Pass?}
    L -- No --> G
    L -- Yes --> M[Document and version-control load data]
```

### Illustrative Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="sans-serif" font-size="12">
<title>Payload Frames, CoG, and Load Data Reference (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold">Payload Frames, CoG, and Load Data Reference (svg_diagram)</text>

<rect x="270" y="50" width="100" height="36" fill="#8ab" stroke="#246" />
<text x="320" y="73" text-anchor="middle">Wrist</text>
<rect x="285" y="86" width="70" height="10" fill="#79a" stroke="#246" />
<text x="380" y="95">Flange {F}</text>

<rect x="290" y="96" width="60" height="24" fill="#bcd" stroke="#246" />
<text x="320" y="112" text-anchor="middle" font-size="11">Adapter</text>
<rect x="270" y="120" width="100" height="60" fill="#6a9" stroke="#264" />
<text x="320" y="154" text-anchor="middle">Gripper body</text>

<rect x="272" y="180" width="14" height="60" fill="#5a8" stroke="#264" />
<rect x="354" y="180" width="14" height="60" fill="#5a8" stroke="#264" />

<rect x="292" y="205" width="56" height="34" fill="#fc6" stroke="#963" />
<text x="320" y="226" text-anchor="middle" font-size="11">Workpiece</text>

<circle cx="320" cy="145" r="5" fill="#c33" />
<line x1="320" y1="145" x2="470" y2="130" stroke="#c33" />
<text x="475" y="130" fill="#c33">Tool CoG (m_t, c_t, I_t)</text>

<circle cx="320" cy="222" r="5" fill="#36c" />
<line x1="320" y1="222" x2="470" y2="250" stroke="#36c" />
<text x="475" y="254" fill="#36c">Workpiece CoG (m_w, c_w, I_w)</text>

<circle cx="320" cy="240" r="4" fill="#000" />
<text x="180" y="262">TCP {T}</text>
<line x1="222" y1="258" x2="316" y2="242" stroke="#000" />

<line x1="250" y1="96" x2="250" y2="145" stroke="#333" marker-start="url(#h)" marker-end="url(#h)" />
<text x="120" y="124">c_z (CoG offset from {F})</text>

<text x="320" y="305" text-anchor="middle">Load data are referenced to {F} or {T} as defined by the controller</text>

</svg>

### Validation and Verification Tests

1. **Static hold test:** command the arm to hold several wrist orientations with brakes disengaged (or servos enabled). Look for slow sag or torque bias; large drift indicates mass or CoG error.
2. **Gravity compensation test (hand guiding):** the tool should float neutrally in any orientation without pulling up or down.
3. **F/T zero check:** with a wrist F/T sensor, the gravity-compensated wrench should read close to zero across orientations.
4. **Path tracking test:** compare commanded and actual TCP paths at high acceleration; error growth with speed indicates inertia or CoG error.
5. **Collision detection sensitivity test:** apply a known contact force and confirm the stop threshold is triggered at the expected level, with no false trips at maximum programmed acceleration.
6. **Repeat with the heaviest workpiece** to verify the configured load stays within the robot's rated payload and moment limits at the farthest reach.

### Payload Limits and Load Diagrams

Every robot has a rated payload, but the allowable mass depends on the CoG offset from the flange and on the wrist axis inertia limits. Manufacturers publish **load diagrams** (permissible payload versus CoG distance, often in two axes) and **maximum moments of inertia** for the wrist axes.

A simplified check of the static moment at the flange:

$$M_{static} = m_{tot}\,g\,\lVert \mathbf{c}_{\perp} \rVert$$

where $\mathbf{c}_{\perp}$ is the CoG offset component perpendicular to the gravity-carrying axis. This value should stay below the wrist's rated static moment, and the total inertia about each wrist axis should stay below the published limit. These limits and exact formulas come from the robot manufacturer's documentation.

**Design consequences:**

- Long fingers and large vacuum arrays increase CoG offset and inertia much faster than mass alone.
- Wall or ceiling mounting changes the direction of gravity relative to the base, which changes the gravity model and must be configured in the controller.
- Payload above the rated value can be operated only with reduced speed and acceleration, and often violates the manufacturer's warranty conditions unless approved.

### Special Cases

**Variable and non-rigid payloads.**

- Liquids in containers slosh; the effective CoG and inertia change dynamically. [Inference] Using a conservative rigid-body approximation and reduced acceleration is a common mitigation.
- Flexible or deformable parts (fabrics, cables, bags) do not satisfy rigid-body assumptions, so identification is unreliable.
- Parts with uncertain mass (bulk picking) should be configured with an upper-bound load or a load selected from a measured weight.

**Tool changers and multiple tools.**

- Each tool needs its own load entry, and the controller must switch it in sync with the tool change.
- The changer's master side is part of the permanent load; the tool side is part of each tool's load.

**Dress pack and cabling.**

- Hoses and cables add static mass and a pose-dependent pull. Include the portion they load onto the tool and check identification with the dress pack installed.

**Payload on external axes and positioners.**

- Positioners and linear tracks require their own load data (mass and inertia of fixture plus part) with respect to the positioner axis.

**Collaborative robots.**

- Payload data affects the collision and force limiting logic directly, so under-specified loads can lead to safety function failure. Safety-rated payload configuration usually requires a checksum-protected parameter set or a formal confirmation step.

### Common Pitfalls

- **Forgetting adapter plates, tool changer halves, and sensors** in the tool mass.
- **Frame confusion:** entering CoG in the tool frame when the controller expects the flange frame, or vice versa.
- **Unit mismatches:** grams versus kilograms, millimeters versus meters, $\mathrm{kg\,mm^2}$ versus $\mathrm{kg\,m^2}$.
- **Inertia about the wrong point:** CAD reports about the CoG or origin depending on settings; applying the parallel axis theorem twice or not at all.
- **Sign convention of products of inertia** differing between the CAD output and the controller.
- **Not updating load data after a tool modification** (new fingers, longer bracket, added sensor).
- **Late or early load switching** relative to gripper closure or vacuum build-up.
- **Identification performed at the wrong mounting angle** or with an unwarmed robot, biasing results through friction.
- **Assuming zero inertia** for small tools; on high-acceleration wrist motions this can still degrade tracking.
- **Trusting an identification result without validation**, especially when the result differs noticeably from CAD.

### Documentation and Configuration Management

Store the following per tool and per workpiece class in version control alongside the cell program:

- Load name, mass, CoG, inertia, reference frame, and units
- Source (CAD revision, weighing, identification run date) and estimated uncertainty
- Mounting orientation of the robot at identification
- Validation test results
- Linked tool frame (TCP) definition revision

### Conclusion

Correct payload identification and load data configuration ensure the controller's dynamic model reflects the actual tool and workpiece. Practical accuracy comes from combining CAD or datasheet initialization, measured or identified verification, correct frame and unit handling, timely load switching, and validation tests. Exact procedures, parameter conventions, and achievable accuracy depend on the robot manufacturer and controller version, so vendor documentation should govern final configuration.

### Related Topics

- Tool center point (TCP) definition and calibration
- Robot dynamic modeling: Newton–Euler and Lagrangian formulations
- Friction modeling and identification for joint torque estimation
- Excitation trajectory design for parameter identification
- Force/torque sensor calibration and gravity compensation
- Collision detection and force limiting in collaborative robots
- Payload and moment-of-inertia limits from manufacturer load diagrams
- Tool changer design and load handling across multiple tools
- Vibration and resonance effects of tool inertia at the wrist
- Safety-rated parameter configuration and checksum management