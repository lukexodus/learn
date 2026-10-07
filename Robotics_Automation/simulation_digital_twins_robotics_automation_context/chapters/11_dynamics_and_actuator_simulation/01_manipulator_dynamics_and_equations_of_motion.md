## Manipulator Dynamics and Equations of Motion


### Overview

While kinematics describes the geometric relationship between joint variables and end-effector pose without reference to forces, manipulator dynamics describes how joint torques (or forces) relate to joint accelerations, velocities, and positions — the physical laws governing motion under actuation, gravity, and inertia. The equations of motion are the mathematical core of every physics-based robot simulator, forming the basis for both **forward dynamics** (predicting motion from applied torques, used for simulation) and **inverse dynamics** (computing required torques from a desired motion, used for control and torque feedforward).

---

### The Standard Equations of Motion

For an $n$-joint manipulator, the equations of motion are most commonly written in the following matrix form:

$$M(\theta)\ddot{\theta} + C(\theta, \dot{\theta})\dot{\theta} + g(\theta) = \tau$$

where:

- $M(\theta) \in \mathbb{R}^{n \times n}$ is the **mass/inertia matrix** — symmetric and positive definite, configuration-dependent, encoding the manipulator's effective inertia as felt at each joint.
- $C(\theta, \dot{\theta}) \in \mathbb{R}^{n \times n}$ is the **Coriolis and centrifugal matrix**, capturing velocity-dependent coupling forces between joints.
- $g(\theta) \in \mathbb{R}^n$ is the **gravity vector**, the joint torques required to statically hold the manipulator against gravity at configuration $\theta$.
- $\tau \in \mathbb{R}^n$ is the vector of applied joint torques/forces (from actuators).

An extended form used when external forces act on the end-effector (e.g., contact, payload interaction) adds a Jacobian-transpose mapping term:

$$M(\theta)\ddot{\theta} + C(\theta, \dot{\theta})\dot{\theta} + g(\theta) + J^T(\theta) F_{\text{ext}} = \tau$$

where $F_{\text{ext}} \in \mathbb{R}^6$ is an external wrench (force/torque) applied at the end-effector and $J^T$ maps it into equivalent joint-space torques.

---

### Mass/Inertia Matrix Properties

$M(\theta)$ has several structural properties exploited heavily in simulation and control implementations:

- **Symmetric and positive definite** at every configuration, a direct consequence of kinetic energy being a positive quadratic form: $T = \frac{1}{2}\dot\theta^T M(\theta) \dot\theta > 0$ for any nonzero $\dot\theta$.
- **Configuration-dependent**: unlike a fixed mass in linear dynamics, $M(\theta)$ changes as the arm's geometry changes (e.g., extending a linkage increases effective inertia at the base joint).
- **Diagonal dominance varies by joint proximity to the base**: base joints generally carry higher effective inertia than distal joints, since they must accelerate the mass of all downstream links.

The relationship $\dot{M} - 2C$ being **skew-symmetric** (under a standard, consistent choice of $C$) is a well-known structural property used in proving stability of many model-based controllers (e.g., computed-torque and passivity-based control), since it guarantees the associated quadratic form contributes no net energy — this is a standard textbook result for the Lagrangian-derived form of $C$, though the specific matrix $C$ obtained is not unique unless a particular (Christoffel-symbol-based) construction is used.

---

### Derivation Approaches

#### Euler-Lagrange Formulation

Derives the equations of motion from the manipulator's total kinetic energy $T(\theta,\dot\theta)$ and potential energy $V(\theta)$ via the Lagrangian $\mathcal{L} = T - V$:

$$\frac{d}{dt}\left(\frac{\partial \mathcal{L}}{\partial \dot\theta_i}\right) - \frac{\partial \mathcal{L}}{\partial \theta_i} = \tau_i$$

This approach is conceptually clean and directly yields the $M$, $C$, $g$ matrices in closed symbolic form, making it well-suited to deriving equations of motion by hand or via symbolic computation (e.g., using a computer algebra system) for manipulators with a small number of joints. It scales poorly computationally for many-joint manipulators, since the symbolic expressions for $C$ in particular grow rapidly in complexity with joint count.

#### Newton-Euler Formulation (Recursive)

Derives the same equations via a recursive two-pass algorithm applied link-by-link along the kinematic chain:

1. **Forward recursion** (base to tip): propagate link velocities and accelerations using the kinematic chain (leveraging the same DH or PoE transforms used for forward kinematics).
2. **Backward recursion** (tip to base): propagate forces and torques back through the chain using Newton's second law and Euler's rotational equation for each link, accumulating the joint torque required at each joint.

This is the standard basis for the **Recursive Newton-Euler Algorithm (RNEA)**, which computes **inverse dynamics** — joint torques from known/desired positions, velocities, and accelerations — in $O(n)$ time, linear in the number of joints, making it dramatically more computationally efficient than symbolic Lagrangian derivation for manipulators with many joints, and it is the algorithm used internally by essentially every modern rigid-body dynamics library (Pinocchio, RBDL, Drake, MuJoCo's internal computations) for inverse dynamics.

```mermaid
flowchart TD
    A[Joint positions, velocities, accelerations: theta, theta_dot, theta_ddot] --> B[Forward pass: base to tip]
    B --> C[Propagate link velocities using kinematic chain]
    C --> D[Propagate link accelerations including gravity as base acceleration]
    D --> E[Backward pass: tip to base]
    E --> F[Compute net force and torque on each link via Newton-Euler equations]
    F --> G[Project link force/torque onto joint axis]
    G --> H[Accumulate joint torque tau for each joint]
    H --> I[Output: full joint torque vector tau]
```

---

### Forward Dynamics: From Torques to Motion

Simulation requires the inverse relationship: given applied torques $\tau$, compute resulting joint accelerations $\ddot\theta$ for numerical integration. Rearranging the equations of motion:

$$\ddot{\theta} = M(\theta)^{-1}\left(\tau - C(\theta,\dot\theta)\dot\theta - g(\theta)\right)$$

Direct computation requires explicitly forming and inverting $M(\theta)$ — an $O(n^3)$ operation if done naively via general matrix inversion. In practice, most simulators avoid explicit matrix inversion in favor of the **Articulated Body Algorithm (ABA)**, a recursive $O(n)$ method (analogous in structure to RNEA but computing forward rather than inverse dynamics) that is the standard forward-dynamics algorithm in most modern physics engines and dynamics libraries, since it scales linearly with joint count rather than cubically.

```python
def forward_dynamics_naive(M, C, g, theta_dot, tau):
    """
    Naive O(n^3) forward dynamics via explicit matrix inversion.
    For production simulation, prefer a recursive O(n) algorithm
    such as the Articulated Body Algorithm provided by a dynamics library.
    """
    coriolis_term = C @ theta_dot
    net_torque = tau - coriolis_term - g
    theta_ddot = np.linalg.solve(M, net_torque)  # solve is more stable than explicit inverse
    return theta_ddot
```

---

### Numerical Integration for Simulation

Given $\ddot\theta$ from forward dynamics, a simulator integrates forward in time to update $\theta, \dot\theta$. Common integration schemes, in increasing order of typical accuracy and computational cost:

| Integrator | Order | Characteristics |
| --- | --- | --- |
| Explicit Euler | 1st | Simple, but energy-drifting and can be unstable at larger timesteps |
| Semi-implicit (symplectic) Euler | 1st | Better energy behavior than explicit Euler at comparable cost; common default in many physics engines |
| Runge-Kutta 4 (RK4) | 4th | Much higher accuracy per step, but 4x the dynamics evaluations per step |
| Implicit / variational integrators | varies | Better long-term energy/momentum conservation; more complex to implement, higher per-step cost |

Physics engines popular in robotics simulation (MuJoCo, Bullet, ODE, Isaac Sim's PhysX backend) each default to specific integrator choices and timestep sizes tuned for their contact-solving approach, and the exact integrator, default timestep, and numerical stability characteristics vary by engine and by configuration; this should be verified against current engine documentation rather than assumed, since integrator choice materially affects both stability and how closely simulated dynamics match the continuous-time equations above. [Unverified: exact default settings per engine version.]

---

### Symbolic vs. Recursive Computation in Practice

| Approach | Time complexity | Best suited for |
| --- | --- | --- |
| Lagrangian (symbolic, by hand/CAS) | Grows rapidly with $n$ | Small manipulators (2-3 DOF), analytical study, teaching |
| RNEA (inverse dynamics) | $O(n)$ | Real-time inverse dynamics, feedforward torque control |
| Articulated Body Algorithm (forward dynamics) | $O(n)$ | Real-time forward simulation of multi-joint chains |
| Composite Rigid Body Algorithm (for $M(\theta)$ alone) | $O(n^2)$ to $O(n^3)$ depending on implementation | When the explicit mass matrix itself is needed (e.g., for model-based control gains) |

Modern rigid-body dynamics libraries (Pinocchio, RBDL) expose all of these as separate, optimized functions (e.g., `computeRNEA`, `computeABA`, `crba` for the mass matrix) rather than requiring the user to derive symbolic $M$, $C$, $g$ by hand — a substantial practical advantage for any manipulator beyond a few DOF. [Unverified: specific function names and API details are library- and version-specific and should be checked against current documentation.]

---

### Worked Example: Single-Link Pendulum (Simplest Nontrivial Case)

For a single revolute joint with a point mass $m$ at distance $l$ from the joint, subject to gravity $g_0$:

$$M = ml^2, \qquad C = 0, \qquad g(\theta) = m g_0 l \sin\theta$$

giving the familiar pendulum equation of motion:

$$ml^2 \ddot\theta + m g_0 l \sin\theta = \tau$$

This trivial case is a standard first validation target for any custom dynamics implementation: setting $\tau = 0$ should reproduce simple pendulum oscillation (for small angles, approximately simple harmonic motion with period $2\pi\sqrt{l/g_0}$), a useful sanity check before trusting a multi-joint dynamics implementation.

---

### Dynamic Parameter Identification

The equations of motion depend on **inertial parameters** per link — mass, center of mass location, and the $3\times3$ inertia tensor (10 parameters per link: 1 mass, 3 CoM coordinates, 6 independent inertia tensor entries). For simulation fidelity, these parameters are obtained either from:

- **CAD-derived values**: extracted directly from a solid model, generally accurate for mass and geometry-based inertia but can miss motor/gearbox/wiring mass not modeled in CAD.
- **System identification (dynamic parameter identification)**: exciting the real robot through a set of trajectories, measuring joint torques and motion, and solving a linear least-squares problem (since the equations of motion are linear in the inertial parameters, a key structural fact enabling this) to estimate the parameters that best explain observed torque/motion data.

A persistent practical issue is that not all 10 parameters per link are independently observable from external torque/motion measurements alone — only certain **linear combinations** of inertial parameters (the identifiable/"base" parameters) affect the dynamics in an observable way, meaning identified parameter sets often differ from true physical values while still reproducing correct dynamic behavior. [Unverified: the specific number and structure of identifiable base parameters is robot-geometry-dependent and determined via the specific identification procedure's regressor rank analysis.]

---

### Relevance to Digital Twins and Simulation Fidelity

- **Forward dynamics is the simulation engine's core loop**: every physics-based robot simulator repeatedly solves forward dynamics (torques → accelerations) and integrates, meaning any digital twin's fidelity to the physical robot's motion depends directly on the accuracy of $M$, $C$, $g$ (from inertial parameters) and the fidelity of the actuator model feeding $\tau$.
- **Inverse dynamics enables torque feedforward control**: many high-performance robot controllers compute a feedforward torque via RNEA (using the desired trajectory's $\theta, \dot\theta, \ddot\theta$) and add a feedback correction term, substantially improving tracking accuracy over feedback-only control — a technique commonly validated first in simulation using the same equations of motion before deployment.
- **Model mismatch as a primary sim-to-real gap source**: discrepancies between a digital twin's identified/CAD-derived dynamic parameters and the true physical robot's parameters (including unmodeled effects like joint friction, cable drag, or motor cogging torque, which are not part of the rigid-body equations of motion above) are a common and well-documented source of sim-to-real transfer failure, motivating the friction and actuator dynamics modeling that typically supplements the rigid-body equations of motion in higher-fidelity simulation.
- **Computational cost in real-time simulation**: since forward dynamics is evaluated at every simulation timestep, the choice between $O(n)$ recursive algorithms and naive matrix-inversion approaches has direct real-time performance implications, particularly for high-DOF systems (humanoids, dual-arm setups) simulated at high control-loop frequencies.

---

### Torque Balance Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" font-family="Helvetica, Arial, sans-serif">
<title>Joint Torque Balance: Inertial, Coriolis, Gravity, and Applied Terms (svg_diagram)</title>
<rect x="0" y="0" width="700" height="340" fill="#ffffff" />
<text x="20" y="28" font-size="15" font-weight="bold" fill="#1a1a1a">Manipulator Equation of Motion: Torque Balance (svg_diagram)</text>

<rect x="40" y="80" width="120" height="60" rx="8" fill="#eaf2f8" stroke="#2980b9" stroke-width="2" />
<text x="55" y="105" font-size="12" fill="#1a1a1a">M(θ) θ̈</text>
<text x="50" y="125" font-size="9" fill="#555">Inertial torque</text>

<text x="170" y="118" font-size="18" fill="#333">+</text>

<rect x="195" y="80" width="150" height="60" rx="8" fill="#fdf2e9" stroke="#e67e22" stroke-width="2" />
<text x="205" y="105" font-size="12" fill="#1a1a1a">C(θ,θ̇) θ̇</text>
<text x="205" y="125" font-size="9" fill="#555">Coriolis / centrifugal</text>

<text x="355" y="118" font-size="18" fill="#333">+</text>

<rect x="380" y="80" width="120" height="60" rx="8" fill="#f4ecf7" stroke="#8e44ad" stroke-width="2" />
<text x="400" y="105" font-size="12" fill="#1a1a1a">g(θ)</text>
<text x="392" y="125" font-size="9" fill="#555">Gravity torque</text>

<text x="510" y="118" font-size="18" fill="#333">=</text>

<rect x="540" y="80" width="120" height="60" rx="8" fill="#d5f5e3" stroke="#27ae60" stroke-width="2" />
<text x="565" y="105" font-size="12" fill="#1a1a1a">τ</text>
<text x="552" y="125" font-size="9" fill="#555">Applied torque</text>

<line x1="120" y1="180" x2="580" y2="180" stroke="#2c3e50" stroke-width="1.5" marker-end="url(#fdArrow)" />
<text x="280" y="175" font-size="11" fill="#2c3e50">Inverse dynamics: known motion to required torque (RNEA)</text>
<line x1="580" y1="220" x2="120" y2="220" stroke="#c0392b" stroke-width="1.5" marker-end="url(#invArrow)" />
<text x="260" y="240" font-size="11" fill="#c0392b">Forward dynamics: applied torque to resulting acceleration (ABA)</text>
<text x="30" y="300" font-size="10" fill="#777">Both directions use the same underlying equations of motion, computed via different recursive algorithms.</text>

</svg>

---

**Related Topics**

- Recursive Newton-Euler Algorithm (RNEA) and Articulated Body Algorithm (ABA) in depth
- Actuator and transmission dynamics: motor models, gearbox friction, backlash
- Computed-torque and passivity-based control using the equations of motion
- Dynamic parameter identification and least-squares regressor design
- Contact dynamics and constraint-based forces in physics engines
- Floating-base dynamics for legged and mobile manipulators
- Numerical integrator selection and stability in real-time physics simulation