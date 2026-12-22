## Grasp Matrix and Wrench Space

### Introduction

A robotic grasp is a set of contacts between the end-effector's fingers or pads and an object. Two questions decide whether the grasp works:

1. **How do contact forces map into forces and torques on the object?** The grasp matrix (grasp map) $G$ answers this.
2. **Which object-level forces and torques can the contacts resist or generate?** The wrench space answers this, and its shape determines whether the grasp is stable, how strong it is, and how much actuator force it needs.

These two constructs underpin analytical grasp synthesis, gripper and finger design, grasp planning, and quality scoring. They apply to parallel-jaw grippers, multi-finger hands, vacuum or soft-finger pads, and fixtures that hold parts by contact.

**Key Points**

- A **wrench** $w=[f;\tau]$ stacks force and torque into one vector (6D in 3D, 3D in the plane).
- $G$ maps stacked contact forces to the net wrench they exert on the object: $w_o=Gf_c$.
- The set of wrenches a grasp can exert, built from friction-cone-constrained contact forces, is the **grasp wrench space**.
- **Force closure** means that set covers all of $\mathbb{R}^6$. Numerically, the origin lies strictly inside the convex hull of the primitive contact wrenches.
- Quality metrics such as the Ferrari–Canny $\epsilon$ measure how far the origin sits from the hull boundary.

---

### Prerequisites and Notation

#### Wrenches and twists

A **wrench** applied to a rigid body is a force $f\in\mathbb{R}^3$ plus a torque $\tau\in\mathbb{R}^3$, written in a chosen reference frame and about a chosen reference point:

$$w=\begin{bmatrix}f\\\tau\end{bmatrix}\in\mathbb{R}^6$$

A force $f$ applied at position $p$ (relative to the reference point) produces torque $\tau=p\times f=\hat{p}f$, where $\hat{p}$ is the $3\times3$ skew-symmetric (cross-product) matrix of $p$.

A **twist** $V=[v;\omega]$ stacks linear and angular velocity. With the same ordering, the instantaneous power is $w^{T}V=f\cdot v+\tau\cdot\omega$. This gives a duality: wrenches and twists are dual spaces, and the transpose of a wrench map acts on twists.

#### Wrench transformation between frames

If frame $C$ has pose $g_{oc}=(p,R)$ in the object frame $O$ (position $p$, rotation $R$), a wrench expressed in $C$ becomes a wrench in $O$ via:

$$w_o=\mathrm{Ad}_{g_{oc}}^{-T}\,w_c,\qquad \mathrm{Ad}_{g_{oc}}^{-T}=\begin{bmatrix}R&0\\\hat{p}R&R\end{bmatrix}$$

The force rotates by $R$. The torque is the rotated torque plus the moment of the rotated force about the origin of $O$.

**Notation used throughout**

| Symbol | Meaning |
| --- | --- |
| $k$ | Number of contacts |
| $n_i$ | Number of force components contact $i$ can transmit |
| $m=\sum_i n_i$ | Total contact-force dimension |
| $f_{c,i}$ | Contact force/moment components of contact $i$ in its own frame |
| $B_i$ | Wrench basis matrix of contact model $i$ |
| $G$ | Grasp matrix, $G\in\mathbb{R}^{6\times m}$ (or $3\times m$ planar) |
| $FC_i$ | Friction cone (generalized) of contact $i$ |
| $\mu$ | Coulomb friction coefficient |
| $\gamma$ | Torsional friction coefficient (units of length) |

---

### Contact Models and Friction Cones

Each contact is described in a local frame $C_i$ whose $z$-axis is the **inward** surface normal (pointing from the finger into the object), with $x,y$ tangent.

**Coulomb friction cone.** Contact force components $f_x,f_y$ (tangential) and $f_z=f_n$ (normal) are admissible if:

$$f_n\ge 0,\qquad \sqrt{f_x^2+f_y^2}\le \mu f_n$$

The cone half-angle is $\alpha=\arctan\mu$. In the plane, the cone has two edges $f_n n\pm\mu f_n t$.

**Torsional friction (soft-finger).** A finite contact patch can also resist a moment about the normal. A common decoupled model adds:

$$|\tau_n|\le \gamma f_n$$

A coupled "limit surface" ellipsoidal model is also widely used for combined shear and torsion:

$$\left(\frac{\sqrt{f_x^2+f_y^2}}{\mu f_n}\right)^2+\left(\frac{|\tau_n|}{\gamma f_n}\right)^2\le 1$$

For a circular patch of radius $a$ under uniform pressure, $\gamma\approx\tfrac{2}{3}\mu a$ is a frequently used estimate. Real values depend on pad compliance, pressure distribution, and surface condition, so validate experimentally.

#### Contact model summary

| Model | Abbrev. | Transmits | $n_i$ | Wrench basis $B_i$ (3D, columns in $[f;\tau]$) |
| --- | --- | --- | --- | --- |
| Frictionless point contact | PCWOF | Normal force only | 1 | $e_3$ |
| Point contact with friction | PCWF | Normal + 2 tangential forces | 3 | $e_1,e_2,e_3$ |
| Soft-finger contact | SF | PCWF + torsion about normal | 4 | $e_1,e_2,e_3,e_6$ |

Written out:

$$B_{\mathrm{PCWOF}}=\begin{bmatrix}0&0&1&0&0&0\end{bmatrix}^T,\quad B_{\mathrm{PCWF}}=\begin{bmatrix}I_3\\0_{3\times3}\end{bmatrix},\quad B_{\mathrm{SF}}=\begin{bmatrix}I_3&0\\0_{3\times 3}&e_3\end{bmatrix}$$

where $B_{\mathrm{SF}}\in\mathbb{R}^{6\times4}$ has a final column selecting the torque about the contact normal.

The contact wrench in the contact frame is $F_{c,i}=B_if_{c,i}$ with $f_{c,i}\in FC_i$.

---

### The Grasp Matrix

#### Definition

Each contact contributes a block that maps its local contact force vector into an object-frame wrench:

$$G_i=\mathrm{Ad}_{g_{oc_i}}^{-T}B_i\in\mathbb{R}^{6\times n_i}$$

Stacking all contacts gives the **grasp matrix**:

$$G=\begin{bmatrix}G_1&G_2&\cdots&G_k\end{bmatrix}\in\mathbb{R}^{6\times m},\qquad w_o=G\,f_c$$

where $f_c=[f_{c,1};\dots;f_{c,k}]$. The net wrench the contacts apply to the object is $w_o$. For equilibrium against an external wrench $w_{ext}$ (gravity, inertia, process forces) in the same frame:

$$G\,f_c=-w_{ext}$$

Choosing the object frame origin at the center of mass makes gravity a pure force and keeps the numbers easy to interpret.

#### Kinematic duality

The transpose of the grasp matrix maps an object twist $V_o$ to the velocity components that each contact point must sustain, expressed in the contact frames:

$$v_c=G^TV_o$$

If a finger has Jacobian $J_h$ (joint rates to contact-point velocity in the contact frames), then maintaining contact without slip requires:

$$J_h\dot{\theta}=G^TV_o$$

and joint torques relate to contact forces by:

$$\tau_{joint}=J_h^Tf_c$$

Together, $Gf_c=-w_{ext}$ (force balance), $\tau_{joint}=J_h^Tf_c$ (actuation), and $J_h\dot\theta=G^TV_o$ (kinematics) are the **grasp equations** for a hand.

#### Structural properties

| Property | Interpretation |
| --- | --- |
| $\mathrm{rank}(G)=6$ (3 in plane) | Contacts can generate a wrench in every direction in principle, with signs still limited by unilateral constraints |
| $\mathcal{N}(G)$ (null space) | **Internal forces**: contact force patterns producing zero net wrench (squeezing) |
| $\mathcal{R}(G)$ (range) | Object wrenches the contacts can produce |
| $\mathcal{N}(G^T)$ | Object twists that produce no contact-point motion: **unconstrained object motions** (the grasp does not restrain them) |
| $\mathcal{R}(G^T)\subseteq\mathcal{R}(J_h)$ | Hand can impart any motion the contacts allow (manipulability) |
| $\mathcal{N}(J_h^T)\cap\mathcal{N}(G)$ | Internal forces carried by the mechanism structure without joint torque |

Internal forces matter for design. Force closure requires an internal force strictly inside the friction cones, which is the "squeeze" a gripper applies. Internal forces in $\mathcal{N}(J_h^T)$ require no joint torque, so they are free to hold, while those outside $\mathcal{N}(J_h^T)$ must be actively produced.

---

### Worked Example: Planar Two-Contact Grasp

A parallel-jaw gripper pinches a rectangular block of width 40 mm. The object frame $O$ is at the center of mass. The contacts are on opposite faces, offset 5 mm above the center of mass in $y$. Each contact has a friction coefficient of $\mu=0.5$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 300" width="520" height="300" role="img" font-family="sans-serif" font-size="13">
<title>(svg_diagram) Planar Two-Contact Frictional Grasp</title>
<text x="260" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">(svg_diagram) Planar Two-Contact Frictional Grasp</text>
<rect x="170" y="80" width="180" height="140" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="2" />
<rect x="120" y="100" width="50" height="100" fill="currentColor" fill-opacity="0.25" stroke="currentColor" stroke-width="2" />
<rect x="350" y="100" width="50" height="100" fill="currentColor" fill-opacity="0.25" stroke="currentColor" stroke-width="2" />
<text x="145" y="92" text-anchor="middle" fill="currentColor">jaw 1</text>
<text x="375" y="92" text-anchor="middle" fill="currentColor">jaw 2</text>
<line x1="170" y1="140" x2="224" y2="113" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="170" y1="140" x2="224" y2="167" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="350" y1="140" x2="296" y2="113" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="350" y1="140" x2="296" y2="167" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="170" y1="140" x2="225" y2="140" stroke="currentColor" stroke-width="2.5" marker-end="url(#arr)" />
<line x1="350" y1="140" x2="295" y2="140" stroke="currentColor" stroke-width="2.5" marker-end="url(#arr)" />
<line x1="170" y1="140" x2="170" y2="105" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="350" y1="140" x2="350" y2="105" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<circle cx="170" cy="140" r="4" fill="currentColor" />
<circle cx="350" cy="140" r="4" fill="currentColor" />
<text x="205" y="133" text-anchor="middle" fill="currentColor">n1</text>
<text x="315" y="133" text-anchor="middle" fill="currentColor">n2</text>
<text x="158" y="125" text-anchor="end" fill="currentColor">t1</text>
<text x="362" y="125" fill="currentColor">t2</text>
<line x1="260" y1="150" x2="305" y2="150" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="260" y1="150" x2="260" y2="195" stroke="currentColor" stroke-width="0" />
<line x1="260" y1="150" x2="260" y2="105" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<circle cx="260" cy="150" r="4" fill="currentColor" />
<text x="312" y="155" fill="currentColor">x_o</text>
<text x="266" y="104" fill="currentColor">y_o</text>
<text x="248" y="168" text-anchor="end" fill="currentColor">O (CoM)</text>
<text x="260" y="250" text-anchor="middle" fill="currentColor">dashed wedges: friction cones, half-angle atan(mu)</text>
<text x="260" y="272" text-anchor="middle" fill="currentColor">contacts at (-20, +5) mm and (+20, +5) mm</text>
</svg>

#### Building $G$

With inward normals $n_1=(1,0)$ and $n_2=(-1,0)$ and tangents $t_1=t_2=(0,1)$, a contact force $f_ni\,n_i+f_{ti}\,t_i$ at position $p_i=(p_x,p_y)$ gives a planar wrench $[f_x,f_y,\tau]$ with $\tau=p_xf_y-p_yf_x$.

Contact 1 at $p_1=(-0.02,\,0.005)$ m:

$$G_1=\begin{bmatrix}1&0\\0&1\\-0.005&-0.02\end{bmatrix}$$

Contact 2 at $p_2=(0.02,\,0.005)$ m:

$$G_2=\begin{bmatrix}-1&0\\0&1\\0.005&0.02\end{bmatrix}$$

Stacking the columns in the order $(f_{n1},f_{t1},f_{n2},f_{t2})$:

$$G=\begin{bmatrix}1&0&-1&0\\0&1&0&1\\-0.005&-0.02&0.005&0.02\end{bmatrix}$$

**Rank and null space.** $\mathrm{rank}(G)=3$, so $\dim\mathcal{N}(G)=4-3=1$. The null space is spanned by $f_{n1}=f_{n2}=\lambda$ with zero tangential forces, which is the pure squeeze. This is the internal force a gripper applies.

#### Primitive wrenches

Each friction cone is bounded by two edges, $f=n\pm\mu t$. The primitive wrenches are:

| Wrench | Cone edge | $[f_x,\ f_y,\ \tau]$ |
| --- | --- | --- |
| $w_1^+$ | contact 1, $n_1+\mu t_1$ | $[1,\ 0.5,\ -0.015]$ |
| $w_1^-$ | contact 1, $n_1-\mu t_1$ | $[1,\ -0.5,\ 0.005]$ |
| $w_2^+$ | contact 2, $n_2+\mu t_2$ | $[-1,\ 0.5,\ 0.015]$ |
| $w_2^-$ | contact 2, $n_2-\mu t_2$ | $[-1,\ -0.5,\ -0.005]$ |

**Force-closure check.** The four wrenches sum to zero, $w_1^++w_1^-+w_2^++w_2^-=0$, with all coefficients strictly positive, and $\mathrm{rank}(G)=3$. Hence the origin is strictly inside the convex hull (a tetrahedron in 3D wrench space), and the grasp is a **force-closure grasp** for the friction value assumed.

**Quality value.** Normalize the torque by a characteristic length $L=0.05$ m so that all coordinates share the same units: $\tilde w=[f_x,f_y,\tau/L]$. The four normalized vertices are $[1,0.5,-0.3]$, $[1,-0.5,0.1]$, $[-1,0.5,0.3]$, and $[-1,-0.5,-0.1]$. The distances from the origin to the four faces of the tetrahedron are $0.4/\sqrt5\approx0.179$ for two faces and $0.4/\sqrt{4.68}\approx0.185$ for the other two. The Ferrari–Canny L1 quality is therefore:

$$\epsilon\approx0.179$$

That is, for a total normal-force budget of 1 (sum over contacts), the grasp can resist any normalized wrench up to magnitude about 0.179. The value depends on the choice of reference point and $L$.

**Output**

```text
G (3x4): rows fx, fy, tau; columns f_n1, f_t1, f_n2, f_t2
rank(G) = 3, null space: squeeze (f_n1 = f_n2)
Force closure: YES (mu = 0.5)
epsilon (L1, L = 0.05 m) ≈ 0.179
```

---

### Wrench Space

#### Contact wrench cone

For each contact, the set of wrenches it can exert on the object is a convex cone:

$$\mathcal{W}_i=\{G_if_{c,i}\;:\;f_{c,i}\in FC_i\}$$

#### Polyhedral approximation of the friction cone

In 3D, a PCWF cone is approximated by an inscribed polyhedral cone with $m_e$ edges (commonly 4 to 16), each edge given in the contact frame by:

$$d_j=\begin{bmatrix}\mu\cos\theta_j\\\mu\sin\theta_j\\1\end{bmatrix},\qquad \theta_j=\frac{2\pi j}{m_e},\ j=0,\dots,m_e-1$$

The primitive wrench for edge $j$ of contact $i$ is $w_{ij}=\mathrm{Ad}_{g_{oc_i}}^{-T}\begin{bmatrix}d_j\quad 0\end{bmatrix}$. Any admissible contact force is a non-negative combination $f=\sum_j\alpha_{j}d_j$ with $\alpha_j\ge0$, and its normal component equals $\sum_j\alpha_j$. An inscribed polyhedron lies inside the true cone, so the approximation is conservative for stability claims.

#### Grasp wrench space (GWS)

The grasp wrench space bounds the contact forces so that it becomes a bounded polytope. Two standard normalizations are used:

| Variant | Normal-force constraint | Resulting set |
| --- | --- | --- |
| **L1** (sum norm) | $\sum_i f_{n,i}\le1$ | $\mathrm{ConvexHull}\big(\{w_{ij}\}\big)$ |
| **L∞** (max norm) | $f_{n,i}\le1$ for each contact | Minkowski sum $\bigoplus_i\mathrm{ConvexHull}\big(\{0\}\cup\{w_{ij}\}_j\big)$ |

L1 models a limited total grip budget (for example one actuator shared among fingers). L∞ models a per-finger force limit. The L∞ set contains the L1 set, and for the same grasp it gives a larger $\epsilon$.

#### Related spaces

- **Object wrench space (OWS):** wrenches the object can experience, for example from gravity and inertia in all poses.
- **Task wrench space (TWS):** the specific set of wrenches the task demands (for example insertion forces, accelerations of a pick-and-place path). A grasp is adequate for a task when $\mathrm{TWS}\subseteq\mathrm{GWS}$.

---

### Force Closure and Form Closure

**Force closure.** A grasp is force-closure if for every external wrench $w_{ext}\in\mathbb{R}^6$ there exist admissible contact forces with $Gf_c=-w_{ext}$. For cones with nonempty interior, the following test is equivalent:

$$\mathrm{rank}(G)=6\quad\text{and}\quad\exists\,f_c\in\mathrm{int}(FC)\cap\mathcal{N}(G)$$

This means the contacts span all wrench directions, and a strictly interior squeezing force exists.

**Form closure.** Form closure is force closure with frictionless contacts: geometry alone constrains the object. It does not depend on $\mu$, so it is robust to friction uncertainty, but it needs more contacts.

**Contact counts.** Lower bounds follow from needing $n+1$ wrenches to positively span $\mathbb{R}^n$:

| Setting | Contact model | Necessary (frictionless: $n+1$) | Typically sufficient for generic shapes |
| --- | --- | --- | --- |
| Planar | Frictionless | 4 | 4 |
| Planar | With friction | fewer (2 if antipodal) | 3 |
| Spatial | Frictionless | 7 | 7 (non-degenerate shapes) |
| Spatial | PCWF | fewer for special geometry | 4 |
| Spatial | Soft-finger | 2 for antipodal geometry | depends on shape |

Counts for special geometry (spheres, surfaces of revolution, symmetric shapes) differ, and these are shape-dependent results rather than guarantees.

**Two-contact intuition.** Two point contacts with friction can never resist a torque about the line joining them. The corresponding 3D grasp matrix has rank 5, so force closure fails. Soft-finger contacts add torsional friction about that axis and can restore rank 6.

#### Linear programming test

Collect the primitive wrenches as columns of $W\in\mathbb{R}^{6\times N}$. Force closure holds if and only if $\mathrm{rank}(W)=6$ and the following LP is feasible:

$$\text{find }\alpha\in\mathbb{R}^N\quad\text{s.t.}\quad W\alpha=0,\quad\alpha_j\ge1\ \ \forall j$$

The constraint $\alpha_j\ge1$ is a scale-free way to demand strict positivity, which places the origin in the relative interior of the hull. Together with full rank, this puts it in the interior.

<br>

```mermaid
flowchart TD
    A["Contact points and inward normals"] --> B["Choose contact model per contact"]
    B --> C["Wrench basis B_i"]
    C --> D["Grasp matrix G from Ad^-T times B"]
    D --> E["Discretize friction cones into edges"]
    E --> F["Primitive wrenches W"]
    F --> G1["Grasp wrench space: convex hull"]
    G1 --> H{"Origin strictly inside hull?"}
    H -- Yes --> I["Force closure: compute epsilon"]
    H -- No --> J["Reposition contacts, add contact, or raise friction"]
```

---

### Grasp Quality Metrics

| Metric | Definition | Notes |
| --- | --- | --- |
| **Ferrari–Canny $\epsilon$** | Radius of the largest origin-centered ball inside the GWS; equals the minimum distance from the origin to a hull facet | Worst-case wrench resistance; $\epsilon>0$ iff force closure |
| **GWS volume** | Volume of the hull | Average-case measure; less conservative than $\epsilon$ |
| **Minimum singular value** $\sigma_{min}(G)$ | Smallest singular value of $G$ | Cheap; measures distance to singularity, ignores friction limits |
| **Isotropy** $\sigma_{min}/\sigma_{max}$ | Ratio of extreme singular values | Close to 1 means uniform capability in all wrench directions |
| **Task-based $\epsilon$** | $\max s$ such that $s\cdot\mathrm{TWS}\subseteq\mathrm{GWS}$ | Evaluates against the actual task |
| **Margin to friction limit** | $\min_i\big(1-\|f_{t,i}\|/(\mu f_{n,i})\big)$ | Contact-level slip margin under a given load |

**Unit consistency.** Forces and torques have different units, so the torque rows of $W$ are divided by a characteristic length $L$ (object radius, finger spacing, or maximum moment arm) before computing distances. $\epsilon$ is sensitive to this choice, and the torque reference point also changes the result. Using the center of mass as the reference is common.

---

### Actuator and Hardware Constraints

The wrench space above assumes unlimited contact forces. A real end-effector is limited by actuator torque, gripping force, and transmission.

For a hand with joint torque limits $\tau_{max}$:

$$-\tau_{max}\le J_h^Tf_c\le\tau_{max}$$

The **actuator-limited wrench set** is the image under $G$ of all contact forces satisfying both this constraint and the friction cones. It is a polytope whose size scales with actuator capability.

For underactuated or coupled hands, joint motion is parameterized by actuator coordinates $s$ with $q=Ts$, so actuator forces are $u=T^TJ_h^Tf_c$. The coupling adds linear constraints on the admissible contact force patterns, so some internal force directions cannot be commanded independently. Parallel-jaw grippers are the simplest case: a single actuator drives the squeeze, and contact forces along the squeeze axis are equal and opposite by mechanism.

---

### Practical Design Example: Parallel-Jaw Payload Sizing

**Problem.** Size the grip force for a 1.5 kg part lifted with vertical acceleration $a=5\ \mathrm{m/s^2}$. The pad–part friction coefficient is $\mu=0.6$, the pad contact radius is $a_p=5$ mm, the center of mass is offset $d=10$ mm perpendicular to the pinch axis, and the safety factor is 2.

**Step 1: shear only.** The two pads share the vertical load:

$$2\mu F_n\ge SF\cdot m(g+a)\quad\Rightarrow\quad F_n\ge\frac{2\cdot1.5\cdot14.81}{2\cdot0.6}\approx37\ \mathrm{N}$$

**Step 2: add torsion from the center-of-mass offset.** The weight creates a moment $M=m(g+a)d=22.2\cdot0.01\approx0.222\ \mathrm{N\,m}$ about the pinch axis. Each pad must carry half of the factored moment, $0.222$ N·m, and half of the factored shear force, $22.2$ N. With $\gamma\approx\tfrac{2}{3}\mu a_p=0.002$ m and the coupled elliptical limit surface:

$$\left(\frac{22.2}{0.6F_n}\right)^2+\left(\frac{0.222}{0.002F_n}\right)^2\le1\ \Rightarrow\ F_n\ge\sqrt{37.0^2+111.1^2}\approx117\ \mathrm{N}$$

**Conclusion.** A shear-only calculation underestimates the required grip force by roughly a factor of three here. The torsional demand dominates. Design responses include moving the grasp closer to the center of mass, widening the pads or using multiple contact patches per jaw, or using geometry that provides form closure against rotation about the pinch axis. The limit-surface model is an approximation, so confirm with measurements of the actual pad and part pair.

---

### Implementation in Python

```python
import numpy as np
from scipy.spatial import ConvexHull
from scipy.optimize import linprog


def skew(p):
    return np.array([[0, -p[2], p[1]],
                     [p[2], 0, -p[0]],
                     [-p[1], p[0], 0]])


def contact_frame(n_inward):
    """Rotation R_oc with the z-axis along the inward normal."""
    n = n_inward / np.linalg.norm(n_inward)
    a = np.array([1.0, 0, 0]) if abs(n[0]) < 0.9 else np.array([0, 1.0, 0])
    t1 = np.cross(n, a)
    t1 /= np.linalg.norm(t1)
    t2 = np.cross(n, t1)
    return np.column_stack((t1, t2, n))


def adjoint_inv_T(p, R):
    """Wrench transform from contact frame to object frame."""
    Z = np.zeros((3, 3))
    return np.block([[R, Z], [skew(p) @ R, R]])


WRENCH_BASIS = {
    "pcwof": np.array([[0, 0, 1, 0, 0, 0]], dtype=float).T,
    "pcwf": np.vstack((np.eye(3), np.zeros((3, 3)))),
    "sf": np.array([[1, 0, 0, 0, 0, 0],
                    [0, 1, 0, 0, 0, 0],
                    [0, 0, 1, 0, 0, 0],
                    [0, 0, 0, 0, 0, 1]], dtype=float).T,
}


def grasp_matrix(contacts, model="pcwf"):
    """contacts: list of (position_in_object_frame, inward_normal)."""
    blocks = []
    for p, n in contacts:
        R = contact_frame(np.asarray(n, float))
        blocks.append(adjoint_inv_T(np.asarray(p, float), R) @ WRENCH_BASIS[model])
    return np.hstack(blocks)


def primitive_wrenches(contacts, mu, gamma=None, m_edges=8, L=1.0):
    """Primitive wrenches of polyhedral friction cones (6 x N)."""
    cols = []
    for p, n in contacts:
        R = contact_frame(np.asarray(n, float))
        Ad = adjoint_inv_T(np.asarray(p, float), R)
        for k in range(m_edges):
            th = 2 * np.pi * k / m_edges
            f = np.array([mu * np.cos(th), mu * np.sin(th), 1.0])
            if gamma is None:
                cols.append(Ad @ np.concatenate((f, np.zeros(3))))
            else:
                for s in (+1.0, -1.0):
                    cols.append(Ad @ np.concatenate((f, [0.0, 0.0, s * gamma])))
    W = np.array(cols).T
    W[3:, :] /= L          # normalize torque rows by characteristic length
    return W


def force_closure(W, tol=1e-9):
    """Full rank + strictly positive combination summing to zero."""
    d = W.shape[0]
    if np.linalg.matrix_rank(W, tol=tol) < d:
        return False
    N = W.shape[1]
    res = linprog(c=np.zeros(N), A_eq=W, b_eq=np.zeros(d),
                  bounds=[(1, None)] * N, method="highs")
    return res.success


def ferrari_canny_eps(W):
    """Largest origin-centered ball inside conv(W) (L1 quality)."""
    hull = ConvexHull(W.T)
    # facet inequality: normal . x + offset <= 0 inside; distance = -offset
    return float(np.min(-hull.equations[:, -1]))


if __name__ == "__main__":
    # Planar example: columns are normalized primitive wrenches [fx, fy, tau/L]
    W2 = np.array([[1, 0.5, -0.3],
                   [1, -0.5, 0.1],
                   [-1, 0.5, 0.3],
                   [-1, -0.5, -0.1]], dtype=float).T
    print("planar eps:", round(ferrari_canny_eps(W2), 4))      # about 0.1789

    # Spatial antipodal pair
    contacts = [(np.array([-0.02, 0, 0]), np.array([1.0, 0, 0])),
                (np.array([0.02, 0, 0]), np.array([-1.0, 0, 0]))]

    W_sf = primitive_wrenches(contacts, mu=0.5, gamma=0.004, m_edges=8, L=0.05)
    print("soft-finger pair force closure:", force_closure(W_sf))   # True

    W_pf = primitive_wrenches(contacts, mu=0.5, m_edges=8, L=0.05)
    print("point-contact pair force closure:", force_closure(W_pf)) # False (rank 5)
```

**Output**

```text
planar eps: 0.1789
soft-finger pair force closure: True
point-contact pair force closure: False
```

Numerical results depend on solver tolerances and the number of friction cone edges, so exact values may vary between library versions.

---

### Common Pitfalls

- **Normal direction convention.** The contact frame's $z$-axis must point into the object. Flipping it reverses the sign of the normal force and makes the unilateral constraint wrong.
- **Wrench ordering.** Keep $[f;\tau]$ and twist $[v;\omega]$ ordering consistent, or the duality $G^T$ and the transform $\mathrm{Ad}^{-T}$ break.
- **Reference point for torque.** $\epsilon$ and wrench magnitudes change with the torque reference point. Use the center of mass or state the choice.
- **Mixed units.** Without normalizing torque by a characteristic length, a hull distance mixes newtons and newton-metres.
- **Coarse friction cones.** Too few cone edges shrink the approximated cone and underestimate the grasp, which is conservative but can reject feasible grasps.
- **Optimistic friction.** Friction coefficients vary with contamination, load, and surface; plan with a reduced $\mu$ and treat slip margins as design requirements.
- **Ignoring actuator limits.** A geometrically force-closure grasp can still fail when the required squeeze exceeds the gripper's rated force.
- **Rank tolerance.** Near-singular $G$ can pass or fail a rank test depending on tolerance. Check singular values directly.
- **Point-contact idealization.** Real pads have finite area and compliance. Soft-finger models capture part of this, but measured behavior may differ.

---

### Conclusion

The grasp matrix converts contact-level forces into object-level wrenches through the contact frame transformation, and its null space exposes the internal squeeze forces a gripper must produce. The wrench space, built from friction cones mapped through $G$, determines whether a grasp is force-closure and quantifies its robustness through metrics such as the Ferrari–Canny $\epsilon$. For end-effector design, these tools translate directly into decisions about pad geometry, friction material, contact placement, and required grip force.

---

**Related Topics**

- Friction cone models and limit surfaces (Coulomb, soft-finger, elliptical)
- Form closure and caging
- Antipodal grasp conditions for parallel-jaw grippers
- Grasp quality metrics and task-oriented grasp planning
- Hand Jacobian and fingertip force control
- Underactuated and synergy-based hands (coupling matrices)
- Contact compliance and stiffness matrix (grasp stiffness)
- Optimization-based grasp force distribution (LP, QP, SOCP)
- Vacuum and suction grasp wrench models
- Learning-based grasp synthesis and analytic quality labels