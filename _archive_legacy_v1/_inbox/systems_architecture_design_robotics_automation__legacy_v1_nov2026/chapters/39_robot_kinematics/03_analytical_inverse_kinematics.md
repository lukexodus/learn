## Analytical Inverse Kinematics


### Problem Statement and Motivation

**Inverse kinematics (IK)** computes joint values $q \in \mathbb{R}^n$ that place the end effector at a desired pose $T_d \in SE(3)$:

$$f(q) = T_d, \qquad f(q) = \begin{bmatrix} R(q) & p(q) \\ 0 & 1 \end{bmatrix}$$

**Analytical (closed-form) IK** expresses the solutions as explicit algebraic and trigonometric formulas in the entries of $T_d$ and the robot's geometric parameters, rather than iterating toward a solution. The result is a finite list of discrete solutions, one per kinematic "branch" such as elbow-up or elbow-down.

Why use analytical IK:

- **Completeness:** all solutions are returned, so a planner can choose among them. Numerical solvers return one local solution per run.
- **Determinism:** there are no seeds, restarts, or convergence failures.
- **Speed:** evaluation is a fixed, small number of operations. [Inference] This is typically orders of magnitude faster than iterative solvers, but depends on hardware and implementation.
- **Built-in reachability test:** a trigonometric argument outside $[-1,1]$ means the pose is unreachable.
- **Real-time suitability:** a bounded execution time suits control loops, teleoperation, and grasp-candidate filtering.

The costs are generality and effort. A derivation is needed per kinematic architecture, and many architectures have no closed form at all.

| Aspect | Analytical IK | Numerical IK (Jacobian-based) |
| --- | --- | --- |
| Solutions returned | All discrete branches | Usually one, near the seed |
| Dependence on initial guess | None | Strong |
| Per-robot effort | Derivation or code generation | Generic, uses the model only |
| Behavior at singularities | Explicit degenerate cases | Damping or regularization needed |
| Applicability | Special geometries | Any chain |
| Redundant arms | Needs a free parameter | Handles via null space |

---

### Existence of Closed-Form Solutions

#### Pieper's Criterion

For a 6-DoF serial arm with revolute joints, a closed-form solution is guaranteed when the geometry decouples position from orientation. Pieper (1968) established the classical result: closed-form IK exists when **three consecutive joint axes intersect at a single point**. Textbooks (for example, Craig) also treat **three consecutive parallel axes** as a practical sufficient case, since parallel axes intersect at a point at infinity. Both conditions are sufficient, not necessary. Some arms outside these conditions still have special closed-form structure.

The most common realization is the **spherical wrist**: the last three axes intersect at the **wrist center**. Then:

1. The first three joints alone determine the wrist-center position (a 3-DoF positioning problem).
2. The last three joints alone determine the orientation, given the first three (a 3-DoF rotation problem).

#### Number of Solutions

| Architecture | Maximum number of IK solutions |
| --- | --- |
| Planar 2R (position) | 2 |
| Planar 3R (position and orientation) | 4 (2 per wrist-point branch pair of the first two joints, for a given tool angle) |
| Spatial 3R positioning arm, no offsets | 4 |
| 6R with spherical wrist, no offsets (PUMA-like) | 8 |
| General 6R, no special geometry | At most 16 (Lee and Liang; Raghavan and Roth) |
| Parallel mechanisms (per leg, inverse problem) | Typically 2 per leg, so $2^m$ combinations |

Notes:

- For a general 6R chain, the 16 solutions arise as roots of a univariate polynomial of degree 16 (Raghavan and Roth). Reducing the problem to that polynomial is algebraic, but extracting the roots is numerical. Such solvers are exact in structure, but not "closed form" in the elementary sense.
- A given pose may have fewer than the maximum number of real solutions, because some branches are complex (unreachable) or violate joint limits.

```mermaid
flowchart TD
    A["Serial 6-DoF arm"] --> B{"Three consecutive axes intersect at a point?"}
    B -->|"yes: spherical wrist"| C["Decouple: position then orientation, closed form"]
    B -->|"no"| D{"Three consecutive axes parallel?"}
    D -->|"yes, e.g. UR-type"| E["Closed form via parallel-axis structure"]
    D -->|"no"| F{"Special geometry or subproblem chain?"}
    F -->|"yes"| G["Subproblem decomposition, closed form"]
    F -->|"no"| H["General 6R: degree-16 polynomial or numerical IK"]
```

---

### Solution Methodologies

| Method | Idea | Typical use |
| --- | --- | --- |
| Algebraic | Equate FK entries to target entries, eliminate variables, solve trigonometric equations | Hand derivation for planar and PUMA-like arms |
| Geometric | Reduce to plane geometry (law of cosines, projections) | Shoulder-elbow positioning problems |
| Kinematic decoupling | Split into wrist-center positioning and wrist orientation | Spherical-wrist arms |
| Paden-Kahan subproblems | Chain a small set of solved geometric problems using screw-axis (product of exponentials) kinematics | Arms whose axes allow subproblem chaining |
| Polynomial elimination | Dialytic elimination to a univariate polynomial | General 6R |
| Code generation | Symbolic or numeric search for a closed form, emitted as source code | Production solvers (for example, the IKFast approach) |

---

### Mathematical Building Blocks

#### Two-Argument Arctangent

Always use `atan2(y, x)`, not `atan(y/x)`. It resolves the quadrant and handles $x = 0$. It still gives no useful result when both arguments are near zero, which signals a singularity.

#### Equation of the Form $a\cos\theta + b\sin\theta = c$

This appears constantly in IK derivations. With $\rho = \sqrt{a^2+b^2}$:

$$\theta = \operatorname{atan2}(b,\,a) \pm \arccos\left(\frac{c}{\rho}\right), \qquad \text{requires } |c| \le \rho$$

- Two distinct solutions exist when $|c| < \rho$.
- One (double) solution exists when $|c| = \rho$.
- No real solution exists when $|c| > \rho$, so the target is unreachable.

#### Law of Cosines for Two-Link Sub-Chains

For links $l_a$ and $l_b$ spanning a distance $d$ between their free ends, the interior angle is determined by

$$\cos\gamma = \frac{l_a^2 + l_b^2 - d^2}{2\,l_a l_b}$$

The cosine is clamped within $[-1,1]$ only after an explicit reachability check, never silently.

#### Tangent Half-Angle Substitution

With $t = \tan(\theta/2)$:

$$\sin\theta = \frac{2t}{1+t^2}, \qquad \cos\theta = \frac{1-t^2}{1+t^2}$$

This converts a trigonometric equation into a polynomial in $t$. It fails at $\theta = \pm\pi$ ($t \to \infty$), so that case must be handled separately.

#### Euler-Angle Extraction

**ZYZ convention**, with $R = R_z(\alpha)R_y(\beta)R_z(\gamma)$:

| Branch | $\beta$ | $\alpha$ | $\gamma$ |
| --- | --- | --- | --- |
| $\sin\beta > 0$ | $\operatorname{atan2}\left(\sqrt{r_{13}^2 + r_{23}^2},\ r_{33}\right)$ | $\operatorname{atan2}(r_{23},\ r_{13})$ | $\operatorname{atan2}(r_{32},\ -r_{31})$ |
| $\sin\beta < 0$ | $\operatorname{atan2}\left(-\sqrt{r_{13}^2 + r_{23}^2},\ r_{33}\right)$ | $\operatorname{atan2}(-r_{23},\ -r_{13})$ | $\operatorname{atan2}(-r_{32},\ r_{31})$ |

Singular when $\sin\beta = 0$: only $\alpha + \gamma$ (if $\beta = 0$) or $\alpha - \gamma$ (if $\beta = \pi$) is determined.

**ZYX convention**, with $R = R_z(\psi)R_y(\theta)R_x(\phi)$:

$$\theta = \operatorname{atan2}\left(-r_{31},\ \pm\sqrt{r_{11}^2 + r_{21}^2}\right)$$

Take the sign of the square root as $s$. Then $\psi = \operatorname{atan2}(s\,r_{21},\ s\,r_{11})$ and $\phi = \operatorname{atan2}(s\,r_{32},\ s\,r_{33})$. The two values of $s$ give the two orientation solutions. It is singular when $\cos\theta = 0$.

---

### Planar 2R Arm

With link lengths $l_1, l_2$ and joint angles $q_1, q_2$, the end-effector position is:

$$x = l_1\cos q_1 + l_2\cos(q_1+q_2), \qquad y = l_1\sin q_1 + l_2\sin(q_1+q_2)$$

Squaring and adding eliminates $q_1$:

$$x^2 + y^2 = l_1^2 + l_2^2 + 2\,l_1 l_2\cos q_2$$



$$\cos q_2 = \frac{x^2 + y^2 - l_1^2 - l_2^2}{2\,l_1 l_2}, \qquad q_2 = \pm\arccos(\cos q_2)$$

With $q_2$ known, $q_1$ follows by projecting:

$$q_1 = \operatorname{atan2}(y,\,x) - \operatorname{atan2}\left(l_2\sin q_2,\ l_1 + l_2\cos q_2\right)$$

The reachability condition is $|l_1 - l_2| \le \sqrt{x^2+y^2} \le l_1 + l_2$, which is exactly $|\cos q_2| \le 1$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 390" width="520" height="390" role="img">
<title>Two-Link IK Elbow Branches (svg_diagram)</title>
<text x="260" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Two-Link IK Elbow Branches (svg_diagram)</text>
<line x1="60" y1="320" x2="460" y2="320" stroke="currentColor" stroke-opacity="0.3" stroke-width="1" />
<path d="M 270 320 A 150 150 0 0 0 146.05 172.28" fill="none" stroke="currentColor" stroke-opacity="0.45" stroke-width="1.5" stroke-dasharray="5 4" />
<path d="M 192.06 155 A 90 90 0 0 0 293.29 286.93" fill="none" stroke="currentColor" stroke-opacity="0.45" stroke-width="1.5" stroke-dasharray="5 4" />
<polyline points="120,320 266.96,289.95 270,200" fill="none" stroke="#e8590c" stroke-width="5" stroke-linecap="round" stroke-linejoin="round" />
<polyline points="120,320 181.6,183.2 270,200" fill="none" stroke="#4c8bf5" stroke-width="5" stroke-linecap="round" stroke-linejoin="round" />
<circle cx="120" cy="320" r="7" fill="currentColor" />
<circle cx="266.96" cy="289.95" r="5" fill="#e8590c" />
<circle cx="181.6" cy="183.2" r="5" fill="#4c8bf5" />
<circle cx="270" cy="200" r="7" fill="#c92a2a" />
<text x="120" y="342" text-anchor="middle" font-size="12" fill="currentColor">base</text>
<text x="282" y="196" font-size="12" fill="currentColor">target (x, y)</text>
<text x="276" y="304" font-size="12" fill="currentColor">elbow-down, q2 &gt; 0</text>
<text x="50" y="176" font-size="12" fill="currentColor">elbow-up, q2 &lt; 0</text>
<text x="60" y="362" font-size="12" fill="currentColor">Dashed arcs: circle of radius l1 about the base and radius l2 about the target</text>
<text x="60" y="380" font-size="12" fill="currentColor">Their two intersections are the two elbow positions (l1 = 1.0, l2 = 0.6, target (1.0, 0.8))</text>
</svg>

**Example**

For $l_1 = 1.0$, $l_2 = 0.6$ and target $(x, y) = (1.0, 0.8)$:

- $\cos q_2 = (1.64 - 1.0 - 0.36)/1.2 \approx 0.2333$
- Solution A (elbow-down): $q_2 \approx +76.5^\circ$ and $q_1 \approx 11.6^\circ$
- Solution B (elbow-up): $q_2 \approx -76.5^\circ$ and $q_1 \approx 65.8^\circ$

**Output**

Forward kinematics of solution A gives $(x, y) \approx (1.000, 0.800)$ to rounding error, and solution B does as well.

---

### Planar 3R Arm

The pose $(x, y, \phi)$ has three components, where $\phi = q_1 + q_2 + q_3$ is the tool angle. The tool angle is known, so the **wrist point** (the end of link 2) is known:

$$x_w = x - l_3\cos\phi, \qquad y_w = y - l_3\sin\phi$$

1. Solve the 2R problem for $(x_w, y_w)$ to get $q_1, q_2$ (two branches).
2. Recover the last joint: $q_3 = \phi - q_1 - q_2$.

This is the planar version of kinematic decoupling: removing the last link's contribution reduces the problem to a smaller solved one.

---

### Kinematic Decoupling for Spherical-Wrist Arms

Let the TCP be offset from the wrist center by a fixed vector $t$ expressed in the tool frame (commonly $t = [0, 0, d_6]^T$ for a flange offset along the last axis). Then:

$$p_w = p - R\,t$$

**Algorithm**

1. **Wrist center:** compute $p_w = p - R\,t$ from the target pose.
2. **Arm joints:** solve $q_1, q_2, q_3$ so the wrist center lands at $p_w$. This is a 3-DoF position problem with up to 4 solutions.
3. **Wrist orientation:** for each arm solution, compute the orientation the wrist must supply:

$$R_3^6 = \left(R_0^3(q_1,q_2,q_3)\right)^{T} R$$

4. **Wrist joints:** extract $q_4, q_5, q_6$ from $R_3^6$ using the Euler convention matching the wrist axes (2 solutions each).
5. **Assemble:** $4 \times 2 = 8$ candidate solutions.

```mermaid
flowchart TD
    A["Target pose: rotation R, position p"] --> B["Wrist center: p_w = p - R t"]
    B --> C["Solve q1: atan2 of p_w, plus branch q1 + pi"]
    C --> D["Solve q3 by law of cosines, two branches. If |D| greater than 1: unreachable"]
    D --> E["Solve q2 from q1, q3 geometry"]
    E --> F["Compute R03 and R36 = R03 transpose times R"]
    F --> G["Euler extraction: q4, q5, q6, two branches"]
    G --> H["Up to 8 candidate solutions"]
    H --> I["Filter: joint limits, collisions"]
    I --> J["Rank: distance to current q, manipulability"]
    J --> K["Selected joint vector"]
```

---

### Worked Derivation: Elbow Arm with Spherical Wrist

This section derives a complete 6R solution for a model arm with no link offsets, which is the simplest member of the PUMA-type family.

**Model definition (conventions used throughout this derivation)**

| Symbol | Meaning |
| --- | --- |
| $d_1$ | Shoulder height above the base |
| $l_2$ | Upper-arm length (shoulder to elbow) |
| $l_3$ | Forearm length (elbow to wrist center) |
| $d_6$ | Wrist center to TCP, along the last axis $z_6$ |
| $q_1$ | Base rotation about the vertical axis |
| $q_2$ | Upper-arm elevation angle, measured from horizontal |
| $q_3$ | Elbow angle, measured relative to the upper arm, same rotation sense as $q_2$ |
| $q_4, q_5, q_6$ | Spherical wrist with ZYZ axis arrangement |

Forward kinematics of this model:

$$p_w = \begin{bmatrix} r\cos q_1 \\ r\sin q_1 \\ d_1 + l_2\sin q_2 + l_3\sin(q_2+q_3) \end{bmatrix}, \quad r = l_2\cos q_2 + l_3\cos(q_2+q_3)$$



$$R = R_z(q_1)\,R_y\!\left(\tfrac{\pi}{2} - q_2 - q_3\right)R_z(q_4)\,R_y(q_5)\,R_z(q_6), \qquad p = p_w + d_6\,R\,e_z$$

Here $R_0^3 = R_z(q_1)R_y(\pi/2 - q_2 - q_3)$ is a frame whose $z$-axis points along the forearm, which is the first wrist axis.

**Step 1: wrist center.** $p_w = p - d_6\,R\,e_z$, where $R\,e_z$ is the third column of $R$.

**Step 2: base angle.** With $(x_w, y_w, z_w) = p_w$ and $\rho = \sqrt{x_w^2 + y_w^2}$:

$$q_1 = \operatorname{atan2}(y_w,\,x_w) \quad \text{or} \quad q_1 + \pi$$

The second branch (the arm reaching "backward" over the shoulder) uses a signed radial coordinate $r = +\rho$ for the first branch and $r = -\rho$ for the second.

**Step 3: elbow angle.** Let $s = z_w - d_1$ and

$$D = \frac{r^2 + s^2 - l_2^2 - l_3^2}{2\,l_2 l_3}, \qquad q_3 = \operatorname{atan2}\left(\pm\sqrt{1 - D^2},\ D\right)$$

If $|D| > 1$, the wrist center is out of reach.

**Step 4: shoulder angle.**

$$q_2 = \operatorname{atan2}(s,\,r) - \operatorname{atan2}\left(l_3\sin q_3,\ l_2 + l_3\cos q_3\right)$$

**Step 5: wrist angles.** Compute $R_3^6 = (R_0^3)^T R$, then apply the ZYZ extraction table with $(\alpha, \beta, \gamma) = (q_4, q_5, q_6)$. Both $\sin q_5 > 0$ and $\sin q_5 < 0$ branches are valid.

**Solution count:** $2\ (q_1) \times 2\ (q_3) \times 2\ (q_5) = 8$.

---

### Paden-Kahan Subproblems

When the robot is described by screw axes (product of exponentials), IK is often assembled from three canonical problems with known closed-form solutions. In each, $\omega$ is a unit rotation axis passing through point $r$, and $u = p - r$, $v = q - r$ are the vectors from the axis point. The projections perpendicular to the axis are $u' = u - \omega\omega^T u$ and $v' = v - \omega\omega^T v$.

| Subproblem | Statement | Solution outline |
| --- | --- | --- |
| SP1 | Rotate $p$ about one axis to reach $q$ | $\theta = \operatorname{atan2}\left(\omega^T(u' \times v'),\ u'^T v'\right)$, valid if $\omega^T u = \omega^T v$ and $\lVert u'\rVert = \lVert v'\rVert$ |
| SP2 | Two successive rotations about two intersecting axes take $p$ to $q$ | Up to 2 solutions, via an intermediate point on the intersection geometry |
| SP3 | Rotate $p$ about one axis so that the distance to $q$ equals $\delta$ | $\theta = \theta_0 \pm \arccos\left(\dfrac{\lVert u'\rVert^2 + \lVert v'\rVert^2 - \delta'^2}{2\lVert u'\rVert\lVert v'\rVert}\right)$ |

For SP3, $\theta_0 = \operatorname{atan2}\left(\omega^T(u'\times v'),\ u'^T v'\right)$ and $\delta'^2 = \delta^2 - \left(\omega^T(p - q)\right)^2$.

Typical use in an arm: the elbow joint is found with SP3, because its rotation changes the distance from the shoulder to the wrist center to a known value. The shoulder and base joints then follow from SP1 or SP2. Wrist joints with intersecting axes are found with SP2 and SP1.

---

### Offset and Non-Spherical-Wrist Architectures

Real arms usually have non-zero link offsets, so the simple formulas above need modification.

- **Shoulder offset:** the wrist center no longer lies in a vertical plane through axis 1. The base angle then has two solutions from a $a\cos\theta + b\sin\theta = c$ equation instead of a plain `atan2`.
- **Elbow offset:** the effective forearm length seen by the law of cosines becomes $\sqrt{l_3^2 + a_3^2}$ with a constant angular correction.
- **Three parallel axes without a spherical wrist** (for example, Universal Robots arms): the IK is closed form with up to 8 solutions (published by Hawkins for the UR-5 and UR-10 families), obtained by solving $q_1$, then $q_5$, $q_6$, and finally the planar three-link problem for $q_2, q_3, q_4$.
- **Offset wrists:** here the axes of joints 4–6 do not meet at a point, so wrist decoupling does not apply. Closed form may still exist through the parallel-axis route or through subproblem decomposition, but must be derived or generated for the specific geometry.
- **Redundant arms (7 DoF and beyond):** the IK has a continuum of solutions (self-motion). Analytical solvers fix one parameter (a joint angle such as $q_7$, or an "arm angle" describing the elbow swivel) and solve in closed form for the rest. The free parameter is then sampled or optimized by the caller.

---

### Singularities and Degenerate Cases

Analytical IK exposes singularities directly, as places where a formula divides by zero or loses a degree of freedom.

| Singularity | Condition (model arm above) | Effect on IK |
| --- | --- | --- |
| Elbow (arm stretched or folded) | $D = \pm 1$, so $q_3 = 0$ or $\pi$ | The two $q_3$ branches coincide, so the solution count drops |
| Shoulder (wrist center on axis 1) | $x_w = y_w = 0$ | $q_1$ is arbitrary, giving a continuum of solutions |
| Wrist (axes 4 and 6 aligned) | $\sin q_5 = 0$ | Only $q_4 \pm q_6$ is determined, giving a continuum |

**Handling guidance:**

- Test for the degenerate condition with a tolerance and take an explicit branch, rather than relying on `atan2(0, 0)`.
- Near-singular but non-degenerate poses are numerically sensitive. Small pose errors cause large joint changes, so reject or flag solutions with very small $\sin q_5$ or $|D| \approx 1$ when the task needs smooth motion.
- At a wrist singularity, choose the free angle to stay close to the current value (for example, set $q_4$ to its current value) to avoid sudden wrist spinning.
- Clamp $D$ to $[-1,1]$ only after verifying $|D| \le 1 + \epsilon$, never before.

---

### Solution Selection

Analytical IK returns a set, so the application picks one:

1. **Wrap and fit angles:** each joint angle is equivalent modulo $2\pi$. Shift candidates by multiples of $2\pi$ to fit within joint limits, since some limits exceed $\pm\pi$.
2. **Filter by joint limits:** drop candidates that cannot be brought inside limits.
3. **Filter by collisions:** check self-collision and environment collision with a collision checker.
4. **Rank:** common criteria are the weighted distance to the current joint vector (minimum motion), distance from joint limits, manipulability or distance from singularities, and task preferences such as an elbow-up posture.
5. **Preserve branch continuity along a path:** when tracking a Cartesian path, choose the nearest solution at each step. This keeps the arm in one branch and avoids sudden flips. [Inference] For cuspidal robots, solution families can be connected without passing a singularity, so branch labels alone do not guarantee path continuity.

---

### Architecture: Analytical IK in a Robotics Software Stack

```mermaid
flowchart LR
    A["Task or planner: target pose, seed state"] --> B["IK service or plugin interface"]
    B --> C["Analytical solver: all branches"]
    C --> D["Selection layer: limits, collisions, cost"]
    D --> E["Chosen joint vector"]
    E --> F["Trajectory generation and control"]
    D -->|"no valid solution"| G["Fallback: numerical IK or report unreachable"]
    H["Robot model: URDF, DH, tool offset"] --> C
    H --> D
```

**Design guidance:**

- Keep the **solver** (pure geometry, returns all candidates) separate from the **selector** (limits, collisions, preferences). This lets each be tested independently.
- Expose the full candidate list through the API, not just the best one, so planners can explore multiple branches.
- Validate every candidate by forward kinematics before returning it. A residual check catches convention errors and numerical drift.
- Provide a numerical fallback for poses where the analytical solver finds nothing (for example, when a tolerance is too strict near a singularity). Optionally polish analytical results with a few Newton iterations.
- Version the solver with the robot model (link lengths, offsets, tool transform) so a stale solver is detectable.
- Production systems commonly use generated or vendor-provided analytical solvers (for example, IKFast-style generated code or manufacturer kinematics libraries). Features and supported robots vary by tool and version.

---

### Implementation Examples

All examples use NumPy. Behavior may vary with library versions, and numerical tolerances should be tuned for the robot.

#### Example 1: Solving $a\cos\theta + b\sin\theta = c$ and the Planar 2R Arm

```python
import numpy as np

def wrap(a):
    """Wrap angle(s) into [-pi, pi)."""
    return (a + np.pi) % (2 * np.pi) - np.pi

def solve_a_cos_b_sin(a, b, c, tol=1e-9):
    """Solve a*cos(t) + b*sin(t) = c. Returns a list of 0 or 2 angles."""
    rho = np.hypot(a, b)
    if rho < tol:
        return []                       # degenerate: no unique solution
    k = c / rho
    if abs(k) > 1 + tol:
        return []                       # unreachable
    k = np.clip(k, -1.0, 1.0)
    base, d = np.arctan2(b, a), np.arccos(k)
    return [wrap(base + d), wrap(base - d)]

def ik_2r(x, y, l1, l2, tol=1e-9):
    """Planar 2R IK. Returns a list of (q1, q2) solutions (0, 1 or 2)."""
    c2 = (x * x + y * y - l1 * l1 - l2 * l2) / (2 * l1 * l2)
    if abs(c2) > 1 + tol:
        return []
    c2 = np.clip(c2, -1.0, 1.0)
    sols = []
    for sign in (+1.0, -1.0):
        q2 = sign * np.arccos(c2)
        q1 = np.arctan2(y, x) - np.arctan2(l2 * np.sin(q2), l1 + l2 * np.cos(q2))
        sols.append((wrap(q1), wrap(q2)))
    if abs(c2) >= 1 - tol:              # stretched or folded: branches coincide
        sols = sols[:1]
    return sols

for q1, q2 in ik_2r(1.0, 0.8, 1.0, 0.6):
    x = np.cos(q1) + 0.6 * np.cos(q1 + q2)
    y = np.sin(q1) + 0.6 * np.sin(q1 + q2)
    print(np.degrees([q1, q2]).round(2), (round(x, 6), round(y, 6)))
```

**Output**

The two printed solutions are approximately $(11.56^\circ, 76.51^\circ)$ and $(65.76^\circ, -76.51^\circ)$, each reproducing the target $(1.0, 0.8)$.

#### Example 2: Elbow Arm with Spherical Wrist (Eight Solutions)

```python
import numpy as np

def Rz(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[c, -s, 0.0], [s, c, 0.0], [0.0, 0.0, 1.0]])

def Ry(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[c, 0.0, s], [0.0, 1.0, 0.0], [-s, 0.0, c]])

def wrap(a):
    return (a + np.pi) % (2 * np.pi) - np.pi

class ElbowArm:
    """6R arm: base yaw, two parallel pitch joints, ZYZ spherical wrist."""
    def __init__(self, d1=0.4, l2=0.5, l3=0.45, d6=0.1):
        self.d1, self.l2, self.l3, self.d6 = d1, l2, l3, d6

    def fk(self, q):
        q1, q2, q3, q4, q5, q6 = q
        phi = q2 + q3
        r = self.l2 * np.cos(q2) + self.l3 * np.cos(phi)
        z = self.d1 + self.l2 * np.sin(q2) + self.l3 * np.sin(phi)
        p_w = np.array([r * np.cos(q1), r * np.sin(q1), z])
        R = Rz(q1) @ Ry(np.pi / 2 - phi) @ Rz(q4) @ Ry(q5) @ Rz(q6)
        return p_w + self.d6 * R[:, 2], R

    def ik(self, p, R, eps=1e-9):
        """Return all distinct joint solutions (up to 8) reaching pose (p, R)."""
        p_w = p - self.d6 * R[:, 2]                 # wrist center
        x, y, z = p_w
        rho, s = np.hypot(x, y), z - self.d1
        q1_base = 0.0 if rho < eps else np.arctan2(y, x)   # shoulder singularity: free q1
        sols = []
        for flip in (0, 1):
            q1 = wrap(q1_base + flip * np.pi)
            r = rho if flip == 0 else -rho
            D = (r * r + s * s - self.l2**2 - self.l3**2) / (2 * self.l2 * self.l3)
            if abs(D) > 1 + 1e-9:
                continue                            # wrist center unreachable
            D = np.clip(D, -1.0, 1.0)
            for sign in (+1.0, -1.0):
                q3 = np.arctan2(sign * np.sqrt(1.0 - D * D), D)
                q2 = np.arctan2(s, r) - np.arctan2(self.l3 * np.sin(q3),
                                                   self.l2 + self.l3 * np.cos(q3))
                R03 = Rz(q1) @ Ry(np.pi / 2 - q2 - q3)
                R36 = R03.T @ R
                sb = np.hypot(R36[0, 2], R36[1, 2])
                wrist = []
                if sb > 1e-9:                       # regular wrist: two branches
                    for sg in (+1.0, -1.0):
                        q5 = np.arctan2(sg * sb, R36[2, 2])
                        q4 = np.arctan2(sg * R36[1, 2], sg * R36[0, 2])
                        q6 = np.arctan2(sg * R36[2, 1], -sg * R36[2, 0])
                        wrist.append((q4, q5, q6))
                elif R36[2, 2] > 0:                 # wrist singularity, q5 = 0
                    wrist.append((0.0, 0.0, np.arctan2(R36[1, 0], R36[0, 0])))
                else:                               # wrist singularity, q5 = pi
                    wrist.append((0.0, np.pi, np.arctan2(R36[1, 0], -R36[0, 0])))
                for q4, q5, q6 in wrist:
                    sols.append(wrap(np.array([q1, q2, q3, q4, q5, q6])))
        out = []                                    # remove duplicates (e.g. elbow singularity)
        for q in sols:
            if not any(np.all(np.abs(wrap(q - u)) < 1e-7) for u in out):
                out.append(q)
        return out

# Round-trip test: every returned solution must reproduce the pose.
arm = ElbowArm()
rng = np.random.default_rng(0)
q_true = rng.uniform(-np.pi, np.pi, 6)
p, R = arm.fk(q_true)
sols = arm.ik(p, R)
for q in sols:
    p2, R2 = arm.fk(q)
    assert np.allclose(p, p2, atol=1e-9) and np.allclose(R, R2, atol=1e-9)
print(len(sols), any(np.allclose(wrap(q - q_true), 0.0, atol=1e-6) for q in sols))
```

**Output**

For a generic (non-singular) pose the script prints `8 True`: eight solutions, one of which matches the original joint vector. At singular poses fewer distinct solutions are returned.

#### Example 3: Joint-Limit Fitting and Solution Selection

```python
def fit_to_limits(q, q_min, q_max):
    """Shift each joint by multiples of 2*pi into its limits; None if impossible."""
    out = np.empty_like(q)
    for i in range(len(q)):
        cands = [q[i] + k * 2 * np.pi for k in (-2, -1, 0, 1, 2)]
        cands = [c for c in cands if q_min[i] <= c <= q_max[i]]
        if not cands:
            return None
        out[i] = min(cands, key=lambda c: abs(c - q_min[i] * 0))  # placeholder, replaced below
    return out

def select_solution(sols, q_ref, q_min, q_max, weights=None):
    """Pick the feasible solution closest to the reference configuration."""
    w = np.ones(len(q_ref)) if weights is None else np.asarray(weights)
    best, best_cost = None, np.inf
    for q in sols:
        fitted = np.empty_like(q)
        feasible = True
        for i in range(len(q)):
            cands = [q[i] + k * 2 * np.pi for k in (-2, -1, 0, 1, 2)]
            cands = [c for c in cands if q_min[i] <= c <= q_max[i]]
            if not cands:
                feasible = False
                break
            fitted[i] = min(cands, key=lambda c: abs(c - q_ref[i]))
        if not feasible:
            continue
        cost = float(np.sum(w * (fitted - q_ref) ** 2))
        if cost < best_cost:
            best, best_cost = fitted, cost
    return best

q_min = np.deg2rad([-170, -120, -150, -180, -120, -360])
q_max = np.deg2rad([ 170,  120,  150,  180,  120,  360])
q_now = np.zeros(6)
q_pick = select_solution(sols, q_now, q_min, q_max)
print(None if q_pick is None else np.degrees(q_pick).round(1))
```

Note that `fit_to_limits` above is a simplified helper kept for illustration. In practice, use the inline fitting logic in `select_solution`, which centers the choice on the reference configuration.

#### Example 4: Paden-Kahan Subproblem 3

```python
def rot_axis(w, th):
    """Rodrigues rotation matrix about unit axis w by angle th."""
    K = np.array([[0.0, -w[2], w[1]], [w[2], 0.0, -w[0]], [-w[1], w[0], 0.0]])
    return np.eye(3) + np.sin(th) * K + (1.0 - np.cos(th)) * (K @ K)

def subproblem3(w, r, p, q, delta, tol=1e-9):
    """Angles th such that ||Rot(w, th)(p - r) + r - q|| = delta. Returns 0 or 2 angles."""
    w = w / np.linalg.norm(w)
    u, v = p - r, q - r
    up, vp = u - w * (w @ u), v - w * (w @ v)
    dp2 = delta**2 - (w @ (u - v))**2
    nu, nv = np.linalg.norm(up), np.linalg.norm(vp)
    if nu < tol or nv < tol or dp2 < -tol:
        return []                                # degenerate or unreachable
    arg = (nu**2 + nv**2 - dp2) / (2 * nu * nv)
    if abs(arg) > 1 + tol:
        return []
    th0 = np.arctan2(w @ np.cross(up, vp), up @ vp)
    d = np.arccos(np.clip(arg, -1.0, 1.0))
    return [wrap(th0 + d), wrap(th0 - d)]

w = np.array([0.0, 0.0, 1.0]); r = np.zeros(3)
p = np.array([1.0, 0.0, 0.0]); q = np.array([0.0, 0.5, 0.0])
for th in subproblem3(w, r, p, q, 0.7):
    assert abs(np.linalg.norm(rot_axis(w, th) @ (p - r) + r - q) - 0.7) < 1e-9
```

---

### Validation and Common Pitfalls

**Validation workflow:**

- **Round trip:** sample random joint vectors, run forward kinematics, run IK, and confirm the original vector appears among the solutions and every solution reproduces the pose.
- **Completeness:** count solutions on random poses. Expect the architecture's maximum (8 for the model arm) for generic poses.
- **Edge cases:** test poses at each singularity, at the reach limit ($|D| = 1$), just outside the reach limit, and with the wrist center on axis 1.
- **Cross-check:** compare against a numerical IK solver seeded with each analytical solution (the solver should converge immediately).
- **Datasheet check:** compare link lengths, offsets, and joint-zero conventions against the manufacturer's documentation.

**Common pitfalls:**

- **Convention mismatch:** standard versus modified DH, joint-zero definitions, and rotation sense for $q_3$ are the most frequent causes of wrong solutions. Verify with forward kinematics, never by inspection.
- **Tool offsets:** forgetting the TCP-to-wrist-center vector shifts every solution.
- **Premature clamping:** clipping $D$ to $[-1,1]$ without a reachability check turns unreachable poses into silently wrong joint values.
- **Unnormalized rotation matrices:** accumulated rounding makes $R$ non-orthonormal and corrupts Euler extraction. Re-orthonormalize inputs (for example, with SVD) if they come from sensors or interpolation.
- **Angle wrapping:** solutions that differ by $2\pi$ are the same configuration, but only one may satisfy joint limits.
- **`atan` instead of `atan2`:** loses the quadrant and fails at zero denominators.
- **Branch flipping along a path:** choosing the "best" solution per waypoint independently can jump between elbow or wrist branches. Enforce continuity with the previous configuration.
- **Silent singularity handling:** returning arbitrary angles at a degenerate pose hides a loss of controllability, so flag it to the caller.

---

**Key Points**

- Analytical IK returns all discrete solutions in closed form, which makes it fast, deterministic, and easy to combine with limit and collision filtering.
- Closed form is guaranteed for 6R arms with a spherical wrist (three consecutive intersecting axes), and is available for arms with three consecutive parallel axes. A general 6R chain has up to 16 solutions but requires a degree-16 polynomial.
- Kinematic decoupling splits the problem: the wrist center $p_w = p - R\,t$ determines the first three joints, and $R_3^6 = (R_0^3)^T R$ determines the last three.
- Core tools are `atan2`, the law of cosines, $a\cos\theta + b\sin\theta = c$, Euler-angle extraction, and Paden-Kahan subproblems.
- A spherical-wrist arm without offsets has 8 solutions (2 base branches, 2 elbow branches, 2 wrist branches).
- Singularities appear as degenerate cases in the formulas (elbow at $|D| = 1$, shoulder with the wrist center on axis 1, wrist at $\sin q_5 = 0$) and need explicit handling.
- A solution-selection layer (limits, collisions, minimum motion, branch continuity) is part of any practical IK component.
- Always verify returned solutions with forward kinematics.

**Conclusion**

Analytical inverse kinematics turns the geometry of a manipulator into an exhaustive, constant-time map from task-space poses to joint-space configurations. Its strength is completeness and reliability, which suit real-time control and planning, while its limitation is the per-architecture derivation effort. A robust implementation pairs a correct closed-form solver with explicit singularity handling, a separate selection layer, and forward-kinematics validation, with a numerical fallback for geometries that have no closed form.

**Related Topics**

- Forward kinematics and Denavit-Hartenberg conventions
- Product of exponentials formulation and screw theory
- Numerical IK: Jacobian pseudoinverse, damped least squares, and optimization-based solvers
- Jacobian analysis, singularities, and manipulability
- Redundancy resolution and arm-angle parameterization for 7-DoF arms
- Cuspidal robots and IK branch connectivity
- Workspace and reachability analysis
- Inverse kinematics for parallel mechanisms and direct kinematics multiplicity
- Collision checking and constraint-aware solution selection
- Generated IK solvers (IKFast-style code generation) and MoveIt kinematics plugins
- Differential IK and resolved-rate motion control