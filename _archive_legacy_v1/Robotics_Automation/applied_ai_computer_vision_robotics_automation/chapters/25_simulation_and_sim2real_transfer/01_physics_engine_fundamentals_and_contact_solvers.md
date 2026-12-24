## Physics Engine Fundamentals and Contact Solvers


### Conceptual Overview

A physics engine used for robotics simulation numerically integrates the equations of motion of an articulated system — links connected by joints — while additionally resolving contact: the forces that arise when bodies touch, collide, or rest against one another and the environment. Contact is the hard part. Free-body dynamics (how a robot arm's links move given joint torques, gravity, and inertia) is well-understood recursive rigid-body algorithra territory; contact introduces discontinuous, constraint-based, and frequently ill-conditioned numerical problems that different simulators solve with meaningfully different trade-offs between physical accuracy, computational efficiency, and numerical stability.

### Why Contact Is Numerically Hard

The physically correct formulation of rigid contact with Coulomb friction is a complementarity problem, and complementarity problems are computationally difficult in general.

Due to the non-convexity and nonsmoothness of the complementarity constraint, the nonlinearity of the friction-cone correction, and the ill-conditioning of the underlying system matrix, the resulting nonlinear complementarity problem (NCP) is known to be a numerically hard problem to solve in general. The core mathematical objects at play are:

- **Complementarity constraint**: A contact either has zero separation and nonzero normal force, or nonzero separation and zero force — never both nonzero simultaneously. This "either/or" logical structure is what makes the problem non-smooth (not differentiable in the ordinary sense), which complicates both numerical solving and, notably, gradient-based methods such as those used in differentiable simulation for learning.
- **Friction cone**: The frictional force at a contact must lie within a cone (in 3D, an elliptical or circular cone) whose extent is governed by the coefficient of friction — a nonlinear, non-polyhedral constraint in its exact form.

### Two Major Solver Families

Different physics engines take structurally different approaches to making the contact problem tractable, trading exactness for solvability:

**1. Linear Complementarity Problem (LCP) approach — "hard" contact:**

A first class of simulators — including ODE, PhysX, and DART — proceed by linearizing the friction cones to obtain an approximate but more tractable Linear Complementarity Problem. LCPs are well-studied and can be solved with the Projected Gauss-Seidel (PGS) algorithm, a first-order iterative method. This approach targets rigid, non-penetrating ("hard") contact, at the cost of the linearization approximation to the true (elliptical/circular) friction cone.

**2. Convex/soft-contact optimization approach:**

MuJoCo and Drake instead formulate contact as a convex optimization problem rather than a strict complementarity problem. MuJoCo's contact model reduces frictional contact resolution to a convex optimization problem, dropping the strict complementarity constraint at the heart of the LCP formulation. This allows soft contacts and other constraints, and has a uniquely-defined inverse facilitating data analysis and control applications.

Crucially, this is framed not as an approximation to the LCP family but as a distinct physical model in its own right: both LCP models and convex models can be seen as different approximations to physical reality, each with its own strengths and weaknesses, rather than one being strictly a degraded version of the other. For frictionless contacts, dropping the explicit complementarity constraint makes no practical difference, since the resulting convex quadratic program's optimality conditions are equivalent to an LCP in that special case — but for frictional contacts, the two families genuinely diverge in behavior. One illustrative physical consequence: if an object is resting on a soft surface with some penetration, and it is pushed sideways, physical intuition suggests it should move up a bit as it starts sliding — a behavior the soft-contact convex formulation is designed to capture naturally.

### Comparative Solver Table

| Physics Engine | Complementarity Formulation | Contact Type | Solving Algorithm |
| --- | --- | --- | --- |
| ODE, PhysX, DART | LCP (linearized friction cone) | Hard | Projected Gauss-Seidel (PGS) |
| Bullet | NCP | Hard | Projected Gauss-Seidel (PGS) |
| MuJoCo, Drake | Convex optimization ("CCP") | Soft | Non-smooth Newton (MuJoCo default); PGS-generalization also available |
| RaiSim | — | Hard | Per-contact bisection |

Drake specifically follows a principled approach prioritizing physical accuracy, with contact dynamics primarily relying on a classic time-stepping LCP-based contact model at each time step. To satisfy this LCP formulation, a number of approximations are made to the dynamics and contact model, including use of an approximate friction cone; small time steps are used to keep the linearizations of the dynamics valid, but the engine can achieve accurate hard contact as a result. General-purpose LCP solvers commonly rely on a pivoting method such as Lemke's algorithm.

### MuJoCo's Generalized-Coordinates + Optimization-Based Contact Combination

MuJoCo's design choice is notable for combining two traditions that had previously been separate in different simulator communities:

Robotics and biomechanics engines traditionally use efficient and accurate recursive algorithms in generalized (joint) coordinates, but either leave out contact dynamics entirely or rely on an older spring-damper contact approach requiring very small time-steps for stability. Gaming engines, conversely, use a more modern optimization-based approach to find contact forces, but often resort to an over-specified Cartesian representation where joint constraints are imposed numerically — causing inaccuracies and instabilities when elaborate kinematic structures are involved. MuJoCo pioneered the combination of simulation in generalized coordinates with optimization-based contact dynamics, a combination other simulators have since adopted, though not always compatible with all of their pre-existing functionality since they were not originally designed around this combination.

MuJoCo's solver options include a default Newton solver providing quadratic convergence, an alternative conjugate gradient method, and a generalized Projected Gauss-Seidel method capable of handling elliptic (rather than only linearized/polyhedral) friction cones. The solver provides unified treatment of frictional contacts including torsional and rolling friction, frictionless contacts, joint and tendon limits, dry friction in joints and tendons, and a variety of equality constraints — all resolved within the same underlying optimization framework rather than as separate special-cased mechanisms.

### Practical Trade-offs of Soft/Compliant Contact Models

Soft-contact formulations are not without acknowledged downsides, particularly regarding physical realism artifacts and tunability:

A compliant/soft contact approach reliably computes contact forces, but can introduce unphysical artifacts, allowing the system to experience interpenetration and contact forces at a distance (i.e., forces registered while bodies are not actually in contact), and the default friction model can introduce creep and velocity drift during sliding. Achieving good simulation behavior often requires system-specific tuning of multiple solver parameters. Furthermore, as parameters are pushed toward producing "harder," more realistic contact, the underlying primal optimization problem becomes increasingly ill-conditioned and difficult to solve — meaning it is often not possible to fully eliminate unphysical artifacts while simultaneously achieving very stiff, realistic contact behavior within this class of solver.

**[Inference]** This tension — soft contact being easier to solve robustly but harder to make perfectly physically realistic, versus hard contact being more physically faithful but numerically harder and less forgiving of large time-steps — appears to be a genuine, unresolved engineering trade-off rather than one approach having been superseded by the other, given that both families remain in active production use across different robotics simulators as of the sources reviewed.

### Contact Pipeline (Generic Structure)

```mermaid
flowchart TB
    A[Broad-phase collision detection: bounding volume checks] --> B[Narrow-phase collision detection: exact geometry queries]
    B --> C[Contact point / signed-distance and normal computation]
    C --> D[Contact frame + Jacobian construction per contact pair]
    D --> E{Solver Family}

    E -->|LCP linearization| F[Projected Gauss-Seidel iterative solve]
    E -->|Convex optimization CCP| G[Newton / Conjugate Gradient / generalized PGS]
    E -->|NCP semismooth| H[Fischer-Burmeister reformulation + Levenberg-Marquardt Newton]

    F --> I[Resolved contact forces/impulses]
    G --> I
    H --> I

    I --> J[Apply forces to rigid-body equations of motion]
    J --> K[Semi-implicit / implicit time integration step]
    K --> L[Updated system state: positions, velocities]
    L -->|next timestep| A
```

### Narrow-Phase Collision Detection Approaches

Beyond the contact-force solver itself, determining *where* and *whether* two bodies are touching is its own subproblem. One common technique represents geometry using convex primitives, with contact elements and environment obstacles registered as convex shapes, and performs contact detection and signed-distance queries using Minkowski Portal Refinement (MPR) — an algorithm for efficiently computing penetration depth and contact normals between convex shapes without requiring exhaustive geometric case analysis.

### Differentiability and Learning-Oriented Considerations

Because many modern robotics workflows (policy learning, trajectory optimization, sim-to-real system identification) want gradients through the simulation, contact non-smoothness is a specific pain point beyond raw solving difficulty.

The lack of smooth gradients through contact dynamics is a major challenge for deep learning, where contact dynamics often must be smoothed unrealistically to make learning tractable. Some engines do not provide analytical gradients at all, instead requiring finite-difference schemes — an approach that is computationally expensive and requires multiple engine calls, itself expensive unless parallelized. Alternative approaches such as randomized smoothing have been proposed as a way to obtain usable gradients through otherwise non-smooth contact dynamics.

**[Unverified]** Whether randomized smoothing or related gradient-approximation techniques fully close the gap with true analytical gradients in terms of learning efficiency and policy quality, versus merely providing a usable-but-imperfect proxy, is not established as settled in the sources reviewed here.

### Time Integration Step Size Considerations

Solver family choice interacts directly with permissible simulation time-step size. Hard-contact LCP-based approaches typically require small time-steps to keep the linearizations of the dynamics and contact model valid and to preserve stability, whereas soft/compliant contact formulations can sometimes tolerate larger steps at the cost of the interpenetration and force-at-a-distance artifacts described above. Representative numerical time-step values used in constraint-based robotics contact simulation research include values on the order of $h = 10^{-4}\,\text{s}$ for semi-implicit Euler integration, with alternatives such as RK23 evaluated at coarser $h = 10^{-3}\,\text{s}$ steps in some studies.

### Practical Engine Selection Considerations

| Priority | Favor | Rationale |
| --- | --- | --- |
| Learning/RL with many parallel rollouts | MuJoCo | Fast, convex-optimization contact; widely used in RL research tooling |
| High physical accuracy / hard contact fidelity | Drake | Principled LCP-based approach prioritizing physical accuracy over raw speed |
| Differentiable simulation for gradient-based optimization | Purpose-built differentiable engines (e.g., Dojo-style approaches) | Designed explicitly around smooth or well-behaved gradients through contact |
| General game-engine-style rigid body simulation | PhysX, Bullet, ODE | Mature LCP/NCP-based hard-contact solvers with broad tooling ecosystems |
| Soft-robot or compliant-mechanism simulation | Convex/CCP-based or specialized soft-contact solvers | Naturally accommodates compliant, non-rigid contact behavior |

**Related Topics / Next Steps:**

- Sim-to-real transfer techniques and domain randomization
- Differentiable physics simulation for policy learning and system identification
- MJCF and SDF scene description formats for defining simulated robots
- Friction cone linearization vs. elliptical/circular cone handling
- Time-step size selection and numerical stability trade-offs
- Broad-phase and narrow-phase collision detection algorithms
- Evaluating generalist robot policies via simulation as a real-world proxy