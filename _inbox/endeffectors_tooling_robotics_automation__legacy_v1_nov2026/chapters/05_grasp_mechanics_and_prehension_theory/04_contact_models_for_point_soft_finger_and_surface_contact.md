## Contact Models for Point, Soft Finger, and Surface Contact

### Overview

A **contact model** is a mathematical description of which forces and moments a single contact between a finger (or pad) and an object can transmit, and what relative motion the contact allows. Every grasp analysis rests on this choice: force closure tests, grasp force optimization, quality metrics, in-hand manipulation, simulation, and grasp planning all consume contact models as their basic building blocks.

Three families cover most end-effector work:

- **Point contact**, with or without friction, which is the simplest idealization and transmits forces only.
- **Soft-finger contact**, which adds torsional (spin) friction about the contact normal to represent a deformable pad with a finite contact patch.
- **Surface (patch) contact**, which represents area or line contact and can also transmit tilting moments, with torsional capacity governed by the pressure distribution over the patch.

**Key Points**

- A contact model fixes a **wrench basis** $B_i$ (which components of force and moment the contact can transmit) and a **force domain** (the cone of admissible contact forces).
- Standard models, in increasing richness: point contact without friction (1 force component), point contact with friction (3), soft-finger contact (3 forces plus torsion, 4 in total), and surface patch contact (full 6-D wrench set with tilting and torsion limits).
- Richer models transmit more wrench components, so fewer contacts can achieve force closure. Two point contacts with friction cannot resist torque about the line joining them, whereas two soft-finger contacts can.
- Friction cones are curved (second-order cones). Planners often replace them by inscribed pyramids, which underestimate capacity (conservative); circumscribed pyramids overestimate it.
- For soft pads, contact radius and torsional capacity depend on normal load through contact mechanics (Hertz theory for a spherical pad), so constant-coefficient models are approximations.
- Rigid-patch wrench sets are upper envelopes over all admissible pressure distributions. Compliant-pad models fix the pressure distribution and give a smaller, more realistic set.

### Foundations

#### Contact Frame

Each contact has a local **contact frame** with the $z$-axis along the inward unit normal $n_c$ (pointing into the object) and $x$, $y$ spanning the tangent plane. Its pose relative to the object frame is $(R_i,p_i)$, with $R_i$ the rotation and $p_i$ the contact position.

#### Wrench

A **wrench** $w=[f;\tau]$ stacks a force and a moment (6 components in 3D, 3 in the plane). A contact force $f_c$ expressed in contact-frame components produces an object wrench through the contact's wrench basis and the frame transformation.

#### Grasp Map

With $k$ contacts, the **grasp map** $G$ maps the stacked contact force coordinates $f_c$ to the net wrench on the object:

$$w=Gf_c,\qquad G=\begin{bmatrix}G_1&\cdots&G_k\end{bmatrix},\qquad G_i=\begin{bmatrix}R_i&0\\ \hat p_iR_i&R_i\end{bmatrix}B_i$$

Here $\hat p_i$ is the skew-symmetric matrix of $p_i$. The wrench basis $B_i$ is determined by the contact model. The number of columns of $G_i$ equals the number of force components the model transmits.

#### Unilateral Contact and Complementarity

Contacts are **unilateral**: fingers push but do not pull. With gap distance $d\ge0$ and normal force $f_n\ge0$, the Signorini conditions state

$$0\le d\ \perp\ f_n\ge0$$

so a force can exist only when the gap is zero. Coulomb friction adds a stick–slip condition: when the tangential relative velocity $v_t=0$ the contact sticks and $\lVert f_t\rVert\le\mu f_n$; when $v_t\ne0$ the friction force opposes sliding with magnitude $\mu f_n$ (maximum dissipation principle).

#### Friction Cone

The Coulomb **friction cone** around the normal is

$$FC=\{f:\ \lVert f_t\rVert\le\mu f_n,\ f_n\ge0\}$$

with half-angle $\alpha=\arctan\mu$. In the plane it is a wedge. In 3D it is a circular cone.

### Point Contact Without Friction

#### Model

A frictionless point contact transmits only a normal force along $n_c$. In contact-frame coordinates:

$$B_{pcwof}=\begin{bmatrix}0&0&1&0&0&0\end{bmatrix}^{T},\qquad f_c=f_1,\quad FC=\{f_1\ge0\}$$

The object wrench contributed by the contact is $w=[n_c;\,p\times n_c]f_1$. The contact has a single force degree of freedom.

#### Use

- Form-closure analysis, where geometry alone must immobilize the object.
- Worst-case (friction-free) analysis when friction is unknown or unreliable.
- Lubricated, polished, or low-friction contacts such as PTFE-coated fingers.

#### Limits

- It cannot resist tangential loads, so it needs at least $n+1$ contacts for closure ($4$ in the plane, $7$ in space) in non-degenerate cases.
- Concurrent or coplanar normals reduce the wrench rank. A circle with frictionless contacts has all normals through the center and cannot be immobilized against rotation.

### Point Contact With Friction (PCWF)

#### Model

A point contact with friction transmits a normal force and two tangential components:

$$B_{pcwf}=\begin{bmatrix}1&0&0\\0&1&0\\0&0&1\\0&0&0\\0&0&0\\0&0&0\end{bmatrix},\qquad f_c=\begin{bmatrix}f_1\\f_2\\f_3\end{bmatrix},\quad FC=\Big\{\sqrt{f_1^2+f_2^2}\le\mu f_3,\ f_3\ge0\Big\}$$

The wrench basis has three columns, so the contact has three force degrees of freedom. No moment about the contact normal can be transmitted, because the contact is a mathematical point.

#### Planar Version

In the plane the tangent space is one-dimensional, so a PCWF contact has two force components (normal and one tangential) with $\lvert f_t\rvert\le\mu f_n$.

#### Pyramidal Approximation of the Cone

Linear solvers and polyhedral analyses replace the circular cone by an $m$-sided pyramid with edge vectors

$$f^{(j)}=n_c+\mu\big(\cos\theta_j\,t_1+\sin\theta_j\,t_2\big),\qquad \theta_j=\frac{2\pi j}{m}$$

Placing the pyramid vertices on the cone gives an **inscribed** pyramid, whose radial reach in the middle of each face is $\mu\cos(\pi/m)$ times the true cone radius. The inscribed pyramid is therefore conservative. A **circumscribed** pyramid overestimates capacity by $1/\cos(\pi/m)$.

| Facets $m$ | Inscribed reach $\cos(\pi/m)$ | Worst-case underestimate |
| --- | --- | --- |
| 4 | 0.707 | about 29% |
| 6 | 0.866 | about 13% |
| 8 | 0.924 | about 7.6% |
| 12 | 0.966 | about 3.4% |
| 16 | 0.981 | about 1.9% |

#### Second-Order Cone Form

Convex optimization (such as grasp force optimization) can use the exact cone constraint $\lVert f_t\rVert\le\mu f_n$ as a **second-order cone** constraint, which avoids the polyhedral approximation error at modest computational cost.

#### Capabilities and Limits

- Three PCWF contacts at non-collinear positions can achieve spatial force closure for general shapes.
- Two PCWF contacts cannot resist a moment about the line joining them, because neither contact transmits a moment about that line. The wrench rank is at most 5.
- PCWF ignores finite patch size, torsional friction, rolling resistance, and compliance.

### Soft-Finger Contact (SF)

#### Physical Motivation

A real fingertip or pad is elastic. Under normal load it deforms into a contact patch of finite radius $a$. Friction distributed over that patch resists rotation about the normal, which a mathematical point contact cannot do.

#### Model

The soft-finger model adds a torsional moment about the normal as a fourth force component:

$$B_{sf}=\begin{bmatrix}1&0&0&0\\0&1&0&0\\0&0&1&0\\0&0&0&0\\0&0&0&0\\0&0&0&1\end{bmatrix},\qquad f_c=\begin{bmatrix}f_1\\f_2\\f_3\\f_4\end{bmatrix}$$



$$FC=\Big\{\sqrt{f_1^2+f_2^2}\le\mu f_3,\ \ \lvert f_4\rvert\le\gamma f_3,\ \ f_3\ge0\Big\}$$

Here $f_4=\tau_n$ is the torsional moment about the contact normal and $\gamma$ is the **torsional friction coefficient**, which has units of length. The constraints are convex (a second-order cone and a linear bound), so the model fits convex optimization directly. In the plane, torsion about the normal lies out of the plane, so the planar soft-finger model coincides with the planar PCWF model.

#### Torsional Friction Coefficient

For a circular patch of radius $a$ under normal force $N$ with Coulomb friction $\mu$, the maximum pure-torsion moment is

$$M_{max}=\kappa\,\mu\,N\,a\quad\Rightarrow\quad\gamma=\kappa\,\mu\,a$$

with $\kappa=2/3$ for uniform pressure and $\kappa=3\pi/16\approx0.589$ for a Hertzian pressure distribution. In general, for a patch with pressure $p(x,y)$ and the torsion axis through the center,

$$M_{max}=\mu\iint p(x,y)\,r\,dA=\mu N\,\bar r$$

where $\bar r$ is the pressure-weighted mean distance from the axis. Uniform pressure on a circle gives $\bar r=2a/3$, and on a square of half-side $s$ gives $\bar r\approx0.765\,s$.

#### Hertz Contact for a Spherical Pad

For an elastic spherical pad of radius $R$ pressed onto a rigid flat with force $N$:

$$\frac1{E^*}=\frac{1-\nu^2}{E},\qquad a=\Big(\frac{3NR}{4E^*}\Big)^{1/3},\qquad \delta=\frac{a^2}{R}$$

Here $E$ is the pad's Young's modulus, $\nu$ its Poisson ratio, $a$ the contact radius, and $\delta$ the approach (deflection). Differentiating the load–deflection law $N=\tfrac43E^*\sqrt R\,\delta^{3/2}$ gives the normal contact stiffness

$$k_n=\frac{dN}{d\delta}=2E^*a$$

The tangential no-slip stiffness of the same contact (Mindlin theory) is approximately $k_t=8G^*a$, where $1/G^*=(2-\nu)/G$ for a rigid counterpart and $G=E/(2(1+\nu))$. These are elastic half-space idealizations, so thin pads, bonded layers, and nearly incompressible elastomers can deviate substantially.

#### Load Dependence

Because $a\propto N^{1/3}$ in the Hertz model, the torsional coefficient $\gamma$ grows with load, while elastomer friction coefficients often fall with load. Power-law friction models of the form $f_{t,max}=cN^{q}$ with $q$ between roughly $2/3$ and $1$ are used for soft fingers, and $q<1$ means the effective $\mu=f_{t,max}/N$ decreases as load rises. The constant-$\mu$, constant-$\gamma$ cone is therefore a local linearization around the operating load.

#### Limit Surface

The **limit surface** is the set of tangential force and torsion combinations at the onset of slip for a contact patch. It is convex and closed, and in sliding the slip velocity direction is normal to it (associated flow). Tangential force and torsion share one friction budget, so loading one reduces the other. A common approximation is an ellipsoid:

$$\Big(\frac{\lVert f_t\rVert}{\mu N}\Big)^2+\Big(\frac{\tau_n}{\kappa\mu Na}\Big)^2\le1$$

The ellipsoidal limit surface is an approximation fitted to numerically computed or measured surfaces. The linear bound $\lvert\tau_n\rvert\le\gamma f_n$ in the soft-finger cone is a simpler (decoupled) version that overestimates capacity when tangential load is large.

#### Capabilities

- Two antipodal soft-finger contacts can achieve spatial force closure, since torsional friction supplies the moment about the line joining them.
- The model supports pivoting grasps and twisting motions that rely on torsional friction.

### Surface and Patch Contact

#### Types

| Type | Example | Typical model |
| --- | --- | --- |
| Area (planar) patch | Flat pad on a flat part face | Rigid patch wrench set or distributed pressure model |
| Line contact | Cylinder on a plane, edge of a V-jaw | Two point contacts at the ends, or a line-load model |
| Conforming surface | Shaped jaw, nest, V-groove face | One patch per face, or a mesh-based pressure model |
| Soft-body patch | Compliant fingertip on any shape | Hertz or finite-element pressure distribution |

#### Rigid Patch: Wrench Set

Consider a planar patch occupying a convex polygon $P$ in the contact plane, with the $z$-axis along the normal. Let the normal pressure have resultant $N$ at the **center of pressure** $c=(c_x,c_y)$. The moment of the normal force about the patch origin is

$$\tau_x=c_yN,\qquad \tau_y=-c_xN,\qquad c\in\operatorname{conv}(P)$$

So tilting moments are bounded by the patch geometry. For a rectangular patch with half-dimensions $s_x$ and $s_y$:

$$\lvert\tau_x\rvert\le s_yf_n,\qquad \lvert\tau_y\rvert\le s_xf_n$$

The tangential force obeys $\lVert f_t\rVert\le\mu f_n$ and torsion about the normal is bounded by a limit surface that depends on the pressure distribution.

#### Vertex Point-Contact Equivalence

The wrench of a force $f$ applied at $p$ is $[f;\,p\times f]$, which is linear in $p$. Therefore the cone of wrenches generated by arbitrary combinations of frictional point forces anywhere in the polygon $P$ equals the cone generated by frictional point contacts at the **vertices** of $P$ only. A rigid planar patch with local Coulomb friction can therefore be modeled as a set of PCWF contacts at the polygon vertices, and this representation automatically contains tilting and torsional capacity.

This equivalence describes the **upper envelope** over all admissible pressure distributions. A rigid patch on a rigid object is statically indeterminate: the true pressure distribution depends on compliance and on how the load was applied. The vertex model assumes the most favorable distribution for each wrench, so for pure torsion it can predict more capacity than a uniform or Hertzian pressure model.

| Pressure assumption | Pure-torsion capacity (circle radius $a$) |
| --- | --- |
| Pressure concentrated at the rim (vertex-like) | up to $\mu Na$ |
| Uniform | $\tfrac23\mu Na$ |
| Hertzian | $\tfrac{3\pi}{16}\mu Na\approx0.59\,\mu Na$ |

For soft pads, use the compliant model with a defined pressure distribution rather than the vertex envelope.

#### Line Contact

A line contact of length $L$ transmits a normal force with a center of pressure along the line, so tilting moments about the line direction are bounded by $\lvert\tau\rvert\le(L/2)f_n$ in the contact plane perpendicular to the line. A common idealization represents a line contact by two point contacts (PCWF) at its ends.

#### Contact Manifolds in Simulation

Collision detection between rigid bodies returns a **contact manifold** (typically up to a few points) for surface contacts. Physics engines solve contact forces over those points with a friction model, and extra parameters describe torsional and rolling resistance. For example, the MuJoCo simulator provides contact dimensionality settings of 1 (frictionless), 3 (regular friction), 4 (adds torsional friction), and 6 (adds rolling friction), and Drake offers a hydroelastic contact model that computes surface pressure fields. Parameter names and defaults are version dependent, so verify them in the documentation of the specific simulator.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 350" width="640" height="350" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Point, Friction, and Soft-Finger Contact Models (svg_diagram)</title>
<rect width="640" height="350" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Point, Friction, and Soft-Finger Contact Models (svg_diagram)</text>
<line x1="40" y1="240" x2="180" y2="240" stroke="#2c3e50" stroke-width="3" />
<circle cx="110" cy="240" r="4" fill="#222222" />
<line x1="110" y1="240" x2="110" y2="140" stroke="#c0392b" stroke-width="3" marker-end="url(#cmN)" />
<text x="124" y="176" fill="#c0392b">f_n ≥ 0</text>
<line x1="250" y1="240" x2="390" y2="240" stroke="#2c3e50" stroke-width="3" />
<polygon points="320,240 275,140 365,140" fill="#f5b041" fill-opacity="0.45" stroke="#d68910" stroke-width="1.5" stroke-dasharray="5,3" />
<circle cx="320" cy="240" r="4" fill="#222222" />
<line x1="320" y1="240" x2="320" y2="144" stroke="#c0392b" stroke-width="3" marker-end="url(#cmN)" />
<text x="320" y="128" text-anchor="middle" fill="#8a5a00">‖f_t‖ ≤ μ f_n</text>
<text x="333" y="218" font-size="12" fill="#8a5a00">α</text>
<line x1="460" y1="240" x2="600" y2="240" stroke="#2c3e50" stroke-width="3" />
<polygon points="530,240 485,160 575,160" fill="#f5b041" fill-opacity="0.45" stroke="#d68910" stroke-width="1.5" stroke-dasharray="5,3" />
<circle cx="530" cy="240" r="4" fill="#222222" />
<line x1="530" y1="240" x2="530" y2="164" stroke="#c0392b" stroke-width="3" marker-end="url(#cmN)" />
<path d="M 497,140 A 33,11 0 1 1 563,140" fill="none" stroke="#1f618d" stroke-width="2.5" marker-end="url(#cmT)" />
<text x="530" y="108" text-anchor="middle" fill="#1f618d">|τ_n| ≤ γ f_n</text>
<text x="530" y="126" text-anchor="middle" font-size="12" fill="#8a5a00">‖f_t‖ ≤ μ f_n</text>
<text x="110" y="268" text-anchor="middle" font-weight="bold" fill="#222222">PCWOF</text>
<text x="110" y="286" text-anchor="middle" font-size="12" fill="#222222">1 force component</text>
<text x="320" y="268" text-anchor="middle" font-weight="bold" fill="#222222">PCWF</text>
<text x="320" y="286" text-anchor="middle" font-size="12" fill="#222222">3 force components</text>
<text x="530" y="268" text-anchor="middle" font-weight="bold" fill="#222222">SF</text>
<text x="530" y="286" text-anchor="middle" font-size="12" fill="#222222">3 forces + torsion = 4</text>
<text x="320" y="322" text-anchor="middle" font-size="12" fill="#222222">Contact frame: z-axis along the inward normal. Shaded wedge = friction cone (half-angle α = arctan μ).</text>
<text x="320" y="340" text-anchor="middle" font-size="12" fill="#222222">Blue arc = torsional moment about the normal, available only in the soft-finger model.</text>
</svg>

### Comparison of Contact Models

| Property | PCWOF | PCWF | Soft finger (SF) | Rigid surface patch |
| --- | --- | --- | --- | --- |
| Force components in 3D | 1 | 3 | 3 plus torsion (4) | Normal, tangential, torsion, and 2 tilting moments |
| Wrench basis columns | 1 | 3 | 4 | Up to 6 (set, not a fixed basis) |
| Force domain | $f_1\ge0$ | Friction cone | Cone plus $\lvert f_4\rvert\le\gamma f_3$ | Cone plus limit surface plus patch bounds |
| Friction used | No | Yes | Yes | Yes |
| Resists torsion about the normal | No | No | Yes | Yes |
| Resists tilting moments | No | No | No | Yes (limited by patch extent) |
| Minimum contacts for 3D closure | 7 | 3 | 2 | 2 (planar patches, with torsion and friction) |
| Typical parameters | None | $\mu$ | $\mu$, $\gamma$ | $\mu$, patch geometry, pressure distribution |
| Computation | Linear | Linear (pyramid) or second-order cone | Second-order cone | Polytope or distributed integration |

The contact count for the rigid patch row refers to antipodal patch contacts with friction on suitable geometries. Counts for general shapes depend on geometry and degenerate configurations.

### Choosing a Contact Model

```mermaid
flowchart TD
    A["Define pad, part, and analysis goal"] --> B{"Friction negligible or unknown, and geometry must hold the part?"}
    B -->|"Yes"| C["Point contact without friction: form-closure analysis"]
    B -->|"No"| D{"Contact patch small and torsion or spin about normal unimportant?"}
    D -->|"Yes"| E["Point contact with friction: force closure, quality metrics"]
    D -->|"No"| F{"Pad compliant with deformable patch and torsion matters?"}
    F -->|"Yes"| G["Soft-finger contact: add gamma from Hertz or measurement"]
    F -->|"No"| H{"Large flat or line contact where tilting moments matter?"}
    H -->|"Yes"| I["Surface patch: vertex points or pressure-distribution model"]
    H -->|"No"| E
    C --> J["Build wrench basis and grasp map"]
    E --> J
    G --> J
    I --> J
    J --> K["Analyze closure, quality, and required forces; validate experimentally"]
```

### From Contact Models to Grasp Analysis

#### Assembling the Grasp Map

Each contact contributes columns of $G$ according to its wrench basis. The total number of force coordinates is $m=\sum_im_i$, where $m_i$ is 1, 3, or 4. Grasp analysis then proceeds in the usual way:

1. **Closure test**: the grasp has force closure if $\operatorname{rank}(G)=6$ and an internal force strictly inside every contact's force domain satisfies $Gf=0$. Equivalently, the contact cone's extreme wrenches positively span $\mathbb{R}^6$.
2. **Force optimization**: choose $f_c$ in the force domains to balance an external wrench with minimum peak normal force. This is a convex program (an LP with pyramids, or a second-order cone program with exact cones).
3. **Quality metrics**: construct the grasp wrench space from the contact wrench sets and measure, for example, the largest origin-centered ball inside it (the Ferrari–Canny metric).

#### Hand Constraints

For a multi-joint hand with Jacobian $J_h$, contact forces relate to joint torques by

$$\tau=J_h^{T}f_c$$

and, for contacts that do not slip in the constrained directions, finger velocities and object velocity are related by $J_h\dot q=G^{T}V_o$. The contact model determines which relative velocity components are constrained (for example, PCWF constrains the three translational components of the contact point, soft-finger additionally constrains rotation about the normal), so changing the model changes the hand-object kinematic constraints and the number of constraint equations.

#### Contact Compliance

For grasp stiffness and dynamics, contacts are modeled as springs or spring–dampers. A common normal law with Hertz exponent is the Hunt–Crossley form

$$f_n=k\,\delta^{3/2}+\lambda\,\delta^{3/2}\dot\delta$$

where $\delta$ is penetration and $\lambda$ a damping coefficient. Effective stiffnesses from Hertz and Mindlin contact theory (see the soft-finger section) give starting values, and measured force–deflection curves should replace them for real pads.

### Computational Example

This Python example builds the extreme wrench rays of each contact model (pyramid cone, with torsional bounds for soft-finger contacts), tests spatial force closure with a rank check and a linear program, and evaluates Hertz soft-pad quantities. It uses NumPy and SciPy.

**Example**

```python
import numpy as np
from scipy.optimize import linprog


def unit(v):
    v = np.asarray(v, dtype=float)
    return v / np.linalg.norm(v)


def tangent_basis(n):
    n = unit(n)
    a = np.array([1.0, 0.0, 0.0]) if abs(n[0]) < 0.9 else np.array([0.0, 1.0, 0.0])
    t1 = unit(np.cross(n, a))
    t2 = np.cross(n, t1)
    return t1, t2


def contact_rays(p, n, model, mu=0.5, gamma=0.0, m=8, rho=1.0):
    """Extreme wrench rays (unit normal force) of one contact. n is the inward normal."""
    p = np.asarray(p, dtype=float)
    n = unit(n)
    t1, t2 = tangent_basis(n)
    wrenches = []
    if model == "PCWOF":
        wrenches.append(np.concatenate([n, np.cross(p, n) / rho]))
        return wrenches
    for k in range(m):
        ang = 2.0 * np.pi * k / m
        f = n + mu * (np.cos(ang) * t1 + np.sin(ang) * t2)
        base = np.cross(p, f)
        if model == "PCWF":
            wrenches.append(np.concatenate([f, base / rho]))
        elif model == "SF":
            for s in (+1.0, -1.0):
                wrenches.append(np.concatenate([f, (base + s * gamma * n) / rho]))
        else:
            raise ValueError(model)
    return wrenches


def force_closure(contacts, model, mu=0.5, gamma=0.0, m=8, rho=1.0):
    cols = []
    for p, n in contacts:
        cols += contact_rays(p, n, model, mu, gamma, m, rho)
    W = np.column_stack(cols)
    rank = int(np.linalg.matrix_rank(W))
    if rank < 6:
        return False, rank
    res = linprog(np.zeros(W.shape[1]), A_eq=W, b_eq=np.zeros(6),
                  bounds=[(1.0, None)] * W.shape[1], method="highs")
    return res.status == 0, rank


def hertz_pad(N, R, E, nu, mu, kappa=3 * np.pi / 16):
    """Elastic hemispherical pad pressed on a rigid flat."""
    Estar = E / (1 - nu**2)
    a = (3 * N * R / (4 * Estar)) ** (1 / 3)
    delta = a**2 / R
    Mmax = kappa * mu * N * a
    G = E / (2 * (1 + nu))
    Gstar = G / (2 - nu)
    return dict(a=a, delta=delta, Mmax=Mmax, gamma=Mmax / N,
                kn=2 * Estar * a, kt=8 * Gstar * a)


if __name__ == "__main__":
    z = 0.02
    antipodal = [((-z, 0, 0), (1, 0, 0)), ((z, 0, 0), (-1, 0, 0))]
    equator = [((z * np.cos(a), z * np.sin(a), 0.0), (-np.cos(a), -np.sin(a), 0.0))
               for a in np.deg2rad([90.0, 210.0, 330.0])]
    cases = [
        ("2 contacts, PCWOF", antipodal, "PCWOF", 0.0, 0.0),
        ("2 contacts, PCWF", antipodal, "PCWF", 0.5, 0.0),
        ("2 contacts, SF (gamma=2 mm)", antipodal, "SF", 0.5, 0.002),
        ("3 contacts, PCWOF", equator, "PCWOF", 0.0, 0.0),
        ("3 contacts, PCWF", equator, "PCWF", 0.5, 0.0),
    ]
    print("Case                       | rank(W) | force closure")
    for name, c, model, mu, gam in cases:
        fc, rk = force_closure(c, model, mu, gam, m=8, rho=z)
        print(f"{name:27s}|   {rk}     | {fc}")

    print()
    print("Soft pad (R=10 mm, E=2 MPa, nu=0.49, mu=0.8 assumed constant)")
    print("N [N] | a [mm] | delta [mm] | M_max [N*mm] | gamma [mm] | k_n [N/mm] | k_t [N/mm]")
    for N in (10.0, 20.0, 40.0):
        r = hertz_pad(N, 0.010, 2.0e6, 0.49, 0.8)
        print(f"{N:5.0f} | {r['a']*1e3:6.2f} | {r['delta']*1e3:10.2f} | {r['Mmax']*1e3:12.1f} | "
              f"{r['gamma']*1e3:10.2f} | {r['kn']/1e3:10.1f} | {r['kt']/1e3:10.1f}")
```

**Output**



```
Case                       | rank(W) | force closure
2 contacts, PCWOF          |   1     | False
2 contacts, PCWF           |   5     | False
2 contacts, SF (gamma=2 mm)|   6     | True
3 contacts, PCWOF          |   2     | False
3 contacts, PCWF           |   6     | True

Soft pad (R=10 mm, E=2 MPa, nu=0.49, mu=0.8 assumed constant)
N [N] | a [mm] | delta [mm] | M_max [N*mm] | gamma [mm] | k_n [N/mm] | k_t [N/mm]
   10 |   3.05 |       0.93 |         14.4 |       1.44 |       16.1 |       10.9
   20 |   3.85 |       1.48 |         36.3 |       1.81 |       20.3 |       13.7
   40 |   4.85 |       2.35 |         91.4 |       2.28 |       25.5 |       17.2
```

**Key Points of the Example**

- Two antipodal PCWF contacts have wrench rank 5, because no contact transmits a moment about the line joining them. Two antipodal soft-finger contacts reach rank 6 and achieve force closure by adding torsional friction.
- Three PCWOF contacts at the sphere's equator have rank 2, since their normals are coplanar and concurrent at the center. Three PCWF contacts achieve force closure because friction supplies the missing wrench components.
- For the soft pad, doubling the load from $20\ \text{N}$ to $40\ \text{N}$ increases the contact radius only by $2^{1/3}\approx1.26$ (from $3.85$ to $4.85\ \text{mm}$), and torsional capacity rises faster than $a$ because $M_{max}\propto Na$. The equivalent $\gamma$ also rises, from $1.81$ to $2.28\ \text{mm}$.
- The example assumes a constant $\mu=0.8$ for convenience. Elastomer friction often decreases with load, so the real torsional capacity grows less than shown. Treat the Hertz-based numbers as estimates and validate with measurements.
- Numerical results can differ slightly across library versions and with the number of pyramid facets $m$.

### Parameter Identification

| Parameter | Typical identification method |
| --- | --- |
| $\mu$ | In-gripper slip test, inclined plane, or fingertip force sensing at slip onset |
| $\gamma$ | Twist-to-slip test: apply increasing torque about the grip axis at known normal force and record the slip torque, $\gamma=M_{slip}/N$ |
| Pad stiffness $k_n$ | Measured force–displacement curve of the pad, then fit a Hertz or power-law relation |
| Contact patch radius $a$ | Ink or pressure film imprint, tactile array, or optical contact imaging |
| Pad elastic modulus $E$ | Indentation test, supplier data (Shore hardness gives only rough estimates) |
| Pressure distribution | Pressure-sensitive film, tactile sensor, or finite-element model |

Parameters measured on one pad and part pair may not transfer to others. Behavior varies with pad aging, temperature, humidity, and contamination.

### Practical Guidance

- Use **PCWF** for rigid fingertips or when torsion about the contact normal is negligible or must be conservatively ignored.
- Use **soft-finger** contacts for elastomer pads when twisting loads, offset centers of mass, or two-contact (pinch) grasps matter.
- Use **patch or vertex-point** models for flat pads on flat faces when tilting moments or large moment loads matter, and prefer a pressure-distribution model when the pad is compliant.
- Use **frictionless** contacts for form-closure design, lubricated interfaces, and conservative checks.
- Use exact second-order cone constraints for force optimization when accuracy matters, and inscribed pyramids with at least 8 facets for fast conservative checks.
- Do not mix models inconsistently within one grasp unless the physical contacts differ. A soft fingertip against a rigid part and a rigid jaw against the same part can reasonably carry different models.

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Using PCWF for a two-contact 3D pinch | Predicts no resistance to torque about the contact line, so closure is wrongly rejected | Use soft-finger contacts or add a third contact |
| Assuming soft-finger torsion is unlimited | Overestimates torque capacity | Bound it with $\lvert\tau_n\rvert\le\gamma f_n$ and use the combined limit surface |
| Treating $\gamma$ as a constant | $\gamma$ changes with load, patch size, and friction | Identify $\gamma$ at the operating load |
| Using the vertex-point model for soft pads | Upper-envelope torsion capacity may be too optimistic | Use a Hertz, uniform, or measured pressure distribution |
| Using too few pyramid facets | Underestimates capacity (inscribed) or overestimates (circumscribed) | Use at least 8 facets, or exact second-order cones |
| Ignoring unilaterality | Permits pulling forces that fingers cannot produce | Enforce $f_n\ge0$ |
| Using a table $\mu$ without validation | Capacity estimates are unreliable | Measure friction on the actual pad and part |
| Applying elastic half-space formulas to thin pads | Stiffness and contact radius are off | Use a thin-layer model, finite-element analysis, or experiments |

**Conclusion**

Contact models define what each contact can transmit. Frictionless point contacts carry only a normal force and support form-closure analysis. Point contacts with friction add a three-dimensional friction cone and are the standard model for force closure and force optimization. Soft-finger contacts add a torsional friction bound, which restores the missing moment about the contact normal and lets two compliant pads hold an object in three dimensions. Surface patch models extend the picture to finite contact areas with tilting and torsional capacity, either as an upper envelope (rigid patch, vertex contacts) or through a pressure distribution (compliant pads). Choosing the simplest model that captures the relevant wrench components, parameterizing it with measured friction, torsional, and stiffness data, and treating its predictions as estimates to validate experimentally gives dependable grasp analysis.

**Related Topics**

- Friction limit surfaces and combined force–torque slip models
- Hertz and Mindlin contact mechanics for elastomer pads
- Grasp map, hand Jacobian, and grasp stiffness analysis
- Form closure, force closure, and grasp quality metrics
- Grasp force optimization with second-order cone programming
- Hydroelastic and finite-element contact models
- Contact simulation: complementarity formulations, friction pyramids, and torsional or rolling friction parameters
- Tactile sensing of contact patch, pressure distribution, and incipient slip
- In-hand manipulation: rolling, sliding, and pivoting contact modes
- Soft and compliant gripper pad design