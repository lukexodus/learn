## Underactuation principles and degrees of actuation


### Overview

A gripper is **underactuated** when it has fewer independent actuators than degrees of freedom (DOF). The remaining motions are not commanded directly. They are resolved passively by contact with the object, springs, flexures, mechanical couplings, or joint limits. The result is an **adaptive** gripper. It closes around objects of different shapes and sizes, spreads grasp force over several contacts, and needs little sensing or planning.

Three quantities define the topic:

- **Degrees of freedom (DOF), $n$**: the number of independent coordinates needed to describe the gripper's configuration (for a serial finger, the number of joints).
- **Degrees of actuation (DOA), $m$**: the number of independent actuator inputs (motors, pneumatic channels, tendon drives).
- **Degrees of underactuation (DOU)**: $\text{DOU}=n-m$. It is the number of motions that must be resolved by mechanics rather than control.

The design question is how the mechanism turns $m$ inputs into $n$ joint motions, and how contact forces are distributed once the object is touched.

**Key Points**

- Underactuation trades controllability for adaptability, simplicity, low weight, low cost, and robustness to uncertainty in object pose and shape.
- DOA counts independent actuator inputs. It is not the number of motors multiplied by the number of fingers, because differential mechanisms can drive many fingers from one motor.
- With the actuators locked, the passive motion directions form the null space of the transmission matrix, and its dimension is the DOU. Contacts, springs, and joint limits must constrain these motions for the grasp posture to be statically determined.
- The contact-force distribution is set by the mechanism design (moment arms, link lengths, coupling ratios) and not by a controller. Choosing these parameters is the main design act.
- Equilibrium with positive contact forces is necessary but not sufficient for a stable grasp. Unstable equilibria can eject the object.
- Underactuated hands are well suited to grasping and holding. In-hand manipulation generally needs more DOA or additional mechanisms, and results are design dependent.
- Values and examples here are starting points. Behavior varies with friction, geometry, stiffness, and fabrication, so validate on the actual hand.

### Core Definitions

| Term | Definition | Notes |
| --- | --- | --- |
| Degrees of freedom $n$ | Independent joint coordinates of the finger or gripper | Finger-level or hand-level, state which |
| Degrees of actuation $m$ | Independent actuator inputs | Counts after any differential or coupling |
| Degree of underactuation | $n-m$ | Passive motions resolved by mechanics |
| Fully actuated | $m=n$ | Every joint independently commanded |
| Underactuated | $m<n$ | Adaptive, posture depends on contact |
| Redundantly actuated | $m>n$ (or more actuators than needed for the task wrench) | Allows internal forces, stiffness control, antagonistic setups |
| Transmission matrix $R$ | Maps joint rates to actuator (tendon or crank) rates | Fixes how actuator effort is split across joints |
| Passive element | Spring, flexure, clutch, stop, or compliant pad | Resolves the DOU motions |
| Adaptive grasp | Posture set by contact with the object | Contrast with a posture set by the controller |
| Synergy | Low-dimensional coordination of many joints, $q=q_0+Sz$ | Underactuation is a hardware implementation of a synergy |

#### Related Counts

| Quantity | Meaning |
| --- | --- |
| Mobility $M$ of a mechanism | Number of independent coordinates of its linkage (Grübler-Kutzbach count) |
| Task DOF | DOF needed by the task. A free rigid object needs 6 |
| Contacts $c$ | Number of contact points (or independent contact normal forces) |
| Internal grasp forces | Contact force combinations that do no net work on the object |

### Counting Mobility

The **Grübler-Kutzbach criterion** gives mobility from link and joint counts. For a planar mechanism with $N$ links (ground included), $J$ joints, and joint $i$ allowing $f_i$ relative DOF:

$$M=3(N-1)-\sum_{i=1}^{J}\left(3-f_i\right)$$

For a spatial mechanism:

$$M=6(N-1)-\sum_{i=1}^{J}\left(6-f_i\right)$$

| Mechanism | $N$ | Joints | $M$ |
| --- | --- | --- | --- |
| Planar 3-phalanx serial finger | 4 (ground plus 3 phalanges) | 3 revolute | 3 |
| Planar four-bar | 4 | 4 revolute | 1 |
| Two-phalanx linkage finger (crank and coupler) | 5 | 5 revolute | 2 |

For the last mechanism, $M=2$ counts the crank angle. With a motor on the crank, $m=1$ and $\text{DOU}=1$. The criterion gives the generic count. Special geometries (parallel links, symmetric layouts) can have a higher true mobility than the formula predicts. Check mechanisms with parallel or repeated links by analysis or a physical model.

For tendon-driven fingers, $n$ is simply the number of joints, because the tendon is a transmission and not a linkage loop.

### Why Underactuate

| Motivation | Mechanism |
| --- | --- |
| Shape adaptation | Joints move until each phalanx touches the object, with no model of the object |
| Fewer actuators | Lower mass, cost, wiring, and control channels |
| Uncertainty tolerance | Pose error is absorbed by passive closing |
| Distributed contact | Several contacts share the load, giving lower peak contact pressure |
| Robustness | Fewer parts to fail, with mechanical safety (springs, clutches, force limits) |
| Simplified control | One command (position, torque, or pressure) closes the whole hand |

| Cost | Consequence |
| --- | --- |
| Limited controllability | The passive DOF cannot be commanded independently |
| Design-fixed force distribution | The ratio of contact forces depends on geometry and transmission |
| Unpredictable final posture | The posture depends on object geometry, friction, and contact order |
| Possible instability | A grasp can eject or rotate the object |
| Limited manipulation | Fewer controllable DOF in the hand-object system |
| Stiffness trade-off | Soft springs are adaptive but give a compliant hold, and stiff springs resist adaptation |

### Kinetostatic Principles

#### Transmission and Virtual Work

Let $q\in\mathbb{R}^n$ be joint coordinates and $u\in\mathbb{R}^m$ the actuator efforts (tendon tensions or crank torques). For a linear coupling, the actuator rates relate to joint rates by:

$$\dot{s}=R\,\dot{q},\qquad R\in\mathbb{R}^{m\times n}$$

For a single tendon over pulleys of radii $r_i$, $R=\begin{bmatrix}r_1&r_2&\cdots&r_n\end{bmatrix}$. Power conservation ($u^T\dot{s}=\tau_a^T\dot{q}$ for the actuator-induced joint torques $\tau_a$) gives:

$$\tau_a=R^T u$$

Torsional springs at the joints add a restoring torque. The total joint torque balance is:

$$R^T u-K(q-q_0)=J_c^T f_c$$

where $K$ is the joint stiffness matrix, $q_0$ the rest posture, $J_c$ the contact Jacobian (rows map joint rates to the normal velocity of each contact), and $f_c\ge0$ the normal contact force magnitudes. Contact forces here are frictionless and normal to the contact surface. Friction and tangential components extend the model.

#### Pre-Contact Posture (Free Motion)

With no contact ($f_c=0$) and linear springs, the posture follows from the actuator effort alone:

$$q=q_0+K^{-1}R^T u$$

The finger therefore moves on an $m$-dimensional family of postures set by the actuator inputs. For a diagonal $K$ and one tendon:

$$\theta_i=\theta_{i0}+\frac{r_i u}{k_i}\quad\Rightarrow\quad\frac{\theta_i}{\theta_j}=\frac{r_i/k_i}{r_j/k_j}\ \ (\text{zero preload})$$

With spring preload torque $\tau_{p,i}$, joint $i$ moves only after $r_i u>\tau_{p,i}$, so:

$$\theta_i=\frac{r_i u-\tau_{p,i}}{k_i}\quad\text{for}\quad u>\frac{\tau_{p,i}}{r_i}$$

The joint with the lowest threshold $\tau_{p,i}/r_i$ moves first. This is how the **closing sequence** (proximal first, distal first, or simultaneous) is programmed.

#### Locked Actuators and the Passive Subspace

When the actuators are held fixed, the finger can still move in directions that leave the actuator coordinate unchanged: the null space of $R$. Let the columns of $N$ span $\text{null}(R)$, so $RN=0$. Its dimension is $n-\text{rank}(R)$, which equals the DOU for full-rank $R$. These passive motions must be resisted by contacts, springs, or limits. Otherwise the finger collapses along them.

#### Contact-Force Space

Ignoring springs, multiply the equilibrium $R^Tu=J_c^Tf_c$ by $N^T$:

$$N^T J_c^T f_c=N^T R^T u=(RN)^Tu=0$$

Therefore contact forces must satisfy $(J_cN)^T f_c=0$: they do no virtual work on the passive motions. The feasible set has dimension:

$$\dim\{f_c\}=c-\text{rank}\left(N^TJ_c^T\right)$$

Generically $\text{rank}=\min(c,\,n-m)$. This yields three results (spring-free, frictionless, fixed contact positions):

1. **Nonzero contact force requires $c>n-m$** (more contacts than the DOU). With $c\le n-m$ the only equilibrium is zero force.
2. **With $c=n$ contacts** (one per DOF), the force space has dimension $m$. Each actuator scales one force pattern, so force distribution is fixed by design.
3. **With $c>n$ contacts**, the force distribution is statically indeterminate, and compliance of pads and joints decides the sharing.

Springs relax result 1. Preloaded or stiff springs can hold the passive directions, so force can exist with fewer contacts, at the cost of a stiffness-dependent force distribution.

#### Positive-Force Condition: Two-Phalanx Example

Take a planar finger with 2 joints and one tendon ($n=2$, $m=1$, $\text{DOU}=1$), with phalanx 1 of length $l_1$, contact 1 at distance $a_1$ along phalanx 1, contact 2 at distance $a_2$ along phalanx 2, and joint 2 at angle $\theta_2$. Normal-direction contact velocities give:

$$J_c=\begin{bmatrix}a_1&0\\ l_1\cos\theta_2+a_2&a_2\end{bmatrix},\qquad N\propto\begin{bmatrix}r_2\\-r_1\end{bmatrix}$$

The constraint $(J_cN)^Tf_c=0$ becomes:

$$a_1 r_2\,f_1+\left[(l_1\cos\theta_2+a_2)r_2-a_2r_1\right]f_2=0$$

For both $f_1,f_2>0$ the bracket must be negative, which gives a **design condition on the pulley ratio**:

$$\frac{r_2}{r_1}<\frac{a_2}{l_1\cos\theta_2+a_2},\qquad\frac{f_2}{f_1}=\frac{a_1r_2}{a_2r_1-(l_1\cos\theta_2+a_2)r_2}$$

Physically, the passive (tendon-length-preserving) motion would open one phalanx while closing the other. Both phalanges press the object only if the distal joint takes a small enough share of the tendon torque. If the condition fails, the model has no positive-force equilibrium for that contact layout. The finger would then continue to close, or the distal phalanx would lose contact. The condition is geometry specific, so recompute it for each contact layout.

#### Unilateral Constraints, Friction, and Stability

- Contact forces are unilateral: $f_{n,i}\ge0$. Tangential forces must stay inside the friction cone, $|f_{t,i}|\le\mu f_{n,i}$.
- Equilibrium is a stationary point of the total potential energy (springs plus work of actuator and contact). It is stable if the Hessian is positive definite on the free motions. Unstable equilibria can cause **ejection** of the object or a sudden snap to another configuration. Birglen and Gosselin's kinetostatic analysis of underactuated fingers developed such stability conditions for two-phalanx and three-phalanx fingers [verify the specific stability criteria for your geometry by analysis or test].
- Contact point position matters. Contacts near a fingertip or on the far side of the phalanx change the sign structure of $J_cN$ and so the feasible force ratio.

### Mechanisms for Implementing Underactuation

| Mechanism | How the DOU is resolved | Example uses | Limitations |
| --- | --- | --- | --- |
| Tendon with pulleys and springs | Tendon splits torque by moment arm, springs set the closing order | Fin-ray style, OpenHand-style fingers, prosthetic fingers | Tendon friction, slack, spring tuning |
| Linkage coupling (four-bar, crank-coupler) | Link geometry sets joint coupling, with stops and springs | Two-finger adaptive grippers with one motor | Fixed trajectory before contact, link complexity |
| Differential (whiffletree, movable pulley, lever) | Equalizes or weights force among branches | Hirose-type soft grippers, multi-finger or multi-phalanx distribution | Added mechanism, friction, travel limits |
| Torque-switching clutch | Locks or releases a joint depending on torque | BarrettHand-type finger transmissions | Mechanical complexity, wear |
| Flexure joints (monolithic) | Elastic flexures give joint stiffness and return | Polymer-cast fingers (for example SDM Hand) | Fatigue, fixed stiffness |
| Pneumatic or hydraulic chambers | Chamber inflation with compliant body sets curvature | Soft fingers | Needs strain-limiting layers and design |
| Adaptive synergy | One drive tendon through all joints with elastic elements | Pisa/IIT SoftHand | Tendon friction, routing complexity |

#### Differential Mechanisms

For a force-distributing differential with $n$ branch outputs and weights $w_i$ ($\sum w_i=1$), the branch forces and actuator displacement are:

$$f_i=w_iu,\qquad x_a=\sum_{i=1}^{n}w_ix_i$$

Power conservation ($u\dot{x}_a=\sum f_i\dot{x}_i$) ties these two relations together: the force-sharing weights equal the displacement-averaging weights. For an equal-weight whiffletree ($w_i=1/n$), every branch carries the same force regardless of how far it has moved. A blocked branch holds its share while the other branches keep closing until they also reach an obstacle or limit.

#### Tendon Friction

Tendon routing loses tension to friction. The capstan relation for a tendon wrapped through angle $\varphi$ over a surface with friction coefficient $\mu$ is:

$$T_{out}=T_{in}\,e^{-\mu\varphi}\quad(\text{driven direction})$$

The loss is larger for sharp bends and long routing, and it changes the effective $R$ and the joint torque split. It also produces hysteresis between closing and opening. Use low-friction guides (PTFE sleeves, pulleys, polished channels) and include friction in the model if the force ratio matters.

#### Adaptive Synergies

A postural synergy represents hand joint motion as a low-dimensional combination:

$$q=q_0+S\,z,\qquad z\in\mathbb{R}^m,\ m<n$$

A reference posture $q_{ref}=q_0+Sz$ drives an impedance (soft) coupling to the joints, with $\tau=K(q_{ref}-q)$. In the linear case this matches the tendon-spring formulation, because $q=q_0+K^{-1}R^Tu$ has the same form with $S=K^{-1}R^T$ and $z$ tied to $u$. Thus a **soft synergy** hand is an underactuated hand in which stiffness lets the posture deviate from the synergy under contact. Studies of human hand postures (Santello and coworkers) reported that a small number of principal components account for most of the variance in grasp postures (on the order of 80 % for the first two [Inference: depends on the object set and the study]). This motivated hardware such as the Pisa/IIT SoftHand, reported to use about 19 joints and one actuator.

### Degrees of Actuation at Hand Level

| Configuration | DOF $n$ | DOA $m$ | DOU | Notes |
| --- | --- | --- | --- | --- |
| Rigid parallel-jaw gripper | 1 | 1 | 0 | Fully actuated, no adaptation |
| Two fingers, two phalanges each, one motor | 4 | 1 | 3 | Typical single-motor adaptive gripper |
| Three fingers, three phalanges, one actuator per finger | 9 | 3 | 6 | Per-finger adaptive, fingers independent |
| Three fingers, two phalanges each, plus spread joint, four motors | 8 | 4 | 4 | BarrettHand-type layout |
| Human-like hand, one actuator | about 19 | 1 | about 18 | Adaptive-synergy design |

Commercial two-finger adaptive grippers (for example the Robotiq 2F family) use one motor with linkage-coupled fingers. Confirm DOF and DOA counts against the current datasheet. The BarrettHand family is documented as having three fingers, eight joints, and four motors, with a torque-switching mechanism that lets the distal joint continue after the proximal joint is blocked. Verify against the current model documentation.

#### Grasping Versus Manipulation

Think of the hand-object system. A rigid object has 6 DOF, and fixing it needs contacts that constrain all 6 (force or form closure). Underactuated hands excel at **enclosing and holding** because the mechanics produce contact and the force distribution follows from design. **In-hand manipulation** needs controllable object motion, which requires independently controllable contact motion. This generally needs more DOA, or mechanisms that exploit gravity, palm contact, regrasping, or friction and rolling. Results differ strongly by hand design, so treat manipulation capability as something to test on the specific hand.

### Control and Sensing

- **Command space**: only the $m$ actuator coordinates are controllable. Pre-contact posture follows $q=q_0+K^{-1}R^Tu$. After contact, posture depends on object geometry.
- **Typical control strategies**: position control to a stop, force or current limit, impedance control at the actuator, and torque-limited closing (close until effort exceeds a threshold, then hold).
- **State estimation**: use actuator position, motor current, tendon tension, and embedded sensing (joint angle, tactile, pressure) to infer posture and contact. With $n>m$, actuator position alone does not identify posture after contact.
- **Self-locking**: a non-backdrivable actuator (such as a worm drive) holds the grasp without power. This trades backdrivability for holding efficiency.
- **Force limits**: an elastic element between the motor and the tendon limits peak force and gives a force estimate from deflection.
- **Open-loop closing**: because the mechanics adapt, many tasks need only a one-dimensional close command and a grasp-detection signal (current rise, spring deflection, or tactile threshold).

### Design Procedure

1. **Define the task**: object size range, mass, surface friction, uncertainty in pose, required grasp types (pinch, power, wrap).
2. **Choose DOF and DOA**: number of fingers and phalanges, which motions need independent control (finger spread, thumb opposition), and what the actuators drive.
3. **Select the transmission**: tendon-spring, linkage, differential, clutch, or flexure, based on size, force, cost, and cleanliness.
4. **Set kinematics**: link lengths, pad positions, joint limits, contact surface geometry.
5. **Tune the transmission parameters**: moment arms $r_i$, coupling ratios, spring stiffness $k_i$ and preload $\tau_{p,i}$, to set closing order and force ratios, and check the positive-force condition over the object range.
6. **Analyze statics**: solve $R^Tu-K(q-q_0)=J_c^Tf_c$ for representative contact layouts. Check unilateral and friction constraints.
7. **Check stability and ejection risk**: compute the equilibrium stability over contact positions.
8. **Simulate**: rigid-body or finite element simulation with friction and compliance to verify behavior across objects.
9. **Prototype and test**: record closing trajectories, contact forces, pull-out force, and success rate across the object set.
10. **Iterate**: adjust ratios, stiffness, and pad geometry, and re-test.

### Performance Metrics

| Metric | Definition |
| --- | --- |
| Adaptability range | Range of object sizes and shapes grasped stably |
| Force distribution | Ratio and spread of contact forces across phalanges |
| Mechanical efficiency | Ratio of fingertip or pad force to actuator effort, including friction |
| Stability margin | Distance of the equilibrium from losing positive contact forces or friction cone limits |
| Pull-out force | Maximum extraction force before the object slips |
| Closing sequence repeatability | Variation of contact order across trials |
| Ejection rate | Fraction of grasps that eject or reorient the object |
| Stroke and speed | Actuator travel and closing time |
| Backdrivability | Ability of an external load to move the actuator |
| Cycle life | Cycles before spring, tendon, or joint degradation |

### Failure Modes and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Object ejected during closing | Unstable equilibrium, contact on the wrong phalanx | Change pulley ratio, spring preload, pad geometry, or contact position |
| Distal phalanx never touches | Distal torque share too small or distal spring too stiff | Increase $r_2$ or lower $k_2$, rechecking the positive-force condition |
| Proximal phalanx pushes the object away | Proximal joint closes first with a small object | Change closing order with preload or add a rigid stop |
| Uneven finger closing in a multi-finger hand | Friction or stiffness mismatch between fingers | Differential distribution, matched stiffness, lubrication |
| Force too low at the tip | Small moment arms, tendon friction | Larger $r_i$, low-friction routing, gearing |
| Tendon slack after opening | Spring return too weak or tendon stretch | Preload return, pretension adjuster, stiffer tendon material |
| Hysteresis between closing and opening | Tendon and joint friction | Reduce friction, smaller wrap angles |
| Spring or flexure fatigue | Cyclic strain | Lower strain amplitude, fatigue-rated spring, redesigned flexure |
| Posture drifts under load | Backdriving of the actuator or creep of the elastic element | Self-locking drive, lower-creep materials |
| Inconsistent grasps across objects | Wide dependence of equilibrium on contact layout | Add compliant pad, palm contact, or restrict workspace |

### Worked Example

The script covers the mobility count, hand-level DOA bookkeeping, pre-contact posture of a tendon-spring finger, the contact-force space of a two-joint, one-tendon finger (with the pulley-ratio sweep), and whiffletree force sharing. Numbers are illustrative, and behavior varies with real friction, compliance, and geometry.

```python
import numpy as np

def mobility_planar(n_links, joint_freedoms):
    return 3 * (n_links - 1) - sum(3 - f for f in joint_freedoms)

def pre_contact_posture(u, r, k, q0=None):
    r = np.asarray(r, float); k = np.asarray(k, float)
    q0 = np.zeros_like(r) if q0 is None else np.asarray(q0, float)
    return q0 + r * u / k

def contact_jacobian(q, l1, a1, a2):
    c2 = np.cos(q[1])
    return np.array([[a1, 0.0], [l1 * c2 + a2, a2]])

def null_space(R):
    R = np.atleast_2d(R)
    _, s, Vt = np.linalg.svd(R)
    rank = int(np.sum(s > 1e-12))
    return Vt[rank:].T

def contact_force_space(R, Jc):
    N = null_space(R)
    C = N.T @ Jc.T
    _, s, Vt = np.linalg.svd(C)
    rank = int(np.sum(s > 1e-12))
    return Vt[rank:].T

def whiffletree(u, w, x):
    w = np.asarray(w, float); x = np.asarray(x, float)
    assert abs(w.sum() - 1.0) < 1e-12
    return w * u, float(w @ x)

print("Mobility (planar Grubler-Kutzbach)")
print("  3-phalanx serial finger:", mobility_planar(4, [1, 1, 1]))
print("  four-bar linkage:       ", mobility_planar(4, [1, 1, 1, 1]))
print("  2-phalanx linkage finger with crank and coupler:", mobility_planar(5, [1] * 5))

print("\nHand-level counts (DOF = joints, DOA = actuators)")
for name, n, m in [("Rigid parallel-jaw gripper", 1, 1),
                   ("2-finger x 2-phalanx, 1 motor", 4, 1),
                   ("3-finger x 3-phalanx, 1 motor per finger", 9, 3),
                   ("3-finger x 2-phalanx plus spread, 4 motors", 8, 4)]:
    print(f"  {name:45s} DOF={n} DOA={m} DOU={n - m}")

print("\nPre-contact posture, tendon-spring finger")
r = [10.0, 3.0]; k = [100.0, 40.0]
for u in [1.0, 3.0, 5.0, 8.0]:
    q = pre_contact_posture(u, r, k)
    s = r[0] * q[0] + r[1] * q[1]
    print(f"  u={u:3.1f} N: th1={np.degrees(q[0]):5.1f} deg, th2={np.degrees(q[1]):5.1f} deg, stroke={s:5.2f} mm, th2/th1={q[1]/q[0]:.3f}")

print("\nContact-force space of a 2-joint, 1-tendon finger (springs neglected)")
l1, a1, a2 = 60.0, 40.0, 30.0
q = np.array([0.6, 0.5])
for r2 in [2.0, 3.0, 3.5, 4.0, 6.0]:
    R = np.array([[10.0, r2]])
    Jc = contact_jacobian(q, l1, a1, a2)
    F = contact_force_space(R, Jc)
    f = F[:, 0]
    if f[0] < 0:
        f = -f
    ok = bool(np.all(f > 0))
    print(f"  r2={r2:3.1f} mm: f2/f1={f[1]/f[0]:7.3f} -> both contacts pressing: {ok}")

R = np.array([[10.0, 3.0]])
Jc = contact_jacobian(q, l1, a1, a2)
u = np.array([10.0])
f = np.linalg.solve(Jc.T, R.T @ u)
print(f"\nu={u[0]:.1f} N -> f1={f[0]:.2f} N, f2={f[1]:.2f} N, ratio f2/f1={f[1]/f[0]:.3f}")

print("\nWhiffletree, 3 branches")
forces, xa = whiffletree(30.0, [1/3, 1/3, 1/3], [12.0, 8.0, 4.0])
print("  branch forces [N]:", np.round(forces, 2), " actuator stroke [mm]:", round(xa, 2))
forces, xa = whiffletree(30.0, [0.5, 0.3, 0.2], [12.0, 8.0, 4.0])
print("  weighted branch forces [N]:", np.round(forces, 2), " actuator stroke [mm]:", round(xa, 2))
```

**Output**

```text
Mobility (planar Grubler-Kutzbach)
  3-phalanx serial finger: 3
  four-bar linkage:        1
  2-phalanx linkage finger with crank and coupler: 2

Hand-level counts (DOF = joints, DOA = actuators)
  Rigid parallel-jaw gripper                    DOF=1 DOA=1 DOU=0
  2-finger x 2-phalanx, 1 motor                 DOF=4 DOA=1 DOU=3
  3-finger x 3-phalanx, 1 motor per finger      DOF=9 DOA=3 DOU=6
  3-finger x 2-phalanx plus spread, 4 motors    DOF=8 DOA=4 DOU=4

Pre-contact posture, tendon-spring finger
  u=1.0 N: th1=  5.7 deg, th2=  4.3 deg, stroke= 1.23 mm, th2/th1=0.750
  u=3.0 N: th1= 17.2 deg, th2= 12.9 deg, stroke= 3.67 mm, th2/th1=0.750
  u=5.0 N: th1= 28.6 deg, th2= 21.5 deg, stroke= 6.12 mm, th2/th1=0.750
  u=8.0 N: th1= 45.8 deg, th2= 34.4 deg, stroke= 9.80 mm, th2/th1=0.750

Contact-force space of a 2-joint, 1-tendon finger (springs neglected)
  r2=2.0 mm: f2/f1=  0.594 -> both contacts pressing: True
  r2=3.0 mm: f2/f1=  2.306 -> both contacts pressing: True
  r2=3.5 mm: f2/f1= 13.075 -> both contacts pressing: True
  r2=4.0 mm: f2/f1= -5.225 -> both contacts pressing: False
  r2=6.0 mm: f2/f1= -1.225 -> both contacts pressing: False

u=10.0 N -> f1=0.43 N, f2=1.00 N, ratio f2/f1=2.306

Whiffletree, 3 branches
  branch forces [N]: [10. 10. 10.] actuator stroke [mm]: 8.0
  weighted branch forces [N]: [15.  9.  6.]  actuator stroke [mm]: 9.2
```

The pre-contact joint ratio stays constant at $\theta_2/\theta_1=(r_2/k_2)/(r_1/k_1)=0.75$, as the formula predicts. The pulley-ratio sweep matches the closed-form threshold $r_2/r_1<a_2/(l_1\cos\theta_2+a_2)\approx0.363$ for this layout (the $r_2=3.5$ mm case is feasible but very sensitive, with $f_2/f_1\approx13$). The small contact forces for a 10 N tendon pull reflect the low mechanical advantage of the small pulley radii against the larger contact lever arms. A weighted whiffletree shares force in proportion to $w_i$ and sets the actuator stroke to the weighted mean of the branch strokes.

### Concept Maps

```mermaid
flowchart TD
    A["Count joints: DOF n"] --> B["Count independent actuators: DOA m"]
    B --> C{"Compare m with n"}
    C -- "m equals n" --> D["Fully actuated: every joint independently commanded"]
    C -- "m less than n" --> E["Underactuated: DOU equals n minus m"]
    C -- "m greater than n" --> K["Redundantly actuated: internal forces and stiffness control possible"]
    E --> F{"How are the DOU motions resolved?"}
    F --> G["Elastic elements: springs, flexures"]
    F --> H["Kinematic couplings: linkages, differentials"]
    F --> I["Mechanical limits and clutches"]
    G --> J["Posture set by contacts, stiffness, and transmission"]
    H --> J
    I --> J
    J --> L["Contact forces set by design: R, K, geometry, friction"]
```

```mermaid
flowchart LR
    S1["Open: tendon relaxed, springs at rest posture"] --> S2["Free closing: posture follows q = q0 + K^-1 R^T u"]
    S2 --> S3{"Contact detected?"}
    S3 -- "No" --> S2
    S3 -- "Yes, first phalanx" --> S4["Contacted joint blocked, remaining joints keep closing"]
    S4 --> S5{"All phalanges in contact or at limit?"}
    S5 -- "No" --> S4
    S5 -- "Yes" --> S6["Force-balanced hold: contact forces fixed by mechanism"]
    S6 --> S7{"Stable and within friction cones?"}
    S7 -- "Yes" --> S8["Hold, monitor slip, release on command"]
    S7 -- "No" --> S9["Ejection or slip: adjust design or command"]
```

### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="720" height="320" role="img" aria-labelledby="ua1">
<title id="ua1">(svg_diagram) Two-phalanx tendon-spring underactuated finger</title>
<rect width="720" height="320" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">(svg_diagram) Two-phalanx tendon-spring underactuated finger</text>
<rect x="30" y="110" width="40" height="100" fill="#8c8c8c" stroke="#1a1a1a" stroke-width="2" />
<rect x="70" y="140" width="220" height="24" fill="#cfe3f5" stroke="#2b5d8a" stroke-width="2" />
<rect x="290" y="140" width="160" height="24" fill="#cfe3f5" stroke="#2b5d8a" stroke-width="2" />
<circle cx="72" cy="152" r="12" fill="#ffffff" stroke="#1a1a1a" stroke-width="2" />
<circle cx="290" cy="152" r="6" fill="#ffffff" stroke="#1a1a1a" stroke-width="2" />
<circle cx="72" cy="152" r="22" fill="none" stroke="#6a3d9a" stroke-width="2" stroke-dasharray="5,3" />
<circle cx="290" cy="152" r="16" fill="none" stroke="#6a3d9a" stroke-width="2" stroke-dasharray="5,3" />
<polyline points="55,215 55,164 290,164 290,158 450,158" fill="none" stroke="#c0392b" stroke-width="2.5" />
<rect x="30" y="215" width="50" height="30" fill="#f2f2f2" stroke="#1a1a1a" stroke-width="2" />
<text x="55" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">M</text>
<circle cx="300" cy="205" r="26" fill="#e3b27a" stroke="#9a6320" stroke-width="2" />
<text x="38" y="195" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c0392b">u</text>
<text x="48" y="128" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">r1</text>
<text x="272" y="124" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">r2</text>
<text x="98" y="112" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#6a3d9a">k1</text>
<text x="318" y="124" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#6a3d9a">k2</text>
<text x="150" y="132" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">phalanx 1</text>
<text x="350" y="132" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">phalanx 2</text>
<text x="20" y="272" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">n = 2 joints, m = 1 actuator (tendon force u), DOU = 1. Torque at joint i from the tendon is r_i u.</text>
<text x="20" y="290" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Dashed rings: joint springs k_i. Free closing ratio: theta2 / theta1 = (r2 / k2) / (r1 / k1).</text>
<text x="20" y="308" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">After contact, forces on the phalanges follow from the null-space condition on the tendon transmission.</text>
</svg>

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| More motors always means more DOA | DOA counts independent inputs. A differential can drive many joints from one motor |
| Underactuated means uncontrollable | The actuated coordinates are controlled. Only the DOU motions are passive |
| Any underactuated finger grasps any object | Force distribution and stability depend on geometry, friction, and contact layout |
| Springs are only for returning the finger | Springs program closing order, preload thresholds, and force sharing |
| Equal pulley radii give equal joint motion | Joint motion also depends on spring stiffness and preload |
| Positive contact forces imply a stable grasp | Stability also needs a positive-definite potential on the free motions |
| Underactuated hands cannot manipulate | Some manipulation is possible with mechanics, gravity, or regrasping, but it is design specific |

**Conclusion**

Underactuation replaces actuators and sensing with mechanics. The designer counts DOF and DOA, derives the transmission matrix $R$ and the stiffness $K$, and uses them to program free-motion posture ($q=q_0+K^{-1}R^Tu$), closing order, and contact-force distribution. With the actuators locked, the DOU passive motions (the null space of $R$) must be held by contacts, springs, or limits. This gives the rule that nonzero contact force needs more contacts than the DOU in the spring-free case. It also gives design conditions such as the pulley-ratio bound for a two-phalanx finger. Reliable designs verify positive contact forces, friction cones, and stability over the expected object and contact range. They also account for tendon friction, elastic-element fatigue, and hysteresis, and validate the result with grasp tests on the real hardware.

**Related Topics**

- Tendon-driven finger design: moment arms, pulleys, and tendon routing
- Linkage-based adaptive finger synthesis (four-bar and multi-bar fingers)
- Differential mechanisms: whiffletree, movable pulleys, and lever differentials
- Kinetostatic and stability analysis of underactuated fingers
- Torque-switching clutches and variable-transmission fingers
- Postural synergies and adaptive synergies for hand design
- Flexure joints and monolithic compliant fingers
- Fin-ray effect and compliant adaptive fingers
- Grasp analysis: force closure, form closure, and contact models with friction
- Spring, preload, and variable-stiffness joint design for closing-sequence programming
- Embedded sensing and state estimation for underactuated grippers
- In-hand manipulation with underactuated hands