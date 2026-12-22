## Formation Control and Swarm Coordination


### Overview

**Formation control** drives a group of mobile agents (ground robots, drones, underwater vehicles, satellites, automated guided vehicles) to a prescribed geometric pattern and keeps it while the group moves. **Swarm coordination** is the broader problem of obtaining useful collective behavior from many, typically simple, agents using local sensing and communication: flocking, aggregation, coverage, collective transport, distributed task allocation, and density control.

Both rely on **distributed control**: each agent computes its action from its own state and information about nearby neighbors, with no central coordinator. The communication and sensing network is therefore part of the control problem: it decides which formations are achievable, how fast they are reached, and whether they survive delays, dropouts, and agent failures.

**Key Points**

- Formation control approaches are classified by the variables the agents sense or control: absolute positions, relative positions (displacements), inter-agent distances, bearings (directions), or angles. The choice determines the required sensing, whether a common reference frame is needed, and whether convergence is global or only local.
- **Rigidity theory** gives the graph conditions under which distance (or bearing) constraints determine a shape uniquely.
- Mobile robots with nonholonomic constraints (unicycles, cars) need modified laws, such as offset-point feedback linearization.
- Collision avoidance is layered on top of the formation law, commonly with potential fields, velocity obstacles, or control barrier functions.
- Swarm behaviors (flocking, coverage, rendezvous, task allocation) share tools with formation control: graph Laplacians, potential functions, and Lyapunov analysis.

---

### Foundations

#### Agent models

| Model | Equations | Typical use |
| --- | --- | --- |
| Single integrator | $\dot p_i=u_i$ | Kinematic abstraction for holonomic robots, drones with inner velocity loops |
| Double integrator | $\dot p_i=v_i,\ \dot v_i=u_i$ | Acceleration-controlled vehicles, force-driven agents |
| Unicycle | $\dot x=v\cos\theta,\ \dot y=v\sin\theta,\ \dot\theta=\omega$ | Differential-drive robots |
| Bicycle / car-like | Steering-angle kinematics | Road vehicles, AGVs with steering |
| General nonlinear | $\dot x_i=f_i(x_i,u_i)$ | Quadrotors, marine vessels, spacecraft |

#### Graphs

Let $\mathcal G=(\mathcal V,\mathcal E)$ describe which agents interact. The **graph Laplacian** $\mathcal L=\mathcal D-\mathcal A$ (degree matrix minus adjacency matrix) is positive semidefinite for undirected graphs, and its second-smallest eigenvalue $\lambda_2$ (algebraic connectivity) is positive exactly when the graph is connected. In formation problems the **sensing graph** (who can be measured) and the **communication graph** (who can exchange messages) may differ; many laws use only relative measurements and need no explicit communication.

#### Formation specification

A formation is specified by one of: desired positions $p_i^\ast$, desired offsets $\delta_i$ (so that $p_i-p_j=\delta_i-\delta_j$), desired distances $d_{ij}$, desired bearings $g^\ast_{ij}=(p_j-p_i)/\|p_j-p_i\|$, or desired angles. The remaining freedom (translation, rotation, scale) determines whether the formation is anchored by leaders or an absolute reference.

---

### Classes of Formation Control

```mermaid
flowchart TD
    F[Formation control] --> P[Position-based]
    F --> D[Displacement-based]
    F --> S[Distance-based]
    F --> B[Bearing-based]
    F --> A[Angle-based]
    F --> M[Architectural approaches]
    P --> P1[Global frame, absolute positions]
    D --> D1[Consensus on offset-corrected positions]
    S --> S1[Rigidity, gradient of edge potentials]
    B --> B1[Bearing rigidity, direction measurements]
    M --> M1[Leader-follower]
    M --> M2[Virtual structure]
    M --> M3[Behavior-based]
    M --> M4[Optimization / MPC-based]
```

| Class | Measured or exchanged | Common reference frame | Controlled quantity | Shape defined up to | Graph condition | Convergence |
| --- | --- | --- | --- | --- | --- | --- |
| Position-based | Own position in a global frame (GNSS, motion capture) | Global | $p_i-p_i^\ast$ | Nothing (absolute) | No interaction needed | Global exponential |
| Displacement-based | Relative positions with aligned orientation | Aligned axes | $(p_i-\delta_i)-(p_j-\delta_j)$ | Translation | Connected (undirected) or spanning tree (directed) | Global exponential |
| Distance-based | Relative positions or distances (local frames suffice) | None required | $\|p_i-p_j\|-d_{ij}$ | Translation and rotation (and possibly reflection) | Infinitesimally rigid | Local (almost global in special cases) |
| Bearing-based | Relative bearings | Aligned axes (or estimated relative orientation) | $g_{ij}-g_{ij}^\ast$ | Translation and scaling | Infinitesimally bearing rigid | Almost global |
| Angle-based | Angles between neighbor pairs | None | Interior angles | Translation, rotation, scaling | Angle-rigid | Local to almost global |

---

### Displacement-Based Formation Control

With single integrators $\dot p_i=u_i$ and desired offsets $\delta_i$, the **consensus-based law** is:

$$u_i=-\sum_{j\in\mathcal N_i}a_{ij}\Big[(p_i-\delta_i)-(p_j-\delta_j)\Big]$$

Defining $\tilde p_i=p_i-\delta_i$, the dynamics become $\dot{\tilde p}=-(\mathcal L\otimes I_d)\tilde p$, a consensus problem: for a connected undirected graph, $\tilde p_i\to\bar p$ (the average of the initial $\tilde p_i$), so $p_i-p_j\to\delta_i-\delta_j$ and the pattern is formed with its center fixed by the initial conditions. The convergence rate is $\lambda_2(\mathcal L)$ (algebraic connectivity).

**Formation maneuvering.** Adding a feedforward term gives time-varying formations and motion of the whole pattern with a leader velocity $v_0(t)$:

$$u_i=-\sum_ja_{ij}\Big[(p_i-\delta_i)-(p_j-\delta_j)\Big]-b_i\big(p_i-\delta_i-p_0\big)+v_0+\dot\delta_i$$

where $b_i>0$ marks agents that observe the leader (position $p_0$). If the leader reaches every follower through the graph, the followers track the moving formation.

**Double integrators** need damping (velocity feedback):

$$u_i=-\sum_ja_{ij}\Big[(p_i-\delta_i)-(p_j-\delta_j)+\gamma(v_i-v_j)\Big]$$

For undirected graphs any $\gamma>0$ gives convergence; for directed graphs the damping must be large enough relative to the imaginary parts of the Laplacian eigenvalues.

**Limitations.** Relative positions must be expressed in a common orientation (aligned axes), typically via compass, IMU plus magnetometer, or a shared orientation consensus. The pattern's absolute location is not controlled without an anchor.

---

### Distance-Based Formation Control and Rigidity

#### Rigidity theory in brief

A **framework** $(\mathcal G,p)$ is a graph with agent positions $p\in\mathbb R^{dn}$. A framework is **rigid** if the only continuous motions that preserve all edge lengths are rigid-body motions (translation, rotation). The **rigidity matrix** $R(p)\in\mathbb R^{|\mathcal E|\times dn}$ has, for edge $(i,j)$, a row with $(p_i-p_j)^T$ in the block of agent $i$ and $(p_j-p_i)^T$ in the block of agent $j$. The framework is **infinitesimally rigid** if

$$\mathrm{rank}\,R(p)=dn-\frac{d(d+1)}{2}$$

(that is, $2n-3$ in the plane and $3n-6$ in 3D when $n$ is large enough). A **minimally** infinitesimally rigid graph in the plane has exactly $2n-3$ edges; **Laman's condition** characterizes generically rigid planar graphs: $2n-3$ edges, and every subset of $k\ge2$ vertices spans at most $2k-3$ edges. Rigid graphs need about $2n$ (planar) or $3n$ (3D) links, so the required sensing grows only linearly in the number of agents.

#### Gradient control law

Define the edge error $e_{ij}=\|p_i-p_j\|^2-d_{ij}^2$ and the potential

$$V(p)=\tfrac14\sum_{(i,j)\in\mathcal E}e_{ij}^2$$

The gradient-descent law for single integrators is:

$$\dot p_i=u_i=\sum_{j\in\mathcal N_i}e_{ij}\,(p_j-p_i)\quad\Longleftrightarrow\quad\dot p=-R(p)^TR(p)\,\cdots\ \text{(gradient of }V)$$

Properties:

- It uses only relative position vectors $p_j-p_i$ and the desired distances; because the law is rotation-covariant, each agent can work in its own local frame (no global frame needed).
- The centroid of the group is invariant ($\sum_i\dot p_i=0$), since each edge contributes equal and opposite terms.
- If the target formation is infinitesimally rigid, it is **locally exponentially stable**: initial conditions near the target converge to it. Global convergence is generally not guaranteed; undesired equilibria exist, for example collinear configurations (typically unstable) and other realizations of the same distances (flips, flexes).

#### Directed and leader-based variants

Distance-based laws on directed graphs (e.g., each agent controls only a subset of its edges, as in "leader-first-follower" or persistent-graph structures) can reduce sensing and give stronger convergence for small formations (triangles), at the cost of dependence on specific graph structure. Moving a rigid formation requires a leader or a shared velocity reference added to the law.

---

### Bearing-Based Formation Control

With bearing measurements $g_{ij}=(p_j-p_i)/\|p_j-p_i\|$ (for example from cameras) and the projection operator $P(g)=I-gg^T$, the law is:

$$\dot p_i=-\sum_{j\in\mathcal N_i}P(g_{ij})\,g^\ast_{ij}$$

where $g^\ast_{ij}$ are the desired bearings. If the target is **infinitesimally bearing rigid**, the formation is determined up to translation and scale, and the law is almost globally convergent. The scale is not fixed by bearings alone, so at least two leaders (or one leader plus a distance) are needed to set the size and location; leaders can also steer the formation's scale for obstacle passing. Bearings are measured in a frame that must be aligned across agents, or relative orientations must be estimated.

---

### Nonholonomic Robots

A unicycle $\dot x=v\cos\theta,\ \dot y=v\sin\theta,\ \dot\theta=\omega$ cannot be stabilized to a point by smooth time-invariant state feedback (Brockett's condition), and it cannot move sideways. Common approaches:

**Offset-point feedback linearization.** Control the point $p=(x+\ell\cos\theta,\ y+\ell\sin\theta)$ at distance $\ell>0$ ahead of the axle center:

$$\dot p=\begin{bmatrix}\cos\theta&-\ell\sin\theta\\ \sin\theta&\ell\cos\theta\end{bmatrix}\begin{bmatrix}v\\ \omega\end{bmatrix}$$

The matrix has determinant $\ell\ne0$, so setting

$$v=\cos\theta\,u_x+\sin\theta\,u_y,\qquad\omega=\frac{-\sin\theta\,u_x+\cos\theta\,u_y}{\ell}$$

yields $\dot p=u$, a single integrator that any of the laws above can drive. The heading dynamics become an internal dynamic that stays bounded for bounded $u$; the formation is defined for the offset points rather than the axle centers.

**Leader-follower with separation-bearing control** ($l$-$\psi$): each follower regulates its distance $l$ and relative bearing $\psi$ to its leader; **$l$-$l$ control** regulates distances to two leaders. These designs use input-output linearization and are simple, but errors can propagate along the chain (see string stability below).

**Other options**: time-varying feedback and discontinuous controllers for pose stabilization, model predictive control with explicit kinematic constraints, and dynamic feedback linearization.

---

### Architectural Approaches

| Approach | Idea | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Leader-follower | Followers hold prescribed relation to a leader | Simple, easy to analyze, minimal communication | Leader is a single point of failure; error propagation; limited feedback to leader |
| Virtual structure | Formation treated as a rigid virtual body; each agent tracks its slot | Precise formation keeping, simple maneuvers | Needs shared reference of the virtual body, often centralized |
| Behavior-based | Weighted blend of behaviors (go to goal, avoid obstacles, keep formation) | Robust, easy to extend | Hard to prove stability; tuning |
| Consensus / graph-based | Laws derived from graph Laplacian or rigidity | Scalable, rigorous guarantees | Needs connectivity and sensing assumptions |
| Potential-field-based | Pairwise attractive/repulsive potentials | Intuitive, handles avoidance | Local minima, oscillation |
| Optimization / MPC-based | Formation and collision constraints solved over a horizon | Handles constraints and dynamics explicitly | Computation and communication load |

---

### Collision Avoidance and Safety

Formation laws alone do not prevent collisions during transients. Typical layers:

- **Artificial potential fields**: repulsive terms that grow as agents approach; simple but can create local minima and oscillations.
- **Velocity obstacles and reciprocal methods (e.g., ORCA)**: each agent picks a velocity outside the set that would lead to collision within a time horizon, with both agents sharing the avoidance effort; widely used for large robot fleets.
- **Control barrier functions (CBFs)**: define a safety function $h_{ij}=\|p_i-p_j\|^2-d_s^2$ (positive when separated by more than the safety distance $d_s$) and require $\dot h_{ij}\ge-\alpha h_{ij}$ with $\alpha>0$, which keeps $h_{ij}\ge0$ for all time if initially satisfied. For single integrators, $\dot h_{ij}=2(p_i-p_j)^T(u_i-u_j)$. If each agent enforces its half,

$$2(p_i-p_j)^T u_i\ \ge\ -\tfrac{\alpha}{2}h_{ij},$$

the sum of the two agents' constraints gives $\dot h_{ij}\ge-\alpha h_{ij}$ without coordination. Each agent solves a small quadratic program that minimally modifies its nominal command (the **safety filter**):

$$u_i=\arg\min_u\ \|u-u_i^{nom}\|^2\quad\text{s.t.}\quad a^Tu\ge b,\ \ a=2(p_i-p_j),\ b=-\tfrac\alpha2h_{ij}$$

With a single active constraint the solution is $u_i=u_i^{nom}+\max\!\big(0,\tfrac{b-a^Tu_i^{nom}}{a^Ta}\big)a$. For higher-order dynamics, higher-order CBFs are used.

- **Known issues**: symmetric head-on encounters can produce **deadlock** (agents stop), so tie-breaking rules, small perturbations, or priority schemes are used; communication delay and measurement noise require safety margins.

---

### Swarm Coordination

#### Flocking

The three classical rules (Reynolds) are **separation**, **alignment**, and **cohesion**. A standard control law for double integrators has three terms:

$$u_i=\underbrace{\sum_j\phi(\|q_j-q_i\|)\,n_{ij}}_{\text{gradient of pairwise potential: separation and cohesion}}+\underbrace{\sum_ja_{ij}(v_j-v_i)}_{\text{velocity alignment}}+\underbrace{f_i^{nav}}_{\text{navigational feedback to a goal}}$$

where $\phi$ is repulsive at short range and attractive at longer range up to the sensing radius, and $n_{ij}$ is the unit vector from $i$ to $j$. Without navigational feedback, the group aligns its velocities and settles into a lattice-like arrangement; with it, the group moves toward a goal. Neighbor sets change as agents move, so the analysis uses switching graphs and energy-like functions.

#### Heading alignment and phase synchronization models

- **Vicsek model**: each agent sets its heading to the average heading of its neighbors (plus noise), $\theta_i(t+1)=\langle\theta_j(t)\rangle_{j\in\mathcal N_i(t)}+\eta_i$; with sufficient density and low noise, the group aligns. Convergence relies on jointly connected neighbor graphs over time.
- **Kuramoto model**: coupled oscillators $\dot\theta_i=\omega_i+\frac KN\sum_j\sin(\theta_j-\theta_i)$ synchronize when the coupling $K$ exceeds a threshold related to the spread of natural frequencies; used for phase and timing coordination.

#### Rendezvous and aggregation

Agents gather at a common point using consensus laws on positions. With limited sensing range, connectivity-preserving modifications (weights that grow as a link nears its range limit) prevent the group from splitting.

#### Coverage control

For a region $Q$ with density $\phi(q)$ describing the importance of each location, the locational cost is

$$\mathcal H(p)=\sum_i\int_{V_i}\|q-p_i\|^2\phi(q)\,dq,$$

where $V_i$ is the Voronoi cell of agent $i$ (the points closer to $p_i$ than to any other agent). The gradient is $\partial\mathcal H/\partial p_i=2m_i(p_i-c_i)$ with $m_i$ the cell mass and $c_i$ its centroid, so the **Lloyd-type law** $u_i=-k(p_i-c_i)$ moves each agent toward its cell's centroid and converges to a centroidal Voronoi configuration. Computing a cell needs only neighbors' positions (Delaunay neighbors), which suits distributed implementation.

#### Task allocation and assignment

- **Formation assignment**: matching agents to formation slots to minimize total travel (an assignment problem solvable centrally by the Hungarian algorithm, or distributively by auction methods).
- **Task allocation**: market-based and auction methods, and consensus-based bundle algorithms where agents bid on tasks and agree on assignments through neighbor communication.
- **Role allocation** within formations (leader, follower, scout) with re-election when the leader fails.

#### Macroscopic and density-based swarm control

For very large swarms, agents are treated as a density over space or among discrete states; a designed Markov transition kernel (for example, Metropolis-Hastings style) with the desired distribution as its stationary distribution lets each agent move probabilistically using only local information while the swarm density converges to the target, without tracking individual agents.

---

### Communication, Sensing, and Network Effects

**Connectivity maintenance.** Range-limited links appear and disappear as agents move. Approaches: weights or potentials that become infinite as a link approaches its range limit (so existing links are never lost), distributed estimation of the algebraic connectivity $\lambda_2$ and gradient controllers that keep it above a threshold, and designing the formation so that its nominal graph is rigid and connected with margin.

**Communication delay.** For consensus-type formation laws with a uniform delay $\tau$ on an undirected graph, stability requires $\tau<\pi/(2\lambda_{max}(\mathcal L))$ (derived from the scalar delayed system $\dot z=-c\,z(t-\tau)$, stable if and only if $c\tau<\pi/2$, applied to the largest Laplacian eigenvalue). Dense graphs converge faster but tolerate less delay.

**Packet loss and intermittent links.** The graph becomes time-varying; convergence holds if the union of graphs over bounded time windows stays connected (uniform joint connectivity) and the gains are bounded. Holding the last received value (zero-order hold) or predicting neighbor motion with a model reduces the effect.

**Bandwidth and event-triggered communication.** Agents broadcast only when their state deviates from the last broadcast by a threshold, which cuts traffic; threshold design must exclude Zeno behavior and account for delay.

**Localization.** Relative positions come from onboard sensors (cameras, lidar, ultra-wideband ranging) or from broadcast absolute positions (GNSS with RTK, indoor positioning). Noise, bias, and latency enter the control law directly; rigidity-based laws are sensitive to distance-measurement bias, which causes a persistent deformation of the formation.

**Time synchronization and asynchrony.** Timestamps and common time bases (PTP, GNSS time) allow neighbor information to be aligned; asynchronous update variants of consensus and gradient laws tolerate bounded asynchrony.

**Network technologies.** Wi-Fi and mesh networks, mobile ad hoc networks (MANETs), 5G/private 5G, ultra-wideband radios, and DDS-based middleware (as in ROS 2) for multi-robot message exchange.

---

### Stability, Robustness, and Performance

- **Convergence analysis** uses Lyapunov functions: the disagreement energy $\tfrac12\tilde p^T(\mathcal L\otimes I)\tilde p$ for displacement-based laws, the edge-error potential $V$ for distance-based laws, and Lyapunov-Krasovskii functionals when delays are present.
- **Input-to-state stability** to disturbances (wind, wheel slip, measurement noise) bounds the formation error in terms of disturbance magnitude.
- **String stability** in chains (leader-follower platoons): spacing errors must not amplify along the chain, requiring $\|\Gamma(s)\|_\infty\le1$ for the transfer function $\Gamma$ of errors between consecutive agents.
- **Performance metrics**: formation error $\sum_{(i,j)\in\mathcal E}(\|p_i-p_j\|-d_{ij})^2$, convergence time, minimum inter-agent distance, control effort and energy, communication load per agent, and scalability with $n$.
- **Fault tolerance**: rigid graphs with redundant edges tolerate link or agent loss without losing shape uniqueness; leader failure requires re-election; resilient consensus variants reject values from faulty or malicious agents if the graph is sufficiently robust.

---

### Applications in CPS and Industry 4.0

- **Warehouse and factory logistics**: fleets of AGVs and autonomous mobile robots with decentralized traffic coordination and collision avoidance; convoy and platoon movement.
- **Cooperative transport and manipulation**: several robots carrying a large payload in a rigid arrangement.
- **Aerial inspection and mapping**: drone swarms covering plants, pipelines, wind farms, and construction sites with coverage control.
- **Agriculture and mining**: coordinated field machines and autonomous trucks.
- **Intelligent transportation**: truck and car platooning with vehicle-to-vehicle communication.
- **Marine and space**: autonomous underwater vehicles, surface vessels, and satellite formation flying.
- **Entertainment and sensing**: drone light shows, distributed sensor networks, perimeter surveillance.
- **Industrial requirements**: determinism, safety certification, and predictable fallback behavior usually place a separate safety layer (speed and separation monitoring, safety-rated stops) below the swarm logic.

---

### Software Architecture and Tools

```mermaid
flowchart LR
    S[Sensing and relative localization] --> E[State and neighbor estimation]
    E --> F[Formation / swarm controller]
    N[Neighbor messages] --> F
    F --> C[Collision-avoidance safety filter]
    C --> L[Low-level motion control]
    L --> R[Robot hardware]
    R --> S
    F --> N2[Broadcast state and intent]
```

- **Simulation**: Gazebo, Webots, NVIDIA Isaac Sim, ARGoS (swarm-oriented), and the Robotarium platform (Georgia Tech) with its simulator.
- **Middleware**: ROS 2 with DDS (namespaces per robot, quality-of-service settings for lossy links), OPC UA PubSub for industrial integration.
- **Optimization and control**: CasADi, CVXPY, OSQP (for CBF quadratic programs and MPC), SciPy.
- **Hardware testbeds**: Crazyflie/Crazyswarm for quadrotor swarms, Turtlebot-class ground robots, motion-capture arenas for ground truth.
- **Practices**: simulate with injected delay, loss, and sensing noise; log neighbor message ages; limit control update rates to the slowest relevant sensing or communication; test fault cases (agent dropout, link loss, leader failure).

---

### Example

#### 1. Distance-based formation of four agents (square with one diagonal)

A square formation of side 1 is rigid in the plane when one diagonal is added (5 edges, $2n-3=5$ for $n=4$). Agents run the gradient law from a perturbed initial configuration (a local result: convergence is guaranteed only near the target).

```python
import numpy as np

edges = [(0, 1), (1, 2), (2, 3), (3, 0), (0, 2)]
d = {(0, 1): 1.0, (1, 2): 1.0, (2, 3): 1.0, (3, 0): 1.0, (0, 2): np.sqrt(2.0)}
target = np.array([[0, 0], [1, 0], [1, 1], [0, 1]], float)

rng = np.random.default_rng(3)
p = 1.3 * target + 0.25 * rng.standard_normal((4, 2))   # scaled and perturbed start
centroid0 = p.mean(axis=0)

dt = 0.01
for _ in range(3000):
    dp = np.zeros_like(p)
    for (i, j) in edges:
        e = np.sum((p[i] - p[j]) ** 2) - d[(i, j)] ** 2     # edge error
        dp[i] += e * (p[j] - p[i])
        dp[j] += e * (p[i] - p[j])
    p += dt * dp                                            # forward Euler

lengths = [np.linalg.norm(p[i] - p[j]) for (i, j) in edges]
print("edge lengths :", np.round(lengths, 5))
print("max edge error:", max(abs(L - d[e]) for L, e in zip(lengths, edges)))
print("centroid shift:", np.linalg.norm(p.mean(axis=0) - centroid0))
```

**Output**

The five edge lengths converge to approximately 1, 1, 1, 1, and 1.41421, with a maximum edge error that is very small (on the order of $10^{-6}$ or less after the simulated time), and the centroid shift is at floating-point level because the law preserves the centroid. The final positions are a rotated and translated copy of the square. Because the law is only locally convergent, a different random seed or a much larger perturbation can end in a different realization of the same edge lengths (a flipped configuration); results will vary with initial conditions.

#### 2. Control-barrier-function safety filter for two agents

Two single-integrator agents swap positions with a safety distance of $0.5$; each agent applies the closed-form safety filter with its half of the barrier constraint. A small lateral offset avoids the symmetric head-on deadlock.

```python
import numpy as np

ds, alpha, k, dt = 0.5, 2.0, 1.0, 0.01
p = np.array([[-2.0, 0.05], [2.0, -0.05]])
goal = np.array([[2.0, 0.0], [-2.0, 0.0]])

def filtered(i, j, u_nom):
    diff = p[i] - p[j]
    h = diff @ diff - ds**2
    a = 2.0 * diff
    b = -0.5 * alpha * h
    viol = b - a @ u_nom
    return u_nom + (max(0.0, viol) / (a @ a)) * a

min_dist = np.inf
for _ in range(2000):
    u_nom = k * (goal - p)
    u_nom = np.clip(u_nom, -1.0, 1.0)
    u = np.vstack([filtered(0, 1, u_nom[0]), filtered(1, 0, u_nom[1])])
    p = p + dt * u
    min_dist = min(min_dist, np.linalg.norm(p[0] - p[1]))

print("minimum separation:", min_dist)
print("final positions   :", np.round(p, 3))
```

**Output**

The minimum separation stays at or very near the safety distance $0.5$ (a tiny violation is possible from the forward-Euler discretization of a continuous-time guarantee), and the agents slide around each other and move toward their goals; they may still be approaching the goals at the end of the simulated time because the filter slows them near the other agent. With exactly symmetric starting positions the agents would stop at the barrier boundary (deadlock), which is why a perturbation or tie-breaking rule is used. Exact numbers depend on the gains and the step size.

---

### Design Workflow

1. **Specify the mission**: formation shape and size, maneuvers, environment, number of agents, safety distance.
2. **Choose the formation class** from the sensing available (global positioning, relative positions, distances, bearings) and the frame assumptions.
3. **Design the graph**: rigid or connected, with redundancy for failures; check the sensing range and the number of links per agent.
4. **Select the agent model and low-level control**: use offset-point linearization or dedicated pose controllers for nonholonomic robots; ensure the inner velocity loop is fast relative to the formation loop.
5. **Design the formation law and gains**: displacement, distance, or bearing law; add leader velocity feedforward for maneuvers; use damping for second-order agents.
6. **Add safety**: collision avoidance filter, obstacle avoidance, speed limits, and tie-breaking rules for deadlock.
7. **Account for network effects**: delay margin from the largest Laplacian eigenvalue, tolerance to intermittent links, update rates, event-triggered broadcasting.
8. **Allocate roles and slots**: assignment of agents to formation positions, leader election and recovery.
9. **Validate** in simulation with realistic sensing noise and communication, then on a small hardware testbed, then scale up.
10. **Define degraded modes**: behavior on link loss, agent failure, localization loss (stop, hold position, return).

**Common Pitfalls**

- Assuming global convergence for distance-based laws, which are generally only local.
- Using a non-rigid graph (too few links) and obtaining a family of shapes rather than the intended one.
- Ignoring the common-orientation requirement in displacement-based and bearing-based laws.
- Treating nonholonomic robots as holonomic and commanding sideways motion.
- Selecting high gains for faster convergence without checking delay and actuator limits.
- Ignoring neighbor-set switching due to limited range, causing loss of connectivity.
- Relying on potential fields alone for safety (local minima and transient collisions).
- Neglecting sensor bias, which deforms distance-based formations.
- Designing without a plan for leader failure or lost communication.
- Scaling up from a few agents to many without checking communication load, collision-avoidance computation, and deadlock behavior.

---

### Conclusion

Formation control and swarm coordination turn local interaction rules into coherent collective behavior. Displacement-based laws reduce formation keeping to consensus with global convergence but need aligned frames; distance-based laws need only relative measurements and rely on rigidity, but converge locally; bearing-based laws suit camera sensing and set shape up to scale. Practical systems layer these laws over nonholonomic motion handling, collision-avoidance filters, role allocation, and a communication design that tolerates delay, intermittent links, and failures. For industrial CPS, the combination of scalable decentralized logic, quantified delay and connectivity margins, and an independent safety layer determines whether swarm coordination can be deployed reliably.

**Related Topics**

- Rigidity theory: generic rigidity, Laman graphs, and persistence for directed sensing
- Control barrier functions and safe multi-robot navigation (including high-order CBFs)
- Reciprocal collision avoidance (ORCA) and velocity-obstacle methods
- Voronoi-based coverage control and persistent surveillance
- Consensus-based bundle algorithms and market-based task allocation
- Connectivity-maintenance control and algebraic connectivity estimation
- Cooperative transport and multi-robot manipulation
- Aerial swarms: quadrotor formation control and inner-loop design
- Satellite formation flying and relative orbital dynamics
- Swarm robotics middleware, simulation, and testbeds (ROS 2, ARGoS, Crazyswarm)