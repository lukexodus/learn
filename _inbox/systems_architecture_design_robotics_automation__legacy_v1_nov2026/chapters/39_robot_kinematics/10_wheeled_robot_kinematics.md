## Wheeled Robot Kinematics


### Overview and Motivation

**Wheeled robot kinematics** relates the motion of a wheeled chassis (pose and velocity in the plane) to the motion of its wheels (rotation rates and steering angles), using only geometry and the assumption that wheels roll without slipping. It excludes forces, torques, and tire dynamics.

Two mappings are used throughout:

- **Forward kinematics (FK):** wheel and steering measurements are mapped to chassis velocity. Integrating that velocity over time gives **odometry** (dead reckoning).
- **Inverse kinematics (IK):** a desired chassis velocity is mapped to wheel speeds and steering angles, which is what a motion controller commands.

Wheeled platforms differ from manipulators in three ways:

- **Pose is not a function of wheel angles.** The pose is the *integral* of wheel motion, so errors accumulate without bound.
- **Many platforms are nonholonomic.** They cannot translate sideways instantaneously, yet they can still reach any pose by maneuvering.
- **Rolling without slipping is an idealization.** Slip, compliance, and uneven terrain make the kinematic model approximate, and the approximation degrades at high speed and acceleration.

**Key Points**

- A pose is $\xi = [x, y, \theta]^T$, and a chassis twist in the robot frame is $[v_x, v_y, \omega]^T$.
- Each standard wheel contributes a **rolling constraint** (links wheel speed to chassis motion) and a **sliding constraint** (forbids lateral wheel motion).
- The number and arrangement of wheel types determines **mobility**, **steerability**, and **maneuverability**, which classify every planar wheeled robot into five types.
- Differential drive, bicycle/Ackermann, skid-steer, and omnidirectional platforms each reduce to a small, closed-form model.
- Odometry is exact for the model but accumulates error from wheel radius, track width, slip, and encoder resolution.

---

### Frames, Pose, and Notation

| Symbol | Meaning |
| --- | --- |
| $\{I\}$ | Inertial (world or odom) frame, axes $X_I, Y_I$ |
| $\{R\}$ | Robot frame fixed to the chassis at reference point $P$, with $X_R$ forward and $Y_R$ to the left |
| $\xi_I = [x, y, \theta]^T$ | Pose of $P$ in $\{I\}$, with heading $\theta$ measured counterclockwise from $X_I$ |
| $\dot\xi_R = [v_x, v_y, \omega]^T$ | Chassis twist expressed in $\{R\}$ |
| $r$ | Wheel radius |
| $\dot\varphi_i$ | Rotation rate of wheel $i$ about its axle |
| $L$ | Track width (distance between left and right wheel contact points) |
| $\ell$ | Wheelbase (front-to-rear axle distance) |

The rotation mapping the inertial frame to the robot frame is:

$$R(\theta) = \begin{bmatrix} \cos\theta & \sin\theta & 0 \\ -\sin\theta & \cos\theta & 0 \\ 0 & 0 & 1 \end{bmatrix}, \qquad \dot\xi_R = R(\theta)\,\dot\xi_I, \qquad \dot\xi_I = R(\theta)^{-1}\dot\xi_R$$

This document uses the right-handed convention common in robotics middleware: $x$ forward, $y$ left, $z$ up, and positive $\omega$ counterclockwise (a left turn).

---

### Wheel Types

| Wheel type | Description | Effect on chassis motion |
| --- | --- | --- |
| Fixed standard | Axle fixed to the chassis at a constant angle | Rolling and no-lateral-slip constraints |
| Steered standard | Steering about a vertical axis through the ground contact point | Same two constraints, with a time-varying steering angle $\beta(t)$ |
| Castor | Steering axis offset from the contact point by a distance $d$ | Adds no restriction on chassis motion (it passively aligns) and mainly supports weight |
| Swedish / mecanum / omni | Free-spinning rollers around the rim, roller axis at angle $\gamma$ to the wheel plane | Rolling constraint along one direction only, with one free sliding direction |
| Spherical (ball) | Ball driven by rollers | No constraint, fully omnidirectional |

---

### Rolling and Sliding Constraints

A standard wheel is located by polar coordinates $(l, \alpha)$ relative to the robot reference point, with $l$ the distance and $\alpha$ the bearing from $X_R$ to the wheel. Its axle orientation relative to the chassis is $\beta$ (fixed for fixed wheels, variable for steered wheels).

**Rolling constraint** (motion along the wheel plane equals rim speed):

$$\begin{bmatrix}\sin(\alpha+\beta) & -\cos(\alpha+\beta) & -l\cos\beta\end{bmatrix} R(\theta)\,\dot\xi_I - r\,\dot\varphi = 0$$

**Sliding constraint** (zero velocity along the axle):

$$\begin{bmatrix}\cos(\alpha+\beta) & \sin(\alpha+\beta) & l\sin\beta\end{bmatrix} R(\theta)\,\dot\xi_I = 0$$

For a Swedish wheel with roller angle $\gamma$ (angle between the wheel plane and the roller rotation axis), the rolling constraint becomes:

$$\begin{bmatrix}\sin(\alpha+\beta+\gamma) & -\cos(\alpha+\beta+\gamma) & -l\cos(\beta+\gamma)\end{bmatrix} R(\theta)\,\dot\xi_I - r\cos\gamma\;\dot\varphi = 0$$

The sliding constraint is replaced by a term involving the roller's own rotation, which adds a free degree of freedom. Mecanum wheels use $\gamma = \pm 45^\circ$.

**Stacking constraints.** Collecting all wheels gives one rolling equation per wheel and one sliding equation per fixed or steered wheel:

$$J_1(\beta_s)\,R(\theta)\,\dot\xi_I = J_2\,\dot\varphi, \qquad C_1(\beta_s)\,R(\theta)\,\dot\xi_I = 0$$

where $J_2 = r I$ for standard wheels, and $C_1$ stacks the sliding rows of fixed wheels ($C_{1f}$) and steered wheels ($C_{1s}(\beta_s)$).

**Example (differential drive).** Take the left wheel at $(l, \alpha, \beta) = (L/2, \pi/2, 0)$ and the right wheel at $(L/2, -\pi/2, \pi)$. In the robot frame, the rolling constraints reduce to:

$$v_x - \tfrac{L}{2}\omega = r\dot\varphi_L, \qquad v_x + \tfrac{L}{2}\omega = r\dot\varphi_R$$

and both sliding constraints reduce to $v_y = 0$.

---

### Mobility, Steerability, and Maneuverability

The constraint matrices classify any planar wheeled chassis (Campion, Bastin, and d'Andrea-Novel):

- **Degree of mobility** $\delta_m = 3 - \operatorname{rank}\left[C_{1f};\ C_{1s}(\beta_s)\right]$ is the number of chassis velocity degrees of freedom available instantaneously without changing any steering angle.
- **Degree of steerability** $\delta_s = \operatorname{rank}\,C_{1s}(\beta_s)$ is the number of independently steerable wheel axes that affect the constraints.
- **Degree of maneuverability** $\delta_M = \delta_m + \delta_s$ is the total number of degrees of freedom the chassis can control, directly or through steering.

| Type $(\delta_m, \delta_s)$ | $\delta_M$ | Description | Examples |
| --- | --- | --- | --- |
| (3, 0) | 3 | No fixed or steered standard wheels, so motion is possible in any direction | Mecanum, omni, ball-wheel platforms |
| (2, 0) | 2 | No steered wheels, fixed wheels share one axle line (rank 1), castors allowed | Differential drive with castor |
| (2, 1) | 3 | One steered standard wheel, no fixed standard wheels | Single steered wheel with castors |
| (1, 1) | 2 | Fixed wheels on a common axle plus one or more coordinated steered wheels | Tricycle, car-like (Ackermann) |
| (1, 2) | 3 | Two independently steered wheels, no fixed wheels | Two independent steered modules |

Two consequences matter in practice:

- A **car-like robot** has only $\delta_M = 2$ instantaneous controls (speed and steering), but it can still reach any pose through maneuvering, as the controllability discussion below shows.
- A **larger $\delta_M$ does not mean holonomic.** Types (2,1) and (1,2) have $\delta_M = 3$ but still have steering angles that must be reconfigured before motion in a new direction.

---

### Nonholonomy and Controllability

The no-lateral-slip constraint of a fixed standard wheel is a **Pfaffian velocity constraint** that is not integrable, so it restricts velocities without restricting reachable poses:

$$A(q)\,\dot q = 0, \qquad A(q) = \begin{bmatrix} -\sin\theta & \cos\theta & 0 \end{bmatrix}, \qquad q = [x, y, \theta]^T$$

Its solutions are spanned by the **unicycle model**:

$$\dot q = g_1(q)\,v + g_2(q)\,\omega, \qquad g_1 = \begin{bmatrix}\cos\theta\\ \sin\theta\\ 0\end{bmatrix},\quad g_2 = \begin{bmatrix}0\\0\\1\end{bmatrix}$$

**Controllability (Chow's theorem).** The Lie bracket of the two input vector fields is:

$$[g_1, g_2] = \begin{bmatrix}\sin\theta\\ -\cos\theta\\ 0\end{bmatrix}$$

Since $g_1$, $g_2$, and $[g_1, g_2]$ span $\mathbb{R}^3$ at every configuration, the system is controllable. The bracket direction is sideways motion, which is generated by sequences of forward motion and turning, as in parallel parking.

**Brockett's necessary condition.** A smooth, time-invariant state-feedback law cannot asymptotically stabilize the unicycle to a *point pose*. The map $(q, u) \mapsto \dot q$ is not onto a neighborhood of the origin, because every achievable velocity satisfies $-\dot x\sin\theta + \dot y\cos\theta = 0$. Practical consequences:

- Pose regulation needs **discontinuous**, **time-varying**, or **hybrid** feedback, or a coordinate change such as polar coordinates (shown later).
- Path following and trajectory tracking do not face this obstruction, because the target is a moving or curved reference.

---

### Differential Drive

Two independently driven fixed wheels on a common axle (track width $L$, radius $r$) plus one or more castors. This is a type (2,0) robot.

#### Forward Kinematics

With wheel rim speeds $v_R = r\dot\varphi_R$ and $v_L = r\dot\varphi_L$:

$$v = \frac{v_R + v_L}{2} = \frac{r}{2}\left(\dot\varphi_R + \dot\varphi_L\right), \qquad \omega = \frac{v_R - v_L}{L} = \frac{r}{L}\left(\dot\varphi_R - \dot\varphi_L\right)$$



$$\dot x = v\cos\theta, \qquad \dot y = v\sin\theta, \qquad \dot\theta = \omega$$

In matrix form:

$$\dot\xi_I = R(\theta)^{-1}\begin{bmatrix}\tfrac{r}{2} & \tfrac{r}{2}\\ 0 & 0\\ \tfrac{r}{L} & -\tfrac{r}{L}\end{bmatrix}\begin{bmatrix}\dot\varphi_R\\ \dot\varphi_L\end{bmatrix}$$

#### Inverse Kinematics

$$\dot\varphi_R = \frac{v + \omega L/2}{r}, \qquad \dot\varphi_L = \frac{v - \omega L/2}{r}$$

#### Instantaneous Center of Curvature

When $v_R \ne v_L$, the robot rotates about the **instantaneous center of curvature (ICC)** on the wheel axle line:

$$R_{\text{ICC}} = \frac{v}{\omega} = \frac{L}{2}\,\frac{v_R + v_L}{v_R - v_L}, \qquad \text{ICC} = \begin{bmatrix}x - R_{\text{ICC}}\sin\theta\\ y + R_{\text{ICC}}\cos\theta\end{bmatrix}$$

Special cases:

- $v_R = v_L$ gives a straight line ($R_{\text{ICC}} \to \infty$).
- $v_R = -v_L$ gives a turn in place ($R_{\text{ICC}} = 0$).
- $v_L = 0$ gives a pivot about the left wheel ($R_{\text{ICC}} = L/2$).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 450" width="560" height="450" role="img">
<title>Differential Drive Geometry and ICC (svg_diagram)</title>
<text x="280" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Differential Drive Geometry and ICC (svg_diagram)</text>
<path d="M 300 375 A 175 175 0 0 0 475 200" fill="none" stroke="#e8590c" stroke-width="2" stroke-dasharray="6 4" />
<path d="M 300 340 A 140 140 0 0 0 440 200" fill="none" stroke="currentColor" stroke-opacity="0.6" stroke-width="2" stroke-dasharray="6 4" />
<path d="M 300 305 A 105 105 0 0 0 405 200" fill="none" stroke="#4c8bf5" stroke-width="2" stroke-dasharray="6 4" />
<line x1="300" y1="200" x2="300" y2="340" stroke="currentColor" stroke-opacity="0.5" stroke-width="1.5" />
<rect x="272" y="310" width="56" height="60" rx="6" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="2" />
<rect x="284" y="299" width="32" height="12" fill="#4c8bf5" stroke="currentColor" stroke-width="1" />
<rect x="284" y="369" width="32" height="12" fill="#e8590c" stroke="currentColor" stroke-width="1" />
<line x1="300" y1="340" x2="375" y2="340" stroke="#2f9e44" stroke-width="3" />
<polygon points="375,333 389,340 375,347" fill="#2f9e44" />
<circle cx="300" cy="340" r="4" fill="currentColor" />
<circle cx="300" cy="200" r="7" fill="#c92a2a" />
<text x="312" y="196" font-size="13" fill="currentColor">ICC</text>
<text x="306" y="272" font-size="13" fill="currentColor">R</text>
<text x="395" y="336" font-size="12" fill="currentColor">heading, v</text>
<text x="212" y="308" font-size="12" fill="currentColor">left wheel (inner, v_L)</text>
<text x="212" y="386" font-size="12" fill="currentColor">right wheel (outer, v_R)</text>
<text x="450" y="188" font-size="12" fill="currentColor">paths about ICC</text>
<text x="40" y="414" font-size="12" fill="currentColor">Left turn: v_R &gt; v_L, omega = (v_R - v_L)/L &gt; 0, R = (L/2)(v_R + v_L)/(v_R - v_L)</text>
<text x="40" y="434" font-size="12" fill="currentColor">Each wheel travels an arc about the ICC with radius R -/+ L/2</text>
</svg>

#### Odometry (Pose Integration)

From encoder increments $\Delta\varphi_L, \Delta\varphi_R$ over one sample, define rim distances $\Delta s_i = r\Delta\varphi_i$, then:

$$\Delta s = \frac{\Delta s_R + \Delta s_L}{2}, \qquad \Delta\theta = \frac{\Delta s_R - \Delta s_L}{L}$$

**Midpoint (second-order) update:**

$$x' = x + \Delta s\cos\left(\theta + \tfrac{\Delta\theta}{2}\right), \quad y' = y + \Delta s\sin\left(\theta + \tfrac{\Delta\theta}{2}\right), \quad \theta' = \theta + \Delta\theta$$

**Exact constant-curvature arc update** (for $\Delta\theta \neq 0$):

$$x' = x + \frac{\Delta s}{\Delta\theta}\left[\sin(\theta+\Delta\theta) - \sin\theta\right], \quad y' = y - \frac{\Delta s}{\Delta\theta}\left[\cos(\theta+\Delta\theta) - \cos\theta\right]$$

The exact update equals the midpoint update with the chord length $\Delta s\,\dfrac{\sin(\Delta\theta/2)}{\Delta\theta/2}$ in place of $\Delta s$. As $\Delta\theta \to 0$ both reduce to the straight-line update, so implement the sinc form to avoid division by zero.

**Example**

For $r = 0.05$ m, $L = 0.4$ m, and a command of $v = 0.5$ m/s, $\omega = 0.5$ rad/s:

- $\dot\varphi_R = (0.5 + 0.5 \times 0.2)/0.05 = 12$ rad/s and $\dot\varphi_L = (0.5 - 0.1)/0.05 = 8$ rad/s.
- $R_{\text{ICC}} = v/\omega = 1.0$ m.
- After 2 s the heading is $1.0$ rad, and the position is $(R\sin 1,\ R(1-\cos 1)) \approx (0.8415,\ 0.4597)$ m.

---

### Skid-Steer

Skid-steer platforms (tracked vehicles and four- or six-wheel robots with left and right wheel groups driven in pairs) turn by speed difference, but the wheels or tracks *must* slip laterally during a turn. The ideal differential-drive model underestimates the turning resistance, so the commanded and actual yaw rates differ.

A common kinematic correction introduces an **effective track width** $L_{\text{eff}} = \chi L$:

$$v \approx \frac{r}{2}\left(\dot\varphi_R + \dot\varphi_L\right), \qquad \omega \approx \frac{r}{\chi L}\left(\dot\varphi_R - \dot\varphi_L\right)$$

- $\chi$ is determined experimentally for a given surface and load, and it generally differs from 1 and varies with terrain.
- A more detailed model locates separate instantaneous centers of rotation for the left side, right side, and chassis. These centers are not on the axle line, which captures the lateral slip.
- The kinematic model is adequate at low speed. At higher speeds, a dynamic or terramechanics model is needed.

---

### Tricycle, Bicycle, and Ackermann Steering

#### Tricycle

One steered and driven front wheel at angle $\delta$ (relative to the chassis centerline), and a passive or fixed rear axle. With the reference point at the rear axle center and front wheel rim speed $v_f$:

$$v = v_f\cos\delta, \qquad \omega = \frac{v_f\sin\delta}{\ell}, \qquad \dot\varphi_{\text{drive}} = \frac{v_f}{r}$$

This is a type (1,1) robot, and its ICC lies on the extended rear axle line.

#### Kinematic Bicycle (Rear-Axle Reference)

Merging the two wheels on each axle into one gives the bicycle model, used widely for cars. With reference point $P$ at the rear axle center, speed $v$ along the heading, and steering angle $\delta$:

$$\dot x = v\cos\theta, \qquad \dot y = v\sin\theta, \qquad \dot\theta = \frac{v}{\ell}\tan\delta$$

Path curvature and minimum turning radius follow directly:

$$\kappa = \frac{\tan\delta}{\ell}, \qquad R = \frac{\ell}{\tan\delta}, \qquad R_{\min} = \frac{\ell}{\tan\delta_{\max}}$$

**Front-axle reference variant** (point at the front axle center):

$$\dot x = v\cos(\theta + \delta), \qquad \dot y = v\sin(\theta + \delta), \qquad \dot\theta = \frac{v}{\ell}\sin\delta$$

**Center-of-gravity reference variant** (point at the center of mass, rear and front distances $l_r$ and $l_f$, $\ell = l_f + l_r$, heading $\psi$):

$$\beta = \arctan\left(\frac{l_r}{l_f + l_r}\tan\delta\right), \quad \dot x = v\cos(\psi + \beta), \quad \dot y = v\sin(\psi + \beta), \quad \dot\psi = \frac{v}{l_r}\sin\beta$$

where $\beta$ is the kinematic sideslip angle of the reference point. Reference-point choice changes the equations but not the physical vehicle, and mixing conventions is a common error.

#### Ackermann Steering Geometry

When both front wheels steer, rolling without slipping requires all wheel axes to intersect at one point on the extended rear axle (the ICC). For track width $w$ (between steering pivots), wheelbase $\ell$, and turning radius $R$ measured at the rear axle center:

$$\tan\delta_i = \frac{\ell}{R - w/2}, \qquad \tan\delta_o = \frac{\ell}{R + w/2}, \qquad \cot\delta_o - \cot\delta_i = \frac{w}{\ell}$$

The inner wheel (closer to the turn center) steers more than the outer wheel. Real steering linkages approximate this relation only over a range, and some low-speed robots intentionally use parallel steering for simplicity.

**Example**

For $\ell = 2.5$ m, $w = 1.5$ m, and $R = 6$ m:

- Bicycle steering angle: $\delta = \arctan(2.5/6) \approx 22.6^\circ$.
- Inner wheel: $\arctan(2.5/5.25) \approx 25.5^\circ$.
- Outer wheel: $\arctan(2.5/6.75) \approx 20.3^\circ$.

The bicycle angle lies between the two wheel angles. With $\delta_{\max} = 35^\circ$, the minimum turning radius is $R_{\min} = 2.5/\tan 35^\circ \approx 3.57$ m.

---

### Synchronous Drive

All wheels are steered together by one mechanism and driven together by another, typically through belts or gears. The chassis translates at speed $v$ in a heading direction $\phi$ set by the steering mechanism, while chassis rotation is controlled separately (or not at all if the body turret is not driven):

$$\dot x = v\cos\phi, \qquad \dot y = v\sin\phi$$

- Only two inputs exist (drive and steering), so the platform behaves as a nonholonomic system with respect to the wheel heading.
- Because every wheel always points the same way, the translation direction can change without rotating the body, which simplifies sensor orientation.
- Wheel-to-wheel slip is minimized by mechanical coupling, and the main error sources are backlash and steering alignment.

---

### Omnidirectional Platforms

With Swedish or ball wheels, the chassis has no velocity constraints ($\delta_m = 3$) and can follow any planar twist. Each wheel's rim speed is a linear function of the chassis twist:

$$\dot\varphi = \frac{1}{r}\,H\,\dot\xi_R, \qquad \dot\xi_R = r\,H^{+}\,\dot\varphi$$

where $H \in \mathbb{R}^{n \times 3}$ stacks one row per wheel, and $H^{+}$ is the Moore-Penrose pseudoinverse (the exact inverse when $n = 3$, and the least-squares solution when $n > 3$).

#### Three-Wheel Omnidirectional ("Kiwi") Drive

Wheels at mounting angles $\alpha_i$ around a circle of radius $R_b$, each driving tangentially:

$$\dot\varphi_i = \frac{1}{r}\left(-\sin\alpha_i\,v_x + \cos\alpha_i\,v_y + R_b\,\omega\right)$$

For $\alpha = (90^\circ, 210^\circ, 330^\circ)$, the rows of $H$ are $[-1, 0, R_b]$, $[0.5, -0.866, R_b]$, and $[0.5, 0.866, R_b]$. The determinant is $\tfrac{3\sqrt{3}}{2}R_b \neq 0$, so $H$ is invertible.

#### Four-Wheel Mecanum Drive

Wheels ordered front-left (FL), front-right (FR), rear-left (RL), rear-right (RR), with half wheelbase $l_x$ and half track $l_y$, in the common "X" roller pattern:

$$\begin{bmatrix}\dot\varphi_{FL}\\ \dot\varphi_{FR}\\ \dot\varphi_{RL}\\ \dot\varphi_{RR}\end{bmatrix} = \frac{1}{r}\begin{bmatrix}1 & -1 & -(l_x+l_y)\\ 1 & 1 & (l_x+l_y)\\ 1 & 1 & -(l_x+l_y)\\ 1 & -1 & (l_x+l_y)\end{bmatrix}\begin{bmatrix}v_x\\ v_y\\ \omega\end{bmatrix}$$

Forward kinematics follow because the columns of $H$ are mutually orthogonal:

$$v_x = \frac{r}{4}\left(\dot\varphi_{FL} + \dot\varphi_{FR} + \dot\varphi_{RL} + \dot\varphi_{RR}\right)$$



$$v_y = \frac{r}{4}\left(-\dot\varphi_{FL} + \dot\varphi_{FR} + \dot\varphi_{RL} - \dot\varphi_{RR}\right)$$



$$\omega = \frac{r}{4(l_x+l_y)}\left(-\dot\varphi_{FL} + \dot\varphi_{FR} - \dot\varphi_{RL} + \dot\varphi_{RR}\right)$$

Practical notes:

- The signs assume a specific roller handedness per wheel. Mounting the rollers in the opposite pattern flips the signs of the $v_y$ and $\omega$ coupling, so verify the convention on hardware by commanding pure lateral motion.
- Four wheels give one redundant measurement, which can be used to detect wheel slip: the wheel-speed vector should lie in the column space of $H$, and the residual measures inconsistency.
- Rollers make lateral motion much more slip-prone than forward motion, so odometry in $y$ is typically less reliable than in $x$ (behavior varies with floor surface and load).

---

### Odometry Error Analysis

#### Error Sources

| Category | Source | Character |
| --- | --- | --- |
| Systematic | Unequal wheel diameters, wrong nominal radius, wrong effective track width, encoder scale error, axle misalignment | Repeatable, calibratable |
| Non-systematic | Wheel slip, uneven floor, wheel-ground contact variation, collisions, encoder quantization | Random, not calibratable |

The two dominant systematic errors for differential drive are unequal wheel diameters (which cause curvature error on straight lines) and uncertainty in the effective track width (which scales heading error). The **UMBmark** procedure (Borenstein and Feng) separates them by driving a square path in both clockwise and counterclockwise directions and comparing the position error centroids.

#### First-Order Covariance Propagation

Model the sampled wheel distances $(\Delta s_R, \Delta s_L)$ as independent with variance proportional to distance traveled: $Q = \operatorname{diag}(k_R|\Delta s_R|,\ k_L|\Delta s_L|)$. With $\theta_m = \theta + \Delta\theta/2$ and track width $b = L$, the pose covariance $\Sigma$ propagates as:

$$\Sigma' = F_\xi\,\Sigma\,F_\xi^{T} + F_\Delta\,Q\,F_\Delta^{T}$$



$$F_\xi = \begin{bmatrix}1 & 0 & -\Delta s\sin\theta_m\\ 0 & 1 & \Delta s\cos\theta_m\\ 0 & 0 & 1\end{bmatrix}, \quad F_\Delta = \begin{bmatrix}\tfrac12\cos\theta_m - \tfrac{\Delta s}{2b}\sin\theta_m & \tfrac12\cos\theta_m + \tfrac{\Delta s}{2b}\sin\theta_m\\ \tfrac12\sin\theta_m + \tfrac{\Delta s}{2b}\cos\theta_m & \tfrac12\sin\theta_m - \tfrac{\Delta s}{2b}\cos\theta_m\\ \tfrac1b & -\tfrac1b\end{bmatrix}$$

The columns of $F_\Delta$ correspond to $(\Delta s_R, \Delta s_L)$. Position uncertainty grows without bound, and heading error contributes quadratically to long-term position error, so heading is the critical quantity to fuse with an independent sensor (gyroscope, magnetometer, visual or lidar localization).

---

### Velocity and Acceleration Limits

Wheel speed limits turn into limits on chassis twist. If any wheel exceeds its maximum speed $\dot\varphi_{\max}$, scale the whole command uniformly:

$$s = \min\left(1,\ \frac{\dot\varphi_{\max}}{\max_i|\dot\varphi_i|}\right), \qquad (v, \omega) \leftarrow s\,(v, \omega)$$

Uniform scaling preserves the commanded **curvature** $\omega/v$, so the robot follows the intended path more slowly. Clipping each wheel independently changes the curvature and bends the path. For car-like robots, also limit steering angle and steering rate, which bounds curvature and its rate of change, and respect lateral acceleration limits such as $v^2\kappa \le a_{\text{lat,max}}$.

---

### Motion Control Using Kinematic Models

| Task | Typical law | Notes |
| --- | --- | --- |
| Pose regulation (reach a goal pose) | Polar-coordinate feedback | Works around Brockett's obstruction by changing coordinates, which is singular at the goal |
| Path following | Pure pursuit, Stanley | Needs a reference path, speed is set separately |
| Trajectory tracking | Kanayama, flatness-based, MPC | Tracks a time-parameterized reference |

#### Polar-Coordinate Pose Regulation

With $\Delta x, \Delta y$ the vector from robot to goal, $\phi = \operatorname{atan2}(\Delta y, \Delta x)$, and goal heading $\theta_g$:

$$\rho = \sqrt{\Delta x^2 + \Delta y^2}, \qquad \alpha = \phi - \theta, \qquad \beta = \theta_g - \phi$$

The unicycle dynamics become:

$$\dot\rho = -v\cos\alpha, \qquad \dot\alpha = \frac{v\sin\alpha}{\rho} - \omega, \qquad \dot\beta = -\frac{v\sin\alpha}{\rho}$$

With the control law:

$$v = k_\rho\,\rho, \qquad \omega = k_\alpha\,\alpha + k_\beta\,\beta$$

the closed loop is locally exponentially stable (for $|\alpha| < \pi/2$) if:

$$k_\rho > 0, \qquad k_\beta < 0, \qquad k_\alpha - k_\rho > 0$$

A stronger condition, $k_\alpha + \tfrac{5}{3}k_\beta - \tfrac{2}{\pi}k_\rho > 0$, keeps the robot from reversing direction during the approach. When the goal is behind the robot ($|\alpha| > \pi/2$), the same law is applied to the reversed heading with $v = -k_\rho\rho$.

#### Pure Pursuit

Choose a lookahead point on the path at distance $L_d$ and let $\alpha$ be the bearing to it in the robot frame. The commanded curvature is:

$$\kappa = \frac{2\sin\alpha}{L_d}$$

For a bicycle-model vehicle, the steering angle is $\delta = \arctan(\ell\,\kappa)$. A longer $L_d$ gives smoother but more corner-cutting behavior.

#### Kanayama Trajectory Tracking

With tracking error $(e_x, e_y, e_\theta)$ expressed in the robot frame and reference velocities $(v_r, \omega_r)$:

$$v = v_r\cos e_\theta + k_x e_x, \qquad \omega = \omega_r + v_r\left(k_y e_y + k_\theta\sin e_\theta\right)$$

with positive gains $k_x, k_y, k_\theta$.

---

### System Architecture: Kinematics in the Control Stack

```mermaid
flowchart TD
    A["Wheeled platform"] --> B{"Wheel with free lateral motion? mecanum, omni, ball"}
    B -->|"yes"| C["Omnidirectional model: wheel speeds = H times twist divided by r"]
    B -->|"no"| D{"Steered standard wheels?"}
    D -->|"no"| E{"Significant skid or slip?"}
    E -->|"no"| F["Differential drive model"]
    E -->|"yes"| G["Skid-steer model with effective track width"]
    D -->|"yes"| H{"Steering arrangement"}
    H -->|"coordinated front wheels"| I["Bicycle model with Ackermann angles"]
    H -->|"single steered and driven wheel"| J["Tricycle model"]
    H -->|"all wheels steered together"| K["Synchronous drive model"]
```

```mermaid
flowchart LR
    P["Planner or controller: v, omega command"] --> L["Limiter: speed, acceleration, wheel saturation"]
    L --> IK["Inverse kinematics: wheel speeds, steering angles"]
    IK --> W["Wheel and steering controllers"]
    W --> M["Motors and drivetrain"]
    M --> R["Chassis and ground contact"]
    R --> E["Encoders, steering sensors, IMU"]
    E --> O["Odometry: forward kinematics integration"]
    O --> F["State estimator: sensor fusion"]
    F --> P
    E --> D["Diagnostics: slip detection, saturation flags"]
```

**Design guidance:**

- Keep the **kinematic model** (pure geometry) separate from **limits**, **controllers**, and **estimation**, so each can be tested alone and the model can be swapped per chassis.
- Store geometric parameters (wheel radius, track width, wheelbase, steering offsets) in a configuration file with units, and treat them as calibration outputs.
- Compute odometry from **encoder increments** (not from commanded speeds) to capture what the wheels actually did, and timestamp each sample.
- Use the exact-arc update, or a sufficiently small sample period, to avoid integration error on curved motion.
- Fuse odometry with a gyroscope or an absolute localization source, since heading drift dominates long-term error. Odometry can also supply the prediction step of a probabilistic localizer.
- Expose saturation, slip residuals, and covariance to the rest of the system, so planners can slow down or replan.
- Follow a single frame convention across the stack. Many robotics middleware conventions use $x$ forward, $y$ left, $z$ up, and publish pose in an odometry frame that is continuous but drifts. Standard components for differential-drive and similar chassis exist in common frameworks, and their features vary by version.

---

### Implementation Examples

All examples use NumPy. Behavior may vary with library versions, and parameters should be tuned for the specific robot.

#### Example 1: Differential Drive Kinematics, Exact-Arc Odometry, and Covariance

```python
import numpy as np

def wrap(a):
    """Wrap angle(s) into [-pi, pi)."""
    return (a + np.pi) % (2 * np.pi) - np.pi

class DiffDrive:
    def __init__(self, r=0.05, track=0.4, k_r=1e-4, k_l=1e-4):
        self.r, self.b = r, track
        self.kr, self.kl = k_r, k_l            # slip-noise coefficients per metre

    def inverse(self, v, w):
        """Body twist -> (left, right) wheel angular velocities [rad/s]."""
        return (v - w * self.b / 2) / self.r, (v + w * self.b / 2) / self.r

    def forward(self, wl, wr):
        """Wheel angular velocities -> (v, omega)."""
        return self.r / 2 * (wr + wl), self.r / self.b * (wr - wl)

    def odom_step(self, pose, cov, dphi_l, dphi_r):
        """Advance pose and covariance from wheel angle increments [rad]."""
        ds_l, ds_r = self.r * dphi_l, self.r * dphi_r
        ds = 0.5 * (ds_l + ds_r)
        dth = (ds_r - ds_l) / self.b
        x, y, th = pose
        thm = th + 0.5 * dth
        chord = ds * np.sinc(dth / (2 * np.pi))     # ds * sin(dth/2) / (dth/2), safe at dth = 0
        new = np.array([x + chord * np.cos(thm),
                        y + chord * np.sin(thm),
                        wrap(th + dth)])
        c, s = np.cos(thm), np.sin(thm)
        Fp = np.array([[1, 0, -chord * s],
                       [0, 1,  chord * c],
                       [0, 0, 1]])
        Fd = np.array([[0.5 * c - ds / (2 * self.b) * s, 0.5 * c + ds / (2 * self.b) * s],
                       [0.5 * s + ds / (2 * self.b) * c, 0.5 * s - ds / (2 * self.b) * c],
                       [1 / self.b, -1 / self.b]])           # columns: (ds_R, ds_L)
        Q = np.diag([self.kr * abs(ds_r), self.kl * abs(ds_l)])
        return new, Fp @ cov @ Fp.T + Fd @ Q @ Fd.T

dd = DiffDrive()
wl, wr = dd.inverse(0.5, 0.5)
dt = 0.01
pose, cov = np.zeros(3), np.zeros((3, 3))
for _ in range(200):                            # 2 seconds
    pose, cov = dd.odom_step(pose, cov, wl * dt, wr * dt)

print("wheel speeds (rad/s):", round(wl, 3), round(wr, 3))
print("pose:", pose.round(4))
print("std dev [x, y, theta]:", np.sqrt(np.diag(cov)))
```

**Output**

The wheel speeds are approximately $8$ and $12$ rad/s, and the pose is `[0.8415 0.4597 1.0]`, matching the analytic arc. Because the exact-arc update composes exactly for a constant twist, the result does not depend on the sample period. The printed standard deviations are positive and depend on `k_r` and `k_l`.

#### Example 2: Bicycle Model and Ackermann Angles

```python
import numpy as np

def wrap(a):
    return (a + np.pi) % (2 * np.pi) - np.pi

def ackermann_angles(R, wheelbase, track):
    """Inner/outer steering angles for turn radius R at the rear-axle centre."""
    if R <= track / 2:
        raise ValueError("radius too small for this track width")
    return (np.arctan2(wheelbase, R - track / 2),
            np.arctan2(wheelbase, R + track / 2))

def min_turn_radius(wheelbase, delta_max):
    return wheelbase / np.tan(delta_max)

def bicycle_step(pose, ds, delta, wheelbase):
    """Exact constant-curvature step of arc length ds (rear-axle reference)."""
    x, y, th = pose
    dth = ds * np.tan(delta) / wheelbase
    chord = ds if abs(dth) < 1e-9 else ds * np.sin(dth / 2) / (dth / 2)
    return np.array([x + chord * np.cos(th + dth / 2),
                     y + chord * np.sin(th + dth / 2),
                     wrap(th + dth)])

def pure_pursuit_steer(pose, target, Ld, wheelbase):
    """Steering angle that drives the rear axle toward a lookahead point."""
    x, y, th = pose
    alpha = wrap(np.arctan2(target[1] - y, target[0] - x) - th)
    return np.arctan(wheelbase * 2 * np.sin(alpha) / Ld)

wb, tr, R = 2.5, 1.5, 6.0
inner, outer = ackermann_angles(R, wb, tr)
delta = np.arctan(wb / R)
print("inner/outer/bicycle (deg):", np.degrees([inner, outer, delta]).round(2))
print("min radius at 35 deg (m):", round(min_turn_radius(wb, np.deg2rad(35)), 2))

pose = np.zeros(3)
n = 100
for _ in range(n):                              # quarter circle: arc length = (pi/2) * R
    pose = bicycle_step(pose, (np.pi / 2 * R) / n, delta, wb)
print("pose after quarter circle:", pose.round(4))
```

**Output**

The angles are approximately $25.5^\circ$ (inner), $20.3^\circ$ (outer), and $22.6^\circ$ (bicycle), the minimum radius is about $3.57$ m, and the final pose is `[6. 6. 1.5708]` (a quarter circle turning left from the origin).

#### Example 3: Omnidirectional Kinematics (Kiwi and Mecanum) with Slip Residual

```python
import numpy as np

def omni_H(alphas_deg, Rb):
    """Rows [-sin a, cos a, Rb] for wheels mounted at angles a on a circle of radius Rb."""
    a = np.deg2rad(alphas_deg)
    return np.column_stack([-np.sin(a), np.cos(a), np.full(len(a), Rb)])

def mecanum_H(lx, ly):
    """Order: FL, FR, RL, RR (X roller pattern). Verify roller handedness on hardware."""
    k = lx + ly
    return np.array([[1, -1, -k],
                     [1,  1,  k],
                     [1,  1, -k],
                     [1, -1,  k]], dtype=float)

def wheel_speeds(H, twist, r):
    return H @ np.asarray(twist, dtype=float) / r

def body_twist(H, wheel_w, r):
    return r * np.linalg.pinv(H) @ np.asarray(wheel_w, dtype=float)

def slip_residual(H, wheel_w, r):
    """Norm of the part of the wheel-speed vector no chassis twist can explain."""
    w = np.asarray(wheel_w, dtype=float)
    return np.linalg.norm(w - (H @ np.linalg.pinv(H)) @ w)

def scale_to_limit(wheel_w, w_max):
    """Uniform scaling preserves the commanded direction of motion."""
    m = np.max(np.abs(wheel_w))
    return wheel_w if m <= w_max else wheel_w * (w_max / m)

r = 0.05
Hm = mecanum_H(lx=0.20, ly=0.15)
twist = [0.3, 0.2, 0.5]                          # vx, vy, omega
w = wheel_speeds(Hm, twist, r)
print("mecanum wheel speeds [FL FR RL RR]:", w.round(2))
print("round trip:", body_twist(Hm, w, r).round(4))
print("slip residual (consistent):", round(slip_residual(Hm, w, r), 6))
w_bad = w + np.array([0.0, 0.0, 0.0, 3.0])       # one wheel slips
print("slip residual (one wheel off):", round(slip_residual(Hm, w_bad, r), 3))
print("saturated to 10 rad/s:", scale_to_limit(w, 10.0).round(2))

Hk = omni_H([90, 210, 330], Rb=0.15)
wk = wheel_speeds(Hk, [0.2, 0.0, 0.0], r)
print("kiwi wheel speeds:", wk.round(3), " round trip:", body_twist(Hk, wk, r).round(4))
```

**Output**

The mecanum wheel speeds are `[-1.5 13.5 6.5 5.5]` rad/s, and the round trip returns `[0.3 0.2 0.5]`. The slip residual is zero for consistent speeds and positive when one wheel deviates. The saturated vector is the original scaled by $10/13.5$, which preserves the commanded twist direction. The kiwi round trip returns the commanded twist.

#### Example 4: Polar-Coordinate Pose Regulation of a Unicycle

```python
import numpy as np

def wrap(a):
    return (a + np.pi) % (2 * np.pi) - np.pi

def polar_control(pose, goal, k_rho=3.0, k_alpha=8.0, k_beta=-1.5):
    """Return (v, omega) driving pose=(x, y, th) to goal=(x, y, th_goal)."""
    dx, dy = goal[0] - pose[0], goal[1] - pose[1]
    rho = np.hypot(dx, dy)
    phi = np.arctan2(dy, dx)
    alpha = wrap(phi - pose[2])
    if abs(alpha) <= np.pi / 2:                  # goal ahead
        beta = wrap(goal[2] - phi)
        return k_rho * rho, k_alpha * alpha + k_beta * beta
    alpha_r = wrap(alpha - np.pi)                # goal behind: use the reversed heading
    beta_r = wrap(goal[2] + np.pi - phi)
    return -k_rho * rho, k_alpha * alpha_r + k_beta * beta_r

assert 3.0 > 0 and -1.5 < 0 and 8.0 - 3.0 > 0   # stability conditions

pose = np.array([0.0, 0.0, 0.0])
goal = np.array([2.0, 1.0, np.pi / 2])
dt, t = 0.005, 0.0
while t < 30.0 and np.hypot(goal[0] - pose[0], goal[1] - pose[1]) > 1e-6:
    v, w = polar_control(pose, goal)
    pose = pose + dt * np.array([v * np.cos(pose[2]), v * np.sin(pose[2]), w])
    pose[2] = wrap(pose[2])
    t += dt

print("final pose:", pose.round(4))
print("heading error (deg):", round(float(np.degrees(wrap(goal[2] - pose[2]))), 3))
```

**Output**

The robot converges to the goal along a smooth curve. The final position error is below the $10^{-6}$ m stopping threshold, and the heading error is small (expected well under a degree for these gains). Exact residuals depend on gains and step size. The law is singular at $\rho = 0$, so it is stopped slightly before the goal in practice.

---

### Validation and Common Pitfalls

**Validation workflow:**

- **Straight line:** command equal wheel speeds over a measured distance, and compare odometry with a tape measure.
- **Turn in place:** rotate several full turns and check the accumulated heading, which exposes track-width error.
- **Closed loop:** drive a square clockwise and counterclockwise (UMBmark), and compare the end-point errors.
- **Round-trip tests:** check that inverse followed by forward kinematics returns the commanded twist for random inputs.
- **Sign and frame checks:** verify that positive $\omega$ turns left, that forward is $+x$, and that wheel rotation signs match mounting.
- **Slip monitoring:** log redundant-wheel residuals and compare against an independent heading source.

**Common pitfalls:**

- **Wrong effective parameters:** nominal wheel diameter and track width differ from effective values because of tire compression, wear, and load, so calibrate them.
- **Convention mismatches:** left versus right wheel order, mirrored motor directions, and inconsistent axis conventions silently flip turning direction or sideways motion.
- **Commanded versus measured speeds:** integrating commands instead of encoder readings hides slip and actuator lag.
- **Low-order integration:** the plain Euler update accumulates error on arcs, so use the midpoint or exact-arc update.
- **Angle wrapping:** unwrapped headings cause jumps in controllers, so wrap differences, not just the state.
- **Ackermann simplification:** using one steering angle for both front wheels at tight radii causes tire scrub, and using the bicycle angle for the inner wheel under-steers it.
- **Reference point confusion:** rear-axle, front-axle, and center-of-gravity bicycle equations are not interchangeable.
- **Skid-steer overconfidence:** applying the ideal differential-drive model to a skid-steer platform overestimates yaw rate.
- **Mecanum assumptions:** roller handedness errors, floor-dependent slip, and weight shifts reduce lateral accuracy.
- **Pole at the goal:** polar-coordinate controllers are singular at the goal position, so use a stopping tolerance and a handoff.
- **Unbounded commands:** failing to saturate wheel speeds changes the path curvature, so scale uniformly.
- **Kinematics at speed:** the rolling-without-slipping assumption fails at high speed and acceleration, where tire forces matter. [Inference] The speed at which this happens depends on the platform and surface, so it should be measured.

---

**Key Points**

- Wheeled robot kinematics maps wheel rotation and steering to chassis motion through rolling and no-lateral-slip constraints, and chassis pose is the integral of that motion.
- Mobility, steerability, and maneuverability classify planar chassis into five types: (3,0), (2,0), (2,1), (1,1), and (1,2).
- Differential drive uses $v = \tfrac{r}{2}(\dot\varphi_R + \dot\varphi_L)$ and $\omega = \tfrac{r}{L}(\dot\varphi_R - \dot\varphi_L)$, with an ICC at radius $v/\omega$.
- The bicycle model $\dot\theta = \tfrac{v}{\ell}\tan\delta$ and Ackermann relation $\cot\delta_o - \cot\delta_i = w/\ell$ describe car-like robots.
- Omnidirectional platforms use $\dot\varphi = \tfrac{1}{r}H\dot\xi_R$, with a pseudoinverse and slip residual when wheels are redundant.
- Nonholonomic platforms are controllable (Chow) but cannot be stabilized to a point pose by smooth static feedback (Brockett).
- Odometry accumulates systematic and random errors, so calibrate parameters, use exact-arc integration, propagate covariance, and fuse heading with an independent sensor.
- Scale commands uniformly when wheel limits are hit, so path curvature is preserved.

**Conclusion**

Wheeled robot kinematics turns the geometry of rolling contact into compact, closed-form models for differential drive, car-like, skid-steer, synchronous, and omnidirectional chassis. These models support both directions of the control loop: inverse kinematics to command wheels, and forward kinematics to estimate pose. Their limits come from nonholonomic constraints, which shape the control laws that can be used, and from slip and calibration error, which make estimation and sensor fusion necessary. A robust implementation keeps the model, limits, controllers, and estimator separate, and validates each against measurements on the real platform.

**Related Topics**

- Dynamics of wheeled robots (tire forces, dynamic bicycle model, cornering stiffness)
- Nonholonomic motion planning (Dubins and Reeds-Shepp paths, lattice planners)
- Trajectory tracking and path following (pure pursuit, Stanley, model predictive control)
- Localization and sensor fusion (EKF with wheel odometry and IMU, visual and lidar odometry)
- Odometry calibration (UMBmark, least-squares and online parameter estimation)
- Skid-steer and tracked vehicle modeling (slip-based and terramechanics models)
- Mobile manipulation (base-arm kinematics and whole-body coordination)
- Holonomic and swerve drive design (independently steered module kinematics)
- Differential flatness and chained-form control for nonholonomic systems
- Wheel slip detection and traction control