## Delta and Parallel Kinematic Robots


### Overview

A **parallel kinematic robot** (parallel manipulator) connects one moving platform to a fixed base through two or more independent kinematic chains, called limbs. The limbs form closed loops. The actuators are normally mounted on or near the base, so the moving limbs are light and the platform can accelerate very fast.

Three terms are used throughout this topic:

- **End effector / end-of-arm tooling (EOAT):** the device mounted on the robot's moving platform or flange that grips, processes, or senses the workpiece.
- **Tool Center Point (TCP):** the reference point on or near the tool whose pose the controller tracks. Its offset from the flange or platform must be configured in the controller.
- **Payload:** the maximum mass the robot can carry at its mounting interface under specified conditions, usually including the EOAT, the workpiece, and accessories. Definitions vary by vendor.

The **Delta robot** is the most widely deployed parallel robot. It was developed by Reymond Clavel at EPFL in the 1980s. Three rotary-driven arms, each ending in a parallelogram of rods, carry a platform that moves in three translations while staying parallel to the base. Its main industrial use is high-speed pick and place of light products. Other parallel platforms, such as the Stewart–Gough hexapod, four-arm Schönflies designs, and hybrid heads, serve precision positioning, machining, and motion simulation.

**Key Points**

- A parallel kinematic robot trades workspace size and orientation range for speed, stiffness, and accuracy.
- A standard Delta robot has 3 translational degrees of freedom (3T). The tool orientation is fixed, which strongly limits EOAT design.
- Many Delta variants add a fourth axis (rotation about the vertical axis) through a central telescopic shaft or a four-arm platform linkage.
- Speed is limited by effective moving mass. Every gram of EOAT, product, and cabling reduces achievable acceleration, so lightweight tooling is the dominant design goal.
- Vacuum grippers dominate Delta tooling because they are light, compact, and suit packaged goods. Friction-based holding is often governed by lateral acceleration rather than weight.
- Hexapods have high stiffness and payload capacity at small workspace and are used for precision tooling such as optics alignment, spindles, and test platforms.
- Utility routing (air, vacuum, signals), hygienic design, TCP and payload configuration, and wrist inertia limits all affect EOAT design on these platforms.

### Serial vs. Parallel Kinematics

| Property | Serial robot (articulated arm, SCARA) | Parallel robot (Delta, hexapod) |
| --- | --- | --- |
| Structure | Open chain; each joint carries the downstream links and motors | Closed loops; limbs share the load; motors on the base |
| Moving mass | Higher | Lower |
| Speed and acceleration | Moderate | Very high for light payloads |
| Stiffness relative to mass | Lower; link deflections accumulate | Higher |
| Error behavior | Joint and link errors accumulate along the chain | Errors are partly averaged across limbs; clearances and geometry errors still matter |
| Workspace relative to footprint | Large | Small |
| Orientation range | Large (full 6 DOF with a wrist) | Limited; fixed in a 3-DOF Delta |
| Inverse kinematics | Often multi-branch, sometimes numerical | Often closed-form and simple |
| Forward kinematics | Direct (multiplication of transforms) | Harder; multiple solutions, often numerical |
| Singularities | Mainly serial type | Serial type and parallel type (loss of platform stiffness) |
| Typical tool-side consequences | Tilt and reach flexibility | Light, fixed-orientation tools (Delta) or stiff, small-range tools (hexapod) |

### Mobility and Architecture Classes

The **Grübler–Kutzbach criterion** estimates the mobility $M$ (degrees of freedom) of a mechanism:

$$M = d\,(n - g - 1) + \sum_{i=1}^{g} f_i$$

where $d$ is 6 for spatial or 3 for planar mechanisms, $n$ is the number of rigid bodies including the base, $g$ is the number of joints, and $f_i$ is the freedom of joint $i$.

**Example**

- Planar five-bar mechanism: $n = 5$, $g = 5$ revolute joints, $d = 3$:

$$M = 3\,(5 - 5 - 1) + 5 = 2$$

- Stewart–Gough platform with six universal–prismatic–spherical (6-UPS) legs: $n = 14$ (base, platform, and two bodies per leg), $g = 18$, and $\sum f_i = 6(2) + 6(1) + 6(3) = 36$:

$$M = 6\,(14 - 18 - 1) + 36 = 6$$

**Output**

| Mechanism | Computed mobility |
| --- | --- |
| Planar five-bar | 2 |
| 6-UPS hexapod | 6 |

The criterion is only an estimate. For the Delta robot a naive count mispredicts mobility, because it ignores the special geometry (parallel, equal-length rod pairs) that removes the platform's rotational freedom. The Delta's 3T mobility is established by constraint or screw-theory analysis. Treat the formula as a screening tool, and verify mobility geometrically for mechanisms with special parallelisms.

```mermaid
flowchart TD
    A["Parallel kinematic robots"] --> B["Planar"]
    A --> C["Spatial translational (3T)"]
    A --> D["Schönflies motion (3T1R)"]
    A --> E["3T2R and hybrid heads"]
    A --> F["Full 6-DOF"]
    A --> G["Cable-driven"]
    B --> B1["Five-bar, 3-RRR"]
    C --> C1["Rotary Delta, linear Delta"]
    D --> D1["Delta with telescopic shaft, four-arm designs"]
    E --> E1["Tricept-type, Exechon-type"]
    F --> F1["Stewart-Gough hexapod, Hexa"]
    G --> G1["Cable robots with winch-driven platform"]
```

| Class | Platform motion | Examples | Main tooling consequence |
| --- | --- | --- | --- |
| Planar | 2 translations (+ rotation in some) | Five-bar, 3-RRR | Light tools for fast 2D handling or haptics |
| Spatial translational | 3T, fixed orientation | 3-DOF Delta, linear Delta | Vertical tool axis only |
| Schönflies | 3T + 1R about the vertical axis | 4-DOF Delta, four-arm designs | Orientation of products by rotation |
| 3T2R / hybrid | Translations plus two rotations | Tricept-type heads | Heavy machining tools and process forces |
| 6-DOF | Full pose, small tilt range | Hexapod, Hexa | Precision stages, spindles, optics |
| Cable-driven | 3 to 6 DOF over large volume | Winch-and-cable platforms | Light tools, cable sag and interference |

### The Delta Robot

#### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 560" width="940" height="560" role="img" aria-label="Delta robot architecture (svg_diagram)">
<title>Delta Robot Architecture (svg_diagram)</title>
<rect width="940" height="560" fill="#ffffff" stroke="#cccccc" />
<text x="470" y="20" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Delta Robot Architecture (svg_diagram)</text>
<rect x="200" y="484" width="360" height="16" fill="#cfd8dc" stroke="#455a64" />
<rect x="325" y="450" width="110" height="30" rx="4" fill="#ffcc80" stroke="#ef6c00" />
<text x="380" y="469" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Product</text>
<line x1="380" y1="94" x2="380" y2="395" stroke="#8e24aa" stroke-width="3" stroke-dasharray="8,5" />
<circle cx="380" cy="140" r="5" fill="#ffffff" stroke="#8e24aa" stroke-width="2" />
<circle cx="380" cy="350" r="5" fill="#ffffff" stroke="#8e24aa" stroke-width="2" />
<rect x="355" y="46" width="50" height="26" rx="3" fill="#e1bee7" stroke="#8e24aa" />
<text x="380" y="64" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">M4</text>
<rect x="150" y="72" width="460" height="22" rx="3" fill="#cfd8dc" stroke="#455a64" />
<rect x="135" y="50" width="60" height="56" rx="4" fill="#bbdefb" stroke="#1565c0" />
<text x="165" y="82" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">M1</text>
<rect x="565" y="50" width="60" height="56" rx="4" fill="#bbdefb" stroke="#1565c0" />
<text x="595" y="82" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">M2</text>
<circle cx="165" cy="100" r="5" fill="#1565c0" />
<circle cx="595" cy="100" r="5" fill="#1565c0" />
<line x1="165" y1="100" x2="105" y2="190" stroke="#1565c0" stroke-width="7" stroke-linecap="round" />
<line x1="595" y1="100" x2="655" y2="190" stroke="#1565c0" stroke-width="7" stroke-linecap="round" />
<line x1="98" y1="190" x2="328" y2="395" stroke="#2e7d32" stroke-width="4" />
<line x1="112" y1="190" x2="342" y2="395" stroke="#2e7d32" stroke-width="4" />
<line x1="98" y1="190" x2="112" y2="190" stroke="#2e7d32" stroke-width="4" />
<line x1="648" y1="190" x2="418" y2="395" stroke="#2e7d32" stroke-width="4" />
<line x1="662" y1="190" x2="432" y2="395" stroke="#2e7d32" stroke-width="4" />
<line x1="648" y1="190" x2="662" y2="190" stroke="#2e7d32" stroke-width="4" />
<circle cx="105" cy="190" r="7" fill="#ffffff" stroke="#333333" stroke-width="2" />
<circle cx="655" cy="190" r="7" fill="#ffffff" stroke="#333333" stroke-width="2" />
<rect x="325" y="395" width="110" height="16" rx="3" fill="#ffe0b2" stroke="#e65100" />
<rect x="368" y="411" width="24" height="12" fill="#b0bec5" stroke="#455a64" />
<rect x="335" y="423" width="90" height="12" rx="2" fill="#90a4ae" stroke="#37474f" />
<polygon points="343,435 357,435 362,450 338,450" fill="#455a64" />
<polygon points="373,435 387,435 392,450 368,450" fill="#455a64" />
<polygon points="403,435 417,435 422,450 398,450" fill="#455a64" />
<circle cx="260" cy="83" r="10" fill="#ffffff" stroke="#333333" />
<text x="260" y="87" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">1</text>
<circle cx="165" cy="40" r="10" fill="#ffffff" stroke="#333333" />
<text x="165" y="44" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">2</text>
<circle cx="160" cy="150" r="10" fill="#ffffff" stroke="#333333" />
<text x="160" y="154" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">3</text>
<circle cx="85" cy="208" r="10" fill="#ffffff" stroke="#333333" />
<text x="85" y="212" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">4</text>
<circle cx="250" cy="275" r="10" fill="#ffffff" stroke="#333333" />
<text x="250" y="279" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">5</text>
<circle cx="300" cy="403" r="10" fill="#ffffff" stroke="#333333" />
<text x="300" y="407" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">6</text>
<circle cx="400" cy="230" r="10" fill="#ffffff" stroke="#333333" />
<text x="400" y="234" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">7</text>
<circle cx="460" cy="438" r="10" fill="#ffffff" stroke="#333333" />
<text x="460" y="442" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">8</text>
<circle cx="470" cy="470" r="10" fill="#ffffff" stroke="#333333" />
<text x="470" y="474" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">9</text>
<text x="690" y="70" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Legend</text>
<text x="690" y="98" font-family="Arial, sans-serif" font-size="12" fill="#111111">1 Fixed base plate</text>
<text x="690" y="124" font-family="Arial, sans-serif" font-size="12" fill="#111111">2 Arm motor + gearbox (M1, M2)</text>
<text x="690" y="150" font-family="Arial, sans-serif" font-size="12" fill="#111111">3 Upper arm (driven)</text>
<text x="690" y="176" font-family="Arial, sans-serif" font-size="12" fill="#111111">4 Elbow joints (ball/universal)</text>
<text x="690" y="202" font-family="Arial, sans-serif" font-size="12" fill="#111111">5 Lower arms (parallelogram)</text>
<text x="690" y="228" font-family="Arial, sans-serif" font-size="12" fill="#111111">6 Moving platform</text>
<text x="690" y="254" font-family="Arial, sans-serif" font-size="12" fill="#111111">7 Telescopic shaft (4th axis)</text>
<text x="690" y="280" font-family="Arial, sans-serif" font-size="12" fill="#111111">8 EOAT: flange, manifold, cups</text>
<text x="690" y="306" font-family="Arial, sans-serif" font-size="12" fill="#111111">9 Product on conveyor</text>
<text x="690" y="332" font-family="Arial, sans-serif" font-size="12" fill="#111111">M4 Optional rotation motor</text>
<text x="470" y="535" font-family="Arial, sans-serif" font-size="12" font-style="italic" text-anchor="middle" fill="#333333">Third arm omitted for clarity. Platform stays parallel to the base: 3 translations plus optional rotation about the vertical axis.</text>
</svg>

A rotary Delta robot has these elements:

- **Base:** carries three servo motors with gearboxes, spaced 120° apart. In production robots the base is usually mounted overhead (inverted) above the work area.
- **Upper arms:** driven by the motors. Each swings in a vertical plane.
- **Lower arms:** each is a pair of parallel, equal-length rods forming a parallelogram with the upper-arm end and the platform. The parallelograms keep the platform parallel to the base.
- **Moving platform:** carries the EOAT interface. Its position in space is set by the three actuator angles.
- **Optional fourth axis:** a motor on the base drives a central telescopic shaft, usually with universal joints at both ends, to rotate the tool about the vertical axis.

**Why the structure is fast:** the heavy motors do not move. Only the lightweight arms, rods, platform, and EOAT move, so the moving mass can be a small fraction of the payload capacity of a comparable serial robot.

#### Variants

| Variant | Motion | Key features | Typical use |
| --- | --- | --- | --- |
| 3-DOF rotary Delta | 3T | Three arms, fixed platform orientation | Picking items from conveyors |
| 4-DOF rotary Delta | 3T + 1R | Central telescopic shaft, universal joints, 4th motor on the base | Orienting products during pick and place |
| Four-arm Schönflies (H4/Par4-class designs) | 3T + 1R | Four arms, articulated platform, rotation produced by arm differential motion | Faster or larger rotation range, vendor-dependent |
| Linear Delta | 3T | Vertical linear rails move the arm bases | Large workspace, additive manufacturing |
| Micro or flexure Delta | 3T | Compliant joints, small stroke | Micro-assembly, lab automation |
| Hexa | 6 DOF | Six rotary arms | Applications that need tilt |

#### Inverse Kinematics

Inverse kinematics (IK) gives the actuator angles for a desired TCP position. For the rotary Delta, define:

- $R$: radius of the base circle on which the motor axes sit
- $r$: radius of the platform circle on which the lower arms attach
- $L_u$: upper arm length; $L_l$: lower arm length
- $a = R - r$: effective offset
- $\theta_i$: angle of upper arm $i$ below the horizontal (positive means the arm points downward)
- $\phi_i = 0°, 120°, 240°$: azimuth of arm $i$
- Origin at the base center, $z$ up, so the workspace has negative $z$

Rotate the platform position $(x, y, z)$ into arm $i$'s frame:

$$x_i' = x\cos\phi_i + y\sin\phi_i, \qquad y_i' = -x\sin\phi_i + y\cos\phi_i$$

The two parallel rods give the same constraint, so each arm reduces to a sphere of radius $L_l$ centered at the elbow:

$$(x_i' - a - L_u\cos\theta_i)^2 + y_i'^2 + (z + L_u\sin\theta_i)^2 = L_l^2$$

Expanding gives the form $K_i\cos\theta_i + M_i\sin\theta_i = N_i$ with

$$K_i = 2L_u\,(x_i' - a), \qquad M_i = -2L_u\,z, \qquad N_i = (x_i' - a)^2 + y_i'^2 + z^2 + L_u^2 - L_l^2$$

and the closed-form solution

$$\theta_i = \operatorname{atan2}(M_i, K_i) \mp \arccos\!\left(\frac{N_i}{\sqrt{K_i^2 + M_i^2}}\right)$$

A solution exists only if $|N_i| \le \sqrt{K_i^2 + M_i^2}$. Otherwise the pose is unreachable. The minus branch is the usual elbow-outward configuration. The plus branch folds the elbow inward and is not used in practice.

**Example**

Take $R = 0.150$ m, $r = 0.050$ m, $L_u = 0.300$ m, $L_l = 0.800$ m, and a target of $(0, 0, -0.600)$ m. Then $a = 0.100$ m, and all three arms see the same values:

$$K = 2(0.3)(0 - 0.1) = -0.06, \qquad M = -2(0.3)(-0.6) = 0.36$$



$$N = 0.01 + 0 + 0.36 + 0.09 - 0.64 = -0.18$$



$$\sqrt{K^2 + M^2} \approx 0.3650, \qquad \arccos\!\left(\frac{-0.18}{0.3650}\right) \approx 119.55°, \qquad \operatorname{atan2}(0.36, -0.06) \approx 99.46°$$



$$\theta \approx 99.46° - 119.55° \approx -20.09°$$

**Output**

| Quantity | Value |
| --- | --- |
| $\theta_1 = \theta_2 = \theta_3$ | ≈ −20.09° (upper arms about 20° above horizontal) |

#### Forward Kinematics

Forward kinematics (FK) gives the TCP position from the three actuator angles. Each lower arm constrains the platform joint point to a sphere. Shifting each elbow position radially inward by $r$ gives a sphere center

$$\mathbf{s}_i = \big((a + L_u\cos\theta_i)\cos\phi_i,\ (a + L_u\cos\theta_i)\sin\phi_i,\ -L_u\sin\theta_i\big)$$

The platform center $\mathbf{p}$ satisfies $\lVert \mathbf{p} - \mathbf{s}_i \rVert = L_l$ for $i = 1, 2, 3$. FK is therefore the intersection of three equal-radius spheres (trilateration), which has two solutions. The one below the base plane is the physical one.

#### Reference Implementation

The following Python module implements closed-form IK and trilateration-based FK. It is illustrative and omits joint limits, collision checks, and singularity handling.

```python
import math

def _sub(a, b): return (a[0]-b[0], a[1]-b[1], a[2]-b[2])
def _add(a, b): return (a[0]+b[0], a[1]+b[1], a[2]+b[2])
def _scale(a, k): return (a[0]*k, a[1]*k, a[2]*k)
def _dot(a, b): return a[0]*b[0] + a[1]*b[1] + a[2]*b[2]
def _cross(a, b):
    return (a[1]*b[2] - a[2]*b[1],
            a[2]*b[0] - a[0]*b[2],
            a[0]*b[1] - a[1]*b[0])
def _norm(a): return math.sqrt(_dot(a, a))

class DeltaRobot:
    """Rotary Delta. Origin at base centre, +z up (workspace at negative z).
    theta is the upper-arm angle below the horizontal, in radians."""
    PHI = (0.0, 2*math.pi/3, 4*math.pi/3)

    def __init__(self, R, r, Lu, Ll):
        self.R, self.r, self.Lu, self.Ll = R, r, Lu, Ll
        self.a = R - r

    def inverse(self, x, y, z):
        thetas = []
        for phi in self.PHI:
            c, s = math.cos(phi), math.sin(phi)
            xp = x*c + y*s
            yp = -x*s + y*c
            K = 2*self.Lu*(xp - self.a)
            M = -2*self.Lu*z
            N = (xp - self.a)**2 + yp**2 + z**2 + self.Lu**2 - self.Ll**2
            rho = math.hypot(K, M)
            if rho == 0 or abs(N) > rho:
                raise ValueError("Pose is outside the reachable workspace")
            theta = math.atan2(M, K) - math.acos(N/rho)   # elbow-outward branch
            thetas.append((theta + math.pi) % (2*math.pi) - math.pi)
        return thetas

    def forward(self, thetas):
        centres = []
        for phi, th in zip(self.PHI, thetas):
            rad = self.a + self.Lu*math.cos(th)
            centres.append((rad*math.cos(phi), rad*math.sin(phi), -self.Lu*math.sin(th)))
        s1, s2, s3 = centres
        d_vec = _sub(s2, s1)
        d = _norm(d_vec)
        ex = _scale(d_vec, 1.0/d)
        v13 = _sub(s3, s1)
        i = _dot(ex, v13)
        ey_raw = _sub(v13, _scale(ex, i))
        j = _norm(ey_raw)
        ey = _scale(ey_raw, 1.0/j)
        ez = _cross(ex, ey)
        x = d/2.0                                  # equal radii
        y = (i*i + j*j)/(2.0*j) - (i/j)*x
        h2 = self.Ll**2 - x*x - y*y
        if h2 < 0:
            raise ValueError("No forward solution for these joint angles")
        h = math.sqrt(h2)
        base = _add(s1, _add(_scale(ex, x), _scale(ey, y)))
        candidates = [_add(base, _scale(ez, h)), _sub(base, _scale(ez, h))]
        return min(candidates, key=lambda p: p[2])  # lower solution

if __name__ == "__main__":
    robot = DeltaRobot(R=0.150, r=0.050, Lu=0.300, Ll=0.800)
    target = (0.0, 0.0, -0.600)
    angles = robot.inverse(*target)
    print("Joint angles (deg):", [round(math.degrees(t), 2) for t in angles])
    p = robot.forward(angles)
    print("Round-trip TCP (m):", tuple(round(v, 4) + 0.0 for v in p))
```

**Output**

```text
Joint angles (deg): [-20.09, -20.09, -20.09]
Round-trip TCP (m): (0.0, 0.0, -0.6)
```

#### Velocity Kinematics and Singularities

Differentiating the sphere constraint $\lVert \mathbf{p} - \mathbf{s}_i \rVert^2 = L_l^2$ gives

$$(\mathbf{p} - \mathbf{s}_i)^{T}\dot{\mathbf{p}} = (\mathbf{p} - \mathbf{s}_i)^{T}\frac{\partial \mathbf{s}_i}{\partial \theta_i}\,\dot{\theta}_i$$

Stacking the three arms gives $\mathbf{J}_x\,\dot{\mathbf{p}} = \mathbf{J}_\theta\,\dot{\boldsymbol{\theta}}$, where the rows of $\mathbf{J}_x$ are $(\mathbf{p} - \mathbf{s}_i)^T$ and $\mathbf{J}_\theta$ is diagonal. Two singularity types follow:

- **Parallel (platform) singularity:** $\det \mathbf{J}_x = 0$. This occurs when $\mathbf{p}$ lies in the plane of the three sphere centers $\mathbf{s}_i$. The platform can then move without actuator motion, so stiffness is lost. In typical geometries this is near the top of the workspace.
- **Serial (actuator) singularity:** a diagonal entry of $\mathbf{J}_\theta$ is zero, which means the lower arm is collinear with the upper arm (fully stretched or folded). The actuator then cannot move the platform in one direction, and loads are transmitted with very high force amplification.

The reachable TCP volume is approximately cylindrical with domed ends. Limits come from lower-arm reach, joint angle limits, and singularities. Always use the vendor-specified workspace diagram for cell design.

#### Dynamics and Performance

The generic rigid-body dynamics in joint space are

$$\mathbf{M}(\mathbf{q})\ddot{\mathbf{q}} + \mathbf{C}(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + \mathbf{g}(\mathbf{q}) = \boldsymbol{\tau}$$

For first-pass EOAT and actuator checks, a lumped model is common:

$$m_{eff} \approx m_{tool} + m_{part} + m_{platform} + \tfrac{1}{2}\sum m_{rods}$$

**[Inference]** This lumps half of each rod's mass at the platform and half at the elbow, and it ignores upper-arm inertia reflected through the actuators.

**Static torque estimate per motor** when the lower arms are roughly vertical:

$$\tau_{pay} \approx \frac{m_{pay}\,(g + a_z)}{3}\,L_u\cos\theta$$

This is approximate and excludes the arm and platform masses.

**Example: effect of EOAT mass**

- $m_{pay} = 0.5$ kg (EOAT plus product), $a_z = 80$ m/s², $L_u = 0.30$ m, $\theta = 20°$:

$$\tau_{pay} \approx \frac{0.5\,(9.81 + 80)}{3}(0.30)\cos 20° \approx 4.22\ \text{N·m}$$

- Lightening the EOAT so that $m_{pay} = 0.3$ kg:

$$\tau_{pay} \approx \frac{0.3\,(89.81)}{3}(0.30)\cos 20° \approx 2.53\ \text{N·m}$$

**Output**

| Case | Payload torque per motor | Change |
| --- | --- | --- |
| 0.5 kg payload | ≈ 4.22 N·m | baseline |
| 0.3 kg payload | ≈ 2.53 N·m | about 40% lower |

**Cycle-time estimate.** For a point-to-point move of length $s$ with a triangular velocity profile at acceleration $a$ (no speed limit, no jerk limit):

$$t = 2\sqrt{\frac{s}{a}}$$

The common benchmark path is 25 mm up, 305 mm across, 25 mm down, then back along the same path. With $a = 100$ m/s²:

$$t_{25} = 2\sqrt{0.025/100} \approx 0.0316\ \text{s}, \qquad t_{305} = 2\sqrt{0.305/100} \approx 0.1105\ \text{s}$$



$$t_{cycle} = 2\,(2 \times 0.0316 + 0.1105) \approx 0.347\ \text{s} \;(\approx 173\ \text{cycles/min})$$

This is an ideal lower bound. Real cycles are longer because of blending, jerk limits, settling, conveyor tracking, and gripper actuation. If extra mass halves the available acceleration, the time grows by $\sqrt{2}$, to about 0.49 s ($\approx 122$ cycles/min). **[Inference]** This assumes the robot is actuator-force limited and fixed arm inertia is small. In general, $t \propto \sqrt{m_{eff}}$ roughly.

Vendor datasheets quote payload, speed, acceleration, and repeatability (commonly on the order of ±0.1 mm for pick-and-place Deltas). Check how each vendor defines payload and test cycle. Performance testing criteria are standardized in ISO 9283.

### Other Parallel Kinematic Platforms

#### Stewart–Gough Platform (Hexapod)

Six extensible legs (6-UPS or 6-SPS) connect a base to a platform, giving all six degrees of freedom. Features:

- High stiffness, because all six legs act in tension or compression.
- Load capacity can be large relative to mass. Sizes range from small precision positioners to simulator platforms carrying very heavy loads.
- Precision hexapods can quote resolutions at the sub-micrometer to nanometer level (vendor-dependent).
- Workspace is small, and tilt range is typically tens of degrees at most (vendor-dependent).
- The platform is usually a flat mounting plate with a bolt pattern for custom tooling.

Typical EOAT or tooling: optical elements, sensors, test fixtures, spindles, and positioning stages.

#### Hexa and Related 6-DOF Delta-Type Robots

Hexa-type designs use six rotary arms to keep the high speed of a Delta while adding tilt. The platform and tooling are heavier and more complex than a 3-DOF Delta, and the workspace shrinks.

#### Five-Bar and Planar Parallel Robots

A planar five-bar has two actuators and a two-DOF output. It suits very fast 2D handling when tool motion in a plane is enough. Tooling must stay light, and vertical motion needs an additional axis.

#### Hybrid Parallel–Serial Heads

Hybrid machines (Tricept-type and Exechon-type heads are examples) combine a parallel mechanism with serial axes. They offer a large working volume with high stiffness and typically carry a spindle or heavy process tool. Process forces rather than speed drive their EOAT design.

#### Cable-Driven Parallel Robots

A platform is moved by cables on winches. Workspace can be very large and moving mass low, but cable sag, cable-to-cable interference, and limited stiffness restrict EOAT mass and process forces.

### Tooling Implications of Delta Robots

#### Fixed Tool Orientation

A 3-DOF Delta keeps the EOAT axis vertical. The consequences:

- The product must be reachable from above. Side picking, tilted approaches, and picking from inside tilted containers are not possible.
- Orientation of products is handled either by a 4th axis (rotation about the vertical axis) or by repositioning with a second operation.
- Tilt requires a different platform (Hexa, 5-DOF head, serial robot) or a lightweight tilt mechanism on the EOAT. The latter adds mass and complexity.

#### Mass Budget, Inertia, and Center of Gravity

Because speed scales with moving mass:

- Set a mass budget for the complete EOAT (flange, manifold, cups or fingers, valves, sensors, fittings). **[Inference]** A common rule of thumb is to keep EOAT mass well below the rated payload so that most payload remains available for the product.
- Use aluminum, carbon-fiber tubes, and additively manufactured plastics (such as PA12) with topology-optimized, hollow, or lattice structures. Keep structural stiffness adequate, because vibration extends settling time.
- Keep the center of gravity close to the platform and on the vertical axis. Tall or offset tools create moments that the parallelogram arms must resist.

**Example: moment from tool height**

A 0.5 kg tool with its center of gravity $h = 0.06$ m below the platform sees a horizontal acceleration of 80 m/s²:

$$M = m\,a_h\,h = 0.5 \times 80 \times 0.06 = 2.4\ \text{N·m}$$

This moment tilts the platform slightly against the compliance of the arms and joints, which shows up as TCP error and vibration. Shortening the tool, or lowering its mass, directly reduces it.

#### Vacuum Tooling

Vacuum cups dominate Delta EOAT for packaged goods, food items, and flat parts. The holding-force requirements are

$$F_{vac} = N\,\Delta P\,A_{eff}$$

For a cup carrying a part hanging below it, the normal (pull-off) load and the lateral (shear) load are checked separately:

$$F_{vac} \ge S\,m\,(g + a_z), \qquad \mu\,F_{vac} \ge S\,m\,a_h$$

where $S$ is the safety factor, $\mu$ is the cup–product friction coefficient, $a_z$ is the vertical acceleration, and $a_h$ is the horizontal acceleration. Moments from offset centers of gravity must also be checked, and form-fit or supporting contours help when friction alone is marginal.

**Example: cup sizing**

A 0.2 kg product with $a_z = 60$ m/s², $a_h = 80$ m/s², $\mu = 0.5$, $S = 2$, and $\Delta P = 60$ kPa:

- Normal: $F_{vac} \ge 2(0.2)(9.81 + 60) \approx 27.9$ N
- Shear: $F_{vac} \ge \dfrac{2(0.2)(80)}{0.5} = 64$ N

Shear governs. The required effective area is

$$A_{eff} = \frac{64}{60{,}000} \approx 1.07 \times 10^{-3}\ \text{m}^2$$

which corresponds to an effective diameter of about 36.9 mm in total (for example, one cup or several smaller cups whose areas add up). **[Inference]** Real effective area is lower than nominal, so derate for leakage, surface texture, and cup deformation, or use multiple cups for redundancy.

**Output**

| Check | Required vacuum force |
| --- | --- |
| Normal (pull-off) | ≈ 27.9 N |
| Shear (lateral acceleration) | ≈ 64 N (governing) |
| Effective area at 60 kPa | ≈ 10.7 cm² |

**Vacuum response time.** For a vacuum volume $V$ pulled down by an ejector at (assumed constant) volumetric flow $Q$ from $P_0$ to $P$:

$$t \approx \frac{V}{Q}\ln\frac{P_0}{P}$$

**Example:** target 60 kPa gauge ($P \approx 41.3$ kPa absolute, so $\ln(P_0/P) \approx 0.90$), $Q = 20$ L/min $= 3.33 \times 10^{-4}$ m³/s, 4 mm inner-diameter tubing, and 5 mL of cup volume:

- 1 m of tubing: $V \approx 1.76 \times 10^{-5}$ m³, so $t \approx 47$ ms
- 3 m of tubing: $V \approx 4.27 \times 10^{-5}$ m³, so $t \approx 115$ ms

**[Inference]** Real ejector flow falls as vacuum rises, so real times are longer. The lesson stands: tube volume directly delays pick and release, and in a cycle of roughly 0.35 s, 115 ms is a large fraction. Mitigations: ejector or valve near the platform (at the cost of added moving mass), large-bore short tubing, blow-off for fast release, and pressure or flow monitoring.

Other vacuum design points:

- Use lightweight, soft cups matched to product surface (flat, bellows, or foam).
- Multi-cup heads can pick several items per cycle, with individually switched vacuum zones.
- Provide a fail-safe against vacuum loss (vacuum monitoring, check valves, reservoirs) so that a failure does not drop product at high speed.

#### Mechanical, Soft, and Needle Grippers

- **Light finger grippers** (pneumatic or small electric) suit items that suction cannot hold. Their mass is often the dominant cost.
- **Soft or fin-ray fingers** suit fragile or variable products such as produce, bakery items, and bags.
- **Needle or hygienic custom grippers** suit textiles, baked goods, or meat. Hygiene requirements often dictate geometry.
- **Pitch-changing or multi-position heads** adjust spacing between multiple grip points for multi-product pick. They add moving mass and utility complexity.

#### Utility Routing

- Hoses and cables run along an arm or through a dedicated port at the platform. Some designs offer a hollow central shaft or platform port for vacuum. **[Verify with vendor.]**
- Keep hoses short, light, and routed to avoid snagging and fatigue. Dress packs must tolerate the large platform motion without pulling on the arms.
- Valves and ejectors can be placed on the robot frame (less moving mass, more tube volume) or on the platform (more mass, faster response).

#### Mounting Interface, TCP, and Payload Data

- The platform has a mounting flange. Many Delta platforms use a flange pattern in the style of ISO 9409-1 or a vendor-specific interface. Verify hole pattern, thread size, and pilot.
- Define the TCP offset (usually a vertical offset plus a rotation about the vertical axis), tool mass, center of gravity, and inertia in the controller. Incorrect data degrades path accuracy and can cause overload faults.
- For automatic exchange between EOAT, automatic exchange systems are covered by ISO 11593. Tool changers add mass, so most high-speed Delta cells use dedicated tools or fixed multi-function heads.
- Many Delta applications track a moving conveyor: the TCP is synchronized to encoder-based product positions, with vision providing product locations from a fixed camera above the belt. The EOAT must therefore allow for the tracking window, product spacing, and placement tolerance.

#### The Fourth Axis and Wrist Limits

For 4-DOF Delta robots, the rotation axis uses a central shaft. Design checks:

- **Torque:** $\tau = I_z\,\alpha_z$, with inertia about the vertical axis computed from every mass using $I = \sum m_k r_k^2$.
- **Allowable inertia and torque:** compare against the vendor's wrist data. Exceeding it causes loss of accuracy, overheating, or faults.
- **Universal joint speed variation:** a single Cardan joint with a shaft bend angle $\beta$ has an output-to-input speed ratio that varies between $\cos\beta$ and $1/\cos\beta$ over each half revolution. For $\beta = 20°$, that range is about 0.94 to 1.06. Telescopic shafts use two properly phased joints so that the variations cancel when the angles are equal. **[Inference]** This is typical of such shafts, but the exact design varies by vendor.

**Example: rotation torque**

- Tool: 0.4 kg at an effective radius of 0.04 m: $I \approx 0.4(0.04)^2 = 6.4 \times 10^{-4}$ kg·m²
- Part: 0.2 kg at 0.05 m offset: $I \approx 0.2(0.05)^2 = 5.0 \times 10^{-4}$ kg·m²
- Total $I_z \approx 1.14 \times 10^{-3}$ kg·m²
- Rotate 90° in 0.15 s (triangular profile): $\alpha_z = 4(\pi/2)/0.15^2 \approx 279$ rad/s²

$$\tau = I_z\,\alpha_z \approx 1.14 \times 10^{-3} \times 279 \approx 0.32\ \text{N·m}$$

This excludes shaft and motor inertia and friction. Offsetting masses far from the axis raises $I_z$ with the square of the offset, which is why compact, centered EOAT designs matter.

#### Hygienic and Washdown Designs

Food, pharma, and medical packaging use Deltas in washdown environments. Typical measures:

- Stainless-steel or coated structures, smooth sealed surfaces, and no crevices.
- Ingress protection ratings such as IP67 or IP69K (check the exact rating per product).
- Food-contact materials that meet applicable regulations (for example EU 1935/2004 and FDA requirements), and food-grade lubricants (such as NSF H1 class).
- EOAT that can be removed quickly for cleaning, without disturbing calibration.

#### Hexapod and Precision Platform Tooling

- Mount tools on the platform plate with a stiff, symmetric bolt pattern. Keep the payload center of gravity close to the platform center.
- Route cables and hoses with generous, low-stiffness loops so that they do not impose forces on the platform. Cable forces can show up as positioning errors at micrometer resolution.
- Thermal drift, vacuum compatibility, and non-magnetic materials can matter for optics and semiconductor applications.
- Specify the pivot point (a software-defined center of rotation) so that tilting happens about the tool tip rather than the platform center.

#### Safety

- Kinetic energy is $E_k = \tfrac{1}{2}mv^2$. For example, 1 kg moving at 5 m/s carries 12.5 J. Lightweight EOAT lowers energy in a collision.
- Delta robots work at high speed, so guarding, safeguarding, and risk assessment follow the applicable robot-system standards (ISO 10218-1 and -2, ISO 12100, ISO 13849-1 for safety functions). Pinch points between arms and tooling, sharp EOAT features, and ejected products are typical hazards.
- Collaborative operation of high-speed Deltas needs additional assessment, as speed, reachable area, and tool geometry matter (ISO/TS 15066).

#### Calibration and Accuracy

- Accuracy depends on geometry parameters ($R$, $r$, $L_u$, $L_l$, motor zero offsets). Errors in these map to TCP errors, often nearly one to one for length errors.
- Repeatability is typically much better than absolute accuracy. Vision-guided pick and place uses camera-to-robot calibration to compensate.
- Tool offset errors translate directly into placement errors. Verify the TCP after any EOAT change.
- Joint clearance and wear in ball joints can degrade stiffness and accuracy over time and should be part of maintenance.

### Tooling Selection Flow for Parallel Robots

```mermaid
flowchart TD
    A["Task on a Delta or parallel robot"] --> B{"Is a fixed vertical tool axis acceptable?"}
    B -- "No, tilt needed" --> C["Consider Hexa, 5-DOF head, serial robot, or a light tilt unit"]
    B -- "Yes" --> D{"Rotation about the vertical axis needed?"}
    D -- "Yes" --> E["Use 4-DOF variant and check wrist inertia and torque"]
    D -- "No" --> F["3-DOF variant"]
    E --> G{"Product type"}
    F --> G
    G -- "Smooth, non-porous, packaged" --> H["Vacuum cups with short tubing"]
    G -- "Porous or rough" --> I["High-flow vacuum or light finger gripper"]
    G -- "Fragile or variable" --> J["Soft or fin-ray fingers"]
    G -- "Textile, meat, baked goods" --> K["Needle or hygienic custom gripper"]
    H --> L["Budget tool mass, center of gravity, inertia"]
    I --> L
    J --> L
    K --> L
    L --> M["Set payload data and TCP in the controller"]
    M --> N["Validate cycle time, holding force, and safety"]
```

### Platform vs. Tooling Summary

| Platform | DOF | Tool orientation | Typical EOAT | Main tooling constraints |
| --- | --- | --- | --- | --- |
| 3-DOF rotary Delta | 3T | Fixed vertical | Vacuum cups, light grippers | Mass budget, no tilt, utility routing |
| 4-DOF rotary Delta | 3T + 1R | Vertical, rotation about vertical axis | Orienting vacuum or gripper heads | Wrist inertia and torque limits |
| Four-arm Schönflies | 3T + 1R | Vertical, larger rotation range possible | Orienting grippers | Larger platform mass, vendor limits |
| Linear Delta | 3T | Fixed vertical | Extruders, probes, light tools | Effector mass versus vibration |
| Hexapod | 6 | Full pose, limited tilt | Precision stages, optics, spindles | Cable forces, tilt range, stiffness |
| Hybrid head (Tricept-type) | 5 | Wide | Machining spindles | Process forces, stiffness |
| Cable-driven | 3 to 6 | Limited | Light tools, cameras | Cable sag and interference |

### Common Pitfalls

- **Ignoring the EOAT mass:** payload ratings alone do not predict cycle time. The moving mass of the EOAT sets achievable acceleration.
- **Designing around weight instead of acceleration:** friction and vacuum holding is often governed by lateral acceleration, not static weight.
- **Long vacuum tubing:** large tube volume delays pick and release and wastes cycle time.
- **Oversized or tall tools:** large inertia about the vertical axis and high center of gravity increase moments, vibration, and TCP error.
- **Exceeding wrist limits:** the 4th axis has limited torque and inertia capacity, especially with offset tools.
- **Wrong TCP or payload data:** incorrect mass, center of gravity, or inertia leads to path error, vibration, and faults.
- **No fail-safe holding:** vacuum or air loss at high speed can eject product.
- **Assuming tilt is available:** a 3-DOF Delta cannot approach at an angle.
- **Neglecting hygiene and cleanability:** crevices and unsuitable materials create contamination risk in food and pharma.
- **Cable force on precision platforms:** stiff hoses degrade hexapod accuracy.

Behavior and performance vary with robot model, configuration, controller, and environment, so verify against current manufacturer data and applicable standards before final selection.

### Standards and References (Verify Current Editions)

- **ISO 9283:** manipulating industrial robots, performance criteria and related test methods.
- **ISO 9409-1:** mechanical interfaces, plate-type flanges.
- **ISO 11593:** automatic end effector exchange systems.
- **ISO 14539:** object handling with grippers, vocabulary and presentation of characteristics.
- **ISO 10218-1 / ISO 10218-2:** safety requirements for industrial robots and robot systems.
- **ISO 12100:** general principles for risk assessment and risk reduction.
- **ISO 13849-1:** safety-related parts of control systems.
- **ISO/TS 15066:** collaborative robot safety.

**Conclusion**

Delta and other parallel kinematic robots achieve high speed, stiffness, or precision by putting actuators on the base and sharing loads across closed kinematic loops. For tooling, the consequences are consistent. A 3-DOF Delta fixes tool orientation, rewards ultra-light EOAT, and favors compact vacuum or light gripping tools. The 4th axis is limited by wrist torque and inertia. Cycle time depends on moving mass, tube volume, and holding-force margins under acceleration. Hexapods and hybrid heads trade speed for stiffness and precision, so their tooling is dominated by payload placement, cable management, and process forces. Quantitative checks (holding force under acceleration, torque and inertia limits, vacuum response, and TCP and payload data) should accompany every tooling selection.

**Related Topics**

- Inverse and forward kinematics of parallel mechanisms and numerical FK methods
- Workspace analysis, Jacobian conditioning, and singularity avoidance
- Vacuum system design: cup selection, ejector sizing, and flow calculations
- Lightweight EOAT design: topology optimization and additive manufacturing
- High-speed conveyor tracking and vision-guided pick and place
- Multi-pick and pitch-changing gripper heads
- Hygienic design and washdown robot tooling
- Hexapod calibration, pivot-point control, and precision payload mounting
- Hybrid parallel–serial machining heads and process-force compensation
- Safety assessment for high-speed robot cells