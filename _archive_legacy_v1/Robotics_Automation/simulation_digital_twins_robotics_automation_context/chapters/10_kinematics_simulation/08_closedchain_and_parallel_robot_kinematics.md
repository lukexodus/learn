## Closed-Chain and Parallel Robot Kinematics


### Overview

Closed-chain (parallel) kinematics governs mechanisms where multiple kinematic branches connect a moving platform back to a common fixed base, forming one or more closed loops, in contrast to the open serial chains covered by Denavit-Hartenberg or product-of-exponentials parameterization. This structural difference inverts the usual difficulty profile of kinematics: **forward kinematics becomes hard** (often requiring numerical solution of coupled nonlinear equations) while **inverse kinematics becomes easy** (frequently closed-form, solvable independently per leg) — the opposite of the typical situation for serial manipulators.

---

### Closed-Chain Structure and Degrees of Freedom

A parallel mechanism consists of a fixed base platform and a moving (end-effector) platform connected by two or more independent **legs** or **limbs**, each itself a serial chain of joints, with each leg's distal end rigidly or otherwise attached to the shared moving platform. The most common actuation configuration drives only certain joints in each leg (typically the joint nearest the base) while other joints are passive.

#### Mobility (Grübler-Kutzbach Formula)

The number of independent DOF of a closed-chain mechanism is computed via the Grübler-Kutzbach criterion:

$$F = \lambda(N - J - 1) + \sum_{i=1}^{J} f_i$$

where $\lambda$ is 6 for spatial mechanisms (3 for planar), $N$ is the total number of links (including the fixed base), $J$ is the number of joints, and $f_i$ is the DOF of joint $i$. This formula must be applied carefully for parallel mechanisms, since many practical designs contain **passive/idle DOF** (e.g., a leg's own rotation about its axis, which doesn't affect the platform pose) that the raw formula can miscount, and special-case geometric arrangements (e.g., symmetric leg placement) can produce **overconstrained** mechanisms where the naive formula gives an incorrect (often negative) mobility count. [Unverified: applying Grübler-Kutzbach reliably to a specific novel mechanism generally requires additional screw-theory-based mobility analysis beyond the basic formula, and results should be cross-checked against a CAD or simulation model.]

---

### Canonical Example: Stewart-Gough Platform (6-DOF Parallel Manipulator)

The Stewart-Gough platform (commonly just "Stewart platform") is the most widely referenced parallel mechanism: a moving platform connected to a fixed base by six independently actuated linear (prismatic) legs, each attached via spherical joints at both ends (a "6-UPS" or "6-SPS" configuration in standard joint-notation).

#### Inverse Kinematics (Closed-Form)

Given a desired platform pose $(p, R) \in SE(3)$ — position $p$ and orientation $R$ of the moving platform relative to the base — each leg's required length is computed independently and in closed form:

$$l_i = \| p + R\, b_i - a_i \|$$

where $a_i$ is the fixed base attachment point of leg $i$ in the base frame, and $b_i$ is the corresponding attachment point on the moving platform expressed in the platform's local frame. This is a direct, non-iterative computation — one vector norm per leg — making inverse kinematics for parallel platforms typically far cheaper than for serial manipulators of comparable DOF.

```python
import numpy as np

def stewart_platform_ik(p, R, base_points, platform_points):
    """
    p: (3,) desired platform position in base frame
    R: (3,3) desired platform rotation matrix
    base_points: (6,3) fixed leg attachment points on the base
    platform_points: (6,3) leg attachment points on the platform, in platform local frame
    Returns: (6,) required leg lengths
    """
    leg_lengths = np.zeros(6)
    for i in range(6):
        world_platform_point = p + R @ platform_points[i]
        leg_lengths[i] = np.linalg.norm(world_platform_point - base_points[i])
    return leg_lengths
```

#### Forward Kinematics (Numerical, Generally No Closed Form)

Given six actuated leg lengths, recovering the platform pose $(p, R)$ requires solving a system of six coupled nonlinear equations (one constraint per leg length) for the six pose unknowns. Except for specific symmetric or degenerate leg geometries, this system has **no general closed-form solution** and admits **multiple valid solutions** (different assembly configurations consistent with the same leg lengths) — a direct parallel to elbow-up/elbow-down ambiguity in serial-arm inverse kinematics, but here appearing in forward kinematics instead.

Standard numerical approaches:

- **Newton-Raphson iteration** on the pose, using the (numerically or analytically derived) constraint Jacobian, starting from an initial guess (often the previous timestep's pose in a simulation loop, providing continuity).
- **Homotopy continuation / polynomial system solving**, exploited in research contexts to enumerate all real solution branches rather than converging to just one.
- **Simulation-based / physics-engine approach**: rather than solving the closed-form pose equations explicitly, many robotics simulators simply model each leg's spherical/universal joints and prismatic actuator directly as physical constraints and let the constraint solver (typically a sequential impulse or LCP-based solver) resolve the resulting pose implicitly each timestep — sidestepping explicit forward-kinematics solving entirely in exchange for the physics engine's own constraint-satisfaction accuracy and stability characteristics.

```mermaid
flowchart TD
    A[Measured leg lengths from actuators] --> B[Initial pose guess: previous timestep or default]
    B --> C[Evaluate constraint residuals: computed leg lengths minus measured]
    C --> D{Residual within tolerance?}
    D -- No --> E[Compute constraint Jacobian at current pose estimate]
    E --> F[Newton-Raphson update: refine pose estimate]
    F --> C
    D -- Yes --> G[Converged platform pose accepted]
    G --> H[Use pose for control feedback or visualization]
```

---

### Constraint Jacobian for Parallel Mechanisms

Unlike a serial-chain Jacobian relating joint velocities directly to end-effector velocity, a parallel mechanism's differential kinematics is expressed via two Jacobians linked by the closed-loop constraint:

$$J_x \, \dot{x} = J_q \, \dot{q}$$

where $\dot{x}$ is the platform's spatial velocity twist, $\dot{q}$ is the vector of actuated joint velocities, $J_q$ relates actuator velocities to the constraint, and $J_x$ relates platform velocity to the same constraint. The overall forward-kinematic Jacobian is then:

$$J = J_x^{-1} J_q$$

A **parallel singularity** occurs when $J_x$ becomes singular — physically, this corresponds to configurations where the platform can move (gain uncontrolled DOF) even with all actuators locked, a categorically different and often more safety-critical failure mode than a serial-chain singularity (where the manipulator merely loses the ability to move in certain directions). Distinguishing parallel singularities from the more familiar **serial (actuator) singularities**, where $J_q$ loses rank, is a standard part of workspace and safety analysis for any parallel mechanism design.

---

### Other Common Parallel Architectures

| Mechanism | DOF | Typical joint notation | Common application |
| --- | --- | --- | --- |
| Stewart-Gough platform | 6 | 6-UPS / 6-SPS | Flight simulators, precision positioning, machining |
| Delta robot | 3 (translation only) | 3-RRR / 3-RUU (parallelogram legs) | High-speed pick-and-place |
| Planar 3-RRR | 3 (planar x, y, θ) | 3-RRR | Planar positioning, research platforms |
| Gough-Stewart hexapod variants | 6 | varies | Machine tool bases, motion platforms |
| SCARA-like hybrid (serial-parallel) | varies | hybrid | Combines serial reach with parallel stiffness |

The **Delta robot** deserves particular note in simulation contexts because its parallelogram-linkage legs constrain the end-effector to pure translation (no rotation), giving it a comparatively simple, often closed-form forward kinematics solution relative to a full 6-DOF Stewart platform, since the parallelogram constraint eliminates the multi-solution rotational ambiguity that complicates general parallel forward kinematics.

---

### Delta Robot Kinematics (Illustrative Closed-Form Case)

For a standard 3-arm Delta robot with base radius $R_b$, end-effector radius $R_e$, upper arm length $L_1$, and parallelogram (forearm) length $L_2$, the inverse kinematics for each arm's actuated joint angle $\theta_i$ can be derived independently per arm via geometric/trigonometric substitution — a direct consequence of the parallelogram constraint decoupling each leg's contribution to end-effector position. Because this closed-form structure is well established in Delta-robot literature and vendor documentation, but the exact derivation involves several geometry-specific substitutions, [Unverified: exact coefficient values depend on the specific arm-length and platform-radius convention used by a given source] and implementers should verify final equations against the specific geometric convention (angle offsets between the three arms, e.g., 0°/120°/240°) used by their reference or simulation setup.

---

### Comparison: Serial vs. Parallel Kinematics

| Aspect | Serial manipulator | Parallel (closed-chain) manipulator |
| --- | --- | --- |
| Forward kinematics | Closed-form (direct chain product) | Generally numerical, multiple solutions |
| Inverse kinematics | Often numerical (or closed-form for specific geometries) | Often closed-form, per-leg independent |
| Workspace | Typically large relative to footprint | Typically smaller, but highly precise |
| Stiffness / payload-to-weight | Lower (cantilevered links) | Higher (load shared across legs) |
| Singularity types | Serial (actuator) singularities only | Both serial and parallel singularities |
| Accumulated joint error | Compounds along the chain | Averaged/constrained across legs |
| Typical simulation approach | Explicit FK via DH/PoE chain | Physics-engine constraint solving or numerical FK |

---

### Simulation and Digital Twin Considerations

- **Modeling closed loops in URDF/SDF**: standard URDF represents only tree-structured (open-chain) kinematics natively; a closed loop requires either a **loop joint extension** (supported by some tools, e.g., via `<link>` duplication plus a constraint, or SDF's native closed-loop joint support) or explicit handling as physical constraints within the physics engine rather than as part of the kinematic tree itself. This is a frequent early modeling obstacle when building a digital twin of a parallel robot from a standard ROS-oriented toolchain designed primarily around serial-chain assumptions.
- **Physics-engine constraint solving as a practical FK substitute**: because explicit forward-kinematics solving is numerically nontrivial, many simulation-based digital twins of parallel robots (e.g., in MuJoCo or Isaac Sim) define the mechanism as its full set of rigid bodies and joint constraints (including the loop-closing joints) and let the engine's constraint solver compute a consistent pose each timestep, effectively performing forward kinematics as a byproduct of physical simulation rather than as a separate closed-form or iterative kinematic solve.
- **Sensor-based pose validation**: because on a physical parallel robot the platform pose is not directly measured (only actuator/leg states are), digital twins built for control validation typically simulate the same forward-kinematics estimation pipeline (Newton-Raphson or equivalent) that the real controller uses, rather than reading ground-truth pose directly from the simulator, in order to validate estimator convergence and accuracy under realistic actuator noise.
- **Singularity-aware workspace analysis**: reachability and workspace analysis for parallel robots must explicitly account for both serial and parallel singularity surfaces, since the safe/controllable workspace is generally a proper subset of the geometrically reachable workspace — a stricter distinction than for most serial manipulators, where reachability and controllability nearly coincide except at isolated singular points.

---

### Stewart Platform Structure Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" font-family="Helvetica, Arial, sans-serif">
<title>Stewart-Gough Platform: Six Independent Legs Connecting Base to Platform (svg_diagram)</title>
<rect x="0" y="0" width="720" height="400" fill="#ffffff" />
<text x="20" y="28" font-size="15" font-weight="bold" fill="#1a1a1a">Stewart-Gough Platform: Closed-Chain Structure (svg_diagram)</text>

<polygon points="200,340 280,340 320,300 280,260 200,260 160,300" fill="#eaf2f8" stroke="#2980b9" stroke-width="2" />
<text x="215" y="365" font-size="11" fill="#2c3e50">Fixed base</text>

<polygon points="330,110 390,110 420,80 390,50 330,50 300,80" fill="#f4ecf7" stroke="#8e44ad" stroke-width="2" />
<text x="335" y="35" font-size="11" fill="#2c3e50">Moving platform (6-DOF pose)</text>

<circle cx="200" cy="340" r="4" fill="#2980b9" />
<circle cx="280" cy="340" r="4" fill="#2980b9" />
<circle cx="320" cy="300" r="4" fill="#2980b9" />
<circle cx="280" cy="260" r="4" fill="#2980b9" />
<circle cx="200" cy="260" r="4" fill="#2980b9" />
<circle cx="160" cy="300" r="4" fill="#2980b9" />

<circle cx="330" cy="110" r="4" fill="#8e44ad" />
<circle cx="390" cy="110" r="4" fill="#8e44ad" />
<circle cx="420" cy="80" r="4" fill="#8e44ad" />
<circle cx="390" cy="50" r="4" fill="#8e44ad" />
<circle cx="330" cy="50" r="4" fill="#8e44ad" />
<circle cx="300" cy="80" r="4" fill="#8e44ad" />

<line x1="200" y1="340" x2="330" y2="110" stroke="#e67e22" stroke-width="2" />
<line x1="280" y1="340" x2="390" y2="110" stroke="#e67e22" stroke-width="2" />
<line x1="320" y1="300" x2="420" y2="80" stroke="#e67e22" stroke-width="2" />
<line x1="280" y1="260" x2="390" y2="50" stroke="#e67e22" stroke-width="2" />
<line x1="200" y1="260" x2="330" y2="50" stroke="#e67e22" stroke-width="2" />
<line x1="160" y1="300" x2="300" y2="80" stroke="#e67e22" stroke-width="2" />

<text x="440" y="200" font-size="11" fill="`#e67e22`">6 prismatic legs</text>

<text x="440" y="215" font-size="11" fill="`#e67e22`">(spherical joints at</text>

<text x="440" y="230" font-size="11" fill="`#e67e22`">both base and platform)</text>

<rect x="440" y="260" width="240" height="90" rx="6" fill="#f9f9f9" stroke="#ccc" />
<text x="450" y="280" font-size="10" fill="#333">IK: leg length = closed form</text>
<text x="450" y="296" font-size="10" fill="#333">per leg, given desired pose.</text>
<text x="450" y="315" font-size="10" fill="#333">FK: platform pose from leg</text>
<text x="450" y="331" font-size="10" fill="#333">lengths = numerical, multi-solution.</text>
</svg>

---

**Related Topics**

- Screw theory and mobility analysis for complex closed-chain mechanisms
- Delta robot kinematics and high-speed pick-and-place applications
- Parallel and serial singularity detection and avoidance
- Constraint-based physics simulation (LCP/sequential-impulse solvers) for closed kinematic loops
- Hybrid serial-parallel manipulator kinematics
- Cable-driven parallel robots as a further closed-chain variant
- Calibration techniques for parallel manipulator geometric parameters