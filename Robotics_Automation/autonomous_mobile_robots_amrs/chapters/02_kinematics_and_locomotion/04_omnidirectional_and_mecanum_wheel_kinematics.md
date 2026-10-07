## Omnidirectional and Mecanum Wheel Kinematics


### Overview

Omnidirectional locomotion allows an Autonomous Mobile Robot (AMR) to achieve independent control of translation (in any direction) and rotation simultaneously, without needing to reorient before moving — a capability unavailable to nonholonomic platforms such as Ackermann-steered or differential-drive robots. This is achieved either through **mecanum wheels** (angled rollers on a driven hub) or **omni wheels** (perpendicular passive rollers), each with distinct kinematic properties. This is a **holonomic** or, more precisely for most wheeled implementations, an **omnidirectional** drive system: the number of controllable degrees of freedom equals the robot's total degrees of freedom in the plane (3: $x$, $y$, $\theta$).

### Wheel Design Fundamentals

**Key Points**

- A **mecanum wheel** has small rollers mounted at 45° around its circumference. The wheel's hub is actively driven; the rollers are passive and freely spinning.
- An **omni wheel** (or "omniwheel") has rollers mounted at 90° to the hub axis (perpendicular to direction of travel), typically arranged in two offset rows to avoid gaps in ground contact.
- Both designs decompose the ground contact force into components: a driven component along the wheel's rolling direction, and a free-slip component along the roller axis.
- Because of this decomposition, no single wheel can produce net force in an arbitrary direction — omnidirectionality emerges from the **combined contribution of typically 3 or 4 wheels** arranged at different angles around the chassis.

### Four-Wheel Mecanum Configuration

The most common AMR configuration uses four mecanum wheels arranged in an "X" roller pattern: front-left and rear-right rollers angled one way, front-right and rear-left angled the other way (mirrored pairs), so lateral forces cancel or reinforce correctly for both strafing and rotation.

**Geometric parameters:**

- $l_x$: half the distance between front and rear axles (longitudinal offset from center to wheel)
- $l_y$: half the track width (lateral offset from center to wheel)
- $r$: wheel radius

**Forward Kinematics (wheel speeds → chassis velocity)**

Given individual wheel angular velocities $\omega_1, \omega_2, \omega_3, \omega_4$ (front-left, front-right, rear-left, rear-right), the chassis body-frame velocities $(v_x, v_y, \omega_z)$ are:

$$v_x = \frac{r}{4}(\omega_1 + \omega_2 + \omega_3 + \omega_4)$$



$$v_y = \frac{r}{4}(-\omega_1 + \omega_2 + \omega_3 - \omega_4)$$



$$\omega_z = \frac{r}{4(l_x + l_y)}(-\omega_1 + \omega_2 - \omega_3 + \omega_4)$$

Sign conventions vary by wheel-numbering and roller-angle convention across manufacturers and papers — always verify against the specific chassis's roller orientation diagram before implementing. [Unverified: exact sign pattern for a given physical robot without confirming its roller layout]

**Inverse Kinematics (chassis velocity → wheel speeds)**

For commanding the robot given a desired body-frame velocity $(v_x, v_y, \omega_z)$:

$$\omega_1 = \frac{1}{r}\left(v_x - v_y - (l_x + l_y)\,\omega_z\right)$$



$$\omega_2 = \frac{1}{r}\left(v_x + v_y + (l_x + l_y)\,\omega_z\right)$$



$$\omega_3 = \frac{1}{r}\left(v_x + v_y - (l_x + l_y)\,\omega_z\right)$$



$$\omega_4 = \frac{1}{r}\left(v_x - v_y + (l_x + l_y)\,\omega_z\right)$$

This inverse-kinematic mapping is the standard input to each wheel's velocity controller and is computed at every control cycle from the teleoperation or trajectory-tracking command.

### Matrix Form

The inverse kinematics are commonly expressed as a single matrix equation:

$$\begin{bmatrix} \omega_1 \\ \omega_2 \\ \omega_3 \\ \omega_4 \end{bmatrix} = \frac{1}{r}\begin{bmatrix} 1 & -1 & -(l_x+l_y) \\ 1 & 1 & (l_x+l_y) \\ 1 & 1 & -(l_x+l_y) \\ 1 & -1 & (l_x+l_y) \end{bmatrix} \begin{bmatrix} v_x \\ v_y \\ \omega_z \end{bmatrix}$$

Since this system is over-determined (4 wheel speeds solved from 3 chassis DOFs), the forward kinematics solution uses the **Moore-Penrose pseudoinverse** of this matrix to compute a least-squares best-fit chassis velocity from (possibly noisy or slightly inconsistent) measured wheel speeds:

$$\begin{bmatrix} v_x \\ v_y \\ \omega_z \end{bmatrix} = J^{+} \begin{bmatrix} \omega_1 \\ \omega_2 \\ \omega_3 \\ \omega_4 \end{bmatrix}$$

where $J^+$ denotes the pseudoinverse of the 4×3 Jacobian matrix $J$ from the inverse kinematics above.

### Three-Wheel Omni Configuration

A common alternative uses three omni wheels arranged at 120° intervals around the chassis center, each wheel's rolling direction tangent to a circle of radius $R$ (distance from chassis center to wheel).

**Inverse kinematics** for three wheels at angles $\alpha_i = \alpha_0 + i \cdot 120°$ (typically $\alpha_0 = 90°$ for a symmetric layout):

$$\omega_i = \frac{1}{r}\left(-v_x \sin(\alpha_i) + v_y \cos(\alpha_i) + R\,\omega_z\right), \quad i = 1,2,3$$

**Key Points**

- The 3-wheel design uses fewer actuators and simpler mechanical assembly than 4-wheel mecanum, but yields less redundancy and generally lower maximum payload/traction, since the load is distributed across only 3 contact points at non-orthogonal angles.
- 3-wheel omni platforms are common in small-to-medium indoor service robots and robot soccer platforms; 4-wheel mecanum is more common in medium-to-heavy industrial AMRs due to better load distribution and stability.

### System Diagram: Mecanum Roller Geometry

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Mecanum Wheel Layout — X Configuration (svg_diagram)</text>

<rect x="220" y="120" width="260" height="180" rx="12" fill="#eef2ff" stroke="#333" stroke-width="2" />
<text x="350" y="215" text-anchor="middle" font-size="13">Chassis</text>

<g transform="translate(220,140)">
<rect x="-30" y="-14" width="60" height="28" fill="#1f6feb" rx="4" />
<g stroke="#fff" stroke-width="2">
<line x1="-20" y1="-10" x2="-10" y2="10" />
<line x1="-5" y1="-10" x2="5" y2="10" />
<line x1="10" y1="-10" x2="20" y2="10" />
</g>
</g>
<text x="140" y="110" font-size="12">FL (ω1)</text>

<g transform="translate(480,140)">
<rect x="-30" y="-14" width="60" height="28" fill="#1f6feb" rx="4" />
<g stroke="#fff" stroke-width="2">
<line x1="20" y1="-10" x2="10" y2="10" />
<line x1="5" y1="-10" x2="-5" y2="10" />
<line x1="-10" y1="-10" x2="-20" y2="10" />
</g>
</g>
<text x="500" y="110" font-size="12">FR (ω2)</text>

<g transform="translate(220,280)">
<rect x="-30" y="-14" width="60" height="28" fill="#e05d44" rx="4" />
<g stroke="#fff" stroke-width="2">
<line x1="20" y1="-10" x2="10" y2="10" />
<line x1="5" y1="-10" x2="-5" y2="10" />
<line x1="-10" y1="-10" x2="-20" y2="10" />
</g>
</g>
<text x="140" y="330" font-size="12">RL (ω3)</text>

<g transform="translate(480,280)">
<rect x="-30" y="-14" width="60" height="28" fill="#e05d44" rx="4" />
<g stroke="#fff" stroke-width="2">
<line x1="-20" y1="-10" x2="-10" y2="10" />
<line x1="-5" y1="-10" x2="5" y2="10" />
<line x1="10" y1="-10" x2="20" y2="10" />
</g>
</g>
<text x="500" y="330" font-size="12">RR (ω4)</text>

<line x1="350" y1="210" x2="350" y2="160" stroke="#000" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="360" y="150" font-size="12">x (forward)</text>
<line x1="350" y1="210" x2="400" y2="210" stroke="#000" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="405" y="215" font-size="12">y</text>
<text x="350" y="400" text-anchor="middle" font-size="11" fill="#555">Blue: rollers form "" pattern. Red: rollers form "/" pattern (mirrored pairs)</text>

</svg>

### Motion Modes Enabled

**Key Points**

- **Pure translation (any direction)**: all four wheels driven at speeds combining $v_x$ and $v_y$ components with zero net rotation term.
- **Pure rotation in place**: wheels driven with equal magnitude but alternating sign per the $\omega_z$ term, causing the chassis to spin about its center with zero net translation.
- **Strafing (lateral motion, $v_y \neq 0$, $v_x = 0$)**: the signature capability of mecanum/omni drives — impossible for standard differential or Ackermann drives without first rotating.
- **Combined motion**: simultaneous translation in an arbitrary direction while rotating (e.g., moving forward while turning to face a target) — useful for AMRs threading through cluttered warehouse aisles while maintaining sensor orientation.

### Worked Example

**Example**

Given: wheel radius $r = 0.05\ \text{m}$, $l_x = 0.2\ \text{m}$, $l_y = 0.15\ \text{m}$. Desired chassis motion: pure lateral strafe at $v_y = 0.3\ \text{m/s}$, $v_x = 0$, $\omega_z = 0$.

$$\omega_1 = \frac{1}{0.05}(0 - 0.3 - 0) = -6.0\ \text{rad/s}$$



$$\omega_2 = \frac{1}{0.05}(0 + 0.3 + 0) = 6.0\ \text{rad/s}$$



$$\omega_3 = \frac{1}{0.05}(0 + 0.3 - 0) = 6.0\ \text{rad/s}$$



$$\omega_4 = \frac{1}{0.05}(0 - 0.3 + 0) = -6.0\ \text{rad/s}$$

**Output**

Front-left and rear-right wheels spin at $-6.0\ \text{rad/s}$ while front-right and rear-left spin at $+6.0\ \text{rad/s}$ — the diagonal-pair symmetry that produces net lateral force with zero forward or rotational component. This is the characteristic wheel-speed signature of a pure sideways strafe.

### Practical Considerations for AMR Deployment

**Key Points**

- **Traction and slip**: mecanum/omni wheels rely on rollers freely slipping along their axis during motion, which reduces net traction and energy efficiency compared to conventional wheels, particularly under heavy load or on high-friction/soft flooring.
- **Surface sensitivity**: performance degrades significantly on uneven, soft, or debris-covered floors, since roller contact is intermittent (a mecanum wheel contacts the ground on only one or two rollers at a time). This makes mecanum drives primarily suited to smooth, hard indoor flooring (warehouses, factories) rather than outdoor or rough terrain.
- **Odometry accuracy**: because of inherent roller slip, dead-reckoning odometry from wheel encoders alone tends to accumulate more drift than differential-drive systems; AMRs commonly fuse wheel odometry with additional sensors (IMU, LiDAR-based scan matching, visual odometry) for reliable localization.
- **Mechanical wear**: rollers are a wear-prone component and typically require more frequent maintenance/replacement than solid conventional wheels.

### Comparison Table

| Property | Mecanum (4-wheel) | Omni (3-wheel) | Differential Drive |
| --- | --- | --- | --- |
| Holonomic | Yes | Yes | No |
| Strafing capability | Yes | Yes | No |
| Actuators required | 4 | 3 | 2 |
| Payload/stability | Higher | Lower | Moderate |
| Floor requirement | Smooth, hard | Smooth, hard | Tolerant of moderate unevenness |
| Odometry drift | Higher (roller slip) | Higher (roller slip) | Lower |

### Kinematic Data Flow

```mermaid
flowchart LR
    A[Desired chassis velocity: vx, vy, omega_z] --> B[Inverse kinematics Jacobian]
    B --> C[Wheel 1 target speed]
    B --> D[Wheel 2 target speed]
    B --> E[Wheel 3 target speed]
    B --> F[Wheel 4 target speed]
    C --> G[Wheel velocity controllers]
    D --> G
    E --> G
    F --> G
    G --> H[Encoder feedback]
    H --> I[Forward kinematics: pseudoinverse]
    I --> J[Estimated chassis velocity for odometry]
```

**Related Topics**

- Holonomic vs. nonholonomic drive system classification
- Sensor fusion for omnidirectional odometry (IMU + wheel encoder fusion)
- Differential drive kinematics
- Ackermann steering kinematics
- Trajectory generation for holonomic path following
- Traction control and slip compensation for mecanum drives
- Motor and gearbox selection for high-torque omnidirectional platforms