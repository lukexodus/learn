## Forward and Inverse Dynamics Simulation

### Two Complementary Directions Through the Same Equations

Forward dynamics and inverse dynamics are the two directions in which the manipulator equation of motion (introduced under Lagrangian and Hamiltonian formulations and revisited via the recursive algorithms of the previous section) can be solved, distinguished by which quantities are known and which are sought:

$$M(q)\ddot{q} + C(q,\dot{q})\dot{q} + G(q) = \tau$$

**Forward dynamics** takes known joint torques $\tau$ (and current $q$, $\dot{q}$) and solves for the resulting joint accelerations $\ddot{q}$. **Inverse dynamics** takes a known or desired motion ($q$, $\dot{q}$, $\ddot{q}$) and solves for the joint torques $\tau$ required to produce it. Despite operating on the identical underlying physical model, these two problems have distinct computational structures, distinct algorithmic solutions, and serve fundamentally different purposes within a simulation and control pipeline.

```mermaid
flowchart LR
    A["Known: q, q_dot, tau"] -->|"Forward Dynamics (ABA)"| B["Unknown, solved for: q_ddot"]
    C["Known: q, q_dot, q_ddot (desired)"] -->|"Inverse Dynamics (RNEA)"| D["Unknown, solved for: tau"]
```

### Forward Dynamics: The Simulation Problem

**Key Points**

- Forward dynamics is the computation a physics engine performs at every simulation timestep: given the currently applied joint torques (from actuators, gravity compensation, or any other torque source) and the robot's current state, compute the resulting joint accelerations, which are then numerically integrated (via the time-stepping schemes covered earlier in this course) to advance joint velocities and positions forward in time — this is precisely why forward dynamics is sometimes described as "the simulation problem": it is the operation that literally makes a simulated robot move in response to applied forces.
- As established under articulated body algorithms, forward dynamics is efficiently computed via the Articulated Body Algorithm in $O(n)$ time for tree-structured chains, avoiding the $O(n^3)$ cost of naive mass-matrix inversion — this efficiency is what makes real-time forward-dynamics simulation of many-jointed robots computationally tractable.
- Forward dynamics is generally the computationally harder of the two directions in an absolute sense (requiring either mass-matrix inversion or the more involved multi-pass ABA recursion), reflecting that predicting resulting motion from applied forces is a fundamentally less directly determined problem than the reverse.

### Inverse Dynamics: The Control and Trajectory-Planning Problem

**Key Points**

- Inverse dynamics answers a different and, notably, computationally *easier* question: given a fully specified desired trajectory (particular values of $q$, $\dot{q}$, and $\ddot{q}$ at a given instant), directly compute the required torques via the Recursive Newton-Euler Algorithm in $O(n)$ time, without any matrix inversion at all — RNEA is a purely sequential recursive computation (as covered under articulated body algorithms) precisely because, once $\ddot{q}$ is already known, the manipulator equation reduces to direct substitution and evaluation rather than requiring a matrix solve.
- Inverse dynamics is foundational to **computed torque control** (also called inverse dynamics control): a control scheme where a desired trajectory's accelerations are used to compute feedforward torques via inverse dynamics, which are then combined with a feedback correction term (based on the difference between actual and desired state) to produce the final commanded torque — this scheme directly exploits inverse dynamics' computational efficiency to run in real time within a robot's control loop, often at update rates far exceeding what would be needed for the trajectory itself, specifically because control loop stability benefits from high-frequency torque updates.
- Inverse dynamics is also used extensively in **trajectory optimization and planning** contexts (offline or online), where a candidate trajectory's required torques are checked against actuator torque limits, or where inverse dynamics forms part of the cost/constraint evaluation within an optimization loop searching for a dynamically feasible trajectory — since actuators have finite torque and power limits (as covered under energy methods and power/actuator budgeting), a kinematically valid trajectory is not automatically dynamically achievable, and inverse dynamics is the standard tool for checking this.

### Why the Asymmetry Matters in Practice

**Example**

Consider a robot arm's control software needing to execute a pre-planned trajectory: at each control cycle, the desired joint accelerations for that instant (computed from the trajectory's known position/velocity/acceleration profile) are fed through inverse dynamics (RNEA) to compute feedforward torques — a fast, single-pass computation well within the tight timing budget of a real-time control loop running at hundreds or thousands of hertz. By contrast, a physics engine simulating that same robot's response to a disturbance or unplanned contact force must instead run the full forward dynamics computation (ABA) at every simulation timestep to determine how the robot's joints actually accelerate in response — a somewhat more involved multi-pass computation, but one still kept to $O(n)$ complexity precisely because of the articulated body algorithm's efficiency. This distinction — inverse dynamics for trajectory tracking and control, forward dynamics for simulating actual dynamic response — is why robotics control code and physics-engine simulation code, despite operating on the same underlying rigid body model, are structured around fundamentally different core computations.

**Key Points**

- This asymmetry directly explains why real-time robot control (which typically knows its desired trajectory and needs torques) leans on inverse dynamics, while physics simulation (which needs to discover the resulting motion from applied forces, including unplanned disturbances, contact forces, and environmental interaction) requires forward dynamics — conflating the two, or assuming one can trivially substitute for the other, is a common conceptual error worth explicitly avoiding.
- A subtlety in practice is that a controller computing feedforward torques via inverse dynamics is implicitly assuming its internal dynamics model ($M(q)$, $C(q,\dot{q})$, $G(q)$) accurately matches the real (or simulated) system's true dynamics — any mismatch (unmodeled friction, inaccurate mass/inertia parameters, unmodeled contact forces) means the computed feedforward torque will not perfectly achieve the desired acceleration, which is exactly why computed torque control combines this feedforward term with a feedback correction term rather than relying on inverse dynamics alone. [Inference: the specific magnitude of feedback correction needed depends on how accurate the underlying dynamics model is, which varies by application and system identification quality]

### Forward Dynamics with External and Contact Forces

**Key Points**

- The forward dynamics problem as posed above assumes only joint torques $\tau$ as inputs, but a physics engine must also incorporate **external forces** — contact forces (resolved by the constraint solver, as covered under constraint solvers and iterative methods), gravity, and any other environmental forces — into the same equation, typically by first computing the generalized forces these external forces produce (via the appropriate Jacobian transpose mapping, as introduced under kinematics' discussion of the manipulator Jacobian) and adding them to the torque term before solving forward dynamics.
- This means a full simulation timestep for an articulated robot in contact with its environment is not simply "run ABA once" but rather an iterative or combined process: contact and constraint forces (which depend on the resulting accelerations and velocities) must be resolved consistently *together* with the forward dynamics computation, which is precisely why constraint-solving and forward dynamics are tightly coupled subsystems within a physics engine rather than fully independent, sequentially-ordered computations — different engines architect this coupling differently (some solving contacts and joint dynamics in a single unified linear system, others using separate but tightly iterated passes). [Inference: the specific architectural coupling strategy is implementation-specific across engines and not standardized]

### Comparative Summary

| Aspect | Forward Dynamics | Inverse Dynamics |
| --- | --- | --- |
| Known quantities | $q$, $\dot{q}$, $\tau$ | $q$, $\dot{q}$, $\ddot{q}$ (desired) |
| Solved for | $\ddot{q}$ | $\tau$ |
| Standard algorithm | Articulated Body Algorithm (ABA) | Recursive Newton-Euler Algorithm (RNEA) |
| Computational structure | Multi-pass recursion (or matrix inversion) | Single-pass recursion (no matrix inversion) |
| Primary use case | Physics simulation (discovering resulting motion) | Control (computed torque) and trajectory feasibility checking |
| Typical real-time context | Simulation timestep loop | Control loop (often higher frequency than simulation) |

**Conclusion**

Forward and inverse dynamics represent the two directions of the same underlying rigid-body dynamics relationship, but their distinct computational structures and asymmetric complexity give them clearly differentiated roles: forward dynamics (via the Articulated Body Algorithm) is the core computation of physics simulation itself, discovering how a system actually moves under applied and contact forces, while inverse dynamics (via the Recursive Newton-Euler Algorithm) is the computationally lighter tool of choice for real-time control and trajectory-feasibility analysis, where the desired motion is already specified and only the required torques remain to be determined.

**Related Topics**

- Articulated body algorithms for kinematic chains (ABA and RNEA in depth)
- Lagrangian and Hamiltonian formulations (the manipulator equation)
- Computed torque control and model-based robot control schemes
- Constraint solvers and iterative methods (coupling contact forces with forward dynamics)
- Forward and inverse kinematics for articulated chains
- Trajectory optimization and dynamic feasibility checking