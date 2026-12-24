## Form Closure and Force Closure

### Overview

**Form closure** and **force closure** are the two classical conditions that certify that a grasp can hold an object against disturbances. Both are statements about a set of contacts between an end-effector and a rigid object.

- **Form closure** (also called kinematic closure or immobilization by geometry) means the contact geometry alone prevents every infinitesimal motion of the object. It does not rely on friction, and it holds while the contacts only push (unilateral contacts).
- **Force closure** means the contacts can apply forces, within their friction limits, that balance any external wrench (force plus torque) on the object. Friction is usually essential, and the end-effector must be able to apply internal "squeeze" forces.

These conditions underlie gripper finger design, workpiece fixturing, grasp planners, and grasp quality metrics. They are binary and scale-invariant: they say that a grasp can resist arbitrary disturbances given enough contact force, not how much force it can resist.

**Key Points**

- Both conditions reduce to one test: do the contact wrenches **positively span** the object's wrench space? Equivalently, do they have full rank and a strictly positive null-space combination?
- Frictionless force closure and form closure are the same condition. Form closure implies force closure for any friction coefficient $\mu\ge 0$ (with pushing contacts); the converse is false.
- Frictionless closure needs at least $n+1$ contacts ($4$ planar, $7$ spatial). Frictional force closure needs fewer (2 planar, 3 spatial with point contacts with friction).
- Closure is a threshold property. Practical design needs margins: the minimum friction coefficient, the Ferrari–Canny $\epsilon$ metric, and force limits.
- Contacts are unilateral (fingers push but do not pull) unless the end-effector uses adhesion, suction, or magnetic attraction.

### Foundations

#### Twists and Wrenches

A **twist** $\xi=[v;\omega]$ describes the instantaneous rigid-body motion of the object (linear velocity $v$, angular velocity $\omega$). A **wrench** $w=[f;\tau]$ stacks a force and a torque. In 3D, $n=6$. In the plane, $n=3$ and the wrench is $[f_x,f_y,\tau]$. Power is the pairing $w^{T}\xi$.

#### Contact Wrench

For a contact at point $p$ with unit inward normal $n_c$ (pointing into the object), a unit normal force produces the wrench

$$w=\begin{bmatrix} n_c \\ p\times n_c \end{bmatrix}$$

In the plane the torque is the scalar $p_x n_{c,y}-p_y n_{c,x}$. Positions are expressed relative to a chosen reference point on the object, usually the center of mass.

#### Contact Models

| Model | Transmits | Force components | Typical use |
| --- | --- | --- | --- |
| Frictionless point contact | Normal force only | 1 | Form-closure analysis |
| Point contact with friction (PCWF) | Normal force plus tangential friction | 3 (3D), 2 (planar) | Rigid fingertip on a rigid part |
| Soft-finger contact (SF) | PCWF plus torsional friction about the normal | 4 (3D) | Elastomer pads, compliant tips |

#### Unilateral Contacts and the Friction Cone

A finger can push but not pull, so the normal force satisfies $f_n\ge 0$. Under Coulomb friction the admissible contact force lies in the **friction cone**

$$FC=\{f_n n_c+f_t:\ \lVert f_t\rVert\le\mu f_n,\ f_n\ge 0\}$$

with half-angle $\alpha=\arctan\mu$. In the plane the cone has two edge vectors $n_c\pm\mu t$ (with $t$ the tangent). In 3D the cone is commonly approximated by an inscribed $m$-sided pyramid. An inscribed pyramid underestimates the true feasible set and is therefore conservative for force-closure tests.

#### Grasp Map

For $k$ contacts, the **grasp map** $G$ maps stacked contact forces $f_c$ to the net wrench on the object:

$$w=Gf_c,\qquad G=\begin{bmatrix}G_1&\cdots&G_k\end{bmatrix}\in\mathbb{R}^{n\times m}$$

Each block $G_i$ maps contact $i$'s force components to an object wrench through the contact wrench basis. **Internal forces** are contact-force combinations in the null space of $G$ ($Gf_{int}=0$). They produce no net wrench on the object and act as the squeeze that lets friction resist external loads.

### Form Closure

#### Definition

A grasp has **form closure** if, with all contacts treated as frictionless and unilateral, the object cannot move at all (to first order), whatever the disturbance. Only the contact geometry matters.

#### Kinematic Formulation (First Order)

A contact with inward normal $n_c$ at point $p$ prevents the object from penetrating the finger. For object twist $\xi=[v;\omega]$, the normal component of the velocity of the contact point on the object must be non-negative:

$$n_c\cdot(v+\omega\times p)=w_i^{T}\xi\ \ge 0$$

where $w_i=[n_c;\,p\times n_c]$. The grasp has first-order form closure if the only twist that satisfies all contact constraints is zero:

$$\{\xi:\ W^{T}\xi\ge 0\}=\{0\},\qquad W=[w_1\ \cdots\ w_k]$$

#### Algebraic Condition

By a theorem of the alternative (Gordan/Farkas), the kinematic condition is equivalent to

$$\operatorname{rank}(W)=n\quad\text{and}\quad\exists\,\lambda>0\ \text{such that}\ W\lambda=0$$

where $\lambda>0$ means every component is strictly positive. Equivalently, the contact wrenches **positively span** $\mathbb{R}^n$:

$$\operatorname{pos}(W)=\{W\lambda:\lambda\ge 0\}=\mathbb{R}^n$$

The rank condition ensures every wrench direction is represented. The strictly positive null vector ensures the object can be squeezed: all contacts can push simultaneously with a net zero wrench, so the grasp is in equilibrium and every contact stays active.

#### Minimum Number of Contacts

| Setting | Lower bound (generic) | Sufficient number |
| --- | --- | --- |
| Planar ($n=3$) | $n+1=4$ (Reuleaux) | 4 suffices for most non-circular shapes; 6 ($2n$) suffices in general |
| Spatial ($n=6$) | $n+1=7$ (Somoff) | 7 suffices for most shapes; 12 ($2n$) in general |

The lower bound $n+1$ follows because $n$ independent wrenches are needed to span $\mathbb{R}^n$, and one more is needed so that a strictly positive combination can equal zero. The $2n$ upper bound comes from the work of Mishra, Schwartz, and Sharir (1987). Later work by Markenscoff, Ni, and Papadimitriou (1990) reported that the lower bounds are achievable for most shapes. Exceptions include rotationally symmetric bodies (circles, spheres, surfaces of revolution) and helical surfaces, which cannot be form-closed by frictionless contacts because rotation about the symmetry axis cannot be blocked.

#### Second-Order Form Closure

First-order analysis treats surfaces as locally flat. When contact curvature is included, a body can be immobilized by fewer contacts, because motions that are allowed at first order may be blocked at second order. Rimon and Burdick showed that curvature effects can reduce the requirement to as few as 3 contacts in the plane and 4 in 3D for suitably curved bodies. Second-order immobility is a statement about motion, not about wrench capacity. The resulting grasp is typically "marginal": it can be immobilized yet resist only small disturbance wrenches, so first-order closure is the usual design standard.

#### Worked Example: Planar Rectangle with Four Contacts

**Example**

Consider a rectangle with half-width $1$ and half-height $0.5$, with the reference point at its center. Four frictionless contacts push inward:

| Contact | Position $p$ | Inward normal | Wrench $[n_x,\,n_y,\,\tau]$ |
| --- | --- | --- | --- |
| C1 (left face) | $(-1,-0.25)$ | $(1,0)$ | $w_1=[1,\ 0,\ 0.25]$ |
| C2 (right face) | $(1,0.25)$ | $(-1,0)$ | $w_2=[-1,\ 0,\ 0.25]$ |
| C3 (top face) | $(0.5,0.5)$ | $(0,-1)$ | $w_3=[0,\ -1,\ -0.5]$ |
| C4 (bottom face) | $(-0.5,-0.5)$ | $(0,1)$ | $w_4=[0,\ 1,\ -0.5]$ |

Rank test: the determinant of $[w_1\ w_2\ w_3]$ is $0.5\ne 0$, so $\operatorname{rank}(W)=3$.

Positive null vector: solve $\lambda_1w_1+\lambda_2w_2+\lambda_3w_3+\lambda_4w_4=0$.

- Force $x$: $\lambda_1-\lambda_2=0$, so $\lambda_1=\lambda_2=a$.
- Force $y$: $-\lambda_3+\lambda_4=0$, so $\lambda_3=\lambda_4=b$.
- Torque: $0.5a-b=0$, so $a=2b$.

Choosing $b=1$ gives $\lambda=(2,2,1,1)>0$. Hence the grasp has form closure. Physically, C1 and C2 form a counter-clockwise couple, and C3 and C4 form an equal clockwise couple, so the object is squeezed in both axes with no net wrench.

Counter-check: four contacts whose normals all pass through the center (centered contacts on each face) give torque $0$ for every contact. The rank drops to 2 and form closure fails, because nothing blocks rotation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 390" width="640" height="390" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Planar Form Closure with Four Frictionless Contacts (svg_diagram)</title>
<rect width="640" height="390" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Planar Form Closure with Four Frictionless Contacts (svg_diagram)</text>
<rect x="160" y="110" width="320" height="160" fill="#dbe7f5" stroke="#2c3e50" stroke-width="2" />
<circle cx="320" cy="190" r="3" fill="#222222" />
<text x="328" y="206" font-size="12" fill="#222222">O (reference point)</text>
<line x1="100" y1="230" x2="156" y2="230" stroke="#c0392b" stroke-width="3" marker-end="url(#fcArr)" />
<line x1="540" y1="150" x2="484" y2="150" stroke="#c0392b" stroke-width="3" marker-end="url(#fcArr)" />
<line x1="400" y1="56" x2="400" y2="106" stroke="#c0392b" stroke-width="3" marker-end="url(#fcArr)" />
<line x1="240" y1="324" x2="240" y2="274" stroke="#c0392b" stroke-width="3" marker-end="url(#fcArr)" />
<circle cx="160" cy="230" r="4" fill="#c0392b" />
<circle cx="480" cy="150" r="4" fill="#c0392b" />
<circle cx="400" cy="110" r="4" fill="#c0392b" />
<circle cx="240" cy="270" r="4" fill="#c0392b" />
<text x="78" y="224" text-anchor="middle" fill="#c0392b">C1</text>
<text x="562" y="144" text-anchor="middle" fill="#c0392b">C2</text>
<text x="422" y="72" text-anchor="middle" fill="#c0392b">C3</text>
<text x="262" y="320" text-anchor="middle" fill="#c0392b">C4</text>
<text x="320" y="346" text-anchor="middle" font-size="12" fill="#222222">w1=(1, 0, 0.25) w2=(-1, 0, 0.25) w3=(0, -1, -0.5) w4=(0, 1, -0.5)</text>
<text x="320" y="364" text-anchor="middle" font-size="12" fill="#222222">2·w1 + 2·w2 + w3 + w4 = 0, rank(W) = 3, so the wrenches positively span the plane.</text>
<text x="320" y="382" text-anchor="middle" font-size="12" fill="#222222">Arrows show the finger push direction (inward normals).</text>
</svg>

### Force Closure

#### Definition

A grasp has **force closure** if, for every external wrench $w_{ext}$, there exist contact forces inside the friction cones (with non-negative normal components) that balance it:

$$\forall\,w_{ext}\in\mathbb{R}^n\ \ \exists f_c\in FC:\ Gf_c=-w_{ext}$$

Here $FC$ is the product of the individual contact friction cones. The statement is scale-invariant: if a wrench can be balanced, a scaled copy can be balanced with scaled forces. Force closure therefore says nothing about how large the required forces are. Actuator limits and contact force limits determine the actual capacity.

#### Algebraic Condition

A standard result (Nguyen, Murray–Li–Sastry) states that a grasp has force closure if and only if

$$\operatorname{rank}(G)=n\quad\text{and}\quad\exists\,f_{int}\in\operatorname{int}(FC):\ Gf_{int}=0$$

That is, the grasp map has full row rank and there is an internal force strictly inside every friction cone. The interior requirement ensures every contact retains a positive normal force and a margin against slip.

#### Primitive Wrench Formulation

Let each friction cone be represented by edge (primitive) forces. For the planar case there are two per contact: $n_c\pm\mu t$. Map each primitive force to a wrench $w_{ij}$ with the same wrench formula as the frictionless case. Then force closure is equivalent to the primitive wrenches positively spanning $\mathbb{R}^n$:

$$\operatorname{rank}(W_p)=n,\qquad \exists\,\lambda>0:\ W_p\lambda=0$$

Setting $\mu=0$ collapses the two edges of each contact to one force direction, recovering the form-closure test. This is the algebraic reason that frictionless force closure and form closure are the same condition.

#### Antipodal Grasp Condition (Planar, Two Contacts)

Two frictional point contacts yield planar force closure if and only if the line joining the contacts lies inside both friction cones. Let $d$ be the unit vector from contact 1 to contact 2, and $n_1$, $n_2$ the inward unit normals:

$$\angle(d,n_1)\le\alpha\quad\text{and}\quad\angle(-d,n_2)\le\alpha,\qquad \alpha=\arctan\mu$$

(For strict interior force closure, use strict inequalities.) A grasp of this type is called **antipodal**. The same idea defines the **minimum friction coefficient** for force closure of a two-contact planar grasp:

$$\mu_{min}=\tan\theta_{max}$$

where $\theta_{max}$ is the larger of the two angles between the contact line and the contact normals.

**Example**

A parallel-jaw gripper pinches a part across two parallel faces that are $40\ \text{mm}$ apart. Because of a positioning error, the contact points are offset laterally by $15\ \text{mm}$.

$$\theta=\arctan\frac{15}{40}\approx 20.6^\circ,\qquad \mu_{min}=\tan\theta=0.375$$

- With $\mu=0.3$ ($\alpha\approx 16.7^\circ$), the contact line lies outside the cones, so there is no force closure. The part is expected to rotate or slip under load.
- With $\mu=0.5$ ($\alpha\approx 26.6^\circ$), the contact line is inside both cones and the grasp has force closure.

**Conclusion of the example**: the same lateral error that is harmless with a high-friction elastomer pad can break the grasp on a bare metal jaw. Typical friction coefficients are approximate and vary with surface, contamination, and load, so measure $\mu$ for the actual pad and part pair.

#### Minimum Number of Contacts for Force Closure

| Contact model | Planar | Spatial |
| --- | --- | --- |
| Frictionless | 4 (same as form closure) | 7 (same as form closure) |
| Point contact with friction (PCWF) | 2 (antipodal) | 3 (non-collinear contacts, general shapes) |
| Soft-finger contact (SF) | 2 | 2 (antipodal, including torsional friction) |

Two PCWF contacts in 3D cannot resist a torque about the line joining them, since neither contact transmits moment about that line. Soft-finger contacts provide torsional friction and close this gap, which is why two elastomer pads can hold a part in 3D when the contact patches are large enough.

#### Controllable Internal Forces

Force closure as defined above is a property of the contact wrenches. A physical hand must also be able to generate the required squeeze. Joint torques relate to contact forces through the hand Jacobian:

$$\tau=J_h^{T}f_c$$

The internal force required by the closure condition must be realizable by actuators within torque and force limits. A grasp can satisfy the mathematical condition and still fail in practice if the mechanism cannot produce (or hold) that internal force, for example because of limited motor torque, backlash, or an underactuated linkage that fixes the force distribution. Hand-specific analysis is needed to confirm this.

### Comparing the Two Conditions

| Aspect | Form closure | Force closure |
| --- | --- | --- |
| Relies on | Contact geometry (shape, positions, normals) | Geometry plus friction plus applied contact forces |
| Friction | Not required (frictionless contacts) | Usually essential |
| Internal squeeze | Needed to keep unilateral contacts engaged, not to create resistance | Essential: friction resists loads only under normal force |
| Minimum contacts | $n+1$ (4 planar, 7 spatial) | 2 planar, 3 spatial (PCWF) or 2 spatial (SF) |
| Hardware demand | Custom jaw or fixture geometry, often part-specific | General-purpose fingers, force control or compliance |
| Robustness to friction uncertainty | High (independent of $\mu$) | Depends on the margin to $\mu_{min}$ |
| Typical use | Fixtures, nests, shape-matched jaws | Parallel-jaw pinch, multi-finger hands, soft grippers |
| Sensitivity to contact placement error | Moderate (geometry must align) | Can be high for antipodal grasps |

### Relationship Between Concepts

```mermaid
flowchart TD
    FC0["Form closure: frictionless, geometry only"] -->|"implies, for any mu >= 0 with pushing contacts"| FC1["Force closure: friction cones, full rank, interior internal force"]
    FC1 -->|"implies"| EQ["Equilibrium grasp: nonzero internal force in friction cones"]
    FC1 -.->|"does not imply"| FC0
    SO["Second-order immobility: curvature blocks motion"] -.->|"motion blocked, but wrench capacity may be marginal"| FC1
    CG["Caging: object confined to a bounded region"] -.->|"weaker: object may still move inside the cage"| SO
```

Closure properties form a hierarchy of strength. Form closure is the strongest geometric guarantee. Force closure adds friction and relies on internal forces. An equilibrium grasp only guarantees that some contact force combination balances to zero, which is weaker because it does not require full rank. Caging is a separate topological concept: the object cannot leave a bounded region but may still move inside it.

### Special Cases and Degenerate Geometries

| Case | What happens | Consequence |
| --- | --- | --- |
| Circle or sphere with frictionless contacts | All normals pass through the center, so every contact torque about the center is zero | No form closure, regardless of the number of contacts |
| Circle with friction (e.g., three contacts at $120^\circ$) | Tangential friction supplies torque | Force closure holds for any $\mu>0$ in the idealized model |
| Surface of revolution or helical shape | Motion along or about the symmetry axis (or screw axis) is unblocked | Frictionless closure impossible; friction or additional geometry needed |
| Parallel flat faces, centered pinch | Contact line along both normals | Antipodal force closure for any $\mu>0$, not form closure |
| Collinear contacts (3D, PCWF) | Cannot resist torque about the contact line | Fewer than expected wrench directions; needs a non-collinear third contact or soft-finger torsion |
| Contacts with non-positively-spanning normals (e.g., all on one side) | No wrench in the opposing half-space | Rank may be full, but no strictly positive null vector exists |
| Attractive contacts (suction, magnet, electroadhesion) | Contacts can pull (bilateral) | The unilateral constraint no longer holds, so closure conditions differ and fewer contacts suffice |

### Beyond Binary Closure: Margins and Quality

Closure is a threshold property. Practical grasp evaluation uses margins and quality measures.

#### Minimum Friction Coefficient

$\mu_{min}$ is the smallest $\mu$ for which the grasp retains force closure. A grasp with $\mu_{min}$ far below the real friction coefficient is robust to friction uncertainty. A grasp with $\mu_{min}$ close to the real $\mu$ is fragile.

#### Ferrari–Canny Metric

Let $\mathcal{W}$ be the grasp wrench space, the convex hull of primitive wrenches generated by bounded contact forces (for example, unit normal force per contact). The Ferrari–Canny metric is the radius of the largest origin-centered ball contained in $\mathcal{W}$:

$$\epsilon=\min_{w\in\partial\mathcal{W}}\lVert w\rVert$$

If the origin is not strictly inside $\mathcal{W}$, then $\epsilon=0$ and the grasp has no force closure. The value depends on how torque is scaled against force (for example, divided by a characteristic length $\rho$), so compare $\epsilon$ values only under the same normalization and the same contact force bounding rule.

#### Force Required to Resist a Specific Disturbance

Closure says the wrench can be balanced; the quantity of interest in design is how much force is needed. For a known external wrench $w_{ext}$ (gravity, inertia, process forces), solve the **grasp force optimization**:

$$\min_{f_c}\ \max_i f_{n,i}\quad\text{subject to}\quad Gf_c=-w_{ext},\ f_i\in FC_i$$

This is a convex program (an LP with polyhedral cone approximations). The optimum gives the smallest peak normal force. Add a safety factor on top. Typical factors of about 1.5 to 3 are common for friction grips [Inference: the appropriate value depends on the application, measurement uncertainty, and the manufacturer's guidance].

#### Contact Position and Friction Uncertainty

Real grasps have localization error, finger compliance, and friction variability. A robust assessment samples contact positions and $\mu$ and reports the fraction of samples that retain force closure, or the worst-case $\epsilon$. Learning-based grasp planners often train on this kind of robustness label.

### Computational Test Workflow

```mermaid
flowchart TD
    A["Contacts: positions and inward normals"] --> B["Choose contact model and friction coefficient mu"]
    B --> C["Build wrench columns: one per contact (frictionless) or per cone edge (friction)"]
    C --> D{"rank(W) = n?"}
    D -->|"No"| X["No closure: some wrench direction cannot be resisted"]
    D -->|"Yes"| E["LP: find lambda >= 1 with W lambda = 0"]
    E -->|"Infeasible"| X
    E -->|"Feasible"| F{"mu = 0?"}
    F -->|"Yes"| G["Form closure"]
    F -->|"No"| H["Force closure"]
    G --> I["Compute margins: epsilon, mu_min"]
    H --> I
```

The LP uses the lower bound $\lambda\ge 1$ in place of $\lambda>0$. Because the null-space condition $W\lambda=0$ is invariant under positive scaling, a strictly positive solution exists if and only if one with all components at least 1 exists.

### Implementation Example (Planar)

The following Python code tests form closure and force closure by combining a rank test with a linear program, and computes the Ferrari–Canny-style metric and the minimum friction coefficient by bisection. It uses NumPy and SciPy.

**Example**

```python
import numpy as np
from scipy.optimize import linprog
from scipy.spatial import ConvexHull


def unit(v):
    v = np.asarray(v, dtype=float)
    return v / np.linalg.norm(v)


def wrench_planar(p, f, rho=1.0):
    """Planar wrench [fx, fy, tau/rho] of force f applied at point p."""
    return np.array([f[0], f[1], (p[0] * f[1] - p[1] * f[0]) / rho])


def frictionless_wrenches(contacts, rho=1.0):
    return np.column_stack([wrench_planar(p, unit(n), rho) for p, n in contacts])


def friction_edge_wrenches(contacts, mu, rho=1.0):
    cols = []
    for p, n in contacts:
        n = unit(n)
        t = np.array([-n[1], n[0]])
        for s in (+1.0, -1.0):
            f = n + s * mu * t            # unit normal component
            cols.append(wrench_planar(p, f, rho))
    return np.column_stack(cols)


def positively_spans(W):
    """True if columns of W positively span R^n (origin strictly interior)."""
    n, k = W.shape
    if np.linalg.matrix_rank(W) < n:
        return False
    res = linprog(c=np.zeros(k), A_eq=W, b_eq=np.zeros(n),
                  bounds=[(1.0, None)] * k, method="highs")
    return res.status == 0


def epsilon_metric(W):
    """Radius of the largest origin-centered ball inside conv(W's columns)."""
    try:
        hull = ConvexHull(W.T)
    except Exception:                      # degenerate (lower-dimensional) hull
        return 0.0
    return max(0.0, float((-hull.equations[:, -1]).min()))


def min_mu(contacts, rho=1.0, hi=3.0, iters=40):
    if not positively_spans(friction_edge_wrenches(contacts, hi, rho)):
        return None
    lo = 0.0
    for _ in range(iters):
        mid = 0.5 * (lo + hi)
        if positively_spans(friction_edge_wrenches(contacts, mid, rho)):
            hi = mid
        else:
            lo = mid
    return hi


def report(name, contacts, mu, rho):
    form = positively_spans(frictionless_wrenches(contacts, rho))
    Wf = friction_edge_wrenches(contacts, mu, rho)
    force = positively_spans(Wf)
    eps = epsilon_metric(Wf) if force else 0.0
    mmin = min_mu(contacts, rho)
    mm = "none" if mmin is None else f"{mmin:.3f}"
    print(f"{name:26s}| form: {str(form):5s}| force (mu={mu}): {str(force):5s}"
          f"| eps: {eps:.3f} | mu_min: {mm}")


if __name__ == "__main__":
    rect = [((-1.0, -0.25), (1.0, 0.0)),
            ((1.0, 0.25), (-1.0, 0.0)),
            ((0.5, 0.5), (0.0, -1.0)),
            ((-0.5, -0.5), (0.0, 1.0))]
    report("rectangle, 4 contacts", rect, 0.3, 1.0)

    pinch = [((-0.02, 0.0), (1.0, 0.0)), ((0.02, 0.0), (-1.0, 0.0))]
    report("pinch, centered", pinch, 0.5, 0.02)

    off = [((-0.02, 0.0), (1.0, 0.0)), ((0.02, 0.015), (-1.0, 0.0))]
    report("pinch, 15 mm offset", off, 0.3, 0.02)
    report("pinch, 15 mm offset", off, 0.5, 0.02)

    circle = [((np.cos(a), np.sin(a)), (-np.cos(a), -np.sin(a)))
              for a in np.deg2rad([90.0, 210.0, 330.0])]
    report("circle, 3 contacts", circle, 0.3, 1.0)
```

**Output**



```
rectangle, 4 contacts     | form: True | force (mu=0.3): True | eps: 0.417 | mu_min: 0.000
pinch, centered           | form: False| force (mu=0.5): True | eps: 0.333 | mu_min: 0.000
pinch, 15 mm offset       | form: False| force (mu=0.3): False| eps: 0.000 | mu_min: 0.375
pinch, 15 mm offset       | form: False| force (mu=0.5): True | eps: 0.075 | mu_min: 0.375
circle, 3 contacts        | form: False| force (mu=0.3): True | eps: 0.300 | mu_min: 0.000
```

**Key Points of the Example**

- The four-contact rectangle satisfies form closure (and therefore force closure for any $\mu$), matching the hand calculation.
- The centered two-contact pinch has no form closure (two contacts cannot satisfy $k\ge n+1$) but has force closure for any $\mu>0$. A printed `mu_min` of `0.000` means "any positive $\mu$" at the bisection resolution.
- The 15 mm offset pinch has $\mu_{min}=0.375$, matching $\tan(20.6^\circ)$. It fails at $\mu=0.3$ and succeeds at $\mu=0.5$, with a much smaller $\epsilon$ than the centered pinch, which reflects reduced robustness.
- The circle with three contacts has no frictionless closure but achieves force closure with friction.
- The $\epsilon$ values depend on the normalization length $\rho$ and on using unit normal force per contact. Exact numbers can differ slightly with floating-point behavior and library versions.

### Applications in End-Effectors and Fixtures

#### Gripper Finger and Jaw Design

| Design | Closure type | Notes |
| --- | --- | --- |
| Parallel-jaw gripper on flat opposed faces | Antipodal force closure (friction) | Simple and flexible. Needs adequate $\mu$, grip force, and pad area for torsion. |
| V-jaw (prismatic) on a cylinder | Force closure with friction; frictionless closure impossible for a circular cross-section | V-faces provide self-centering and effective friction multiplication. |
| Shape-matched jaws or nests | Form closure (plus clamping force) | Low grip force and high repeatability, but part-specific. |
| Three-finger gripper on spherical or cylindrical parts | Force closure with friction, often with soft contacts for torsion | Enveloping geometry tolerates pose error. |
| Underactuated adaptive fingers | Force closure through passive contact adaptation | Internal force distribution is set by the mechanism rather than by control. |
| Vacuum cup, magnet, electroadhesion | Bilateral (attractive) contact; classical unilateral analysis does not apply directly | Capacity depends on seal quality, surface, and shear/peel loads. |

#### Workholding and Fixture Design

Fixtures traditionally rely on form closure. The **3-2-1 locating principle** places six locators (three on the primary plane, two on the secondary, one on the tertiary) to fix all six degrees of freedom of a rigid prismatic workpiece. These locators are unilateral, so at least one clamp is added to push the part against them. Together the locators and clamp realize the seven-contact form closure (or force closure when friction at the clamp and locators is included).

#### Grasp Planning

Planners use these conditions in several ways:

- Antipodal samplers generate candidate pairs of contact points on a mesh and keep those whose contact line lies inside both friction cones.
- Analytic planners maximize $\epsilon$ or minimize $\mu_{min}$ over contact placements.
- Learned planners predict a success probability and use closure tests as filters, labels, or training targets.

[Inference] Reported success rates from learned planners depend on object sets, sensors, and hardware, so verify analytic closure results with physical trials rather than assuming a transfer from simulation.

### Assumptions and Limitations

| Assumption | Why it matters | Effect if violated |
| --- | --- | --- |
| Rigid bodies and point contacts | Foundation of the wrench model | Compliance and finite contact patches change load sharing and add torsional capacity not captured by point models |
| Coulomb friction | Sets the friction cone | Real friction can depend on normal load, velocity, and contamination; elastomers often deviate from a constant $\mu$ |
| Quasi-static loading | Excludes inertial transients | High acceleration or impact needs a dynamic analysis (inertial wrenches can be folded into $w_{ext}$ for quasi-static estimates) |
| Unilateral contacts | Defines the $f_n\ge 0$ constraint | Suction and magnetic contacts need a modified model |
| First-order geometry | Treats surfaces as locally flat | Curvature effects can immobilize with fewer contacts, but wrench capacity may be marginal |
| Contacts fixed during disturbance | Contact locations do not change | Rolling, sliding, or finger compliance can move contacts and invalidate the original closure result |
| Actuators can generate the internal forces | Needed for real force closure | Limited torque, backlash, or mechanism structure can prevent realizing the closure forces |

Behavior of real grippers varies with finger stiffness, pad wear, and calibration, so treat closure results as necessary conditions to validate with measurements and physical tests.

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Treating force closure as a force capacity | Closure is scale-invariant and says nothing about magnitude | Size contact forces using the grasp force optimization and a safety factor |
| Counting contacts without checking wrench rank | Collinear or concurrent normals give rank deficiency | Always test $\operatorname{rank}(W)=n$ |
| Ignoring the strictly positive null vector | Contacts may span the space yet not be squeezable | Test for $\lambda>0$ with $W\lambda=0$ |
| Assuming two pads always give closure in 3D | PCWF contacts cannot resist torque about the contact line | Use soft-finger contacts, larger pad areas, or a third contact |
| Using the nominal $\mu$ only | Friction varies | Compare $\mu_{min}$ with a conservative measured $\mu$ |
| Assuming form closure without friction means no squeeze is needed | Unilateral contacts need preload to stay engaged | Apply clamping or grip force to keep contacts active |
| Using a circle or sphere for frictionless form closure | Rotation about the center is unconstrained | Add friction or non-axisymmetric features |

**Conclusion**

Form closure and force closure give a precise language for what it means for a grasp to hold. Form closure is a purely geometric property, achieved with at least $n+1$ unilateral contacts that positively span the wrench space. Force closure adds friction, which reduces the contact count (two in the plane, three in space with point contacts with friction) but makes the grasp depend on friction coefficients and on the hand's ability to generate internal forces. Both reduce to a rank test plus a search for a strictly positive null-space combination, which is easy to compute with a linear program. Quantitative margins ($\mu_{min}$, $\epsilon$, required force) turn the yes/no answer into design guidance, and physical validation covers what rigid-body Coulomb models leave out.

**Related Topics**

- Grasp wrench space and the Ferrari–Canny quality metrics
- Contact modeling: Hertzian contact, soft-finger torsional friction, friction cone linearization
- Grasp force optimization (convex programming over friction cones)
- Second-order immobility and caging
- Fixture design and the 3-2-1 locating principle
- Underactuated and adaptive hands: internal force distribution
- Antipodal grasp sampling and learning-based grasp planning
- Tactile sensing for slip detection and closure verification
- In-hand manipulation and regrasping
- Attractive contact models for vacuum, magnetic, and electroadhesive grippers