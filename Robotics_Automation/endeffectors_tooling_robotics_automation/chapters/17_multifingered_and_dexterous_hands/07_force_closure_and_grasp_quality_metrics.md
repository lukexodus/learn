## Force Closure and Grasp Quality Metrics


### Overview and Definitions

**Force closure** is a property of a grasp: the contacts can resist any external wrench (force plus torque) applied to the object, provided the contact forces can be made large enough while staying inside their friction cones. **Grasp quality metrics** are scalar measures that rank grasps, answering "how good is this force-closure grasp?" rather than only "is it force closure?".

Terms used throughout:

- **Wrench**: a 6-vector $w = (f, \tau) \in \mathbb{R}^6$ combining force and torque on the object (in the plane, a 3-vector).
- **Contact model**: a rule for which forces a contact can transmit. Point contact without friction transmits a normal force only. Point contact with friction (PCWF) adds tangential forces bounded by the Coulomb friction cone. Soft-finger contact also transmits a bounded torsional moment about the contact normal.
- **Grasp map** $G$: the linear map from stacked contact forces to the net wrench on the object, $w = G f_c$.
- **Form closure**: the object is immobilized by contact geometry alone, with frictionless contacts. It is the stronger, friction-independent condition.
- **Grasp wrench space (GWS)**: the set of all object wrenches the contacts can generate under a bound on contact forces.

Force closure and quality metrics matter for end-effectors and tooling for these reasons:

- They give a computable, model-based criterion for filtering grasp candidates before execution.
- They allow comparison of finger placements, hand configurations, and fingertip designs.
- They support in-hand planning, since a finger can be lifted only if the remaining contacts stay force-closed.
- They provide reward and cost terms for learning-based and optimization-based grasp synthesis.

**Key Points**

- Force closure is a binary property. Quality metrics are continuous and depend on modelling choices (friction, force bounds, wrench scaling).
- Metrics are computed under a quasi-static, rigid-body, Coulomb-friction model. Real grasp success also depends on pose error, compliance, and control, so a high metric value does not guarantee success.

### Contact Models and Friction Cones

For contact $i$ with inward unit normal $n_i$ and tangent vectors $t_{1,i}, t_{2,i}$, the force in the contact frame is $f_i = (f_{t1}, f_{t2}, f_n)^\top$.

| Contact Model | Transmitted Components | Constraint |
| --- | --- | --- |
| Frictionless point | $f_n$ | $f_n \ge 0$ |
| Point with friction (PCWF) | $f_n, f_{t1}, f_{t2}$ | $\sqrt{f_{t1}^2 + f_{t2}^2} \le \mu f_n$ |
| Soft finger | PCWF plus torsional moment $\tau_n$ | Friction cone plus $\lvert \tau_n \rvert \le \gamma f_n$ (linear approx.) or an ellipsoidal limit surface |

Here $\mu$ is the Coulomb coefficient and $\gamma$ is a torsional friction coefficient with units of length.

The friction cone half-angle is $\alpha = \arctan \mu$. For LP-based methods the cone is approximated by an $m$-sided pyramid whose edge directions are

$$d_{ij} = n_i + \mu\left(\cos\theta_j\, t_{1,i} + \sin\theta_j\, t_{2,i}\right), \qquad \theta_j = \frac{2\pi j}{m}$$

With this normalization each edge has unit normal component, so a nonnegative combination $f_i = \sum_j \lambda_{ij} d_{ij}$ has normal force $\sum_j \lambda_{ij}$. Larger $m$ gives a more accurate cone and a larger wrench set. A pyramid inscribed in the cone (as above) is conservative.

### Mathematical Foundations

#### Grasp Map and Primitive Wrenches

For a PCWF contact at position $p_i$ (in the object frame), a contact force $f_i$ produces the wrench

$$w_i = \begin{bmatrix} f_i \\ p_i \times f_i \end{bmatrix}$$

Stacking $k$ contacts gives

$$w = G f_c, \qquad G = \begin{bmatrix} G_1 & \cdots & G_k \end{bmatrix}$$

Each pyramid edge $d_{ij}$ generates a **primitive wrench**

$$w_{ij} = \begin{bmatrix} d_{ij} \\ p_i \times d_{ij} \end{bmatrix}$$

Every wrench the grasp can produce is a nonnegative combination $\sum_{ij} \lambda_{ij} w_{ij}$, $\lambda_{ij} \ge 0$.

#### Force Closure Condition

A grasp is force closure if its primitive wrenches positively span $\mathbb{R}^6$ (or $\mathbb{R}^3$ in the plane). Equivalently (Murray, Li, and Sastry):

1. $\mathrm{rank}(G) = 6$ (the wrenches span the space), and
2. there exists an internal contact force $f_{int} \in \mathrm{null}(G)$ with strictly positive normal components inside every friction cone.

The second condition says the fingers can squeeze without moving the object, so the contacts can be pressed hard enough to dominate any disturbance.

**Computational test.** Let $W = \{w_{ij}\}$. The grasp is force closure if and only if the origin lies strictly in the interior of $\mathrm{ConvexHull}(W)$. A practical test:

- Check that the rank of the stacked wrench matrix is 6.
- Solve an LP for strictly positive combination weights that sum to zero wrench:

$$\text{find } \lambda \ge \epsilon_0 \mathbf{1} \quad \text{s.t.} \quad \sum_{ij} \lambda_{ij}\, w_{ij} = 0$$

where $\epsilon_0 > 0$ is a small numeric margin. Feasibility together with full rank confirms force closure under the pyramid approximation.

#### Contact Count Requirements

Known results for force closure (Mishra, Schwartz, and Sharir 1987; Markenscov 1990s; Nguyen 1988 for planar form closure):

| Setting | Frictionless (form closure) | With friction |
| --- | --- | --- |
| Planar | 4 contacts (3 suffice only in special geometries with friction) | 2 contacts can suffice |
| Spatial (3D) | 7 contacts | 3 contacts can suffice; 2 for some objects with soft-finger contacts |

The friction figures depend on geometry and friction magnitude, so treat them as lower bounds, not guarantees.

#### Planar Two-Finger Antipodal Condition

For two point contacts with friction in the plane, force closure holds when the line connecting the contacts lies inside both friction cones (an **antipodal grasp**). With contact normals $n_1, n_2$ and connecting vector $c = p_2 - p_1$:

$$\angle(n_1, c) \le \arctan \mu \quad \text{and} \quad \angle(n_2, -c) \le \arctan \mu$$

Antipodal grasps are the basis of many parallel-jaw grasp planners.

#### Necessary Consequences

- If the grasp is force closure, the internal-force subspace is nontrivial ($\dim \mathrm{null}(G) \ge 1$ with positive normals).
- If friction is $\mu = 0$, only form closure remains, requiring more contacts.
- Increasing $\mu$ enlarges every cone and can only grow the wrench set.

### Grasp Wrench Space and Force Bounds

To turn force closure into a scalar quality, contact forces must be bounded. Otherwise the wrench space is unbounded and any force-closure grasp could resist any wrench with enough squeeze. Two standard normalizations exist:

| Normalization | Constraint on Contact Forces | Resulting GWS |
| --- | --- | --- |
| $L_\infty$ (per-contact) | $f_{n,i} \le 1$ for each contact | Minkowski sum of the per-contact wrench sets |
| $L_1$ (total) | $\sum_i f_{n,i} \le 1$ | Convex hull of the union of the per-contact wrench sets |

**$L_1$ GWS** (total normal force budget, reflects a limited-actuator-power view):

$$\mathcal{W}_{L_1} = \mathrm{ConvexHull}\left(\bigcup_{i=1}^{k} \{w_{ij}\}_{j=1}^{m}\right)$$

This is exact when the primitive wrenches have unit normal components (as constructed above).

**$L_\infty$ GWS** (each finger limited independently, reflects per-finger actuator limits):

$$\mathcal{W}_{L_\infty} = \mathrm{ConvexHull}(\mathcal{W}_1) \oplus \cdots \oplus \mathrm{ConvexHull}(\mathcal{W}_k)$$

where $\oplus$ is the Minkowski sum. It is a larger set and more expensive to compute.

#### Torque Scaling

Forces (N) and torques (N·m) have different units, so distances in wrench space are not meaningful without a **characteristic length** $L$ (often the object radius or the radius of gyration). Scale the torque part:

$$\tilde{w} = \begin{bmatrix} f \\ \tau / L \end{bmatrix}$$

The metric value depends on $L$, and different choices can reorder grasps. State the choice when reporting results.

### Grasp Quality Metrics

Metrics fall into groups by what they measure. Cited formulations follow the survey by Roa and Suárez (2015) and the original papers.

#### Wrench-Space Metrics

**Ferrari–Canny $\epsilon$ (largest-ball metric).** The radius of the largest origin-centered ball contained in the GWS:

$$\epsilon = \min_{\lVert u \rVert = 1} \; \max_{w \in \mathcal{W}} \; u^\top w = \min_{\text{facets } F} \; \mathrm{dist}(0, F)$$

- $\epsilon > 0$ if and only if the grasp is force closure (under the chosen force bounds and cone approximation).
- It is the magnitude of the worst-case disturbance wrench that the grasp can resist, in units of the force budget.
- It is computed from the convex hull facets: for each facet with outward normal $\hat{n}_F$ and offset $b_F$ (so that $\hat{n}_F^\top w \le b_F$ on the hull), the origin-to-facet distance is $b_F$, and $\epsilon = \min_F b_F$.

**$v$ (volume of the GWS).** The volume of the convex hull, used as an average-case measure of the wrenches the grasp can resist. It is sensitive to scaling and less tied to worst-case robustness.

**Task-specific wrench space (TWS).** Instead of the isotropic ball, require the GWS to contain a **task wrench set** $\mathcal{T}$ (for example gravity plus expected process forces):

$$Q_{task} = \max\{ s > 0 \;:\; s\,\mathcal{T} \subseteq \mathcal{W} \}$$

$Q_{task} \ge 1$ means the task wrenches are resisted with margin. This is often the most meaningful metric for tooling, since a screwdriver grasp, for instance, needs high torque capacity about one axis rather than isotropic strength (Li and Sastry 1988).

**Minimum required grasp force.** For a given external wrench $w_{ext}$ (for example gravity), solve

$$\min_{\lambda \ge 0} \sum_{ij} \lambda_{ij} \quad \text{s.t.} \quad \sum_{ij} \lambda_{ij}\, w_{ij} = -w_{ext}$$

The optimal value is the smallest total normal force needed to hold the object. It maps directly onto actuator limits and pad-pressure limits.

#### Geometric and Kinematic Metrics

| Metric | Definition | Interpretation |
| --- | --- | --- |
| Grasp matrix condition number | $\kappa(G) = \sigma_{max}(G)/\sigma_{min}(G)$ | Near 1 is isotropic; large values mean some wrench direction is weakly supported |
| Minimum singular value | $\sigma_{min}(G)$ | Small values signal proximity to a degenerate (non-force-closure) grasp |
| Volume of the ellipsoid | $\sqrt{\det(G G^\top)}$ | Overall force transmission capability |
| Distance between the centroid of contact polygon and the object's center of mass | $\lVert c_{poly} - x_{com} \rVert$ | Smaller values reduce gravitational torques |
| Contact-point spread | Area of the polygon or polyhedron formed by contacts | Larger spread generally improves moment resistance |
| Distance to friction-cone boundary | $\min_i (\mu f_{n,i} - \lVert f_{t,i} \rVert)$ | Margin against slip for a given force distribution |
| Distance to joint limits | $\min_j \min(q_j - q_j^{min},\, q_j^{max} - q_j)$ | Keeps the hand away from kinematic limits |

The Jacobian-based hand metrics (manipulability $\sqrt{\det(J J^\top)}$, hand-Jacobian condition number) capture how well the hand can transmit force or motion. They are properties of the hand configuration as well as the grasp.

#### Robustness and Uncertainty Metrics

- **Probability of force closure**: perturb contact positions and normals, friction, and object pose according to assumed noise distributions, and report the fraction of samples that remain force closure (Weisz and Allen 2012 use a pose-error-aware probabilistic formulation). The Dex-Net line of work uses robust variants of this idea for parallel-jaw grasps (Mahler et al. 2016, 2017).
- **Expected $\epsilon$ under perturbation**: the mean or a low percentile (for example 5th percentile) of $\epsilon$ over samples. A low percentile better reflects failure risk.
- **Sensitivity to friction**: $\epsilon(\mu)$ over a range of $\mu$. A grasp that only closes for high friction is fragile.
- **Positional slack**: the maximum finger displacement (or object-pose error) that preserves force closure.

#### Comparison of Common Metrics

| Metric | Type | Captures | Weakness |
| --- | --- | --- | --- |
| Force closure (binary) | Wrench space | Existence of closure | No ranking among valid grasps |
| Ferrari–Canny $\epsilon$ | Wrench space | Worst-case disturbance resistance | Depends on force normalization and torque scaling; computationally heavier |
| GWS volume | Wrench space | Average capability | Not tied to failure; scale sensitive |
| Task-specific $Q_{task}$ | Wrench space | Fit to actual task | Requires a task model |
| Min grasp force | Wrench space | Actuation demand | Requires a specified $w_{ext}$ |
| $\sigma_{min}(G)$, $\kappa(G)$ | Kinematic | Degeneracy proximity | No direct force-margin meaning |
| Probabilistic closure | Robustness | Sensitivity to uncertainty | Sampling cost; needs noise model |

### Computation Workflow

```mermaid
flowchart TD
    A["Object mesh, contact points, normals"] --> B["Choose contact model and friction coefficient"]
    B --> C["Build primitive wrenches from friction pyramids"]
    C --> D{"rank of wrench set equals 6?"}
    D -->|no| X["Not force closure"]
    D -->|yes| E["Scale torque by characteristic length"]
    E --> F["Build GWS convex hull (L1 or L-infinity)"]
    F --> G{"origin strictly inside hull?"}
    G -->|no| X
    G -->|yes| H["Compute epsilon, volume, or task-specific metric"]
    H --> I["Optional: perturb pose, friction, contacts; recompute"]
    I --> J["Rank grasps and select best"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" role="img" aria-label="Planar antipodal force closure (svg_diagram)">
<title>Planar Antipodal Force Closure (svg_diagram)</title>
<rect x="0" y="0" width="700" height="360" fill="#ffffff" />
<text x="350" y="28" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Planar Antipodal Force Closure (svg_diagram)</text>
<rect x="240" y="100" width="220" height="180" rx="14" fill="#e8f0fe" stroke="#1a4b8c" stroke-width="2" />
<text x="350" y="196" font-family="sans-serif" font-size="14" text-anchor="middle" fill="#1a4b8c">Object</text>
<line x1="240" y1="190" x2="460" y2="190" stroke="#555" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="350" y="212" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#444">line connecting contacts</text>
<polygon points="240,190 150,140 150,240" fill="#fdecea" stroke="#c0392b" stroke-width="1.5" />
<polygon points="460,190 550,140 550,240" fill="#fdecea" stroke="#c0392b" stroke-width="1.5" />
<line x1="240" y1="190" x2="140" y2="190" stroke="#c0392b" stroke-width="2" marker-end="url(#ar)" transform="translate(0,0) rotate(180 240 190)" />
<circle cx="240" cy="190" r="6" fill="#c0392b" />
<circle cx="460" cy="190" r="6" fill="#c0392b" />
<text x="118" y="132" font-family="sans-serif" font-size="12" fill="#111">friction cone 1</text>
<text x="482" y="132" font-family="sans-serif" font-size="12" fill="#111">friction cone 2</text>
<text x="240" y="176" font-family="sans-serif" font-size="12" text-anchor="end" fill="#111">p1</text>
<text x="460" y="176" font-family="sans-serif" font-size="12" text-anchor="start" fill="#111">p2</text>
<text x="350" y="330" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111">Line p1-p2 lies inside both cones, so the two-contact grasp is force closure</text>
<text x="350" y="348" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#444">Cone half-angle = arctan(mu). Cones open away from the object interior into the fingers.</text>
</svg>

### Practical Example: Force Closure and Ferrari–Canny Metric

This script builds friction-pyramid wrenches, tests force closure with a rank check plus an LP for a strictly positive zero-wrench combination, computes the Ferrari–Canny $L_1$ metric, sweeps friction to show sensitivity, and estimates a probability of force closure under contact-position noise.

```python
import numpy as np
from scipy.optimize import linprog
from scipy.spatial import ConvexHull


def contact_frame(n):
    """Rotation with columns [t1, t2, n]; n is the inward unit normal."""
    n = n / np.linalg.norm(n)
    a = np.array([1.0, 0.0, 0.0]) if abs(n[0]) < 0.9 else np.array([0.0, 1.0, 0.0])
    t1 = np.cross(n, a)
    t1 /= np.linalg.norm(t1)
    t2 = np.cross(n, t1)
    return np.column_stack([t1, t2, n])


def primitive_wrenches(p, n, mu, m=8):
    """Unit-normal friction-pyramid edge wrenches for one contact -> (m, 6)."""
    R = contact_frame(n)
    t1, t2, nn = R[:, 0], R[:, 1], R[:, 2]
    rows = []
    for th in np.linspace(0.0, 2.0 * np.pi, m, endpoint=False):
        d = nn + mu * (np.cos(th) * t1 + np.sin(th) * t2)
        rows.append(np.hstack([d, np.cross(p, d)]))
    return np.array(rows)


def wrench_set(contacts, mu, m=8, L=1.0):
    W = np.vstack([primitive_wrenches(p, n, mu, m) for p, n in contacts])
    W[:, 3:] /= L  # torque scaling by characteristic length
    return W


def is_force_closure(W, margin=1e-6):
    """Rank test + LP: exists lambda >= margin with W^T lambda = 0."""
    if np.linalg.matrix_rank(W, tol=1e-9) < 6:
        return False
    n = W.shape[0]
    res = linprog(c=np.zeros(n), A_eq=W.T, b_eq=np.zeros(6),
                  bounds=[(margin, None)] * n, method="highs")
    return bool(res.success)


def ferrari_canny(W):
    """L1 Ferrari-Canny epsilon: origin-to-nearest-facet distance of the hull.
    Returns 0.0 if the hull is degenerate or the origin is not strictly inside."""
    try:
        hull = ConvexHull(W)
    except Exception:
        return 0.0
    # facet equations: n . x + b <= 0 inside, unit normals -> distance = -b
    return max(0.0, float(-hull.equations[:, -1].max()))


def sphere_contacts(r, dirs):
    """Contacts on a sphere of radius r at given outward directions; inward normals."""
    dirs = np.asarray(dirs, float)
    dirs = dirs / np.linalg.norm(dirs, axis=1, keepdims=True)
    return [(r * d, -d) for d in dirs]


def probability_of_closure(contacts, mu, L, sigma, trials=200, seed=0):
    """Fraction of noisy trials (Gaussian contact-position noise) that stay force closure.
    Normals are kept fixed for simplicity; extend to perturb them if needed."""
    rng = np.random.default_rng(seed)
    ok = 0
    for _ in range(trials):
        noisy = [(p + rng.normal(0.0, sigma, 3), n) for p, n in contacts]
        ok += is_force_closure(wrench_set(noisy, mu, L=L))
    return ok / trials


if __name__ == "__main__":
    r = 0.03  # sphere radius [m]; also used as characteristic length
    tetra = [[1, 1, 1], [1, -1, -1], [-1, 1, -1], [-1, -1, 1]]

    contacts = sphere_contacts(r, tetra)
    W = wrench_set(contacts, mu=0.5, L=r)
    print("4-contact tetrahedral grasp, mu=0.5:")
    print("  force closure:", is_force_closure(W))
    print("  epsilon (L1):", round(ferrari_canny(W), 4))

    # Three contacts on one great circle: cannot resist torque about in-plane axes
    # when frictionless-like, but may be closed with enough friction; test explicitly
    three = sphere_contacts(r, [[1, 0, 0], [-0.5, 0.866, 0], [-0.5, -0.866, 0]])
    W3 = wrench_set(three, mu=0.5, L=r)
    print("3 coplanar contacts on a sphere, mu=0.5:")
    print("  force closure:", is_force_closure(W3))
    print("  epsilon (L1):", round(ferrari_canny(W3), 4))

    print("Friction sweep, tetrahedral grasp:")
    for mu in [0.1, 0.3, 0.5, 0.8]:
        Wm = wrench_set(contacts, mu=mu, L=r)
        print(f"  mu={mu}: closure={is_force_closure(Wm)}, eps={ferrari_canny(Wm):.4f}")

    print("Probability of closure with 2 mm position noise:",
          probability_of_closure(contacts, mu=0.5, L=r, sigma=0.002))
```

**Output**

The script prints:

- Force-closure booleans and $\epsilon$ for the tetrahedral grasp and for the three-coplanar-contact grasp. The coplanar case has a rank-deficient wrench set because all contact points and normals lie in one plane through the sphere center, so its $\epsilon$ is 0 and closure is reported false.
- A friction sweep showing $\epsilon$ generally increasing with $\mu$, because larger cones enlarge the wrench set.
- A probability of force closure under position noise.

Exact numbers depend on $m$, $L$, SciPy and Qhull versions, and the random seed. The tetrahedral case is symmetric and the inward normals pass through the sphere center, which keeps its wrench set well conditioned, but verify the printed result on your installation rather than assuming it.

### Practical Example: Task-Specific Metric and Minimum Grasp Force

```python
def min_grasp_force(W, w_ext):
    """Smallest total normal force resisting w_ext (unit-normal generators)."""
    res = linprog(c=np.ones(W.shape[0]), A_eq=W.T, b_eq=-w_ext,
                  bounds=(0, None), method="highs")
    return float(res.fun) if res.success else None


def task_quality(W, task_wrenches, s_max=1e3):
    """Largest s such that s * t lies in hull(W) for every task wrench t,
    found per task wrench by LP: maximize s s.t. sum(lam) <= 1, W^T lam = s t."""
    n = W.shape[0]
    worst = np.inf
    for t in task_wrenches:
        # variables: [lam (n), s]
        c = np.zeros(n + 1)
        c[-1] = -1.0
        A_eq = np.hstack([W.T, -t.reshape(-1, 1)])
        A_ub = np.hstack([np.ones((1, n)), np.zeros((1, 1))])
        res = linprog(c, A_ub=A_ub, b_ub=[1.0], A_eq=A_eq, b_eq=np.zeros(6),
                      bounds=[(0, None)] * n + [(0, s_max)], method="highs")
        worst = min(worst, res.x[-1] if res.success else 0.0)
    return worst


# Usage with the tetrahedral grasp from above (torque already scaled by L=r):
# g = 0.1 * 9.81                         # 0.1 kg object [N]
# w_gravity = np.array([0, 0, -g, 0, 0, 0])
# print("min normal force [N]:", min_grasp_force(W, w_gravity))
# tasks = [np.array([0, 0, -g, 0, 0, 0]),
#          np.array([0, 0, 0, 0, 0, 0.5 / r])]   # 0.5 N*m about z, scaled by L
# print("task quality:", task_quality(W, tasks))
```

Notes on the task metric:

- Checking each task wrench separately gives the worst-case scale along those specific directions. For a task set with a continuous range of directions (a polytope), test its vertices.
- Task wrenches must use the same torque scaling $L$ as the GWS.
- $Q_{task} \ge 1$ means every listed task wrench is resisted with margin under the unit force budget.

### Force-Closure Grasp Optimization

Grasp synthesis is often posed as optimization over contact locations $x_{1:k}$ on the object surface:

$$\max_{x_{1:k}} \; Q(x_{1:k}) \quad \text{s.t.} \quad x_i \in \partial\mathcal{O},\; \text{reachability},\; \text{no collisions},\; \text{joint limits}$$

Common approaches:

- **Sampling and ranking**: sample antipodal or multi-contact candidates, compute $Q$, keep the best. Used by GraspIt!-style simulators (Miller and Allen 2004) and by learned grasp scoring pipelines.
- **Gradient-based optimization**: differentiable formulations of force closure. Dai et al. and Liu et al. (2020, "Deep Differentiable Grasp Planner") propose a differentiable force-closure estimator on the hand surface. The energy $E_{fc} = \lVert G c \rVert$, with a small coefficient vector $c$ over contact normals, has been used as a relaxed force-closure proxy (Liu et al. 2020) [Inference: sampled hand-surface variants typically produce a diverse set of candidates but need a subsequent refinement step; behavior varies by implementation].
- **Learning**: neural networks predict quality directly from depth images or point clouds (Dex-Net, GG-CNN, and successors). They are trained on labels that often derive from the metrics above, and they trade accuracy for speed.

#### Coupling With Hand Constraints

Multi-fingered hands add constraints that pure object-centric metrics ignore:

- **Reachability and inverse kinematics** for each finger at its contact.
- **Joint torque limits**: $\tau = J_h^\top f_c$ must satisfy $\lvert \tau_j \rvert \le \tau_j^{max}$. The hand's force-generating ability is not isotropic, so the feasible internal forces may be smaller than the object-centric GWS assumes.
- **Underactuation and synergies**: coupled joints restrict which contact-force distributions are achievable. Metrics for underactuated hands account for the reduced force subspace (Prattichizzo et al. 2012, 2013).
- **Compliance**: soft contacts and elastic joints change the effective contact stiffness and can enable stable grasps beyond rigid-body predictions (Bicchi and Kumar 2000).

A hand-aware version of the largest-ball metric restricts contact forces to those realizable by feasible joint torques:

$$\mathcal{W}_{hand} = \{ G f_c \;:\; f_c \in \mathcal{FC},\; \lvert J_h^\top f_c + \tau_{g} \rvert \le \tau^{max} \}$$

### Grasp Force Optimization

Given a force-closure grasp and a desired wrench, choose contact forces that resist it with minimal squeeze:

$$\min_{f_c} \; \lVert f_c \rVert_2^2 \quad \text{s.t.} \quad G f_c = -w_{ext}, \quad f_{n,i} \ge f_{min}, \quad \lVert f_{t,i} \rVert \le \mu_i f_{n,i}$$

This is a second-order cone program (a QP if the pyramid approximation is used). Practical extensions:

- Add joint torque limits $\lvert J_h^\top f_c \rvert \le \tau^{max}$.
- Add a safety factor $\eta > 1$ by replacing $\mu_i$ with $\mu_i/\eta$.
- Solve at each control step for time-varying $w_{ext}$ (for example during acceleration of the object).

**Key Points**

- Metrics guide selection, but grasp force optimization determines the actual commanded forces.
- Always leave a margin: friction is uncertain, and $\mu$ varies with contact pressure, humidity, contamination, and wear.

### Metric Selection Guidance

| Situation | Recommended Metric | Reason |
| --- | --- | --- |
| General pick with unknown loads | Ferrari–Canny $\epsilon$ | Worst-case resistance to arbitrary disturbances |
| Held tool with known process wrench | Task-specific $Q_{task}$ | Emphasizes the directions that actually load the grasp |
| Actuator-limited hand | Min required grasp force and hand-aware GWS | Accounts for torque limits |
| Noisy perception | Probability of closure or low-percentile $\epsilon$ | Reflects pose uncertainty |
| Fast screening of many candidates | Force-closure test plus $\sigma_{min}(G)$ | Cheap to compute |
| In-hand gaiting | $\epsilon$ of the remaining stance before unloading a finger | Ensures stability during finger relocation |
| Fragile objects | Min force plus friction-cone margin | Limits squeeze while retaining slip margin |

### Limitations and Failure Modes

| Issue | Description | Mitigation |
| --- | --- | --- |
| Rigid-body, Coulomb assumptions | Real contacts deform, and friction is not perfectly Coulomb | Use soft-finger models, measure $\mu$, apply a safety factor |
| Scaling dependence | $\epsilon$ depends on force normalization and torque scale $L$ | Fix and report $L$ and the norm ($L_1$ or $L_\infty$) |
| Pyramid approximation error | Coarse $m$ underestimates or misrepresents the cone | Use $m \ge 8$ for screening and larger $m$ for final evaluation |
| Static analysis only | Ignores dynamics, inertia, and impact | Include inertial wrenches in the task set for fast motions |
| Object model error | Mesh, center of mass, and pose errors shift wrenches | Use robustness metrics and perturbation analysis |
| Metric-success mismatch | Correlation between metric value and real success is imperfect and varies with object class and hand | Validate metrics against physical trials on the target hand |
| Degenerate geometry | Nearly parallel or coplanar contacts give rank-deficient $G$ | Check rank and $\sigma_{min}(G)$ before hull computation |
| Convex hull numerical issues | Qhull fails for degenerate or flat sets | Detect rank deficiency first and return 0 |
| Computational cost | Hulls in 6D grow quickly with the number of primitive wrenches ($k \times m$ points) | Reduce $m$, prune contacts, or use LP-based support queries |

**Design Rules of Thumb**

- Screen with the binary test and $\sigma_{min}(G)$, then rank survivors with $\epsilon$ or a task-specific metric.
- Spread contacts around the object and keep normals well distributed, so the wrench set is not dominated by one direction.
- Prefer contacts near the center of mass for load-bearing tasks to reduce gravitational torque.
- Increase fingertip friction and compliance where possible, because it enlarges cones and tolerates small pose errors.
- Verify closure after any finger is lifted, and after any planned contact slide, not only at the initial grasp.
- Calibrate friction on the actual pad-object pair, since published coefficients vary widely across materials and conditions.

**Conclusion**

Force closure gives a yes-or-no answer about whether a set of contacts can resist arbitrary wrenches. Quality metrics such as the Ferrari–Canny $\epsilon$, task-specific wrench-space measures, minimum grasp force, kinematic conditioning, and probabilistic robustness rank the valid grasps. Because every metric rests on modelling choices (force normalization, torque scaling, friction, contact model), report those choices with the results. Metrics are most useful as a screening and ranking layer combined with hand kinematic constraints, grasp force optimization, and validation on the physical hand. Real-world success depends on control accuracy, sensing, and unmodelled compliance, and behavior varies with hardware and environment.

**References**

Bibliographic details below are cited from memory. [Unverified] Confirm venues and years before formal citation.

- Reuleaux (1876), form closure concept (historical).
- Mishra, Schwartz, and Sharir (1987), on the existence and synthesis of multifinger positive grips.
- Nguyen (1988), constructing force-closure grasps.
- Li and Sastry (1988), task-oriented optimal grasping by multifingered robot hands.
- Ferrari and Canny (1992), planning optimal grasps.
- Murray, Li, and Sastry (1994), *A Mathematical Introduction to Robotic Manipulation*.
- Bicchi (1995), on the closure properties of robotic grasping.
- Bicchi and Kumar (2000), robotic grasping and contact: a review.
- Miller and Allen (2004), GraspIt!.
- Prattichizzo and Trinkle (2008), grasping, in *Springer Handbook of Robotics*.
- Weisz and Allen (2012), pose error robust grasping from contact wrench space metrics.
- Prattichizzo et al. (2012, 2013), on the manipulability and grasp analysis of underactuated and synergy-driven hands.
- Roa and Suárez (2015), grasp quality measures: review and performance.
- Mahler et al. (2016, 2017), Dex-Net 1.0 and 2.0.
- Liu et al. (2020), deep differentiable grasp planner for high-DOF grippers.

**Related Topics**

- Form closure and caging
- Grasp synthesis for multi-fingered hands (analytic, sampling-based, learned)
- Grasp force optimization and internal force control
- Soft-finger contact and limit-surface models
- Underactuated hands, synergies, and grasp analysis with compliance
- Tactile sensing for slip detection and online quality estimation
- In-hand manipulation and finger gaiting stability checks
- Differentiable simulation and learning-based grasp planning