## Degrees of Freedom and Kinematic Structures of Hands


### Overview

The **kinematic structure** of a robotic hand is the arrangement of rigid links and joints that determines which fingertip and palm motions are geometrically possible. The **degrees of freedom (DoF)** of a hand are the number of independent parameters needed to specify its configuration. Two distinct quantities must be kept separate:

- **Joint DoF (mobility):** the number of independently movable joints in the mechanism.
- **Actuated DoF (control DoF):** the number of independent actuators. In underactuated hands this is smaller than the joint DoF; in redundantly driven tendon systems the actuator count can exceed the joint DoF.

Hand kinematics feeds directly into workspace analysis, grasp planning, in-hand manipulation capability, and control design. This reference covers DoF counting, human hand kinematic models, robotic hand topologies, joint types, coupling and underactuation, forward and differential kinematics, workspace, manipulability, closed-chain grasp kinematics, and design evaluation.

### Degrees of Freedom Fundamentals

#### Rigid Body and Joint Constraints

A free rigid body in 3D space has 6 DoF (3 translations, 3 rotations). A joint of type $j$ with $f_j$ degrees of freedom removes $6 - f_j$ degrees of freedom from the relative motion of the two links it connects.

| Joint type | Symbol | DoF $f$ | Constraints removed (3D) | Hand usage |
| --- | --- | --- | --- | --- |
| Revolute | R | 1 | 5 | Finger flexion (PIP, DIP) |
| Prismatic | P | 1 | 5 | Linear-actuated finger slides, some thumb stages |
| Universal | U | 2 | 4 | MCP (flexion + abduction), thumb CMC |
| Spherical | S | 3 | 3 | Rare; ball-and-socket approximations of CMC or wrist |
| Cylindrical | C | 2 | 4 | Uncommon |
| Planar | E | 3 | 3 | Uncommon |
| Flexure (compliant) | – | 1+ (approximate) | Approximate | Compliant hinges in soft or 3D-printed fingers |

#### Grübler–Kutzbach Mobility Criterion

For a mechanism with $N$ links (including the fixed base), $J$ joints, and joint freedoms $f_j$, the spatial mobility $M$ is:

$$M = 6(N - 1 - J) + \sum_{j=1}^{J} f_j$$

For planar mechanisms (motion restricted to a plane, common for finger flexion chains):

$$M = 3(N - 1 - J) + \sum_{j=1}^{J} f_j$$

**Example: serial 3-link planar finger.** Base + 3 phalanges gives $N = 4$; 3 revolute joints gives $J = 3$, $f_j = 1$ each:

$$M = 3(4 - 1 - 3) + 3 = 3$$

**Example: four-bar coupled finger phalanx pair.** A four-bar loop has $N = 4$, $J = 4$ revolute joints:

$$M = 3(4 - 1 - 4) + 4 = 1$$

The loop reduces the mobility, which is how linkage-coupled fingers achieve a single-input, multi-joint motion.

**Caveat:** The Grübler–Kutzbach criterion gives the generic mobility. Special geometries (parallel axes, overconstrained linkages) can have actual mobility different from the formula prediction, so results should be verified by rank analysis of the constraint Jacobian.

#### Hand-Level DoF Accounting

For a hand with $n_f$ fingers, where finger $i$ has $n_i$ joints, the total joint DoF (excluding wrist and arm) is:

$$D_{joint} = \sum_{i=1}^{n_f} n_i$$

The number of independent DoF that the hand can impose on a grasped object is bounded by the **hand–object system mobility**. For a grasped object in 3D with $k$ contacts, the internal mobility is:

$$M_{grasp} = D_{joint} + 6 - \sum_{c=1}^{k} \text{(constraints per contact)}$$

where each frictional point contact (no slip) typically imposes 3 constraints (hard finger) or 4 (soft finger with torsional friction). This reasoning is used to determine how many joints are required to achieve full in-hand manipulability.

### Human Hand Kinematic Model

#### Anatomical Structure

The human hand comprises 27 bones (8 carpals, 5 metacarpals, 14 phalanges). The four fingers each have three phalanges (proximal, middle, distal), and the thumb has two phalanges plus a highly mobile first metacarpal.

#### Joint DoF Table

| Digit | Joint | Type (biomechanical) | Typical modeled DoF | Motion axes |
| --- | --- | --- | --- | --- |
| Index, Middle, Ring, Little | MCP | Condyloid (ellipsoid) | 2 | Flexion/extension; abduction/adduction |
|  | PIP | Hinge | 1 | Flexion/extension |
|  | DIP | Hinge | 1 | Flexion/extension |
| Thumb | CMC (trapeziometacarpal) | Saddle | 2 (some models add axial rotation as a coupled or passive 3rd) | Flexion/extension; abduction/adduction (opposition emerges from coupling) |
|  | MCP | Condyloid/hinge | 1 or 2 | Flexion/extension (± small abduction) |
|  | IP | Hinge | 1 | Flexion/extension |

#### Common Counting Conventions

| Model | Digit DoF | Wrist | Total | Notes |
| --- | --- | --- | --- | --- |
| 4 DoF per finger + 5 thumb | 21 | 6 (free-floating base) | 27 | Most cited "27-DoF hand" model |
| 4 DoF per finger + 4 thumb | 20 | 6 | 26 | Thumb MCP as 1 DoF |
| Kinematic model with palm arch | 21+ | 6 | 27+ | Adds ring and little finger CMC (~1 DoF each) |
| Simplified (DIP coupled to PIP) | 15–16 effective | 6 | ~21–22 | Reflects natural coupling |

Counts depend on modeling assumptions (for example, whether ring and little finger CMC joints and thumb axial rotation are included). Treat the numbers as conventions rather than absolute anatomical facts.

#### Natural Coupling and Constraints

- **Intra-finger coupling:** DIP flexion is approximately proportional to PIP flexion in unloaded free motion. A commonly used approximation is:

$$\theta_{DIP} \approx \tfrac{2}{3}\,\theta_{PIP}$$

Individual variation and loaded conditions cause deviations.

- **Inter-finger coupling (enslaving):** Flexing one finger tends to induce motion in neighbors, especially ring and little fingers, due to shared tendons and muscle bellies (flexor digitorum profundus common muscle belly and intertendinous connections).
- **Joint limits:** Typical ranges of motion (approximate, population dependent): MCP flexion ≈ 0–90°, PIP flexion ≈ 0–110°, DIP flexion ≈ 0–80°, MCP abduction ≈ ±20–30°.

#### Postural Synergies

Principal component analysis of human grasping postures (Santello et al., 1998) showed that a small number of components, commonly reported as the first two, capture the majority (often cited as above 80%) of posture variance across a wide object set. This implies the effective control dimension of the hand during grasping is much lower than its joint DoF, motivating underactuated and synergy-based robotic hand designs.

### Serial Finger Kinematics

#### Planar Finger Model

For a planar finger with three flexion joints ($\theta_1, \theta_2, \theta_3$) and link lengths ($l_1, l_2, l_3$), the fingertip position is:

$$x = l_1\cos\theta_1 + l_2\cos(\theta_1+\theta_2) + l_3\cos(\theta_1+\theta_2+\theta_3)$$



$$y = l_1\sin\theta_1 + l_2\sin(\theta_1+\theta_2) + l_3\sin(\theta_1+\theta_2+\theta_3)$$

The fingertip orientation in the plane is $\phi = \theta_1 + \theta_2 + \theta_3$. The task space $(x, y, \phi)$ is 3-dimensional, so a 3-joint planar finger is **non-redundant** with respect to full planar pose, but is **redundant** (1 degree of redundancy) for fingertip position only $(x, y)$.

With coupling $\theta_3 = k\,\theta_2$, the finger becomes a 2-DoF mechanism, reducing its position redundancy but restricting its reachable orientation.

#### Denavit–Hartenberg Parameterization

Each finger is a serial chain from the palm frame. Using the standard DH convention, the transform between consecutive links is:

$${}^{i-1}\mathbf{T}_{i} =
\begin{bmatrix}
\cos\theta_i & -\sin\theta_i\cos\alpha_i & \sin\theta_i\sin\alpha_i & a_i\cos\theta_i \\
\sin\theta_i & \cos\theta_i\cos\alpha_i & -\cos\theta_i\sin\alpha_i & a_i\sin\theta_i \\
0 & \sin\alpha_i & \cos\alpha_i & d_i \\
0 & 0 & 0 & 1
\end{bmatrix}$$

The full fingertip pose relative to the palm frame:

$${}^{0}\mathbf{T}_{n} = {}^{\text{palm}}\mathbf{T}_{\text{base}} \prod_{i=1}^{n} {}^{i-1}\mathbf{T}_{i}$$

**Illustrative 4-DoF finger DH table** (MCP modeled as two intersecting orthogonal revolute axes):

| Joint $i$ | Description | $\theta_i$ | $d_i$ | $a_i$ | $\alpha_i$ |
| --- | --- | --- | --- | --- | --- |
| 1 | MCP abduction/adduction | $q_1$ | 0 | 0 | $+90°$ |
| 2 | MCP flexion | $q_2$ | 0 | $l_1$ | 0 |
| 3 | PIP flexion | $q_3$ | 0 | $l_2$ | 0 |
| 4 | DIP flexion | $q_4$ | 0 | $l_3$ | 0 |

Link lengths $l_1, l_2, l_3$ are design parameters; they should be taken from the target hand's geometry.

#### Python Implementation of Forward Kinematics

```python
import numpy as np

def dh(theta, d, a, alpha):
    ct, st = np.cos(theta), np.sin(theta)
    ca, sa = np.cos(alpha), np.sin(alpha)
    return np.array([
        [ct, -st*ca,  st*sa, a*ct],
        [st,  ct*ca, -ct*sa, a*st],
        [0.0,    sa,     ca,    d],
        [0.0,   0.0,    0.0,  1.0],
    ])

def finger_fk(q, l):
    """4-DoF finger: q=[q1..q4] (rad), l=[l1,l2,l3] (m). Returns list of frame origins and tip pose."""
    params = [
        (q[0], 0.0, 0.0,  np.pi/2),
        (q[1], 0.0, l[0], 0.0),
        (q[2], 0.0, l[1], 0.0),
        (q[3], 0.0, l[2], 0.0),
    ]
    T = np.eye(4)
    origins = [T[:3, 3].copy()]
    for p in params:
        T = T @ dh(*p)
        origins.append(T[:3, 3].copy())
    return origins, T

q = np.deg2rad([5, 40, 50, 25])
l = [0.045, 0.025, 0.018]
origins, T_tip = finger_fk(q, l)
print("Fingertip position [m]:", T_tip[:3, 3])
```

**Output** (values depend on the chosen configuration):

```plaintext
Fingertip position [m]: [ ... ]
```

### Differential Kinematics

#### Finger Jacobian

The **geometric Jacobian** $\mathbf{J}(\mathbf{q}) \in \mathbb{R}^{6 \times n}$ maps joint velocities to the fingertip twist. For position-only tasks, the linear velocity part $\mathbf{J}_v \in \mathbb{R}^{3 \times n}$ is used:

$$\dot{\mathbf{x}} = \mathbf{J}_v(\mathbf{q})\,\dot{\mathbf{q}}$$

For revolute joint $i$ with axis $\mathbf{z}_{i-1}$ through origin $\mathbf{o}_{i-1}$ and tip position $\mathbf{p}$:

$$\mathbf{J}_{v,i} = \mathbf{z}_{i-1} \times (\mathbf{p} - \mathbf{o}_{i-1}), \qquad \mathbf{J}_{\omega,i} = \mathbf{z}_{i-1}$$

**Static force mapping (virtual work principle):**

$$\boldsymbol{\tau} = \mathbf{J}_v^{T}(\mathbf{q})\,\mathbf{F}_{tip}$$

#### Hand Jacobian

For a hand with $k$ contacts, the **hand Jacobian** $\mathbf{J}_h$ stacks the contact-point Jacobians (expressed in contact frames) and maps the full joint velocity vector to contact-point velocities:

$$\dot{\mathbf{x}}_c = \mathbf{J}_h\,\dot{\mathbf{q}}, \qquad \boldsymbol{\tau} = \mathbf{J}_h^{T}\,\mathbf{f}_c$$

where $\mathbf{J}_h$ is block-diagonal in the finger Jacobians when each finger contacts once and fingers are kinematically independent.

#### Singularities

A configuration is **singular** when $\mathrm{rank}(\mathbf{J}) < \min(m, n)$, where $m$ is the task dimension. For a finger:

- **Fully extended finger:** all joint axes are parallel and the tip lies on the line through them, so motion along the finger axis is impossible.
- **Fully flexed or folded finger:** similar loss of motion in another direction.
- **Alignment of the MCP abduction axis with the flexion plane** in certain poses can create coupling singularities.

The **Yoshikawa manipulability measure** quantifies proximity to singularity:

$$w(\mathbf{q}) = \sqrt{\det\!\left(\mathbf{J}_v\mathbf{J}_v^{T}\right)} = \prod_i \sigma_i$$

where $\sigma_i$ are the singular values of $\mathbf{J}_v$. The **condition number** $\kappa = \sigma_{max}/\sigma_{min}$ measures directional isotropy; values near 1 indicate uniform motion capability and values tending to infinity signal singularity.

### Kinematic Topologies of Robotic Hands

#### Classification by Architecture

| Topology | Structure | Description | Advantages | Disadvantages |
| --- | --- | --- | --- | --- |
| Serial-chain fingers, fully actuated | Open chains from palm | Each joint independently driven | Maximum dexterity, independent control | Mass, cost, wiring, control complexity |
| Coupled serial fingers | Open chain plus coupling constraints | Joints driven by shared input via fixed ratio | Fewer actuators, reduced control burden | No independent joint control |
| Closed-chain (linkage) fingers | Four-bar or multi-bar loops | Single input drives multiple phalanges through linkage | Robust, stiff, low backlash | Fixed motion profile, added links |
| Underactuated adaptive fingers | Springs, differentials, or floating pulleys | Fingers conform to objects with few actuators | Adaptive, robust to uncertainty | Limited in-hand manipulation, less predictable posture |
| Tendon-driven fingers | Open chain, remote actuators via tendons | Antagonistic or single-acting tendons plus return springs | Slim hand, remote actuation | Friction, elasticity, coupling between tendons and joints |
| Parallel-mechanism fingers | Multiple loops from palm | Delta or Stewart-like fingertip positioning | High stiffness, precision | Small workspace, complex |
| Continuum / soft fingers | Continuously deformable | Curvature-based deformation | Compliance, safety | Difficult modeling and precise control |

#### Palm and Finger Arrangement

Beyond the fingers themselves, the **palm topology** strongly influences grasp capability:

- **Finger count:** Two-finger (parallel-jaw-like), three-finger (tripod), four-finger, and five-finger arrangements. Three fingers are the minimum for a frictional stable 3D force-closure precision grasp in many cases.
- **Finger placement:** Fingers may be placed in parallel (human-like row), radially (three-finger symmetric hands), or opposed.
- **Thumb opposition axis:** The thumb base is rotated relative to the palm plane so that its fingertip workspace intersects those of the other fingers.
- **Palm DoF:** Some hands provide actuated or passive palm articulation (metacarpal arch, finger-base rotation for reconfigurable grasp modes, as in the Barrett hand's coupled finger-spread).

#### Reconfigurable Palm Example

Hands such as the Barrett hand use a shared spread axis to switch between different finger arrangements (for example, parallel pinch vs. radial power grasp) with one added actuator, trading additional grasp modes for a small increase in mechanism complexity.

### Thumb Kinematics

The thumb is the most kinematically complex digit and often determines overall hand utility.

#### Opposition Modeling

The trapeziometacarpal (CMC) joint is anatomically a saddle joint with two principal rotation axes that are non-intersecting and non-orthogonal. Robotic implementations approximate it using:

| CMC implementation | DoF | Notes |
| --- | --- | --- |
| Two orthogonal intersecting revolute axes (universal joint) | 2 | Common, simple; approximates the workspace |
| Two skew, non-orthogonal axes | 2 | Better anatomical match to the saddle joint |
| Spherical joint (3 revolute axes) | 3 | Adds axial rotation for improved opposition workspace |
| Fixed-rotation base plus one flexion axis | 1–2 | Simplified prosthetic/low-cost hands |

#### Opposition Workspace

The thumb must reach fingertip locations across the other fingers. Design checks include:

1. Sample thumb joint space, computing tip positions to obtain a point cloud $\mathcal{W}_T$.
2. Sample each finger to obtain $\mathcal{W}_i$.
3. Evaluate the intersection volume $\mathcal{W}_T \cap \mathcal{W}_i$ (or proximity between clouds).
4. Optimize the thumb base position and orientation to maximize the shared volume.

The **Kapandji test** provides a clinical and robotics-adopted 0–10 scale for thumb opposition based on contact with defined landmarks on the fingers and palm.

### Joint Coupling and Underactuation

#### Kinematic Coupling Models

Coupling can be represented by a linear map from actuated inputs $\mathbf{u} \in \mathbb{R}^{m}$ to joint coordinates $\mathbf{q} \in \mathbb{R}^{n}$ with $m < n$:

$$\mathbf{q} = \mathbf{q}_0 + \mathbf{S}\,\mathbf{u}$$

where $\mathbf{S} \in \mathbb{R}^{n \times m}$ is the **synergy** or **coupling matrix**.

**Example: 1-input, 3-joint coupled finger:**

$$\begin{bmatrix} q_2 \\ q_3 \\ q_4 \end{bmatrix} =
\begin{bmatrix} 1 \\ k_1 \\ k_1 k_2 \end{bmatrix} u$$

where $k_1$ and $k_2$ are coupling ratios set by linkage geometry or pulley radii.

#### Tendon-Based Coupling

For a tendon-driven finger with pulley radii $r_j$ and tendon displacement $\Delta\ell$:

$$\Delta\ell = \sum_j r_j\,\Delta\theta_j$$

A single tendon passing over multiple joints therefore couples them: the tendon displacement is the weighted sum of joint rotations, and the joint torques satisfy:

$$\tau_j = r_j\,f$$

with $f$ the tendon tension. Whether the joints move sequentially or simultaneously depends on joint stiffness, spring preloads, and contact conditions.

#### Structure Matrix for Antagonistic Tendon Systems

With $m$ tendons and $n$ joints:

$$\boldsymbol{\tau} = \mathbf{R}\,\mathbf{f}, \qquad \mathbf{R} \in \mathbb{R}^{n \times m}, \quad f_i \geq 0$$

A tendon-driven system with $n$ joints requires at least $n+1$ tendons to generate arbitrary joint torques while keeping all tendons taut. Common configurations:

| Configuration | Tendons for $n$ joints | Independent control |
| --- | --- | --- |
| Antagonistic pairs | $2n$ | Full, decoupled by design |
| $n+1$ minimal | $n+1$ | Full, coupled through shared tendons |
| Single-acting with springs | $n$ | Flexion actively, extension passively |

#### Underactuation Level

Define the **underactuation degree**:

$$\delta = D_{joint} - m$$

- $\delta = 0$: fully actuated.
- $\delta > 0$: underactuated; $\delta$ joint DoF are determined by mechanics or contact (passive adaptation).
- Tendon systems with $m > n$: redundantly actuated, allowing simultaneous control of pretension.

### Workspace Analysis

#### Types of Workspace

| Workspace | Definition |
| --- | --- |
| Reachable workspace | All fingertip positions attainable with at least one orientation |
| Dexterous workspace | Positions attainable with all orientations |
| Common (opposition) workspace | Intersection of reachable workspaces of two or more digits, where multi-finger contact is possible |
| Grasp workspace | Region in which object contacts can achieve force closure |

#### Numerical Workspace Estimation

```python
import numpy as np

def sample_workspace(fk, q_min, q_max, n=20000, seed=0):
    rng = np.random.default_rng(seed)
    q = rng.uniform(q_min, q_max, size=(n, len(q_min)))
    return np.array([fk(qi) for qi in q])

def tip_position(q, l=(0.045, 0.025, 0.018)):
    _, T = finger_fk(q, l)   # from the earlier FK example
    return T[:3, 3]

q_min = np.deg2rad([-20, 0, 0, 0])
q_max = np.deg2rad([ 20, 90, 100, 70])
cloud = sample_workspace(tip_position, q_min, q_max)
print(cloud.shape)
```

**Output:**

```plaintext
(20000, 3)
```

Monte Carlo sampling gives an approximate point cloud. Volume can then be estimated through voxelization or convex/alpha hulls (an alpha shape is preferable for non-convex workspaces). Estimates depend on sample count and hull method.

### Closed-Chain Kinematics During Grasping

When a hand grasps an object, the finger chains and the object form closed kinematic loops. The relevant relations are:

**Grasp map** $\mathbf{G}$ (contact forces to object wrench):

$$\mathbf{w} = \mathbf{G}\,\mathbf{f}_c$$

**Hand Jacobian** $\mathbf{J}_h$ (joint torques to contact forces):

$$\boldsymbol{\tau} = \mathbf{J}_h^{T}\,\mathbf{f}_c$$

**Velocity compatibility** (assuming rolling or sticking contact without slip):

$$\mathbf{J}_h\,\dot{\mathbf{q}} = \mathbf{G}^{T}\,\mathbf{v}_o$$

where $\mathbf{v}_o \in \mathbb{R}^6$ is the object twist.

#### Grasp Classification via Kinematics

The following properties (from Murray, Li, and Sastry's framework) depend on the ranks and null spaces of $\mathbf{G}$ and $\mathbf{J}_h$:

| Property | Condition | Meaning |
| --- | --- | --- |
| Force closure | $\mathbf{G}$ full row rank (6 in 3D) and internal forces exist strictly inside friction cones | Grasp resists arbitrary external wrenches |
| Manipulability | $\mathrm{range}(\mathbf{G}^{T}) \subseteq \mathrm{range}(\mathbf{J}_h)$ | Hand can impose arbitrary object motions |
| Internal forces | $\mathrm{null}(\mathbf{G}) \cap \mathrm{range}(\mathbf{J}_h^{T})$ nonempty | Grasp force can be regulated without moving the object |
| Redundant grasp | $\mathrm{null}(\mathbf{J}_h)$ nonzero | Joints can move without affecting object (self-motion) |
| Indeterminate grasp | Nontrivial internal-force space not controlled by joint torques | Contact forces not uniquely determined by joint torques |

**Minimum DoF for arbitrary in-hand manipulation:** Full 6-DoF object manipulation with $k$ hard-finger contacts (3 force components per contact) requires the hand to control at least 6 independent motion components while maintaining force closure. As a widely cited rule of thumb, this requires roughly 9 or more joint DoF for three fingers with three joints each; more DoF are needed for margin, redundancy, or avoidance of singularities. These are necessary counts and do not guarantee manipulability, which depends on configuration.

### Finger Kinematic Design Parameters

| Parameter | Effect | Typical design consideration |
| --- | --- | --- |
| Phalanx length ratios | Workspace shape, wrap capability | Human-like ratios (approximately 1 : 0.6 : 0.4 for proximal:middle:distal, varying by finger) |
| Joint axis offsets | Coupling between abduction and flexion | Intersecting axes simplify kinematics; offsets improve packaging |
| Joint limits | Reachability, collision avoidance | Enforce hardstops and software limits |
| Pulley or cam radii | Moment arm, torque-versus-angle profile | Constant vs. variable moment arm |
| Coupling ratios $k_i$ | Finger closing trajectory | Tuned to trace human-like or object-conforming paths |
| Finger spacing | Adjacent finger collision, grasp span | Match target object sizes |
| Thumb base placement | Opposition workspace overlap | Optimize via workspace intersection |

### Hand Kinematic Structure Comparison

Values are approximate and based on public descriptions; verify against current manufacturer datasheets. [Inference] where counts vary with version or counting convention.

| Hand | Digits | Joint DoF (approx.) | Actuators (approx.) | Kinematic notes |
| --- | --- | --- | --- | --- |
| Human hand | 5 | 21 digit + wrist (27 total commonly cited) | ~34 muscles | Highly coupled tendons, 2-DoF MCP, saddle thumb CMC |
| Shadow Dexterous Hand | 5 | 24 joints (as commonly stated) | ~20 actuated | Coupled distal joints on some fingers, full thumb |
| DLR Hand II | 4 (thumb + 3 fingers) | ~13 | 13 | In-finger actuation, 3-DoF fingers plus spread |
| Allegro Hand | 4 (thumb + 3 fingers) | 16 | 16 | Fully actuated, 4 DoF per digit, direct drive |
| Barrett Hand | 3 fingers | 8 | 4 | Coupled phalanges per finger, shared spread axis |
| Robotiq 3-Finger | 3 fingers | ~10 | 4 | Underactuated adaptive fingers, multiple grasp modes |
| Ability Hand | 5 | ~10–12 | 6 | Linkage-coupled fingers, prosthetic-derived |
| Inspire RH56 series | 5 | ~12 | ~6 | Linkage-coupled, linear actuators |

### Design Methodology

```mermaid
flowchart TD
    A[Define Task and Object Set] --> B[Select Grasp Types to Support]
    B --> C[Determine Required Digit Count]
    C --> D[Assign Joint DoF per Digit]
    D --> E[Decide Coupling and Underactuation]
    E --> F[Choose Joint Types and Axis Geometry]
    F --> G[Select Link Lengths and Joint Limits]
    G --> H[Model FK, Jacobian, Workspace]
    H --> I{Opposition Workspace and Manipulability Adequate?}
    I -- No --> D
    I -- Yes --> J[Evaluate Grasp Quality in Simulation]
    J --> K{Coverage of Target Grasps?}
    K -- No --> C
    K -- Yes --> L[Prototype and Verify Kinematics]
```

### Practical Kinematic Calibration

Real hands deviate from nominal kinematics because of manufacturing tolerance, backlash, tendon stretch, and assembly error. Calibration approaches:

- **Joint-angle sensor calibration:** Map raw encoder or Hall-sensor readings to angles using hardstop references or fixtures.
- **Kinematic parameter identification:** Measure fingertip positions with optical tracking or a touch probe for a set of joint configurations, then solve a nonlinear least-squares problem for DH parameter corrections:

$$\min_{\Delta\boldsymbol{\xi}} \sum_{k} \left\| \mathbf{p}_k^{meas} - f(\mathbf{q}_k;\ \boldsymbol{\xi}_0 + \Delta\boldsymbol{\xi}) \right\|^2$$

- **Tendon-to-joint mapping calibration:** Estimate the pulley radius and slack offset by regressing tendon displacement against joint angle.
- **Self-collision maps:** Determine feasible joint-space regions where fingers do not interfere.

Achievable accuracy depends on sensor resolution and mechanical repeatability, and it varies by design.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Counting actuated DoF as joint DoF | Misjudging dexterity | Report both mobility and actuator count |
| Ignoring coupling in kinematic models | Position error in tendon or linkage hands | Include the coupling matrix $\mathbf{S}$ or the actual linkage kinematics |
| Assuming intersecting MCP axes when offsets exist | Systematic fingertip error | Use full DH or product-of-exponentials parameterization from CAD |
| Neglecting joint limits in workspace analysis | Overestimated reachable space | Apply limits during sampling |
| Using position-only Jacobian for orientation-sensitive tasks | Poor pinch alignment | Use the full 6×n Jacobian when orientation matters |
| Applying $n+1$ tendon rule without pretension | Slack tendons under load | Maintain minimum tension $f_{min} > 0$ in the tension distribution |
| Trusting Grübler–Kutzbach for overconstrained linkages | Wrong mobility count | Verify with constraint Jacobian rank |

### Key Points

- DoF must be distinguished as joint mobility, actuated DoF, and effective (synergy) DoF; the difference defines the underactuation level.
- The commonly cited human hand model has 21 digit DoF (4 per finger, 5 for the thumb) and 27 including the wrist, but counts depend on modeling conventions.
- Grübler–Kutzbach gives generic mobility for serial and closed-chain finger mechanisms; overconstrained geometries require rank-based verification.
- The thumb's CMC joint and base placement primarily determine opposition workspace and overall grasp capability.
- Coupling, via linkages, tendons, or synergy matrices, reduces actuator count while constraining reachable postures.
- The Jacobian, manipulability measure, and condition number identify singular and well-conditioned finger postures; the hand Jacobian and grasp map characterize grasp-level force closure and manipulability.
- Workspace evaluation should include reachable, dexterous, and common (opposition) workspaces, computed with joint limits applied.
- Real hands require kinematic calibration to compensate for tolerance, backlash, and tendon compliance.

### Conclusion

The kinematic structure of a hand sets the upper bound on what its actuation, sensing, and control can achieve. Selecting DoF, joint types, coupling, and thumb geometry is a compromise among dexterity, robustness, mass, cost, and control complexity. Analytical tools (mobility criteria, forward and differential kinematics, workspace sampling, the grasp map, and the hand Jacobian) let designers quantify these trade-offs before building hardware. Fully actuated serial-chain hands maximize in-hand manipulation potential, while coupled and underactuated linkages offer robustness and simplicity; the appropriate structure follows from the target task set and object variety.

### Related Topics

- Anthropomorphic Hand Design Principles
- Tendon-Driven Finger Actuation and Tension Distribution
- Underactuated and Self-Adaptive Finger Mechanisms
- Postural Synergies and Synergy-Based Control
- Grasp Matrix, Contact Models, and Force Closure
- In-Hand Manipulation and Finger Gaiting
- Thumb Design and Opposition Workspace Optimization
- Screw Theory and Product-of-Exponentials Hand Kinematics
- Kinematic Calibration of Robotic Hands
- Reconfigurable Palms and Adaptive Grasp Modes
- Soft and Continuum Finger Kinematics