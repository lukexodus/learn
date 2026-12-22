## Multibody Dynamics Simulation


### Overview

**Multibody dynamics (MBD)** is the computational study of systems made of interconnected rigid and/or flexible bodies that undergo large translational and rotational motion. The bodies are connected by joints, springs, dampers, actuators, and contacts. An MBD simulator forms and solves the equations of motion to predict positions, velocities, accelerations, and internal reaction forces over time.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, MBD is the mechanical backbone of many physical models:

- Industrial robots, cobots, and delta/SCARA manipulators
- AGVs/AMRs, cranes, and gantries
- CNC machines, press lines, and packaging machinery
- Conveyor and sorting mechanisms
- Wind turbine drivetrains and vehicle suspensions
- Exoskeletons and test rigs

Typical uses in a CPS workflow:

- **Design verification**: reachability, cycle time, loads, and collision checking before commissioning.
- **Virtual commissioning**: the mechanical model is coupled to PLC or robot controller code.
- **Hardware-in-the-loop (HIL)** and **software-in-the-loop (SIL)** testing.
- **Digital twins**: model-based monitoring, parameter identification, and predictive maintenance.
- **Co-simulation** with actuator, hydraulic, thermal, and control models.

**Key Points**

- A mechanical system is described by **generalized coordinates** $q$. The coordinate choice (minimal or redundant) drives the equation type: ODEs or differential-algebraic equations (DAEs).
- Joints impose **constraint equations** $\Phi(q,t)=0$. Handling them correctly is the central numerical difficulty of MBD.
- Efficient algorithms for tree-structured systems (RNEA, CRBA, ABA) provide $O(n)$ to $O(n^2)$ cost, which is what makes real-time and HIL use practical.
- Contact and friction introduce non-smooth dynamics that need dedicated models (compliant or complementarity-based).
- Flexible components are included through model reduction (floating frame of reference, component mode synthesis) or finite elements (ANCF, geometrically exact beams).
- Coupling to controllers and other physics domains is done through co-simulation. The choice of coupling variables and step size strongly affects stability and accuracy.

### Rigid Body Kinematics

#### Position and Orientation

A rigid body's configuration is its position vector $\mathbf r\in\mathbb R^3$ and an orientation in $SO(3)$. Common orientation parameterizations:

| Parameterization | Variables | Singularity | Constraints | Notes |
| --- | --- | --- | --- | --- |
| Rotation matrix $R$ | 9 | None | $R^\top R = I$, $\det R = 1$ | Redundant; used by many modern libraries |
| Euler / Cardan angles | 3 | Yes (gimbal lock) | None | Minimal but singular; convenient for planar or small-range motion |
| Unit quaternion $\mathbf p$ | 4 | None (double cover) | $\|\mathbf p\| = 1$ | Compact, efficient, good for integration |
| Axis-angle / rotation vector | 3 | At $\pi$ rotation (parameter dependent) | None | Used for incremental updates |
| Euler parameters | 4 | None | $\|\mathbf p\|=1$ | Same as unit quaternion |

#### Angular Velocity

The body-frame angular velocity $\boldsymbol\omega$ relates to the rotation matrix and the quaternion as:

$$\dot R = R\,\hat{\boldsymbol\omega}, \qquad \dot{\mathbf p} = \tfrac12\,\mathbf p\otimes\begin{bmatrix}0\\ \boldsymbol\omega\end{bmatrix}$$

Here $\hat{\boldsymbol\omega}$ is the skew-symmetric matrix of $\boldsymbol\omega$ and $\otimes$ is quaternion multiplication. Numerical integration must preserve $R^\top R=I$ or $\|\mathbf p\|=1$, either through renormalization after each step or through Lie-group integrators that update orientation by exponential maps.

#### Coordinate Choices

- **Minimal (joint/relative) coordinates**: one coordinate per degree of freedom. This gives ODEs for open-chain (tree) systems, and the resulting equations are small but dense and often complicated to derive by hand.
- **Maximal (absolute/Cartesian) coordinates**: 6 (or 7 with quaternions) per body, with joints expressed as algebraic constraints. This gives sparse, easily generated equations but a DAE system.
- **Relative-coordinate recursive formulations**: minimal coordinates computed through recursive spatial algebra. They are widely used in robotics.

### Equations of Motion

#### Single Rigid Body (Newton-Euler)

With force $\mathbf F$ and torque $\boldsymbol\tau$ (body frame, about the center of mass), mass $m$, and inertia tensor $J$:

$$m\,\ddot{\mathbf r} = \mathbf F, \qquad J\,\dot{\boldsymbol\omega} + \boldsymbol\omega\times J\boldsymbol\omega = \boldsymbol\tau$$

The term $\boldsymbol\omega\times J\boldsymbol\omega$ is the gyroscopic coupling. It is the source of effects such as precession and the intermediate-axis instability of a spinning body.

#### Lagrange Formulation (Minimal Coordinates)

With kinetic energy $T(q,\dot q)$, potential energy $V(q)$, and generalized non-conservative forces $Q$:

$$\frac{d}{dt}\frac{\partial T}{\partial\dot q}-\frac{\partial T}{\partial q}+\frac{\partial V}{\partial q}=Q$$

This yields the **manipulator equation**:

$$M(q)\ddot q + C(q,\dot q)\dot q + g(q) = \tau$$

- $M(q)$: symmetric positive-definite mass matrix
- $C(q,\dot q)\dot q$: Coriolis and centrifugal terms
- $g(q)$: gravity vector
- $\tau$: actuator and external generalized forces

#### Constrained Formulation (Redundant Coordinates)

For $n$ coordinates and $m$ holonomic constraints $\Phi(q,t)=0$, the Lagrange multiplier form is:

$$M(q)\ddot q + \Phi_q^\top\lambda = Q(q,\dot q,t), \qquad \Phi(q,t)=0$$

Here $\Phi_q=\partial\Phi/\partial q$ is the constraint Jacobian and $\lambda$ are the Lagrange multipliers. The multipliers are physically the joint reaction forces, mapped through $\Phi_q^\top$.

Differentiating the constraints twice with respect to time gives the acceleration-level constraint:

$$\Phi_q\,\ddot q = \gamma(q,\dot q,t) := -\dot\Phi_q\dot q - 2\Phi_{qt}\dot q - \Phi_{tt}$$

Combining it with the dynamics yields a linear **augmented (KKT) system** that is solved for $\ddot q$ and $\lambda$ at each evaluation:

$$\begin{bmatrix} M & \Phi_q^\top \\ \Phi_q & 0 \end{bmatrix}\begin{bmatrix}\ddot q\\ \lambda\end{bmatrix}=\begin{bmatrix} Q\\ \gamma\end{bmatrix}$$

The matrix is nonsingular when $M$ is positive definite on the null space of $\Phi_q$ and $\Phi_q$ has full row rank. Rank loss occurs at **kinematic singularities** and with **redundant constraints**.

#### Mobility (Degrees of Freedom)

For a planar mechanism with $N$ bodies (including ground), $j_1$ one-DOF joints, and $j_2$ two-DOF joints, the Gruebler count is:

$$\text{DOF} = 3(N-1) - 2j_1 - j_2$$

For spatial mechanisms, the Kutzbach-Gruebler count is:

$$\text{DOF} = 6(N-1) - \sum_{i}(6 - f_i)$$

where $f_i$ is the DOF of joint $i$. Example: a planar four-bar linkage has $N=4$, $j_1=4$, so $\text{DOF}=3\cdot3-8=1$. These counts can fail for special geometries (overconstrained mechanisms), so the numerical rank of $\Phi_q$ should be checked.

### Formulation Families

| Formulation | Coordinates | Result | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Lagrange (minimal) | Joint coordinates | ODE | Small system; no constraint drift | Symbolic derivation grows quickly with complexity |
| Lagrange multipliers (Cartesian) | Absolute | Index-3 DAE | Easy automatic assembly; sparse; handles closed loops | Needs DAE solver or index reduction; constraint drift |
| Kane's method | Generalized speeds | ODE | Avoids constraint forces; efficient for symbolic code | Setup requires care with partial velocities |
| Recursive Newton-Euler / Articulated Body | Relative coordinates | ODE (tree) | $O(n)$ cost; ideal for real time | Closed loops require cut-joint constraints |
| Natural coordinates | Points and unit vectors | DAE | Constant mass matrix, simple constraint terms | More coordinates, more constraints |
| ANCF (flexible) | Absolute nodal | DAE/ODE | Constant mass matrix for large deformation | High computational cost, stiffness |

### Efficient Rigid-Body Algorithms

For a kinematic tree of $n$ joints (spatial vector algebra, following Featherstone's formulation):

| Algorithm | Computes | Typical complexity |
| --- | --- | --- |
| **RNEA** (Recursive Newton-Euler) | Inverse dynamics $\tau = \mathrm{ID}(q,\dot q,\ddot q)$ | $O(n)$ |
| **CRBA** (Composite Rigid Body) | Mass matrix $M(q)$ | $O(n^2)$ for tree structures with typical branching |
| **ABA** (Articulated Body) | Forward dynamics $\ddot q = \mathrm{FD}(q,\dot q,\tau)$ | $O(n)$ |
| Mass-matrix factorization | Forward dynamics via $M\ddot q = \tau - h$ | $O(n^3)$ naive, lower with sparsity-exploiting factorization |

Defining the bias force $h(q,\dot q)=C\dot q+g$, the relationships are:

$$\tau = M\ddot q + h, \qquad \ddot q = M^{-1}(\tau - h)$$

RNEA with $\ddot q=0$ yields $h$. RNEA with $\ddot q = 0$, $\dot q = 0$, and gravity on yields $g(q)$.

**Parameter identification.** The rigid-body dynamics are linear in the inertial parameters $\pi$ (masses, first moments, inertia entries):

$$\tau = Y(q,\dot q,\ddot q)\,\pi$$

where $Y$ is the regressor matrix. Least-squares fits on measured joint torques and motions identify the base parameters, a common digital-twin calibration step. Only combinations of $\pi$ that affect the dynamics (the base parameters) are identifiable.

### Differential-Algebraic Equation Issues and Constraint Handling

The Lagrange-multiplier form is an **index-3** DAE (Hessenberg form), meaning three differentiations of the constraints are needed to obtain an ODE for all unknowns. Index-3 problems are numerically ill-conditioned for naive implicit solvers, so approaches are used to lower the index or control violations.

| Technique | Idea | Remarks |
| --- | --- | --- |
| **Direct index-3 solution** | Implicit solver (BDF, Radau IIA, generalized-$\alpha$) applied to the full system | Needs scaling of variables and careful error control of $\lambda$ |
| **Acceleration-level (index-1)** | Replace $\Phi=0$ by $\Phi_q\ddot q=\gamma$ | Cheap and simple; **position/velocity constraint drift accumulates** |
| **Baumgarte stabilization** | Enforce $\ddot\Phi + 2\alpha\dot\Phi + \beta^2\Phi = 0$ | Easy; parameters $\alpha,\beta$ are problem-dependent and can induce stiffness; not energy-preserving in general |
| **Coordinate projection** | After each step, project $q$ and $\dot q$ onto $\Phi=0$ and $\Phi_q\dot q=0$ | Simple and robust; can disturb energy slightly |
| **Stabilized index-2 (GGL)** | Enforce $\Phi=0$ and the velocity constraint through an additional multiplier $\mu$ | Gear-Gupta-Leimkuhler form; yields an index-2 DAE satisfying both position and velocity constraints |
| **Coordinate partitioning / null-space** | Split coordinates into independent and dependent sets, or use a null-space basis of $\Phi_q$ | Yields an ODE in independent coordinates; the partition can change during a run |

The **GGL formulation** reads:

$$\dot q = v + \Phi_q^\top\mu,\qquad M\dot v + \Phi_q^\top\lambda = Q,\qquad \Phi(q,t)=0,\qquad \Phi_q v + \Phi_t = 0$$

### Numerical Integration

| Method | Class | Use in MBD |
| --- | --- | --- |
| Explicit Runge-Kutta (RK4, DOPRI/DOP853) | Explicit | Non-stiff ODE models (minimal coordinates, tree robots); fixed-step RK4 common in real time |
| BDF (variable order, e.g. DASSL/IDA type) | Implicit multistep | Stiff and DAE systems; good for large industrial models |
| Radau IIA | Implicit RK | Stiff ODEs and index-1/2 DAEs; high accuracy |
| **Generalized-$\alpha$** (Chung-Hulbert) | Implicit one-step | Standard in structural and flexible MBD; controllable numerical damping of high-frequency modes |
| Newmark / HHT-$\alpha$ | Implicit one-step | Structural dynamics lineage |
| **Lie-group integrators** | One-step on $SO(3)$/$SE(3)$ | Preserve rotation structure without renormalization |
| **Variational / symplectic integrators** | Geometric | Good long-time energy and momentum behavior for conservative systems |
| Moreau time-stepping | Non-smooth | Contact and friction with impacts |

**Practical points**

- Gyroscopic and stiff components (flexible modes, stiff contacts, high-gain drives) often require implicit methods.
- Fixed-step integration is common in real-time and HIL systems because execution time per step must be bounded. Step size is then chosen against the fastest relevant dynamics. [Inference] Control-loop rates around 1 kHz are common for robot joint control, with plant integration steps equal or smaller.
- Error control for DAEs should include the multipliers $\lambda$ and algebraic variables, not only the differential states.

### Contact and Friction

#### Compliant (Penalty) Contact

Contact is modeled through a nonlinear spring-damper acting on penetration $\delta>0$ and penetration rate $\dot\delta$. A Hertz-type form with Hunt-Crossley-style damping is:

$$F_n = k\,\delta^{n} + c\,\delta^{n}\dot\delta, \qquad n=\tfrac32\ \text{(Hertz, sphere-plane)}$$

- Simple, smooth, and compatible with standard ODE solvers.
- Stiff for realistic stiffness values, forcing small steps or implicit integration.
- Parameters ($k$, $c$) are often tuned rather than directly measured.

#### Friction

- **Coulomb friction**: $\|\mathbf F_t\|\le\mu F_n$, with $\mathbf F_t$ opposing sliding velocity.
- **Stribeck-type models** capture the velocity-dependent friction drop near zero speed.
- **Regularized models** (e.g. $\tanh$ smoothing, bristle/LuGre-type dynamic friction) avoid the discontinuity at zero velocity, at the cost of added states or stiffness.

#### Non-smooth (Complementarity) Contact

Rigid contact with normal gap $g_n\ge0$ and contact force $\lambda_n\ge0$ satisfies the complementarity condition:

$$0\le\lambda_n \;\perp\; g_n\ge 0$$

with the friction cone $\|\boldsymbol\lambda_t\|\le\mu\lambda_n$. Impacts are handled with a restitution law, for example Newton's law $v_n^+=-e\,v_n^-$. **Time-stepping schemes** (Moreau-Jean) solve a linear or nonlinear complementarity problem (LCP/NCP) or a cone-constrained optimization problem each step, with impulses rather than forces. They are robust for many contacts and large steps but give only first-order accuracy in general, and the friction cone is sometimes approximated by a polyhedral cone, which introduces anisotropy.

### Flexible Bodies

| Approach | Description | Typical use |
| --- | --- | --- |
| **Floating frame of reference (FFR)** | Body motion = rigid reference frame motion + small elastic deformation expressed in modal coordinates $\eta$ | Linear-elastic components with large rigid motion (links, shafts, frames) |
| **Component mode synthesis (Craig-Bampton)** | Finite-element model reduced to boundary DOFs plus fixed-interface modes | Importing FE models into MBD |
| **Absolute nodal coordinate formulation (ANCF)** | Nodal positions and slopes as coordinates; constant mass matrix; handles large deformation | Cables, belts, highly flexible beams |
| **Geometrically exact beams / rods** | Cosserat-type beam with finite rotations | Slender flexible members, soft robots |

In FFR, a point on a flexible body is located by:

$$\mathbf r = \mathbf r_o + A\left(\mathbf u_0 + \Phi\,\boldsymbol\eta\right)$$

where $\mathbf r_o$ and $A$ are the reference frame origin and rotation, $\mathbf u_0$ is the undeformed position, $\Phi$ is the modal matrix, and $\boldsymbol\eta$ are the modal coordinates. Flexible modes add high-frequency dynamics, so step sizes and solver choice must account for them.

### Simulation Workflow

```mermaid
flowchart TD
    A["System definition: bodies, joints, actuators, sensors"] --> B["Model data: CAD geometry, mass, inertia, CoM, joint limits"]
    B --> C["Choose formulation: minimal ODE or constrained DAE"]
    C --> D["Add force elements: gravity, springs, dampers, friction, contact"]
    D --> E["Add actuators and drives: motor, gearbox, hydraulic cylinder"]
    E --> F["Kinematic checks: DOF, singularities, rank of constraint Jacobian"]
    F --> G["Select solver: step size, tolerances, constraint handling"]
    G --> H["Run simulation"]
    H --> I{"Validation: energy, constraint drift, convergence, measured data"}
    I -->|Fail| J["Revise model, parameters, solver settings"]
    J --> C
    I -->|Pass| K["Deploy: controller co-simulation, HIL, or digital twin"]
```

### Worked Examples

#### Example 1: Planar Pendulum as a Constrained DAE

A point mass $m$ at Cartesian position $(x,y)$ is held at distance $L$ from the origin. Using the redundant coordinates $q=(x,y)^\top$ and the constraint:

$$\Phi(q)=\tfrac12\left(x^2+y^2-L^2\right)=0, \qquad \Phi_q=\begin{bmatrix}x & y\end{bmatrix}$$

Differentiating twice gives:

$$\dot\Phi = x\dot x + y\dot y,\qquad \ddot\Phi = x\ddot x+y\ddot y+\dot x^2+\dot y^2 = 0 \;\Rightarrow\; \gamma = -(\dot x^2+\dot y^2)$$

The augmented system with gravity $Q=(0,-mg)^\top$ is:

$$\begin{bmatrix} m&0&x\\0&m&y\\x&y&0\end{bmatrix}\begin{bmatrix}\ddot x\\\ddot y\\\lambda\end{bmatrix}=\begin{bmatrix}0\\-mg\\\gamma\end{bmatrix}$$

The multiplier $\lambda$ is the rod force divided by $L$, so the rod tension magnitude is $|\lambda|\,L$. With Baumgarte stabilization, the last row's right-hand side becomes $\gamma-2\alpha\dot\Phi-\beta^2\Phi$.

```python
import numpy as np
from scipy.integrate import solve_ivp

m, L, g = 1.0, 1.0, 9.81
alpha, beta = 10.0, 10.0          # Baumgarte parameters (problem dependent)

def rhs(t, s):
    x, y, vx, vy = s
    Phi    = 0.5 * (x*x + y*y - L*L)
    dPhi   = x*vx + y*vy
    gamma  = -(vx*vx + vy*vy)
    K = np.array([[m,   0.0, x],
                  [0.0, m,   y],
                  [x,   y,   0.0]])
    b = np.array([0.0, -m*g, gamma - 2*alpha*dPhi - beta**2*Phi])
    ax, ay, lam = np.linalg.solve(K, b)
    return [vx, vy, ax, ay]

th0 = np.pi / 3                                   # initial angle from the downward vertical
s0 = [L*np.sin(th0), -L*np.cos(th0), 0.0, 0.0]
t_eval = np.linspace(0.0, 20.0, 2001)

sol = solve_ivp(rhs, (0.0, 20.0), s0, method="DOP853",
                rtol=1e-10, atol=1e-12, t_eval=t_eval)

x, y, vx, vy = sol.y
E = 0.5*m*(vx**2 + vy**2) + m*g*y                 # total mechanical energy
print(f"max |Phi|          = {np.max(np.abs(0.5*(x**2 + y**2 - L**2))):.2e}")
print(f"max relative dE/E0 = {np.max(np.abs(E - E[0]) / abs(E[0])):.2e}")
```

**Output**

The script prints the maximum constraint violation and the maximum relative energy drift over 20 s. With these tolerances both are expected to be small (well below 1% of the scale of the problem), but the exact values depend on the solver version, tolerances, and Baumgarte parameters. Setting $\alpha=\beta=0$ (pure acceleration-level enforcement) typically lets the constraint violation grow over time, which illustrates why drift control matters.

#### Example 2: Two-Link Planar Manipulator with Computed-Torque Control (Sampled-Data Loop)

Joint angles $q_1, q_2$ are measured from the horizontal (base) axis and the first link respectively, with gravity along $-y$. Link $i$ has mass $m_i$, length $l_i$, center-of-mass distance $l_{ci}$, and inertia $I_i$ about its center of mass.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 320" width="600" height="320" role="img" aria-labelledby="armTitle">
<title id="armTitle">Two-Link Planar Manipulator (svg_diagram)</title>
<g fill="none" stroke="currentColor" stroke-width="2" font-family="sans-serif">
<text x="300" y="22" text-anchor="middle" fill="currentColor" stroke="none" font-size="15" font-weight="bold">Two-Link Planar Manipulator (svg_diagram)</text>
<line x1="60" y1="256" x2="180" y2="256" />
<line x1="75" y1="256" x2="65" y2="268" stroke-width="1" />
<line x1="95" y1="256" x2="85" y2="268" stroke-width="1" />
<line x1="115" y1="256" x2="105" y2="268" stroke-width="1" />
<line x1="135" y1="256" x2="125" y2="268" stroke-width="1" />
<line x1="155" y1="256" x2="145" y2="268" stroke-width="1" />
<line x1="175" y1="256" x2="165" y2="268" stroke-width="1" />
<line x1="120" y1="250" x2="260" y2="200" stroke-width="5" />
<line x1="260" y1="200" x2="370" y2="100" stroke-width="5" />
<circle cx="120" cy="250" r="7" fill="currentColor" />
<circle cx="260" cy="200" r="7" fill="currentColor" />
<circle cx="370" cy="100" r="6" />
<line x1="120" y1="250" x2="230" y2="250" stroke-dasharray="5,4" stroke-width="1" />
<line x1="260" y1="200" x2="335" y2="173" stroke-dasharray="5,4" stroke-width="1" />
<path d="M160 250 A40 40 0 0 0 157.6 236.6" stroke-width="1.5" />
<path d="M302.3 184.9 A45 45 0 0 0 293.3 169.7" stroke-width="1.5" />
<text x="168" y="246" fill="currentColor" stroke="none" font-size="13">q1</text>
<text x="308" y="174" fill="currentColor" stroke="none" font-size="13">q2</text>
<text x="88" y="244" text-anchor="end" fill="currentColor" stroke="none" font-size="13">tau1</text>
<text x="262" y="224" fill="currentColor" stroke="none" font-size="13">tau2</text>
<text x="170" y="214" fill="currentColor" stroke="none" font-size="13">m1, l1</text>
<text x="322" y="156" fill="currentColor" stroke="none" font-size="13">m2, l2</text>
<text x="380" y="96" fill="currentColor" stroke="none" font-size="13">end effector</text>
<line x1="520" y1="90" x2="520" y2="170" />
<line x1="520" y1="170" x2="513" y2="158" stroke-width="1.5" />
<line x1="520" y1="170" x2="527" y2="158" stroke-width="1.5" />
<text x="534" y="135" fill="currentColor" stroke="none" font-size="14">g</text>
<text x="300" y="300" text-anchor="middle" fill="currentColor" stroke="none" font-size="11">Revolute joints at base and elbow; dashed lines are angle references</text>
</g>
</svg>

The equations (Lagrange formulation, standard result for this geometry):

$$M(q)=\begin{bmatrix}M_{11}&M_{12}\\M_{12}&M_{22}\end{bmatrix}$$



$$M_{11}=m_1l_{c1}^2+m_2\left(l_1^2+l_{c2}^2+2l_1l_{c2}\cos q_2\right)+I_1+I_2$$



$$M_{12}=m_2\left(l_{c2}^2+l_1l_{c2}\cos q_2\right)+I_2,\qquad M_{22}=m_2l_{c2}^2+I_2$$

With $h=-m_2l_1l_{c2}\sin q_2$:

$$C(q,\dot q)=\begin{bmatrix}h\dot q_2 & h(\dot q_1+\dot q_2)\\-h\dot q_1&0\end{bmatrix}$$



$$g(q)=\begin{bmatrix}(m_1l_{c1}+m_2l_1)g\cos q_1+m_2l_{c2}g\cos(q_1+q_2)\\ m_2l_{c2}g\cos(q_1+q_2)\end{bmatrix}$$

**Computed-torque (inverse-dynamics) control** with tracking error $e=q_d-q$:

$$\tau = M(q)\left(\ddot q_d + K_d\dot e + K_p e\right) + C(q,\dot q)\dot q + g(q)$$

With a perfect model this cancels the nonlinear dynamics and leaves linear error dynamics $\ddot e + K_d\dot e + K_p e = 0$. Choosing $K_d=2\sqrt{K_p}$ gives critical damping.

The following script emulates the CPS structure: a discrete-time controller (zero-order hold, sample time $T_s$) acts on a continuous-time plant.

```python
import numpy as np
from scipy.integrate import solve_ivp

m1, m2, l1, l2 = 1.0, 0.8, 0.5, 0.4
lc1, lc2 = l1/2, l2/2
I1, I2 = m1*l1**2/12, m2*l2**2/12
g = 9.81

def dyn_terms(q, dq):
    c2, s2 = np.cos(q[1]), np.sin(q[1])
    M12 = m2*(lc2**2 + l1*lc2*c2) + I2
    M = np.array([[m1*lc1**2 + m2*(l1**2 + lc2**2 + 2*l1*lc2*c2) + I1 + I2, M12],
                  [M12, m2*lc2**2 + I2]])
    h = -m2*l1*lc2*s2
    C = np.array([[h*dq[1],  h*(dq[0] + dq[1])],
                  [-h*dq[0], 0.0]])
    G = np.array([(m1*lc1 + m2*l1)*g*np.cos(q[0]) + m2*lc2*g*np.cos(q[0] + q[1]),
                   m2*lc2*g*np.cos(q[0] + q[1])])
    return M, C, G

def plant(t, x, tau):                       # continuous-time plant, held torque
    q, dq = x[:2], x[2:]
    M, C, G = dyn_terms(q, dq)
    ddq = np.linalg.solve(M, tau - C @ dq - G)
    return np.concatenate([dq, ddq])

def reference(t):
    qd   = np.array([0.5*np.sin(t),  0.3*np.sin(2*t)])
    dqd  = np.array([0.5*np.cos(t),  0.6*np.cos(2*t)])
    ddqd = np.array([-0.5*np.sin(t), -1.2*np.sin(2*t)])
    return qd, dqd, ddqd

Kp, Kd = 100.0, 20.0                        # Kd = 2*sqrt(Kp): critical damping
Ts, T_end = 1e-3, 5.0                       # controller sample time and horizon
x = np.zeros(4)
t = 0.0
log = []

while t < T_end - 1e-12:
    q, dq = x[:2], x[2:]
    qd, dqd, ddqd = reference(t)
    M, C, G = dyn_terms(q, dq)
    tau = M @ (ddqd + Kd*(dqd - dq) + Kp*(qd - q)) + C @ dq + G   # controller at t_k
    sol = solve_ivp(plant, (t, t + Ts), x, args=(tau,),           # plant over [t_k, t_k+Ts]
                    method="RK45", rtol=1e-9, atol=1e-11)
    x = sol.y[:, -1]
    t += Ts
    log.append((t, *(reference(t)[0] - x[:2])))

log = np.array(log)
mask = log[:, 0] > 1.0                      # after the initial transient
print(f"max |e1|, |e2| after 1 s: {np.abs(log[mask,1]).max():.2e}, {np.abs(log[mask,2]).max():.2e}")
```

**Output**

The script prints the maximum joint tracking errors after the initial transient. Because the controller uses the same model as the plant and the only mismatch is the zero-order hold, the errors are expected to be small and to shrink as $T_s$ decreases. [Inference] Actual magnitudes depend on solver settings and sampling time. With a model mismatch (wrong masses or unmodeled friction), the residual error grows, and robust or adaptive terms are normally added.

#### Example 3: Slider-Crank Reduced Model

A planar slider-crank has crank length $r$, rod length $l$, and a slider constrained to the $x$-axis. The mobility is $\text{DOF}=3(4-1)-2\cdot4=1$ (ground, crank, rod, slider; three revolute joints and one prismatic joint), so a single coordinate $\theta$ (crank angle) suffices. The slider position is:

$$x(\theta)=r\cos\theta+\sqrt{l^2-r^2\sin^2\theta}$$

Neglecting the rod mass and gravity (horizontal plane), with crank inertia $I_c$ about its pivot and slider mass $m_s$, the kinetic energy is:

$$T=\tfrac12\left(I_c+m_s\,x'(\theta)^2\right)\dot\theta^2$$

The Lagrange equation gives the equation of motion of the reduced model:

$$M_{eq}(\theta)\,\ddot\theta + m_s\,x'(\theta)\,x''(\theta)\,\dot\theta^2=\tau, \qquad M_{eq}(\theta)=I_c+m_s\,x'(\theta)^2$$

Here $x'=dx/d\theta$ and $x''=d^2x/d\theta^2$. The effective inertia varies strongly with crank angle, which is why speed fluctuation in engines and presses is handled with flywheels. This minimal-coordinate model is an ODE, whereas a Cartesian model of the same mechanism (three moving bodies, nine coordinates, eight constraints) is a DAE with the same physical content.

### Actuators, Sensors, and the Cyber Layer

The mechanical model becomes a CPS plant when coupled to its actuators, sensors, and controllers:

| Component | Typical modeling | Interface to MBD |
| --- | --- | --- |
| Electric drive (motor and gearbox) | Armature or field-oriented dynamics, gear ratio, backlash, compliance, friction | Joint torque in, joint velocity/position out |
| Hydraulic or pneumatic cylinder | Pressure dynamics, valve flow, leakage | Force in, relative position and velocity out |
| Encoders, IMUs, force-torque sensors | Quantization, noise, bias, delay, sampling | Reads joint or body states; adds sensor models |
| Controller (PLC, robot controller, ROS node) | Discrete-time code, scheduling, communication latency | Samples sensor signals, outputs commands |
| Network | Delay, jitter, packet loss | Between controller and plant in distributed setups |

Gear compliance and backlash matter in drives: a rigid-gear assumption can hide resonances that the controller must handle. Drive models are therefore often stiff, which influences solver choice.

### Co-Simulation with Multibody Models

**Refresher.** *Co-simulation* couples separately developed simulators (subsystems), each with its own solver and step size. They exchange data at discrete **communication points**. The **Functional Mock-up Interface (FMI)** standard packages a subsystem as an **FMU** (Functional Mock-up Unit) with declared inputs, outputs, and parameters. The FMI standard also defines the co-simulation master's calling procedure. The **System Structure and Parameterization (SSP)** standard describes how FMUs are connected into a system.

```mermaid
flowchart LR
    M["Co-simulation master: scheduling, data exchange, step control"]
    MBD["FMU: multibody dynamics (robot, mechanism)"]
    CTRL["FMU or code: controller (PLC, robot control)"]
    HYD["FMU: hydraulic or electric drive"]
    ENV["FMU: contact environment, workpiece, conveyor"]
    M <--> MBD
    M <--> CTRL
    M <--> HYD
    M <--> ENV
    CTRL -->|"commands"| HYD
    HYD -->|"force or torque"| MBD
    MBD -->|"position, velocity"| HYD
    MBD -->|"joint states, sensor values"| CTRL
    ENV <-->|"contact forces, motion"| MBD
```

#### Coupling Variables and Causality

At a mechanical interface between two subsystems, one side must output force (or torque) and the other must output motion (position and/or velocity). The two main patterns are:

| Pattern | Subsystem A outputs | Subsystem B outputs | Notes |
| --- | --- | --- | --- |
| **Force-displacement (force-velocity)** coupling | Force $F$ | Position $x$ / velocity $v$ | Standard for actuator-to-mechanism coupling |
| **Displacement-force** coupling | Position $x$ / velocity $v$ | Force $F$ | The reverse assignment |

The product $F\,v$ is power at the interface. The **energy residual** (mismatch between power leaving one subsystem and entering the other, integrated over time) is an indicator of coupling error. Large residuals suggest reducing the communication step or switching to an iterative or implicit coupling scheme.

#### Master Algorithm Choices

| Scheme | Description | Remarks |
| --- | --- | --- |
| **Jacobi (parallel)** | All subsystems step simultaneously using inputs from the previous communication point | Parallelizable; lowest accuracy and stability margin |
| **Gauss-Seidel (serial)** | Subsystems step in sequence; later ones use the newest outputs of earlier ones | Better stability for the chosen ordering; less parallel |
| **Iterative (implicit) coupling** | Repeat the macro-step until interface values converge | More robust for stiff coupling; costs extra computation; requires rollback-capable FMUs |
| **Input extrapolation** | Use polynomial extrapolation of inputs instead of constant hold | Improves accuracy; can reduce stability for stiff coupling |
| **Adaptive step control** | Adjust the macro step from error or energy-residual estimates | Needs FMUs that support step rejection |

Typical failure modes:

- **Stiff coupling** (a very stiff actuator or contact connected to a light mechanism) can make explicit exchange unstable at macro steps that look reasonable for each subsystem alone. [Inference] This is more likely as the ratio of coupling stiffness to the receiving subsystem's effective mass grows.
- **Algebraic loops** across the interface appear when both sides need the other's current output instantaneously (direct feedthrough).
- **Mixed constraint handling**: constraints that span subsystems (for example, a closed kinematic chain split across two simulators) require either a coupling constraint solved by the master or a compliant approximation.

#### Real-Time, HIL, and Digital-Twin Considerations

- **Determinism**: fixed-step solvers and bounded-iteration contact solvers keep execution time predictable. Variable-step or iterative solvers may overrun a real-time deadline.
- **Model complexity trade-offs**: reduced-order or minimal-coordinate models, simplified contact, and fewer flexible modes are common for HIL. Higher-fidelity models are used offline.
- **Latency budget**: sensor, network, controller, and actuator delays are modeled explicitly because they strongly influence closed-loop stability margins.
- **Digital twin synchronization**: measured joint states and loads can be used to correct model parameters or states (parameter identification, state estimation). The accuracy of any such correction depends on sensor placement and model validity.
- **Interoperability**: exporting an MBD model as an FMU makes it usable by control-design and system-level simulation tools. Support for FMI features (for example, rollback or variable communication step) varies across tools and FMI versions, so check each tool's FMU capabilities.

### Tools and Libraries

| Tool / Library | Typical focus | Notes |
| --- | --- | --- |
| MuJoCo | Robotics, control, contact-rich simulation | Soft-contact formulation; fast generalized-coordinate dynamics |
| Drake | Robotics, systems modeling, contact | Multibody plant plus system diagrams, hydroelastic and point contact options |
| Pinocchio, RBDL | Rigid-body algorithms | Efficient RNEA/CRBA/ABA implementations |
| PyBullet / Bullet | Games and robotics | Complementarity-based or iterative contact solvers |
| Project Chrono | General MBD, vehicles, granular, FSI | Open source; supports non-smooth contact and flexible bodies |
| DART, Gazebo, Isaac Sim | Robot simulation environments | Physics-engine back ends and sensor models; capabilities depend on the engine selected |
| Modelica Multibody library | Acausal MBD in Modelica tools | Equation-based; integrates with drives, hydraulics, and controls |
| Simscape Multibody | MBD within a block-diagram environment | Commercial |
| MBDyn, Exudyn | Flexible and general MBD | Open source |
| Adams, Simpack, RecurDyn, MapleSim | Industrial MBD | Commercial; rich joint, contact, flexible body, and FMI support |

Features such as contact models, flexible bodies, DAE support, and FMI export differ between tools and versions, so consult each tool's documentation.

### Verification and Validation

| Check | Method | Expectation |
| --- | --- | --- |
| **Energy conservation** | Simulate a conservative system (no friction, no actuation) and monitor total energy | Small bounded drift consistent with integrator order; large drift indicates step size or implementation problems |
| **Constraint residuals** | Monitor $\|\Phi\|$ and $\|\Phi_q\dot q\|$ | Remain within tolerance; growth indicates drift |
| **Convergence study** | Halve the step size and compare | Error decreases at the expected order (before contact or discontinuity effects dominate) |
| **Analytical benchmarks** | Pendulum, double pendulum, spinning top, slider-crank | Match closed-form or reference solutions |
| **Jacobian rank and conditioning** | Singular values of $\Phi_q$ | Detect redundant constraints and singular configurations |
| **Momentum balance** | Isolated bodies conserve linear and angular momentum | Verifies force and torque transformations |
| **Measured data** | Compare joint torque, position, and acceleration traces on the physical system | Parameter calibration and model-form assessment |

### Common Pitfalls

- **Using a unit quaternion or rotation matrix without maintaining its constraint**: orientation drifts and bodies gradually distort or scale.
- **Gimbal lock** with Euler angles in large-range 3D motion.
- **Index reduction without drift control**: acceleration-level formulations require stabilization or projection.
- **Poorly chosen Baumgarte parameters**: too small gives drift, too large introduces stiffness and artificial damping or instability.
- **Rank-deficient constraint Jacobians** from redundant joints or singular poses, producing singular KKT matrices.
- **Explicit integration of stiff contacts or drives**, which forces tiny steps or causes blow-up.
- **Unrealistic inertia data** (non-physical inertia tensors violating the triangle inequality, or negative mass from bad CAD export).
- **Ignoring actuator dynamics and delays** when evaluating a controller, which gives optimistic stability results.
- **Co-simulation step size set only by the slowest subsystem** rather than by the interface dynamics.
- **Treating contact parameters as physical constants** when they are in fact numerical tuning parameters of the chosen contact model.

**Conclusion**

Multibody dynamics simulation provides the physics-based mechanical layer for CPS and Industry 4.0 applications: robots, machines, vehicles, and production equipment. Its practical use rests on four decisions:

- **Formulation**: minimal-coordinate ODEs or redundant-coordinate DAEs.
- **Constraint handling**: index reduction, stabilization, or projection.
- **Numerical method**: explicit, implicit, or geometric, together with a contact and friction model that matches the fidelity and real-time requirements.
- **Integration with the cyber layer**: through co-simulation, where coupling variables, the master algorithm, and the macro step determine whether the coupled result is accurate and stable.

Verification against energy, constraint, convergence, and measured data should accompany any model that is used for control design or as a digital twin.

**Related Topics**

- Recursive rigid-body algorithms (RNEA, CRBA, ABA) and spatial vector algebra
- DAE theory: index, index reduction, and stabilization methods (Baumgarte, GGL, projection)
- Lie-group and variational integrators for rigid-body dynamics
- Non-smooth dynamics: Moreau time-stepping, LCP/NCP solvers, friction cone models
- Flexible multibody dynamics: floating frame of reference, Craig-Bampton reduction, ANCF
- Cable-driven and soft-robot modeling with geometrically exact rods
- Robot dynamics identification and base-parameter estimation
- Computed-torque, impedance, and model-predictive control for manipulators
- FMI and SSP for mechanical co-simulation and master algorithm design
- Hydraulic-mechanical and electro-mechanical co-simulation stability
- Hardware-in-the-loop and real-time simulation of machines
- Digital twins of robotic cells and state/parameter estimation
- Collision detection and contact geometry (GJK, EPA, signed-distance fields)