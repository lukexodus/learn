## Newton-Euler Recursive Dynamics

### Overview

The Recursive Newton-Euler Algorithm (RNEA) is the standard computationally efficient method for solving manipulator inverse dynamics — computing joint torques required to produce specified joint accelerations. It achieves $O(n)$ computational complexity (linear in the number of links) by propagating kinematic quantities outward along the chain and force/torque quantities inward, avoiding explicit construction of the full mass matrix $M(q)$, Coriolis matrix $C(q,\dot{q})$, and gravity vector $G(q)$ that appear in the closed-form manipulator equation of motion.

### Algorithm Structure

RNEA consists of two sequential passes over the kinematic chain, per timestep, given joint positions $q$, velocities $\dot{q}$, and desired accelerations $\ddot{q}$.

#### Pass 1: Outward (Forward) Recursion — Base to End-Effector

Propagates velocity and acceleration from the fixed base out to the end-effector, link by link.

**Key Points**

- For each link $i$ (from $i=1$ to $n$), computes angular velocity $\omega_i$, angular acceleration $\dot{\omega}_i$, and linear acceleration $\dot{v}_i$ of the link's center of mass, each expressed as a function of the corresponding quantities for link $i-1$ plus the joint $i$'s own motion contribution
- For a **revolute** joint $i$ with joint velocity $\dot{\theta}_i$ and acceleration $\ddot{\theta}_i$:

$$\omega_i = \omega_{i-1} + \dot{\theta}_i z_{i-1}$$



$$\dot{\omega}_i = \dot{\omega}_{i-1} + \ddot{\theta}_i z_{i-1} + \omega_{i-1} \times \dot{\theta}_i z_{i-1}$$

where $z_{i-1}$ is the joint axis direction (as in the Jacobian construction)

- Linear acceleration of each link's center of mass is computed similarly, incorporating both the transported acceleration from the previous link and centripetal/Coriolis contributions from the current link's angular velocity/acceleration acting on the position offset between links
- This pass requires only kinematic quantities (positions, velocities from forward kinematics) and does not yet involve mass or inertia

#### Pass 2: Inward (Backward) Recursion — End-Effector to Base

Propagates forces and torques from the end-effector back to the base, computing each joint's required torque.

**Key Points**

- For each link $i$ (from $i=n$ down to $i=1$), computes the net force $f_i$ and torque $n_i$ that link $i$ must exert on link $i-1$ (through the joint connecting them), based on:
  1. The inertial force/torque required to produce link $i$'s own computed acceleration (via the single-body Newton-Euler equations from the outward pass results): $F_i = m_i\dot{v}_{ci}$, $N_i = I_i\dot{\omega}_i + \omega_i \times (I_i\omega_i)$
  2. The force/torque transmitted from link $i+1$ onto link $i$ (already computed in the previous inward-recursion step, since the recursion proceeds from the tip backward)
- The final scalar joint torque $\tau_i$ is extracted by projecting the computed joint force/torque onto the joint's motion axis $z_{i-1}$: $\tau_i = n_i^Tz_{i-1}$ for a revolute joint, or $\tau_i = f_i^Tz_{i-1}$ for a prismatic joint

### Handling External Forces and Gravity

**Key Points**

- Gravity is incorporated by initializing the base link's linear acceleration in the outward pass to $-g$ (equivalent to treating gravity as an apparent base acceleration in the opposite direction, a standard trick avoiding a separate explicit gravity term throughout the recursion)
- External forces (e.g., a known contact force at the end-effector, such as a tool pressing against a workpiece) are incorporated as an initial condition on the inward recursion at the tip link, before backward-propagating through the remaining links exactly as with purely inertial forces

### RNEA Computational Complexity

**Key Points**

- Each link's computation in both passes involves a fixed, constant number of vector operations (cross products, matrix-vector products), independent of the total link count $n$
- Total complexity across both passes is therefore $O(n)$ — linear in the number of links — in contrast to naive dynamics formulations that explicitly construct and multiply the $n \times n$ mass matrix (generally $O(n^2)$ to $O(n^3)$ depending on the construction method), making RNEA the practical choice for real-time control even on manipulators with many joints or for full-body dynamics of highly articulated systems

### RNEA Two-Pass Recursion Flow

```mermaid
flowchart TD
    A[Input: q, qdot, qddot desired, external forces] --> B[Initialize base velocity/acceleration, incorporate gravity as base acceleration]
    B --> C[Outward pass: i = 1 to n]
    C --> D[Compute link i angular velocity omega_i]
    D --> E[Compute link i angular acceleration omega_dot_i]
    E --> F[Compute link i center-of-mass linear acceleration]
    F --> G{i less than n?}
    G -->|Yes: i = i+1| C
    G -->|No, outward pass complete| H[Initialize tip force/torque from external forces]
    H --> I[Inward pass: i = n to 1]
    I --> J[Compute link i inertial force/torque via Newton-Euler]
    J --> K[Add transmitted force/torque from link i+1]
    K --> L[Project onto joint axis: extract tau_i]
    L --> M{i greater than 1?}
    M -->|Yes: i = i-1| I
    M -->|No, inward pass complete| N[Full joint torque vector tau]
```

### RNEA Data Flow Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320">
\<style\>
.node { fill: #eef3fb; stroke: #4a6fa5; stroke-width: 1.5; }
.label { font-family: sans-serif; font-size: 12px; fill: #222; }
.fwd { font-family: sans-serif; font-size: 11px; fill: #2e7d32; font-weight: bold; }
.bwd { font-family: sans-serif; font-size: 11px; fill: #c62828; font-weight: bold; }
.small { font-family: sans-serif; font-size: 10px; fill: #444; }
\</style\>
<rect class="node" x="20" y="60" width="110" height="50" />
<text class="label" x="75" y="90" text-anchor="middle">Base</text>
<text class="small" x="30" y="105">v=0, ω=0</text>
<rect class="node" x="200" y="60" width="110" height="50" />
<text class="label" x="255" y="90" text-anchor="middle">Link 1</text>
<text class="small" x="210" y="105">ω₁, ω̇₁, v̇₁</text>
<rect class="node" x="380" y="60" width="110" height="50" />
<text class="label" x="435" y="90" text-anchor="middle">Link 2</text>
<text class="small" x="390" y="105">ω₂, ω̇₂, v̇₂</text>
<rect class="node" x="560" y="60" width="110" height="50" />
<text class="label" x="615" y="90" text-anchor="middle">Link n</text>
<text class="small" x="570" y="105">ωₙ, ω̇ₙ, v̇ₙ</text>
<line x1="130" y1="85" x2="200" y2="85" stroke="#2e7d32" stroke-width="2" marker-end="url(#fa)" />
<line x1="310" y1="85" x2="380" y2="85" stroke="#2e7d32" stroke-width="2" marker-end="url(#fa)" />
<line x1="490" y1="85" x2="560" y2="85" stroke="#2e7d32" stroke-width="2" marker-end="url(#fa)" />
<text class="fwd" x="350" y="40" text-anchor="middle">Outward pass: kinematics (velocity, acceleration)</text>
<rect class="node" x="560" y="180" width="110" height="50" />
<text class="label" x="615" y="210" text-anchor="middle">f_n, n_n</text>
<rect class="node" x="380" y="180" width="110" height="50" />
<text class="label" x="435" y="210" text-anchor="middle">f_2, n_2</text>
<rect class="node" x="200" y="180" width="110" height="50" />
<text class="label" x="255" y="210" text-anchor="middle">f_1, n_1</text>
<rect class="node" x="20" y="180" width="110" height="50" fill="#fdeecd" stroke="#b8860b" />
<text class="label" x="75" y="205" text-anchor="middle">τ output</text>
<text class="small" x="30" y="220">joint torques</text>
<line x1="560" y1="205" x2="490" y2="205" stroke="#c62828" stroke-width="2" marker-end="url(#ba)" />
<line x1="380" y1="205" x2="310" y2="205" stroke="#c62828" stroke-width="2" marker-end="url(#ba)" />
<line x1="200" y1="205" x2="130" y2="205" stroke="#c62828" stroke-width="2" marker-end="url(#ba)" />
<text class="bwd" x="350" y="270" text-anchor="middle">Inward pass: force/torque, extract tau_i per joint</text>
</svg>

### Forward Dynamics via RNEA (Articulated Body Algorithm Context)

**Key Points**

- RNEA directly solves inverse dynamics ($q, \dot{q}, \ddot{q} \rightarrow \tau$); solving forward dynamics ($\tau \rightarrow \ddot{q}$) using RNEA as a building block typically employs the **Articulated Body Algorithm (ABA)**, a related but distinct recursive algorithm that similarly achieves $O(n)$ complexity by propagating articulated-body inertias rather than assuming known accelerations
- A naive approach to forward dynamics — computing the full $M(q)$ matrix via $n$ repeated calls to RNEA (setting $\ddot{q}$ to unit basis vectors, subtracting gravity/Coriolis effects) followed by explicit matrix inversion — works but scales as $O(n^3)$ due to the matrix inversion, which is why ABA (not repeated RNEA calls) is the standard efficient approach for physics simulation forward dynamics

### Practical Considerations

- **Real-time control application**: RNEA's $O(n)$ complexity and lack of explicit matrix construction make it the standard method embedded in computed-torque control, feedforward dynamic compensation, and torque-based impedance control schemes running at control-loop rates of hundreds of Hz to kHz
- **Validation practice**: RNEA implementations are commonly validated by comparing the extracted $\tau_i$ values, at specific test configurations, against the equivalent closed-form $M(q)\ddot{q} + C(q,\dot{q})\dot{q} + G(q)$ expression (derived via the Lagrangian method or symbolic tools) for simple manipulators where both can be computed and cross-checked
- **Numerical precision**: since RNEA involves sequential recursive computation (each link's result depends on the prior link's result), floating-point error can accumulate along long kinematic chains; [Inference] this is generally a secondary concern relative to inertial parameter uncertainty in most practical manipulator control applications, though it may become more significant for very long chains or high-precision applications
- **Software implementation**: modern robotics dynamics libraries (e.g., Pinocchio, RBDL) implement RNEA (and the related ABA for forward dynamics) as optimized, often auto-differentiable routines directly from a robot's URDF or similar kinematic/inertial model description, avoiding manual per-link recursion coding

### Example

For a 3-link planar arm computing inverse dynamics at a specific instant where the arm is rotating with nonzero joint velocities and desired zero joint accelerations (i.e., solving for the torque required to maintain the current joint velocities against gravity and velocity-coupling effects):

1. Outward pass computes each link's angular velocity (accumulating each joint's own $\dot{\theta}_i$ onto the previous link's velocity) and the resulting centripetal/Coriolis-contributing accelerations, with base linear acceleration initialized to $-g$ to fold in gravity
2. Inward pass starts from link 3 (no external tip force assumed), computes its inertial force/torque via Newton-Euler using its mass and inertia, and propagates this back to link 2, which adds its own inertial contribution before propagating to link 1
3. The resulting $\tau_1, \tau_2, \tau_3$ (projections of the accumulated joint force/torque onto each joint's axis) represent the torques required to sustain the specified motion at that instant, inherently including gravity compensation and velocity-coupling (Coriolis/centrifugal) effects without those terms needing to be derived or coded separately

### Conclusion

The Recursive Newton-Euler Algorithm is the practical, efficient computational method for manipulator inverse dynamics, propagating kinematic quantities outward and force/torque quantities inward along the chain in $O(n)$ time. Its efficiency and direct incorporation of gravity, velocity-coupling, and external force effects (without explicitly constructing $M(q)$, $C(q,\dot{q})$, $G(q)$ separately) make it the standard underlying computation in real-time model-based manipulator control.

### Related Topics

- Rigid body dynamics fundamentals and the Newton-Euler equations
- Lagrangian formulation of robot dynamics (alternative derivation approach)
- Articulated Body Algorithm for efficient forward dynamics
- Computed-torque control using inverse dynamics
- Inertial parameter identification for accurate dynamics models
- Pinocchio, RBDL, and other rigid-body dynamics software libraries
- Floating-base dynamics extensions for mobile and legged robots