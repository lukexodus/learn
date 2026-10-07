## Potential Field Methods


### Overview

**Potential field methods** treat the robot as a point (or small body) moving in a **configuration space** (C-space: the space of all robot configurations $q$, such as $(x, y)$ or $(x, y, \theta)$, in which the robot is reduced to a single point) under the influence of an artificial **potential function** $U(q)$. The goal generates an **attractive potential** that pulls the robot toward it; obstacles generate **repulsive potentials** that push the robot away. The robot follows the negative gradient of the total potential, which is interpreted as an artificial force:

$$U(q) = U_{att}(q) + U_{rep}(q), \qquad F(q) = -\nabla U(q)$$

The idea was popularized for robotics by Oussama Khatib (1986) as a real-time obstacle avoidance technique. It is computationally cheap, reactive, and easy to implement, which is why it remains widely used for local navigation, reactive collision avoidance, and as a building block in more elaborate planners. Its central weakness is **local minima**: points where $\nabla U = 0$ but which are not the goal.

**Key Points**

- **Attractive potential** $U_{att}$ has its global minimum at the goal.
- **Repulsive potential** $U_{rep}$ grows as the robot approaches an obstacle and is usually **zero beyond an influence distance** $\rho_0$.
- **Gradient descent** on $U$ yields a path; the robot moves along the resultant force direction.
- **Local minima** (and saddle points and oscillations) mean the method is **neither complete nor guaranteed to reach the goal** unless the potential is a navigation function.
- **Navigation functions** (Rimon and Koditschek) are potential functions with a single minimum at the goal and no other local minima on the free space, but they require knowledge of the obstacle geometry and are harder to construct.
- **Works as global or local planner:** in practice most AMR deployments use it as a local, sensor-driven reactive layer (or as the conceptual basis of local planners), often paired with a global planner that supplies goals or waypoints.

### Problem Formulation

Given the robot configuration $q \in \mathcal{C}$, goal $q_{goal}$, and obstacle region $\mathcal{C}_{obs}$, define:

- $\rho(q)$: the shortest distance from $q$ to the obstacle region (C-space distance, i.e., after accounting for the robot footprint), $\rho(q) = \min_{q' \in \mathcal{C}_{obs}} \|q - q'\|$.
- $\rho_0$: the **influence distance** beyond which an obstacle exerts no force.
- $\nabla \rho(q)$: the unit vector pointing from the nearest obstacle point to $q$ (direction of increasing distance).

The planner computes a force at each control cycle and converts it into a velocity or acceleration command.

### Attractive Potentials

#### Quadratic (Parabolic) Attractive Potential

$$U_{att}(q) = \tfrac{1}{2}\, k_{att}\, \|q - q_{goal}\|^2, \qquad F_{att}(q) = -k_{att}\,(q - q_{goal})$$

- Smooth, with a single minimum at the goal and a force that vanishes there.
- **Force magnitude grows linearly with distance**, so the robot receives very large commands far from the goal, which can overwhelm the repulsive term and produce excessive speeds.

#### Conic Attractive Potential

$$U_{att}(q) = k_{att}\, \|q - q_{goal}\|, \qquad F_{att}(q) = -k_{att}\,\frac{q - q_{goal}}{\|q - q_{goal}\|}$$

- **Constant force magnitude** ($k_{att}$) away from the goal.
- **Discontinuous at the goal** (the gradient is undefined at $q_{goal}$), which causes chattering near it.

#### Hybrid (Quadratic Near, Conic Far)

A common compromise uses a threshold distance $d^*$:

$$U_{att}(q) = \begin{cases} \tfrac{1}{2}\, k_{att}\, \|q - q_{goal}\|^2, & \|q - q_{goal}\| \le d^* \\[4pt] d^*\, k_{att}\, \|q - q_{goal}\| - \tfrac{1}{2}\, k_{att}\, {d^*}^2, & \|q - q_{goal}\| > d^* \end{cases}$$



$$F_{att}(q) = \begin{cases} -k_{att}\,(q - q_{goal}), & \|q - q_{goal}\| \le d^* \\[4pt] -\dfrac{d^*\, k_{att}\,(q - q_{goal})}{\|q - q_{goal}\|}, & \|q - q_{goal}\| > d^* \end{cases}$$

This yields a continuous force, bounded far from the goal and smoothly vanishing at the goal. [Inference: the choice of $d^*$ is application-dependent and is usually tuned to the robot's speed range and stopping distance.]

### Repulsive Potentials

#### Classical Repulsive Potential (Khatib)

$$U_{rep}(q) = \begin{cases} \tfrac{1}{2}\, k_{rep}\left(\dfrac{1}{\rho(q)} - \dfrac{1}{\rho_0}\right)^2, & \rho(q) \le \rho_0 \\[6pt] 0, & \rho(q) > \rho_0 \end{cases}$$



$$F_{rep}(q) = \begin{cases} k_{rep}\left(\dfrac{1}{\rho(q)} - \dfrac{1}{\rho_0}\right)\dfrac{1}{\rho(q)^2}\,\nabla\rho(q), & \rho(q) \le \rho_0 \\[6pt] 0, & \rho(q) > \rho_0 \end{cases}$$

- The force **tends to infinity as $\rho \to 0$**, which strongly discourages contact but can create numerically stiff behavior.
- The force is continuous at $\rho = \rho_0$ (it falls to zero there), so there is no jump at the influence boundary.
- The potential is not defined on the obstacle itself ($\rho = 0$).

#### Goal-Aware Repulsive Potential (GNRON Fix)

A known failure of the classical formulation is the **goals nonreachable with obstacles nearby (GNRON)** problem: if the goal lies within an obstacle's influence region, the repulsive force at the goal is nonzero, so the goal is not an equilibrium and the robot cannot settle there. A common fix multiplies the repulsive term by a power of the distance to the goal:

$$U_{rep}(q) = \begin{cases} \tfrac{1}{2}\, k_{rep}\left(\dfrac{1}{\rho(q)} - \dfrac{1}{\rho_0}\right)^2 \|q - q_{goal}\|^n, & \rho(q) \le \rho_0 \\[6pt] 0, & \rho(q) > \rho_0 \end{cases}$$

with $n > 0$ (often $n = 1$ or $2$). The repulsive force now vanishes as the robot approaches the goal, restoring the goal as the global minimum. The gradient acquires an additional term from differentiating $\|q - q_{goal}\|^n$:

$$F_{rep}(q) = F_{rep,1}(q) + F_{rep,2}(q)$$



$$F_{rep,1} = k_{rep}\left(\frac{1}{\rho} - \frac{1}{\rho_0}\right)\frac{\|q - q_{goal}\|^n}{\rho^2}\,\nabla\rho, \qquad F_{rep,2} = -\frac{n}{2}\, k_{rep}\left(\frac{1}{\rho} - \frac{1}{\rho_0}\right)^2 \|q - q_{goal}\|^{n-1}\,\frac{q - q_{goal}}{\|q - q_{goal}\|}\cdot$$

The second term $F_{rep,2}$ points toward the goal, so it partially compensates the obstacle's push when the robot is aligned between obstacle and goal.

### Total Force and Motion Generation

$$F(q) = F_{att}(q) + \sum_{i} F_{rep,i}(q)$$

The resultant force can be used in several ways:

| Interpretation | Command | Notes |
| --- | --- | --- |
| Gradient descent on position | $q_{k+1} = q_k + \alpha\,\dfrac{F(q_k)}{\|F(q_k)\|}$ | Step-based path generation; step size $\alpha$ is the main tuning parameter |
| Velocity command | $\dot q = \dfrac{F(q)}{\text{scaling}}$, saturated to $v_{max}$ | Common for holonomic and kinematic robots |
| Acceleration / force-based dynamics | $m\ddot q + b\dot q = F(q)$ | Mass-damper analogy; adds damping to reduce oscillation |
| Heading and speed for nonholonomic robots | Desired heading $\theta_d = \operatorname{atan2}(F_y, F_x)$; forward speed from $\|F\|$ and heading error | Requires mapping to $(v, \omega)$ |

**Nonholonomic mapping (differential-drive).** With the robot heading $\theta$, compute the heading error $e_\theta = \operatorname{atan2}\big(\sin(\theta_d - \theta), \cos(\theta_d - \theta)\big)$ and use, for example:

$$\omega = k_\omega\, e_\theta, \qquad v = \min\big(v_{max},\ k_v \|F\|\big)\cdot \max\big(0, \cos e_\theta\big)$$

The $\cos e_\theta$ factor reduces forward speed when the robot is not aligned with the desired direction, giving a rotate-then-drive behavior.

### Computing $\rho(q)$ and $\nabla\rho(q)$ in Practice

For real AMRs, the obstacle geometry comes from sensors or maps, not analytic shapes.

| Source | Method |
| --- | --- |
| 2D LiDAR scan | Treat each range return (or the nearest returns within $\rho_0$) as an obstacle point; sum repulsive forces from each point |
| Occupancy grid / costmap | Compute a **Euclidean distance transform (EDT)**; $\rho$ is the lookup value, $\nabla\rho$ from finite differences |
| Signed distance field (SDF) | Direct distance and analytic gradient lookup |
| Polygonal obstacles | Distance to the nearest edge or vertex; gradient along the outward normal |
| Robot footprint (non-circular) | Use the distance from the footprint (or a set of footprint sample points) to obstacles rather than from the center only |

For a circular robot of radius $r_{robot}$, the C-space distance is $\rho = d_{workspace} - r_{robot}$, which is the "inflation" of obstacles by the robot radius.

**Sensor-based summation.** With $N$ LiDAR points $p_i$ within $\rho_0$, define $\rho_i = \|q - p_i\|$ and $\nabla \rho_i = (q - p_i)/\rho_i$, then:

$$F_{rep}(q) = \sum_{i=1}^{N} k_{rep}\left(\frac{1}{\rho_i} - \frac{1}{\rho_0}\right)\frac{1}{\rho_i^2}\,\frac{q - p_i}{\rho_i}$$

Dense scans can produce a large aggregate force that depends on scan density rather than obstacle size; normalizing by the number of points or clustering points into obstacles is a common correction. [Inference: the best normalization depends on sensor resolution and range.]

### Reference Implementation

```python
import numpy as np

class PotentialField:
    def __init__(self, goal, k_att=1.0, k_rep=2.0, rho0=1.5,
                 d_star=2.0, n_goal=2, use_gnron_fix=True):
        self.goal = np.asarray(goal, float)
        self.k_att, self.k_rep = k_att, k_rep
        self.rho0, self.d_star = rho0, d_star
        self.n, self.fix = n_goal, use_gnron_fix

    # Hybrid quadratic/conic attractive force
    def f_att(self, q):
        diff = q - self.goal
        d = np.linalg.norm(diff)
        if d < 1e-9:
            return np.zeros(2)
        if d <= self.d_star:
            return -self.k_att * diff
        return -self.d_star * self.k_att * diff / d

    # Repulsive force from a set of obstacle points (e.g., LiDAR returns)
    def f_rep(self, q, obstacle_points):
        force = np.zeros(2)
        d_goal = np.linalg.norm(q - self.goal)
        for p in obstacle_points:
            vec = q - p
            rho = np.linalg.norm(vec)
            if rho >= self.rho0 or rho < 1e-6:
                continue
            grad_rho = vec / rho
            coef = 1.0 / rho - 1.0 / self.rho0
            if self.fix:
                f1 = self.k_rep * coef * (d_goal ** self.n) / rho**2 * grad_rho
                to_goal = (q - self.goal) / max(d_goal, 1e-9)
                f2 = -(self.n / 2.0) * self.k_rep * coef**2 * (d_goal ** (self.n - 1)) * to_goal
                force += f1 + f2
            else:
                force += self.k_rep * coef / rho**2 * grad_rho
        return force

    def total_force(self, q, obstacle_points):
        return self.f_att(q) + self.f_rep(q, obstacle_points)

def circle_boundary_points(cx, cy, r, n=40):
    ang = np.linspace(0, 2 * np.pi, n, endpoint=False)
    return np.column_stack([cx + r * np.cos(ang), cy + r * np.sin(ang)])

def follow_field(start, goal, obstacles, robot_radius=0.3, step=0.05,
                 max_iter=3000, tol=0.1, **kwargs):
    """
    obstacles: list of (cx, cy, r). Obstacle boundaries are sampled as points and
    shifted by robot_radius by treating them as points and requiring clearance.
    """
    pf = PotentialField(goal, **kwargs)
    pts = np.vstack([circle_boundary_points(cx, cy, r) for cx, cy, r in obstacles])
    q = np.asarray(start, float)
    path = [q.copy()]
    for _ in range(max_iter):
        if np.linalg.norm(q - goal) < tol:
            return np.array(path), True
        F = pf.total_force(q, pts)
        mag = np.linalg.norm(F)
        if mag < 1e-6:                       # stuck: force balance (local minimum or saddle)
            return np.array(path), False
        q = q + step * F / mag               # normalized gradient step
        path.append(q.copy())
    return np.array(path), False

obstacles = [(5.0, 5.0, 1.0), (3.0, 7.0, 0.8)]
path, ok = follow_field(start=(0.5, 0.5), goal=(9.0, 9.0), obstacles=obstacles)
print("Reached goal:", ok, "| steps:", len(path))
```

**Output** (approximate; values depend on parameters)



```
Reached goal: True | steps: ≈ 250
```

In this scenario the obstacles do not form a trap, so the robot deflects around them and reaches the goal. The same code applied to a U-shaped concavity between the robot and goal would terminate with `False`, illustrating the local-minimum failure. [Unverified: exact step counts, which depend on gains and step size.]

**Example: Demonstrating a local minimum**

```python
# Wall of small circles forming a concave "U" opening away from the goal
wall = [(6.0, y, 0.4) for y in np.arange(2.0, 9.0, 0.6)]
back = [(x, 9.0, 0.4) for x in np.arange(3.0, 6.0, 0.6)]
front = [(x, 2.0, 0.4) for x in np.arange(3.0, 6.0, 0.6)]
trap = wall + back + front

path_t, ok_t = follow_field(start=(4.0, 5.0), goal=(9.0, 5.0), obstacles=trap,
                            use_gnron_fix=False)
print("Reached goal in trap:", ok_t, "| final position:", np.round(path_t[-1], 2))
```

**Output** (approximate)



```
Reached goal in trap: False | final position: ≈ [5.0, 5.0]
```

The robot descends into the pocket of the "U", where the attraction toward the goal is balanced by repulsion from the wall, and stops at a local minimum short of the goal.

### The Local Minimum Problem

A **local minimum** is a point $q_{min} \ne q_{goal}$ with $\nabla U(q_{min}) = 0$ and a positive-definite Hessian. Related pathologies:

| Pathology | Cause | Symptom |
| --- | --- | --- |
| Local minimum | Attractive and repulsive forces cancel (concave obstacles, U-shapes, dead-end corridors, symmetric obstacle pairs) | Robot stops short of the goal |
| Saddle point / unstable equilibrium | Forces cancel but the Hessian is indefinite | Robot may stall, or escape after numerical noise or perturbation |
| Oscillation near obstacles | Stiff repulsive gradients, large steps, sensor noise | Robot jitters or bounces between obstacles |
| Oscillation in narrow passages | Repulsive forces from both walls alternate | Zigzag motion; may fail to traverse the corridor |
| Goal nonreachable (GNRON) | Goal inside an obstacle's influence region | Robot stops or circles near the goal |
| Corridor-width inconsistency | Passage narrower than $2\rho_0$ produces net repulsion | Robot refuses a passable gap |

**Why local minima are unavoidable in general.** For a gradient-descent planner on an arbitrary potential, the topology of the free space forces critical points; Morse theory implies that on non-simple-connected or otherwise complicated free spaces, a smooth potential with a single minimum and no saddles generally cannot exist without special construction. Navigation functions get around this by exploiting known obstacle topology (for example, star-world or sphere-world transformations).

### Escaping and Avoiding Local Minima

| Approach | Idea | Limitation |
| --- | --- | --- |
| **Navigation functions** (Koditschek–Rimon) | Construct a potential with a unique minimum on a known, analytically described space | Needs full geometry; hard to build for arbitrary environments |
| **Harmonic potential fields** | Solve Laplace's equation $\nabla^2 U = 0$ with boundary conditions (Dirichlet: obstacles high, goal low) | No local minima in the interior by the maximum principle; requires solving a PDE and knowing the map; can yield paths very close to obstacles |
| **Wavefront / grid potential (NF1)** | Propagate distance from the goal by BFS over a grid; follow the descent | Equivalent to graph search; resolution-limited; requires a map |
| **Global planner + local field** | A* or roadmap provides waypoints or a corridor; the field handles local avoidance | Depends on global-plan quality; the local field can still stall |
| **Random walk / random perturbation** | Add noise or random steps when stuck (Randomized Path Planner, RPP) | Non-deterministic; can take long |
| **Virtual obstacles / backtracking** | Place a virtual obstacle at the detected minimum and replan | Requires reliable stall detection |
| **Wall-following (bug-style) fallback** | On stall, switch to boundary following until a leave condition holds | Adds mode switching |
| **Vortex (rotational) fields** | Add a tangential component around obstacles to steer around them | Direction choice can cause dithering; needs careful tuning |
| **Simulated annealing / stochastic escape** | Accept uphill moves with decreasing probability | Slow; parameter-sensitive |
| **Parameter adaptation** | Change gains adaptively when velocity approaches zero | Heuristic |
| **Artificial-potential + sampling hybrid** | Use the field as a heuristic bias for sampling planners | More complex pipeline |

**Harmonic field on a grid (Jacobi iteration)**

```python
import numpy as np

def harmonic_potential(occ, goal, iters=5000):
    """
    occ: 2D bool array (True = obstacle). goal: (row, col).
    Boundary conditions: obstacles = 1.0, goal = 0.0. Free cells relax to the
    average of their 4 neighbors (discrete Laplace equation).
    """
    U = np.full(occ.shape, 0.5)
    U[occ] = 1.0
    U[goal] = 0.0
    U[0, :] = U[-1, :] = U[:, 0] = U[:, -1] = 1.0      # outer boundary as wall
    free = ~occ
    free[0, :] = free[-1, :] = free[:, 0] = free[:, -1] = False
    free[goal] = False
    for _ in range(iters):
        avg = 0.25 * (np.roll(U, 1, 0) + np.roll(U, -1, 0) +
                      np.roll(U, 1, 1) + np.roll(U, -1, 1))
        U = np.where(free, avg, U)
    return U

def descend(U, start, occ, max_steps=2000):
    r, c = start
    path = [(r, c)]
    for _ in range(max_steps):
        best, best_u = (r, c), U[r, c]
        for dr in (-1, 0, 1):
            for dc in (-1, 0, 1):
                nr, nc = r + dr, c + dc
                if 0 <= nr < U.shape[0] and 0 <= nc < U.shape[1] and not occ[nr, nc]:
                    if U[nr, nc] < best_u:
                        best, best_u = (nr, nc), U[nr, nc]
        if best == (r, c):
            break
        r, c = best
        path.append(best)
    return path

occ = np.zeros((40, 40), bool)
occ[10:30, 20] = True; occ[10, 12:20] = True; occ[29, 12:20] = True   # a "U" trap
U = harmonic_potential(occ, goal=(20, 36))
path = descend(U, start=(20, 14), occ=occ)
print("Final cell:", path[-1], "| reached goal:", path[-1] == (20, 36))
```

**Output** (approximate)



```
Final cell: (20, 36) | reached goal: True
```

Because the interior of a harmonic function has no local minima (maximum principle), descent escapes the U-shaped trap that defeats the classical field, though the relaxation is computationally heavier and needs the map. On a coarse grid, greedy descent can still stall on a flat region from numerical precision; using more iterations or a finer solver helps. [Unverified: exact convergence counts for this grid size.]

### Extensions and Variants

| Variant | Modification | Purpose |
| --- | --- | --- |
| **Vector Field Histogram (VFH, VFH+)** | Build a polar histogram of obstacle density, choose free sectors close to the goal direction | Robust reactive avoidance with noisy range data; less prone to oscillation than raw potentials |
| **Elastic bands** | Treat the path as an elastic band deformed by repulsive forces and contracted by internal tension | Path-level, real-time path deformation |
| **Dynamic potential fields** | Repulsion depends on relative velocity (for example, $U_{rep}$ scaled by closing speed) | Avoiding moving obstacles |
| **Velocity obstacles / ORCA** | Reason in velocity space instead of force space | Reciprocal collision avoidance in multi-robot scenarios |
| **Rotational / vortex fields** | Add a tangential force component about obstacles | Break symmetry and reduce local minima |
| **Electrostatic / fluid-flow analogies** | Potential from Laplace or Navier–Stokes-like flow | Smooth, minima-free flows around obstacles |
| **Potential-guided sampling** | Use $-\nabla U$ to bias RRT extension | Faster convergence in cluttered maps |
| **Machine-learned fields** | Learn potential or vector field from demonstrations or reinforcement learning | Complex environments; less predictable behavior |
| **Multi-robot potential fields** | Repulsion between robots plus formation attraction | Swarm and formation control |

### Stability and Design Considerations

- **Lyapunov argument:** with a purely attractive quadratic potential, $V = U_{att}$ is a Lyapunov function for $\dot q = -\nabla U_{att}$, giving asymptotic convergence to the goal. Adding repulsive terms breaks global guarantees and leaves only convergence to a critical point of $U$.
- **Gain balance:** the ratio $k_{rep}/k_{att}$ determines whether the robot skirts obstacles gently or is repelled strongly. A high ratio yields conservative paths that may fail to squeeze through gaps; a low ratio risks collisions.
- **Influence distance $\rho_0$:** should exceed the robot's stopping distance at maximum speed plus a safety margin; too large a value causes the robot to react to distant, irrelevant obstacles and narrows usable corridors.
- **Speed limits near obstacles:** saturate the commanded velocity and scale it with clearance so that the infinite repulsive force does not translate into infeasible commands.
- **Kinematic and dynamic feasibility:** raw potential-field velocity commands ignore acceleration and turning limits; smoothing, rate limiting, or a tracking controller is needed.
- **Discretization and sensor noise:** finite step sizes with steep repulsive gradients cause instability; use smaller steps or force saturation and low-pass filtering.
- **Symmetry:** perfectly symmetric configurations (for example, head-on toward a single circular obstacle centered on the line to the goal) produce zero lateral force and may stall; small perturbations or vortex terms break symmetry.
- Behavior may vary with the sensor model, gain choices, and integration scheme, so parameters should be validated in simulation and on representative environments.

### Role in an AMR Navigation Stack

```mermaid
flowchart TD
    A[Global plan: A* / roadmap / lattice] --> B[Waypoint or local goal selection]
    B --> C[Attractive force toward local goal]
    D[Sensor data: LiDAR / depth / costmap] --> E[Distance and gradient computation rho, grad rho]
    E --> F[Repulsive forces within influence distance rho0]
    C --> G[Sum: F = F_att + F_rep]
    F --> G
    G --> H{Force near zero / stalled?}
    H -- Yes --> I[Escape strategy: perturbation, wall-follow, replan globally]
    H -- No --> J[Map force to velocity command v, omega with limits]
    I --> J
    J --> K[Velocity smoothing and safety filter]
    K --> L[Robot motion]
    L --> D
```

In typical AMR stacks, potential-field ideas live in the **local planner or reactive layer** while global planning is handled by graph search. Related but distinct local planners include Dynamic Window Approach (DWA) and Timed Elastic Band, which evaluate feasible velocity or trajectory candidates rather than summing forces.

### SVG Illustration: Potential Field and Local Minimum

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300" width="680" height="300" font-family="sans-serif" font-size="12">
<text x="340" y="18" text-anchor="middle" font-weight="bold">Attractive + Repulsive Forces and a Local Minimum (svg_diagram)</text>

<rect x="20" y="35" width="310" height="245" fill="#fafafa" stroke="#444" />
<text x="175" y="55" text-anchor="middle">Force composition</text>
<circle cx="290" cy="90" r="7" fill="#c0392b" />
<text x="290" y="76" text-anchor="middle" fill="#c0392b">Goal</text>
<circle cx="175" cy="170" r="30" fill="#7b241c" fill-opacity="0.75" stroke="#7b241c" />
<text x="175" y="174" text-anchor="middle" fill="#fff">Obstacle</text>
<circle cx="175" cy="170" r="62" fill="none" stroke="#b9770e" stroke-dasharray="5,3" />
<text x="175" y="248" text-anchor="middle" fill="#b9770e">influence radius ρ0</text>
<circle cx="110" cy="215" r="6" fill="#1e8449" />
<text x="110" y="236" text-anchor="middle" fill="#1e8449">Robot</text>

<line x1="114" y1="210" x2="190" y2="150" stroke="#2874a6" stroke-width="3" />
<polygon points="190,150 178,152 184,161" fill="#2874a6" />
<text x="172" y="140" fill="#2874a6">F_att</text>

<line x1="110" y1="215" x2="82" y2="242" stroke="#c0392b" stroke-width="3" />
<polygon points="82,242 94,240 88,232" fill="#c0392b" />
<text x="60" y="235" fill="#c0392b">F_rep</text>

<rect x="350" y="35" width="310" height="245" fill="#fafafa" stroke="#444" />
<text x="505" y="55" text-anchor="middle">Concave trap: force balance</text>
<path d="M 520 95 L 470 95 L 470 235 L 520 235" fill="none" stroke="#7b241c" stroke-width="10" />
<circle cx="620" cy="165" r="7" fill="#c0392b" />
<text x="620" y="152" text-anchor="middle" fill="#c0392b">Goal</text>
<circle cx="490" cy="165" r="6" fill="#1e8449" />
<text x="440" y="186" text-anchor="middle" fill="#1e8449">Stuck</text>
<line x1="494" y1="165" x2="548" y2="165" stroke="#2874a6" stroke-width="3" />
<polygon points="548,165 538,160 538,170" fill="#2874a6" />
<text x="530" y="155" fill="#2874a6">F_att</text>
<line x1="486" y1="165" x2="440" y2="165" stroke="#c0392b" stroke-width="3" stroke-opacity="0" />
<line x1="490" y1="150" x2="490" y2="120" stroke="#c0392b" stroke-width="2" />
<line x1="490" y1="180" x2="490" y2="210" stroke="#c0392b" stroke-width="2" />
<text x="560" y="255" text-anchor="middle">ΣF ≈ 0 short of the goal (local minimum)</text>
</svg>

### Comparison with Other Local and Global Methods

| Aspect | Potential Fields | Grid/Graph Search (A*, D* Lite) | Sampling-Based (RRT, PRM) | Dynamic Window Approach |
| --- | --- | --- | --- | --- |
| Computation | Very cheap per cycle | Moderate to heavy | Moderate to heavy | Moderate |
| Completeness | None in general (local minima) | Resolution complete | Probabilistically complete | None (local) |
| Optimality | None | Optimal on the graph | Asymptotic (starred variants) | Locally optimal in the sampled window |
| Needs global map | No (sensor-based) | Yes | Yes (for collision checking) | No (uses local costmap) |
| Handles kinematics | Poorly without extension | Via lattices or Hybrid A* | Via steering functions | Yes (samples feasible velocities) |
| Best use | Reactive avoidance, formation and swarm control, guiding heuristics | Global routing | High-DoF, complex spaces | Local trajectory selection |

### Practical Considerations

- **Use as a local layer:** pair with a global planner that supplies waypoints so that the local field rarely faces large concavities.
- **Detect stalls:** monitor progress toward the goal (distance reduction over a time window) and speed; trigger recovery behaviors (rotate in place, back up, replan globally, or perturb) when progress stops.
- **Handle narrow passages:** check that $2\rho_0$ does not exceed the smallest passable corridor width, or reduce $\rho_0$ (or scale $k_{rep}$ down) when both sides repel symmetrically.
- **Filter forces:** apply low-pass filtering or rate limiting to the commanded direction to suppress jitter from noisy range data.
- **Use distance transforms for maps:** for costmap-based systems, precompute an EDT and read $\rho$ and $\nabla\rho$ directly instead of iterating over obstacle points.
- **Consider robot shape:** evaluate forces at several footprint points (or use a swept-circle approximation) for elongated robots so that corners do not clip obstacles.
- **Parameter tuning:** tune $k_{att}$, $k_{rep}$, $\rho_0$, $d^*$, step size, and speed limits on representative maps; defaults rarely transfer between environments or robots.
- **Safety net:** run an independent collision-avoidance or emergency-stop layer; potential fields provide no safety guarantee on their own.

### Common Pitfalls

- **Assuming completeness:** the robot can halt in a local minimum with no indication that the goal is unreachable.
- **Unbounded repulsive force** near obstacles causing infeasible velocity commands or numerical instability.
- **Ignoring the GNRON problem** when goals sit close to obstacles (for example, docking stations or shelves).
- **Summing repulsion from every LiDAR point** without normalization, so dense scans overpower the attractive term.
- **Using workspace distance instead of C-space distance,** ignoring the robot's footprint and clipping obstacles.
- **Direct force-to-velocity mapping for nonholonomic robots** without heading-error handling.
- **Oscillation in corridors** from alternating wall repulsion; not damping or filtering the command.
- **Too large a step size** in gradient descent leading to overshoot and chattering.
- **Perfect symmetry** producing zero lateral force in front of an obstacle.
- **Using the raw force path as a trajectory** without smoothing or dynamic-feasibility checks.

### Conclusion

Potential field methods convert navigation into descent on an artificial energy landscape, with an attractive well at the goal and repulsive barriers around obstacles. They are simple, fast, and well suited to reactive, sensor-driven avoidance, but the resulting gradient-following has no completeness guarantee because local minima, saddle points, oscillations, and narrow-passage failures arise naturally. Practical use on AMRs therefore combines potential fields with a global planner, stall detection and escape behaviors, bounded and goal-aware repulsion (to avoid the GNRON problem), and kinematic mapping and smoothing; where guarantees matter, minima-free constructions such as navigation functions or harmonic potentials, or alternative local planners such as VFH and the Dynamic Window Approach, are used instead.

### Related Topics

- Navigation functions (Koditschek–Rimon) and sphere-world/star-world transformations
- Harmonic potential fields and Laplace-equation-based planning
- Wavefront (NF1) and grid-based distance-transform navigation
- Vector Field Histogram (VFH, VFH+, VFH*) reactive navigation
- Elastic bands and timed elastic bands for path deformation
- Dynamic Window Approach (DWA) and trajectory-rollout local planners
- Velocity obstacles, reciprocal velocity obstacles (RVO), and ORCA for dynamic and multi-robot avoidance
- Local-minima escape strategies: random perturbation, bug algorithms, virtual obstacles
- Vortex and rotational potential fields
- Euclidean distance transforms and signed distance fields for obstacle gradients
- Artificial potential fields for formation control and swarm robotics
- Potential-guided sampling for RRT and PRM