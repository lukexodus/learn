## Legged and Floating Base Kinematics


### Overview and Motivation

A **legged robot** is a mobile system whose body (the **base**) is not attached to the world. The base can translate and rotate freely, and the robot moves by making and breaking **intermittent contacts** between its feet and the environment. The mathematical model of such a robot is a **floating-base kinematic tree**: a branching chain of rigid bodies whose root has six unactuated degrees of freedom (DoF).

This changes several things compared with a fixed-base arm:

- **The root pose is a state variable.** Forward kinematics (FK) of a foot depends on the base pose as well as on the joint angles.
- **Contacts act as constraints.** A foot that is planted on the ground imposes a kinematic constraint that couples joint motion to base motion. The set of active constraints changes with every touchdown and liftoff.
- **The base cannot be commanded directly.** Only joints are actuated, so base motion is produced through contact. Kinematics gives the *geometric* relationship, and dynamics decides what forces make it happen.
- **State estimation and kinematics are linked.** Stance-leg kinematics can be inverted to estimate base velocity (**leg odometry**).
- **Gait is a kinematic design choice.** Timing, duty factor, and foot trajectories determine which feet are in contact and how far each foot travels relative to the body.

**Key Points**

- Configuration space is $SE(3)\times\mathbb{R}^n$ (the base pose plus $n$ joint angles), and it needs a non-minimal rotation representation (quaternion or rotation matrix) to avoid singularities.
- The foot velocity map is $\dot p_F = J_F(q)\,v$ with $v=[v_B;\omega_B;\dot q_j]$, and its base block is $[I,\ -[R\,p_{BF}]_\times]$.
- A stance foot fixes its contact point in the world, so $J_c v = 0$. This yields leg odometry, null-space whole-body motion, and the constraints used by whole-body controllers.
- Per-leg IK is closed form for common 3-DoF and 6-DoF leg architectures, and it supports pose-based body posing and gait generation.
- Gait parameters (phase offsets, duty factor, stride) plus foot-trajectory shapes define the leg motion that IK converts into joint trajectories.

---

### Floating-Base Representation

#### Generalized Coordinates

Let $n$ be the number of actuated joints. The configuration is

$$q = \begin{bmatrix} p_B \\ \mathbf{q}_B \\ q_j \end{bmatrix}, \qquad p_B\in\mathbb{R}^3,\ \ \mathbf{q}_B\in S^3\ (\text{unit quaternion}),\ \ q_j\in\mathbb{R}^n$$

and the generalized velocity is

$$v = \begin{bmatrix} v_B \\ \omega_B \\ \dot q_j \end{bmatrix}\in\mathbb{R}^{n+6}$$

The configuration has $n+7$ numbers (with a quaternion) but the velocity has only $n+6$, because the rotation manifold $SO(3)$ is three-dimensional. Configuration and velocity are therefore **not** related by a simple derivative, and integration must happen on the manifold.

| Quantity | Quadruped, 3 joints per leg | Biped, 6 joints per leg |
| --- | --- | --- |
| Actuated joints $n$ | 12 | 12 |
| Velocity dimension $n+6$ | 18 | 18 |
| Configuration dimension (quaternion) | 19 | 19 |
| Degree of underactuation | 6 | 6 |

#### Rotation Kinematics

With $R=R_{WB}\in SO(3)$ mapping base-frame vectors into the world frame:

$$\dot R = [\omega_W]_\times R = R\,[\omega_B]_\times, \qquad \omega_W = R\,\omega_B$$

where $[a]_\times$ is the skew-symmetric matrix with $[a]_\times b = a\times b$. For a unit quaternion (Hamilton convention, scalar first):

$$\dot{\mathbf q}_B = \tfrac12\,\mathbf q_B\otimes(0,\omega_B) = \tfrac12\,(0,\omega_W)\otimes\mathbf q_B$$

A discrete update that stays on the manifold uses the exponential map, here for a world-frame angular velocity:

$$\mathbf q_B^{+} = \exp\!\left(\tfrac12\,\omega_W\,\Delta t\right)\otimes\mathbf q_B, \qquad p_B^{+}=p_B+v_B\,\Delta t$$

followed by re-normalization to guard against rounding drift.

#### Velocity Frame Conventions

The base twist can be expressed in the world frame or in the base frame, and the Jacobian changes accordingly:

| Convention | $\dot p_B$ | $\omega$ used | Base block of foot Jacobian |
| --- | --- | --- | --- |
| World-frame twist | $v_B$ | $\omega_W$ | $[\,I,\ -[R\,p_{BF}]_\times\,]$ |
| Body-frame twist | $R\,v_b$ | $\omega_B$ | $[\,R,\ -R\,[p_{BF}]_\times\,]$ |

Libraries differ in the convention for the root joint (for example, one widely used simulator's free joint pairs a global-frame linear velocity with a local-frame angular velocity, while many rigid-body libraries use a body-frame spatial velocity). Behavior may vary between libraries and versions, so check the documentation before mixing quantities from different sources.

#### Virtual-Joint Alternative

The floating base can also be modeled as a chain of six virtual joints (three prismatic for position, three revolute for orientation) between the world and the base. This gives a minimal coordinate vector of size $n+6$ and lets fixed-base algorithms apply unchanged. The cost is that Euler-angle virtual joints have representation singularities (gimbal lock), so quaternion-based free-flyer joints are preferred in software.

---

### Frames and Notation

| Symbol | Meaning |
| --- | --- |
| $\{W\}$ | World (inertial or odometry) frame, $z$ up |
| $\{B\}$ | Base frame fixed to the trunk, $x$ forward, $y$ left, $z$ up |
| $p_B,\ R=R_{WB}$ | Base position and orientation in $\{W\}$ |
| $h_i$ | Hip attachment point of leg $i$, expressed in $\{B\}$ |
| $p_{BF}^{(i)}$ | Foot position of leg $i$ in $\{B\}$ |
| $p_F^{(i)}$ | Foot position in $\{W\}$ |
| $J_{leg}^{(i)}(q_i)$ | Leg Jacobian, mapping $\dot q_i$ to foot velocity in $\{B\}$ |
| $J_c$ | Stacked contact Jacobian of all stance feet |
| $\beta$ | Duty factor (fraction of the cycle spent in stance) |
| $\phi_i$ | Phase offset of leg $i$ |

---

### Legged Kinematic Structures

| Leg model | DoF per leg | Foot motion controlled | Typical use |
| --- | --- | --- | --- |
| Planar 2-link (hip pitch, knee) | 2 | Foot position in the sagittal plane | Hopping robots, planar models, 2D analysis |
| 3-DoF (hip abduction, hip pitch, knee) | 3 | Full 3D foot position | Quadrupeds |
| 3-DoF with coxa yaw (coxa, femur, tibia) | 3 | Full 3D foot position | Hexapods, insect-like robots |
| 4-5 DoF (adds ankle pitch/roll) | 4-5 | Position plus partial foot orientation | Humanoids with reduced ankle |
| 6-DoF with spherical hip and two-axis ankle | 6 | Full foot pose | Bipeds and humanoids |

**Design rules of thumb**

- A leg needs at least three DoF to place a point foot anywhere in a 3D volume.
- A foot with surface contact (flat sole) needs six DoF per leg if the foot orientation must also be controlled.
- A leg architecture whose three hip axes intersect at a point (spherical hip) and whose ankle axes intersect at a point yields closed-form IK (a special case of three consecutive intersecting axes).
- Leg configurations are described as **knee-forward** or **knee-backward** postures. Both reach the same foot position, which is the two-branch IK ambiguity.

---

### Forward Kinematics of a Floating-Base Robot

The pose of a foot frame in the world is a composition of the base pose and the leg chain:

$$T_{WF}^{(i)} = T_{WB}\ T_{BH}^{(i)}\ T_{HF}^{(i)}(q_i), \qquad T_{WB}=\begin{bmatrix}R & p_B\\ 0&1\end{bmatrix}$$

where $T_{BH}^{(i)}$ is the fixed transform from the base to the hip, and $T_{HF}^{(i)}(q_i)$ is the leg chain. For position only:

$$p_F^{(i)} = p_B + R\left(h_i + p_{HF}^{(i)}(q_i)\right)$$

#### 3-DoF Leg (Abduction, Hip Pitch, Knee)

Axes: hip abduction about $+x$ ($q_1$), hip pitch about $+y$ ($q_2$), and knee pitch about $+y$ ($q_3$). The pitch axis is offset laterally by $d$ (positive for a left leg, negative for a right leg). Thigh and shank lengths are $l_1$ and $l_2$. With right-handed rotations, a positive pitch swings a downward-pointing link backward. The foot position in the hip frame is:

$$p = R_x(q_1)\begin{bmatrix} -\left(l_1\sin q_2 + l_2\sin(q_2+q_3)\right)\\ d\\ -\left(l_1\cos q_2 + l_2\cos(q_2+q_3)\right)\end{bmatrix} = R_x(q_1)\,p_0$$

A positive knee angle $q_3$ rotates the shank backward relative to the thigh, which places the knee in front of the hip-to-foot line (knee-forward). A negative $q_3$ gives knee-backward. Hardware sign conventions vary, so verify them against the physical robot.

---

### Leg Inverse Kinematics

#### Planar Two-Link Leg

For a foot at horizontal offset $u$ (forward) and depth $w$ (downward) from the hip pitch axis, with thigh angle $q_2$ measured from the downward vertical and relative knee angle $q_3$:

$$u = l_1\sin q_2 + l_2\sin(q_2+q_3), \qquad w = l_1\cos q_2 + l_2\cos(q_2+q_3)$$



$$\cos q_3 = \frac{u^2+w^2-l_1^2-l_2^2}{2\,l_1l_2}, \qquad q_3=\pm\arccos(\cdot), \qquad q_2=\operatorname{atan2}(u,w)-\operatorname{atan2}\!\left(l_2\sin q_3,\ l_1+l_2\cos q_3\right)$$

The target is reachable if $|l_1-l_2|\le\sqrt{u^2+w^2}\le l_1+l_2$. The knee is singular when $\sin q_3=0$ (leg fully stretched or folded).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 370" width="520" height="370" role="img">
<title>Leg in Stance on a Floating Base (svg_diagram)</title>
<text x="260" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Leg in Stance on a Floating Base (svg_diagram)</text>
<line x1="40" y1="290" x2="490" y2="290" stroke="currentColor" stroke-width="2" />
<g stroke="currentColor" stroke-opacity="0.4" stroke-width="1">
<line x1="150" y1="290" x2="140" y2="300" />
<line x1="190" y1="290" x2="180" y2="300" />
<line x1="230" y1="290" x2="220" y2="300" />
<line x1="270" y1="290" x2="260" y2="300" />
<line x1="310" y1="290" x2="300" y2="300" />
<line x1="350" y1="290" x2="340" y2="300" />
<line x1="390" y1="290" x2="380" y2="300" />
<line x1="430" y1="290" x2="420" y2="300" />
</g>
<rect x="160" y="50" width="160" height="40" rx="6" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="2" />
<text x="240" y="44" text-anchor="middle" font-size="12" fill="currentColor">floating base B (6 DoF)</text>
<line x1="240" y1="90" x2="240" y2="290" stroke="currentColor" stroke-opacity="0.5" stroke-width="1.5" stroke-dasharray="6 4" />
<line x1="240" y1="90" x2="351.8" y2="190" stroke="#e8590c" stroke-width="6" stroke-linecap="round" />
<line x1="351.8" y1="190" x2="240" y2="290" stroke="#2f9e44" stroke-width="6" stroke-linecap="round" />
<circle cx="240" cy="90" r="7" fill="currentColor" />
<circle cx="351.8" cy="190" r="6" fill="#4c8bf5" />
<circle cx="240" cy="290" r="7" fill="#c92a2a" />
<text x="226" y="112" text-anchor="end" font-size="12" fill="currentColor">hip (q2)</text>
<text x="364" y="186" font-size="12" fill="currentColor">knee (q3)</text>
<text x="256" y="312" font-size="12" fill="currentColor">foot: contact point, zero world velocity in stance</text>
<text x="312" y="124" font-size="12" fill="currentColor">l1 = 0.3</text>
<text x="312" y="250" font-size="12" fill="currentColor">l2 = 0.3</text>
<text x="230" y="195" text-anchor="end" font-size="12" fill="currentColor">w = 0.4</text>
<line x1="60" y1="290" x2="60" y2="240" stroke="currentColor" stroke-width="2" />
<polygon points="60,234 55,246 65,246" fill="currentColor" />
<line x1="60" y1="290" x2="110" y2="290" stroke="currentColor" stroke-width="2" />
<polygon points="116,290 104,285 104,295" fill="currentColor" />
<text x="68" y="246" font-size="12" fill="currentColor">z</text>
<text x="118" y="282" font-size="12" fill="currentColor">x (forward)</text>
<text x="60" y="330" font-size="12" fill="currentColor">Knee-forward solution: q2 = -48.19 deg, q3 = +96.38 deg (l1 = l2 = 0.3, foot 0.4 below hip)</text>
<text x="60" y="350" font-size="12" fill="currentColor">Knee-backward mirror: q2 = +48.19 deg, q3 = -96.38 deg (same foot position)</text>
</svg>

**Example**

For $l_1=l_2=0.3$ and a foot directly below the hip at depth $w=0.4$ (so $u=0$):

- $\cos q_3=(0.16-0.18)/0.18\approx-0.1111$, so $q_3=\pm 96.38^\circ$.
- For $q_3=+96.38^\circ$: $q_2=0-\operatorname{atan2}(0.2981,\ 0.2667)\approx-48.19^\circ$.
- For $q_3=-96.38^\circ$: $q_2\approx+48.19^\circ$.

**Output**

Substituting either pair back into the FK equations gives $u=0$ and $w=0.4$ to rounding error, with the knee at $0.2$ below the hip and $\pm 0.2236$ horizontally.

#### Spatial 3-DoF Leg (Abduction, Pitch, Knee)

Given the foot position $p=(p_x,p_y,p_z)$ in the hip frame, the abduction rotates the $(y,z)$ components of a planar leg-plane vector:

$$\begin{bmatrix}p_y\\p_z\end{bmatrix}=\begin{bmatrix}\cos q_1&-\sin q_1\\ \sin q_1&\cos q_1\end{bmatrix}\begin{bmatrix}d\\ z_\ell\end{bmatrix}, \qquad z_\ell=-\sqrt{p_y^2+p_z^2-d^2}$$



$$q_1=\operatorname{atan2}(p_z,p_y)-\operatorname{atan2}(z_\ell,d)$$

The leg-plane depth $z_\ell$ and the forward coordinate $-p_x$ then feed the planar two-link solution with $u=-p_x$ and $w=-z_\ell$.

- The condition $p_y^2+p_z^2\ge d^2$ must hold, otherwise the foot is too close to the abduction axis line.
- The root $z_\ell>0$ (foot above the hip pitch axis) is a mathematical branch that is normally discarded.
- The two knee branches give the knee-forward and knee-backward solutions.

#### Hexapod Leg (Coxa, Femur, Tibia)

For a leg with vertical coxa axis (yaw $q_1$), coxa length $c$, and a planar femur-tibia pair, a foot target $(x,y,z)$ in the coxa frame gives:

$$q_1=\operatorname{atan2}(y,x), \qquad \rho=\sqrt{x^2+y^2}-c$$

and then the planar two-link solution is solved for the radial distance $\rho$ and the height $z$. Sign conventions of each joint depend on the hardware.

#### 6-DoF Biped Leg (Spherical Hip, Two-Axis Ankle)

Joint axes, from pelvis to foot: hip yaw ($z$, $q_0$), hip roll ($x$, $q_1$), hip pitch ($y$, $q_2$), knee pitch ($y$, $q_3$), ankle pitch ($y$, $q_4$), ankle roll ($x$, $q_5$). Thigh length $A$, shank length $B$, and ankle height above the sole $h$. The chain is:

$$R_{foot}=R_p\,R_z(q_0)\,R_x(q_1)\,R_y(q_2+q_3+q_4)\,R_x(q_5)$$



$$p_{ankle}=p_{hip}+R_p R_z(q_0)R_x(q_1)\Big[R_y(q_2)\,(0,0,-A)^T + R_y(q_2+q_3)\,(0,0,-B)^T\Big]$$

Closed-form solution given the pelvis pose $(p_p,R_p)$ and the desired foot pose $(p_f,R_f)$:

1. Hip joint center: $p_{hip}=p_p+R_p\,h_{leg}$, where $h_{leg}$ is the hip offset in the pelvis frame. Ankle joint: $p_a=p_f+R_f\,(0,0,h)^T$.
2. Ankle-to-hip vector in the foot frame: $v_3=R_f^{T}(p_{hip}-p_a)$. Since the leg lies in a plane that the ankle roll tilts, $q_5=\operatorname{atan2}(v_{3,y},\,v_{3,z})$, assuming the hip is above the ankle in the foot frame ($v_{3,z}>0$).
3. Remove the ankle roll: $R_a=R_p^{T}R_f\,R_x(-q_5)=R_z(q_0)R_x(q_1)R_y(q_{234})$, where $q_{234}=q_2+q_3+q_4$. Extract the ZXY Euler angles:

$$q_0=\operatorname{atan2}(-R_{a,01},\,R_{a,11}),\quad q_1=\operatorname{atan2}\!\left(R_{a,21},\,\sqrt{R_{a,01}^2+R_{a,11}^2}\right),\quad q_{234}=\operatorname{atan2}(-R_{a,20},\,R_{a,22})$$

4. Hip-to-ankle vector in the leg-plane frame: $r_1=\left(R_z(q_0)R_x(q_1)\right)^{T}R_p^{T}(p_a-p_{hip})$. Its $y$-component is zero by construction.
5. Knee: $\cos q_3=\dfrac{\|r_1\|^2-A^2-B^2}{2AB}$, $\ q_3=\pm\arccos(\cdot)$ (positive for knee-forward).
6. Hip pitch and ankle pitch: $q_2=\operatorname{atan2}(-r_{1,x},\,-r_{1,z})-\operatorname{atan2}(B\sin q_3,\ A+B\cos q_3)$ and $q_4=q_{234}-q_2-q_3$.

The solution is unique per knee branch, ignoring the hip-roll singularity ($\cos q_1=0$) and the branch where the hip is below the ankle. A pose is reachable when $\|r_1\|\le A+B$, and nearly stretched legs ($\|r_1\|\to A+B$) are close to the knee singularity.

#### Pose-Based IK for Body Posing

When the desired base pose $(p_B,R)$ and world foot positions $p_F^{(i)}$ are given (for example, standing with the body tilted while the feet stay fixed), the leg IK targets are

$$p_{BF}^{(i)}=R^{T}\left(p_F^{(i)}-p_B\right), \qquad p_{HF}^{(i)}=p_{BF}^{(i)}-h_i$$

Each leg is then solved independently with the leg IK above. Reachability of each leg is the reachability test of the whole pose, so the base cannot move farther than the shortest leg allows.

---

### Differential Kinematics

#### Foot Jacobian with a Floating Base

Differentiating $p_F = p_B + R\,p_{BF}(q_i)$ with a world-frame angular velocity:

$$\dot p_F = v_B + \omega_W\times\left(R\,p_{BF}\right) + R\,J_{leg}(q_i)\,\dot q_i$$



$$\dot p_F = J_F\,v, \qquad J_F=\begin{bmatrix} I_3 & -[R\,p_{BF}]_\times & 0\cdots\ R\,J_{leg}^{(i)}\ \cdots0\end{bmatrix}\in\mathbb{R}^{3\times(n+6)}$$

The column blocks are ordered as base linear velocity, base angular velocity, then the joints. Only the columns of the leg that carries the foot are nonzero in the joint block.

#### Leg Singularities

For the 3-DoF leg above, the Jacobian determinant is

$$\left|\det J_{leg}\right| = |z_\ell|\ l_1 l_2\ |\sin q_3|$$

The leg is singular when the knee is fully stretched or folded ($\sin q_3=0$), or when the foot passes through the height of the hip pitch axis in the leg plane ($z_\ell=0$). Near a singularity, the foot cannot move in one direction without very large joint velocities. Gait generators therefore keep the knee away from full extension and limit leg compression.

---

### Contact Kinematics

#### Contact Types

| Contact | Active constraints (rigid, no slip) | Example |
| --- | --- | --- |
| Point contact | 3 (contact point velocity zero) | Ball foot, hexapod tip |
| Line (edge) contact | 5 | Foot edge on a step |
| Surface (flat foot) contact | 6 (full foot twist zero) | Humanoid sole on flat ground |
| Frictionless point | 1 (normal velocity only) | Idealized sliding contact |

For a spherical foot of radius $\rho$ and ground normal $n$, the zero-velocity condition applies at the contact point, not at the foot center. The foot center then moves with velocity $v_{center}=\rho\ \omega_{foot}\times n$ during rolling, which is small but not zero.

#### Stance Constraint and Its Consequences

For $k$ stance point-feet:

$$J_c\,v = 0, \qquad J_c=\begin{bmatrix}J_F^{(1)}\\ \vdots\\ J_F^{(k)}\end{bmatrix}\in\mathbb{R}^{3k\times(n+6)}$$

and at the acceleration level

$$J_c\,\dot v + \dot J_c\,v = 0$$

Split the columns as $J_c=[J_b\ \ J_j]$ with $J_b\in\mathbb{R}^{3k\times 6}$ (base) and $J_j$ (joints):

$$J_b\begin{bmatrix}v_B\\ \omega_B\end{bmatrix} = -J_j\,\dot q_j$$

- If $J_b$ has rank 6, the base twist is fully determined by joint motion: $\begin{bmatrix}v_B\\ \omega_B\end{bmatrix}=-J_b^{+}J_j\dot q_j$, where $A^{+}$ denotes the Moore-Penrose pseudoinverse (the minimum-norm least-squares inverse).
- Three or more **non-collinear** point contacts give rank 6. A single point contact gives rank 3, so only translation is constrained and rotation must come from another source (an IMU).
- Two point contacts leave rotation about the line joining them unconstrained (rank 5).
- A flat foot on level ground gives rank 6 from one contact.
- The null space of $J_c$ is the set of **feasible whole-body motions** that keep all stance feet fixed. Its dimension is $(n+6)-\operatorname{rank}(J_c)$.

#### Leg Odometry

With a stance foot fixed in the world ($\dot p_F=0$) and $\omega_W$ from an inertial sensor:

$$v_B = -\,\omega_W\times\left(R\,p_{BF}\right) - R\,J_{leg}\,\dot q_i$$

With several stance feet the equation is stacked and solved in the least-squares sense, which also averages noise. Absolute position and heading are unobservable from leg odometry alone, so the estimate drifts and is usually fused with inertial and exteroceptive sensing in a probabilistic estimator. Slip and unmodeled compliance violate the assumption and bias the estimate, so contact detection is part of the estimation pipeline.

```mermaid
flowchart TD
    A["Contact detection: number k of stance feet"] --> B{"k = 0?"}
    B -->|"yes: flight"| C["Base twist from IMU integration only, kinematics gives no information"]
    B -->|"no"| D{"Contact type"}
    D -->|"surface contact"| E["Rank 6 from one foot: full twist from legs"]
    D -->|"point contacts"| F{"k point contacts"}
    F -->|"k = 1"| G["Rank 3: translation from legs, rotation from IMU"]
    F -->|"k = 2 or collinear"| H["Rank 5: rotation about the line through feet needs IMU"]
    F -->|"k >= 3 non-collinear"| I["Rank 6: full twist from stance kinematics"]
    E --> J["Stack constraints, solve least squares, weight by contact confidence"]
    G --> J
    H --> J
    I --> J
```

---

### Center of Mass, Support Polygon, and Centroidal Quantities

#### Center of Mass Kinematics

For links with masses $m_j$, local center-of-mass positions $c_j(q_j)$ in the base frame (including the trunk), and total mass $M$:

$$p_{com}=p_B+R\ \frac{1}{M}\sum_j m_j\,c_j(q_j), \qquad \dot p_{com}=J_{com}(q)\,v, \qquad J_{com}=\frac1M\sum_j m_j\,J_{c_j}$$

where $J_{c_j}$ is the point Jacobian of link $j$'s center of mass in generalized coordinates.

#### Centroidal Momentum (Kinematic Part)

The momentum about the center of mass is a linear function of the generalized velocity:

$$h_G=\begin{bmatrix}l_G\\ k_G\end{bmatrix}=A_G(q)\,v$$

where $A_G$ is the centroidal momentum matrix. Its linear block equals $M\,J_{com}$. Dynamics then relates the rate of change of $h_G$ to the contact wrenches and gravity, which is beyond kinematics but uses these same Jacobians.

#### Support Polygon and Static Stability Margin

The **support polygon** is the convex hull of the stance contact points projected along gravity onto the ground plane. For a polygon with counter-clockwise vertices $a_i$ and inward unit edge normals $n_i$, and a projected center of mass $c$, the static stability margin is

$$S=\min_i\ n_i^{T}(c-a_i)$$

A positive margin means the center of mass projection lies inside the polygon. This criterion is purely geometric. It applies to slow gaits, while fast gaits rely on dynamic stability criteria.

---

### Whole-Body Differential IK with Contact Constraints

A task $\dot x_t = J_t\,v$ (for example, a desired base twist or center-of-mass velocity) must be achieved while all stance feet stay fixed. Treating the contact constraint as top priority, the minimum-norm solution is

$$N_c=I-J_c^{+}J_c, \qquad v=N_c\,\left(J_t N_c\right)^{+}\,\dot x_t$$

which gives $J_c v=0$ exactly (the feet do not move) and achieves $J_t v=\dot x_t$ whenever $J_tN_c$ has full row rank. Lower-priority tasks (posture, joint-limit centering) can be added by projecting them into the null space of the higher-priority ones. Near singular configurations, damped pseudoinverses keep the joint velocities bounded at the price of small task errors. Inequality constraints (joint limits, friction cones, collision avoidance) are normally handled by a quadratic-programming formulation.

---

### Gait Kinematics

#### Definitions

| Term | Definition |
| --- | --- |
| Gait period $T$ | Duration of one complete stance-swing cycle |
| Duty factor $\beta$ | $T_{st}/T$, the fraction of the cycle a foot is in stance |
| Phase offset $\phi_i$ | Start time of leg $i$'s stance as a fraction of $T$ |
| Stride length $\lambda$ | Distance the body travels per cycle, $\lambda=vT$ |
| Stance travel (step) | Distance a stance foot moves backward relative to the body, $v\,T_{st}=\beta\lambda$ |
| Leg phase | $s_i=\left(t/T-\phi_i\right)\bmod 1$; the leg is in stance when $s_i<\beta$ |
| Number of stance feet | $n(t)=\sum_i \mathbb{1}\left[s_i(t)<\beta\right]$ |
| Aerial (flight) phase | Interval with $n(t)=0$, only possible when the duty factor is below 0.5 for symmetric gaits |

#### Common Quadruped Gaits

Order of legs: left front (LF), right front (RF), left hind (LH), right hind (RH).

| Gait | Offsets $(\phi_{LF},\phi_{RF},\phi_{LH},\phi_{RH})$ | Duty factor $\beta$ | Notes |
| --- | --- | --- | --- |
| Walk (lateral sequence) | $(0,\ 0.5,\ 0.75,\ 0.25)$ | $\ge 0.75$ | Statically stable, three feet always down |
| Trot | $(0,\ 0.5,\ 0.5,\ 0)$ | about 0.5 or lower | Diagonal pairs move together, flight phase if below 0.5 |
| Pace | $(0,\ 0.5,\ 0,\ 0.5)$ | about 0.5 or lower | Same-side pairs move together |
| Bound | $(0,\ 0,\ 0.5,\ 0.5)$ | typically below 0.5 | Front pair then hind pair |

A regular quadruped walk needs $\beta\ge 0.75$ to keep at least three feet on the ground at all times.

#### Common Hexapod Gaits

| Gait | Description | Duty factor |
| --- | --- | --- |
| Tripod | Two alternating groups of three legs (offsets 0 and 0.5) | about 0.5, slightly above for overlap |
| Ripple | Phase offsets spread evenly along each side | between wave and tripod |
| Wave | One leg swings at a time, from rear to front | $5/6$ |

#### Foot Trajectory Design

For a body moving at velocity $v$ with no yaw rate on flat ground, in the hip frame:

- **Stance:** the foot moves linearly backward at rate $-v$ from $+\tfrac{\text{step}}{2}$ to $-\tfrac{\text{step}}{2}$.
- **Swing:** the foot moves from $-\tfrac{\text{step}}{2}$ to $+\tfrac{\text{step}}{2}$ with a smooth profile and a ground clearance bump. A minimum-jerk blend $\sigma(s)=10s^3-15s^4+6s^5$ gives zero velocity and acceleration at both ends, and a height profile $h\sin^2(\pi s)$ lifts the foot with zero vertical velocity at liftoff and touchdown. Bezier curves with several control points are a common alternative.

#### Foot Placement (Raibert Heuristic)

For a desired planar velocity $v^{d}$, a neutral touchdown position relative to the hip is

$$p_{foot}^{*}=p_{hip}+\frac{T_{st}}{2}\,v+k_v\left(v-v^{d}\right)$$

where $v$ is the measured velocity and $k_v>0$ is a gain. The first term centers the stance interval below the hip, and the feedback term shifts the foothold to accelerate or decelerate the body. Terrain adaptation adjusts the vertical component and checks reachability of the chosen foothold.

#### Foothold Feasibility

A foothold is feasible when it lies inside the leg workspace (the reachable shell between $|l_1-l_2|$ and $l_1+l_2$ around the hip, cut by joint limits) at touchdown and through the whole stance interval, which moves relative to the hip as the body advances. Margins to the knee singularity, joint limits, and leg-body collision are normally enforced as extra feasibility constraints.

---

### Closed-Chain Legs and Actuator Mapping

Many legged robots drive the knee or ankle through a linkage (four-bar or parallelogram, leaf springs, or remote linear actuators) rather than a motor directly on the joint. Their kinematics has two layers:

- **Joint-to-foot kinematics:** the open-chain model above, using the *joint* angles.
- **Actuator-to-joint mapping:** a closed-form or numerically solved map $q_j=\psi(q_{act})$ with its own Jacobian $\dot q_j=J_\psi\,\dot q_{act}$.

The combined Jacobian is $J_{leg}\,J_\psi$, and the mapping can introduce additional singularities (such as a four-bar at its dead-center position). The mapping should live in a separate module so that planning and whole-body code can work in joint space.

---

### System Architecture: Kinematics in a Legged Robot Stack

```mermaid
flowchart LR
    P["Planner: body velocity command, terrain, gait selection"] --> G["Gait generator: phases, stance and swing schedule"]
    G --> F["Foot trajectory and foothold planning"]
    F --> K["Kinematics layer: leg IK or whole-body differential IK with contact constraints"]
    K --> L["Limits: joint range, velocity, singularity margin"]
    L --> C["Joint controllers: position, velocity, torque"]
    C --> R["Robot: legs, trunk, ground contact"]
    R --> S["Sensors: joint encoders, IMU, contact sensing"]
    S --> E["State estimator: leg odometry plus IMU fusion"]
    E --> P
    E --> G
    E --> K
    S --> D["Contact detection"]
    D --> G
    D --> E
```

**Design guidance:**

- Keep a single, documented convention for the base twist (world or body frame), quaternion ordering, and joint sign directions. Convert at the boundaries.
- Separate the **geometric model** (FK, Jacobians, IK per leg) from the **gait generator** and from the **estimator**, so each can be tested alone.
- Run IK per leg as a closed-form call inside the control loop, and use whole-body differential IK or quadratic programming only when contact constraints and priorities matter.
- Feed contact state (planned and detected) to both the gait generator and the estimator. Estimation errors grow when the stance set is wrong.
- Enforce a minimum knee bend and a clearance from joint limits in foothold selection, and handle IK failure with a defined fallback (clamp to the workspace boundary and log it, or abort the step).
- Keep IK branch continuity by choosing the solution closest to the previous one, so the knee never flips direction mid-gait.
- Log contact residuals, rank of the stacked contact Jacobian, and minimum singular value of each leg Jacobian for diagnosis.
- Behavior of these components depends on the platform, controller rates, and sensing quality, so tune and validate on the physical robot.

---

### Implementation Examples

All examples use NumPy. Behavior may vary with library versions, and parameters should be tuned for the specific robot.

#### Example 1: 3-DoF Leg FK, Jacobian, and Closed-Form IK

```python
import numpy as np

def wrap(a):
    """Wrap angle(s) into [-pi, pi)."""
    return (a + np.pi) % (2 * np.pi) - np.pi

def Rx(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[1, 0, 0], [0, c, -s], [0, s, c]])

def Ry(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[c, 0, s], [0, 1, 0], [-s, 0, c]])

def Rz(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])

def skew(v):
    return np.array([[0, -v[2], v[1]], [v[2], 0, -v[0]], [-v[1], v[0], 0]])

class Leg3DoF:
    """Abduction (x), hip pitch (y), knee pitch (y). Positive q3 = knee-forward."""
    def __init__(self, l1=0.3, l2=0.3, d=0.08):
        self.l1, self.l2, self.d = l1, l2, d     # d > 0 for a left leg, d < 0 for a right leg

    def _p0(self, q):
        _, q2, q3 = q
        x = -(self.l1 * np.sin(q2) + self.l2 * np.sin(q2 + q3))
        z = -(self.l1 * np.cos(q2) + self.l2 * np.cos(q2 + q3))
        return np.array([x, self.d, z])

    def fk(self, q):
        return Rx(q[0]) @ self._p0(q)

    def jacobian(self, q):
        q1, q2, q3 = q
        l1, l2 = self.l1, self.l2
        s2, c2 = np.sin(q2), np.cos(q2)
        s23, c23 = np.sin(q2 + q3), np.cos(q2 + q3)
        p0 = self._p0(q)
        dq2 = np.array([-(l1 * c2 + l2 * c23), 0.0, l1 * s2 + l2 * s23])
        dq3 = np.array([-(l2 * c23), 0.0, l2 * s23])
        dq1 = np.cross([1.0, 0.0, 0.0], p0)
        return Rx(q1) @ np.column_stack([dq1, dq2, dq3])

    def ik(self, p, knee_forward=True):
        """Return [q1, q2, q3] or None if unreachable."""
        px, py, pz = p
        h2 = py * py + pz * pz - self.d ** 2
        if h2 < 0:
            return None
        zl = -np.sqrt(h2)                         # foot below the hip pitch axis
        q1 = np.arctan2(pz, py) - np.arctan2(zl, self.d)
        u, w = -px, -zl
        c3 = (u * u + w * w - self.l1 ** 2 - self.l2 ** 2) / (2 * self.l1 * self.l2)
        if abs(c3) > 1 + 1e-12:
            return None
        c3 = np.clip(c3, -1.0, 1.0)
        s3 = np.sqrt(1.0 - c3 * c3) * (1.0 if knee_forward else -1.0)
        q3 = np.arctan2(s3, c3)
        q2 = np.arctan2(u, w) - np.arctan2(self.l2 * s3, self.l1 + self.l2 * c3)
        return np.array([wrap(q1), wrap(q2), wrap(q3)])

leg = Leg3DoF()
q_true = np.array([0.15, -0.5, 1.2])
p = leg.fk(q_true)
q_rec = leg.ik(p, knee_forward=True)
print("recovered q:", q_rec.round(6))
print("FK error:", np.linalg.norm(leg.fk(q_rec) - p))

# Central finite-difference check of the Jacobian
eps, J_num = 1e-6, np.zeros((3, 3))
for i in range(3):
    dq = np.zeros(3); dq[i] = eps
    J_num[:, i] = (leg.fk(q_true + dq) - leg.fk(q_true - dq)) / (2 * eps)
print("Jacobian error:", np.abs(J_num - leg.jacobian(q_true)).max())
print("det check:", np.linalg.det(leg.jacobian(q_true)),
      -leg._p0(q_true)[2] * leg.l1 * leg.l2 * np.sin(q_true[2]))
```

**Output**

The recovered joint vector equals `[ 0.15 -0.5 1.2 ]`, the FK error is at rounding level (around $10^{-16}$), the Jacobian error is very small (on the order of $10^{-9}$ or below), and the two determinant values agree, which confirms $\det J_{leg}=-z_\ell\,l_1l_2\sin q_3$ for this configuration. Exact residuals depend on the platform and NumPy build.

#### Example 2: Floating-Base Quadruped, Foot Jacobians, Leg Odometry, and Quaternion Integration

```python
import numpy as np
# Uses Leg3DoF, Rx, Ry, Rz, skew from Example 1.

class Quadruped:
    """Legs ordered LF, RF, LH, RH. Velocity vector: [v (world), w (world), qdot (12)]."""
    def __init__(self, lx=0.2, ly=0.1, l1=0.3, l2=0.3, d=0.08):
        self.hips = np.array([[ lx,  ly, 0.0], [ lx, -ly, 0.0],
                              [-lx,  ly, 0.0], [-lx, -ly, 0.0]])
        self.legs = [Leg3DoF(l1, l2, s * d) for s in (1, -1, 1, -1)]

    def foot_in_body(self, i, qi):
        return self.hips[i] + self.legs[i].fk(qi)

    def foot_world(self, p_b, R, q):
        return np.array([p_b + R @ self.foot_in_body(i, q[i]) for i in range(4)])

    def foot_jacobian(self, i, R, q):
        pbf = self.foot_in_body(i, q[i])
        J = np.zeros((3, 18))
        J[:, 0:3] = np.eye(3)
        J[:, 3:6] = -skew(R @ pbf)
        J[:, 6 + 3 * i: 9 + 3 * i] = R @ self.legs[i].jacobian(q[i])
        return J

def quat_mul(a, b):
    w1, x1, y1, z1 = a
    w2, x2, y2, z2 = b
    return np.array([w1*w2 - x1*x2 - y1*y2 - z1*z2,
                     w1*x2 + x1*w2 + y1*z2 - z1*y2,
                     w1*y2 - x1*z2 + y1*w2 + z1*x2,
                     w1*z2 + x1*y2 - y1*x2 + z1*w2])

def quat_exp(rotvec):
    th = np.linalg.norm(rotvec)
    if th < 1e-12:
        return np.array([1.0, *(0.5 * rotvec)])
    return np.concatenate([[np.cos(th / 2)], np.sin(th / 2) * rotvec / th])

def quat_to_R(q):
    w, x, y, z = q
    return np.array([[1 - 2*(y*y + z*z), 2*(x*y - z*w),     2*(x*z + y*w)],
                     [2*(x*y + z*w),     1 - 2*(x*x + z*z), 2*(y*z - x*w)],
                     [2*(x*z - y*w),     2*(y*z + x*w),     1 - 2*(x*x + y*y)]])

def integrate_base(p, quat, v_world, w_world, dt):
    """Manifold-consistent update with world-frame twist."""
    quat = quat_mul(quat_exp(w_world * dt), quat)
    return p + v_world * dt, quat / np.linalg.norm(quat)

def base_twist_from_stance(robot, R, q, qdot, stance):
    """Least-squares base twist [v; w] (world frame) from stance feet. Returns (twist, rank)."""
    A, b = [], []
    for i in stance:
        J = robot.foot_jacobian(i, R, q)
        A.append(J[:, 0:6])
        b.append(-J[:, 6:] @ qdot)
    sol, _, rank, _ = np.linalg.lstsq(np.vstack(A), np.concatenate(b), rcond=None)
    return sol, rank

# --- Synthetic test: construct joint rates consistent with fixed stance feet ---
robot = Quadruped()
R = Rz(0.3) @ Ry(0.05) @ Rx(-0.04)
q = np.tile([0.05, -0.6, 1.2], (4, 1))
rng = np.random.default_rng(0)
v_true, w_true = rng.normal(size=3) * 0.3, rng.normal(size=3) * 0.2
stance = [0, 1, 2]                                 # RH (index 3) is in swing

qdot = np.zeros(12)
for i in stance:
    pbf = robot.foot_in_body(i, q[i])
    foot_vel_body = R.T @ (v_true + np.cross(w_true, R @ pbf))   # must be cancelled by the leg
    qdot[3*i:3*i+3] = -np.linalg.solve(robot.legs[i].jacobian(q[i]), foot_vel_body)

twist, rank = base_twist_from_stance(robot, R, q, qdot, stance)
print("rank of base block:", rank)
print("twist error:", np.abs(twist - np.concatenate([v_true, w_true])).max())

v_full = np.concatenate([v_true, w_true, qdot])
print("stance foot speeds:",
      [float(np.linalg.norm(robot.foot_jacobian(i, R, q) @ v_full)) for i in stance])

# --- Quaternion integration: constant yaw rate of 1 rad/s for 1 s ---
p_b, quat = np.zeros(3), np.array([1.0, 0.0, 0.0, 0.0])
for _ in range(100):
    p_b, quat = integrate_base(p_b, quat, np.zeros(3), np.array([0.0, 0.0, 1.0]), 0.01)
Rq = quat_to_R(quat)
print("yaw after 1 s:", np.arctan2(Rq[1, 0], Rq[0, 0]))
```

**Output**

The base block has rank 6 (three non-collinear stance feet), the recovered twist matches the true twist to numerical precision (differences around $10^{-12}$ or below), the stance feet have world speeds near zero, and the integrated yaw is about `1.0` rad. Exact digits depend on the platform.

#### Example 3: 6-DoF Biped Leg Closed-Form IK

```python
import numpy as np
# Uses wrap, Rx, Ry, Rz from Example 1.

class BipedLeg:
    """Joint order: hip yaw (z), hip roll (x), hip pitch (y), knee (y), ankle pitch (y), ankle roll (x)."""
    def __init__(self, A=0.4, B=0.4, h=0.08, hip_offset=(0.0, 0.1, 0.0)):
        self.A, self.B, self.h = A, B, h
        self.hip = np.asarray(hip_offset, dtype=float)

    def fk(self, q, p_pelvis, R_p):
        q0, q1, q2, q3, q4, q5 = q
        F1 = R_p @ Rz(q0) @ Rx(q1)
        p_hip = p_pelvis + R_p @ self.hip
        p_ankle = p_hip + F1 @ (Ry(q2) @ [0, 0, -self.A] + Ry(q2 + q3) @ [0, 0, -self.B])
        R_foot = F1 @ Ry(q2 + q3 + q4) @ Rx(q5)
        p_foot = p_ankle + R_foot @ [0, 0, -self.h]
        return p_foot, R_foot

    def ik(self, p_pelvis, R_p, p_foot, R_foot, knee_positive=True):
        p_hip = p_pelvis + R_p @ self.hip
        p_a = p_foot + R_foot @ np.array([0.0, 0.0, self.h])      # ankle joint center
        v3 = R_foot.T @ (p_hip - p_a)                             # ankle -> hip, foot frame
        if v3[2] <= 0:
            return None                                           # hip not above the ankle
        q5 = np.arctan2(v3[1], v3[2])
        Ra = R_p.T @ R_foot @ Rx(-q5)                             # = Rz(q0) Rx(q1) Ry(q234)
        q0 = np.arctan2(-Ra[0, 1], Ra[1, 1])
        q1 = np.arctan2(Ra[2, 1], np.hypot(Ra[0, 1], Ra[1, 1]))
        q234 = np.arctan2(-Ra[2, 0], Ra[2, 2])
        r1 = (Rz(q0) @ Rx(q1)).T @ R_p.T @ (p_a - p_hip)          # hip -> ankle in leg-plane frame
        D2 = r1 @ r1
        c3 = (D2 - self.A ** 2 - self.B ** 2) / (2 * self.A * self.B)
        if abs(c3) > 1 + 1e-12:
            return None
        c3 = np.clip(c3, -1.0, 1.0)
        s3 = np.sqrt(1 - c3 * c3) * (1.0 if knee_positive else -1.0)
        q3 = np.arctan2(s3, c3)
        q2 = np.arctan2(-r1[0], -r1[2]) - np.arctan2(self.B * s3, self.A + self.B * c3)
        q4 = q234 - q2 - q3
        return np.array([q0, q1, q2, q3, q4, q5])

leg = BipedLeg()
p_pel = np.array([0.0, 0.0, 0.9])
R_pel = Ry(0.05) @ Rz(0.10)
q_true = np.array([0.20, 0.10, -0.40, 0.90, -0.40, -0.10])
p_f, R_f = leg.fk(q_true, p_pel, R_pel)

q_rec = leg.ik(p_pel, R_pel, p_f, R_f, knee_positive=True)
print("recovered:", q_rec.round(6))
p_chk, R_chk = leg.fk(q_rec, p_pel, R_pel)
print("position error:", np.linalg.norm(p_chk - p_f))
print("rotation error:", np.linalg.norm(R_chk - R_f))
```

**Output**

The recovered vector equals `[ 0.2 0.1 -0.4 0.9 -0.4 -0.1 ]` for this knee-positive (knee-forward) pose, and the position and rotation errors are at rounding level. The solver returns `None` when the target is beyond $A+B$ or the hip is not above the ankle in the foot frame. The hip-roll singularity ($\cos q_1=0$) is not handled in this example.

#### Example 4: Gait Generator, Foot Trajectories, Leg IK, and Support Margin

```python
import numpy as np
# Uses Leg3DoF and Quadruped from the earlier examples.

GAITS = {   # (phase offsets in order LF, RF, LH, RH ; duty factor)
    "walk":  ([0.0, 0.5, 0.75, 0.25], 0.75),
    "trot":  ([0.0, 0.5, 0.5, 0.0],   0.5),
    "pace":  ([0.0, 0.5, 0.0, 0.5],   0.5),
    "bound": ([0.0, 0.0, 0.5, 0.5],   0.4),
}

def foot_offset(phase, beta, step, height):
    """(x, z) of the foot relative to its neutral point in the hip frame."""
    if phase < beta:                                   # stance: foot slides backward
        s = phase / beta
        return step * (0.5 - s), 0.0
    s = (phase - beta) / (1.0 - beta)                  # swing: minimum-jerk x, sin^2 clearance
    sigma = 10 * s**3 - 15 * s**4 + 6 * s**5
    return step * (-0.5 + sigma), height * np.sin(np.pi * s) ** 2

def raibert_target(p_hip_xy, v_xy, v_des_xy, t_stance, k_v=0.03):
    return p_hip_xy + 0.5 * t_stance * v_xy + k_v * (v_xy - v_des_xy)

def support_margin(vertices_ccw, c):
    """Min inward distance from point c to the edges of a CCW convex polygon."""
    m = np.inf
    for a, b in zip(vertices_ccw, np.roll(vertices_ccw, -1, axis=0)):
        e = b - a
        n = np.array([-e[1], e[0]]) / np.linalg.norm(e)    # inward normal for CCW order
        m = min(m, n @ (c - a))
    return m

robot = Quadruped()
H, T, v, N = 0.40, 0.4, 0.5, 200
for name in ("trot", "walk"):
    offs, beta = GAITS[name]
    step = v * beta * T
    fails, min_stance, knee_max = 0, 4, 0.0
    for k in range(N):
        phases = [((k / N) - o) % 1.0 for o in offs]
        min_stance = min(min_stance, sum(ph < beta for ph in phases))
        for i, ph in enumerate(phases):
            x, dz = foot_offset(ph, beta, step, 0.06)
            sol = robot.legs[i].ik(np.array([x, robot.legs[i].d, -H + dz]), True)
            if sol is None:
                fails += 1
            else:
                knee_max = max(knee_max, abs(sol[2]))
    print(f"{name}: step={step:.3f} m, min stance feet={min_stance}, "
          f"IK failures={fails}, max |knee|={np.degrees(knee_max):.1f} deg")

tri = np.array([[0.0, 0.0], [1.0, 0.0], [0.0, 1.0]])       # CCW support triangle
print("support margin:", support_margin(tri, np.array([0.25, 0.25])))   # 0.25
```

**Output**

For these parameters, the trot keeps at least two feet in stance and the walk keeps at least three, with no IK failures (foot targets stay well inside the leg workspace for a hip height of $0.4$ and links of $0.3$). The printed maximum knee angles depend on the geometry. The support-margin call returns `0.25` for the triangle with a center-of-mass projection at $(0.25,\,0.25)$, because the nearest edges are the two axis-aligned ones.

#### Example 5: Pose-Based IK for Body Posing and Differential IK with Planted Feet

```python
import numpy as np
# Uses Quadruped, Rx, Ry from the earlier examples.

def pose_ik(robot, p_b, R, feet_world, knee_forward=True):
    """Joint angles (4 x 3) that place the base at (p_b, R) with feet fixed in the world."""
    q = np.zeros((4, 3))
    for i in range(4):
        p_bf = R.T @ (feet_world[i] - p_b)
        sol = robot.legs[i].ik(p_bf - robot.hips[i], knee_forward)
        if sol is None:
            return None
        q[i] = sol
    return q

def base_motion_with_planted_feet(robot, R, q, xdot_base):
    """v = Nc (Jt Nc)^+ xdot : base twist achieved with all feet fixed in the world."""
    Jc = np.vstack([robot.foot_jacobian(i, R, q) for i in range(4)])    # 12 x 18
    Nc = np.eye(18) - np.linalg.pinv(Jc) @ Jc
    Jt = np.hstack([np.eye(6), np.zeros((6, 12))])
    v = Nc @ np.linalg.pinv(Jt @ Nc) @ xdot_base
    return v, Jc

robot = Quadruped()
feet_world = np.array([[h[0], h[1] + leg.d, 0.0] for h, leg in zip(robot.hips, robot.legs)])

# Tilt and raise the body while the feet stay planted
p_b = np.array([0.02, 0.0, 0.42])
R = Rx(0.10) @ Ry(-0.05)
q = pose_ik(robot, p_b, R, feet_world)
print("IK feasible:", q is not None)
print("max foot error:", np.abs(robot.foot_world(p_b, R, q) - feet_world).max())

# Instantaneous body motion (world-frame twist) with feet fixed
xdot = np.array([0.05, 0.0, 0.02, 0.0, 0.1, 0.0])
v, Jc = base_motion_with_planted_feet(robot, R, q, xdot)
print("contact residual:", np.abs(Jc @ v).max())
print("base twist error:", np.abs(v[:6] - xdot).max())
print("joint rates (rad/s):", v[6:].round(3))
```

**Output**

The IK is feasible, and the foot positions are reproduced to rounding level, so the feet remain planted. The differential solve returns a velocity with a contact residual near machine precision and a base twist error near zero (both about $10^{-12}$ or below for this non-singular posture). The joint rates are the leg motions that produce the commanded body motion without moving any foot. Exact digits depend on the platform.

---

### Validation and Common Pitfalls

**Validation workflow:**

- **FK-IK round trip:** sample joint vectors in range, compute FK, run IK, and confirm the original or a mirrored-knee solution is returned and every returned solution reproduces the pose.
- **Jacobian check:** compare analytic Jacobians (leg and floating-base) to central finite differences, including the base columns.
- **Contact consistency:** drive a simulated or logged robot with a known twist and confirm that stance foot world velocities computed from $J_F v$ are near zero.
- **Rank monitoring:** log $\operatorname{rank}(J_b)$ and the smallest singular value of $J_c$ over a gait cycle.
- **Odometry test:** compare leg-odometry velocity against motion capture or another independent reference over straight, turning, and slow-stop segments.
- **Quaternion hygiene:** verify that the quaternion norm stays at 1 and that the rotation matrix remains orthonormal after long integration.
- **Hardware conventions:** check each joint's sign and zero offset by commanding small moves and observing the foot direction.

**Common pitfalls:**

- **Mixed angular-velocity frames:** using a body-frame $\omega$ in a Jacobian built for a world-frame $\omega$ (or the reverse) silently rotates the base block.
- **Treating the quaternion as a velocity-sized state:** $n_q=n_v+1$, so configuration and velocity vectors must not be subtracted or integrated as if they matched.
- **Euler-angle base orientation:** gimbal lock and discontinuities make planning, control, and estimation fragile. Use quaternions or rotation matrices.
- **Knee branch flips:** picking the nearest IK solution per step avoids a mid-gait flip between knee-forward and knee-backward.
- **Unreachable footholds clipped silently:** clamping $|\cos q_3|$ to 1 without a reachability check hides infeasible targets.
- **Foot center versus contact point:** for a ball or rounded foot, the contact point moves during stance and the foot-center velocity is not zero.
- **Slip and compliance:** the rigid-contact constraint is an idealization. Soft terrain, foot deformation, and liftoff or touchdown transients bias leg odometry.
- **Wrong contact set:** a stale or late contact estimate pollutes odometry and gait timing. Use confidence-weighted constraints near transitions.
- **Collinear feet:** two stance feet, or three in a line, leave a rotation unobserved by kinematics.
- **Leg singularities:** a nearly straight knee needs very large joint rates for small foot motions, so limit leg extension.
- **Absolute drift:** leg odometry gives velocity-level information, and absolute position and heading drift, so fuse with other sensing for navigation.
- **Rigid-body assumptions:** link flexibility and backlash change the kinematics under load. [Inference] The effect grows with payload and gait speed, so calibrate on the real robot.
- **Calibration:** encoder zero offsets, link-length errors, and hip-mount misalignment propagate directly to foot placement and odometry.

---

**Key Points**

- A floating-base robot has configuration $SE(3)\times\mathbb{R}^n$ and velocity dimension $n+6$, and its rotation must be handled on the manifold (quaternion or rotation matrix) with consistent frame conventions.
- Foot FK composes the base pose with the leg chain, and the foot Jacobian has the base block $[I,\ -[R\,p_{BF}]_\times]$ plus the leg block $R\,J_{leg}$.
- Stance contacts impose $J_c v=0$. Three or more non-collinear point contacts (or one flat foot) determine the full base twist from joint motion, which is the basis of leg odometry.
- Per-leg IK is closed form for common 3-DoF and 6-DoF architectures, with a knee-branch choice that must be kept continuous.
- Whole-body differential IK handles contacts as top-priority constraints through null-space projection, and inequality constraints are usually handled by quadratic programming.
- Gait parameters (duty factor, phase offsets, stride) and smooth foot trajectories define how legs move, and foothold feasibility depends on leg workspace, singularities, and joint limits.
- Center-of-mass kinematics and the support polygon give geometric stability measures for slow gaits.
- Validate every convention (frames, signs, quaternion order) against the physical robot and cross-check Jacobians numerically.

**Conclusion**

Legged and floating-base kinematics extends fixed-base manipulator kinematics with a free root, intermittent contacts, and gait timing. The base pose enters every foot computation, and the contact constraints turn leg motion into base motion. A robust implementation separates the geometric model (FK, Jacobians, closed-form leg IK) from the gait generator, the contact logic, and the estimator, keeps frame and sign conventions explicit, and validates each part with round-trip and contact-consistency tests before connecting it to dynamics and control.

**Related Topics**

- Dynamics of floating-base systems (equations of motion with contact forces, centroidal dynamics)
- Contact modeling, friction cones, and contact force distribution
- Whole-body control and hierarchical quadratic-programming controllers
- Zero-moment point and capture-point stability criteria for bipeds
- Model predictive control for legged locomotion
- State estimation for legged robots (leg odometry fused with inertial sensing)
- Footstep and foothold planning on rough terrain
- Gait design, central pattern generators, and gait transitions
- Closed-chain leg mechanisms and actuator-to-joint mappings
- Singularity avoidance and leg workspace analysis
- Humanoid whole-body kinematics and arm-leg coordination
- Quaternion and Lie-group methods for rigid-body kinematics