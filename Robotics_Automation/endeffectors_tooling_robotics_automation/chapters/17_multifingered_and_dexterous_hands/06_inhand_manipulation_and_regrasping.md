## In-Hand Manipulation and Regrasping


### Overview and Definitions

**In-hand manipulation** is changing the pose of a grasped object relative to the end-effector, using only the end-effector's own actuated degrees of freedom (DOF) and without setting the object down. The object stays in contact with the hand, and fingers, palm, and contact forces do the work.

**Regrasping** is changing the grasp itself, meaning the set of contact locations and the gripper-to-object relative pose. It can happen in three ways:

- Releasing and re-acquiring the object, usually via a support surface (pick-and-place regrasp).
- Moving contacts while holding the object (finger gaiting, sliding, finger relocation).
- Using external resources such as gravity, environmental contacts, or inertial forces (extrinsic dexterity).

Three supporting terms recur throughout:

- **Force closure**: a grasp can resist an arbitrary external wrench (force plus torque) using contact forces that lie inside their friction cones.
- **Friction cone**: the set of contact forces satisfying Coulomb's law, where tangential force magnitude is at most $\mu$ times the normal force.
- **Extrinsic dexterity**: obtaining in-hand-like reorientation with a simple gripper by exploiting forces from outside the hand.

In-hand manipulation and regrasping matter for tooling and automation for several reasons:

- The grasp that is best for acquiring a part is rarely the grasp that is best for using or placing it, for example when inserting a peg or holding a screwdriver.
- Reorienting inside the hand avoids large arm motions, which cuts cycle time and avoids arm singularities and joint limits.
- It removes the need for fixtures and regrasp stations in flexible cells.
- It enables tool use, assembly, and handover.

**Key Points**

- In-hand manipulation changes object pose inside a persistent grasp. Regrasping changes the grasp.
- Large rotations with a fixed contact set are impossible because of finger workspace limits. They require rolling, sliding, finger gaiting, or extrinsic help.
- The core trade-off is dexterity versus robustness. More DOF and sensing enable more motions, but they add control, calibration, and sim-to-real difficulty.

### Taxonomy

| Category | Mechanism | Typical End-Effector | Example Task |
| --- | --- | --- | --- |
| Fixed-contact repositioning | Fingers move but contact points on the object stay fixed (no slip, no roll) | 3+ fingers, roughly 9+ DOF | Small translation or tilt of a held part |
| Rolling | Fingertip pads roll on the object surface | Curved or compliant fingertips | Rotating a sphere in the fingertips |
| Sliding (controlled slip) | Grip force is modulated so the object slips deliberately | Parallel-jaw with force control, variable friction | Gravity-assisted slide to re-center a part |
| Finger gaiting | Fingers alternate between stance (holding) and swing (relocating) | 4+ fingers, or a 3-finger stance plus palm | Unbounded rotation of an object |
| Pivoting | Object rotates about the axis through the contact patch | Parallel-jaw with soft pads | Reorienting a pen or tool between two fingers |
| Extrinsic manipulation | Gravity, table or wall contact, or a pushing surface | Simple grippers | Pushing a grasped part against a wall to pivot it |
| Dynamic manipulation | Inertial forces, tossing, flipping | Any, with fast actuation | Flip-and-catch, pen spinning |
| Pick-and-place regrasp | Release, re-pose on a stable placement, re-acquire | Any | Regrasp stations |

Two human-hand classification schemes are commonly cited as inspiration:

- **Elliott and Connolly** classify by movement pattern: simple synergies, reciprocal synergies, and sequential patterns.
- **Exner** classifies by function: translation (finger-to-palm, palm-to-finger), shift, simple rotation, and complex rotation.

### Mathematical Foundations

#### Contact Models and Friction Cones

Contact models used for multi-fingered grasping:

- **Point contact without friction**: transmits only a normal force.
- **Point contact with friction**: transmits a normal force and two tangential forces.
- **Soft-finger contact**: adds a torsional (spin) moment about the normal, limited by a torsional friction coefficient.

For point contact with friction, the friction cone at contact $i$ is

$$\mathcal{FC}_i = \left\{ f_i = (f_{t1}, f_{t2}, f_n)^\top \;\middle|\; \sqrt{f_{t1}^2 + f_{t2}^2} \le \mu_i f_n,\; f_n \ge 0 \right\}$$

For linear-programming (LP) formulations, the cone is approximated by an $m$-sided pyramid:

$$f_i = \sum_{j=1}^{m} \lambda_{ij}\, d_{ij}, \quad \lambda_{ij} \ge 0, \quad d_{ij} = n_i + \mu_i\left(\cos\theta_j\, t_{1,i} + \sin\theta_j\, t_{2,i}\right)$$

Here $n_i$ is the inward contact normal, $t_{1,i}, t_{2,i}$ are tangent vectors, and $\theta_j = 2\pi j/m$. With this normalization, $f_{n,i} = \sum_j \lambda_{ij}$.

Minimum contact counts for force closure of general objects:

- **Frictionless contacts**: 4 in the plane and 7 in 3D.
- **With Coulomb friction**: 2 contacts in the plane and 3 in 3D can suffice for suitable geometries.

#### Grasp Map and Hand Jacobian

The **grasp map** $G$ maps stacked contact forces $f_c$ to the net wrench on the object, expressed in an object frame at the center of mass:

$$w = G f_c, \qquad G = \begin{bmatrix} G_1 & \cdots & G_k \end{bmatrix}, \qquad G_i = \begin{bmatrix} R_i \\ \hat{p}_i R_i \end{bmatrix}$$

For point contact with friction:

- $R_i$ is the orientation of contact frame $i$ in the object frame.
- $p_i$ is the contact position in the object frame.
- $\hat{p}_i$ is the skew-symmetric matrix of $p_i$.

The transpose $G^\top$ maps an object twist $V_o = (v_o, \omega_o)$ to the velocities of the material points on the object at the contacts, expressed in the contact frames.

The **hand Jacobian** $J_h(q)$ maps joint velocities to fingertip contact-point velocities in the contact frames and joint torques to contact forces:

$$v_c = J_h(q)\,\dot{q}, \qquad \tau = J_h(q)^\top f_c$$

#### Contact Constraint and Manipulability

If contact points stick to both finger and object (no slip, no roll), the kinematic constraint is

$$J_h(q)\,\dot{q} = G^\top V_o$$

Consequences:

- **Manipulable grasp**: any object twist is achievable when $\mathrm{range}(G^\top) \subseteq \mathrm{range}(J_h)$. A particular solution is $\dot{q} = J_h^{+} G^\top V_o$.
- **Self-motions**: joint motions in $\mathrm{null}(J_h)$ reposition the finger without moving the contacts. They are useful for avoiding joint limits.
- **Internal forces**: contact forces in $\mathrm{null}(G)$ produce no net wrench and set the squeeze that keeps contacts inside their friction cones.

**Example**: three fingers with 3 joints each and 3 point contacts with friction.

- $J_h$ is $9 \times 9$, $G^\top$ is $9 \times 6$, and $\mathrm{null}(G)$ has dimension 3.
- The hand can generate 6-DOF object motion with 3 internal (squeeze) modes left over.
- With rigid contacts, any commanded contact motion in those 3 squeeze modes would break contact or spike forces. In practice the fingers' compliance or impedance control absorbs them.

**Key Points**

- Fixed-contact motion is bounded by finger reach. Large reorientations require changing contacts, through rolling, sliding, or gaiting.
- Manipulability is a rank condition, so fingertip and joint layout matter as much as DOF count.

#### Rolling and Sliding Kinematics

For planar pure rolling between convex curves, the contact point moves at equal arc-length rates on both surfaces. The relative angular velocity is

$$\omega_{rel} = \dot{s}\,(\kappa_f + \kappa_o)$$

Here $\kappa_f$ and $\kappa_o$ are the signed curvatures of the finger and object at the contact, and $\dot{s}$ is the arc-length rate. For a wheel on a plane ($\kappa_f = 0$), this reduces to $\omega = \dot{s}/r$.

In 3D, Montana's contact equations give the evolution of the contact coordinates on both surfaces from the relative angular velocity and the curvature forms of the two surfaces. Sign and frame conventions vary between references, so use one consistent formulation when implementing.

Sliding contact follows Coulomb friction: when slipping, $f_t = -\mu f_n \hat{v}_{slip}$. Soft-finger torsional friction bounds the spin moment by $\lvert \tau_n \rvert \le \mu_t f_n$, which limits pivoting about the contact normal.

#### Object and Hand Dynamics

With $f_c$ defined as the force the fingers apply to the object:

$$M_o \dot{V}_o + C_o V_o = G f_c + w_{ext}$$



$$M(q)\ddot{q} + C(q,\dot{q})\dot{q} + g(q) = \tau - J_h^\top f_c$$

The **quasi-static** assumption drops inertial terms, leaving $G f_c + w_{ext} = 0$. It is valid when $\lVert M_o \dot{V}_o \rVert \ll \lVert G f_c \rVert$. Fast tasks such as pen spinning or toss-and-catch require the full dynamics.

#### Grasp Force Optimization

Given a desired wrench $w_d$, choose contact forces that satisfy equilibrium, stay inside the friction cones with a normal-force margin, and use minimal squeeze:

$$\min_{f_c} \; \lVert f_c \rVert_2^2 \quad \text{s.t.} \quad G f_c = w_d, \quad f_{n,i} \ge f_{min}, \quad \lVert f_{t,i} \rVert \le \mu_i f_{n,i}$$

This is a second-order cone program, or a QP with a pyramid approximation. Joint torques follow from $\tau = J_h^\top f_c$ plus gravity compensation, typically realized through fingertip impedance control:

$$\tau = J_h^\top\left[K_x(x_d - x) + D_x(\dot{x}_d - \dot{x})\right] + g(q)$$

### Regrasping Strategies

#### Pick-and-Place Regrasp Planning

Model regrasping as graph search:

$$\mathcal{G} = (\mathcal{V}, \mathcal{E}), \qquad \mathcal{V} = \{(s, g)\}$$

Here $s$ is a stable placement (object pose on a support) and $g$ is a grasp that is collision-free and kinematically reachable. Edges represent "place" and "re-grasp" transitions. Search (BFS, A*) from the initial grasp to any grasp satisfying the task constraint. This idea traces to the regrasp planning work of Tournassoud, Lozano-Pérez, and Mazer.

Practical considerations:

- Stable placements come from the convex hull of the object's mesh.
- Grasp candidates are sampled, filtered by force-closure quality (e.g., Ferrari–Canny epsilon), and then filtered by inverse kinematics (IK) and collision checks.
- The result is slow in cycle time but reliable. It is often the fallback when in-hand motion fails.

#### Finger Gaiting

Finger gaiting alternates stance fingers (holding and moving the object) with swing fingers (unloaded and relocating), analogous to legged locomotion. A gait step is valid when the remaining stance retains adequate stability:

$$\epsilon(\mathcal{C}\setminus\{j\}) \ge \epsilon_{min} \quad \text{and} \quad f^{*}_{stance} \le f_{max}$$

Here $\epsilon$ is a grasp quality metric, $\mathcal{C}$ is the contact set, and $f^{*}_{stance}$ is the minimum normal force needed to resist the external wrench.

[Inference] Four-finger hands usually have only three fingers on the object during a gait step, so stability often depends on gravity or palm support. Five-finger hands can keep more contacts.

Gaiting enables unbounded rotation. Key references are Hong et al. (1990), Leveroni and Salisbury (1996), and Han and Trinkle (1998).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 270" width="800" height="270" role="img" aria-label="Finger Gait Cycle (svg_diagram)">
<title>Finger Gait Cycle (svg_diagram)</title>
<rect x="0" y="0" width="800" height="270" fill="#ffffff" />
<text x="400" y="26" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Finger Gait Cycle, Three-Finger Stance (svg_diagram)</text>
<circle cx="100" cy="140" r="45" fill="#e8f0fe" stroke="#1a4b8c" stroke-width="2" />
<circle cx="300" cy="140" r="45" fill="#e8f0fe" stroke="#1a4b8c" stroke-width="2" />
<circle cx="500" cy="140" r="45" fill="#e8f0fe" stroke="#1a4b8c" stroke-width="2" />
<circle cx="700" cy="140" r="45" fill="#e8f0fe" stroke="#1a4b8c" stroke-width="2" />
<path d="M82,140 A18,18 0 0,1 118,140" fill="none" stroke="#555" stroke-width="1.5" marker-end="url(#ah)" />
<path d="M682,140 A18,18 0 0,1 718,140" fill="none" stroke="#555" stroke-width="1.5" marker-end="url(#ah)" />
<circle cx="100" cy="95" r="7" fill="#c0392b" />
<circle cx="61" cy="162.5" r="7" fill="#c0392b" />
<circle cx="139" cy="162.5" r="7" fill="#c0392b" />
<text x="100" y="80" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">F1</text>
<text x="46" y="180" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">F2</text>
<text x="154" y="180" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">F3</text>
<line x1="300" y1="95" x2="300" y2="73" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="4 3" />
<circle cx="300" cy="65" r="7" fill="#ffffff" stroke="#c0392b" stroke-width="2" />
<text x="300" y="50" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">F1</text>
<circle cx="261" cy="162.5" r="7" fill="#c0392b" />
<circle cx="339" cy="162.5" r="7" fill="#c0392b" />
<path d="M500,65 Q530,58 545,85" fill="none" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#ah)" />
<circle cx="548" cy="92" r="7" fill="#ffffff" stroke="#c0392b" stroke-width="2" />
<text x="566" y="90" font-family="sans-serif" font-size="11" text-anchor="start" fill="#111">F1</text>
<circle cx="461" cy="162.5" r="7" fill="#c0392b" />
<circle cx="539" cy="162.5" r="7" fill="#c0392b" />
<circle cx="731.8" cy="108.2" r="7" fill="#c0392b" />
<text x="748" y="104" font-family="sans-serif" font-size="11" text-anchor="start" fill="#111">F1</text>
<circle cx="661" cy="162.5" r="7" fill="#c0392b" />
<circle cx="739" cy="162.5" r="7" fill="#c0392b" />
<text x="100" y="222" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111">1. Tripod stance</text>
<text x="100" y="238" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#444">rotate object</text>
<text x="300" y="222" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111">2. Unload F1</text>
<text x="300" y="238" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#444">check stance margin</text>
<text x="500" y="222" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111">3. Swing F1</text>
<text x="500" y="238" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#444">collision-free path</text>
<text x="700" y="222" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111">4. Touchdown</text>
<text x="700" y="238" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#444">resume rotation</text>
<text x="400" y="262" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#444">Filled dot: finger in contact. Hollow dot: finger lifted.</text>
</svg>

```mermaid
stateDiagram-v2
    [*] --> Stance
    Stance --> Verify : select swing finger
    Verify --> Unload : stance still force-closed
    Verify --> Stance : margin too small, re-plan
    Unload --> Swing : contact force near zero
    Swing --> Touchdown : reach target contact
    Touchdown --> Stance : contact confirmed
    Touchdown --> Recover : contact missed
    Recover --> Stance : re-grasp
    Stance --> [*] : goal reached
```

#### Extrinsic Dexterity

Extrinsic dexterity lets simple grippers, even parallel-jaw ones, reorient objects using external effects. Dafle et al. (2014) catalogued these:

- **Gravity**: release grip force so the object swings or slides to a new pose under gravity, then re-tighten. Controlled slip is the simplest form.
- **Environmental contact**: press the object against a wall, table edge, or fixture to pivot it about a contact.
- **Inertial forces**: accelerate the gripper so inertial loads rotate the object within the grasp.
- **Prehensile pushing**: the gripper holds the object while a pusher or environmental contact applies a controlled push to shift it within the grasp (Chavan-Dafle and Rodriguez, 2015).

**Example**: reorienting a rod held by a parallel-jaw gripper.

1. Hold the rod off-center.
2. Reduce grip force until the rod's weight rotates it about the jaw axis, with rotation damped by friction (pivoting).
3. Re-close the jaws when the rod reaches the desired angle.

Behavior varies with friction, pad compliance, and rod mass distribution, so grip-force schedules need per-part calibration or tactile feedback.

#### Pivoting and Sliding Regrasp

- **Pivoting** rotates the object about the axis through the contact patch. The limit is the torsional friction moment, which depends on pad compliance, normal force, and contact area. Softer pads have larger contact patches and higher torsional friction, but they make pivoting less controllable.
- **Sliding regrasp** relocates a finger across the object surface while maintaining enough normal force on other contacts. It needs a reliable friction estimate or tactile slip sensing.

#### Dynamic Regrasp

Toss-and-catch, flip-and-regrasp, and spinning exploit inertial forces. They are fast and can achieve reorientations that quasi-static motion cannot, but they demand accurate models, high-bandwidth actuation, and careful safety limits.

### Planning and Control Approaches

#### Kinematic and Geometric Planning

Classical planners decompose the problem into a sequence of contact sets and motions between them. Examples include Rus (1999) for piecewise-smooth 3D objects and Sundaralingam and Hermans (2018), who alternate finger gaits with in-grasp motion. These methods can be efficient and interpretable but are sensitive to model errors and object-pose estimates.

#### Contact-Implicit Trajectory Optimization

Trajectory optimization treats contact as part of the decision variables:

$$\min_{x_{0:N},\,u_{0:N-1},\,\lambda_{0:N-1}} \; \ell_N(x_N) + \sum_{t=0}^{N-1} \ell(x_t, u_t)$$

subject to:

- Contact-aware dynamics: $x_{t+1} = F(x_t, u_t, \lambda_t)$.
- Complementarity: $0 \le \phi(q_t) \perp \lambda_{n,t} \ge 0$, where $\phi$ is the signed distance.
- Friction cone constraints (with maximum dissipation for sliding).
- Joint and torque limits.

Practical issues:

- The problem is a mathematical program with complementarity constraints (MPCC): nonconvex and often degenerate.
- The number of contact modes (separated, sticking, sliding directions) grows exponentially with the number of candidate contact pairs.
- Smoothing the contact model helps. Pang et al. (2023) used a smoothed quasi-dynamic contact model for global planning of contact-rich manipulation, including in-hand reorientation on an Allegro hand.

Related work includes Mordatch et al. (2012) on contact-invariant optimization for hand manipulation.

#### Sampling-Based Model Predictive Control

Sampling-based MPC (for example MPPI or predictive sampling) rolls out a physics simulator over candidate action sequences and picks or averages the best. It treats the simulator as a black box, handles contact naturally, and needs no gradients. Real-time performance depends heavily on simulator speed and horizon length, and behavior varies across contact models and hardware.

#### Hybrid Force-Position and Impedance Control

Low-level control layers usually look like this:

1. **Task-level goal**: target orientation or contact set.
2. **In-hand planner or policy**: about 10–30 Hz [Unverified: typical range; varies by platform].
3. **Fingertip impedance or joint PD control**: hundreds of Hz to kHz.
4. **Motor drivers** with current and thermal limits.

Position-controlled hands (many servo-based hands) are usually driven with joint position targets and PD gains. Torque-controlled hands can implement force closure and internal-force regulation directly.

### Learning-Based Approaches

#### Reinforcement Learning Formulation

A typical Markov decision process (MDP) for in-hand reorientation:

- **Observation**: joint positions, fingertip positions, object pose (from motion capture or vision), goal orientation, previous action.
- **Action**: joint position targets, either absolute or incremental deltas, passed to a PD controller.
- **Reward** (reorientation): $r_t = \kappa\,(d_{t-1} - d_t) + r_{success} - r_{drop}$, where $d_t$ is the rotation angle to the goal orientation.
- **Algorithm**: PPO (proximal policy optimization) with thousands of parallel GPU simulation environments. Asymmetric actor-critic is common, where the critic sees privileged simulator state.

Landmark results:

- **OpenAI Dactyl** (Andrychowicz et al., 2020): cube reorientation on a Shadow Hand, trained in simulation with heavy domain randomization and transferred to hardware with vision-based pose estimation.
- **Rubik's cube** (OpenAI et al., 2019): extended with automatic domain randomization (ADR).
- **DeXtreme** (Handa et al., 2023): transfer of agile in-hand manipulation from GPU simulation to an Allegro hand.
- **General reorientation** (Chen et al., 2021; Chen et al., 2023): teacher-student training on the Allegro hand, including visual-input policies for novel shapes.
- **Rapid motor adaptation for rotation** (Qi et al., 2022): proprioception-only in-hand rotation.
- **Touch-based and visuo-tactile rotation** (Yin et al., 2023; Qi et al., 2023; Yuan et al., 2023).
- **Pen spinning** (Wang et al., 2024).

```mermaid
flowchart LR
    S["Simulator with domain randomization"] --> T["Teacher policy: privileged state"]
    T --> D["Student policy: proprioception, vision, touch"]
    D --> R["Real hand deployment"]
    R --> E["Evaluation: success, drops, time to goal"]
    E --> S
```

#### Sim-to-Real Transfer

| Gap Source | Typical Mitigation |
| --- | --- |
| Friction and contact stiffness | Randomize friction, restitution, and contact parameters |
| Object mass, inertia, and size | Randomize mass, center of mass, and scale |
| Actuator dynamics and latency | Randomize PD gains, delay, and torque limits; identify real actuator response |
| Observation noise and calibration | Add noise and bias; randomize camera and sensor offsets |
| Unmodeled disturbances | Random pushes and gravity perturbations |
| Pose-estimation error | Train with noisy poses; use multi-camera estimation or tactile fusion |

**Teacher-student and rapid motor adaptation (RMA).** A teacher policy $\pi(a_t \mid o_t, z_t)$ gets a latent $z_t = \mu(e_t)$ encoded from privileged environment parameters $e_t$ (friction, mass, and so on). A student estimates the latent from a history $h_t$ of proprioception and actions:

$$\mathcal{L} = \lVert \phi(h_t) - \operatorname{sg}[z_t] \rVert_2^2$$

where $\operatorname{sg}[\cdot]$ is the stop-gradient. The student can then be deployed with only onboard sensing.

**Imitation and teleoperation.** Human demonstrations can be collected via vision-based or glove-based teleoperation. A retargeting step solves $\min_q \sum_i \lVert x^{robot}_i(q) - x^{human}_i \rVert^2$ to map human fingertip positions to robot joint angles. DexPilot (Handa et al., 2020) is a well-known example.

**Key Points**

- RL policies discover gaits and rolling strategies that are hard to hand-design, but they are sensitive to reward shaping and randomization ranges.
- Proprioception-only policies can succeed for palm-up rotation tasks. Vision or touch becomes important for arbitrary orientation, palm-down operation, and precise goals.
- Behavior of learned policies varies across hardware, controller gains, and simulator versions. Evaluate on hardware before trusting simulator success rates.

### Sensing

| Modality | Signals | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Proprioception | Joint encoders, motor current | Fast, always available | Contact and object state are only implicit |
| Tactile | Contact location and force, slip vibrations, shear | Direct contact information, works under occlusion | Coverage, calibration, wear, integration cost |
| Vision | RGB or depth, object pose | Global object state | Occlusion by fingers, latency |

Common sensors include BioTac-style fluid-filled tactile sensors, GelSight- and DIGIT-style camera-based tactile sensors, and taxel arrays.

**Slip detection.** Incipient slip can be flagged when the contact force ratio $\lVert f_t \rVert / f_n$ approaches $\mu$, or by high-frequency vibration signatures. Tactile regrasping policies (for example Calandra et al., 2018) use such signals to trigger corrective regrasps.

### Hardware Considerations

| Platform | Fingers | Actuated DOF (approx.) | Notes |
| --- | --- | --- | --- |
| Shadow Dexterous Hand | 5 | 20 (24 joints) | Human-like; used in OpenAI Dactyl |
| Allegro Hand | 4 | 16 | Widely used in RL research |
| LEAP Hand | 4 | 16 | Open-source, low-cost design (Shaw et al., 2023) |
| TriFinger | 3 | 9 | Research platform for manipulation benchmarks |
| Yale OpenHand-style underactuated hands | 2–3 | Few actuators | Compliant, robust; limited in-hand motion |
| Parallel-jaw gripper | 2 (rigid jaws) | 1 | Relies on extrinsic dexterity |

Verify exact specifications against manufacturer documentation, as they vary between hand versions.

**Fingertip design for tooling.** Fingertip geometry and material directly set what regrasp strategies are possible:

- **Soft elastomer pads**: higher friction and contact area, and torsional friction for soft-finger contacts, but harder to slide and roll predictably.
- **Hard, curved tips**: easier rolling and sliding, lower grip margin.
- **Textured or variable-friction surfaces**: allow tunable slip.
- **Active-surface fingertips** (rollers, belts): can translate an object within the grasp without moving the finger.

Friction coefficients vary widely with material, surface condition, and contamination [Unverified as general numbers], so measure them for the actual pad-part pair.

### Practical Example: Stance Feasibility and Grasp Quality

This script builds a friction-pyramid wrench set from a list of contacts, evaluates a Ferrari–Canny-style quality metric, computes the minimum normal force needed to resist gravity, and tests whether each finger could be unloaded (the gait-step check).

```python
import numpy as np
from scipy.optimize import linprog
from scipy.spatial import ConvexHull


def contact_frame(n):
    """Rotation whose columns are [t1, t2, n]; n is the inward normal."""
    n = n / np.linalg.norm(n)
    a = np.array([1.0, 0.0, 0.0]) if abs(n[0]) < 0.9 else np.array([0.0, 1.0, 0.0])
    t1 = np.cross(n, a)
    t1 /= np.linalg.norm(t1)
    t2 = np.cross(n, t1)
    return np.column_stack([t1, t2, n])


def primitive_wrenches(p, n, mu, m=8):
    """Friction-pyramid edge wrenches for one contact (unit normal component)."""
    R = contact_frame(n)
    t1, t2, nn = R[:, 0], R[:, 1], R[:, 2]
    rows = []
    for th in np.linspace(0.0, 2.0 * np.pi, m, endpoint=False):
        d = nn + mu * (np.cos(th) * t1 + np.sin(th) * t2)
        rows.append(np.hstack([d, np.cross(p, d)]))
    return np.array(rows)  # (m, 6)


def grasp_wrench_set(contacts, mu, m=8):
    return np.vstack([primitive_wrenches(p, n, mu, m) for p, n in contacts])


def min_normal_force(W, w_ext):
    """min sum(lambda) s.t. W^T lambda = -w_ext, lambda >= 0.
    Each generator has unit normal component, so sum(lambda) = total normal force."""
    res = linprog(c=np.ones(W.shape[0]), A_eq=W.T, b_eq=-w_ext,
                  bounds=(0, None), method="highs")
    return res.fun if res.success else None


def ferrari_canny_l1(W, torque_scale=1.0):
    """Distance from origin to the nearest hull facet (0 if origin not strictly inside)."""
    Ws = W.copy()
    Ws[:, 3:] /= torque_scale  # characteristic length makes units consistent
    try:
        hull = ConvexHull(Ws)
    except Exception:
        return 0.0  # degenerate (rank-deficient) wrench set
    return max(0.0, -hull.equations[:, -1].max())


def evaluate(contacts, mu, w_ext, r):
    W = grasp_wrench_set(contacts, mu)
    return ferrari_canny_l1(W, torque_scale=r), min_normal_force(W, w_ext)


if __name__ == "__main__":
    r, mu = 0.03, 0.5                       # sphere radius [m], friction coefficient
    w_ext = np.array([0, 0, -0.981, 0, 0, 0])  # 0.1 kg object under gravity [N, N*m]

    # Four contacts on a sphere (tetrahedral layout), inward normals
    pts = np.array([[1, 1, 1], [1, -1, -1], [-1, 1, -1], [-1, -1, 1]], float)
    pts = r * pts / np.linalg.norm(pts, axis=1, keepdims=True)
    contacts = [(p, -p / np.linalg.norm(p)) for p in pts]

    eps, fmin = evaluate(contacts, mu, w_ext, r)
    print(f"full grasp: epsilon={eps:.4f}, min normal force={fmin}")

    for j in range(len(contacts)):
        stance = [c for i, c in enumerate(contacts) if i != j]
        eps_j, fmin_j = evaluate(stance, mu, w_ext, r)
        ok = eps_j > 0.0 and fmin_j is not None
        print(f"unload finger {j}: epsilon={eps_j:.4f}, min normal force={fmin_j}, "
              f"stance_ok={ok}")
```

**Output**

The script prints one line for the full grasp and one line per candidate swing finger:

- **epsilon**: a dimensionless quality score. It is zero when the contact set is not force-closed and grows with the grasp's ability to resist arbitrary wrenches.
- **min normal force**: the smallest total normal force (in newtons) needed to balance the external wrench, or `None` if the wrench cannot be resisted.
- **stance_ok**: true when the reduced stance is force-closed and can resist the external wrench.

The numeric values depend on friction, contact geometry, pyramid resolution, and the SciPy/Qhull version. Whether removing a given finger leaves a valid stance depends on the specific geometry. Check each case rather than assuming.

### Practical Example: Reward for Axis Rotation

This is a reward skeleton for training a policy to rotate an object about a target axis. It follows the structure commonly used in in-hand rotation work: a clipped angular-velocity term plus regularizers. The weights are illustrative hyperparameters, not values from a specific paper.

```python
import torch


def compute_rotation_reward(obj_angvel, obj_linvel, obj_pos, obj_pos_ref,
                            q, q_ref, qd, tau, axis, dropped, w=None):
    """
    obj_angvel, obj_linvel, obj_pos, obj_pos_ref: (N, 3)
    q, q_ref, qd, tau: (N, J)
    axis: (3,) unit vector for the target rotation axis
    dropped: (N,) bool
    """
    w = w or dict(rot=1.0, pose=-0.3, torque=-0.05, work=-0.5,
                  lin=-0.3, pos=-1.0, drop=-10.0)

    r_rot = torch.clamp((obj_angvel * axis).sum(-1), min=-0.5, max=0.5)  # rad/s, clipped
    r_pose = ((q - q_ref) ** 2).sum(-1)      # stay near a canonical hand pose
    r_torque = (tau ** 2).sum(-1)            # discourage large torques
    r_work = (tau * qd).sum(-1).abs()        # discourage wasted mechanical work
    r_lin = (obj_linvel ** 2).sum(-1)        # keep the object from drifting
    r_pos = ((obj_pos - obj_pos_ref) ** 2).sum(-1)  # keep the object near the palm

    reward = (w["rot"] * r_rot + w["pose"] * r_pose + w["torque"] * r_torque
              + w["work"] * r_work + w["lin"] * r_lin + w["pos"] * r_pos)
    return reward + w["drop"] * dropped.float()
```

Practical notes:

- Define `dropped` from object height or distance to the palm, with a margin against tracking noise.
- Clip the rotation term so that violent spinning does not dominate.
- Tune weights per platform. Torque and work penalties matter for hardware safety, since servo-based hands can overheat under sustained loads.

Gymnasium-Robotics provides Shadow Hand tasks (for example `HandManipulateBlock`), and several GPU-simulation frameworks include Allegro and Shadow hand environments. Environment names and APIs change between versions, so check current documentation.

### Evaluation Metrics and Benchmarks

Commonly reported metrics:

- **Success rate** and **consecutive successes** before a drop.
- **Time to goal**, or rotation speed about the target axis (rad/s).
- **Orientation accuracy**: final angular error to the goal, in radians.
- **Drop rate** and **time to drop**.
- **Generalization**: performance on unseen object shapes, masses, and friction.
- **Robustness**: performance under perturbations, different hand orientations (palm-up, palm-down), and sensor noise.
- **Grasp quality along the trajectory**: minimum Ferrari–Canny epsilon or minimum normal-force margin.

Benchmarks and platforms include the Shadow Hand tasks above, and TriFinger-based robot-in-the-cloud benchmarks used in dexterous manipulation competitions.

### Failure Modes and Debugging

| Failure Mode | Likely Cause | Diagnostic or Mitigation |
| --- | --- | --- |
| Object drop during gait | Stance margin too small, gravity direction changed, unloading too fast | Check $\epsilon$ and $f^{*}$ before unloading; add margin |
| Object jams or stalls | Kinematic singularity or joint limit | Check $J_h$ conditioning; use null-space self-motion |
| Fingers collide | Missing self-collision constraints | Add collision checks in planning or a penalty in the reward |
| Slip during rotation | Friction overestimated, insufficient squeeze | Measure friction; raise internal force; use tactile slip detection |
| Sim policy fails on hardware | Actuator latency, gains, friction mismatch | System identification; widen randomization; add action smoothing |
| Actuator overheating | Sustained high torque | Add torque and work penalties; monitor temperature |
| Tracking loss | Vision occlusion by fingers | Multi-camera setup; fuse tactile; filter pose estimates |
| Simulator exploitation | Policy uses unrealistic contact behavior | Test with different contact parameters; inspect rollouts |

**Design Rules of Thumb**

- Keep the object near the palm center and away from finger joint limits.
- Maintain at least three stance contacts, and check stability before every unload step.
- Choose contact locations that maximize the quality metric, and keep squeeze forces above a margin over the minimum needed.
- Use compliance (soft pads, impedance control) to absorb small contact-position errors.
- Enforce force, current, and temperature limits in the low-level controller, independent of the planner or policy.
- Validate on hardware with low-speed, low-force runs before increasing speed.

**Conclusion**

In-hand manipulation and regrasping let an end-effector reposition and reorient objects without setting them down, using rolling, sliding, pivoting, finger gaiting, or external forces. Grasp-map and hand-Jacobian analysis explains what fixed-contact motion can achieve and why contact changes are needed for large reorientations. Classical planners, contact-implicit optimization, sampling-based MPC, and learned policies each trade interpretability, generality, and hardware transfer differently. Reliable systems combine good fingertip and hand design, force-closure margin checks, appropriate sensing, and conservative low-level safety limits. Behavior varies with hardware, friction, simulator, and object properties, so validate empirically.

**References**

Bibliographic details below are cited from memory. [Unverified] Confirm venues and years before formal citation.

- Salisbury and Craig (1982), articulated hands and force control.
- Tournassoud, Lozano-Pérez, and Mazer (1987), regrasping.
- Montana (1988), kinematics of contact and grasp.
- Hong, Lafferriere, Mishra, and Tan (1990), fine manipulation with multifingered hands.
- Ferrari and Canny (1992), planning optimal grasps.
- Murray, Li, and Sastry (1994), *A Mathematical Introduction to Robotic Manipulation*.
- Leveroni and Salisbury (1996), reorienting objects with grasp gaits.
- Han and Trinkle (1998), dexterous manipulation by rolling and finger gaiting.
- Rus (1999), in-hand dexterous manipulation of piecewise-smooth 3D objects.
- Bicchi (2000), hands for dexterous manipulation and robust grasping.
- Okamura, Smaby, and Cutkosky (2000), overview of dexterous manipulation.
- Mordatch, Popović, and Todorov (2012), contact-invariant optimization for hand manipulation.
- Bullock, Ma, and Dollar (2013), hand-centric classification of manipulation.
- Dafle et al. (2014), extrinsic dexterity.
- Chavan-Dafle and Rodriguez (2015), prehensile pushing.
- Calandra et al. (2018), learning to grasp and regrasp with vision and touch.
- Sundaralingam and Hermans (2018), geometric in-hand regrasp planning.
- OpenAI et al. (2019), solving Rubik's cube with a robot hand.
- Andrychowicz et al. (2020), learning dexterous in-hand manipulation.
- Handa et al. (2020), DexPilot.
- Chen et al. (2021), a system for general in-hand object re-orientation.
- Qi et al. (2022), in-hand object rotation via rapid motor adaptation.
- Handa et al. (2023), DeXtreme.
- Chen et al. (2023), visual dexterity.
- Pang et al. (2023), global planning for contact-rich manipulation via local smoothing.
- Shaw, Agarwal, and Pathak (2023), LEAP Hand.

**Related Topics**

- Grasp synthesis and grasp quality metrics for multi-fingered hands
- Underactuated and compliant hand design, and synergy-based control
- Tactile sensing technologies and slip detection
- Fingertip design, materials, and friction characterization
- Contact-implicit optimization and smoothing methods
- Sim-to-real transfer, domain randomization, and system identification
- Teleoperation and motion retargeting for dexterous hands
- Tool use and in-hand tool reorientation
- Dual-arm and hand-to-hand regrasp and handover