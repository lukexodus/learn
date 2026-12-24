## Physics Engines (ODE, Bullet, DART, MuJoCo, PhysX)


### Overview

A **physics engine** is a software library that advances the state of a mechanical system through simulated time. For robotics and automation it is the numerical core of every simulator, because it determines how joints move, how contacts and friction behave, and how fast simulation runs.

A rigid-body engine typically implements five stages:

1. **Force and control application:** gravity, joint torques, actuator and drive models, external wrenches.
2. **Collision detection:** a broad phase that prunes pairs, then a narrow phase that computes contact points, normals, and penetration depths.
3. **Constraint construction:** joints, limits, and contacts are expressed as Jacobian rows plus bounds.
4. **Constraint solving:** forces or impulses are computed that satisfy the constraints.
5. **Time integration:** velocities and positions are advanced by a timestep $h$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 210" width="100%" role="img" aria-labelledby="pp-title">
<title id="pp-title">Physics Engine Step Pipeline (svg_diagram)</title>
<text x="450" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Physics Engine Step Pipeline (svg_diagram)</text>
<rect x="20" y="50" width="110" height="60" rx="8" fill="#e8f0fe" stroke="#333333" />
<text x="75" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Apply forces</text>
<text x="75" y="93" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">and controls</text>
<rect x="145" y="50" width="110" height="60" rx="8" fill="#e8f0fe" stroke="#333333" />
<text x="200" y="85" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Broad phase</text>
<rect x="270" y="50" width="110" height="60" rx="8" fill="#e8f0fe" stroke="#333333" />
<text x="325" y="85" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Narrow phase</text>
<rect x="395" y="50" width="110" height="60" rx="8" fill="#fff4e0" stroke="#333333" />
<text x="450" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Build</text>
<text x="450" y="93" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">constraints</text>
<rect x="520" y="50" width="110" height="60" rx="8" fill="#f0e8ff" stroke="#333333" />
<text x="575" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Solve</text>
<text x="575" y="93" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">(LCP / NCP / QP)</text>
<rect x="645" y="50" width="110" height="60" rx="8" fill="#e6f6e6" stroke="#333333" />
<text x="700" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Integrate</text>
<text x="700" y="93" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">state</text>
<rect x="770" y="50" width="110" height="60" rx="8" fill="#e6f6e6" stroke="#333333" />
<text x="825" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Outputs</text>
<text x="825" y="93" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">(poses, contacts)</text>
<line x1="130" y1="80" x2="144" y2="80" stroke="#333333" stroke-width="1.5" marker-end="url(#ppArrow)" />
<line x1="255" y1="80" x2="269" y2="80" stroke="#333333" stroke-width="1.5" marker-end="url(#ppArrow)" />
<line x1="380" y1="80" x2="394" y2="80" stroke="#333333" stroke-width="1.5" marker-end="url(#ppArrow)" />
<line x1="505" y1="80" x2="519" y2="80" stroke="#333333" stroke-width="1.5" marker-end="url(#ppArrow)" />
<line x1="630" y1="80" x2="644" y2="80" stroke="#333333" stroke-width="1.5" marker-end="url(#ppArrow)" />
<line x1="755" y1="80" x2="769" y2="80" stroke="#333333" stroke-width="1.5" marker-end="url(#ppArrow)" />

<text x="450" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#111111`">Typical variation points between engines</text>

<text x="75" y="162" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">PD drives,</text>

<text x="75" y="176" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">actuator models</text>

<text x="200" y="162" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">SAP, AABB tree,</text>

<text x="200" y="176" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">hash grid</text>

<text x="325" y="162" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">GJK/EPA, SAT,</text>

<text x="325" y="176" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">MPR, meshes</text>

<text x="450" y="162" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">Jacobians, friction</text>

<text x="450" y="176" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">cones, limits</text>

<text x="575" y="162" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">PGS, TGS, Newton,</text>

<text x="575" y="176" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">Dantzig</text>

<text x="700" y="162" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">semi-implicit Euler,</text>

<text x="700" y="176" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">RK4, implicit</text>

<text x="825" y="162" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">sensors, state</text>

<text x="825" y="176" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">publication</text>

</svg>

**Key Points**

- The five engines in this item share the same pipeline but differ in coordinate formulation, contact model, solver, and hardware targets. These differences explain most of the behavioral discrepancies seen when the same robot model is moved between engines.
- No engine is "physically exact." Every engine makes modeling approximations (rigid bodies, simplified friction, discretized contact), and results depend on timestep, solver settings, and model parameters.
- Version-specific behavior, API names, and licensing details vary. Confirm them against the release you use.

---

### Mathematical Foundations

#### Equations of Motion

In **generalized (reduced) coordinates** $q \in \mathbb{R}^{n}$, a multibody system obeys the manipulator equation:

$$M(q)\,\ddot q + b(q,\dot q) = \tau + J_c(q)^\top f_c$$

where $M(q)$ is the joint-space mass matrix, $b(q,\dot q)$ collects Coriolis, centrifugal, and gravity terms, $\tau$ are actuator torques, $J_c$ is the stacked contact and constraint Jacobian, and $f_c$ the constraint forces.

In **maximal coordinates**, every body carries a full 6-DOF state and joints are algebraic constraints $C(x)=0$ enforced with Lagrange multipliers $\lambda$:

$$M\,\dot v = f_{\text{ext}} + J^\top \lambda, \qquad J\,v = 0 \ \ (\text{bilateral joint constraints})$$

| Aspect | Maximal coordinates | Generalized (reduced) coordinates |
| --- | --- | --- |
| State size | 6 per body | One per degree of freedom |
| Joint drift | Possible (constraint error accumulates) | None by construction |
| Joint constraints | Solved with contacts | Eliminated analytically |
| Typical algorithms | Sparse constraint solve | Recursive Newton-Euler (RNEA), Composite Rigid Body (CRBA), Articulated Body Algorithm (ABA) |
| Strength | Simple, flexible, easy to parallelize | Accurate for long kinematic chains, direct access to $M(q)$ |
| Typical engines | ODE, Bullet rigid bodies | DART, MuJoCo, Bullet multibody, PhysX articulations |

#### Contact as a Complementarity Problem

**Refresher: the Signorini condition** states that a contact force can only push, can only exist when the gap is closed, and cannot coexist with a positive gap. For gap function $\phi(q)$ and normal impulse $\lambda_n$:

$$0 \;\le\; \lambda_n \;\perp\; \phi(q) \;\ge\; 0$$

**Coulomb friction** limits the tangential impulse to a cone:

$$\lVert \lambda_t \rVert \;\le\; \mu\,\lambda_n$$

with the friction force opposing sliding (the principle of maximum dissipation). Because the circular cone is nonlinear, many engines approximate it with a **pyramid** of $m$ facets, which turns the problem into a linear complementarity problem. Elliptic cones keep the exact shape but require conic solvers.

At the **velocity level**, a time-stepping scheme solves for impulses $\lambda$ so that post-step velocities satisfy the constraints:

$$M\,(v^{+}-v^{-}) = h\,f_{\text{ext}} + J^\top \lambda$$

Substituting $v^{+}$ into the constraint velocity $w = J v^{+}$ gives the **Linear Complementarity Problem (LCP)**:

$$w = A\lambda + b,\quad \lambda \ge 0,\quad w \ge 0,\quad \lambda^\top w = 0,\qquad A = J M^{-1} J^\top$$

When $A$ is symmetric positive semidefinite, this LCP is the KKT system of a convex quadratic program:

$$\min_{\lambda \ge 0}\ \tfrac12 \lambda^\top A \lambda + b^\top \lambda$$

#### Solvers

**Projected Gauss-Seidel (PGS)**, also called **sequential impulse** in the game-physics literature, sweeps over rows and clamps each multiplier:

$$\lambda_i \leftarrow \max\!\Big(0,\ \lambda_i - \frac{(A\lambda + b)_i}{A_{ii}}\Big)$$

PGS is cheap per iteration, warm-start friendly, and robust, but converges slowly for ill-conditioned problems such as stacks with large mass ratios. **Direct (pivoting) solvers**, such as the Dantzig algorithm used by ODE's exact stepper and DART, give accurate solutions at roughly cubic cost in the number of constraints. **Newton-type** and **conjugate-gradient** solvers solve convex formulations (as in MuJoCo) with fast convergence. **Temporal Gauss-Seidel (TGS)** solves with substeps of the timestep, which tends to improve stiffness and stacking stability at the same cost (PhysX).

**Example: PGS convergence on a stack**

This self-contained script builds the LCP for three boxes stacked in 1D (ground-box1, box1-box2, box2-box3 contacts) and compares PGS to the exact impulses $\lambda = h\,g\,[m_1{+}m_2{+}m_3,\ m_2{+}m_3,\ m_3]$.

```python
import numpy as np


def pgs(A, b, iters):
    lam = np.zeros_like(b)
    for _ in range(iters):
        for i in range(len(b)):
            r = b[i] + A[i] @ lam
            lam[i] = max(0.0, lam[i] - r / A[i, i])
    return lam


h, g = 1.0 / 240.0, 9.81
J = np.array([[1, 0, 0], [-1, 1, 0], [0, -1, 1]], float)  # contact gaps

for name, m in (("equal masses [1,1,1]", np.array([1.0, 1.0, 1.0])),
                ("heavy top  [1,1,100]", np.array([1.0, 1.0, 100.0]))):
    A = J @ np.diag(1.0 / m) @ J.T
    b = J @ (-h * g * np.ones(3))                 # constraint velocity after gravity
    exact = h * g * np.array([m.sum(), m[1:].sum(), m[2]])
    print(name, "direct solve matches analytic:",
          np.allclose(np.linalg.solve(A, -b), exact))
    for k in (1, 5, 20, 100, 500):
        lam = pgs(A, b, k)
        print(f"  iters={k:4d}  rel.err={np.linalg.norm(lam - exact) / np.linalg.norm(exact):.3e}")
```

**Output**

| Configuration | 1 iter | 5 iters | 20 iters | 100 iters | 500 iters |
| --- | --- | --- | --- | --- | --- |
| Masses `[1, 1, 1]` | 6.98e-01 | 2.21e-01 | 2.95e-03 | 2.98e-13 | 4.74e-16 |
| Masses `[1, 1, 100]` | 9.93e-01 | 9.74e-01 | 9.04e-01 | 6.08e-01 | 8.35e-02 |

(The error values were produced by running the script above. Exact digits can vary with numerical library versions, but the trend does not.) A 100:1 mass ratio leaves PGS with roughly 8% error after 500 iterations, while the equal-mass case converges within about 100. In an engine this appears as a heavy payload sinking into light supports or a stack that creeps. A direct solver returns the exact answer in one solve.

#### Soft Constraints and Stabilization

**ODE's ERP/CFM.** Constraint-force-mixing (CFM) regularizes the system matrix, and the error-reduction parameter (ERP) feeds a fraction of the positional error back as a corrective velocity (Baumgarte-style stabilization). The two parameters correspond to an implicit spring-damper with stiffness $k_p$ and damping $k_d$:

$$\text{ERP} = \frac{h\,k_p}{h\,k_p + k_d}, \qquad \text{CFM} = \frac{1}{h\,k_p + k_d}$$

**MuJoCo's convex formulation.** Constraints are soft by design. Constraint forces are the minimizer of a convex problem over accelerations $a$:

$$\min_{a}\ \tfrac12 \,(a - a_{\text{free}})^\top M\,(a - a_{\text{free}}) \;+\; s\big(J a - a_{\text{ref}}\big)$$

where $a_{\text{free}}$ is the unconstrained acceleration, $s(\cdot)$ is a convex penalty encoding the contact and friction cones, and $a_{\text{ref}} = -b\,\dot r - k\,r$ is a reference acceleration that behaves like a spring-damper on the constraint violation $r$. The stiffness $k$ and damping $b$ derive from a user-set time constant and damping ratio (`solref`). A regularization term (controlled by `solimp`) sets how soft each constraint is. This formulation has a unique solution and supports analytic inverse dynamics.

**Penalty (spring-damper) contact** applies $f_n = \max(0,\ k\delta - c\,\dot\delta)$ for penetration depth $\delta$. With explicit integration, stability requires roughly:

$$h \;\lesssim\; \frac{2}{\omega}, \qquad \omega = \sqrt{k/m}$$

so stiff contacts need very small steps. Implicit and constraint-based contact avoids this limit.

#### Time Integration

**Semi-implicit (symplectic) Euler** updates velocity first and then uses the new velocity for position:

$$v_{t+1} = v_t + h\,M^{-1}\!\big(f(q_t,v_t)\big), \qquad q_{t+1} = q_t + h\,v_{t+1}$$

For conservative systems it exhibits bounded energy error rather than systematic drift, which is why it is the default in most engines. Higher-order explicit schemes such as RK4 are more accurate per step but are not symplectic and cost more evaluations. Implicit-in-velocity variants treat damping and actuator terms implicitly, which allows larger steps for stiff drives.

**Tunneling.** A fast thin object can pass through a wall between steps if

$$v\,h \;\ge\; d_{\min}$$

where $d_{\min}$ is the smallest relevant thickness. Mitigations are smaller steps, thicker colliders, speculative contacts, or continuous collision detection (CCD).

---

### Collision Detection

| Stage | Purpose | Common algorithms | Notes |
| --- | --- | --- | --- |
| Broad phase | Find candidate pairs quickly | Sweep and Prune (SAP), dynamic AABB tree, uniform or hash grid | SAP exploits temporal coherence, trees handle uneven object sizes |
| Mid phase | Narrow triangle meshes | Bounding volume hierarchies | Triangle meshes are slow and non-convex |
| Narrow phase | Compute contact manifold | GJK (distance), EPA (penetration), SAT (polytopes), MPR, analytic primitive pairs | Convex shapes are fastest and most stable |

**Practical guidance**

- Prefer **primitives** (sphere, capsule, box, cylinder) and **convex hulls** for dynamic bodies. Use convex decomposition (for example V-HACD or CoACD style tools) for non-convex shapes instead of raw triangle meshes.
- Triangle meshes are acceptable for static environments but give poor contact normals for dynamic-vs-dynamic interactions.
- Separate **visual** geometry from **collision** geometry in robot descriptions.
- Collision margins (or contact offsets) trade contact smoothness against extra contacts.
- Which collision backend an engine uses affects contact quality. DART can delegate to FCL, Bullet, or ODE collision detectors, while the others ship their own.

---

### Engine Profiles

#### ODE (Open Dynamics Engine)

**Key Points**

- One of the oldest open-source rigid-body engines. Created by Russell Smith in the early 2000s, with dual licensing (BSD-3-Clause or LGPL).
- Uses **maximal coordinates** and a **boxed LCP** formulation. Joints, limits, motors, and contacts are all constraints.
- Two steppers: `dWorldStep` uses an exact pivoting (Dantzig-style) solver, while `dWorldQuickStep` uses an iterative SOR/PGS-style solver with a user-set iteration count. `QuickStep` scales much better with scene size.
- Stability and softness are tuned with **ERP** and **CFM** (global and per contact), and friction through the `mu` parameter plus approximation flags.
- Geometry classes: sphere, box, capsule, cylinder, plane, ray, triangle mesh, and heightfield. Collision spaces include simple, hash, and sweep-and-prune variants.
- Historically the default of Gazebo Classic and the basis of a customized engine inside Webots. Active development is low [Unverified: current maintenance cadence].
- Limitations: maximal coordinates cause joint drift on long chains, no GPU pipeline, and contact behavior is sensitive to ERP/CFM and step size.

**Example: ball dropped on a plane (C)**

```c
#include <ode/ode.h>
#include <stdio.h>

static dWorldID world;
static dSpaceID space;
static dJointGroupID contactgroup;

static void nearCallback(void *data, dGeomID o1, dGeomID o2) {
    dBodyID b1 = dGeomGetBody(o1), b2 = dGeomGetBody(o2);
    if (b1 && b2 && dAreConnectedExcluding(b1, b2, dJointTypeContact)) return;

    dContact contact[4];
    for (int i = 0; i < 4; i++) {
        contact[i].surface.mode = dContactApprox1 | dContactSoftCFM;
        contact[i].surface.mu = 0.8;
        contact[i].surface.soft_cfm = 1e-5;
    }
    int n = dCollide(o1, o2, 4, &contact[0].geom, sizeof(dContact));
    for (int i = 0; i < n; i++) {
        dJointID c = dJointCreateContact(world, contactgroup, &contact[i]);
        dJointAttach(c, b1, b2);
    }
}

int main(void) {
    dInitODE2(0);
    world = dWorldCreate();
    space = dHashSpaceCreate(0);
    contactgroup = dJointGroupCreate(0);

    dWorldSetGravity(world, 0, 0, -9.81);
    dWorldSetERP(world, 0.2);
    dWorldSetCFM(world, 1e-5);
    dWorldSetQuickStepNumIterations(world, 40);
    dCreatePlane(space, 0, 0, 1, 0);

    dBodyID ball = dBodyCreate(world);
    dMass m;
    dMassSetSphere(&m, 1000.0, 0.1);            /* density, radius */
    dBodySetMass(ball, &m);
    dBodySetPosition(ball, 0, 0, 1.0);
    dGeomID geom = dCreateSphere(space, 0.1);
    dGeomSetBody(geom, ball);

    for (int i = 0; i < 1000; i++) {            /* 2 s at h = 2 ms */
        dSpaceCollide(space, 0, &nearCallback);
        dWorldQuickStep(world, 0.002);
        dJointGroupEmpty(contactgroup);         /* contacts are rebuilt every step */
    }
    printf("rest height z = %f (radius 0.1)\n", dBodyGetPosition(ball)[2]);

    dJointGroupDestroy(contactgroup);
    dSpaceDestroy(space);
    dWorldDestroy(world);
    dCloseODE();
    return 0;
}
```

The ball should come to rest with its center near $z = 0.1$ m, with a small penetration that depends on ERP, CFM, and the step size. Function names follow the ODE 0.16-era API and may differ in other versions.

#### Bullet

**Key Points**

- Created by Erwin Coumans, distributed under the permissive zlib license. Widely used in games, film, and robotics research, and accessible from Python via **PyBullet**.
- Two dynamics paths:
  - `btRigidBody` in maximal coordinates, solved with **sequential impulse (PGS)**.
  - `btMultiBody` in reduced coordinates using **Featherstone's** algorithm, which is preferred for articulated robots because it avoids joint drift.
- Optional solvers include Dantzig, Lemke, and projected Gauss-Seidel MLCP solvers (selected through the solver configuration).
- Collision: dynamic AABB tree (`btDbvt`) broad phase, GJK/EPA narrow phase, convex and concave mesh support, CCD via motion clamping, and a soft-body module (cloth, rope, volumetric) [Unverified: stability of soft bodies across versions].
- PyBullet loads URDF, SDF, and MJCF, and offers inverse kinematics, inverse dynamics, contact queries, ray tests, and a built-in debug GUI. It is common in reinforcement learning environments and manipulation benchmarks.
- Development activity has slowed and PyBullet is widely treated as maintenance-mode [Unverified: current status]. Check the repository before starting a long-lived project on it.
- Limitations: no mainstream GPU pipeline, and contact is not tuned for high-precision manipulation without parameter work.

**Example: PyBullet basics**

```python
import pybullet as p
import pybullet_data

cid = p.connect(p.DIRECT)                       # headless
p.setAdditionalSearchPath(pybullet_data.getDataPath())
p.setGravity(0, 0, -9.81)
p.setTimeStep(1.0 / 240.0)
p.setPhysicsEngineParameter(numSolverIterations=50)

p.loadURDF("plane.urdf")
box = p.loadURDF("cube_small.urdf", [0, 0, 1.0])
p.changeDynamics(box, -1, lateralFriction=0.8, restitution=0.0)

for _ in range(480):                            # 2 s of simulated time
    p.stepSimulation()

pos, orn = p.getBasePositionAndOrientation(box)
contacts = p.getContactPoints(bodyA=box)
print("z =", round(pos[2], 4), "| contact points:", len(contacts))
p.disconnect(cid)
```

#### DART (Dynamic Animation and Robotics Toolkit)

**Key Points**

- C++ library with Python bindings (**dartpy**), developed by academic robotics and graphics groups (Georgia Tech and Carnegie Mellon lineage) and released under a BSD license.
- Uses **generalized coordinates** with recursive algorithms (RNEA, ABA) and a `Skeleton` / `BodyNode` / `Joint` object model. It exposes $M(q)$, $b(q,\dot q)$, Jacobians, and their derivatives directly, which suits model-based control, inverse kinematics, and trajectory optimization.
- Contact and constraints are solved as a **boxed LCP** with a Dantzig pivoting solver and a PGS fallback.
- Collision detection is pluggable: FCL by default, with Bullet and ODE detectors as options (availability depends on build flags).
- Loads URDF, SDF, and its own SKEL format. It is the default physics plugin of the modern Gazebo (`gz-physics`), alongside alternatives such as Bullet-based plugins.
- Limitations: less suited to very large, contact-rich scenes, no GPU pipeline, and a smaller ecosystem than MuJoCo or PhysX.

**Example: dynamics terms with dartpy** (API names vary by version)

```python
import numpy as np
import dartpy as dart

world = dart.simulation.World()
world.setGravity([0.0, 0.0, -9.81])
world.setTimeStep(0.001)

robot = dart.utils.DartLoader().parseSkeleton("robot.urdf")   # path to your model
world.addSkeleton(robot)

n = robot.getNumDofs()
robot.setPositions(np.zeros(n))

M = robot.getMassMatrix()                       # joint-space inertia M(q)
b = robot.getCoriolisAndGravityForces()         # b(q, qdot)
print("M shape:", M.shape, "| gravity-compensation torque:", b)

for _ in range(1000):                           # 1 s
    robot.setForces(b)                          # simple gravity compensation
    world.step()
```

Feeding $b(q,\dot q)$ back as torque holds the robot near its configuration against gravity, which is a quick check that the model's inertial parameters are sensible. For floating-base or contact-rich models, additional constraint terms apply.

#### MuJoCo

**Key Points**

- Name from **Mu**lti-**Jo**int dynamics with **Co**ntact. Designed by Emo Todorov, later acquired by Google DeepMind, and released as open source under Apache-2.0.
- **Generalized coordinates** with a **soft, convex contact model**. Forces are computed by solving a convex optimization problem with PGS, conjugate-gradient, or Newton solvers (Newton is the default in recent versions). Both pyramidal and elliptic friction cones are supported.
- Distinguishing features:
  - Analytic **inverse dynamics** and efficient finite-difference derivatives for control and optimization.
  - A rich actuator and sensor library (motors, position and velocity servos, muscles, tendons, force, torque, IMU-like sensors).
  - Compile-then-run design: the XML (**MJCF**) model compiles to an immutable `mjModel`, and all mutable state lives in `mjData`.
- Contact tuning uses `solref` (time constant and damping ratio), `solimp` (impedance profile), `condim` (contact dimensionality: 1 frictionless, 3 sliding friction, 4 adds torsional, 6 adds rolling), `margin`, and `gap`. The solref time constant should generally be at least two times the timestep.
- **GPU and accelerator variants:** MJX is a JAX implementation for GPU and TPU, and MuJoCo Warp is a GPU implementation built on NVIDIA Warp [Unverified: feature parity with the C engine and current maturity]. They target massively parallel reinforcement learning.
- Ecosystem: `dm_control`, Gymnasium MuJoCo environments, MuJoCo Playground, and the MuJoCo Menagerie model collection.
- Limitations: soft contacts mean small penetrations and compliance are inherent, so stiff or high-precision contact needs parameter tuning. Deformable support exists but is narrower than in dedicated FEM engines [Unverified: current scope].

**Example: contact box with force readout**

```python
import mujoco
import numpy as np

XML = """
<mujoco model="drop_test">
  <option timestep="0.002" gravity="0 0 -9.81" integrator="implicitfast"/>
  <worldbody>
    <geom name="floor" type="plane" size="5 5 0.1"
          friction="0.8 0.005 0.0001" solref="0.02 1" solimp="0.9 0.95 0.001"/>
    <body name="box" pos="0 0 0.5">
      <freejoint/>
      <geom name="box_geom" type="box" size="0.1 0.1 0.1" mass="1"
            friction="0.8 0.005 0.0001" condim="3"/>
    </body>
  </worldbody>
</mujoco>
"""

model = mujoco.MjModel.from_xml_string(XML)
data = mujoco.MjData(model)

for _ in range(1000):                            # 2 s
    mujoco.mj_step(model, data)

print("box height:", round(float(data.qpos[2]), 4))
print("active contacts:", data.ncon)

f6 = np.zeros(6)
total_normal = 0.0
for i in range(data.ncon):
    mujoco.mj_contactForce(model, data, i, f6)   # force in the contact frame
    total_normal += f6[0]                        # first component is the normal force
print("sum of normal forces [N]:", round(total_normal, 3), "(weight = 9.81 N)")
```

At rest the summed normal force should match the weight (about 9.81 N) within solver tolerance, and the box height settles slightly below 0.1 m because contacts are soft. The `implicitfast` integrator option exists in recent versions and may be absent in older ones.

**Example: integrator comparison via energy drift**

```python
import mujoco

PENDULUM = """
<mujoco>
  <option timestep="{dt}" integrator="{integrator}" gravity="0 0 -9.81">
    <flag energy="enable" contact="disable"/>
  </option>
  <worldbody>
    <body pos="0 0 2">
      <joint name="hinge" type="hinge" axis="0 1 0" damping="0"/>
      <geom type="capsule" fromto="0 0 0 0 0 -1" size="0.02" mass="1"/>
    </body>
  </worldbody>
</mujoco>
"""


def max_energy_error(integrator: str, dt: float, horizon: float = 20.0) -> float:
    model = mujoco.MjModel.from_xml_string(PENDULUM.format(dt=dt, integrator=integrator))
    data = mujoco.MjData(model)
    data.qpos[0] = 1.0                           # initial angle in radians
    mujoco.mj_forward(model, data)
    e0 = data.energy.sum()                       # potential + kinetic
    worst = 0.0
    for _ in range(int(horizon / dt)):
        mujoco.mj_step(model, data)
        worst = max(worst, abs(data.energy.sum() - e0))
    return worst


for integ in ("Euler", "RK4"):
    for dt in (0.004, 0.002, 0.001):
        print(f"{integ:5s} dt={dt:.3f}  max |E - E0| = {max_energy_error(integ, dt):.3e}")
```

Expected behavior [Inference, based on standard numerical-analysis properties, so verify empirically]: the Euler variant shows a bounded error that shrinks roughly in proportion to $h$, while RK4 gives a much smaller error at the same step but is not symplectic and can show slow drift over long horizons. Halving the step and confirming the error trend is a standard convergence check for any engine.

#### PhysX

**Key Points**

- Developed by NVIDIA (originating from Ageia). The PhysX SDK is available as open source under a BSD-3-Clause license, with details such as GPU kernel source availability varying by release [Unverified: per-release licensing of GPU components]. It was the long-time default engine of Unity and earlier Unreal versions.
- Supports rigid bodies, **reduced-coordinate articulations** (Featherstone-based, with implicit joint drives), joints, **CCD**, signed-distance-field (SDF) colliders for complex meshes, and in PhysX 5 additional modules such as FEM deformables, particle-based solvers, and cloth [Unverified: module availability in the build or host application you use].
- Solvers: **PGS** and **TGS** (substep-based), with patch-based friction and per-material combine modes (average, min, multiply, max).
- A **GPU pipeline** runs broad phase, narrow phase, and solver on the GPU, and a tensor/direct-GPU API exposes batched state to reinforcement-learning frameworks. This is the basis of **NVIDIA Isaac Sim** and **Isaac Lab**, where thousands of environments run in parallel on one device.
- In Omniverse and Isaac Sim, scenes are described in **OpenUSD** with the `UsdPhysics` schema plus PhysX-specific extensions, and URDF and MJCF importers convert robot descriptions.
- Limitations: heavy dependency on NVIDIA hardware for the fast path, a large API surface, and a game-oriented heritage, so robotics-grade accuracy needs careful configuration of solver iterations, drive stiffness, and contact offsets.

**Example: minimal PhysX scene (C++)**

```cpp
#include <PxPhysicsAPI.h>
#include <cstdio>
using namespace physx;

static PxDefaultAllocator gAllocator;
static PxDefaultErrorCallback gErrorCallback;

int main() {
    PxFoundation* foundation = PxCreateFoundation(PX_PHYSICS_VERSION, gAllocator, gErrorCallback);
    PxPhysics* physics = PxCreatePhysics(PX_PHYSICS_VERSION, *foundation, PxTolerancesScale());
    PxInitExtensions(*physics, nullptr);

    PxDefaultCpuDispatcher* dispatcher = PxDefaultCpuDispatcherCreate(2);
    PxSceneDesc desc(physics->getTolerancesScale());
    desc.gravity = PxVec3(0.0f, 0.0f, -9.81f);
    desc.cpuDispatcher = dispatcher;
    desc.filterShader = PxDefaultSimulationFilterShader;
    PxScene* scene = physics->createScene(desc);

    PxMaterial* material = physics->createMaterial(0.8f, 0.8f, 0.0f);  // static, dynamic, restitution
    scene->addActor(*PxCreatePlane(*physics, PxPlane(0, 0, 1, 0), *material));

    PxRigidDynamic* box = PxCreateDynamic(
        *physics, PxTransform(PxVec3(0.0f, 0.0f, 1.0f)),
        PxBoxGeometry(0.1f, 0.1f, 0.1f), *material, 1000.0f);          // density kg/m^3
    scene->addActor(*box);

    for (int i = 0; i < 1000; ++i) {                                    // 2 s at 500 Hz
        scene->simulate(1.0f / 500.0f);
        scene->fetchResults(true);
    }
    std::printf("box z = %f\n", box->getGlobalPose().p.z);

    scene->release();
    dispatcher->release();
    PxCloseExtensions();
    physics->release();
    foundation->release();
    return 0;
}
```

The `simulate` and `fetchResults` pair is the core loop. Creation functions and signatures follow the PhysX 4/5 SDK pattern and can change between releases.

#### Emerging Engines Worth Knowing

- **Newton** is an open-source GPU-accelerated physics engine built on NVIDIA Warp, announced as a collaboration involving NVIDIA, Google DeepMind, and Disney Research [Unverified: governance, release status, and feature set]. It targets robot learning workflows and is designed to interoperate with MuJoCo-style models.
- Other engines commonly encountered include Drake, Simbody, Project Chrono, Jolt, Havok, RaiSim, and Brax. They are not covered in detail here.

---

### Comparison

| Aspect | ODE | Bullet | DART | MuJoCo | PhysX |
| --- | --- | --- | --- | --- | --- |
| License (typical) | BSD-3 or LGPL | zlib | BSD | Apache-2.0 | BSD-3 (verify per release) |
| Core language | C / C++ | C++ | C++ (dartpy bindings) | C (Python bindings) | C++ |
| Formulation | Maximal | Maximal and multibody (Featherstone) | Generalized | Generalized | Maximal bodies plus reduced articulations |
| Contact model | Hard LCP with ERP/CFM | Impulse-based LCP (sequential impulse) | Boxed LCP | Soft convex optimization | PGS/TGS with compliance options |
| Default solver style | Dantzig or SOR/PGS | PGS (alternatives available) | Dantzig, PGS | Newton, CG, or PGS | TGS or PGS |
| Collision | Built-in (OPCODE or GIMPACT meshes) | Built-in (GJK/EPA, BVH) | FCL default, Bullet or ODE optional | Built-in (primitives, convex, SDF plugin) | Built-in (GPU capable, SDF colliders) |
| GPU path | No | Not mainstream | No | MJX (JAX), MuJoCo Warp | Yes (native GPU pipeline) |
| Deformables | No | Soft bodies | Limited | Flex and plugins | FEM, cloth, particles (PhysX 5) |
| Robot description | Programmatic | URDF, SDF, MJCF (via PyBullet) | URDF, SDF, SKEL | MJCF native, URDF import | Programmatic, USD, importers in Isaac Sim |
| Typical use | Legacy Gazebo Classic, Webots lineage | RL benchmarks, games, PyBullet | Gazebo, model-based control | RL, control research | Isaac Sim and Isaac Lab, Unity |
| Development activity | Low [Unverified] | Low [Unverified] | Active [Unverified] | Active | Active |

**Conventions that differ and cause silent bugs**

| Convention | ODE | Bullet | DART | MuJoCo | PhysX |
| --- | --- | --- | --- | --- | --- |
| Quaternion order in API | w, x, y, z | x, y, z, w | Eigen (constructor w first, storage x, y, z, w) | w, x, y, z | x, y, z, w |
| Friction combination | Set per contact | Product of the two coefficients | Engine-defined | Maximum by default (configurable) | Selectable (default average) |
| Up axis | Any | Any (scenes often Z-up) | Any | Any (Z-up by convention) | Any |

Check the current documentation for each engine, since defaults and conventions can change between versions.

```mermaid
flowchart TD
    A["Define primary goal"] --> B{"Massively parallel RL or large batches?"}
    B -->|"Yes"| C["PhysX via Isaac Lab or MuJoCo via MJX and MuJoCo Warp"]
    B -->|"No"| D{"Need clean articulated dynamics and analytic derivatives?"}
    D -->|"Yes"| E["DART or MuJoCo"]
    D -->|"No"| F{"Need deformables, broad scene tooling, or game-style features?"}
    F -->|"Yes"| G["Bullet or PhysX"]
    F -->|"No"| H{"Legacy codebase or minimal dependency footprint?"}
    H -->|"Yes"| I["ODE"]
    H -->|"No"| J["Prototype in two engines and compare"]
```

---

### Parameter Tuning and Stability

| Symptom | Likely cause | Remedies |
| --- | --- | --- |
| Objects jitter at rest | Timestep too large, stiff contact, low solver iterations | Smaller step or substeps, more iterations, softer contact parameters |
| Stacks sink or creep | Poor solver convergence at high mass ratios | More iterations, TGS or Newton solver, direct solver, avoid extreme mass ratios |
| Objects pass through thin walls | Tunneling ($v h \ge d_{\min}$) | CCD, thicker colliders, smaller step |
| Robot joints explode or oscillate | Explicit PD drive with high gain | Implicit drives, smaller step, reduce gains, add damping |
| Energy gain over time | Large step, non-conservative contact softness, bad inertia | Convergence test, verify inertia tensors, smaller step |
| Grasped objects slip | Friction combination rules, cone approximation | Check combine mode, increase friction, use elliptic cone or more friction facets |
| Joint separation in chains | Maximal-coordinate drift | Reduced-coordinate model, higher ERP, more iterations |
| Different engines disagree | Different contact models and conventions | Align timestep, friction, restitution, and inertia before comparing |

**Rules of thumb**

- Keep the physics step $h$ small enough that the fastest relevant dynamics (stiffest contact or drive) is resolved. A control loop can run slower than physics through substepping.
- Use **substepping** (smaller $h$) before simply raising iteration counts. Many engines get better stiffness per unit cost from substeps, though the best split is problem-dependent [Unverified: holds across all scenes].
- Check **inertia tensors**. Bad inertial parameters are among the most common causes of unrealistic motion, and engines may silently accept physically impossible values.
- Keep mass ratios moderate in contact-rich scenes, or switch to a solver designed for ill-conditioning.
- Make collision geometry simple and convex.

---

### Verifying and Validating Engines in Practice

**Refresher: verification vs. validation.** Verification asks whether the engine solves its equations correctly. Validation asks whether those equations (and the model parameters) reproduce the real system.

**Analytic checks that apply to any engine**

| Test | Analytic reference |
| --- | --- |
| Free fall | $z(t) = z_0 - \tfrac12 g t^2$ |
| Pendulum period (small angle, point mass) | $T = 2\pi\sqrt{L/g}$ |
| Sliding block with Coulomb friction | Stop distance $d = v_0^2 / (2\mu g)$ |
| Inclined plane | Slip threshold $\tan\theta = \mu$ |
| Elastic collision | Conservation of momentum and energy for restitution 1 |
| Resting contact | Sum of normal forces equals weight |

**Example: cross-engine regression test**

The Coulomb sliding test below runs the same scenario on MuJoCo and PyBullet and compares both with the analytic distance. Bullet multiplies the two friction coefficients while MuJoCo takes the maximum of the two geoms by default, so the code sets values accordingly to make the effective coefficient equal $\mu$ in both.

```python
import math

import mujoco
import pybullet as p
import pytest

MU, V0, G = 0.5, 2.0, 9.81
EXPECTED = V0 ** 2 / (2.0 * MU * G)               # about 0.408 m


def slide_mujoco(dt: float = 0.002, horizon: float = 2.0) -> float:
    xml = f"""
    <mujoco>
      <option timestep="{dt}"/>
      <worldbody>
        <geom type="plane" size="10 10 0.1" friction="{MU} 0 0"/>
        <body pos="0 0 0.1">
          <freejoint/>
          <geom type="box" size="0.1 0.1 0.1" mass="1" friction="{MU} 0 0"/>
        </body>
      </worldbody>
    </mujoco>"""
    model = mujoco.MjModel.from_xml_string(xml)
    data = mujoco.MjData(model)
    data.qvel[0] = V0
    for _ in range(int(horizon / dt)):
        mujoco.mj_step(model, data)
    return float(data.qpos[0])


def slide_pybullet(dt: float = 1.0 / 500.0, horizon: float = 2.0) -> float:
    cid = p.connect(p.DIRECT)
    try:
        p.setGravity(0, 0, -G, physicsClientId=cid)
        p.setTimeStep(dt, physicsClientId=cid)
        plane = p.createCollisionShape(p.GEOM_PLANE, physicsClientId=cid)
        ground = p.createMultiBody(0, plane, physicsClientId=cid)
        col = p.createCollisionShape(p.GEOM_BOX, halfExtents=[0.1] * 3, physicsClientId=cid)
        box = p.createMultiBody(1.0, col, basePosition=[0, 0, 0.1], physicsClientId=cid)
        f = math.sqrt(MU)                          # Bullet multiplies the two coefficients
        p.changeDynamics(ground, -1, lateralFriction=f, physicsClientId=cid)
        p.changeDynamics(box, -1, lateralFriction=f, physicsClientId=cid)
        p.resetBaseVelocity(box, linearVelocity=[V0, 0, 0], physicsClientId=cid)
        for _ in range(int(horizon / dt)):
            p.stepSimulation(physicsClientId=cid)
        return float(p.getBasePositionAndOrientation(box, physicsClientId=cid)[0][0])
    finally:
        p.disconnect(cid)


@pytest.mark.parametrize("scenario", [slide_mujoco, slide_pybullet])
def test_coulomb_slide_distance(scenario):
    # Tolerance reflects soft-contact and solver differences between engines.
    assert scenario() == pytest.approx(EXPECTED, abs=0.03)
```

The 3 cm tolerance is a starting value [Inference]. Tighten it empirically once you know your engines' behavior at your timestep.

**Validation against hardware**

- **System identification:** estimate masses, inertias, friction, joint damping, and actuator dynamics from logged robot data.
- **Compare outputs:** use normalized RMSE between simulated and measured trajectories as a quantitative fit metric.
- **Domain randomization:** vary friction, mass, damping, and latency across plausible ranges so policies and controllers are tested across a distribution instead of one nominal model.
- Treat the **reality gap** as unavoidable and quantify it per task.

---

### Software Engineering Practices

**Isolate the engine behind an interface.** A thin adapter lets the same scenarios and tests run on several engines and lets teams migrate when requirements change.

```python
from abc import ABC, abstractmethod
import numpy as np


class PhysicsBackend(ABC):
    @abstractmethod
    def load(self, model_path: str) -> None: ...
    @abstractmethod
    def reset(self, q0: np.ndarray, qd0: np.ndarray, seed: int) -> None: ...
    @abstractmethod
    def step(self, torques: np.ndarray) -> None: ...
    @abstractmethod
    def state(self) -> tuple[np.ndarray, np.ndarray]: ...    # (q, qdot) in SI units
    @abstractmethod
    def contacts(self) -> list[dict]: ...                     # normalized contact records
    @property
    @abstractmethod
    def dt(self) -> float: ...
```

**Practices**

- **Pin versions** of the engine, bindings, and model assets. Behavior changes between releases, including contact defaults and solver updates.
- **Normalize conventions** (units, quaternion order, frame definitions) inside the adapter, so application code never sees engine-specific layouts.
- **Fixed timestep and seeded randomness** for reproducible runs. Bit-exact reproducibility holds only within one software, hardware, and thread-count configuration.
- **Headless operation** (no GUI) in CI, with sharding across workers. Enable GPU runners for GPU-based engines.
- **Golden-trajectory tests:** record reference trajectories, and fail on drift beyond a tolerance after any engine or model update.
- **Model hygiene linting:** check for missing or non-positive inertia, non-physical mass ratios, non-convex collision shapes on dynamic bodies, and inconsistent units.
- **Record engine configuration** (timestep, solver, iterations, contact parameters) with every result for traceability.
- **Choose engines per question:** a fast approximate engine for exploration and learning, and a higher-fidelity configuration for validation, with the same scenarios running on both.

**Integration points**

- **Gazebo (modern)** selects physics through plugins of `gz-physics`, with DART as the common default. Plugin names and selection flags vary by release.
- **ROS 2** integrates through the simulator bridge. Run all nodes on simulated time (`use_sim_time`) so control logic follows the simulation clock.
- **Isaac Sim and Isaac Lab** drive PhysX through USD scene descriptions and a tensor API for batched environments.
- **MuJoCo** models are typically used directly through the Python bindings or through frameworks such as `dm_control` and Gymnasium.

---

### Conclusion

ODE, Bullet, DART, MuJoCo, and PhysX implement the same simulation pipeline with different design decisions. ODE and Bullet's rigid-body path use maximal coordinates and LCP-style solvers, DART and Bullet's multibody path favor generalized coordinates and exact articulated dynamics, MuJoCo uses a soft convex contact model with analytic dynamics, and PhysX adds a GPU pipeline and articulations for large-scale parallel simulation. The right choice depends on contact fidelity requirements, need for derivatives, parallelism, deformable support, and ecosystem. Whichever engine is used, results are credible only when timesteps and solver settings pass convergence checks, models have valid inertial and contact parameters, conventions are normalized, and key behaviors are validated against analytic references and real hardware data.

**Next Steps**

- Port one robot model across two engines, align friction, damping, and timestep, and quantify the trajectory differences with a normalized error metric.
- Add convergence and energy-drift tests to CI for every engine configuration in use.
- Build the adapter interface above and run a shared scenario suite on each backend.
- Run a sensitivity study over contact parameters (solref/solimp, ERP/CFM, solver iterations) and record the settings that give stable grasping and stacking.
- Evaluate a GPU-based pipeline for batch workloads and compare throughput and accuracy against a CPU baseline.

**Related Topics**

- Contact Modeling and Friction Cone Approximations
- Articulated Body Algorithms and Featherstone Dynamics
- Robot Description Formats (URDF, SDF, MJCF, USD)
- GPU-Accelerated Simulation and Parallel Environments
- Sim-to-Real Transfer and Domain Randomization
- System Identification and Model Calibration
- Collision Geometry Preparation and Convex Decomposition
- Deformable and Soft-Body Simulation