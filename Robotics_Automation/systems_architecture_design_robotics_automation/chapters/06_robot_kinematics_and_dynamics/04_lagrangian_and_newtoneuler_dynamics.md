## Lagrangian and Newton-Euler Dynamics


### Definition and Scope

Robot dynamics describes the relationship between forces/torques applied at the joints and the resulting motion (accelerations, velocities, positions) of the manipulator — extending kinematics (which describes motion geometrically) to account for mass, inertia, and the forces required to produce that motion. Lagrangian dynamics and Newton-Euler dynamics are the two dominant, formally equivalent formulations for deriving a manipulator's equations of motion, differing fundamentally in their derivation approach: Lagrangian mechanics works from scalar energy functions, while Newton-Euler mechanics works from vector force/torque balance propagated link-by-link.

**Key Points**

- Both formulations produce the identical equations of motion for a given manipulator — they are mathematically equivalent, differing in derivation method and computational structure, not in the physics they capture
- Lagrangian dynamics is generally preferred for deriving compact, symbolic closed-form equations of motion useful for analysis and control-law design; Newton-Euler dynamics is generally preferred for efficient numerical (recursive) computation in real-time control
- Both are prerequisites for model-based control techniques (computed-torque/feedback linearization, as covered under nonlinear control) and for dynamic simulation

---

### 1. The Manipulator Equations of Motion

Regardless of derivation method, a serial manipulator's dynamics are expressed in the standard form:

$$M(q)\ddot{q} + C(q,\dot{q})\dot{q} + G(q) = \tau$$

where $q, \dot{q}, \ddot{q} \in \mathbb{R}^n$ are joint position, velocity, and acceleration; $M(q)$ is the $n\times n$ symmetric positive-definite mass/inertia matrix (configuration-dependent, capturing how joint accelerations relate to required torques); $C(q,\dot{q})\dot{q}$ is the vector of Coriolis and centrifugal torques (quadratic in velocity); $G(q)$ is the vector of gravitational torques; and $\tau$ is the vector of applied joint torques/forces. This structural form is the common target of both Lagrangian and Newton-Euler derivations, and directly underlies the "computed torque" feedback linearization control law introduced under nonlinear control methods.

---

### 2. Lagrangian Dynamics

#### 2.1 Core Concept: Energy-Based Formulation

Lagrangian mechanics derives equations of motion from a single scalar function, the Lagrangian $L = T - V$, where $T$ is the system's total kinetic energy and $V$ is its total potential energy (gravitational, and elastic if compliant elements are present), both expressed as functions of the generalized coordinates $q$ and generalized velocities $\dot{q}$.

#### 2.2 Euler-Lagrange Equation

The equations of motion follow from applying the Euler-Lagrange equation to each generalized coordinate $q_i$:

$$\frac{d}{dt}\left(\frac{\partial L}{\partial \dot{q}_i}\right) - \frac{\partial L}{\partial q_i} = \tau_i$$

applied independently for each $i = 1, \ldots, n$, where $\tau_i$ is the generalized force (joint torque or force) associated with coordinate $q_i$. This differentiation of a single scalar energy function, rather than explicit vector force/torque balancing at each link, is the defining characteristic of the Lagrangian approach.

#### 2.3 Kinetic and Potential Energy for a Serial Manipulator

$$T = \frac{1}{2}\dot{q}^T M(q) \dot{q} = \frac{1}{2}\sum_{i=1}^{n}\left(m_i v_{c_i}^T v_{c_i} + \omega_i^T I_i \omega_i\right)$$

where $m_i$ is link $i$'s mass, $v_{c_i}$ is its center-of-mass linear velocity, $\omega_i$ is its angular velocity, and $I_i$ is its inertia tensor (about its center of mass) — each expressed as a function of $q$ and $\dot{q}$ via the forward kinematics/Jacobian relationships for that link. The mass matrix $M(q)$ emerges directly from collecting the quadratic-in-$\dot{q}$ terms of this total kinetic energy expression. Potential energy $V(q) = \sum_i m_i g \, h_{c_i}(q)$ sums each link's gravitational potential energy based on its center-of-mass height $h_{c_i}$, itself a function of joint configuration via forward kinematics.

**Key Points**

- The mass matrix $M(q)$ is directly extractable from the kinetic energy expression's quadratic form in $\dot{q}$, without needing separate force-balance bookkeeping
- The gravity vector $G(q)$ arises directly as the gradient of potential energy, $G(q) = \partial V/\partial q$, providing a clean, systematic derivation path
- The Coriolis/centrifugal matrix $C(q,\dot{q})$ is derived from the remaining (non-mass-matrix, non-gravity) terms of the Euler-Lagrange differentiation, typically via Christoffel symbols of the mass matrix — a more algebraically involved step than the mass matrix or gravity vector derivations

#### 2.4 Advantages and Typical Use

Lagrangian derivation is generally favored for symbolic/analytical work — deriving closed-form equations of motion for a specific manipulator, understanding the physical/energetic structure of the dynamics, and as the standard pedagogical approach — because it works directly from physically intuitive scalar energy expressions rather than requiring careful vector bookkeeping of internal joint reaction forces between links.

**Example**

For a single-link pendulum (mass $m$, link length $l$ to center of mass, angle $\theta$ from vertical), the kinetic energy is $T = \frac{1}{2}ml^2\dot\theta^2$ and potential energy is $V = mgl\cos\theta$ (or $-mgl\cos\theta$ depending on sign convention). Applying the Euler-Lagrange equation directly yields $ml^2\ddot\theta + mgl\sin\theta = \tau$ — the standard pendulum equation of motion — derived purely from differentiating these two scalar energy expressions, without any explicit force/torque balance bookkeeping at the link level.

---

### 3. Newton-Euler Dynamics

#### 3.1 Core Concept: Recursive Force/Torque Balance

Newton-Euler dynamics derives the equations of motion by applying Newton's second law (for translational motion) and Euler's equation (for rotational motion) to each link individually, propagating kinematic quantities (velocities, accelerations) forward through the kinematic chain and then propagating forces/torques backward, exploiting the serial structure of the manipulator for computational efficiency.

$$F_i = m_i a_{c_i}, \qquad N_i = I_i \dot{\omega}_i + \omega_i \times (I_i \omega_i)$$

where $F_i, N_i$ are the net force and torque on link $i$, $a_{c_i}$ is its center-of-mass linear acceleration, and the second (Euler's) equation includes the gyroscopic coupling term $\omega_i \times (I_i \omega_i)$ arising from rotational motion in a non-principal or rotating frame.

#### 3.2 The Recursive Newton-Euler Algorithm (RNEA)

The standard, highly efficient computational procedure structured as two sequential passes through the kinematic chain:

1. **Forward (Outward) Recursion:** Starting from the base (link 0, typically stationary) and propagating outward to the end-effector, compute each link's angular velocity, angular acceleration, and linear acceleration recursively from the previous link's values plus the current joint's velocity/acceleration contribution — directly reusing the same kinematic relationships (Jacobian columns) underlying forward kinematics and velocity kinematics.
2. **Backward (Inward) Recursion:** Starting from the end-effector (where external forces, if any, are applied) and propagating inward to the base, compute each link's required joint force/torque from Newton-Euler force/torque balance, given the link's own inertial force/torque requirement (from the forward pass) plus the reaction force/torque transmitted from the next link outward.

This two-pass structure gives RNEA its defining computational advantage: it computes the required joint torques $\tau$ directly in $O(n)$ time (linear in the number of joints/links), without ever explicitly forming the full $M(q)$, $C(q,\dot{q})$, $G(q)$ matrices — a substantially more computationally efficient path to $\tau$ given known $q, \dot{q}, \ddot{q}$ than symbolically deriving and then numerically evaluating the full Lagrangian-form equations of motion.

#### 3.3 Inverse vs. Forward Dynamics

- **Inverse Dynamics:** Given desired $q, \dot{q}, \ddot{q}$, compute the required $\tau$ — directly what RNEA computes, and the form most directly useful for model-based control (feedforward torque computation, computed-torque control).
- **Forward Dynamics:** Given applied $\tau$ (and current $q, \dot{q}$), compute the resulting $\ddot{q}$ — required for dynamic simulation, typically computed either by forming and inverting the mass matrix ($\ddot{q} = M(q)^{-1}(\tau - C\dot{q} - G)$, requiring $M(q)$ to be explicitly available, e.g., from a Lagrangian-derived model or via the Composite Rigid Body Algorithm) or via the Articulated Body Algorithm (an $O(n)$ recursive forward-dynamics method analogous in computational structure to RNEA's efficiency).

**Key Points**

- RNEA's $O(n)$ computational complexity for inverse dynamics is the primary reason Newton-Euler (rather than symbolic Lagrangian evaluation) is the standard method for real-time torque computation in model-based robotic control
- Inverse dynamics (torque from motion) is computationally direct via RNEA; forward dynamics (motion from torque, needed for simulation) requires either explicit mass matrix inversion or a separate dedicated recursive algorithm
- The gyroscopic coupling term in Euler's equation is a genuinely 3D rotational effect with no counterpart in simpler planar dynamics treatments, and becomes increasingly significant for manipulators with high angular velocities or highly non-spherical link inertia distributions

---

### 4. Comparative Analysis: Lagrangian vs. Newton-Euler

| Aspect | Lagrangian | Newton-Euler (RNEA) |
| --- | --- | --- |
| Derivation basis | Scalar energy functions (kinetic, potential) | Vector force/torque balance per link |
| Output form | Symbolic, closed-form $M(q), C(q,\dot q), G(q)$ | Direct numerical torque values (no explicit matrices) |
| Computational complexity (symbolic derivation) | Can become algebraically complex for many-DOF systems | N/A — recursive numerical procedure, not typically used symbolically |
| Computational complexity (numerical evaluation) | $O(n^2)$ to $O(n^3)$ depending on exploitation of structure | $O(n)$ — linear in joint count |
| Typical use case | Analysis, control-law design, understanding dynamic structure | Real-time inverse dynamics computation, simulation engines |
| Physical insight | High — energy-based terms map directly to physical concepts | Lower — forces/torques computed link-by-link without an aggregate energy view |

Both formulations are provably equivalent — applied correctly to the same physical manipulator, they yield identical $M(q), C(q,\dot{q}), G(q)$ (or identical numerical torque outputs for the same motion) — making the choice between them a matter of computational and analytical convenience rather than differing physical assumptions.

---

### 5. Dynamics Derivation and Computation Pipeline

```mermaid
flowchart TD
    A[Manipulator Physical Parameters: masses, inertias, link geometry] --> B{Derivation Approach}
    B -->|Energy-Based| C[Lagrangian: Compute T and V]
    B -->|Force-Based, Recursive| D[Newton-Euler: RNEA]
    C --> E[Apply Euler-Lagrange Equation]
    E --> F[Symbolic M(q), C(q,q_dot), G(q)]
    D --> G[Forward Recursion: Propagate Velocity/Acceleration Base to Tip]
    G --> H[Backward Recursion: Propagate Force/Torque Tip to Base]
    H --> I[Numerical Joint Torques tau]
    F --> J{Use Case}
    I --> J
    J -->|Control Law Design, Analysis| K[Computed Torque / Feedback Linearization]
    J -->|Real-Time Inverse Dynamics| L[Feedforward Torque Command]
    J -->|Simulation| M[Forward Dynamics: Solve for q_double_dot]
```

---

### 6. RNEA Forward/Backward Recursion Diagram (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<title>Recursive Newton-Euler Algorithm: Forward and Backward Passes (svg_diagram)</title>
<rect x="10" y="10" width="680" height="280" fill="#ffffff" stroke="#333333" stroke-width="1" />
<text x="350" y="30" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Recursive Newton-Euler Algorithm (svg_diagram)</text>
<circle cx="80" cy="150" r="10" fill="#333333" />
<text x="80" y="180" font-size="11" text-anchor="middle" font-family="sans-serif">base (link 0)</text>
<line x1="90" y1="150" x2="220" y2="150" stroke="#333333" stroke-width="2" />
<circle cx="230" cy="150" r="8" fill="#1f6f9f" />
<text x="230" y="130" font-size="10" text-anchor="middle" font-family="sans-serif">link 1</text>
<line x1="240" y1="150" x2="370" y2="150" stroke="#333333" stroke-width="2" />
<circle cx="380" cy="150" r="8" fill="#1f6f9f" />
<text x="380" y="130" font-size="10" text-anchor="middle" font-family="sans-serif">link 2</text>
<line x1="390" y1="150" x2="520" y2="150" stroke="#333333" stroke-width="2" />
<circle cx="530" cy="150" r="8" fill="#1f6f9f" />
<text x="530" y="130" font-size="10" text-anchor="middle" font-family="sans-serif">end-effector</text>
<path d="M80,190 C150,220 450,220 530,190" fill="none" stroke="#5cb85c" stroke-width="2" marker-end="url(#arrowN)" />
<text x="300" y="235" font-size="11" text-anchor="middle" font-family="sans-serif" fill="#5cb85c">Forward pass: velocity, acceleration (base → tip)</text>
<path d="M530,110 C450,80 150,80 80,110" fill="none" stroke="#d9534f" stroke-width="2" marker-end="url(#arrowN)" />
<text x="300" y="70" font-size="11" text-anchor="middle" font-family="sans-serif" fill="#d9534f">Backward pass: force, torque (tip → base)</text>
</svg>

---

### 7. Practical Selection Guidance

- **Use Lagrangian derivation when:** deriving symbolic equations of motion for analysis, control-law design (understanding the structure of $M(q)$, $C(q,\dot{q})$, $G(q)$ for feedback linearization or LQR/MPC linearization), or when the physical/energetic insight the method provides directly aids understanding the system.
- **Use Newton-Euler (RNEA) when:** real-time numerical torque computation is required (feedforward computed-torque control, high-rate dynamic simulation), where $O(n)$ computational efficiency and direct numerical output (without needing to symbolically form and then numerically evaluate full matrices) are the primary requirements.
- **In practice:** many robotics software libraries and simulation engines use Lagrangian-derived (or Lagrangian-equivalent, structurally-organized) equations for control-law analysis and design documentation, while using RNEA-based (or Articulated Body Algorithm-based) recursive numerical methods internally for actual real-time torque/dynamics computation — reflecting each method's respective analytical versus computational strengths.

**Conclusion**

Lagrangian and Newton-Euler dynamics provide two mathematically equivalent but structurally distinct paths to a manipulator's equations of motion: Lagrangian mechanics derives the standard $M(q)\ddot{q} + C(q,\dot{q})\dot{q} + G(q) = \tau$ form directly from scalar kinetic and potential energy expressions via the Euler-Lagrange equation, favored for symbolic analysis and control-law derivation, while Newton-Euler mechanics derives the identical physics through a recursive link-by-link force/torque balance (the Recursive Newton-Euler Algorithm), favored for its $O(n)$ computational efficiency in real-time inverse dynamics computation. Both are foundational prerequisites for model-based robotic control techniques — most directly the computed-torque feedback linearization approach — and for dynamic simulation, with the choice between them driven by whether the immediate need is analytical/symbolic insight or efficient real-time numerical computation.

**Related Topics**

- Computed-torque (feedback linearization) control using derived dynamic models
- Composite Rigid Body Algorithm for efficient mass matrix computation
- Articulated Body Algorithm for O(n) forward dynamics computation
- Christoffel symbols and systematic derivation of the Coriolis/centrifugal matrix
- Dynamic parameter identification: estimating mass, inertia, and friction from data
- Lagrangian dynamics for systems with kinematic constraints (constrained/closed-chain mechanisms)
- Floating-base dynamics formulations for legged and mobile robots
- Real-time dynamics simulation engines and their internal algorithm choices