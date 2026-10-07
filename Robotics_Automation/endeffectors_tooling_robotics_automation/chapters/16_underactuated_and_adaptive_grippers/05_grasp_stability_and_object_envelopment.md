## Grasp Stability and Object Envelopment


### Overview

Grasp stability is the ability of a gripper to hold an object in equilibrium and to return to that equilibrium after a disturbance, without slipping, rotating out of the grasp, or being ejected. Object envelopment is the strategy of wrapping the fingers and palm around an object so that many contacts, distributed over several surfaces, share the load. Envelopment usually gives a robust grasp because it combines large contact area, geometric constraint (form closure), and friction (force closure).

Underactuated and adaptive grippers are well suited to envelopment. Their linkages, tendons, differentials, and compliant elements let the fingers conform to the object passively. Stability in this setting has three parts: the **static** question (are contact forces feasible and inside friction cones?), the **mechanical** question (is the equilibrium a stable one with respect to small displacements?), and the **dynamic** question (does the grasp survive acceleration, impact, and the closing process itself?).

This reference covers the contact model, closure conditions, the wrench-space quality measures, stability of underactuated equilibria, envelopment mechanics, the closing process and ejection, design guidance, testing, and practical engineering rules. Numerical values are illustrative, and real behavior varies with friction, compliance, geometry, and manufacturing tolerances.

**Key Points**

- A grasp is *statically feasible* when the contact forces balance the external wrench and each contact force lies inside its friction cone.
- **Form closure** constrains the object by geometry alone. **Force closure** relies on friction and can resist any wrench with positive contact forces.
- Underactuated fingers cannot regulate contact forces independently. The force distribution is fixed by the transmission, so stability must be checked at the final equilibrium configuration, not only in principle.
- An equilibrium is *mechanically stable* when the total stiffness (actuation, joint, and contact) is positive definite in the relevant subspace.
- Envelopment improves stability by increasing the number of contacts, spreading the load, and adding geometric constraint. It works best when the transmission keeps every contact force positive.
- Failures occur in three phases: during closing (ejection), during holding (slip or rotation), and during transport (dynamic loads).

---

### Contact Models

#### Point Contact with Friction (PCWF)

The most common model treats each contact as a point that transmits a normal force $f_n \ge 0$ (compressive only) and a tangential force $\mathbf{f}_t$ limited by Coulomb friction:

$$\|\mathbf{f}_t\| \le \mu\,f_n$$

In three dimensions, the admissible forces form a **friction cone** of half-angle $\alpha = \arctan\mu$ around the inward normal. In planar problems, it is a wedge bounded by two edge vectors.

For a planar contact with normal $\mathbf{n}$ and tangent $\mathbf{t}$, the cone edges are:

$$\mathbf{e}_{\pm} = \mathbf{n} \pm \mu\,\mathbf{t}$$

and any admissible contact force is a non-negative combination $\mathbf{f} = \lambda_+\mathbf{e}_+ + \lambda_-\mathbf{e}_-$, $\lambda_\pm \ge 0$.

#### Soft-Finger Contact

Soft pads transmit a **torsional moment** about the contact normal through their finite contact patch. A common limit-surface approximation is:

$$\left(\frac{\|\mathbf{f}_t\|}{\mu f_n}\right)^2 + \left(\frac{m_n}{\gamma f_n}\right)^2 \le 1$$

where $m_n$ is the torsional moment about the normal and $\gamma$ is a torsional friction coefficient with units of length, related to the contact patch size. Soft-finger contacts resist object rotation about the contact axis, which point contacts cannot do. This is one reason soft pads improve pinch stability.

#### Contact Models Compared

| Model | Transmits | Typical Use |
| --- | --- | --- |
| Frictionless point | Normal force only | Form-closure analysis |
| Point contact with friction | Normal + tangential force | Standard force-closure analysis |
| Soft finger | Normal + tangential force + torsional moment | Pad contacts, pinch stability |
| Distributed / area contact | Pressure field | Envelopment with palm and finger surfaces |

Friction coefficients depend on material pair, surface condition, contamination, normal load, and speed. Design values should come from measurements on the actual pad and object materials.

---

### Grasp Kinematics and Statics

#### Grasp Map

Let the contact forces be stacked in $\mathbf{f}_c$ (expressed in contact frames) and the resultant wrench on the object be $\mathbf{w}$. The **grasp map** $\mathbf{G}$ gives:

$$\mathbf{w} = \mathbf{G}\,\mathbf{f}_c$$

Each column of $\mathbf{G}$ is the wrench produced by a unit contact force component. In the plane, a contact at position $\mathbf{r}_i$ with force $\mathbf{f}_i$ contributes force $\mathbf{f}_i$ and moment $r_{i,x}f_{i,y} - r_{i,y}f_{i,x}$.

#### Equilibrium

For an object subject to an external wrench $\mathbf{w}_{ext}$ (gravity, inertia, task loads), static equilibrium requires:

$$\mathbf{G}\,\mathbf{f}_c + \mathbf{w}_{ext} = \mathbf{0}$$

with each contact force inside its friction cone. A solution exists only if the external wrench lies inside the set of wrenches that the contacts can generate.

#### Hand Jacobian and Actuation

Contact forces are produced by the finger joints. With hand Jacobian $\mathbf{J}(\mathbf{q})$ and joint torques $\boldsymbol{\tau}$:

$$\boldsymbol{\tau} = \mathbf{J}^T\mathbf{f}_c$$

For an underactuated hand with transmission matrix $\mathbf{T}$ (joint torque per unit actuator force) and actuator force $\mathbf{f}_a$, and with joint springs $\boldsymbol{\tau}_s(\mathbf{q})$:

$$\mathbf{T}\,\mathbf{f}_a = \mathbf{J}^T\mathbf{f}_c + \boldsymbol{\tau}_s$$

Because $\mathbf{T}\mathbf{f}_a$ spans only an $m$-dimensional subspace (with $m$ the number of actuators), the achievable contact-force vectors form a limited set. The **internal (squeezing) forces** are those in the null space of $\mathbf{G}$, and only some of them can be produced by the available actuation. This is the central constraint of underactuated grasping: the grasp can be stabilized only with the internal forces that the transmission permits.

---

### Closure Concepts

#### Form Closure

A grasp has **form closure** if the contacts, treated as frictionless, prevent all object motion by geometry. For planar objects, at least 4 frictionless point contacts are needed, and for spatial objects at least 7 (for a general body), following the general bound of $n+1$ contacts for $n$ degrees of freedom. Form closure is independent of friction, but the required contact placement is restrictive for a fixed-shape gripper. Envelopment approaches form closure when the fingers and palm surround the object on many sides.

#### Force Closure

A grasp has **force closure** if the contact forces (inside friction cones) can generate a wrench that cancels any external wrench. Equivalent conditions for frictional contacts:

1. The contact wrenches, generated by the cone edge vectors, positively span the wrench space $\mathbb{R}^6$ (or $\mathbb{R}^3$ in the plane).
2. There exists an internal force that lies strictly inside all friction cones (a positive-definite squeeze), so the object can be clamped.

Planar frictional grasps with 2 contacts can achieve force closure only for special geometry (opposing contacts on a line within each other's cones). Three frictional contacts generally suffice in the plane.

**Example**

Two opposing point contacts with friction $\mu = 0.4$ on a flat-sided block hold it in the plane if the line connecting the contacts lies inside both friction cones. The cone half-angle is $\alpha = \arctan 0.4 \approx 21.8^\circ$. If the contacts are offset so that the connecting line makes an angle of $30^\circ$ with the contact normals, the line lies outside the cones, and the grasp fails force closure: the object can slip along the pads.

**Output**

Force closure holds for the aligned case but fails when the misalignment exceeds about $21.8^\circ$. This is an idealized planar check that ignores the object's moment balance and compliance.

#### Form Closure Versus Force Closure in Underactuated Hands

| Property | Form Closure | Force Closure |
| --- | --- | --- |
| Depends on friction | No | Yes |
| Contacts required | More (frictionless) | Fewer |
| Robustness to friction uncertainty | High | Depends on margin |
| Fit to envelopment | Excellent | Excellent |
| Fit to fingertip pinch | Poor | Good, with high friction pads |

---

### Grasp Quality Measures

```mermaid
flowchart TD
    A[Grasp Quality Measures] --> B[Geometric]
    A --> C[Wrench-space]
    A --> D[Stability / Stiffness]
    A --> E[Robustness]
    B --> B1[Contact spread and count]
    B --> B2[Object enclosure ratio]
    C --> C1[Grasp Wrench Space radius epsilon]
    C --> C2[Task Wrench Space coverage]
    C --> C3[Grasp isotropy]
    D --> D1[Grasp stiffness matrix eigenvalues]
    D --> D2[Restoring wrench per displacement]
    E --> E1[Friction margin]
    E --> E2[Position-error tolerance]
    E --> E3[Success rate on object set]
```

#### Friction Margin

For contact $i$, the margin against slip is:

$$\eta_i = 1 - \frac{\|\mathbf{f}_{t,i}\|}{\mu\,f_{n,i}}$$

with $\eta_i=1$ for purely normal loading and $\eta_i=0$ at the slip limit. The grasp margin is the minimum over contacts, $\eta = \min_i \eta_i$. This is a simple, useful, easily measured quantity for adaptive grippers.

#### Grasp Wrench Space and the Epsilon Metric

Let the total normal force budget be normalized, for example $\sum_i f_{n,i} \le 1$ (an $L_1$ limit), or each contact's normal force be bounded by 1 ($L_\infty$ limit). The **grasp wrench space** (GWS) is the set of wrenches that can be produced by admissible contact forces, and it is the convex hull of the contact-cone edge wrenches under the chosen normalization.

The Ferrari–Canny quality measure $\varepsilon$ is the radius of the largest ball, centered at the origin, that fits inside the GWS:

$$\varepsilon = \min_{\|\mathbf{u}\|=1}\; \max_{\mathbf{w}\in \text{GWS}}\; \mathbf{u}\cdot\mathbf{w}$$

A larger $\varepsilon$ means the grasp can resist arbitrary disturbance wrenches with less contact force. $\varepsilon > 0$ if and only if the grasp has force closure (under the chosen normalization). Its value depends on the normalization and on the units used for the torque components, so comparisons should use consistent scaling, commonly by dividing torques by a characteristic object length.

#### Task Wrench Space

Since real tasks do not need to resist all wrenches equally, a **task wrench space** (TWS) can be defined, for example gravity plus expected inertial loads in the direction of motion. The grasp is adequate if the TWS is contained in the GWS. This is a less conservative and more relevant criterion than $\varepsilon$ for a specific application.

#### Python Sketch: Planar Force-Closure and Epsilon Estimate

```python
import numpy as np
from scipy.spatial import ConvexHull

def cone_edges(point, normal, mu):
    """Planar friction-cone edge wrenches for one contact.
    point : (x, y) contact location relative to object center
    normal: inward unit normal (pointing into the object)
    Returns two wrenches [fx, fy, torque]."""
    n = np.asarray(normal, float)
    n = n / np.linalg.norm(n)
    t = np.array([-n[1], n[0]])           # tangent
    r = np.asarray(point, float)
    wrenches = []
    for s in (+1.0, -1.0):
        f = n + s * mu * t
        f = f / np.linalg.norm(f)          # unit-magnitude force on the cone edge
        torque = r[0] * f[1] - r[1] * f[0]
        wrenches.append([f[0], f[1], torque])
    return np.array(wrenches)

def epsilon_metric(contacts, mu, torque_scale=1.0):
    """Ferrari-Canny epsilon for planar contacts (L_inf normalization
    approximated by the convex hull of edge wrenches from each contact,
    combined via the Minkowski-sum of per-contact hulls through all subset sums).
    Practical only for a small number of contacts.
    Returns 0.0 if the origin is not strictly inside the hull."""
    per_contact = []
    for p, n in contacts:
        e = cone_edges(p, n, mu)
        e[:, 2] /= torque_scale
        # each contact contributes the segment from 0 to each edge (nonneg combos, unit bound)
        per_contact.append(np.vstack([np.zeros(3), e]))
    # Minkowski sum of per-contact point sets
    pts = per_contact[0]
    for nxt in per_contact[1:]:
        pts = np.array([a + b for a in pts for b in nxt])
    try:
        hull = ConvexHull(pts)
    except Exception:
        return 0.0
    # hull.equations: [normal (unit), offset]; origin distance to facet = -offset
    dists = -hull.equations[:, -1]
    return float(max(0.0, dists.min()))

# Three-contact planar grasp on a disk of radius 30 mm (torque scaled by radius)
R = 30.0
angles = np.radians([90, 210, 330])
contacts = []
for a in angles:
    p = R * np.array([np.cos(a), np.sin(a)])
    n = -p / np.linalg.norm(p)               # inward normal
    contacts.append((p, n))

for mu in (0.2, 0.5):
    eps = epsilon_metric(contacts, mu, torque_scale=R)
    print(f"mu={mu}: epsilon={eps:.3f}")
```

Expected behavior: $\varepsilon$ is positive for a symmetric three-contact grasp and increases with the friction coefficient $\mu$. The routine is a compact illustration, and production grasp analysis should use a validated library and a chosen normalization convention.

---

### Stability of Underactuated Grasps

#### Distinction Between Static Feasibility and Stability

A grasp can satisfy the equilibrium and friction-cone conditions and still be **unstable**: a small perturbation may grow instead of decay. Stability is a property of the equilibrium of the combined object–hand system, and it depends on how forces change with displacement.

#### Stiffness-Based Stability

Let $\delta\mathbf{x}$ be a small object displacement (with $\delta\mathbf{q}$ the corresponding joint displacements, coupled through contact kinematics). The change in the net wrench on the object defines the **grasp stiffness matrix** $\mathbf{K}_g$:

$$\delta\mathbf{w} = -\mathbf{K}_g\,\delta\mathbf{x}$$

The equilibrium is locally stable if $\mathbf{K}_g$ is positive definite, so the restoring wrench opposes any displacement. For compliant contacts and joints, a common form is:

$$\mathbf{K}_g = \mathbf{G}\left(\mathbf{K}_c^{-1} + \mathbf{J}\mathbf{K}_q^{-1}\mathbf{J}^T\right)^{-1}\mathbf{G}^T + \mathbf{K}_{geo}$$

where $\mathbf{K}_c$ is the contact stiffness, $\mathbf{K}_q$ the joint (actuation plus spring) stiffness, and $\mathbf{K}_{geo}$ the geometric stiffness produced by changing contact geometry under preload. The exact form of $\mathbf{K}_{geo}$ depends on the modeling convention. [Inference] For soft grasps with high internal force, the geometric term can be negative in some directions and reduce or destroy stability, even if the elastic term is positive.

#### The Role of Actuation Stiffness

In an underactuated finger with a single actuator, the "joint stiffness" $\mathbf{K}_q$ includes the effect of the actuator's own compliance and control:

- A **stiff (position-controlled) actuator** locks the actuated coordinate, and the remaining passive DoF are stabilized only by the springs and contacts. The grasp is comparatively stiff along the actuated direction.
- A **force- or current-controlled actuator** (or a back-drivable one) has low impedance, and disturbances can move the actuator, lowering the effective stiffness.
- A **self-locking transmission** (worm gear, ratchet) holds grip force without power, giving high stiffness in the closing direction but less compliance in the opening direction.

#### Unactuated Degrees of Freedom and Null-Space Motion

With $n$ joints and $m$ actuators, there are $n-m$ passive coordinates. Motion in these coordinates is resisted only by joint springs and contact constraints. If a passive coordinate is resisted by neither, it is a **free mode** and the grasp is neutrally stable or unstable along it. Practical designs make sure every passive coordinate is constrained by at least one contact or spring once the grasp is closed. A check is to compute the eigenvalues of the reduced stiffness matrix over the passive coordinates and confirm that they are all positive.

**Example**

A planar two-phalanx finger closes on a cylinder, with contacts on both phalanges. The passive coordinate is the distal joint angle. Using the joint stiffnesses $k_1 = 0.30$ N·m/rad (from the spring at the proximal joint plus the actuator's effective stiffness) and $k_2 = 0.05$ N·m/rad (distal joint spring), and contact stiffnesses that add positive terms of $0.20$ and $0.08$ N·m/rad respectively when mapped to the joints, the diagonal terms are $0.50$ and $0.13$ N·m/rad. With small coupling terms of $0.04$ N·m/rad, the reduced matrix is:

$$\mathbf{K}_r = \begin{bmatrix} 0.50 & 0.04 \\ 0.04 & 0.13 \end{bmatrix}$$

The eigenvalues are approximately $0.503$ and $0.127$. Both are positive, so the finger is stable against small perturbations of either joint.

**Output**

Positive definite reduced stiffness indicates a locally stable finger posture. If the geometric term from preload were large and negative (for example $-0.15$ N·m/rad on the distal diagonal), the distal entry would become $-0.02$ and the matrix would lose positive definiteness, indicating that the distal phalanx could collapse or flip. The figures are illustrative.

#### Contact Force Feasibility

For a single-actuator finger, the contact-maintenance condition from the transmission analysis states that the proximal-to-distal torque ratio must exceed a geometry-dependent threshold for all contacts to remain in compression. When the condition is violated, the proximal contact force becomes negative, meaning that the proximal phalanx loses contact and the grasp degenerates to a fingertip-only grasp. Enveloping stability is therefore tied directly to the transmission design.

---

### Object Envelopment Mechanics

#### What Envelopment Provides

- **Many contacts**: The load is shared, and losing one contact does not cause failure.
- **Geometric constraint**: When fingers wrap beyond the object's equator (the widest section in the plane of closure), the object cannot escape by translation in that plane, approaching form closure.
- **Larger contact area**: Distributed pressure lowers the load on any point, which suits fragile objects.
- **Tolerance to pose error**: The object self-centers as the fingers close.

#### Enclosure Measures

A simple geometric measure of envelopment in the plane is the **enclosure angle** $\Theta$: the total angle of the object's boundary that is covered by finger contacts and palm surface, measured about the object center. A related quantity is the **wrap ratio**:

$$\rho = \frac{L_{contact}}{P_{object}}$$

where $L_{contact}$ is the contacted length of the object's perimeter (or the contact area divided by total surface area in three dimensions) and $P_{object}$ is the perimeter. An enclosure angle exceeding $180^\circ$ about a convex object provides geometric capture in the closure plane, while values near $360^\circ$ approach full form closure.

#### Capstan Effect for Wrapped Flexible Fingers

For a flexible or tendon-driven finger that wraps an object of round section with a wrap angle $\phi_w$ and friction coefficient $\mu$, tension varies along the wrapped length as:

$$T(\phi) = T_0\,e^{-\mu\phi}$$

(with sign depending on the direction of relative sliding). This is a model of the tension drop along a friction-loaded flexible member. It also describes how a flexible wrapped band holds an object: holding capacity grows exponentially with wrap angle. For example, with $\mu = 0.4$ and one full wrap ($\phi_w = 2\pi$), $e^{\mu\phi_w} = e^{2.51} \approx 12.3$. The same relation is why rope-like or belt-like envelopers can hold with small tension, and why friction losses in tendon routing are significant.

#### Enveloping Grasp of a Cylinder

For a planar finger with $n$ phalanges wrapping a cylinder of radius $r$, and assuming ideal contact at the phalanx midpoints, the normal contact forces $f_i$ relate to joint torques by the moment balance discussed previously. For a symmetric equalizing transmission, forces are equal, and each finger contributes $f$ so that the total inward force from $n_f$ fingers is $n_f\,n\,f$ if all contacts are engaged. Object weight $W$ is supported through friction when:

$$\mu \sum_i f_{n,i}\,\cos\gamma_i \ge W$$

where $\gamma_i$ accounts for the orientation of the contact normal relative to the load direction. For an object held from below (fingers under the equator), the normal forces also provide direct **geometric support** in the vertical direction, and the friction demand is greatly reduced. This is why enveloping grasps carry heavy objects with modest actuator force.

**Example**

A three-finger hand encloses a cylinder of mass 1.2 kg (weight $W \approx 11.8$ N) from the side, with friction coefficient $\mu = 0.5$. Each finger provides a single effective contact with normal force $f$ at the fingertip level, contact normals horizontal ($\gamma_i = 0$). The required total normal force for friction-only support is:

$$\sum_i f_{n,i} \ge \frac{W}{\mu} = \frac{11.8}{0.5} = 23.6 \text{ N}$$

With three contacts, this is about 7.9 N each. Applying a safety factor of 2.0 for dynamic loads gives roughly 15.7 N per contact.

**Output**

Each finger contact must supply about 8 N to hold statically by friction and about 16 N with a factor of 2. If the fingers instead wrap beneath the equator so that part of the weight is carried by normal-force components, the requirement drops. The values are idealized and ignore pad compliance and moment balance.

---

### The Closing Process: Ejection and Capture

Stability depends not only on the final grasp but on the path to it. Contacts occur sequentially, and the first contact can push the object away.

#### Ejection Mechanics

Consider the first phalanx contacting an object at a point with normal $\mathbf{n}$ while the rest of the finger continues to move. The contact force on the object has a component along $\mathbf{n}$ and, through friction, along the tangent. If the object is free to move (resting on a surface with friction coefficient $\mu_s$, or held loosely), it accelerates away when the pushing force exceeds the support friction:

$$f_{push} > \mu_s\,m\,g$$

Ejection is more likely when:

- The distal phalanx contacts first with a large force component pushing the object out of the closure.
- The closing speed is high (the object gains momentum before the remaining phalanges arrive).
- Pad friction is low and the object is light.
- The transmission gives large distal torque relative to proximal torque.

#### Capture Strategies

| Strategy | Mechanism | Effect |
| --- | --- | --- |
| Proximal-first closure | Higher proximal torque or lower proximal spring preload | Object is pushed toward the palm and captured |
| Sweeping trajectory | Finger path bends toward the palm | Object is swept into the grasp |
| Slow closure | Lower actuator speed | Lower momentum, less ejection |
| High-friction, compliant pads | Higher friction at first contact | Object is retained |
| Palm-supported approach | Object rests on the palm or a table during closure | Reduces the effect of ejection |
| Guiding geometry | Funnel-shaped palm or finger surfaces | Centers the object |
| Compliant fingers | Passive yielding at first contact | Reduces push force |

#### Closing Sequence and Friction

Dry friction in the finger joints adds hysteresis to the closing sequence. During closing, joint friction opposes motion, so the joint with the smallest breakaway threshold moves first. Different friction in the closing and opening directions can also leave the finger in a different posture after release. Friction should therefore be measured and included in closing simulations.

```mermaid
flowchart TD
    A[Approach with open fingers] --> B[First contact]
    B --> C{Push force exceeds support friction?}
    C -- Yes --> D[Object ejected or displaced]
    C -- No --> E[Object stays; remaining phalanges close]
    E --> F[Progressive wrapping and contact build-up]
    F --> G{All contact forces positive and inside cones?}
    G -- No --> H[Contact loss or slip: re-plan or redesign transmission]
    G -- Yes --> I[Squeeze force builds via transmission]
    I --> J[Stable enveloping grasp]
    J --> K{Disturbance or acceleration}
    K -- Within margin --> J
    K -- Exceeds margin --> L[Slip, rotation, or drop]
```

---

### Dynamic Loads and Transport

During transport, inertial forces add to gravity. The effective load wrench includes:

$$\mathbf{w}_{ext} = \begin{bmatrix} m(\mathbf{g} - \mathbf{a}) \\ \mathbf{r}_{cm}\times m(\mathbf{g}-\mathbf{a}) + \mathbf{I}\dot{\boldsymbol{\omega}} + \boldsymbol{\omega}\times\mathbf{I}\boldsymbol{\omega} \end{bmatrix}$$

with acceleration $\mathbf{a}$ of the gripper, object mass $m$, center of mass offset $\mathbf{r}_{cm}$, and inertia $\mathbf{I}$. A simple design rule is to size the grasp for the peak acceleration expected:

$$\sum_i \mu\,f_{n,i} \ge m\,\left\|\mathbf{g} - \mathbf{a}\right\|\,S_f$$

with a safety factor $S_f$ (often 1.5 to 3 depending on uncertainty and consequences of failure). For high accelerations, a robot planner should limit the acceleration or use trajectories that respect the grasp's wrench capacity.

**Example**

A 0.8 kg object is held by two opposed pads with $\mu = 0.6$ and normal force $N = 10$ N per pad. Static friction capacity is $2 \times 0.6 \times 10 = 12$ N. The object's weight is $0.8\times9.81 = 7.85$ N. If the robot accelerates vertically upward at $a = 5$ m/s$^2$ the effective load is $0.8\times(9.81+5) = 11.85$ N.

**Output**

The safety factor is $12/11.85 \approx 1.01$, essentially no margin at this acceleration. Increasing the normal force to $N = 16$ N gives a capacity of $19.2$ N and a safety factor of about $1.6$. Horizontal acceleration components add vectorially to the tangential load, and would reduce the margin further.

#### Resonance and Oscillation

Compliant grasps have a natural frequency $f_n = \tfrac{1}{2\pi}\sqrt{k_{eq}/m}$. Motion profiles with energy near $f_n$ can excite oscillation and slip. Damping from viscoelastic pads reduces this, and smooth (jerk-limited) trajectories avoid excitation.

---

### Design Guidance for Stable Enveloping Grasps

1. **Set the transmission** so that all contact forces remain positive across the intended object sizes (contact-maintenance condition), with proximal torque generally exceeding distal torque.
2. **Keep the squeeze force inside the transmission's reach.** Compute the internal forces the actuator can generate and confirm they lie inside the friction cones at every contact.
3. **Choose high-friction, moderately compliant pads.** Higher $\mu$ widens the cones, and compliance enlarges the contact area and gives torsional resistance.
4. **Add palm contact.** A palm or thumb opposing the fingers closes the enclosure and provides form-closure-like constraint.
5. **Provide thumb or opposing finger geometry** so that the enclosure angle exceeds $180^\circ$ for the target object range.
6. **Control closing speed and sequence** to avoid ejection. Use proximal-first sequencing or sweeping paths.
7. **Add locking or self-locking** (worm drives, ratchets, brakes) if the grasp must hold without continuous actuator power, remembering that this reduces back-drivability and impact tolerance.
8. **Add stiffness where needed.** Use preload, variable stiffness, or locking to raise $\mathbf{K}_g$ when disturbances are large.
9. **Verify with force-mapping tests** (load cells, tactile film, or pressure-sensitive sensors) that the contact forces match the model.
10. **Validate with object sets** covering the intended range of sizes, shapes, masses, and surface conditions.

---

### Sensing and Monitoring of Grasp Stability

Underactuated hands often have limited sensing, but several cues can indicate stability:

| Signal | Interpretation |
| --- | --- |
| Actuator current or torque | Approximate squeeze force through the transmission |
| Actuator position at stall | Object size estimate and number of engaged phalanges |
| Joint angles (encoders, Hall sensors) | Finger posture, enclosure state |
| Tendon or linkage force (load cell, strain gauge) | Total grip effort |
| Tactile arrays | Contact locations, pressure distribution, incipient slip |
| Vibration or acoustic sensing | Micro-slip detection |
| Force/torque sensor at the wrist | Object weight and load changes |

Slip detection combined with a grip-force increase, the "reflexive" response used in prosthetic and robotic hands, can restore margin when a disturbance appears. A minimal rule increases actuator command by a fixed increment when a slip indicator exceeds a threshold, and it limits force to protect fragile objects.

```python
class SlipReflex:
    """Increase grip effort when a slip indicator crosses a threshold.
    Values are illustrative; tune to the specific gripper and object."""
    def __init__(self, cmd_init, cmd_max, step, slip_thresh, hold_ticks=5):
        self.cmd = cmd_init
        self.cmd_max = cmd_max
        self.step = step
        self.slip_thresh = slip_thresh
        self.hold_ticks = hold_ticks
        self._quiet = 0

    def update(self, slip_signal):
        if slip_signal > self.slip_thresh:
            self.cmd = min(self.cmd_max, self.cmd + self.step)
            self._quiet = 0
        else:
            self._quiet += 1   # optionally relax after a long quiet period
        return self.cmd
```

---

### Testing and Validation

| Test | Purpose | Measurement |
| --- | --- | --- |
| Static hold test | Verify grasp holds object weight | Hold duration, drift |
| Pull-out test | Grasp capacity along axes | Load cell with a slow pull, force at slip |
| Twist test | Torsional capacity | Torque sensor at slip |
| Acceleration/vibration test | Dynamic stability | Shaker or robot trajectories, slip onset |
| Closing test with high-speed video | Ejection behavior | Object motion during closing |
| Contact force mapping | Compare model and hardware | Tactile film, load cells |
| Object-set benchmark | Success rate over sizes and shapes | Repeated pick-and-place trials |
| Perturbation test | Stability margin | Application of small impulses, recovery observation |

```mermaid
flowchart TD
    A[Define objects, loads, and accelerations] --> B[Design transmission and pads]
    B --> C[Model contacts: cones, grasp map, stiffness]
    C --> D{Force closure and positive stiffness?}
    D -- No --> B
    D -- Yes --> E[Simulate closing: ejection and sequence check]
    E --> F{Capture successful?}
    F -- No --> B
    F -- Yes --> G[Prototype and force-map contacts]
    G --> H[Pull, twist, and vibration tests]
    H --> I{Margins meet spec?}
    I -- No --> B
    I -- Yes --> J[Object-set benchmark]
    J --> K[Release design]
```

---

### Common Failure Modes

| Failure | Cause | Remedy |
| --- | --- | --- |
| Object ejected during closing | Distal-first contact, high speed, low friction | Proximal-first transmission, slower closing, sweep path |
| Contact loss on proximal phalanx | Torque ratio below contact-maintenance bound | Increase proximal-to-distal ratio |
| Slip under load | Low friction or normal force | Higher-friction pads, increased squeeze, added contacts |
| Object rotation between pads | Point contacts and off-axis load | Soft-finger pads, wider pads, additional contact |
| Collapse of a passive joint | Negative net stiffness in a passive coordinate | Add spring stiffness, stops, or locking |
| Oscillation during transport | Low natural frequency, low damping | Damped pads, smoother trajectory, higher stiffness |
| Drift over time | Pad creep, tendon stretch, joint wear | Periodic recalibration, low-creep materials |
| Crushing of fragile item | Excess squeeze from stiff transmission | Force limiting, compliant elements, current limiting |

**Conclusion**

Grasp stability in underactuated and adaptive grippers rests on three layers of analysis: static feasibility (contact forces balance the load and lie inside friction cones), mechanical stability (the equilibrium has positive net stiffness in every passive coordinate), and dynamic robustness (the grasp survives the closing process, accelerations, and impacts). Envelopment strengthens all three by adding contacts, geometric constraint, and area, but only if the transmission keeps every contact in compression and the closing sequence captures the object instead of ejecting it. Quality measures such as friction margin, the grasp wrench space radius, and stiffness eigenvalues let designers compare configurations, while pull, twist, vibration, and object-set tests confirm them on hardware. Because friction, compliance, and tolerances shift real behavior from the idealized models, analytical results should guide design and experiments should determine final margins.

**Related Topics**

- Underactuation principles and differential mechanisms
- Adaptive finger linkage design and contact-maintenance conditions
- Whiffletree and load-balancing mechanisms
- Passive compliance and shape adaptation
- Grasp wrench space computation and Ferrari–Canny quality metrics
- Soft-finger contact models and torsional friction
- Slip detection and reflexive grip control with tactile sensing
- Variable stiffness, jamming, and locking for grasp stiffening
- Grasp planning for underactuated hands, including simulation-based approaches
- Benchmarking protocols for grasp robustness and object sets