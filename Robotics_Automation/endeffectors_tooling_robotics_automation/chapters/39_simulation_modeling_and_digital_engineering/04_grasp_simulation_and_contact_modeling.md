## Grasp Simulation and Contact Modeling


### Scope and Definitions

**Grasp simulation** predicts whether and how well a gripper holds an object. It covers the approach, the closing of the fingers, the establishment of contact, and the response to gravity, inertia, and process disturbances. **Contact modeling** is the part of the simulation that represents the physical interaction between two surfaces: non-penetration, normal force, friction, and (for soft surfaces) the finite contact patch.

Terms used throughout:

- **Contact point and contact frame:** a location where two bodies touch, with a unit normal $\mathbf{n}$ and tangent directions $\mathbf{t}_1, \mathbf{t}_2$.
- **Wrench:** a six-component vector (force plus moment) acting on a body. In the plane it has three components.
- **Friction cone:** the set of contact forces allowed by Coulomb friction, in which the tangential force magnitude does not exceed $\mu$ times the normal force.
- **Grasp wrench space (GWS):** the set of wrenches the contacts can apply to the object, given limits on contact force.
- **Force closure:** a grasp state in which the contacts, within their friction cones, can resist any external wrench.
- **Form closure:** a grasp state in which the object is immobilized by the geometry of the contacts alone, without friction.
- **Signed distance (gap) $\phi$:** the separation between two surfaces, positive when apart and negative when penetrating.
- **Quasi-static versus dynamic simulation:** quasi-static analysis assumes force balance and ignores motion, and dynamic simulation integrates the equations of motion through time.

**Key Points**

- Grasp simulation has two layers. The **analytic layer** (wrench spaces, force closure, quality metrics) evaluates contact configurations without time integration. The **dynamic layer** (contact detection, contact solver, friction, actuation) simulates what happens in time.
- The result depends strongly on contact parameters (friction, stiffness, damping, patch behavior). These need measurement, not assumption.
- Contact formulations, solver defaults, and available features differ between simulation packages and versions. The patterns here should be confirmed against the documentation of the tool in use.

---

### What Grasp Simulation Answers

| Engineering Question | Simulation Output | Typical Decision |
| --- | --- | --- |
| Is a candidate grasp force-closure, and how robust is it? | Wrench-space quality metrics | Grasp point selection, finger placement |
| How much grip force does the task need? | Minimum normal force for the task wrench | Gripper and actuator sizing |
| Does the part stay in the hand during transport? | Slip, rotation, pose change under motion | Pad material, force, robot acceleration limits |
| How sensitive is success to part pose error? | Success rate versus pose, friction, and mass uncertainty | Tolerance on feeding and vision accuracy |
| Which fingertip geometry works for a part family? | Success rates and failure modes per geometry | Finger and pad shape |
| Can the part rotate or tilt in a soft grip? | Patch size, torsional friction, part rotation | Pad stiffness, contact area |
| Will a vacuum cup hold a given item in a given pose? | Seal contact, holding force, peel-off | Cup size, count, and layout |
| Where does the grasp fail first? | Failure mode distribution | Design changes to the weakest mechanism |

---

### Workflow Overview

```mermaid
flowchart TD
    A["Inputs: gripper model, object model, friction and mass data"] --> B["Prepare collision geometry: convex hulls, SDF, pad meshes"]
    B --> C["Generate grasp candidates: analytic, sampled, or planned"]
    C --> D["Pre-filter with quasi-static metrics: force closure, epsilon"]
    D --> E["Dynamic simulation: approach, close, settle"]
    E --> F["Disturbance tests: lift, shake, rotate, apply wrench"]
    F --> G["Record outcome: success, slip, pose shift, forces"]
    G --> H{"Enough samples and stable statistics?"}
    H -- "No" --> C
    H -- "Yes" --> I["Aggregate: success rate with confidence interval, failure modes"]
    I --> J["Compare with physical trials and calibrate parameters"]
    J --> K["Refine gripper, pad, or control strategy"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" role="img" aria-labelledby="gc-title">
<title id="gc-title">Two-Contact Grasp with Friction Cones (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#f8f9fa" />
<text x="20" y="28" font-family="sans-serif" font-size="16" font-weight="bold" fill="#212529">Two-Contact Grasp with Friction Cones (svg_diagram)</text>
<polygon points="280,200 391.4,155.4 391.4,244.6" fill="#74c0fc" fill-opacity="0.45" stroke="#1971c2" stroke-width="1.5" />
<polygon points="480,200 368.6,155.4 368.6,244.6" fill="#ffa8a8" fill-opacity="0.45" stroke="#e03131" stroke-width="1.5" />
<circle cx="380" cy="200" r="100" fill="#ffd43b" fill-opacity="0.55" stroke="#e67700" stroke-width="3" />
<rect x="230" y="150" width="50" height="100" fill="#495057" />
<rect x="480" y="150" width="50" height="100" fill="#495057" />
<text x="236" y="205" font-family="sans-serif" font-size="12" fill="#ffffff">pad</text>
<text x="488" y="205" font-family="sans-serif" font-size="12" fill="#ffffff">pad</text>
<circle cx="280" cy="200" r="6" fill="#c92a2a" />
<circle cx="480" cy="200" r="6" fill="#c92a2a" />
<line x1="200" y1="200" x2="268" y2="200" stroke="#c92a2a" stroke-width="4" />
<polygon points="276,200 262,193 262,207" fill="#c92a2a" />
<line x1="560" y1="200" x2="492" y2="200" stroke="#c92a2a" stroke-width="4" />
<polygon points="484,200 498,193 498,207" fill="#c92a2a" />
<text x="196" y="190" font-family="sans-serif" font-size="12" fill="#c92a2a">N</text>
<text x="552" y="190" font-family="sans-serif" font-size="12" fill="#c92a2a">N</text>
<line x1="380" y1="200" x2="380" y2="270" stroke="#212529" stroke-width="3" />
<polygon points="380,278 373,264 387,264" fill="#212529" />
<text x="390" y="272" font-family="sans-serif" font-size="12" fill="#212529">m g (and inertial load)</text>
<line x1="280" y1="200" x2="480" y2="200" stroke="#2b8a3e" stroke-width="2" stroke-dasharray="6 4" />
<text x="330" y="190" font-family="sans-serif" font-size="12" fill="#2b8a3e">contact line</text>
<text x="60" y="318" font-family="sans-serif" font-size="13" fill="#212529">Friction cone half-angle = arctan(mu), about 21.8 degrees for mu = 0.4 (blue and red wedges).</text>
<text x="60" y="338" font-family="sans-serif" font-size="13" fill="#212529">The contact line lies inside both cones, so the planar grasp has force closure.</text>
<text x="60" y="358" font-family="sans-serif" font-size="13" fill="#212529">Moving one contact along the circle until the line leaves a cone ends force closure.</text>
<text x="560" y="385" font-family="sans-serif" font-size="11" fill="#495057">Schematic, not to scale</text>
</svg>

---

### Grasp Mechanics Fundamentals

#### Wrench and Grasp Map

A force $\mathbf{f}_i$ applied at contact point $\mathbf{r}_i$ (measured from the object's reference point) produces the wrench:

$$\mathbf{w}_i = \begin{bmatrix}\mathbf{f}_i\\ \mathbf{r}_i \times \mathbf{f}_i\end{bmatrix}$$

For a grasp with several contacts, with each contact force expressed in its local contact frame as $\mathbf{f}_{c,i}$ and the stacked vector $\mathbf{f}_c$, the **grasp map** $\mathbf{G}$ gives the total wrench on the object:

$$\mathbf{w} = \mathbf{G}\,\mathbf{f}_c$$

#### Contact Models

| Contact Model | Force Components Transmitted | Constraint | Typical Use |
| --- | --- | --- | --- |
| Frictionless point contact | Normal only | $f_n \ge 0$ | Form-closure analysis, smooth lubricated contacts |
| Point contact with friction | Normal and two tangential | $f_n\ge0$, $\sqrt{f_{t1}^2+f_{t2}^2}\le\mu f_n$ | Rigid or hard fingertips on rigid parts |
| Soft-finger contact | Normal, two tangential, and torsion about the normal | Friction cone plus $\lvert\tau_n\rvert\le\gamma f_n$ | Elastomer pads with a finite contact patch |

The soft-finger model adds a torsional friction limit $\gamma$ that depends on the patch size. A rigid point contact cannot resist a moment about its normal, but a real pad can.

#### Friction Cone and Pyramid Approximation

The friction cone of one contact is:

$$\mathcal{FC} = \left\{\mathbf{f} : f_n \ge 0,\; \sqrt{f_{t1}^2 + f_{t2}^2} \le \mu f_n\right\}$$

Linear solvers approximate the cone by an $m$-sided pyramid with edge vectors on the cone surface, where $\mathbf{d}_j$ are unit tangent vectors equally spaced in angle:

$$\mathbf{f} = \sum_{j=1}^{m}\alpha_j\left(\mathbf{n} + \mu\,\mathbf{d}_j\right), \quad \alpha_j \ge 0, \qquad \mathbf{d}_j = \cos\tfrac{2\pi j}{m}\,\mathbf{t}_1 + \sin\tfrac{2\pi j}{m}\,\mathbf{t}_2$$

A pyramid whose edges lie on the cone is inscribed in it, so its friction capacity in the worst direction is $\cos(\pi/m)$ times that of the true cone. A pyramid that circumscribes the cone has capacity up to $1/\cos(\pi/m)$ times the true value.

#### Force Closure and Form Closure

A grasp has **force closure** if, for every external wrench $\mathbf{w}_{ext}$, there are contact forces in the friction cones with $\mathbf{G}\mathbf{f}_c = -\mathbf{w}_{ext}$. A standard equivalent test is that $\mathbf{G}$ has full row rank (3 planar, 6 spatial) and that some contact force strictly inside the friction cones satisfies $\mathbf{G}\mathbf{f}_c = \mathbf{0}$, meaning the contacts can squeeze the object without moving it.

**Form closure** is the frictionless case. Constraining a body with $n$ degrees of freedom by frictionless point contacts needs at least $n+1$ contacts (4 in the plane, 7 in space).

#### Quality Metrics

- **Ferrari–Canny $\epsilon$ metric:** the radius of the largest ball centered at the origin that fits inside the GWS, computed with the sum of normal forces limited to one. A larger $\epsilon$ means a larger disturbance wrench can be resisted in the worst direction. The metric is positive only for force-closure grasps.
- **Minimum total normal force for a task wrench:** the smallest sum of normal forces that lets the contacts balance a specific wrench (such as weight plus inertial load). If the GWS is described by facets $\mathbf{n}_k\cdot\mathbf{x} + b_k \le 0$ (with $b_k<0$ when the origin is inside), the required scale for a wrench $\mathbf{w}_{hold}$ that the contacts must supply is:

$$s^{*} = \max_k \frac{\mathbf{n}_k\cdot\mathbf{w}_{hold}}{-b_k}$$

- **Robust force-closure probability:** the fraction of Monte Carlo samples (with random contact position, friction, and pose errors) that remain in force closure.

Because torque and force have different units, the torque component of a wrench is normalized by a characteristic length (here the object radius), and $\epsilon$ depends on that choice.

**Example: Force Closure and Required Force for a Disk**

The script builds the primitive wrenches (friction-cone edges, unit normal force) for contacts on a unit disk, forms the convex hull with SciPy, and computes $\epsilon$ and the minimum normal force to hold a 0.8 kg disk against gravity plus a 5 m/s² vertical acceleration.

```python
import math
import numpy as np
from scipy.spatial import ConvexHull

def primitive_wrenches(angles_deg, mu, radius=1.0):
    """Friction-cone edge wrenches (fx, fy, torque/radius) for contacts on a disk."""
    W = []
    for ang in np.radians(angles_deg):
        p = radius * np.array([np.cos(ang), np.sin(ang)])
        n = -p / np.linalg.norm(p)               # inward unit normal
        t = np.array([-n[1], n[0]])              # unit tangent
        for s in (+1, -1):
            f = n + s * mu * t                   # cone edge with unit normal component
            tau = (p[0] * f[1] - p[1] * f[0]) / radius
            W.append([f[0], f[1], tau])
    return np.array(W)

def epsilon(angles_deg, mu):
    W = primitive_wrenches(angles_deg, mu)
    if np.linalg.matrix_rank(W - W.mean(axis=0)) < 3:
        return 0.0                               # degenerate: no force closure
    hull = ConvexHull(W)
    return max(0.0, -hull.equations[:, 3].max()) # zero if the origin is outside the hull

def min_normal_force(angles_deg, mu, w_hold):
    W = primitive_wrenches(angles_deg, mu)
    hull = ConvexHull(W)
    n, b = hull.equations[:, :3], hull.equations[:, 3]
    return max(0.0, np.max(n @ w_hold / (-b)))

for mu in (0.2, 0.4, 0.8):
    print(f"mu={mu:.1f}: eps(2 contacts)={epsilon([0,180],mu):.4f}  "
          f"eps(3 contacts)={epsilon([0,120,240],mu):.4f}")

mu = 0.4
half = math.degrees(math.atan(mu))
print(f"friction half-angle = {half:.1f} deg; predicted closure limit offset = {2*half:.1f} deg")
for d in (0, 10, 20, 30, 40, 50):
    print(f"offset={d:2d} deg: eps={epsilon([0,180-d],mu):.4f}")

m, g, a = 0.8, 9.81, 5.0
w_hold = np.array([0.0, m * (g + a), 0.0])       # wrench the contacts must supply
s2 = min_normal_force([0, 180], 0.4, w_hold)
s3 = min_normal_force([0, 120, 240], 0.4, w_hold)
s2r = min_normal_force([90, 270], 0.4, w_hold)
print(f"2 contacts: total normal force = {s2:.2f} N (per pad {s2/2:.2f} N)")
print(f"3 contacts: total normal force = {s3:.2f} N")
print(f"2 contacts rotated 90deg (pads above/below): total normal force = {s2r:.2f} N")
```

**Output**

```text
mu=0.2: eps(2 contacts)=0.1400  eps(3 contacts)=0.2000
mu=0.4: eps(2 contacts)=0.2722  eps(3 contacts)=0.4000
mu=0.8: eps(2 contacts)=0.4924  eps(3 contacts)=0.8000
friction half-angle = 21.8 deg; predicted closure limit offset = 43.6 deg
offset= 0 deg: eps=0.2722
offset=10 deg: eps=0.2088
offset=20 deg: eps=0.1462
offset=30 deg: eps=0.0840
offset=40 deg: eps=0.0222
offset=50 deg: eps=0.0000
2 contacts: total normal force = 29.62 N (per pad 14.81 N)
3 contacts: total normal force = 14.92 N
2 contacts rotated 90deg (pads above/below): total normal force = 11.85 N
```

**Interpretation**

- Two antipodal frictional contacts already give planar force closure, and $\epsilon$ increases with $\mu$ (0.14, 0.27, and 0.49 for $\mu$ = 0.2, 0.4, and 0.8). For this symmetric three-contact grasp, $\epsilon$ equals $\mu$ numerically, which is specific to the configuration and the length normalization.
- Moving one contact away from the antipodal position reduces $\epsilon$ until it reaches zero near an offset of $2\arctan\mu \approx 43.6^\circ$. This matches the geometric condition that the line joining the two contacts must lie inside both friction cones.
- With pads on the left and right and gravity acting vertically, the weight must be carried entirely by friction, and the result of 14.81 N per pad matches the closed-form $m(g+a)/(2\mu)$. With the pads above and below, the lower pad can carry the weight by normal force and the required total is 11.85 N, which equals $m(g+a)$. Grasp orientation relative to gravity therefore changes the force requirement.
- This quasi-static analysis assumes the contact forces can be distributed in the best possible way among the pads. A real gripper with symmetric squeeze force, finite stiffness, and actuator limits will need more force in some configurations, so use the analytic number as a lower bound.

---

### Contact Geometry and Collision Detection

Collision detection supplies the contact points, normals, and penetration depths that the contact model turns into forces.

| Stage | Method | Role and Notes |
| --- | --- | --- |
| Broad phase | Axis-aligned bounding boxes in a tree, sweep-and-prune, spatial hashing | Quickly discards pairs of bodies that cannot touch |
| Narrow phase, analytic shapes | Sphere, capsule, box, plane tests | Fast and exact, good for simplified gripper and part models |
| Narrow phase, convex shapes | GJK algorithm for distance, EPA for penetration depth and normal, separating-axis test for polytopes | Standard for convex bodies |
| Non-convex shapes | Convex decomposition (a part is split into convex pieces), triangle mesh with bounding-volume hierarchy, signed distance fields | Convex decomposition is accurate but multiplies the contact count |
| Contact manifold | Clipping and reduction of face-to-face contact into a few representative points | Stable resting contact needs several points or a patch |

**Geometry Preparation**

- **Use convex pieces for hand and object collision shapes.** The convex hull of a concave part fills its pockets and creates false contact. A part with a handle, hole, or recess should be decomposed.
- **Keep visual and collision geometry separate.** Collision shapes should be simplified, watertight, and free of tiny sliver triangles.
- **Resolve features that matter.** A fingertip with a small fillet radius gives a different contact normal history than a sharp edge. Features much smaller than the contact resolution of the engine are ignored or cause jitter.
- **Represent texture and serrations by friction,** not by geometry, unless the real gripper relies on penetration of the surface.
- **Set contact margins deliberately.** A positive margin (contact created before touch) improves stability and costs accuracy of the gap, so keep it small relative to the part tolerance.
- **Check thin parts.** Thin sheets and shells can tunnel through each other at large time steps. Use smaller steps, continuous collision detection, or thickness.

---

### Normal Contact Formulations

| Formulation | Idea | Strengths | Limitations |
| --- | --- | --- | --- |
| Penalty (spring-damper) | Force from penetration depth and rate | Simple, supports calibrated impact behavior | Stiff, so it needs small steps. Parameters have to be calibrated |
| Soft (regularized) constraint | Constraint with finite compliance, solved with other constraints | Robust, allows larger steps, gives unique forces for redundant contacts | Adds some penetration and compliance that affect forces |
| Complementarity (rigid contact) | Contact impulse and gap satisfy a complementarity condition | No stiff springs, large steps possible | Harder solver, internal squeeze forces are indeterminate for rigid contacts |
| Hydroelastic (pressure field) | Compliant bodies carry a pressure field, and the contact patch comes from the intersecting fields | Gives a patch and natural torsional friction | More computation, needs a modulus and a suitable geometry |
| Deformable (finite element) | Volumetric elements for the pad or part | Captures large deformation and real patch shape | Expensive, so use for the pad design questions, not for many grasp trials |

**Penalty contact (Hunt–Crossley form).** With penetration $\delta$, stiffness $k$, exponent $n_e$ (3/2 for Hertz-like contact), restitution $e$, and approach speed $\dot{\delta}^{(-)}$:

$$F_n = k\,\delta^{\,n_e} + \chi\,\delta^{\,n_e}\,\dot{\delta}, \qquad \chi = \frac{3\,(1-e)\,k}{2\,\dot{\delta}^{(-)}}\;\;\text{for } n_e=\tfrac{3}{2}$$

This damping expression reproduces the target restitution well for high restitution, and less accurately for low values, so calibrate the damping against a measured rebound.

**Time-stepping complementarity (rigid contact).** With step size $h$, mass matrix $\mathbf{M}$, velocities $\mathbf{v}$ and $\mathbf{v}^{+}$ before and after the step, external force $\mathbf{f}_{ext}$, contact Jacobians $\mathbf{J}_n$ and $\mathbf{J}_t$, and contact impulses $\boldsymbol{\lambda}_n$ and $\boldsymbol{\lambda}_t$ over the step:

$$\mathbf{M}\left(\mathbf{v}^{+}-\mathbf{v}\right) = h\,\mathbf{f}_{ext} + \mathbf{J}_n^{\top}\boldsymbol{\lambda}_n + \mathbf{J}_t^{\top}\boldsymbol{\lambda}_t$$



$$0 \le \boldsymbol{\lambda}_n \;\perp\; \frac{\boldsymbol{\phi}}{h} + \mathbf{J}_n\mathbf{v}^{+} \ge 0$$

Friction follows the maximum dissipation principle, so the tangential impulse is the one inside the cone that removes the most energy from the sliding motion:

$$\boldsymbol{\lambda}_t \in \arg\min_{\lVert\boldsymbol{\lambda}_t'\rVert \le \mu\lambda_n}\; \mathbf{v}_t^{+\top}\boldsymbol{\lambda}_t'$$

**Squeeze indeterminacy.** When two perfectly rigid pads squeeze a rigid part, the contact model alone does not determine how large the internal squeeze force is. Soft or compliant contact, or an explicit actuator force model, resolves it. If a rigid-contact grasp simulation gives arbitrary grip forces, this is usually the cause.

---

### Friction Modeling for Grasps

| Aspect | Model | Notes |
| --- | --- | --- |
| Coulomb sliding friction | Friction cone with coefficient $\mu$ | Needs measurement for each pad-part pair |
| Cone shape | Pyramid (linear) or elliptic (quadratic) cone | A pyramid makes friction direction-dependent. An elliptic cone is isotropic and needs a nonlinear solver |
| Stick-slip behavior | Tangential spring until the Coulomb limit, or a regularized sign function | A regularized sign function lets a held part creep slowly |
| Speed dependence | Stribeck curve, with static friction above kinetic friction | Gives stick-slip chatter at low speed |
| Torsional (spin) friction | Resistance to rotation about the contact normal, proportional to the patch size | Essential for soft pads holding a part at a single contact |
| Rolling friction | Resistance to rolling of cylinders and spheres | Often small, but matters for round parts |
| Anisotropy | Direction-dependent friction from texture | Few engines support it by default [Unverified: varies by package] |

**Example: Pyramid Approximation Error**

```python
import math

for m in (3, 4, 6, 8, 16):
    print(f"m={m:2d}: inscribed mu ratio={math.cos(math.pi/m):.4f}, "
          f"circumscribed={1/math.cos(math.pi/m):.4f}")
```

**Output**

```text
m= 3: inscribed mu ratio=0.5000, circumscribed=2.0000
m= 4: inscribed mu ratio=0.7071, circumscribed=1.4142
m= 6: inscribed mu ratio=0.8660, circumscribed=1.1547
m= 8: inscribed mu ratio=0.9239, circumscribed=1.0824
m=16: inscribed mu ratio=0.9808, circumscribed=1.0196
```

A four-sided pyramid inscribed in the cone can reduce the effective friction coefficient to 71% of the nominal value in the worst direction, while a circumscribed one can overstate it by 41%. This direction dependence can change the success of a grasp with the same nominal $\mu$, so use at least an eight-sided pyramid or an elliptic cone for grasp studies where friction margins are small.

**Soft-Finger Patch and Torsional Capacity**

For an elastic sphere of radius $R$ pressed on a rigid flat with normal force $N$ and reduced modulus $E^{*}$ (with $1/E^{*}=(1-\nu^2)/E$ for a rigid counter surface), Hertz theory gives the patch radius and penetration:

$$a = \left(\frac{3\,N\,R}{4\,E^{*}}\right)^{1/3}, \qquad \delta = \frac{a^{2}}{R}$$

For Coulomb friction under a Hertzian pressure distribution, the maximum torsion moment the patch can resist about the contact normal is:

$$M_{t,max} = \frac{3\pi}{16}\,\mu\,N\,a$$

```python
import math

E, nu, R, mu = 20e6, 0.45, 0.005, 0.5        # pad modulus (Pa), Poisson ratio, radius (m), friction
Es = E / (1 - nu**2)
for N in (5, 10, 20):
    a = (3 * N * R / (4 * Es)) ** (1 / 3)
    delta = a**2 / R
    Mt = 3 * math.pi / 16 * mu * N * a
    print(f"N={N:2d} N: a={a*1e3:.3f} mm, delta={delta*1e3:.4f} mm, "
          f"torsion limit={Mt*1e3:.3f} N*mm")
```

**Output**

```text
N= 5 N: a=0.908 mm, delta=0.1648 mm, torsion limit=1.337 N*mm
N=10 N: a=1.144 mm, delta=0.2615 mm, torsion limit=3.368 N*mm
N=20 N: a=1.441 mm, delta=0.4151 mm, torsion limit=8.487 N*mm
```

**Interpretation**

- The patch radius grows with $N^{1/3}$, so the torsion limit grows as $N^{4/3}$. Doubling the grip force from 10 N to 20 N raises the torsional capacity by a factor of about 2.5.
- A pad that resists rotation about its normal is a major reason a part held at two soft contacts does not pivot. A point-contact model with no torsional friction would predict rotation at a tiny moment.
- The numbers assume linear elasticity, small strain, and a smooth spherical pad. Elastomer pads at large strain and textured pads depart from this, so measure the real torsion limit when part rotation matters.

---

### Solvers and Numerics

| Topic | Practice | Notes |
| --- | --- | --- |
| Iterative solvers (projected Gauss–Seidel and variants) | Fast and simple, used in many real-time engines | Convergence is slow for stiff, high mass-ratio, or many-contact problems, and under-converged solutions look soft or slippery |
| Newton-type and convex solvers | More accurate contact forces, supports elliptic cones | Higher cost per step |
| Pivoting solvers for linear complementarity | Exact for small problems | Do not scale to many contacts |
| Warm starting | Reuse previous contact impulses as the initial guess | Improves convergence for persistent contacts |
| Time step | Small enough to resolve the contact dynamics and finger speed | Check by halving the step and confirming that success and forces do not change |
| Sub-stepping | Several solver steps per control step | Helps when finger speed or pad stiffness is high |
| Mass ratio | Avoid very light fingers attached to very heavy arms in one solver island | Large ratios degrade iterative solvers |
| Units and scaling | Use consistent units and sensible magnitudes | Millimeter-scale parts in meter units can hit numerical tolerances |

**Typical Parameters to Document**

| Parameter | Meaning | How to Set |
| --- | --- | --- |
| Sliding friction coefficient | Cone slope | Tilt or pull test on the real pad and part |
| Torsional and rolling friction | Spin and rolling resistance | Measure, or derive from the patch model |
| Contact stiffness and damping, or compliance | Normal response | Fit a force-displacement curve |
| Restitution | Rebound at impact | Drop or pendulum test |
| Contact margin | Distance at which contacts are created | Small compared to part tolerance |
| Solver iterations and tolerance | Accuracy of the contact solution | Increase until results are stable |
| Time step and sub-steps | Temporal resolution | Convergence check |
| Cone type and facets | Friction model fidelity | Elliptic cone, or at least eight facets |

[Unverified: parameter names, defaults, and units differ between packages, so convert carefully when moving a model between tools.]

---

### Grasp Simulation Pipeline

```mermaid
flowchart TD
    Q["What does the grasp question need?"] --> A{"Large deformation of pad or part?"}
    A -- "Yes" --> B["Deformable contact: FEM or hydroelastic pressure field"]
    A -- "No" --> C{"Finite contact patch, twisting or rolling matters?"}
    C -- "Yes" --> D["Soft-finger or patch model with torsional friction"]
    C -- "No" --> E{"Many contacts or high throughput needed?"}
    E -- "Yes" --> F["Time-stepping complementarity or convex soft contact"]
    E -- "No" --> G{"Impact transient and force peaks needed?"}
    G -- "Yes" --> H["Penalty contact with calibrated stiffness and damping"]
    G -- "No" --> I["Point contact with friction cone, quasi-static analysis"]
```

**Stages**

1. **Grasp generation.** Candidates come from analytic rules (antipodal points on opposing surfaces), random sampling of poses, planners, or learned models. Pre-filter with the quasi-static metrics so that dynamic simulation time is spent on plausible grasps.
2. **Approach and closing.** Move the gripper to the pre-grasp pose and close. Closing can be position-controlled (to a target width) or force-controlled (a controller with a force limit). The closing speed sets the impact, and a speed that is too high can knock the part away before the fingers grip it.
3. **Settling.** Run until the part and fingers are at rest within a velocity threshold for a set time. Record the contact forces and the part pose.
4. **Disturbance tests.** Apply the loads the task will impose: gravity in several orientations, a lift, a shake, a rotation of the hand, and external wrenches. Use the actual robot motion profile when it is known.
5. **Outcome classification.** Define success explicitly (for example, part displacement and rotation below thresholds, and no loss of contact) and record the failure modes (slip, rotation, drop, collision, finger collision with the table).
6. **Uncertainty sampling.** Randomize part pose error, friction coefficient, part mass and center of mass, pad stiffness, closing speed, and sensor or control delay across their plausible ranges.
7. **Statistics.** Aggregate the success rate and its confidence interval, and rank the failure modes.

**Statistics of Grasp Success**

A simulated success rate $\hat{p}$ from $n$ trials has sampling uncertainty. The Wilson score interval with normal quantile $z$ (1.96 for 95% confidence) is:

$$\hat{p}_{\pm} = \frac{\hat{p} + \dfrac{z^{2}}{2n} \pm z\sqrt{\dfrac{\hat{p}(1-\hat{p})}{n} + \dfrac{z^{2}}{4n^{2}}}}{1 + \dfrac{z^{2}}{n}}$$

When no failures are seen in $n$ trials, a quick approximation for the 95% upper bound on the failure rate is $3/n$ (the rule of three).

```python
import math

def wilson(k, n, z=1.96):
    p = k / n
    c = (p + z * z / (2 * n)) / (1 + z * z / n)
    h = z / (1 + z * z / n) * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n))
    return c - h, c + h

for k, n in ((94, 100), (470, 500), (300, 300)):
    lo, hi = wilson(k, n)
    print(f"{k}/{n}: rate={k/n:.3f}, 95% Wilson interval=[{lo:.4f}, {hi:.4f}]")
```

**Output**

```text
94/100: rate=0.940, 95% Wilson interval=[0.8752, 0.9722]
470/500: rate=0.940, 95% Wilson interval=[0.9156, 0.9577]
300/300: rate=1.000, 95% Wilson interval=[0.9874, 1.0000]
```

**Interpretation**

- A 94% success rate from 100 trials is statistically compatible with anything from about 88% to 97%. Five times as many trials narrow the interval to about 92% to 96%.
- Demonstrating a very high reliability needs many trials. Even 300 successes in 300 trials only bound the failure rate at roughly 1.3% at 95% confidence.
- A simulated success rate describes the model, not the real cell. It is only as meaningful as the uncertainty distributions and the contact parameters behind it.

---

### Contact Modeling by Gripper Type

| Gripper Type | Key Contact Considerations | Suitable Modeling |
| --- | --- | --- |
| Parallel jaw with rigid pads | Two or few contacts, friction-limited, orientation relative to gravity matters | Point contact with friction cone, elliptic cone or fine pyramid |
| Parallel jaw with elastomer pads | Finite patch, torsional resistance, compliance | Soft-finger or hydroelastic model, calibrated pad stiffness |
| Multi-finger or adaptive hand | Many contacts, finger kinematics, contact sequence | Time-stepping complementarity or convex soft contact, many trials |
| Vacuum cup | Seal formation, differential pressure force, peeling, leakage | Cup as compliant spring plus friction, pressure-area force, flow model or FEM of the lip |
| Soft pneumatic or fin-ray | Large deformation, self-contact | Finite element simulation or reduced-order model |
| Magnetic | Force depends on gap and part thickness | Field force from a measured or computed map, plus contact for the surface |
| Needle or pinch | Penetration into the part | Part-specific modeling, often experimental |

For vacuum grasping, the pressure force is approximately the differential pressure times the effective sealed area, and the holding capacity against a lateral load is limited by the cup's friction and by the cup's compliance and lip deformation. [Unverified: published holding forces assume ideal sealing, so test against the real surface finish and porosity.]

---

### Calibration and Validation

| Parameter or Behavior | Measurement | Notes |
| --- | --- | --- |
| Sliding friction | Tilt test: $\mu \approx \tan\theta_{slip}$, or a constant-speed pull test with a force sensor | Test on the real pad, the real part, and realistic contamination |
| Contact stiffness | Compress the pad on the part and record force against displacement | Fit a power law for the penalty model, or a modulus for hydroelastic and FEM |
| Torsional capacity | Twist a pressed part on the pad with a torque sensor | Needed for soft pads |
| Restitution | Drop and rebound test | Calibrate damping |
| Grasp outcome | Physical trials over many poses and parts | Compare success and failure per trial between simulation and reality |
| Grip force | Force sensor between the fingers, or tactile sensor | Check the actuator and force model |
| Slip onset | Increase robot acceleration until slip | Compare with the simulated threshold |

**Key Points**

- Calibrate on simple measurements and then test on independent grasps. A model tuned to reproduce one grasp may be wrong for the next.
- Compare **per-trial agreement** (for each physical trial, did the simulation predict the same outcome?) in addition to the overall success rate. Equal averages can hide poor agreement.
- If conclusions change within the plausible range of a parameter, measure that parameter more accurately, or design the grasp with extra margin.

**Common Sources of Simulation-to-Reality Gap**

| Source | Effect |
| --- | --- |
| Friction mismatch (contamination, humidity, wear, speed dependence) | Slip predicted too late or too early |
| Pad compliance and patch shape not modeled | Wrong torsional and rotational behavior |
| Finger and gripper flexibility ignored | Grip force and position error |
| Part CAD differs from the real part (tolerance, mass distribution, surface) | Wrong center of mass and contact geometry |
| Controller dynamics and latency | Different closing speed and force overshoot |
| Contact solver under-converged | Soft or slippery contact in simulation |
| Idealized sensing and perfect pose knowledge | Overly optimistic success rate |

Randomizing parameters in simulation across plausible ranges (domain randomization) reduces sensitivity to these errors, particularly when training learned grasping policies. The randomization ranges should still be informed by measurements.

---

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Using the convex hull of a concave part | False contacts in pockets, wrong grasp outcomes | Convex decomposition or signed distance fields |
| Default friction values from the software | Unreliable slip prediction | Measure and set per material pair |
| Pyramid friction with few facets | Direction-dependent friction | At least eight facets or an elliptic cone |
| Point contacts for soft pads | No torsional resistance, spurious part rotation | Soft-finger or hydroelastic model |
| Rigid pads with indeterminate squeeze force | Arbitrary grip force | Compliant contact or an explicit force model |
| Large time step with thin or fast parts | Tunneling and missed contacts | Smaller step, continuous collision detection |
| Too few solver iterations | Soft, sliding, or sinking contact | Increase iterations, check convergence |
| Treating quasi-static quality metrics as the final answer | Dynamic effects ignored | Follow with dynamic tests |
| Reporting success rate without trial count | Overstated confidence | Report the interval and the sampling distributions |
| Not validating on real grasps | Model used outside its basis | Compare per-trial outcomes against physical trials |

---

### Software Landscape

Tools used for grasp and contact simulation include robotics physics engines and frameworks (for example MuJoCo, Drake, Bullet and PyBullet, NVIDIA Isaac Sim with PhysX, Gazebo, Project Chrono), classic grasp-analysis environments (for example GraspIt!), and commercial multibody and finite-element packages. Their contact formulations (penalty, soft constraint, complementarity, hydroelastic), friction cone options, patch and torsional friction support, and deformable body capabilities differ and change between versions. Check the current documentation for the feature a study depends on.

---

### Standards and References

- **ISO 14539:** manipulating industrial robots, object handling with grasp-type grippers, vocabulary and presentation of characteristics.
- **ISO 10218-1 and ISO 10218-2:** safety requirements for industrial robots and robot systems.
- **ISO/TS 15066:** guidance for collaborative robot operation, which bears on contact forces and pressures between the tool and a person.
- **ISO 8295 and ASTM D1894:** friction coefficient measurement methods for plastic film and sheeting, a starting point for friction test procedures [Unverified: adapt the method to the pad and part materials actually in use].
- **ASME V&V 10:** guide for verification and validation in computational solid mechanics.

Applicable editions and regional requirements vary, so confirm the current versions for the specific application.

---

### Conclusion

Grasp simulation combines analytic grasp mechanics with dynamic contact simulation. Wrench-space analysis screens candidate grasps and sets the force a task requires, and dynamic simulation then tests the closing, holding, and disturbance response with the chosen contact model. The most influential choices are the friction model (including cone shape and torsional friction), the contact formulation for pad compliance, and the contact parameters, which should come from measurements. A trustworthy study reports its success rate with a confidence interval, states its parameter uncertainty, and checks its predictions against physical trials.

**Related Topics**

- Grasp planning and learning-based grasp synthesis
- Tactile sensing and slip detection for end-effectors
- Hydroelastic and finite element contact for soft pads
- Vacuum cup modeling, seal mechanics, and flow simulation
- Multibody dynamics of grippers and actuator models
- Convex decomposition and collision geometry preparation
- Friction identification and surface characterization for gripper pads
- Domain randomization and sim-to-real transfer for grasping
- Robust grasp metrics under pose and friction uncertainty
- Hardware-in-the-loop validation of grasp simulation