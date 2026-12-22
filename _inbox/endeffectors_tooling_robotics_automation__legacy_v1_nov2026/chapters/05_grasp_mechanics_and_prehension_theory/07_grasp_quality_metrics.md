## Grasp Quality Metrics


Grasp quality metrics are scalar (or occasionally vector) scores that quantify how "good" a candidate grasp is, meaning how well a gripper or hand holds an object against disturbances. They are used to rank candidate grasps, to reject infeasible ones, to tune finger placement, and to generate training labels for learned grasp planners. This reference covers the physical foundations, the main families of metrics, the underlying mathematics, a verified worked example with code, and guidance for choosing a metric for a given end-effector.

---

### Purpose and Scope

A grasp planner typically produces many candidate grasps (contact points, normals, approach poses). A grasp quality metric $Q$ maps each candidate to a number:

$$Q: (\text{object}, \text{contacts}, \text{gripper}, \text{task}, \text{uncertainty}) \rightarrow \mathbb{R}$$

Metrics answer different questions:

- **Feasibility:** Can the grasp resist arbitrary disturbances at all (force closure)?
- **Margin:** How large a disturbance can it resist for a given force budget?
- **Efficiency:** How little grip force is needed to hold a specific load?
- **Robustness:** How likely is it to succeed under pose, friction, and shape uncertainty?
- **Dexterity:** Can the hand maintain or adjust the grasp without losing it?

No single metric answers all of these, which is why a taxonomy of metrics exists.

---

### Prerequisite Concepts

**Contact models.** A contact model describes which forces a contact can transmit to the object:

- **Point contact without friction (PCWOF):** only a normal force, $f = f_n n$ with $f_n \ge 0$.
- **Point contact with friction (PCWF):** Coulomb friction, with tangential force bounded by $\lVert f_t \rVert \le \mu f_n$, $f_n \ge 0$. The set of admissible forces is the friction cone with half-angle $\arctan\mu$.
- **Soft-finger contact (SFC):** PCWF plus a torsional moment about the normal, $\lvert \tau_n \rvert \le \gamma f_n$, where $\gamma$ is a torsional friction coefficient. This models compliant fingertip pads.

**Linearized friction cone.** The circular cone is approximated by $m$ edge vectors:

$$d_{ij} = n_i + \mu\left(\cos\theta_j\, t_{1,i} + \sin\theta_j\, t_{2,i}\right), \quad \theta_j = \frac{2\pi j}{m}$$

Every admissible contact force is $f_i = \sum_{j=1}^{m} \alpha_{ij} d_{ij}$ with $\alpha_{ij} \ge 0$. Because the edges lie on the true cone, the polyhedral cone is inscribed in it, so metrics computed from it are slightly conservative (they never overestimate with respect to the true cone).

**Wrench.** A wrench combines a force and a torque about a reference point (usually the object's center of mass):

$$w = \begin{bmatrix} f \\ \tau / L \end{bmatrix} \in \mathbb{R}^6$$

The torque is divided by a characteristic length $L$ (for example, object radius or maximum distance from the reference point to the surface) so that all six components have force units.

**Grasp matrix.** For contact $i$ at position $p_i$ with force $f_i$ expressed in the object frame, the wrench exerted on the object is $w = \sum_i G_i f_i = G f$, with

$$G_i = \begin{bmatrix} I_3 \\ [p_i]_\times / L \end{bmatrix}, \qquad G = \begin{bmatrix} G_1 & \cdots & G_n \end{bmatrix}$$

where $[p]_\times$ is the skew-symmetric cross-product matrix. To resist an external wrench $w_{ext}$, contact forces must satisfy $G f = -w_{ext}$.

**Force closure.** A grasp has force closure if, for any external wrench $w_{ext} \in \mathbb{R}^6$, there exist admissible contact forces (inside the friction cones) with $G f = -w_{ext}$. Force closure is a binary property. Quality metrics refine it into a continuous score.

**Grasp wrench space (GWS).** The GWS $\mathcal{W}$ is the set of all wrenches the contacts can apply under a normalization of contact forces. The grasp has force closure if and only if the origin lies in the interior of $\mathcal{W}$.

---

### Taxonomy of Grasp Quality Metrics

```mermaid
flowchart TD
    Q["Grasp Quality Metrics"] --> A["Contact-geometry based"]
    Q --> B["Grasp-matrix algebraic"]
    Q --> C["Wrench-space based"]
    Q --> D["Task-oriented"]
    Q --> E["Hand / gripper dependent"]
    Q --> F["Robustness / uncertainty"]
    Q --> G["Learning-based"]
    A --> A1["Grasp polygon area"]
    A --> A2["Centroid to CoM distance"]
    A --> A3["Antipodal angle margin"]
    B --> B1["Minimum singular value"]
    B --> B2["Isotropy / condition number"]
    B --> B3["Volume of G G transpose"]
    C --> C1["Ferrari-Canny epsilon L1 / Linf"]
    C --> C2["GWS volume"]
    D --> D1["Task wrench space coverage"]
    D --> D2["Minimum grip force"]
    E --> E1["Actuation-limited GWS"]
    E --> E2["Suction / soft-gripper metrics"]
    F --> F1["Probability of force closure"]
    F --> F2["Robust epsilon"]
    G --> G1["GQ-CNN style success probability"]
```

| Family | Typical output | Needs friction model | Needs force limits | Relative cost |
| --- | --- | --- | --- | --- |
| Contact geometry | Area, distance, angle | Partial (antipodal) | No | Very low |
| Grasp-matrix algebraic | Singular value, volume | No | No | Low |
| Wrench-space (Ferrari-Canny) | $\epsilon$, volume | Yes | Yes (normalization) | Medium to high |
| Task-oriented | Scale factor, force | Yes | Yes | Medium |
| Actuation-limited | $\epsilon$ under torque limits | Yes | Yes | Medium to high |
| Robustness | Probability, percentile | Yes | Yes | High (sampling) |
| Learning-based | Success score | Implicit | Implicit | Low at inference |

---

### Contact-Geometry Metrics

These metrics use only contact positions and normals, and are cheap enough for large-scale screening.

- **Grasp polygon area (or polyhedron volume):** the area of the polygon formed by the contact points. A larger area generally improves resistance to torques about axes in the contact plane.
- **Centroid-to-center-of-mass distance:** $d_c = \lVert \bar{p} - x_{com} \rVert$ with $\bar{p}$ the centroid of contact points. Smaller values reduce gravity-induced torque on the grasp.
- **Antipodal angle margin (parallel-jaw grippers):** let $\beta_i$ be the angle between the inward contact normal $n_i$ and the line connecting the two contacts. A planar two-contact friction grasp has force closure when both $\beta_i \le \arctan\mu$. A margin metric is

$$m = \arctan\mu - \max_i \beta_i$$

with $m > 0$ indicating that the connecting line lies inside both friction cones.

**Limitation:** two frictional point contacts cannot resist torque about the line joining them. The antipodal condition is therefore a planar force-closure criterion. In 3D, real parallel-jaw grasps depend on finger-pad area contact (modeled as soft-finger or patch contact) to resist that torque.

---

### Grasp-Matrix Algebraic Metrics

These metrics are borrowed from manipulability analysis and use only the singular values $\sigma_1 \ge \dots \ge \sigma_6$ of $G$.

| Metric | Definition | Meaning |
| --- | --- | --- |
| Minimum singular value | $\sigma_{min}(G)$ | Wrench in the weakest direction per unit contact force |
| Isotropy index | $\sigma_{min}/\sigma_{max}$ (inverse of condition number) | Uniformity across wrench directions (1 is ideal) |
| Volume measure | $\sqrt{\det(G G^T)} = \prod_i \sigma_i$ | Volume of the unit-force ellipsoid mapped to wrench space |

**Properties and caveats:**

- They ignore friction-cone constraints and force bounds, treating contact forces as unconstrained (including pulling on the object). A grasp can score well and still lack force closure.
- They depend on the choice of reference point and the length scale $L$, because $L$ changes the relative scaling of torque and force components. [Inference] Rankings of grasps can therefore change with $L$, so use the same $L$ for all candidates being compared.
- They are useful as fast pre-filters, not as final success predictors.

---

### Wrench-Space Metrics: The Ferrari-Canny Family

The Ferrari-Canny metric (1992) is the most widely used analytic grasp quality measure. It measures the largest disturbance wrench, in the worst-case direction, that the grasp can resist for a unit force budget.

**Two normalizations of the force budget:**

$$\mathcal{W}_{L_1} = \left\{ G f \;:\; f_i \in FC_i,\; \sum_{i=1}^{n} f_{n,i} \le 1 \right\}$$



$$\mathcal{W}_{L_\infty} = \left\{ G f \;:\; f_i \in FC_i,\; f_{n,i} \le 1 \;\; \forall i \right\}$$

where $FC_i$ is the friction cone of contact $i$ and $f_{n,i}$ is its normal force component.

- **$L_1$ ("total force"):** a fixed budget shared by all contacts, which suits a gripper whose total grip force is limited (for example, a single pneumatic actuator). $\mathcal{W}_{L_1}$ is the convex hull of the origin and all primitive wrenches $w_{ij} = G_i d_{ij}$.
- **$L_\infty$ ("per-contact force"):** each contact has its own limit, which suits independently actuated fingers. $\mathcal{W}_{L_\infty}$ is the Minkowski sum of the per-contact wrench sets.

**Quality definition:**

$$\epsilon = \max\{\, r \ge 0 \;:\; B_r(0) \subseteq \mathcal{W} \,\} = \min_{\lVert u \rVert = 1}\; \max\{\lambda : \lambda u \in \mathcal{W}\}$$

That is, $\epsilon$ is the radius of the largest origin-centered ball inscribed in the GWS. If the hull is written as facets $a_k^T w \le b_k$ with unit normals $a_k$, then $\epsilon = \min_k b_k$. Force closure holds if and only if $\epsilon > 0$.

**Directional LP.** For a single direction $u$, the maximum resistible wrench scale under the $L_1$ budget is the linear program

$$\lambda^*(u) = \max_{\alpha \ge 0,\; \lambda}\; \lambda \quad \text{s.t.} \quad W\alpha = \lambda u,\;\; \mathbf{1}^T\alpha \le 1$$

where the columns of $W$ are the primitive wrenches. Then $\epsilon = \min_u \lambda^*(u)$.

**Physical interpretation.** If the gripper can apply total normal force $F_{max}$ (under $L_1$), the grasp can resist any disturbance whose normalized wrench norm is at most $\epsilon F_{max}$. A torque disturbance of that magnitude corresponds to $\epsilon F_{max} L$ in N·m.

(SVG diagram of the geometric meaning of $\epsilon$:)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 290" width="400" height="290" role="img">
<title>Grasp Wrench Space Cross-Section (svg_diagram)</title>
<text x="200" y="20" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">Grasp Wrench Space Cross-Section (svg_diagram)</text>
<polygon points="110,70 290,70 350,150 290,230 110,230 50,150" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="2" />
<circle cx="200" cy="150" r="80" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" />
<circle cx="200" cy="150" r="3" fill="currentColor" />
<line x1="200" y1="150" x2="200" y2="70" stroke="currentColor" stroke-width="2" />
<text x="208" y="114" font-size="14" font-family="serif" font-style="italic" fill="currentColor">ε</text>
<text x="212" y="166" font-size="11" font-family="sans-serif" fill="currentColor">origin</text>
<text x="330" y="100" font-size="12" font-family="sans-serif" fill="currentColor">W</text>
<text x="200" y="258" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">2D slice of the 6D hull: ε = radius of largest inscribed ball</text>
<text x="200" y="276" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">(distance from origin to nearest facet)</text>
</svg>

**Comparison of normalizations:**

| Aspect | $L_1$ | $L_\infty$ |
| --- | --- | --- |
| Budget | Sum of normal forces | Per-contact normal force |
| Typical hardware | One shared actuator | Independent finger actuators |
| Hull construction | Convex hull of primitive wrenches | Minkowski sum of per-contact sets |
| Computational cost | Lower | Grows as $(m+1)^n$ vertices when summing naively |
| Value scale | Not comparable to $L_\infty$ values | Not comparable to $L_1$ values |

**Other wrench-space metrics:**

- **GWS volume:** $\text{Vol}(\mathcal{W})$ measures overall wrench capacity and is less pessimistic than $\epsilon$, because $\epsilon$ is governed by the single weakest direction.
- **Centroid of the GWS:** the offset of its centroid from the origin indicates a bias toward certain disturbance directions.

**Reference-point dependence.** Torque components depend on the reference point and $L$. Choose the center of mass (or another physically motivated point) and a consistent $L$ for all candidates being compared.

---

### Task-Oriented Metrics

A grasp for pouring, screwing, or insertion rarely faces disturbances in all six directions equally. A **task wrench space (TWS)** $\mathcal{T}$, a polytope of wrenches the task may impose (for example, gravity plus expected inertial and contact loads), encodes this.

**Task coverage scale:**

$$s^* = \max\{\, s \ge 0 \;:\; s\,\mathcal{T} \subseteq \mathcal{W} \,\} = \min_k \lambda^*(v_k)$$

where $v_k$ are the vertices of $\mathcal{T}$ and $\lambda^*(v_k)$ is the directional scale from the LP above. Because $\mathcal{W}$ is convex, it suffices to test vertices. A value $s^* \ge 1$ means the grasp can resist the full task wrench set within the force budget.

**Minimum grip force.** For a specific known load $w_{ext}$ (for example, weight plus acceleration), solve

$$\min_{f}\; \sum_i f_{n,i} \quad \text{s.t.} \quad G f = -w_{ext},\;\; f_i \in FC_i$$

which is an LP (linearized cones) or SOCP (exact cones). Lower required force indicates a more efficient grasp, and the result directly sets actuator and safety-factor requirements.

**Practical grip-force check (parallel-jaw pinch, two frictional fingers):**

$$F_n \ge SF \cdot \frac{m(g + a)}{2\mu}$$

where $m$ is the mass, $g$ gravitational acceleration, $a$ the peak acceleration along the load direction, $\mu$ the friction coefficient, and $SF$ a safety factor.

**Example:** $m = 0.5\ \text{kg}$, $a = 5\ \text{m/s}^2$, $\mu = 0.4$, $SF = 2$:

$$F_n \ge 2 \cdot \frac{0.5\,(9.81 + 5)}{2 \cdot 0.4} \approx 18.5\ \text{N per finger}$$

Real friction coefficients vary with surface, contamination, and contact pressure, so this value should be validated experimentally.

---

### Hand and Gripper-Dependent Metrics

Analytic wrench-space metrics assume contact forces can be chosen freely. Real end-effectors impose additional limits.

- **Actuation-limited GWS:** for a multi-fingered hand with Jacobian $J$, contact forces map to joint torques by $\tau = J^T f$. Bounding $\lvert \tau_j \rvert \le \tau_{j,max}$ per joint shrinks the GWS, and $\epsilon$ is computed on the reduced set. This accounts for weak distal joints and for finger configurations near singularities.
- **Underactuated and soft grippers:** because contact forces are determined by compliance and mechanical transmission rather than chosen freely, metrics often combine analytic stability with simulation (for example, enveloping contact count, contact area, and resistance to pull-out in simulation). [Inference] Wrench-space $\epsilon$ computed with free-force assumptions may overestimate capability for such grippers.
- **Suction grippers:** common metrics are seal quality (cup deformation and surface flatness at the contact patch), the vacuum holding force $F = \Delta P \cdot A_{eff}$ relative to load (with safety factors commonly in the range of 2 to 4, which should be confirmed against the gripper vendor's guidance), and the torque the cup can resist before peeling, which depends on the offset between the cup center and the center of mass.
- **Parallel-jaw grippers:** antipodal margin, pad-contact area, grip-force margin, and gripper-opening (width) margin.
- **Dexterity-related measures:** grasp manipulability and distance of joints from limits indicate whether the hand can adjust the grasp or execute in-hand motion without breaking contact.

---

### Robustness and Uncertainty Metrics

Analytic metrics are computed for one nominal set of contacts and friction. Perception noise, pose error, and friction variation make the real grasp a random variable. Robust metrics evaluate a distribution:

- **Probability of force closure:** $P_{FC} = \Pr[\epsilon(\xi) > 0]$ for random perturbations $\xi$ of object pose, contact locations, and friction coefficient.
- **Expected or percentile quality:** $\mathbb{E}[\epsilon(\xi)]$, or a low percentile (for example, the 5th) for a risk-averse score.
- **Robust epsilon:** the Dex-Net family of datasets (Mahler et al.) uses a Monte Carlo estimate of ferrari-canny-based robustness over pose and friction perturbations as the label for grasp success probability. [Unverified] The exact perturbation magnitudes and thresholds vary between dataset versions.

Monte Carlo sampling multiplies compute cost by the sample count, so robust metrics are typically computed offline or on GPUs.

---

### Learning-Based Quality Metrics

Learned predictors (for example, GQ-CNN from Dex-Net 2.0, GG-CNN, Contact-GraspNet, and similar networks) map depth images, point clouds, or grasp parameters directly to a success score.

- Training labels often come from analytic or robust metrics computed in simulation, or from real-robot trials.
- At inference they are fast (milliseconds), which allows scoring thousands of candidates.
- Scores are typically calibrated success probabilities or learned confidences rather than physical force margins, so they do not directly indicate "how many newtons of disturbance can be resisted."
- [Inference] Generalization depends on the training distribution of objects, grippers, and sensors, so a score from one gripper or camera setup may not transfer to another.

---

### Worked Example

**Example:** Compute the Ferrari-Canny $\epsilon$ for (a) a two-finger parallel-jaw grasp on a cube with point contacts with friction, and (b) a three-finger grasp on a sphere, using linearized friction cones (8 edges). Also compute grasp-matrix metrics and a Monte Carlo robustness estimate.

**Setup:**

- (a) Cube with half-width 0.02 m, contacts at $(\pm 0.02, 0, 0)$ with inward normals along $\mp x$, $\mu = 0.5$, $L = 0.02$ m.
- (b) Sphere of radius $r = 0.03$ m, three contacts spaced 120° apart on the equator, inward normals toward the center, $L = r$.

**Code:**

```python
import itertools
import numpy as np
from scipy.spatial import ConvexHull, QhullError

def cone_edges(n, mu, m=8):
    """Edges of linearized friction cone with unit normal component.
    n: inward unit normal at the contact."""
    n = n / np.linalg.norm(n)
    a = np.array([1.0, 0, 0]) if abs(n[0]) < 0.9 else np.array([0, 1.0, 0])
    t1 = np.cross(n, a); t1 /= np.linalg.norm(t1)
    t2 = np.cross(n, t1)
    return np.array([n + mu * (np.cos(2*np.pi*k/m) * t1 + np.sin(2*np.pi*k/m) * t2)
                     for k in range(m)])

def primitive_wrenches(p, n, mu, L, m=8):
    """Wrench [f; (p x f)/L] for each friction-cone edge force."""
    return np.array([np.concatenate([f, np.cross(p, f) / L])
                     for f in cone_edges(n, mu, m)])

def epsilon_from_points(W):
    """Radius of largest origin-centered ball inside hull of {0} U W."""
    W = np.vstack([np.zeros(6), W])
    if np.linalg.matrix_rank(W, tol=1e-9) < 6:   # cannot span 6D: no force closure
        return 0.0
    try:
        hull = ConvexHull(W)
    except QhullError:
        return 0.0
    # equations rows: [a, b] with a.x + b <= 0 inside, unit-norm a
    d = -hull.equations[:, -1]                    # origin-to-facet distances
    return float(d.min())                         # <= 0 means origin not interior

def eps_L1(contacts, mu, L, m=8):
    W = np.vstack([primitive_wrenches(p, n, mu, L, m) for p, n in contacts])
    return epsilon_from_points(W)

def eps_Linf(contacts, mu, L, m=8):
    sets = [np.vstack([np.zeros(6), primitive_wrenches(p, n, mu, L, m)])
            for p, n in contacts]
    pts = np.array([sum(c) for c in itertools.product(*sets)])  # Minkowski sum
    return epsilon_from_points(pts)

# (a) parallel-jaw grasp on a cube
jaw = [(np.array([ 0.02, 0, 0]), np.array([-1.0, 0, 0])),
       (np.array([-0.02, 0, 0]), np.array([ 1.0, 0, 0]))]
print("jaw L1  :", eps_L1(jaw, 0.5, 0.02))
print("jaw Linf:", eps_Linf(jaw, 0.5, 0.02))

# (b) three-contact grasp on a sphere
r = 0.03
tri = []
for k in range(3):
    th = 2 * np.pi * k / 3
    p = r * np.array([np.cos(th), np.sin(th), 0])
    tri.append((p, -p / r))
for mu in [0.1, 0.2, 0.3, 0.5, 0.8, 1.0]:
    print(f"mu={mu}: L1={eps_L1(tri, mu, r):.4f}  Linf={eps_Linf(tri, mu, r):.4f}")
```

**Grasp-matrix and robustness code:**

```python
def skew(p):
    return np.array([[0, -p[2], p[1]], [p[2], 0, -p[0]], [-p[1], p[0], 0]])

def grasp_matrix(contacts, L):
    return np.hstack([np.vstack([np.eye(3), skew(p) / L]) for p, _ in contacts])

G = grasp_matrix(tri, r)                      # 6 x 9 for three PCWF contacts
s = np.linalg.svd(G, compute_uv=False)
print("singular values:", np.round(s, 4))
print("sigma_min:", s.min(), " cond:", s.max() / s.min(),
      " sqrt(det(GG^T)):", np.sqrt(np.linalg.det(G @ G.T)))

# Monte Carlo robustness: perturb contact angles and friction
rng = np.random.default_rng(0)
eps_samples = []
for _ in range(300):
    contacts = []
    for k in range(3):
        th = 2 * np.pi * k / 3 + rng.normal(0, 0.15)   # azimuth noise (rad)
        ph = rng.normal(0, 0.15)                       # elevation noise (rad)
        p = r * np.array([np.cos(ph)*np.cos(th), np.cos(ph)*np.sin(th), np.sin(ph)])
        contacts.append((p, -p / r))
    mu = max(0.05, rng.normal(0.3, 0.05))
    eps_samples.append(eps_L1(contacts, mu, r))
eps_samples = np.array(eps_samples)
print("P(eps>0):", (eps_samples > 1e-9).mean(),
      " mean:", eps_samples.mean(),
      " 5th pct:", np.percentile(eps_samples, 5))
```

**Output:**

```text
jaw L1  : 0.0
jaw Linf: 0.0
mu=0.1: L1=0.0488  Linf=0.1342
mu=0.2: L1=0.1037  Linf=0.2683
mu=0.3: L1=0.1622  Linf=0.4025
mu=0.5: L1=0.2759  Linf=0.6708
mu=0.8: L1=0.4355  Linf=1.0733
mu=1.0: L1=0.5547  Linf=1.3416
singular values: [1.7321 1.7321 1.7321 1.7321 1.2247 1.2247]
sigma_min: 1.2247  cond: 1.4142  sqrt(det(GG^T)): 13.5
P(eps>0): 0.9967  mean: 0.1072  5th pct: 0.0447
```

The jaw grasp's grasp-matrix rank is 5, with $\sigma_{min} = 0$. These values come from one run with an 8-edge cone approximation and a fixed random seed. Exact numbers may vary with the number of cone edges, library versions, and the random seed.

**Interpretation:**

1. **Two frictional point contacts give $\epsilon = 0$.** The wrench set has rank 5 because no combination of contact forces can produce torque about the line joining the contacts, so the hull is degenerate. Real parallel-jaw grippers resist this torque through finger-pad contact area (soft-finger contact model). The code's rank check handles the degenerate hull explicitly, because convex hull routines fail on flat (lower-dimensional) point sets.
2. **The three-contact sphere grasp has force closure for every tested $\mu$** and $\epsilon$ increases monotonically with friction. At $\mu = 0.5$ under $L_1$, $\epsilon \approx 0.276$. With a total normal force budget of 30 N this corresponds to resisting normalized disturbances of about $0.276 \times 30 \approx 8.3$ N, or a pure torque of about $8.3 \times 0.03 \approx 0.25$ N·m, within the linearized model.
3. **$L_\infty$ values exceed $L_1$ values** because the budgets differ (each contact may carry up to 1 versus a shared total of 1). The two scales must not be compared directly.
4. **Grasp-matrix metrics** show a well-conditioned configuration (isotropy $\approx 0.71$, condition number $\sqrt{2}$) but say nothing about friction, which is why $\epsilon$ is also needed.
5. **Monte Carlo robustness:** under the stated perturbations, 299 of 300 samples retained force closure, with a mean $\epsilon$ near 0.107 and a 5th-percentile value near 0.045. A nominal-only $\epsilon$ of 0.162 (at $\mu = 0.3$) overstates the typical value under uncertainty.

---

### Implementation Guidance

**Computation pipeline:**

1. Generate candidate contacts (positions, normals) from the object model or point cloud.
2. Choose the contact model (PCWF or soft-finger) and the friction coefficient range.
3. Choose the reference point (usually the center of mass) and the characteristic length $L$.
4. Build primitive wrenches and compute the hull (or solve the LPs).
5. Optionally add actuation limits, a task wrench space, and uncertainty sampling.
6. Rank candidates, and validate the top ones in physics simulation or on hardware.

**Numerical considerations:**

- **Cone edges:** 8 edges is a common choice for speed, and more edges (for example, 16 to 32) improve accuracy at higher cost. The approximation error shrinks as the number of edges grows.
- **Degenerate hulls:** check the wrench rank before calling a convex hull routine, and treat failures as $\epsilon = 0$.
- **$L_\infty$ cost:** naive Minkowski sums grow as $(m+1)^n$. Reduce this by using the LP formulation for individual directions, a hull-reduction step after each partial sum, or $L_1$ when it matches the hardware.
- **Tolerances:** use a small positive tolerance when testing $\epsilon > 0$, because values near zero are numerically unstable.

**Common tooling:** GraspIt! computes Ferrari-Canny $\epsilon$ and volume measures; Dex-Net provides Python implementations and datasets of robust metrics; physics engines (for example, PyBullet, MuJoCo, Isaac Sim) are used to validate scored grasps in simulation. Features and APIs vary by version.

---

### Choosing a Metric by End-Effector

| End-effector | Recommended primary metric | Supporting metrics |
| --- | --- | --- |
| Parallel-jaw gripper | Antipodal margin, minimum grip force | Pad contact area, probability of force closure |
| Multi-fingered hand | $L_\infty$ or actuation-limited $\epsilon$ | Task-oriented scale, manipulability, joint-limit margin |
| Vacuum / suction gripper | Seal quality, holding force margin | Peeling torque limit, surface flatness |
| Underactuated / soft gripper | Simulation-based success and enveloping contact | Learned success score |
| Bin-picking with noisy perception | Robust (probabilistic) quality or learned score | Analytic $\epsilon$ for sanity filtering |

---

### Limitations and Pitfalls

- **Weak correlation with real success.** Analytic metrics assume rigid bodies, accurate contact locations, a known friction coefficient, and ideal force control. Empirical studies on large grasp datasets (for example, Kappler et al., 2015) report that quality metrics predict real-world success only imperfectly. [Inference] Combining analytic metrics with robustness sampling and learned models generally improves prediction, though results depend on gripper and object set.
- **Frame and scale dependence.** Wrench-space and algebraic metrics change with the reference point and $L$.
- **Friction uncertainty.** Metrics are sensitive to $\mu$, which is rarely known precisely. Prefer ranges over a single value.
- **Normalization mismatch.** Values from $L_1$ and $L_\infty$, or from different cone discretizations, are not comparable.
- **Static assumption.** Standard metrics describe quasi-static equilibrium and do not capture dynamic loads, slip transients, or fingertip compliance unless modeled explicitly.
- **Binary versus continuous.** A large $\epsilon$ for the nominal grasp does not guarantee robustness, since small pose errors may eliminate force closure.

---

**Key Points**

- Force closure is binary, and quality metrics grade how strongly a grasp holds.
- The Ferrari-Canny metric $\epsilon$ is the radius of the largest origin-centered ball inside the grasp wrench space, so it measures worst-case disturbance resistance per unit force budget.
- The $L_1$ normalization bounds the total normal force, and $L_\infty$ bounds each contact's normal force. Choose according to actuation hardware, and do not compare values across the two.
- Grasp-matrix measures ($\sigma_{min}$, isotropy, volume) are fast but ignore friction and force limits.
- Two frictional point contacts cannot achieve 3D force closure because no torque about the contact line can be resisted. Soft-finger contact or a third contact is required.
- Task-oriented metrics and minimum grip force align the score with the actual load, and robustness metrics account for perception and friction uncertainty.
- Learned scores are fast but are generally success probabilities rather than physical margins.
- Always validate top-ranked grasps in simulation or on hardware, and keep the reference point and $L$ consistent when comparing grasps.

**Related Topics**

- Friction cone modeling and soft-finger contact models
- Force closure and form closure conditions
- Grasp synthesis and grasp planning algorithms
- Task wrench space construction
- Actuation-limited wrench space for tendon-driven and underactuated hands
- Robust grasping under pose and friction uncertainty
- Simulation-based grasp evaluation and sim-to-real transfer
- Learning-based grasp detection (GQ-CNN, GG-CNN, Contact-GraspNet)
- Suction cup sizing and vacuum gripper force calculation
- In-hand manipulation and grasp stability control