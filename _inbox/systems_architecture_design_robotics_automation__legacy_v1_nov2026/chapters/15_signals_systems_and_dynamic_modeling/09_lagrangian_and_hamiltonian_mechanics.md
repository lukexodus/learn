## Lagrangian and Hamiltonian Mechanics


### Scope and Role in Robotic Systems

Lagrangian and Hamiltonian mechanics are energy-based formulations of classical dynamics. Instead of resolving forces and constraint reactions on each body (Newton–Euler), they describe a system through scalar energy functions expressed in generalized coordinates. In robotics and automation they are used to:

- derive equations of motion for manipulators, legged robots, mobile bases, multirotors and flexible mechanisms in compact symbolic form;
- expose structural properties (symmetric positive-definite inertia matrix, skew-symmetry of $\dot M - 2C$, passivity) that underpin stable controller design;
- handle holonomic and nonholonomic constraints systematically through multipliers or reduced coordinates;
- couple mechanical models to electrical, thermal and hydraulic subsystems through shared energy and power variables;
- build structure-preserving simulators (variational and symplectic integrators) with good long-term energy behavior;
- support energy shaping, passivity-based and port-Hamiltonian control.

**Key Points**

- The Lagrangian is $\mathcal L = T - V$ (kinetic minus potential energy). The Euler–Lagrange equations yield the dynamics without computing internal constraint forces.
- The Hamiltonian $H = \sum p_i\dot q_i - \mathcal L$ is the Legendre transform of $\mathcal L$. For scleronomic systems ($T$ quadratic in velocity, no explicit time dependence), $H = T + V$ is the total energy.
- Lagrangian mechanics lives on the configuration space (coordinates $q$, velocities $\dot q$) and gives $n$ second-order equations. Hamiltonian mechanics lives on the phase space (coordinates $q$, momenta $p$) and gives $2n$ first-order equations.
- Both formulations follow from the principle of stationary action and are equivalent for regular systems.
- Conservation laws follow from symmetries (Noether's theorem) and cyclic coordinates.

### Generalized Coordinates and Constraints

**Generalized coordinates** $q \in \mathbb R^n$ are a minimal set of independent variables that fix the configuration. The number of degrees of freedom (DOF) is $n$ = (number of position parameters) − (number of independent holonomic constraints).

**Holonomic constraints** depend only on configuration (and possibly time):

$$\varphi_j(q, t) = 0,\quad j = 1,\dots,k$$

They reduce the configuration manifold. Examples: a closed kinematic chain, a rigid link of fixed length, a point on a surface.

**Nonholonomic constraints** restrict velocities and cannot be integrated to configuration constraints. In Pfaffian (linear-in-velocity) form:

$$A(q)\,\dot q = 0,\quad A(q)\in\mathbb R^{k\times n}$$

The classic example is rolling without slipping. A unicycle or differential-drive robot with configuration $(x, y, \theta)$ satisfies $\dot x\sin\theta - \dot y\cos\theta = 0$ (no lateral slip). This removes a velocity direction but no configuration coordinate, so all of $(x,y,\theta)$ remains reachable (as Chow's theorem and controllability arguments show).

**Virtual displacements** $\delta q$ are infinitesimal, instantaneous changes compatible with the constraints at fixed time. Ideal constraint forces do no virtual work: $F_c\cdot\delta q = 0$. This is the core of **d'Alembert's principle**:

$$\sum_i\big(F_i - m_i\ddot r_i\big)\cdot\delta r_i = 0$$

Applying it to generalized coordinates produces the Lagrange equations.

### The Lagrangian Formulation

#### Principle of Stationary Action

The action of a trajectory $q(t)$ on $[t_0, t_1]$ is

$$S[q] = \int_{t_0}^{t_1}\mathcal L\big(q,\dot q,t\big)\,dt$$

**Hamilton's principle** states that the true trajectory makes $S$ stationary ($\delta S = 0$) among paths with fixed endpoints. Requiring $\delta S = 0$ for all admissible variations $\delta q$ that vanish at the endpoints, and integrating by parts, gives the **Euler–Lagrange equations**:

$$\frac{d}{dt}\frac{\partial\mathcal L}{\partial\dot q_i} - \frac{\partial\mathcal L}{\partial q_i} = Q_i,\quad i=1,\dots,n$$

where $Q_i$ are **generalized non-conservative forces** (actuator torques, friction, external loads), defined by virtual work: $\delta W = \sum_i Q_i\,\delta q_i$. Conservative forces are already included in $V$.

#### Standard Robot Form

For a mechanical system with $T = \tfrac12\dot q^TM(q)\dot q$ and $V = V(q)$, with $M(q)=M(q)^T\succ0$:

$$M(q)\ddot q + C(q,\dot q)\dot q + g(q) = \tau$$

where the terms follow from the Euler–Lagrange equations:

$$C_{ij}(q,\dot q) = \sum_{k=1}^{n}\Gamma_{ijk}\,\dot q_k,\qquad \Gamma_{ijk} = \tfrac12\left(\frac{\partial M_{ij}}{\partial q_k}+\frac{\partial M_{ik}}{\partial q_j}-\frac{\partial M_{jk}}{\partial q_i}\right),\qquad g(q) = \frac{\partial V}{\partial q}$$

The $\Gamma_{ijk}$ are **Christoffel symbols of the first kind**, computed from the inertia matrix treated as a Riemannian metric on configuration space. The Coriolis/centrifugal matrix built this way has the property below. Other factorizations of the same vector $C\dot q$ exist, and they do not all satisfy the property.

**Structural properties**

| Property | Statement | Use |
| --- | --- | --- |
| Positive definiteness | $\lambda_{min}I \preceq M(q)\preceq\lambda_{max}I$ (bounds hold on compact sets, and for revolute-joint manipulators globally) | Lyapunov functions, bounded-inertia adaptive control |
| Skew symmetry | $\dot M - 2C$ is skew-symmetric (holds for the Christoffel-based $C$) | Passivity, energy-based stability proofs |
| Energy balance | $\dot E = \dot q^T\tau$ for $E = T + V$ (frictionless) | Passivity from torque to velocity |
| Linear parameterization | $M\ddot q + C\dot q + g = Y(q,\dot q,\ddot q)\,\theta$ for a constant vector of inertial parameters $\theta$ | Adaptive control, parameter identification |

The skew-symmetry property follows from $\tfrac{d}{dt}T = \tfrac12\dot q^T\dot M\dot q + \dot q^TM\ddot q$ together with the equations of motion: substituting $M\ddot q = \tau - C\dot q - g$ yields $\dot T = \dot q^T(\tau - g) + \tfrac12\dot q^T(\dot M - 2C)\dot q$. Since $\dot T = \dot q^T(\tau-g)$ by energy balance, the quadratic form $\dot q^T(\dot M-2C)\dot q$ vanishes for all $\dot q$.

#### Worked Example: Simple Pendulum

Point mass $m$ on a massless rod of length $l$, angle $\theta$ from the downward vertical, gravity $g$:

$$T = \tfrac12 ml^2\dot\theta^2,\quad V = -mgl\cos\theta,\quad \mathcal L = \tfrac12ml^2\dot\theta^2 + mgl\cos\theta$$



$$\frac{d}{dt}\big(ml^2\dot\theta\big) + mgl\sin\theta = \tau\ \ \Rightarrow\ \ ml^2\ddot\theta + mgl\sin\theta = \tau$$

#### Worked Example: Planar Two-Link Manipulator

Two links with masses $m_1,m_2$, lengths $l_1,l_2$, centers of mass at distances $l_{c1},l_{c2}$ from the respective joints, rotational inertias $I_1,I_2$ about the centers of mass, joint angles $q_1,q_2$ (absolute angle of link 1, relative angle of link 2), gravity acting along $-y$.

Kinetic energy is the sum of translational and rotational parts for each link. Define

$$\alpha = I_1 + I_2 + m_1l_{c1}^2 + m_2\big(l_1^2 + l_{c2}^2\big),\quad \beta = m_2l_1l_{c2},\quad \delta = I_2 + m_2l_{c2}^2$$

Then

$$M(q) = \begin{bmatrix}\alpha + 2\beta\cos q_2 & \delta + \beta\cos q_2\\ \delta+\beta\cos q_2 & \delta\end{bmatrix}$$



$$C(q,\dot q) = \begin{bmatrix}-\beta\sin q_2\,\dot q_2 & -\beta\sin q_2\,(\dot q_1+\dot q_2)\\ \beta\sin q_2\,\dot q_1 & 0\end{bmatrix}$$



$$g(q) = \begin{bmatrix}(m_1l_{c1}+m_2l_1)\,g\cos q_1 + m_2l_{c2}\,g\cos(q_1+q_2)\\ m_2l_{c2}\,g\cos(q_1+q_2)\end{bmatrix}$$

(with $q_1$ measured from the horizontal $x$-axis, so that gravity terms carry cosines). This $C$ is the Christoffel-based factorization, and $\dot M - 2C$ is skew-symmetric.

**Derivation check.** With $M_{11} = \alpha+2\beta\cos q_2$, $\partial M_{11}/\partial q_2 = -2\beta\sin q_2$ and $\partial M_{12}/\partial q_2 = -\beta\sin q_2$. Then $\Gamma_{112} = \tfrac12(\partial_{q_2}M_{11} + \partial_{q_1}M_{12} - \partial_{q_1}M_{12}) = -\beta\sin q_2$, giving $C_{11} = -\beta\sin q_2\,\dot q_2$, as listed.

```python
import sympy as sp

t = sp.symbols("t")
m1, m2, l1, lc1, lc2, I1, I2, g = sp.symbols("m1 m2 l1 lc1 lc2 I1 I2 g", positive=True)
q1, q2 = sp.Function("q1")(t), sp.Function("q2")(t)

# Center-of-mass positions (q1 absolute from +x, q2 relative)
x1, y1 = lc1*sp.cos(q1), lc1*sp.sin(q1)
x2 = l1*sp.cos(q1) + lc2*sp.cos(q1 + q2)
y2 = l1*sp.sin(q1) + lc2*sp.sin(q1 + q2)

v1sq = sp.diff(x1, t)**2 + sp.diff(y1, t)**2
v2sq = sp.diff(x2, t)**2 + sp.diff(y2, t)**2
T = (sp.Rational(1, 2)*m1*v1sq + sp.Rational(1, 2)*I1*sp.diff(q1, t)**2
     + sp.Rational(1, 2)*m2*v2sq + sp.Rational(1, 2)*I2*sp.diff(q1 + q2, t)**2)
V = m1*g*y1 + m2*g*y2
L = sp.simplify(T - V)

qs = [q1, q2]
eqs = [sp.simplify(sp.diff(sp.diff(L, sp.diff(q, t)), t) - sp.diff(L, q)) for q in qs]

# Extract M(q) by differentiating the equations w.r.t. accelerations
acc = [sp.diff(q, t, 2) for q in qs]
M = sp.simplify(sp.Matrix(2, 2, lambda i, j: sp.diff(eqs[i], acc[j])))
print(sp.trigsimp(M))
```

The printed matrix should match $M(q)$ above. Sign and angle conventions depend on how $q_1$ and $q_2$ are defined, so recompute if the convention changes.

#### Recursive Computation and Efficiency

Symbolic Euler–Lagrange derivation scales poorly with $n$ (roughly $O(n^4)$ operations for direct evaluation of $M$, $C$, $g$ in numerical form). Numerical dynamics for real-time use employ the **Recursive Newton–Euler Algorithm (RNEA)** for inverse dynamics ($O(n)$) and the **Articulated Body Algorithm (ABA)** for forward dynamics ($O(n)$), or the **Composite Rigid Body Algorithm (CRBA)** for $M(q)$ ($O(n^2)$ to $O(nd)$ with tree depth $d$). These produce the same dynamics as the Lagrangian formulation and are what libraries such as Pinocchio and RBDL implement. Lagrangian derivation remains valuable for analysis, symbolic control design and structure exploitation.

### Constraints in the Lagrangian Framework

#### Method 1: Minimal Coordinates

Choose independent generalized coordinates that satisfy the constraints identically (for example, the angle of a pendulum instead of $(x,y)$ with a length constraint). Advantages: no constraint forces, no drift, fewest equations. Limitation: closed kinematic chains often have no global minimal set.

#### Method 2: Lagrange Multipliers (Constrained Lagrangian)

Keep redundant coordinates $q\in\mathbb R^n$ subject to $\varphi(q)=0$ and append multipliers $\lambda\in\mathbb R^k$:

$$M(q)\ddot q + h(q,\dot q) = \tau + \Phi_q(q)^T\lambda,\qquad \varphi(q)=0,\qquad \Phi_q = \frac{\partial\varphi}{\partial q}$$

Here $h = C\dot q + g$ collects velocity- and position-dependent terms. The multipliers $\lambda$ are the constraint forces (in generalized form). Differentiating the constraint twice gives the acceleration-level condition:

$$\Phi_q\ddot q + \dot\Phi_q\dot q = 0$$

Stacking with the dynamics yields a linear system solvable for $(\ddot q,\lambda)$ at each step:

$$\begin{bmatrix}M & -\Phi_q^T\\ \Phi_q & 0\end{bmatrix}\begin{bmatrix}\ddot q\\ \lambda\end{bmatrix} = \begin{bmatrix}\tau - h\\ -\dot\Phi_q\dot q\end{bmatrix}$$

The matrix is nonsingular when $M\succ0$ and $\Phi_q$ has full row rank. Integrating only the acceleration-level equation lets the position and velocity constraints drift numerically. Remedies: **Baumgarte stabilization** (replace $\ddot\varphi = 0$ by $\ddot\varphi + 2\alpha\dot\varphi + \beta^2\varphi = 0$, with $\alpha,\beta$ tuned), **coordinate projection** onto $\varphi=0$ and its velocity-level counterpart after each step, or index-reduction methods for the differential–algebraic equation (DAE). As a DAE, the position-level formulation has differentiation index 3.

#### Method 3: Nonholonomic Constraints

For $A(q)\dot q = 0$, the **Lagrange–d'Alembert** equations apply:

$$\frac{d}{dt}\frac{\partial\mathcal L}{\partial\dot q}-\frac{\partial\mathcal L}{\partial q} = \tau + A(q)^T\lambda,\qquad A(q)\dot q=0$$

Note that this is *not* the same as the variational (action-extremizing) result of applying the constraint inside the action. For nonholonomic constraints the correct physical equations come from d'Alembert's principle, not from Hamilton's principle with the constraint imposed on variations of the path. Equivalently, let $S(q)$ span the null space of $A(q)$ and write $\dot q = S(q)\nu$ with **quasi-velocities** $\nu$. Projecting the dynamics gives the reduced form:

$$\bar M\dot\nu + \bar C\nu + \bar g = S^T\tau,\qquad \bar M = S^TMS,\quad \bar C = S^T\big(MS_{,\dot{}} + CS\big)$$

where $\dot S$ denotes the time derivative of $S(q(t))$ along the trajectory.

**Example: Differential-Drive Robot**

State $q=(x,y,\theta)$, body of mass $m$ and yaw inertia $I$ with the center of mass at the axle midpoint. Wheel angular speeds $\omega_r,\omega_l$, wheel radius $r$, track width $w$. Constraint: $-\dot x\sin\theta+\dot y\cos\theta=0$. Null-space basis with quasi-velocities $\nu=(v,\omega)$:

$$\begin{bmatrix}\dot x\\\dot y\\\dot\theta\end{bmatrix} = \begin{bmatrix}\cos\theta&0\\\sin\theta&0\\0&1\end{bmatrix}\begin{bmatrix}v\\\omega\end{bmatrix},\qquad v = \tfrac r2(\omega_r+\omega_l),\quad \omega = \tfrac rw(\omega_r-\omega_l)$$



$$m\dot v = \frac{1}{r}(\tau_r+\tau_l),\qquad I\dot\omega = \frac{w}{2r}(\tau_r-\tau_l)$$

(ignoring wheel inertia and friction, and if the center of mass is offset from the axle midpoint, Coriolis-type terms $m d\,\omega^2$ and $m d\,v\omega$ appear).

```mermaid
flowchart TD
    A["Choose generalized coordinates q"] --> B{"Constraints present?"}
    B -- "None" --> C["Form L = T - V"]
    B -- "Holonomic, minimal coordinates found" --> C
    B -- "Holonomic, redundant coordinates" --> D["Constrained Lagrangian: multipliers, DAE"]
    B -- "Nonholonomic" --> E["Lagrange-d'Alembert or null-space reduction"]
    C --> F["Euler-Lagrange equations with generalized forces Q"]
    D --> G["Solve M, Phi_q system; stabilize drift"]
    E --> H["Reduced equations in quasi-velocities"]
    F --> I["Standard form M q'' + C q' + g = tau"]
    G --> I
    H --> I
```

### Generalized Forces, Dissipation and Non-Conservative Effects

**Rayleigh dissipation function.** For viscous forces linear in velocity, $\mathcal R = \tfrac12\dot q^TB\dot q$ with $B\succeq0$, and the equations become

$$\frac{d}{dt}\frac{\partial\mathcal L}{\partial\dot q_i}-\frac{\partial\mathcal L}{\partial q_i}+\frac{\partial\mathcal R}{\partial\dot q_i} = Q_i$$

The energy rate is $\dot E = -\dot q^TB\dot q + \dot q^T\tau_{ext}\le\dot q^T\tau_{ext}$, so the system is passive with respect to (force, velocity).

**Generalized force from an actuator.** For a joint motor with torque $\tau_m$ acting through a gear ratio $N$ (motor angle $\theta_m=Nq$), the generalized force on $q$ is $Q = N\tau_m$ (ideal, no losses). Including rotor inertia, the effective joint inertia gains $N^2J_m$.

**Actuator dynamics.** Modeling a DC motor together with the manipulator adds an electrical equation and yields a coupled electromechanical Lagrangian system. One approach is to extend $\mathcal L$ with the magnetic energy $\tfrac12L_ai^2$ using charge $\dot q_e = i$ as an additional generalized coordinate (so electrical resistance enters through a dissipation function and the voltage source through a generalized force).

**Time-varying (rheonomic) constraints and explicit time dependence.** If $\mathcal L$ depends explicitly on $t$ (moving base, prescribed motion), energy is not conserved and the Hamiltonian is not the total energy in general.

### Conserved Quantities and Symmetry

**Cyclic (ignorable) coordinates.** If $\partial\mathcal L/\partial q_k = 0$, the generalized momentum $p_k = \partial\mathcal L/\partial\dot q_k$ is conserved. Example: a planar mobile robot's translation in a space with no potential depends only on the body-frame velocity, so world-frame linear momentum components are conserved when unforced.

**Noether's theorem.** A continuous symmetry of the Lagrangian implies a conserved quantity:

| Symmetry | Conserved quantity |
| --- | --- |
| Time translation ($\mathcal L$ not explicitly time-dependent) | Energy function $h = \sum\dot q_i\,\partial\mathcal L/\partial\dot q_i-\mathcal L$ |
| Spatial translation | Linear momentum |
| Rotation about an axis | Angular momentum component |

Use conserved quantities for **reduction**: eliminate cyclic coordinates via the **Routhian** $\mathcal R(q,\dot q_{nc},p_c) = \mathcal L - p_c\dot q_c$, giving a lower-dimensional system with an effective potential. Simulation checks: monitor the conserved quantity to detect integration error or a modeling mistake.

### The Hamiltonian Formulation

#### Legendre Transform and Canonical Equations

Define the conjugate momenta $p_i = \partial\mathcal L/\partial\dot q_i$. For a **regular** Lagrangian (the Hessian $\partial^2\mathcal L/\partial\dot q\,\partial\dot q$ nonsingular, as $M(q)\succ0$ guarantees), the map $\dot q\mapsto p$ is invertible and

$$H(q,p,t) = p^T\dot q(q,p) - \mathcal L\big(q,\dot q(q,p),t\big)$$

For $T=\tfrac12\dot q^TM\dot q$: $p = M(q)\dot q$, so $\dot q = M^{-1}p$ and

$$H(q,p) = \tfrac12p^TM(q)^{-1}p + V(q)$$

**Hamilton's equations:**

$$\dot q_i = \frac{\partial H}{\partial p_i},\qquad \dot p_i = -\frac{\partial H}{\partial q_i} + Q_i$$

(The term $Q_i$ is included for generalized non-conservative forces.) The time evolution of $H$ along solutions is $\dot H = \partial H/\partial t + \dot q^TQ$, so $H$ is conserved when there is no explicit time dependence and no external force.

Compact form with $z=(q,p)$ and the canonical symplectic matrix $\mathbb J$:

$$\dot z = \mathbb J\,\nabla H(z) + \begin{bmatrix}0\\Q\end{bmatrix},\qquad \mathbb J = \begin{bmatrix}0&I\\-I&0\end{bmatrix}$$

**Singular Lagrangians.** When the Hessian is singular (for example, the Lagrangian is linear in some velocities or has gauge freedom), the Legendre map is not invertible and constraints appear on phase space. Dirac's constrained Hamiltonian theory handles this case. It arises in some electromechanical formulations and in constraint-embedded models.

#### Example: Pendulum in Phase Space

With $p = ml^2\dot\theta$:

$$H(\theta,p) = \frac{p^2}{2ml^2} - mgl\cos\theta$$



$$\dot\theta = \frac{p}{ml^2},\qquad \dot p = -mgl\sin\theta$$

Level sets of $H$ are the orbits. Closed orbits around $(\theta,p)=(0,0)$ are libration (oscillation), and the separatrix at $H = mgl$ divides libration from rotation. Near the origin, small oscillations have angular frequency $\omega_0=\sqrt{g/l}$.

#### Poisson Brackets and Canonical Transformations

The **Poisson bracket** of two functions $F,G$ on phase space is

$$\{F,G\} = \sum_i\left(\frac{\partial F}{\partial q_i}\frac{\partial G}{\partial p_i}-\frac{\partial F}{\partial p_i}\frac{\partial G}{\partial q_i}\right)$$

Properties: antisymmetry, bilinearity, the Leibniz rule and the Jacobi identity. Time evolution of any observable is $\dot F = \{F,H\}+\partial F/\partial t$. Fundamental brackets: $\{q_i,p_j\}=\delta_{ij}$, $\{q_i,q_j\}=\{p_i,p_j\}=0$. A quantity is conserved if and only if its Poisson bracket with $H$ vanishes (when it has no explicit time dependence). The bracket of two conserved quantities is conserved (Poisson's theorem).

A **canonical transformation** $(q,p)\to(Q,P)$ preserves the form of Hamilton's equations. Equivalent characterizations: it preserves the fundamental Poisson brackets, or its Jacobian $D$ satisfies $D^T\mathbb JD=\mathbb J$ (symplectic matrix). It is generated by a generating function, for example $F_2(q,P)$ with $p=\partial F_2/\partial q$, $Q=\partial F_2/\partial P$.

**Hamilton–Jacobi equation and action–angle variables.** Choosing the generating function $S(q,P,t)$ so that the new Hamiltonian is zero gives

$$\frac{\partial S}{\partial t} + H\!\left(q,\frac{\partial S}{\partial q},t\right)=0$$

For integrable systems, action–angle coordinates make the motion linear on tori, $\dot\phi_i=\omega_i(I)$, $\dot I_i=0$. These tools underpin analytic averaging and perturbation analysis of oscillating systems.

#### Liouville's Theorem and Symplectic Structure

Hamiltonian flow preserves phase-space volume (Liouville's theorem) and, more strongly, the symplectic two-form $\omega=\sum_i dq_i\wedge dp_i$. A dissipative system does not preserve volume, so phase-space volume contracts. This is one distinction between conservative and dissipative dynamics, and it is why the choice of integrator matters for long-horizon simulation.

### Numerical Integration and Structure Preservation

Standard explicit integrators (forward Euler, classical RK4) do not preserve the symplectic structure. For conservative systems they exhibit secular drift in energy. Structure-preserving integrators are designed to avoid this.

| Method | Order | Preserves | Notes |
| --- | --- | --- | --- |
| Forward Euler | 1 | nothing | Energy grows for oscillators; debugging only |
| Symplectic (semi-implicit) Euler | 1 | symplectic map (separable $H$) | Bounded energy error, cheap |
| Störmer–Verlet / leapfrog | 2 | symplectic, time-reversible (separable $H$) | Standard for long-time conservative simulation |
| Runge–Kutta 4 | 4 | nothing | Small drift, accurate short-term; drift is not bounded over long times |
| Gauss–Legendre implicit RK | $2s$ | symplectic, energy-conserving for quadratic $H$ | Implicit, higher cost |
| Discrete variational (DEL) integrators | 2 and higher | discrete momentum maps, symplectic | Derived from a discrete Lagrangian |
| Energy-momentum / projection methods | varies | energy (exactly) | For nonlinear systems where energy drift is unacceptable |

**Störmer–Verlet (velocity form) for separable $H = \tfrac12p^TM^{-1}p + V(q)$ with constant $M$:**

$$p_{n+1/2} = p_n - \tfrac h2\nabla V(q_n),\qquad q_{n+1} = q_n + hM^{-1}p_{n+1/2},\qquad p_{n+1} = p_{n+1/2}-\tfrac h2\nabla V(q_{n+1})$$

For configuration-dependent $M(q)$, $H$ is not separable and the explicit scheme above is no longer symplectic. Use an implicit generalization (generalized Störmer–Verlet), or a variational integrator.

**Discrete variational integrators.** Approximate the action by a **discrete Lagrangian** $L_d(q_k,q_{k+1})\approx\int_{t_k}^{t_{k+1}}\mathcal L\,dt$ and require the discrete action $\sum_kL_d(q_k,q_{k+1})$ to be stationary. The result is the **discrete Euler–Lagrange equations**:

$$D_2L_d(q_{k-1},q_k) + D_1L_d(q_k,q_{k+1}) = 0$$

where $D_1,D_2$ denote partial derivatives with respect to the first and second arguments. This yields symplectic, momentum-preserving updates (and, on manifolds such as $SO(3)$, integrators that keep the rotation matrix orthogonal without projection). A midpoint rule $L_d = h\,\mathcal L\big(\tfrac{q_k+q_{k+1}}2,\tfrac{q_{k+1}-q_k}{h}\big)$ gives a second-order scheme.

**Backward error analysis** [Inference: standard result for symplectic methods on smooth Hamiltonians]: a symplectic integrator of order $p$ with step $h$ exactly conserves a *modified* Hamiltonian $\tilde H = H + h^pH_p + \dots$, so energy error stays bounded (oscillating) over exponentially long times rather than drifting. This holds under step-size constancy and smoothness. Variable step sizes and discontinuities such as impacts or friction break the guarantee.

```python
import numpy as np

g, l = 9.81, 1.0

def H(th, p):                       # m = 1
    return p**2/(2*l**2) - g*l*np.cos(th)

def dHdth(th):  return g*l*np.sin(th)
def dHdp(p):    return p/l**2

def euler(th, p, h):
    return th + h*dHdp(p), p - h*dHdth(th)

def rk4(th, p, h):
    f = lambda th, p: (dHdp(p), -dHdth(th))
    k1 = f(th, p)
    k2 = f(th + h/2*k1[0], p + h/2*k1[1])
    k3 = f(th + h/2*k2[0], p + h/2*k2[1])
    k4 = f(th + h*k3[0],   p + h*k3[1])
    return (th + h/6*(k1[0]+2*k2[0]+2*k3[0]+k4[0]),
            p  + h/6*(k1[1]+2*k2[1]+2*k3[1]+k4[1]))

def verlet(th, p, h):
    p = p - 0.5*h*dHdth(th)
    th = th + h*dHdp(p)
    p = p - 0.5*h*dHdth(th)
    return th, p

def run(step, h=0.05, T=200.0, th0=2.0, p0=0.0):
    th, p = th0, p0
    E0 = H(th, p)
    err = 0.0
    for _ in range(int(T/h)):
        th, p = step(th, p, h)
        err = max(err, abs(H(th, p) - E0))
    return err

for name, s in [("euler", euler), ("rk4", rk4), ("verlet", verlet)]:
    print(f"{name:7s} max |dE| over 200 s = {run(s):.3e}")
```

**Output**

```text
euler   max |dE| = large (grows steadily, unphysical)
rk4     max |dE| = small but with a monotone drift
verlet  max |dE| = bounded, oscillating around zero
```

Exact values depend on step size, initial condition and platform. The qualitative ordering (Euler diverging, Verlet bounded) is the expected result.

### Lagrangian and Hamiltonian Control Concepts

#### Passivity and Energy Shaping

Because the mechanical system is passive from $\tau$ to $\dot q$ with storage function $E=T+V$, controllers that preserve passivity keep the closed loop stable. **PD plus gravity compensation** for regulation to $q_d$:

$$\tau = g(q) - K_p(q-q_d) - K_d\dot q,\qquad K_p,K_d\succ0$$

Take $W = \tfrac12\dot q^TM\dot q + \tfrac12(q-q_d)^TK_p(q-q_d)$. Then $\dot W = -\dot q^TK_d\dot q\le0$ (using skew symmetry). LaSalle's invariance principle then gives global asymptotic stability of $(q_d,0)$ for revolute-joint manipulators.

**Computed-torque (inverse-dynamics) control** cancels nonlinearities using the model:

$$\tau = M(q)\big(\ddot q_d + K_d(\dot q_d-\dot q)+K_p(q_d-q)\big)+C(q,\dot q)\dot q+g(q)$$

which yields linear error dynamics $\ddot e + K_d\dot e+K_pe=0$ when the model is exact. Model error degrades this exact cancellation, so robust and adaptive variants exist.

**Adaptive control (Slotine–Li)** exploits the linear parameterization $M\ddot q+C\dot q+g=Y\theta$. With reference velocity $\dot q_r=\dot q_d-\Lambda(q-q_d)$ and sliding variable $s=\dot q-\dot q_r$:

$$\tau = Y(q,\dot q,\dot q_r,\ddot q_r)\hat\theta - K_ds,\qquad \dot{\hat\theta}=-\Gamma Y^Ts$$

and skew symmetry makes $V=\tfrac12s^TMs+\tfrac12\tilde\theta^T\Gamma^{-1}\tilde\theta$ nonincreasing. Parameter convergence needs persistent excitation. Tracking convergence does not.

**Energy shaping and the Hamiltonian view.** Passivity-based control (PBC) modifies the closed-loop energy function to $H_d(q,p)$ with a desired minimum, then injects damping. In the **Interconnection and Damping Assignment (IDA-PBC)** method, the target closed loop is a port-Hamiltonian system with assigned structure matrices, and the control law solves a matching partial differential equation. For a pendulum-like underactuated system (cart-pole, Furuta pendulum), energy-based swing-up followed by local stabilization combines an energy-pumping law $u\propto(E_d-E)\,\dot\theta\cos\theta$ with an LQR controller near the upright position.

#### Port-Hamiltonian Systems

Writing dynamics with inputs and outputs and separating energy storage, dissipation and routing:

$$\dot x = \big(J(x)-R(x)\big)\nabla H(x)+G(x)u,\qquad y=G(x)^T\nabla H(x)$$

where $J=-J^T$ (interconnection), $R=R^T\succeq0$ (dissipation), and $H$ the stored energy. The energy balance is $\dot H=-\nabla H^TR\nabla H+y^Tu\le y^Tu$. For a mechanical system with $x=(q,p)$:

$$J=\begin{bmatrix}0&I\\-I&0\end{bmatrix},\quad R=\begin{bmatrix}0&0\\0&B\end{bmatrix},\quad G=\begin{bmatrix}0\\I\end{bmatrix}$$

Interconnections of port-Hamiltonian systems through power-conjugate ports are again port-Hamiltonian, which supports modular modeling of multi-domain robots (mechanics, electrical drives, hydraulics).

**Key Points**

- The skew-symmetry property $\dot M-2C$ is the mathematical reason mechanical passivity proofs work. If a different factorization of $C$ is used in a controller, verify that this property still holds.
- Cancellation-based controllers (computed torque) assume an accurate model, including friction and payload. Passivity-based controllers are more tolerant of model error but typically have lower performance.
- Underactuated systems ($\dim\tau<n$) admit no complete feedback linearization in the manner of computed torque. Partial feedback linearization and energy methods apply.

### Extensions

**Rigid-body rotation on $SO(3)$.** Euler angles have singularities (gimbal lock). Use rotation matrices or quaternions and work on the manifold. The rotational Lagrangian in body angular velocity $\Omega$ is $\mathcal L=\tfrac12\Omega^T\mathbb I\Omega-V(R)$ with $\dot R=R\hat\Omega$, and the Euler–Poincaré equations replace the Euler–Lagrange equations:

$$\mathbb I\dot\Omega+\Omega\times\mathbb I\Omega=\tau_b$$

where $\hat\Omega$ denotes the skew-symmetric matrix with $\hat\Omega v=\Omega\times v$. This is the standard rigid-body (Euler) equation, and the rotational part of quadrotor and spacecraft models. The Hamiltonian counterpart uses the Lie–Poisson bracket on $\mathfrak{so}(3)^*$.

**Quadrotor via Lagrangian methods.** Position $p\in\mathbb R^3$, attitude $R\in SO(3)$, mass $m$, inertia $\mathbb I$, thrust $f$ along body $z$, body torques $\tau_b$:

$$m\ddot p=-mg\,e_3+fRe_3,\qquad \dot R=R\hat\Omega,\qquad \mathbb I\dot\Omega+\Omega\times\mathbb I\Omega=\tau_b$$

Geometric controllers on $SE(3)$ avoid Euler-angle singularities and give large-region stability guarantees.

**Flexible joints and links.** A flexible-joint robot has $2n$ DOF (link angles $q$ and motor angles $\theta$) with $\mathcal L$ including the joint spring energy $\tfrac12(q-\theta)^TK(q-\theta)$:

$$M(q)\ddot q+C(q,\dot q)\dot q+g(q)+K(q-\theta)=0,\qquad J_m\ddot\theta-K(q-\theta)=\tau$$

Distributed flexibility is handled with assumed-modes or finite-element discretization into a finite generalized-coordinate set.

**Contact and impacts.** Lagrangian systems with unilateral constraints $\varphi(q)\ge0$ are hybrid: continuous dynamics between impacts, plus an impact map that resets velocities. For a perfectly inelastic impact with normal Jacobian $\Phi_q$, the post-impact velocity is

$$\dot q^+ = \dot q^- - M^{-1}\Phi_q^T\big(\Phi_qM^{-1}\Phi_q^T\big)^{-1}\Phi_q\dot q^-$$

(for the case where the normal velocity is fully removed, ignoring friction and restitution). Energy is not conserved at impact, so variational integrators need explicit event handling.

**Continuum and field theories.** Lagrangian densities describe distributed systems (beams, membranes) and lead to partial differential equations via the variational principle. These form the basis of finite-element structural models used for flexible robots.

### Comparison of Formulations

| Aspect | Newton–Euler | Lagrangian | Hamiltonian |
| --- | --- | --- | --- |
| Fundamental quantity | Forces and torques on each body | Scalar $\mathcal L=T-V$ | Scalar $H(q,p)$ |
| State | Positions, velocities | $(q,\dot q)$ | $(q,p)$ |
| Equation form | $n$ second-order (after elimination) | $n$ second-order | $2n$ first-order |
| Constraint reactions | Appear explicitly | Eliminated (minimal coordinates) or multipliers | Eliminated or multipliers |
| Computational form | RNEA, $O(n)$ | $O(n^3)$ or worse symbolically; recursive variants exist | Same dynamics; suits symplectic integration |
| Best use | Real-time dynamics computation | Analytic derivation, control design, structure analysis | Conservation laws, geometric integration, port-Hamiltonian control |

**Equivalence.** For a regular Lagrangian, the three formulations produce identical trajectories. They differ in convenience and in the structure each makes visible.

### Practical Workflow

```mermaid
flowchart LR
    A["Define system, frames, DOF"] --> B["Select generalized coordinates"]
    B --> C["Write T and V symbolically"]
    C --> D["Apply Euler-Lagrange with generalized forces"]
    D --> E["Extract M, C, g; verify skew symmetry"]
    E --> F{"Simulation or control design?"}
    F -- "Simulation" --> G["Choose integrator (symplectic or variational for conservative)"]
    F -- "Control" --> H["Passivity-based or model-based control design"]
    G --> I["Check energy and momentum drift"]
    H --> J["Verify with Lyapunov analysis and simulation"]
    I --> K["Validate against experiment"]
    J --> K
```

**Practical guidance**

- **Verification checks.** (1) $M(q)$ symmetric positive definite over the workspace. (2) $\dot M-2C$ skew-symmetric, checked numerically at random $(q,\dot q)$. (3) Energy balance $\dot E=\dot q^T\tau$ in a frictionless simulation. (4) Limiting cases (a single link reduces to the pendulum). (5) Comparison against RNEA or a multibody library for the same parameters.
- **Symbolic-to-numeric pipeline.** Derive with SymPy or a CAS, then generate C or Python code for $M$, $C$ and $g$ (common subexpression elimination reduces cost). For larger chains, prefer recursive algorithms (RNEA, ABA, CRBA) through a library.
- **Parameter identification.** Use the linear parameterization $Y\theta$ with excitation trajectories. Only base (identifiable) parameter combinations can be recovered. Inertial parameters must also satisfy physical consistency (positive-definite inertia tensor, triangle inequality on principal moments).
- **Units and conventions.** Fix the angle-zero conventions, the sign of gravity and the frame of each inertia tensor explicitly. Most equation-of-motion errors come from mismatched conventions.
- **Friction and actuator limits.** The pure Lagrangian model excludes friction, backlash and saturation. Add them as generalized forces and revalidate passivity and stability arguments.

**Example (numerical verification of skew symmetry, two-link arm)**

```python
import numpy as np

p = dict(m1=1.0, m2=0.8, l1=0.5, lc1=0.25, lc2=0.2, I1=0.02, I2=0.015)
alpha = p["I1"] + p["I2"] + p["m1"]*p["lc1"]**2 + p["m2"]*(p["l1"]**2 + p["lc2"]**2)
beta  = p["m2"]*p["l1"]*p["lc2"]
delta = p["I2"] + p["m2"]*p["lc2"]**2

def M(q):
    c2 = np.cos(q[1])
    return np.array([[alpha + 2*beta*c2, delta + beta*c2],
                     [delta + beta*c2,   delta]])

def C(q, dq):
    s2 = np.sin(q[1])
    return np.array([[-beta*s2*dq[1], -beta*s2*(dq[0] + dq[1])],
                     [ beta*s2*dq[0],  0.0]])

def Mdot(q, dq):
    return np.array([[-2*beta*np.sin(q[1])*dq[1], -beta*np.sin(q[1])*dq[1]],
                     [-beta*np.sin(q[1])*dq[1],    0.0]])

rng = np.random.default_rng(1)
worst = 0.0
for _ in range(1000):
    q, dq = rng.uniform(-np.pi, np.pi, 2), rng.uniform(-3, 3, 2)
    S = Mdot(q, dq) - 2*C(q, dq)
    worst = max(worst, np.max(np.abs(S + S.T)))
print("max |S + S^T| =", worst)
print("min eig M over samples > 0:",
      min(np.linalg.eigvalsh(M(rng.uniform(-np.pi, np.pi, 2))).min() for _ in range(1000)) > 0)
```

**Output**

```text
max |S + S^T| = ~1e-16 (numerical zero)
min eig M over samples > 0: True
```

### Common Pitfalls

- Treating a nonholonomic constraint like a holonomic one: substituting it into $\mathcal L$ before deriving the equations yields the wrong dynamics.
- Building $C(q,\dot q)$ by an arbitrary factorization and then assuming $\dot M-2C$ is skew-symmetric. Use the Christoffel construction or verify numerically.
- Including a non-conservative force (friction, actuator torque) in $V$, or double counting a gravity term in both $V$ and $Q$.
- Confusing generalized velocity $\dot q$ with momentum $p$ when passing between formulations. They coincide only for unit mass.
- Using Euler angles for arbitrary 3D orientation, where singularities cause $M(q)$ to lose rank.
- Assuming $H=T+V$ when the Lagrangian is explicitly time-dependent or the kinetic energy is not purely quadratic in velocities (as in rotating frames or gyroscopic systems).
- Integrating a conservative system with RK4 or Euler over long horizons and misreading the energy drift as physical dissipation.
- Applying explicit Störmer–Verlet to a configuration-dependent mass matrix and expecting symplectic behavior.
- Ignoring constraint drift in DAE simulations of closed chains, or setting Baumgarte gains too high (introducing artificial stiffness).
- Over-trusting cancellation-based control (computed torque) when the inertia parameters, friction or payload are uncertain.
- Omitting actuator rotor inertia and gear ratio effects, which dominate the effective inertia at high reduction ratios.
- Overlooking that an energy-conserving model with wrong sign conventions can still conserve energy, so energy checks alone do not prove correctness.

**Conclusion**

Lagrangian mechanics turns dynamics derivation into a scalar-energy calculation over generalized coordinates. Constraint forces disappear (or are handled systematically with multipliers), and the standard robot equation $M(q)\ddot q+C\dot q+g=\tau$ follows, together with the structural properties (positive-definite $M$, skew-symmetric $\dot M-2C$, linear parameterization) that support passivity-based, adaptive and model-based control. Hamiltonian mechanics recasts the same physics as first-order flow on phase space, exposing conservation laws, Poisson structure, symplectic geometry and the port-Hamiltonian framework that composes multi-domain models and shapes energy in controllers. The formulations are equivalent for regular systems, so the choice is one of convenience: Lagrangian for derivation and analysis, Newton–Euler recursions for real-time computation, Hamiltonian and variational structure for long-term structure-preserving simulation and geometric control. Reliable use requires careful handling of constraints (holonomic versus nonholonomic), non-conservative forces, manifold-valued configurations, and numerical integrators matched to the structure of the problem.

**Related Topics**

- Recursive Newton–Euler, Articulated Body and Composite Rigid Body algorithms
- Nonholonomic mechanics and control: Chow's theorem, chained forms, motion planning for mobile robots
- Geometric mechanics: Lie groups, Euler–Poincaré and Lie–Poisson reduction
- Variational and Lie-group integrators for rigid-body and multibody systems
- Port-Hamiltonian modeling and IDA-PBC design
- Hamilton–Jacobi theory, action–angle variables and averaging methods
- Contact mechanics and hybrid dynamical systems with impacts
- Flexible-joint and flexible-link robot modeling and control
- Dynamic parameter identification and excitation trajectory design
- Optimal control from the Hamiltonian viewpoint: Pontryagin's maximum principle and the Hamilton–Jacobi–Bellman equation