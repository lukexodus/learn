## Prehension Fundamentals and Gripping Strategies


### Overview

**Prehension** is the act of seizing and holding an object with an end-effector so that the object's motion is constrained relative to the end-effector. A grasp is the resulting contact configuration. Prehension is the foundation of nearly every pick-and-place, assembly, machine-tending, and manipulation task in robotics and automation.

The word comes from physiology (Napier, 1956), where it separates holding an object (prehensile) from acting on it without holding (non-prehensile: pushing, sliding, tossing, scooping). In robotics the same split applies:

- **Prehensile manipulation**: contacts constrain the object, so its pose is determined by the end-effector pose and joint states.
- **Non-prehensile manipulation**: the object moves through contact and dynamics without being constrained (pushing, tilting, throwing).

**Key Points**

- A grasp is characterized by contact locations, contact normals, friction, and applied forces.
- Stability is analyzed with **form closure** (geometric constraint) and **force closure** (frictional constraint plus applied force).
- Gripping strategies (friction pinch, form-fit, enveloping, internal gripping, attractive gripping, adaptive/underactuated gripping, caging) trade off simplicity, adaptability, force efficiency, and part-handling risk.
- Required grip force follows from load, acceleration, friction, geometry, and a safety factor.
- Grasp quality can be quantified, for example with the Ferrari–Canny $\epsilon$ metric, and used for planning.
- Real grasps fail by slip, torsional rotation, crushing, misalignment, or dynamic overload, so sensing and finger design matter as much as theory.

### Defining Prehension

#### Prehension versus Grasping versus Manipulation

| Term | Meaning | Example |
| --- | --- | --- |
| Prehension | The general capability or act of holding an object with a hand or gripper | A gripper closing on a shaft |
| Grasp | A specific contact configuration and force state that holds the object | Two-finger antipodal pinch on a block |
| In-hand manipulation | Changing object pose within the hand while holding it | Rolling a pen between fingertips |
| Non-prehensile manipulation | Moving an object without constraining it | Pushing a box across a table |
| Fixturing | Constraining a part in a stationary workholding device | Vise or clamp |

#### Biological Foundations

Several concepts from human prehension research carry over directly to gripper design:

- **Power grasp**: large contact area, the palm is involved, and the priority is stability and force (hammering, holding a bottle).
- **Precision grasp**: fingertip contacts, and the priority is dexterity and sensitivity (writing, threading a screw).
- **Opposition space** (Iberall and Arbib): palm opposition, pad opposition, and side opposition describe the direction in which the hand applies opposing forces.
- **Virtual finger**: a group of real fingers acting together as a single functional unit. A three-finger gripper opposing a thumb, for example, acts as two virtual fingers.

### Grasp Taxonomies

Grasp taxonomies classify grasp types so that designers and planners can choose among them systematically.

| Taxonomy | Idea | Relevance to end-effectors |
| --- | --- | --- |
| Napier (1956) | Power versus precision, driven by task intent | Basic design split: enveloping versus pinching |
| Cutkosky (1989) | Manufacturing-oriented tree of power and precision grasps (16 grasp types), organized by task force and dexterity needs | Informs finger geometry for industrial parts |
| Feix et al. (GRASP taxonomy) | A broader catalog of human grasp types (reported as 33), organized by opposition type, virtual finger assignment, and thumb position | Useful for hand design and learning-based grasping datasets |

#### Mapping Taxonomy to Hardware

| Grasp family | Typical end-effector |
| --- | --- |
| Precision pinch (pad opposition) | Parallel-jaw gripper, two-finger adaptive gripper |
| Power enveloping | Three-finger gripper, soft gripper, anthropomorphic hand |
| Lateral/side pinch | Thin-finger gripper, tweezers-style end-effector |
| Hook / non-prehensile support | Hook, fork, or scoop tool |
| Attractive grasp | Vacuum cup, electromagnet, electroadhesion pad |

### Contact Models

Contact models determine which forces and moments a contact can transmit. Each contact $i$ transmits a contact force through a wrench basis $B_i$.

| Model | Transmits | Force DOF | Typical use |
| --- | --- | --- | --- |
| Point contact without friction (PCWOF) | Normal force only | 1 | Form-closure analysis |
| Point contact with friction (PCWF) | Normal force and two tangential components | 3 | Rigid fingertip on rigid part |
| Soft-finger contact (SF) | PCWF plus torsional moment about the normal | 4 | Elastomer pads, compliant tips |

#### Coulomb Friction Cone

Under the Coulomb model, the tangential force at a contact is bounded by the normal force:

$$\lVert f_t \rVert \le \mu f_n,\qquad f_n \ge 0$$

The set of admissible contact forces forms a cone around the contact normal with half-angle

$$\alpha = \arctan\mu$$

For $\mu = 0.5$, $\alpha \approx 26.6^\circ$. For $\mu = 0.3$, $\alpha \approx 16.7^\circ$.

For soft-finger contacts, an additional torsional limit is commonly used:

$$|\tau_n| \le \gamma f_n$$

where $\gamma$ is a torsional friction coefficient with units of length, related to the contact patch radius.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Antipodal Pinch Grasp with Friction Cones (svg_diagram)</title>
<rect width="640" height="340" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Antipodal Pinch Grasp with Friction Cones (svg_diagram)</text>
<rect x="240" y="95" width="160" height="140" fill="#dbe7f5" stroke="#2c3e50" stroke-width="2" />
<polygon points="240,165 320,125 320,205" fill="#f5b041" fill-opacity="0.45" stroke="#d68910" stroke-width="1.5" stroke-dasharray="5,3" />
<polygon points="400,165 320,125 320,205" fill="#f5b041" fill-opacity="0.45" stroke="#d68910" stroke-width="1.5" stroke-dasharray="5,3" />
<line x1="240" y1="165" x2="400" y2="165" stroke="#222222" stroke-width="1.5" stroke-dasharray="2,3" />
<rect x="190" y="105" width="50" height="120" fill="#95a5a6" stroke="#2c3e50" stroke-width="2" />
<rect x="400" y="105" width="50" height="120" fill="#95a5a6" stroke="#2c3e50" stroke-width="2" />
<circle cx="240" cy="165" r="4" fill="#c0392b" />
<circle cx="400" cy="165" r="4" fill="#c0392b" />
<line x1="125" y1="165" x2="186" y2="165" stroke="#c0392b" stroke-width="3" marker-end="url(#arrR)" />
<line x1="515" y1="165" x2="454" y2="165" stroke="#c0392b" stroke-width="3" marker-end="url(#arrR)" />
<text x="150" y="154" text-anchor="middle" fill="#c0392b">F_g</text>
<text x="490" y="154" text-anchor="middle" fill="#c0392b">F_g</text>
<line x1="320" y1="245" x2="320" y2="298" stroke="#222222" stroke-width="3" marker-end="url(#arrK)" />
<text x="338" y="276" fill="#222222">m·g</text>
<text x="215" y="98" text-anchor="middle" fill="#222222">Finger A</text>
<text x="425" y="98" text-anchor="middle" fill="#222222">Finger B</text>
<text x="320" y="113" text-anchor="middle" font-size="12" fill="#222222">Object (mass m)</text>
<text x="262" y="160" font-size="12" fill="#8a5a00">α</text>
<text x="320" y="326" text-anchor="middle" font-size="12" fill="#222222">Shaded wedges = friction cones (half-angle α = arctan μ); the line joining the contacts lies inside both cones.</text>
</svg>

### Static Grasp Analysis

#### Grasp Map

For a grasp with $k$ contacts, the **grasp map** $G$ relates contact forces to the net wrench on the object, expressed in the object frame:

$$w = G f_c,\qquad G = \begin{bmatrix} G_1 & G_2 & \cdots & G_k \end{bmatrix}$$



$$G_i = \begin{bmatrix} R_i & 0 \\ \hat{p}_i R_i & R_i \end{bmatrix} B_i$$

Here $R_i$ and $p_i$ are the orientation and position of contact frame $i$ relative to the object frame, $\hat{p}_i$ is the skew-symmetric matrix of $p_i$, and $B_i$ is the wrench basis for the contact model. The wrench $w$ stacks force and torque ($w \in \mathbb{R}^6$ in 3D, $\mathbb{R}^3$ in 2D).

#### Hand Jacobian and Joint Torques

For a multi-joint hand, joint torques relate to contact forces through the hand Jacobian $J_h$:

$$\tau = J_h^{T} f_c$$

Under rigid-body, no-slip assumptions, contact-point velocities and object velocity are related by $J_h \dot{\theta} = G^{T} V_o$. This is the starting point for in-hand manipulation and grasp-stiffness analysis.

#### Internal (Squeeze) Forces

Contact force combinations in the null space of $G$ produce no net wrench on the object:

$$G f_{int} = 0$$

These **internal forces** are the squeeze that lets friction contacts resist external loads. A grasp can resist disturbances only if it can produce internal forces that stay within all friction cones.

### Form Closure, Force Closure, and Caging

| Concept | Definition | Depends on friction? | Typical contacts required* |
| --- | --- | --- | --- |
| Form closure | Geometry alone prevents all infinitesimal object motion | No (frictionless contacts) | Planar: 4 to 6. Spatial: 7 to 12 |
| Force closure | Contact forces within friction cones can balance any external wrench | Yes | Planar: 2 (antipodal). Spatial: 3 with frictional point contacts, 2 with soft-finger contacts |
| Caging | Object cannot escape beyond a bounded region, but may still move inside it | No | Depends on geometry |

*For general, non-degenerate geometry. Special shapes such as spheres and surfaces of revolution can differ.

#### Force-Closure Condition (Frictional Contacts)

A grasp has force closure if the grasp map has full row rank (rank 6 in 3D) and there exists an internal contact-force vector strictly inside all friction cones:

$$\operatorname{rank}(G) = 6,\qquad \exists f_c \in \operatorname{int}(FC):\ G f_c = 0$$

Equivalently, the primitive wrenches generated by the friction-cone edge forces **positively span** the wrench space, so the origin lies strictly inside their convex hull.

#### Antipodal Grasp Test (Planar, Two Contacts)

Two frictional point contacts yield planar force closure if the line joining the contact points lies inside both friction cones. Equivalently, with $n_1$ and $n_2$ the inward-pointing unit normals and $d$ the unit vector from contact 1 to contact 2:

$$\angle(d, n_1) \le \alpha \quad\text{and}\quad \angle(-d, n_2) \le \alpha$$

This test is the basis of most parallel-jaw grasp samplers.

### Grasp Quality Metrics

Force closure is binary, but practical planning needs a score. Common metrics:

| Metric | Idea | Notes |
| --- | --- | --- |
| Ferrari–Canny $\epsilon$ | Radius of the largest origin-centered ball inscribed in the grasp wrench space | Worst-case disturbance resistance for bounded contact force |
| Grasp wrench space volume | Volume of the wrench-space convex hull | Average-case measure |
| Smallest singular value of $G$ | Distance from singular (degenerate) grasps | Cheap to compute |
| Grasp isotropy | Condition number of $G$ | Uniformity of wrench transmission |
| Contact robustness | Probability of success under pose and friction uncertainty | Used in learning-based planners |

The Ferrari–Canny metric is defined as

$$\epsilon = \min_{w \in \partial \mathcal{W}} \lVert w \rVert$$

where $\mathcal{W}$ is the grasp wrench space, the convex hull of wrenches generated by unit-bounded contact forces within the friction cones. The value depends on how the force and torque components are scaled relative to each other, so $\epsilon$ is comparable only within a consistent normalization (for example, torque divided by a characteristic length $\rho$).

### Gripping Strategies

#### Strategy Overview

| Strategy | Mechanism | Advantages | Limitations | Typical end-effector |
| --- | --- | --- | --- | --- |
| Friction (pinch) grip | Normal force produces friction that resists load | Simple, handles varied part sizes | Needs higher force, sensitive to $\mu$ | Parallel-jaw gripper |
| Form-fit (shape-matching) grip | Jaw geometry blocks motion | Low grip force, positional accuracy | Part-specific, needs changeover | Custom-finger gripper, chuck |
| Enveloping (power) grip | Fingers wrap around the part | Stable, distributes load, tolerant of pose error | Needs clearance and more actuation or underactuation | 3-finger gripper, soft gripper, hand |
| External gripping | Fingers close on outer surfaces | Common, simple | Needs outside access | Parallel or angular gripper |
| Internal gripping | Fingers expand against an inner bore or cavity | Handles rings, bores, tubes | Limited by cavity strength and size | Expanding-mandrel gripper |
| Attractive gripping | Pressure difference or field holds the part | Single-side access, no finger clearance | Surface and material dependent, leak and contamination issues | Vacuum cup, magnet, electroadhesion |
| Adaptive/underactuated grip | Mechanical compliance distributes contacts automatically | Few actuators, robust to uncertainty | Less precise finger control | Linkage or tendon-driven adaptive hands |
| Caging | Fingers form an enclosure before squeezing | Tolerates localization error | Requires subsequent squeeze for pose accuracy | Planning-based, multi-finger hands |

#### Friction Pinch Grip

The grip force on each jaw produces a normal force. Friction at the contacts supports the load. Safety margin, acceleration, and the number of effective contacts determine the required force (see Grip Force Calculation). Accuracy of part location depends on gripper centering and repeatability.

#### Form-Fit Grip

Jaws are shaped (V-blocks, pockets, nests, steps) so the part geometry blocks motion. In the ideal case the part is held against gravity and acceleration without relying on friction. Grip force is then needed mainly for positioning, lateral loads, and tolerance take-up.

#### Enveloping Grip

Multiple contacts along finger links and sometimes the palm wrap around the object. This gives many contact points, a large friction-supported wrench capacity, and tolerance to uncertainty. The cost is more actuation or mechanical underactuation, and a lower ability to precisely re-position the part.

#### Internal versus External Gripping

- **External grip**: jaws close on outer faces. It is the default for prismatic and cylindrical parts.
- **Internal grip**: jaws open outward against an internal surface, for example in a bore, a tube, or a ring. The part wall must tolerate the expansion force and the bore size must fall within the jaw stroke.

#### Attractive Gripping

Vacuum, magnetic, and electroadhesive devices hold a part without finger closure. They are often classified as gripping technologies in industry even though they are not enclosing grasps. Sealing quality, surface porosity, ferromagnetic properties, and peel or shear loads determine hold capacity, so load models differ from the Coulomb friction models above.

#### Adaptive and Underactuated Grasping

A single actuator drives multiple joints through differentials, whiffletrees, springs, or tendons. When one link contacts the object, the mechanism redistributes motion so the remaining links continue to close. This gives passive shape adaptation with few motors and simple control, and it is common in compliant and soft grippers.

#### Caging and Staged Grasping

Staged strategies reduce sensitivity to pose uncertainty:

1. **Pre-shape**: open to a width suited to the object.
2. **Approach**: position fingers around the object without contact.
3. **Cage or capture**: partially close to limit object escape.
4. **Squeeze**: apply grip force and verify.
5. **Lift test**: check for slip before committing to a full motion profile.

### Grip Force Calculation

#### Basic Friction Grip Model

Let $F_g$ be the grip (normal) force applied by each jaw (two opposing jaws, equal and opposite), $\mu$ the friction coefficient at each contact, $m$ the part mass, $g$ gravitational acceleration, $a$ the acceleration of the gripper along the load direction, and $S$ a safety factor. With the grip axis horizontal and the load vertical, friction at both jaws must support the load:

$$2\mu F_g \ge S\, m\,(g + a)$$



$$F_g = \frac{S\, m\,(g + a)}{2\mu}$$

Use $(g + a)$ for upward acceleration (worst case during lift or reversal), and combine inertial components vectorially for acceleration in several directions.

#### Orientation Cases

| Configuration | Required grip force driver | Approximate expression |
| --- | --- | --- |
| Horizontal grip axis, vertical load, friction only | Gravity plus acceleration | $F_g = \dfrac{S\,m(g+a)}{2\mu}$ |
| Part supported on a ledge or in a pocket (form-fit) | Lateral and inertial loads, positioning | Sized for lateral load $S\,m\,a_{lat}$ using the same friction relation |
| V-jaw (idealized) | Wedging amplifies normal force on each face | Effective friction $\mu_{eff} = \mu/\cos\theta$, where $\theta$ is the angle between each V-face normal and the closing axis |
| Load offset from grip axis | Torque about the grip axis | Compare $m g d$ to friction torque capacity (below) |

#### Torsional Capacity of a Pad Contact

For a circular contact patch of radius $a$ with uniform pressure, the idealized friction moment about the contact normal is

$$\tau_{max} \approx \tfrac{2}{3}\,\mu\,F_g\,a \quad\text{per contact}$$

For two jaws, the total torsional capacity is about twice this value. Real contacts with non-uniform pressure and elastomer deformation differ, so treat this as an estimate to be validated.

#### Safety Factor

Practitioners commonly use factors of about 1.5 to 3 or higher for friction grips, with larger values for high acceleration, uncertain friction, shock loads, or hazardous parts. [Inference] The appropriate value is application specific. Follow the gripper manufacturer's sizing guidance and validate empirically.

#### Typical Friction Coefficients

The values below are rough, commonly cited ranges for dry contact. Actual values depend strongly on surface finish, contamination, normal load, temperature, and wear, so measure them for your parts.

| Pad / part combination | Typical $\mu$ range |
| --- | --- |
| Hardened steel on steel (dry) | about 0.15 to 0.3 |
| Aluminum on steel | about 0.2 to 0.4 |
| Polyurethane pad on metal | about 0.5 to 0.9 |
| Silicone or rubber pad on metal | about 0.6 to 1.0 or more |
| Oily or wet metal surfaces | can fall below 0.1 |

Elastomer friction often depends on normal load and contact area because of Hertzian contact deformation, so a single constant $\mu$ is an approximation.

#### Worked Example

**Example**

A gripper lifts a 2 kg part with a horizontal grip axis. The pad friction coefficient is $\mu = 0.3$, the peak vertical acceleration is $a = 5\ \text{m/s}^2$, and the safety factor is $S = 2$.

1. Load including acceleration: $m(g+a) = 2 \times (9.81 + 5) = 29.62\ \text{N}$
2. Capacity per unit grip force for two jaws: $2\mu = 0.6$
3. Required grip force per jaw:

$$F_g = \frac{2 \times 29.62}{0.6} \approx 98.7\ \text{N}$$

Now check torsion. The center of mass is offset $d = 30\ \text{mm}$ from the grip axis, and each pad contact patch has radius $a = 5\ \text{mm}$.

$$\tau_{load} = m g d = 2 \times 9.81 \times 0.03 \approx 0.59\ \text{N·m}$$



$$\tau_{cap} \approx 2 \times \tfrac{2}{3} \times 0.3 \times 98.7 \times 0.005 \approx 0.20\ \text{N·m}$$

**Conclusion of the example**: the grip force that satisfies the translational slip condition does not satisfy the torsional condition ($0.59 > 0.20\ \text{N·m}$). The part is expected to rotate about the grip axis. Remedies include moving the grip closer to the center of mass, widening the pad contact area, using a form-fit geometry, adding a third contact, or reducing the offset.

#### Gripper Force Ratings

Datasheet grip forces are usually specified at a defined finger length or offset. Effective force at the part can drop as finger length and offset increase because of moment limits on the guide mechanism or lever geometry. Use the manufacturer's force-versus-offset data and account for finger mass in the dynamic load.

### Finger and Contact Interface Design

#### Design Variables

| Variable | Effect |
| --- | --- |
| Pad material | Sets $\mu$, compliance, wear, contamination behavior |
| Pad geometry (flat, serrated, V, cylindrical, custom nest) | Sets contact count, form-fit, and centering behavior |
| Pad compliance | Increases contact area, torsional capacity, and damage tolerance; reduces positional accuracy |
| Finger length and stiffness | Affects effective force, deflection, and dynamic response |
| Finger mass | Adds to payload and limits acceleration |
| Surface texture | Raises friction but may mark delicate surfaces |
| Part-presence geometry | Enables sensing via jaw position or sensors |

#### Design Guidelines

- Contact the part at its strongest and flattest regions and avoid features that can deform or fracture.
- Place contacts so the line of action passes near the center of mass to minimize torsion.
- Prefer at least two opposed contact regions for a stable pinch, and three or more for enveloping stability.
- Use centering geometry (V-grooves, chamfers) to tolerate positioning error.
- Make the finger the sacrificial, replaceable element, not the gripper body.
- For delicate or finished surfaces, use compliant pads and limit force with current or force control.

### Strategy Selection Workflow

```mermaid
flowchart TD
    A["Define task: part geometry, mass, material, motion profile"] --> B{"Flat, sealed surface accessible from one side and load modest?"}
    B -->|"Yes"| C["Consider vacuum gripping"]
    B -->|"No"| D{"Part ferromagnetic and magnetic contact acceptable?"}
    D -->|"Yes"| E["Consider magnetic gripping"]
    D -->|"No"| F{"Part geometry fixed and known, high volume?"}
    F -->|"Yes"| G["Form-fit jaws with custom fingers"]
    F -->|"No"| H{"Part fragile, irregular, or variable?"}
    H -->|"Yes"| I["Adaptive, soft, or enveloping fingers"]
    H -->|"No"| J["Parallel-jaw friction pinch with force limit"]
    C --> K["Size force with safety factor"]
    E --> K
    G --> K
    I --> K
    J --> K
    K --> L["Check torsion, acceleration, and fail-safe behavior"]
    L --> M["Validate with physical trials and adjust"]
```

### Grasp Planning Pipeline

```mermaid
flowchart LR
    P["Perception: image or point cloud"] --> Q["Pose or shape estimation"]
    Q --> R["Grasp candidate generation"]
    R --> S["Grasp scoring: analytic or learned"]
    S --> T["Kinematic and collision filtering"]
    T --> U["Approach and closure motion"]
    U --> V["Grip verification: width, force, tactile"]
    V -->|"Slip or failure"| R
    V -->|"Success"| W["Transport and release"]
```

#### Planning Approaches

| Approach | Description | Examples |
| --- | --- | --- |
| Analytic | Optimize contact points using contact models and quality metrics such as $\epsilon$ | Simulation-based planners such as GraspIt! |
| Sampling-based | Sample antipodal or surface-normal grasp candidates and rank by quality | Antipodal samplers for parallel-jaw grippers |
| Learning-based | Train a model to predict grasp success from depth or point-cloud data | Dex-Net (GQ-CNN), GPD, Contact-GraspNet |
| Hybrid | Learned proposals filtered by analytic checks and motion feasibility | Common in industrial bin-picking systems |

[Inference] Reported success rates of learned planners depend heavily on object sets, sensors, and gripper hardware and should not be assumed to transfer to a different cell without testing.

### Computational Example

This Python example tests the antipodal condition and computes a planar force-closure indicator and Ferrari–Canny-style $\epsilon$ value from friction-cone edge wrenches. It uses NumPy and SciPy.

**Example**

```python
import numpy as np
from scipy.spatial import ConvexHull


def unit(v):
    v = np.asarray(v, dtype=float)
    return v / np.linalg.norm(v)


def is_antipodal(p1, n1, p2, n2, mu):
    """Planar two-contact test. n1 and n2 are inward-pointing unit normals."""
    alpha = np.arctan(mu)
    d = unit(np.asarray(p2, float) - np.asarray(p1, float))
    a1 = np.arccos(np.clip(np.dot(d, unit(n1)), -1.0, 1.0))
    a2 = np.arccos(np.clip(np.dot(-d, unit(n2)), -1.0, 1.0))
    return bool(a1 <= alpha and a2 <= alpha)


def planar_grasp_quality(contacts, mu, center, rho=1.0):
    """
    contacts: list of (point, inward_normal) pairs.
    Returns (force_closure: bool, epsilon: float).
    Wrench = [fx, fy, torque/rho], built from friction-cone edge forces.
    """
    center = np.asarray(center, dtype=float)
    wrenches = []
    for p, n in contacts:
        n = unit(n)
        t = np.array([-n[1], n[0]])            # tangent
        r = np.asarray(p, dtype=float) - center
        for s in (+1.0, -1.0):                 # two cone edges
            f = unit(n + s * mu * t)
            tau = (r[0] * f[1] - r[1] * f[0]) / rho
            wrenches.append([f[0], f[1], tau])
    W = np.array(wrenches)
    try:
        hull = ConvexHull(W)
    except Exception:                          # degenerate wrench set
        return False, 0.0
    # Facet equations: normal . x + offset <= 0 inside; distance of origin = -offset
    margins = -hull.equations[:, -1]
    eps = float(margins.min())
    return eps > 1e-9, max(eps, 0.0)


if __name__ == "__main__":
    mu = 0.5
    centered = [((-0.02, 0.0), (1.0, 0.0)), ((0.02, 0.0), (-1.0, 0.0))]
    offset   = [((-0.02, 0.0), (1.0, 0.0)), ((0.02, 0.03), (-1.0, 0.0))]
    for name, c in (("centered", centered), ("offset", offset)):
        fc, eps = planar_grasp_quality(c, mu, center=(0.0, 0.0), rho=0.02)
        anti = is_antipodal(*c[0], *c[1], mu)
        print(f"{name:9s} | antipodal: {anti} | force closure: {fc} | epsilon: {eps:.3f}")
```

**Output**



```
centered  | antipodal: True | force closure: True | epsilon: 0.298
offset    | antipodal: False | force closure: False | epsilon: 0.000
```

**Key Points of the Example**

- In the centered case, the line joining the two contacts is aligned with both normals, so it lies inside both friction cones ($\alpha \approx 26.6^\circ$ for $\mu=0.5$) and the grasp has force closure.
- In the offset case, the contact line is tilted by about $36.9^\circ$ from the normals, which exceeds $\alpha$, so the grasp is not antipodal and has no force closure with two contacts.
- The exact $\epsilon$ value depends on the normalization length $\rho$. Compare grasps only under the same $\rho$. Numeric output can differ slightly with floating-point and library versions.

### Sensing and Control

#### Sensing Options

| Sensor | Measures | Use |
| --- | --- | --- |
| Jaw position encoder | Finger opening | Part-presence, width verification, missed-pick detection |
| Motor current | Approximate grip force | Low-cost force limiting (accuracy affected by friction and backlash) |
| Force/torque sensor | Wrist wrench, including payload and slip effects | Load estimation, collision and drop detection |
| Fingertip force sensor | Normal and sometimes shear force | Direct grip-force control |
| Tactile array | Contact location and distribution, incipient slip | Slip detection and regrasping |
| Vision | Object pose and grasp state | Planning, verification, post-grasp inspection |

#### Slip-Avoidance Control

A common approach sets the commanded grip force from the measured or estimated tangential load $f_t$ with a margin $\delta$:

$$F_{cmd} = \frac{|f_t|}{\mu}\,(1 + \delta)$$

When tactile sensing detects incipient slip (small relative motion at part of the contact), the controller increases grip force. This reduces the force needed for delicate parts. Estimating $\mu$ online helps when pad or part surfaces vary.

#### Actuation and Fail-Safe Behavior

| Actuation | Characteristics | Fail-safe considerations |
| --- | --- | --- |
| Pneumatic | Fast, simple, high force-to-weight, hard to control force precisely | Spring or self-locking designs maintain grip on air loss |
| Electric | Programmable stroke, speed, and force, with feedback | Non-backdrivable drives or brakes help hold on power loss |
| Hydraulic | High force density | Leak and maintenance considerations |
| Passive/adaptive | Mechanical compliance | Behavior depends on linkage design |

Select a hold-on-power-loss behavior (normally closed, spring-return, or self-locking) when dropping the part would be hazardous. Behavior varies by gripper model, so check the manufacturer's documentation.

### Failure Modes and Mitigation

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Translational slip | Insufficient friction, grip force, or contact area | Increase $F_g$, raise $\mu$ with pad material, add form-fit |
| Torsional rotation | Load offset from grip axis, small contact patch | Grip near center of mass, enlarge pad, add contacts |
| Crushing or deformation | Excess grip force on fragile part | Force or current limiting, compliant pads, enveloping grip |
| Pose error after grasp | Part shift during closure, finger asymmetry | Centering geometry, symmetrical closing, staged grasp |
| Missed pick or double pick | Poor localization, tangled or stacked parts | Jaw-width verification, vision, singulation |
| Dynamic drop | Acceleration or shock exceeds design margin | Reduce motion profile, increase $S$, add form-fit |
| Release failure | Stiction, adhesion on small parts, vacuum residual | Blow-off, tuned release speed, low-adhesion finger surfaces |
| Collision during approach | Finger clearance, pose uncertainty | Wider pre-shape, compliance, collision-aware planning |

### Safety and Standards Considerations

- **ISO 14539** provides vocabulary and characteristic descriptions for grasp-type grippers used with manipulating industrial robots.
- **ISO 10218** (robot and robot system safety) and **ISO/TS 15066** (collaborative robot operation, including biomechanical contact limits) apply when grippers operate near people. Gripper force, pinch points, and sharp edges are part of the risk assessment.
- German guideline **VDI 2740** addresses gripper design and force calculation. Check the current edition for scope and details.
- Verify whether your application falls in a collaborative regime. Collaborative-rated grippers typically limit force and add pinch protection, but classification depends on the complete application.

Standards evolve, so confirm current versions and applicability for your jurisdiction.

### Practical Design Checklist

1. Characterize the part: mass, center of mass, dimensions, tolerance, surface, fragility, variability.
2. Define the motion profile and the worst-case acceleration, including emergency stops.
3. Choose the strategy (friction, form-fit, enveloping, attractive, adaptive).
4. Select contact locations near the center of mass on strong, flat regions.
5. Calculate grip force, then check torsion and offset loads.
6. Choose pads and finger geometry, and validate $\mu$ experimentally.
7. Add sensing: part presence, grip width, and force or slip as needed.
8. Define fail-safe behavior for power or air loss.
9. Test under worst-case conditions (contamination, wear, temperature, pose error).
10. Plan maintenance: pad wear, finger replacement, recalibration.

**Conclusion**

Prehension combines contact mechanics, geometry, and control. The core theory (contact models, friction cones, the grasp map, form and force closure, and quality metrics) explains why a grasp holds and how robust it is. Gripping strategies turn that theory into hardware choices: friction pinch for flexibility, form-fit for repeatability and low force, enveloping and adaptive grips for uncertainty, and attractive grips for single-side access. Reliable systems add force calculation with realistic safety factors, torsion checks, appropriate sensing, and validation, because friction and compliance in real contacts vary in ways models only approximate.

**Related Topics**

- Contact mechanics and friction modeling for gripper pads (Hertzian contact, torsional friction)
- Grasp wrench space and advanced quality metrics
- Underactuated and adaptive finger mechanisms
- Soft and compliant grippers
- Vacuum gripping and suction cup design
- Tactile sensing and slip detection
- In-hand manipulation and regrasping
- Data-driven grasp planning and bin picking
- Gripper selection, sizing, and tool-changer integration
- Collaborative robot gripper safety and ISO/TS 15066