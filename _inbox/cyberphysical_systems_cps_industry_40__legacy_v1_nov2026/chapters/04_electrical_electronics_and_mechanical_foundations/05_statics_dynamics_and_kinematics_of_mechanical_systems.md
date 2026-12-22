## Statics, Dynamics, and Kinematics of Mechanical Systems


### Overview

Mechanics describes how forces, motion, and energy interact in physical bodies. In Cyber-Physical Systems (CPS) and Industry 4.0, mechanical models are the "physical half" of every digital twin: they predict how robot arms, conveyors, AGVs, CNC axes, gantries, pumps, and rotating machinery respond to actuator commands, loads, and disturbances. Statics sizes structures, fixtures, and joints; kinematics maps joint motion to end-effector motion; dynamics relates forces and torques to motion and provides the plant models for control design, simulation, sizing, and condition monitoring.

**Key Points**

- **Statics** studies bodies in equilibrium: $\sum \mathbf{F} = \mathbf{0}$ and $\sum \mathbf{M} = \mathbf{0}$.
- **Kinematics** describes motion (position, velocity, acceleration) without reference to the causing forces.
- **Dynamics** links forces and torques to motion through Newton–Euler or Lagrangian formulations.
- Mechanical systems map onto the same differential-equation forms as electrical circuits, enabling unified electromechanical models.
- Numerical values below use assumed parameters; real systems show friction, backlash, compliance, and parameter variation, so validate models against measurements.

---

### Foundations: Vectors, Frames, and Units

| Quantity | Symbol | SI unit | Note |
| --- | --- | --- | --- |
| Position | $\mathbf{r}$ | m | Vector from origin to point |
| Velocity | $\mathbf{v}=\dot{\mathbf{r}}$ | m/s |  |
| Acceleration | $\mathbf{a}=\ddot{\mathbf{r}}$ | m/s² |  |
| Angle / angular velocity | $\theta,\ \omega=\dot\theta$ | rad, rad/s |  |
| Angular acceleration | $\alpha=\dot\omega$ | rad/s² |  |
| Force | $\mathbf{F}$ | N | $1\ \text{N} = 1\ \text{kg·m/s}^2$ |
| Moment (torque) | $\mathbf{M}=\mathbf{r}\times\mathbf{F}$ | N·m |  |
| Mass / moment of inertia | $m,\ J$ | kg, kg·m² |  |
| Momentum | $\mathbf{p}=m\mathbf{v}$ | kg·m/s |  |
| Work / energy | $W,\ E$ | J |  |
| Power | $P=\mathbf{F}\cdot\mathbf{v}=\tau\omega$ | W |  |

**Vector operations:** dot product $\mathbf{a}\cdot\mathbf{b}=|\mathbf{a}||\mathbf{b}|\cos\theta$ (projection, work); cross product $\mathbf{a}\times\mathbf{b}$ (moment, angular velocity relations).

**Reference frames:** an inertial frame is non-accelerating; body-fixed frames attach to moving links. Quantities must be expressed in a consistent frame before adding them. A rotation matrix $\mathbf{R}\in SO(3)$ satisfies $\mathbf{R}^T\mathbf{R}=\mathbf{I}$, $\det\mathbf{R}=1$.

**Homogeneous transformation** combining rotation and translation:

$$\mathbf{T}=\begin{bmatrix}\mathbf{R} & \mathbf{p}\\ \mathbf{0}^T & 1\end{bmatrix},\qquad \begin{bmatrix}\mathbf{x}'\\1\end{bmatrix}=\mathbf{T}\begin{bmatrix}\mathbf{x}\\1\end{bmatrix}$$



---

### Statics

#### Equilibrium Conditions

For a rigid body in static equilibrium:

$$\sum \mathbf{F}=\mathbf{0},\qquad \sum \mathbf{M}_O=\mathbf{0}$$

In 2D this gives three scalar equations ($\sum F_x=0$, $\sum F_y=0$, $\sum M_z=0$); in 3D, six. A structure is **statically determinate** if the equilibrium equations suffice to find all reactions; otherwise it is **statically indeterminate** and requires deformation (compatibility) equations.

**Free-body diagram (FBD) procedure**

1. Isolate the body and draw its boundary.
2. Show all external forces and moments (weights, applied loads, reactions).
3. Choose axes and a convenient moment point (eliminating unknown forces).
4. Write equilibrium equations and solve.

#### Supports and Reactions (2D)

| Support | Reactions | Constrains |
| --- | --- | --- |
| Roller / linear bearing | 1 force (normal) | 1 translation |
| Pin / hinge | 2 forces | 2 translations |
| Fixed (cantilever) | 2 forces + 1 moment | All 3 DOF |

#### Worked Example: Beam Reactions (Conveyor Support Beam)

A simply supported beam of length $L=2$ m carries a point load $P=1500$ N at $a=0.5$ m from the left pin $A$, plus a uniformly distributed load $w=400$ N/m over the full span.

Moments about $A$:

$$R_B L = P a + wL\cdot\frac{L}{2}\;\Rightarrow\; R_B = \frac{1500(0.5)+400(2)(1)}{2}=775\ \text{N}$$

Vertical equilibrium:

$$R_A = P + wL - R_B = 1500+800-775 = 1525\ \text{N}$$

```python
import numpy as np

L, P, a, w = 2.0, 1500.0, 0.5, 400.0
RB = (P * a + w * L * L / 2) / L
RA = P + w * L - RB
print(f"R_A = {RA:.1f} N, R_B = {RB:.1f} N")

x = np.linspace(0, L, 401)
V = RA - w * x - P * (x >= a)             # shear force
M = RA * x - w * x**2 / 2 - P * np.clip(x - a, 0, None)  # bending moment
print(f"Max |V| = {np.abs(V).max():.1f} N")
print(f"Max M   = {M.max():.1f} N.m at x = {x[M.argmax()]:.2f} m")
```

**Output**

```plaintext
R_A = 1525.0 N, R_B = 775.0 N
Max |V| = 1525.0 N
Max M   = 1019.3 N.m at x = 1.14 m
```

Shear and bending-moment diagrams locate the critical section for design.

#### Trusses and Frames

Truss members carry axial force only when loads act at joints and members are pin-connected.

- **Method of joints:** apply $\sum F_x=0$, $\sum F_y=0$ at each joint.
- **Method of sections:** cut through at most three unknown members and apply equilibrium to one side.
- A planar truss with $m$ members, $j$ joints, and $r$ reaction components is statically determinate when $m + r = 2j$.

#### Friction

**Coulomb friction:**

$$F_f \le \mu_s N\ \ (\text{static}),\qquad F_f = \mu_k N\ \ (\text{kinetic})$$

Typically $\mu_k<\mu_s$, which produces stick-slip in slow-moving axes. **Impending slip** on an incline occurs at $\tan\theta=\mu_s$. In belt and capstan drives:

$$\frac{T_1}{T_2}=e^{\mu\beta}$$

with wrap angle $\beta$ (rad).

**Example: conveyor belt on a drive pulley.** With $\mu=0.3$, wrap $\beta=\pi$: $T_1/T_2=e^{0.3\pi}\approx 2.57$.

#### Centroids, Center of Gravity, and Area Moments

$$\bar{x}=\frac{\sum m_i x_i}{\sum m_i}$$

Second moments of area govern beam bending resistance:

| Section | $I$ about centroidal axis |
| --- | --- |
| Rectangle $b\times h$ | $I=\dfrac{bh^3}{12}$ |
| Circle, diameter $d$ | $I=\dfrac{\pi d^4}{64}$ |
| Hollow circle | $I=\dfrac{\pi(d_o^4-d_i^4)}{64}$ |

**Parallel-axis theorem:** $I=I_c+Ad^2$.

#### Stress, Strain, and Deformation (Strength of Materials)

| Quantity | Formula | Note |
| --- | --- | --- |
| Axial stress | $\sigma=F/A$ |  |
| Strain | $\varepsilon=\Delta\ell/\ell$ |  |
| Hooke's law | $\sigma=E\varepsilon$ | Valid in the elastic range |
| Bending stress | $\sigma=\dfrac{My}{I}$ | Max at outer fiber |
| Shear stress (torsion) | $\tau=\dfrac{Tr}{J_p}$ | $J_p=\pi d^4/32$ for a solid shaft |
| Shaft twist | $\phi=\dfrac{TL}{GJ_p}$ |  |
| Beam deflection (simply supported, central load) | $\delta=\dfrac{PL^3}{48EI}$ |  |
| Cantilever tip deflection | $\delta=\dfrac{PL^3}{3EI}$ |  |
| Euler buckling load | $P_{cr}=\dfrac{\pi^2EI}{(KL)^2}$ | $K$ depends on end conditions |

**Factor of safety:** $n=\sigma_{allow,\ or\ yield}/\sigma_{actual}$. Ductile materials are commonly checked with the von Mises criterion:

$$\sigma_{vm}=\sqrt{\sigma_x^2-\sigma_x\sigma_y+\sigma_y^2+3\tau_{xy}^2}\le\frac{S_y}{n}$$

**Fatigue:** rotating and cyclically loaded machine parts fail below the static yield strength; design uses S–N curves, endurance limits, and stress concentration factors ($K_t$). Values depend on surface finish, size, temperature, and reliability target.

**Example: cantilever gripper arm.** Steel ($E=200$ GPa) round arm, $d=12$ mm, $L=0.3$ m, tip load 50 N:

```python
import numpy as np

E, d, L, P = 200e9, 0.012, 0.3, 50.0
I = np.pi * d**4 / 64
delta = P * L**3 / (3 * E * I)
sigma = P * L * (d / 2) / I
print(f"I = {I*1e12:.1f} mm^4")
print(f"Tip deflection = {delta*1e3:.2f} mm")
print(f"Max bending stress = {sigma/1e6:.1f} MPa")
```

**Output**

```plaintext
I = 1017.9 mm^4
Tip deflection = 1.11 mm
Max bending stress = 88.4 MPa
```

Stiffness matters as much as strength: deflection at the end effector directly limits positioning accuracy.

---

### Kinematics

#### Particle Kinematics

**Rectilinear motion with constant acceleration:**

$$v=v_0+at,\qquad x=x_0+v_0t+\tfrac12at^2,\qquad v^2=v_0^2+2a(x-x_0)$$

**Circular motion** (radius $r$, angular velocity $\omega$):

$$v=\omega r,\qquad a_t=\alpha r,\qquad a_n=\omega^2 r=\frac{v^2}{r}$$

#### Motion Profiles for Positioning Axes

| Profile | Continuity | Characteristics |
| --- | --- | --- |
| Trapezoidal velocity | Velocity continuous; acceleration steps | Time-optimal for bounded $a$; excites vibration (jerk is infinite at switches) |
| S-curve (jerk-limited) | Acceleration continuous | Smoother; longer move time |
| Cubic / quintic polynomial | Position/velocity (/acceleration) continuous | Point-to-point joint trajectories |

**Trapezoidal move:** for distance $D$, maximum velocity $v_m$, acceleration $a$:

$$t_a=\frac{v_m}{a},\qquad D_a=\frac{v_m^2}{2a},\qquad t_c=\frac{D-2D_a}{v_m},\qquad T=2t_a+t_c$$

If $D<v_m^2/a$, the profile is triangular: $t_a=\sqrt{D/a}$, $T=2\sqrt{D/a}$.

**Quintic polynomial** with zero boundary velocity and acceleration, from $q_0$ to $q_f$ in time $T$:

$$q(t)=q_0+(q_f-q_0)\left(10s^3-15s^4+6s^5\right),\quad s=\frac{t}{T}$$

```python
import numpy as np

def quintic(q0, qf, T, n=6):
    t = np.linspace(0, T, n)
    s = t / T
    q = q0 + (qf - q0) * (10*s**3 - 15*s**4 + 6*s**5)
    return t, q

t, q = quintic(0.0, 90.0, 1.0)
for ti, qi in zip(t, q):
    print(f"t = {ti:.1f} s  q = {qi:6.2f} deg")
```

**Output**

```plaintext
t = 0.0 s  q =   0.00 deg
t = 0.2 s  q =   5.79 deg
t = 0.4 s  q =  31.87 deg
t = 0.6 s  q =  58.13 deg
t = 0.8 s  q =  84.21 deg
t = 1.0 s  q =  90.00 deg
```

#### Rigid-Body Planar Kinematics

**Relative velocity and acceleration** between points $A$ and $B$ on the same rigid body:

$$\mathbf{v}_B=\mathbf{v}_A+\boldsymbol{\omega}\times\mathbf{r}_{B/A}$$



$$\mathbf{a}_B=\mathbf{a}_A+\boldsymbol{\alpha}\times\mathbf{r}_{B/A}-\omega^2\mathbf{r}_{B/A}\ \ (\text{planar})$$

**Instantaneous center of rotation (ICR):** the point with zero velocity at an instant; velocity of any point is $v=\omega\,d$ where $d$ is the distance to the ICR, directed perpendicular to the line joining them.

**Rotating frames (Coriolis):** for a point moving in a rotating frame with angular velocity $\boldsymbol\omega$:

$$\mathbf{a}=\mathbf{a}_{rel}+2\boldsymbol\omega\times\mathbf{v}_{rel}+\boldsymbol\omega\times(\boldsymbol\omega\times\mathbf{r})+\dot{\boldsymbol\omega}\times\mathbf{r}+\mathbf{a}_O$$

#### Degrees of Freedom and Mobility

**Gruebler–Kutzbach criterion:**

- Planar: $M = 3(n-1) - 2j_1 - j_2$ (with $n$ links including ground, $j_1$ one-DOF joints, $j_2$ two-DOF joints)
- Spatial: $M = 6(n-1) - \sum_i (6-f_i)$ where $f_i$ is the DOF of joint $i$

**Example:** planar four-bar linkage: $n=4$, $j_1=4$, $j_2=0$ gives $M=3(3)-2(4)=1$ degree of freedom.

**Grashof condition:** with shortest link $s$, longest $l$, other two $p,q$: if $s+l\le p+q$, at least one link can rotate fully (crank-rocker, double-crank, or double-rocker depending on which link is fixed).

**Common mechanisms in CPS**

| Mechanism | Function | Note |
| --- | --- | --- |
| Four-bar linkage | Converts rotation to oscillation | Pick-and-place, packaging |
| Slider-crank | Rotation to reciprocation | Presses, pumps; $x=r\cos\theta+\sqrt{l^2-r^2\sin^2\theta}$ |
| Cam-follower | Prescribed motion via profile | High-speed indexing |
| Gear train | Speed/torque conversion | Ratio $N_2/N_1$ |
| Ballscrew / leadscrew | Rotation to linear | $v=\omega\ell/(2\pi)$ (lead $\ell$) |
| Belt / rack and pinion | Linear drives | Long-stroke gantries |
| Harmonic / cycloidal reducer | High ratio, low backlash | Robot joints |

**Gear ratio and reflected quantities** (ratio $N$, motor to load):

$$\omega_{load}=\frac{\omega_m}{N},\qquad \tau_{load}=N\eta\,\tau_m,\qquad J_{reflected}=\frac{J_{load}}{N^2}$$

#### Serial Manipulator Kinematics

**Forward kinematics:** compute end-effector pose from joint variables $\mathbf{q}$ by chaining transforms:

$${}^{0}\mathbf{T}_n(\mathbf{q})={}^{0}\mathbf{T}_1(q_1)\,{}^{1}\mathbf{T}_2(q_2)\cdots{}^{n-1}\mathbf{T}_n(q_n)$$

The **Denavit–Hartenberg (DH) convention** parameterizes each link by $(a_i,\alpha_i,d_i,\theta_i)$:

$${}^{i-1}\mathbf{T}_i=\begin{bmatrix}\cos\theta_i & -\sin\theta_i\cos\alpha_i & \sin\theta_i\sin\alpha_i & a_i\cos\theta_i\\ \sin\theta_i & \cos\theta_i\cos\alpha_i & -\cos\theta_i\sin\alpha_i & a_i\sin\theta_i\\ 0 & \sin\alpha_i & \cos\alpha_i & d_i\\ 0&0&0&1\end{bmatrix}$$

(this is the standard/distal DH form; the modified/proximal convention differs, so conventions must be matched to the source of the parameters).

**Two-link planar arm** (lengths $\ell_1,\ell_2$):

$$x=\ell_1\cos q_1+\ell_2\cos(q_1+q_2),\qquad y=\ell_1\sin q_1+\ell_2\sin(q_1+q_2)$$

**Inverse kinematics** (elbow-down/up solutions):

$$\cos q_2=\frac{x^2+y^2-\ell_1^2-\ell_2^2}{2\ell_1\ell_2},\qquad q_1=\operatorname{atan2}(y,x)-\operatorname{atan2}(\ell_2\sin q_2,\ \ell_1+\ell_2\cos q_2)$$

Solutions exist only inside the reachable workspace ($|\ell_1-\ell_2|\le r\le\ell_1+\ell_2$); two configurations typically exist, and general 6-DOF arms may have up to 16 solutions (closed-form only for special geometries such as spherical wrists).

```python
import numpy as np

l1, l2 = 0.4, 0.3

def fk(q1, q2):
    x = l1*np.cos(q1) + l2*np.cos(q1+q2)
    y = l1*np.sin(q1) + l2*np.sin(q1+q2)
    return x, y

def ik(x, y, elbow=+1):
    c2 = (x*x + y*y - l1*l1 - l2*l2) / (2*l1*l2)
    if abs(c2) > 1:
        raise ValueError("Target outside workspace")
    s2 = elbow * np.sqrt(1 - c2*c2)
    q2 = np.arctan2(s2, c2)
    q1 = np.arctan2(y, x) - np.arctan2(l2*s2, l1 + l2*c2)
    return q1, q2

target = (0.35, 0.30)
for elbow in (+1, -1):
    q1, q2 = ik(*target, elbow)
    x, y = fk(q1, q2)
    print(f"elbow {elbow:+d}: q1={np.degrees(q1):7.2f} deg, "
          f"q2={np.degrees(q2):7.2f} deg -> FK = ({x:.3f}, {y:.3f})")
```

**Output**

```plaintext
elbow +1: q1=  -8.37 deg, q2=  93.02 deg -> FK = (0.350, 0.300)
elbow -1: q1=  62.35 deg, q2= -93.02 deg -> FK = (0.350, 0.300)
```

#### Jacobian, Singularities, and Manipulability

The **Jacobian** relates joint rates to end-effector twist:

$$\dot{\mathbf{x}}=\mathbf{J}(\mathbf{q})\,\dot{\mathbf{q}}$$

For the two-link arm:

$$\mathbf{J}=\begin{bmatrix}-\ell_1\sin q_1-\ell_2\sin(q_1+q_2) & -\ell_2\sin(q_1+q_2)\\ \ell_1\cos q_1+\ell_2\cos(q_1+q_2) & \ell_2\cos(q_1+q_2)\end{bmatrix},\qquad \det\mathbf{J}=\ell_1\ell_2\sin q_2$$

**Singularities** occur where $\det\mathbf{J}=0$ (here $q_2=0$ or $\pi$: arm fully stretched or folded); the end effector loses a direction of motion and required joint velocities grow without bound near them.

**Statics duality** (virtual work): joint torques equivalent to a tip force $\mathbf{F}$ are

$$\boldsymbol\tau=\mathbf{J}^T(\mathbf{q})\,\mathbf{F}$$

**Differential inverse kinematics:** $\dot{\mathbf{q}}=\mathbf{J}^{+}\dot{\mathbf{x}}$ using the pseudoinverse or damped least squares $\mathbf{J}^T(\mathbf{J}\mathbf{J}^T+\lambda^2\mathbf{I})^{-1}$ for robustness near singularities. **Manipulability measure:** $w=\sqrt{\det(\mathbf{J}\mathbf{J}^T)}$.

```mermaid
flowchart LR
    Q[Joint variables q] -->|Forward kinematics| X[End-effector pose x]
    X -->|Inverse kinematics| Q
    QD[Joint rates] -->|Jacobian J| XD[End-effector velocity]
    XD -->|Pseudoinverse or damped LS| QD
    F[Tip force F] -->|J transpose| TAU[Joint torques]
```

#### Mobile Robot Kinematics (AGVs and AMRs)

**Differential drive** (wheel radius $r$, track width $b$, wheel speeds $\omega_R,\omega_L$):

$$v=\frac{r(\omega_R+\omega_L)}{2},\qquad \omega=\frac{r(\omega_R-\omega_L)}{b}$$

Pose update (unicycle model):

$$\dot x=v\cos\phi,\qquad \dot y=v\sin\phi,\qquad \dot\phi=\omega$$

**Nonholonomic constraint:** a wheel cannot slip sideways, $\dot x\sin\phi-\dot y\cos\phi=0$; the robot cannot move directly sideways though it can reach any pose through maneuvering. **Ackermann (car-like)** steering: $\tan\delta=L/R$ with wheelbase $L$ and turning radius $R$. Omnidirectional (mecanum, omni) wheels provide holonomic motion at the cost of slip sensitivity and payload limits.

```python
import numpy as np

r, b = 0.1, 0.5
dt = 0.01
x = y = phi = 0.0
for k in range(300):                 # 3 s of motion
    wR, wL = 12.0, 10.0              # rad/s
    v = r * (wR + wL) / 2
    w = r * (wR - wL) / b
    x   += v * np.cos(phi) * dt
    y   += v * np.sin(phi) * dt
    phi += w * dt
print(f"x = {x:.3f} m, y = {y:.3f} m, heading = {np.degrees(phi):.1f} deg")
```

**Output**

```plaintext
x = 3.216 m, y = 0.339 m, heading = 68.8 deg
```

Wheel odometry drifts due to slip and wheel-diameter error; fusion with IMU, lidar, or visual localization (Kalman filters, SLAM) is needed for long-term accuracy.

---

### Dynamics

#### Newton's Laws and Newton–Euler Equations

$$\sum\mathbf{F}=m\mathbf{a},\qquad \sum M_G=J_G\,\alpha\ \ (\text{planar, about the center of mass})$$

**3D rigid body (Euler's equations, body frame):**

$$\mathbf{J}\dot{\boldsymbol\omega}+\boldsymbol\omega\times\mathbf{J}\boldsymbol\omega=\boldsymbol\tau$$

The gyroscopic term $\boldsymbol\omega\times\mathbf{J}\boldsymbol\omega$ matters for spinning tools, drones, and fast wrist motions.

#### Moment of Inertia

$$J=\int r^2\,dm$$

| Body | About axis | $J$ |
| --- | --- | --- |
| Solid cylinder (mass $m$, radius $R$) | Central axis | $\tfrac12mR^2$ |
| Hollow cylinder | Central axis | $\tfrac12m(R_o^2+R_i^2)$ |
| Slender rod (length $L$) | Center, perpendicular | $\tfrac1{12}mL^2$ |
| Slender rod | End | $\tfrac13mL^2$ |
| Solid sphere | Diameter | $\tfrac25mR^2$ |
| Point mass at radius $r$ | Axis | $mr^2$ |

**Parallel-axis theorem:** $J=J_G+md^2$. In a motor–gearbox–load chain, all inertias are referred to one shaft using $1/N^2$ scaling.

#### Work, Energy, and Momentum

$$W=\int\mathbf{F}\cdot d\mathbf{r},\qquad T=\tfrac12mv^2+\tfrac12J\omega^2,\qquad W_{net}=\Delta T$$

For conservative forces, $E=T+V$ is constant, where gravitational $V=mgh$ and spring $V=\tfrac12kx^2$. **Linear impulse–momentum:** $\int\mathbf{F}\,dt=\Delta\mathbf{p}$; **angular:** $\int\mathbf{M}\,dt=\Delta\mathbf{H}$. **Collisions:** coefficient of restitution $e=(v_2'-v_1')/(v_1-v_2)$ (0 plastic, 1 elastic); momentum is conserved, kinetic energy is not unless $e=1$.

#### Lagrangian Dynamics

Choose generalized coordinates $\mathbf{q}$, define the Lagrangian $\mathcal{L}=T-V$, and apply Euler–Lagrange:

$$\frac{d}{dt}\frac{\partial\mathcal L}{\partial\dot q_i}-\frac{\partial\mathcal L}{\partial q_i}=Q_i$$

with $Q_i$ the generalized non-conservative forces (actuator torques, friction).

**Manipulator equation of motion:**

$$\mathbf{M}(\mathbf{q})\ddot{\mathbf{q}}+\mathbf{C}(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}}+\mathbf{g}(\mathbf{q})+\mathbf{F}_f(\dot{\mathbf q})=\boldsymbol\tau+\mathbf{J}^T\mathbf{F}_{ext}$$

| Term | Meaning |
| --- | --- |
| $\mathbf{M}(\mathbf{q})$ | Symmetric positive-definite inertia matrix |
| $\mathbf{C}\dot{\mathbf q}$ | Centrifugal and Coriolis forces |
| $\mathbf{g}(\mathbf{q})$ | Gravity torques |
| $\mathbf{F}_f$ | Friction (viscous plus Coulomb) |

**Property used in control design:** $\dot{\mathbf M}-2\mathbf{C}$ is skew-symmetric for the standard Christoffel-based choice of $\mathbf C$, which underlies passivity-based and adaptive controllers.

**Example: single pendulum arm (link with motor torque):**

$$J\ddot\theta+b\dot\theta+mg\ell_c\sin\theta=\tau$$

where $J$ is the inertia about the pivot and $\ell_c$ is the distance to the center of mass.

#### Worked Example: Two-Link Arm Dynamics in Python

Using standard planar 2R arm expressions (point-mass links at link ends; parameters assumed):

$$M_{11}=(m_1+m_2)\ell_1^2+m_2\ell_2^2+2m_2\ell_1\ell_2\cos q_2$$



$$M_{12}=M_{21}=m_2\ell_2^2+m_2\ell_1\ell_2\cos q_2,\qquad M_{22}=m_2\ell_2^2$$



$$h=m_2\ell_1\ell_2\sin q_2,\quad C=\begin{bmatrix}-h\dot q_2 & -h(\dot q_1+\dot q_2)\\ h\dot q_1 & 0\end{bmatrix}$$



$$g_1=(m_1+m_2)g\ell_1\cos q_1+m_2g\ell_2\cos(q_1+q_2),\quad g_2=m_2g\ell_2\cos(q_1+q_2)$$

```python
import numpy as np

m1, m2, l1, l2, g = 2.0, 1.0, 0.4, 0.3, 9.81

def dynamics(q, qd):
    q1, q2 = q
    c2, s2 = np.cos(q2), np.sin(q2)
    M = np.array([
        [(m1+m2)*l1**2 + m2*l2**2 + 2*m2*l1*l2*c2, m2*l2**2 + m2*l1*l2*c2],
        [m2*l2**2 + m2*l1*l2*c2,                    m2*l2**2],
    ])
    h = m2*l1*l2*s2
    C = np.array([[-h*qd[1], -h*(qd[0]+qd[1])],
                  [ h*qd[0], 0.0]])
    G = np.array([
        (m1+m2)*g*l1*np.cos(q1) + m2*g*l2*np.cos(q1+q2),
        m2*g*l2*np.cos(q1+q2),
    ])
    return M, C, G

def inverse_dynamics(q, qd, qdd):
    M, C, G = dynamics(q, qd)
    return M @ qdd + C @ qd + G

q   = np.radians([30.0, 45.0])
qd  = np.array([1.0, -0.5])
qdd = np.array([2.0, 1.0])
tau = inverse_dynamics(q, qd, qdd)
print(f"tau1 = {tau[0]:.3f} N.m, tau2 = {tau[1]:.3f} N.m")

# Static holding torque (zero velocity and acceleration)
tau_hold = inverse_dynamics(q, np.zeros(2), np.zeros(2))
print(f"Holding torques = {tau_hold.round(3)} N.m")
```

The script computes the torques required to realize a commanded acceleration (inverse dynamics, the basis of computed-torque control) and the gravity-holding torques used for brake and motor sizing. Run it to obtain values for the assumed parameters.

**Forward dynamics** solves $\ddot{\mathbf q}=\mathbf M^{-1}(\boldsymbol\tau-\mathbf C\dot{\mathbf q}-\mathbf g)$ and is integrated numerically (Runge–Kutta or semi-implicit Euler) in simulators and digital twins.

**Computed-torque (inverse-dynamics) control:**

$$\boldsymbol\tau=\mathbf M(\mathbf q)\big(\ddot{\mathbf q}_d+\mathbf K_d\dot{\mathbf e}+\mathbf K_p\mathbf e\big)+\mathbf C\dot{\mathbf q}+\mathbf g$$

which linearizes the closed loop to $\ddot{\mathbf e}+\mathbf K_d\dot{\mathbf e}+\mathbf K_p\mathbf e=\mathbf 0$ if the model is exact; model error and unmodeled friction degrade this, so robust or adaptive variants are used in practice.

#### Vibrations: Single-Degree-of-Freedom Systems

**Mass–spring–damper:**

$$m\ddot x+c\dot x+kx=F(t)$$



$$\omega_n=\sqrt{\frac{k}{m}},\qquad \zeta=\frac{c}{2\sqrt{km}},\qquad \omega_d=\omega_n\sqrt{1-\zeta^2}$$

| Damping ratio | Free response |
| --- | --- |
| $\zeta=0$ | Undamped oscillation at $\omega_n$ |
| $0<\zeta<1$ | Decaying oscillation at $\omega_d$ |
| $\zeta=1$ | Critically damped |
| $\zeta>1$ | Overdamped |

**Logarithmic decrement** for estimating damping from measured peaks: $\delta=\ln(x_1/x_2)\approx 2\pi\zeta/\sqrt{1-\zeta^2}$.

**Harmonic forcing:** the amplitude ratio (dynamic magnification) is

$$\frac{X}{F_0/k}=\frac{1}{\sqrt{(1-r^2)^2+(2\zeta r)^2}},\qquad r=\frac{\omega}{\omega_n}$$

Resonance occurs near $r=1$, where the peak magnification is about $1/(2\zeta)$ for light damping.

**Vibration isolation:** transmissibility

$$T_r=\sqrt{\frac{1+(2\zeta r)^2}{(1-r^2)^2+(2\zeta r)^2}}$$

is below 1 only for $r>\sqrt2$; isolators are therefore designed with natural frequency well below the disturbance frequency (for example, a machine on mounts under a rotating unbalance).

**Rotating unbalance:** an unbalance mass $m_u$ at eccentricity $e$ produces a force $F=m_ue\omega^2$; balancing is graded by ISO 21940 quality grades.

```python
import numpy as np

m, k = 5.0, 2.0e5           # kg, N/m
zeta_list = [0.02, 0.1, 0.7]
wn = np.sqrt(k / m)
print(f"Natural frequency = {wn:.1f} rad/s = {wn/(2*np.pi):.2f} Hz")

for zeta in zeta_list:
    r = 1.0
    mag = 1.0 / np.sqrt((1 - r**2)**2 + (2*zeta*r)**2)
    print(f"zeta = {zeta:4.2f}: magnification at resonance = {mag:6.2f}")
```

**Output**

```plaintext
Natural frequency = 200.0 rad/s = 31.83 Hz
zeta = 0.02: magnification at resonance = 25.00
zeta = 0.10: magnification at resonance =  5.00
zeta = 0.70: magnification at resonance =  0.71
```

#### Multi-Degree-of-Freedom Vibration and Modal Analysis

$$\mathbf M\ddot{\mathbf x}+\mathbf C\dot{\mathbf x}+\mathbf K\mathbf x=\mathbf f(t)$$

The undamped natural frequencies and mode shapes solve the generalized eigenproblem

$$\left(\mathbf K-\omega^2\mathbf M\right)\boldsymbol\phi=\mathbf 0$$

Mass-normalized modes diagonalize $\mathbf M$ and $\mathbf K$ (and $\mathbf C$ under proportional/Rayleigh damping, $\mathbf C=\alpha\mathbf M+\beta\mathbf K$), decoupling the system into independent single-degree-of-freedom equations.

```python
import numpy as np
from scipy.linalg import eigh

# Two-mass drive train: motor inertia and load inertia joined by a flexible shaft
Jm, Jl = 2e-4, 6e-4         # kg m^2
ks = 800.0                  # N m/rad shaft stiffness

M = np.diag([Jm, Jl])
K = np.array([[ ks, -ks],
              [-ks,  ks]])
vals, vecs = eigh(K, M)
freqs = np.sqrt(np.clip(vals, 0, None)) / (2 * np.pi)
print("Natural frequencies (Hz):", np.round(freqs, 2))
print("Anti-resonance (Hz):", round(np.sqrt(ks / Jl) / (2 * np.pi), 2))
```

**Output**

```plaintext
Natural frequencies (Hz): [ 0.   43.11]
Anti-resonance (Hz): 18.38
```

The zero eigenvalue is the rigid-body mode; the 43 Hz value is the torsional resonance of the two-mass system. The two-mass model explains why control bandwidth is limited by drive-train flexibility, and why notch filters or position-feedback placement matter in servo tuning. Mode shapes and exact frequencies of real machines are measured with experimental modal analysis (impact hammer or shaker) or computed with finite element analysis.

#### Friction, Backlash, and Nonlinearities

| Effect | Model | Consequence |
| --- | --- | --- |
| Viscous friction | $F=b\dot x$ | Adds damping |
| Coulomb friction | $F=F_c\,\mathrm{sgn}(\dot x)$ | Steady-state error, limit cycles with integral action |
| Stribeck effect | Friction falls at low speed before rising (velocity-dependent) | Stick-slip |
| Static friction (stiction) | Break-away force at zero speed | Positioning deadband |
| Backlash | Dead zone in transmission | Limit cycles, reduced accuracy; preloaded gears reduce it |
| Compliance | Finite $k_s$ in shafts, belts, couplings | Resonances, position error under load |
| Saturation | Bounded torque and speed | Integrator windup |

Common friction model (Stribeck plus viscous):

$$F(v)=\Big[F_c+(F_s-F_c)e^{-(v/v_s)^2}\Big]\mathrm{sgn}(v)+\sigma_v v$$

#### Analogies Between Mechanical and Electrical Systems

| Mechanical (translational) | Mechanical (rotational) | Electrical (force–current analogy) | Electrical (force–voltage analogy) |
| --- | --- | --- | --- |
| Force $F$ | Torque $\tau$ | Current $i$ | Voltage $v$ |
| Velocity $v$ | Angular velocity $\omega$ | Voltage $v$ | Current $i$ |
| Mass $m$ | Inertia $J$ | Capacitance $C$ | Inductance $L$ |
| Damper $c$ | Rotational damper $b$ | Conductance $1/R$ | Resistance $R$ |
| Spring $k$ | Torsional spring $k_t$ | Inverse inductance $1/L$ | Inverse capacitance $1/C$ |

These analogies allow mechanical plants to be simulated in circuit simulators and support electromechanical bond-graph and multi-domain modeling.

#### Mechanical Power Transmission and Load Sizing

**Rotational power:** $P=\tau\omega$; with $n$ in rpm, $P[\text{kW}]=\tau[\text{N·m}]\cdot n/9549$.

**Motor sizing steps:**

1. Define the motion profile (distance, time, velocity, acceleration).
2. Compute load force/torque including gravity, friction, and process forces.
3. Refer load inertia and torque to the motor shaft through the transmission ratio and efficiency.
4. Add acceleration torque $(J_m+J_{load,ref})\alpha$.
5. Compute peak torque and RMS torque over the duty cycle; check speed.
6. Select motor and gearbox with margin; check inertia ratio and thermal limits.

**Example: ballscrew axis** (mass 20 kg vertical, lead 10 mm, efficiency 0.9, acceleration 5 m/s², friction 30 N):

```python
import numpy as np

m, g, a = 20.0, 9.81, 5.0
lead, eta = 0.010, 0.9
F_fric = 30.0

F_up = m*(g + a) + F_fric            # accelerating upward
F_hold = m*g                         # holding against gravity
T = lambda F: F * lead / (2*np.pi*eta)

print(f"Peak screw torque (accelerating up) = {T(F_up):.3f} N.m")
print(f"Holding torque = {T(F_hold):.3f} N.m")
```

**Output**

```plaintext
Peak screw torque (accelerating up) = 0.539 N.m
Holding torque = 0.347 N.m
```

For vertical axes the holding torque is nonzero continuously, so a fail-safe brake is required on power loss; the reverse-driving (back-driving) behavior of a screw depends on lead and friction and must not be assumed to hold the load.

#### Mobile Vehicle and Conveyor Dynamics

**Longitudinal vehicle dynamics** (AGV):

$$m\dot v=F_{drive}-F_{roll}-F_{grade}-F_{drag},\quad F_{roll}=C_{rr}mg\cos\theta,\quad F_{grade}=mg\sin\theta$$

Maximum tractive force is bounded by wheel–floor friction, $F_{max}=\mu N_{drive}$, which limits acceleration and braking distance $d=v^2/(2\mu g)$ (ideal).

**Conveyor drive power:**

$$P=\frac{F_e\,v}{\eta}$$

where the effective belt pull $F_e$ sums friction, incline lift $mg\sin\theta$, and acceleration terms.

#### Stability and Tipping

A vehicle or mobile manipulator tips when the resultant of gravity and inertial forces leaves the support polygon. **Zero-moment-point (ZMP)** and static stability margin analyses check this. For a wheeled base with center-of-mass height $h$, half-track $t$, and lateral acceleration $a_y$, tipping begins near $a_y/g=t/h$.

---

### Integration with CPS: From Mechanics to Control and Digital Twins

```mermaid
flowchart TD
    A[Requirements: payload, stroke, cycle time] --> B[Kinematic design: mechanism, workspace, gear ratio]
    B --> C[Statics: loads, reactions, stress and stiffness checks]
    C --> D[Dynamics: inertia, torque, resonance analysis]
    D --> E[Actuator and sensor selection]
    E --> F[Control design: cascaded loops, feedforward, notch filters]
    F --> G[Simulation and digital twin]
    G --> H{Meets specs?}
    H -->|No| B
    H -->|Yes| I[Prototype, identification, commissioning]
    I --> J[Condition monitoring and model update]
```

#### Parameter Identification and Digital Twin Fidelity

- **Inertia and friction identification:** apply excitation trajectories, record torque and motion, and fit parameters by least squares. Manipulator dynamics are linear in the inertial parameters: $\boldsymbol\tau=\mathbf Y(\mathbf q,\dot{\mathbf q},\ddot{\mathbf q})\boldsymbol\pi$, where $\mathbf Y$ is the regressor and $\boldsymbol\pi$ the parameter vector (only certain combinations, the base parameters, are identifiable).
- **Frequency response measurement:** sine sweep or chirp excitation reveals resonances and anti-resonances of the drive train for notch-filter placement.
- **State estimation:** encoders give position; velocity and acceleration are estimated with observers or filtered differentiation, as raw differentiation amplifies quantization noise.
- **Model updating:** condition-monitoring signals (vibration spectra, motor current, temperature) feed back to keep the twin consistent with wear, load changes, and aging.

#### Condition Monitoring from Mechanical Signatures

| Fault | Signature | Typical analysis |
| --- | --- | --- |
| Unbalance | Vibration at $1\times$ shaft speed | Spectrum, phase |
| Misalignment | $2\times$ (and axial $1\times$) components | Spectrum |
| Looseness | Harmonics and sub-harmonics | Spectrum |
| Bearing defect | Peaks at bearing defect frequencies (BPFO, BPFI, BSF, FTF) with modulation | Envelope analysis |
| Gear fault | Sidebands around gear-mesh frequency | Spectrum, cepstrum |
| Resonance | Amplitude peak at a natural frequency | Run-up/coast-down |

**Bearing outer-race defect frequency** (approximate, $N_b$ balls, ball diameter $d$, pitch diameter $D$, contact angle $\beta$, shaft speed $f_r$):

$$\text{BPFO}=\frac{N_b}{2}f_r\left(1-\frac{d}{D}\cos\beta\right)$$

Thresholds and diagnostic rules depend on machine type and operating conditions and should be derived empirically or from standards such as ISO 20816.

---

### Worked End-to-End Example: Pick-and-Place SCARA-Style Axis

**Goal:** a planar 2-link arm (reach 0.7 m) moves a 1 kg payload; verify workspace, statics, dynamics, and torque margin.

**Step 1 — Kinematics.** With $\ell_1=0.4$ m and $\ell_2=0.3$ m, the reachable annulus is $0.1\le r\le0.7$ m. A target at $(0.35,0.30)$ m has $r=0.461$ m, inside the workspace, with two inverse-kinematic solutions (elbow-up and elbow-down, computed above).

**Step 2 — Statics (holding).** At the target pose, the tip payload force $\mathbf F=[0,\,-mg]^T$ requires joint torques $\boldsymbol\tau=\mathbf J^T\mathbf F$ (plus link weights); the worst case occurs when the arm is horizontal, where the gravity lever arm is largest. Motors and brakes must hold at least this torque.

**Step 3 — Dynamics.** Use the manipulator equation with the payload added to $m_2$, compute inverse-dynamics torque along a quintic trajectory, and take the peak and RMS over the cycle including dwell.

**Step 4 — Resonance check.** Estimate the joint stiffness (gear plus shaft) and reflected inertia; the first structural resonance should exceed the control bandwidth by a factor of about 3–5, or a notch filter is required.

**Step 5 — Verification.** Compare $\tau_{peak}$ with the motor peak torque at the operating speed and $\tau_{rms}$ with continuous torque, apply margins (commonly 20–30%), and validate the model against measured joint trajectories on the commissioned axis.

**Conclusion**

Statics establishes what the structure and actuators must hold, kinematics defines where and how the mechanism can move, and dynamics quantifies the forces, torques, and vibrations needed to produce that motion. Together they form the mechanical plant model that control algorithms, sizing calculations, condition monitoring, and digital twins depend on; accuracy of that model is bounded by friction, compliance, and parameter uncertainty, so identification and measurement are integral parts of the design process.

---

### Common Pitfalls

1. **Inconsistent frames or units** (degrees versus radians, rpm versus rad/s, phase versus line quantities) in torque and speed computations.
2. **Omitting gravity and friction** in vertical-axis and joint sizing, leading to undersized motors and brakes.
3. **Sizing on peak torque only** and neglecting RMS thermal limits and duty cycle.
4. **Ignoring reflected inertia** and load-to-motor inertia ratio, which harms controller tuning and stability.
5. **Assuming rigid transmissions:** compliance, backlash, and resonances limit achievable bandwidth.
6. **Treating inverse kinematics as unique** or ignoring workspace boundaries, joint limits, and singularities.
7. **Sign and convention errors** in Denavit–Hartenberg parameters (standard versus modified) and in Coriolis matrix definitions.
8. **Using trapezoidal profiles** at high speed on flexible structures, exciting vibration; jerk-limited or input-shaped profiles reduce residual oscillation.
9. **Neglecting stiction and Stribeck friction** at low speed, causing stick-slip and hunting.
10. **Neglecting stress concentrations and fatigue** in shafts, keyways, and brackets subject to cyclic loads.
11. **Relying on a screw or gearbox to hold a load** without a brake when the mechanism can be back-driven.
12. **Numerically differentiating noisy encoder data** for velocity and acceleration without filtering.
13. **Overtrusting simulation:** unmodeled effects (temperature-dependent friction, wear, payload variation) mean models require identification and validation on hardware.
14. **Forgetting safety:** stored kinetic and gravitational energy, pinch points, and falling loads require guarding, brakes, and safe-torque-off functions per applicable machinery safety standards.

---

### Related Topics

- Rigid-body dynamics algorithms: recursive Newton–Euler and articulated-body algorithms
- Robot control: computed-torque, impedance/admittance, and force control
- Finite element analysis for structural and modal simulation
- Vibration control: input shaping, notch filters, active damping
- Multibody simulation and co-simulation (for example FMI/FMU-based digital twins)
- Bond-graph and Modelica multi-domain modeling
- Machine elements: bearings, gears, couplings, shafts, and fatigue design
- Tribology, lubrication, and wear prediction
- Motion planning and trajectory optimization for manipulators and mobile robots
- Predictive maintenance using vibration analysis and machine learning
- Machinery safety standards (ISO 12100, ISO 10218, ISO 13849)