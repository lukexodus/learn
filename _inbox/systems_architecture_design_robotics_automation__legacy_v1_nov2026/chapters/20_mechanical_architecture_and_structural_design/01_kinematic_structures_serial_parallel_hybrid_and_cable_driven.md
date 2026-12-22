## Kinematic Structures: Serial, Parallel, Hybrid and Cable Driven


### Overview

A robot's **kinematic structure** is the topology and geometry of the rigid bodies (links) and connections (joints) that carry the end effector from a fixed base. This choice fixes the workspace, stiffness, speed, payload ratio, accuracy, and control complexity long before any motor or sensor is selected. Four families cover most robotic and automation systems:

1. **Serial (open-chain) mechanisms** connect the base to the end effector through a single chain of links. Articulated arms, SCARA arms, and Cartesian gantries are typical.
2. **Parallel (closed-chain) mechanisms** connect the base to a moving platform through several independent legs that share the load. Hexapods (Stewart-Gough platforms), Delta robots, and planar 3-RRR or 3-RPR mechanisms are typical.
3. **Hybrid mechanisms** combine serial and parallel sub-structures, for example a parallel positioning head with a serial wrist, or a serial arm whose links contain closed linkage loops.
4. **Cable-driven mechanisms** replace rigid legs with cables that can only pull. They include cable-driven parallel robots (CDPRs) with a cable-suspended platform, and tendon or Bowden-cable transmissions that remotely actuate otherwise serial joints.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320" width="780" height="320" font-family="sans-serif" font-size="12">
<title>Kinematic Structure Comparison (svg_diagram)</title>
<rect width="780" height="320" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold">Kinematic Structure Comparison (svg_diagram)</text>
<line x1="265" y1="44" x2="265" y2="296" stroke="#cccccc" />
<line x1="520" y1="44" x2="520" y2="296" stroke="#cccccc" />
<rect x="60" y="250" width="100" height="10" fill="#888888" stroke="#333333" />
<line x1="110" y1="250" x2="140" y2="160" stroke="#2a6fb0" stroke-width="6" />
<line x1="140" y1="160" x2="210" y2="110" stroke="#2a6fb0" stroke-width="6" />
<line x1="210" y1="110" x2="240" y2="170" stroke="#2a6fb0" stroke-width="6" />
<circle cx="110" cy="250" r="8" fill="#ffffff" stroke="#333333" />
<circle cx="140" cy="160" r="8" fill="#ffffff" stroke="#333333" />
<circle cx="210" cy="110" r="8" fill="#ffffff" stroke="#333333" />
<circle cx="240" cy="170" r="6" fill="#d9534f" stroke="#333333" />
<text x="84" y="246">J1</text>
<text x="112" y="156">J2</text>
<text x="205" y="96">J3</text>
<text x="196" y="190">End effector</text>
<text x="110" y="278" text-anchor="middle">Ground</text>
<text x="140" y="306" text-anchor="middle" font-weight="bold">Serial (open chain)</text>
<rect x="280" y="250" width="220" height="10" fill="#888888" stroke="#333333" />
<rect x="330" y="110" width="120" height="10" fill="#d9534f" stroke="#333333" />
<line x1="300" y1="250" x2="345" y2="120" stroke="#555555" stroke-width="4" />
<line x1="390" y1="250" x2="390" y2="120" stroke="#555555" stroke-width="4" />
<line x1="480" y1="250" x2="435" y2="120" stroke="#555555" stroke-width="4" />
<line x1="318" y1="198" x2="331" y2="159" stroke="#2a6fb0" stroke-width="9" />
<line x1="390" y1="200" x2="390" y2="160" stroke="#2a6fb0" stroke-width="9" />
<line x1="462" y1="198" x2="449" y2="159" stroke="#2a6fb0" stroke-width="9" />
<circle cx="300" cy="250" r="5" fill="#ffffff" stroke="#333333" />
<circle cx="390" cy="250" r="5" fill="#ffffff" stroke="#333333" />
<circle cx="480" cy="250" r="5" fill="#ffffff" stroke="#333333" />
<circle cx="345" cy="120" r="5" fill="#ffffff" stroke="#333333" />
<circle cx="390" cy="120" r="5" fill="#ffffff" stroke="#333333" />
<circle cx="435" cy="120" r="5" fill="#ffffff" stroke="#333333" />
<text x="390" y="98" text-anchor="middle">Platform</text>
<text x="390" y="278" text-anchor="middle">Base</text>
<text x="498" y="200" text-anchor="end">actuated legs</text>
<text x="390" y="306" text-anchor="middle" font-weight="bold">Parallel (closed chains)</text>
<rect x="540" y="60" width="220" height="190" fill="none" stroke="#333333" stroke-dasharray="6,4" />
<line x1="540" y1="60" x2="630" y2="140" stroke="#b8860b" stroke-width="1.5" />
<line x1="760" y1="60" x2="670" y2="140" stroke="#b8860b" stroke-width="1.5" />
<line x1="540" y1="250" x2="630" y2="164" stroke="#b8860b" stroke-width="1.5" />
<line x1="760" y1="250" x2="670" y2="164" stroke="#b8860b" stroke-width="1.5" />
<rect x="630" y="140" width="40" height="24" fill="#d9534f" stroke="#333333" />
<circle cx="540" cy="60" r="9" fill="#ffffff" stroke="#333333" />
<circle cx="760" cy="60" r="9" fill="#ffffff" stroke="#333333" />
<circle cx="540" cy="250" r="9" fill="#ffffff" stroke="#333333" />
<circle cx="760" cy="250" r="9" fill="#ffffff" stroke="#333333" />
<text x="650" y="184" text-anchor="middle">Platform</text>
<text x="556" y="232">Winch</text>
<text x="650" y="306" text-anchor="middle" font-weight="bold">Cable driven (tension only)</text>
</svg>

**Key Points**

- Serial structures trade stiffness and accuracy for workspace and orientation range. Joint errors and compliances accumulate along the chain.
- Parallel structures trade workspace and orientation range for stiffness, speed, and payload ratio. Loads are shared among legs, and actuators can sit on the base.
- Parallel mechanisms usually have simple inverse kinematics and hard forward kinematics. Serial mechanisms are the opposite.
- Hybrids split the task: a parallel module gives stiff, fast positioning, and a serial module gives orientation reach, or a macro stage gives range and a micro stage gives precision.
- Cables give very large workspaces and very low moving mass, but only under tension. Control must keep every cable taut, and the wrench-feasible workspace is often smaller than the geometric workspace.
- The structural consequences (stiffness budget, first natural frequency, buckling, backlash, thermal drift) follow directly from the topology and should be evaluated at the concept stage.

---

### Terminology Refresher

| Term | Meaning |
| --- | --- |
| Link / joint | Rigid body / connection that permits relative motion between two links |
| DOF (degrees of freedom) | Number of independent parameters that fix the pose of the mechanism |
| R, P, U, S, C joints | Revolute (1 DOF), prismatic (1), universal (2), spherical (3), cylindrical (2) |
| Forward kinematics (FK) | Joint variables to end-effector pose |
| Inverse kinematics (IK) | End-effector pose to joint variables |
| Jacobian | Matrix that maps joint rates to end-effector twist (linear and angular velocity) and, by duality, end-effector wrench to joint torques |
| Singularity | Configuration where the Jacobian loses rank, so some motion directions are lost or some forces cannot be resisted |
| Wrench | Combined force and moment acting on the end effector |
| Payload-to-weight ratio | Rated payload divided by the mass of the moving structure |
| Repeatability vs accuracy | Scatter when returning to the same commanded pose vs error relative to the true commanded pose |

---

### Kinematic Fundamentals

#### Mobility (Kutzbach-Grübler Criterion)

For a mechanism with $N$ links (ground included), $J$ joints, joint $i$ having $f_i$ degrees of freedom, and $d$ equal to 6 for spatial motion or 3 for planar motion:

$$M = d\,(N-1-J) + \sum_{i=1}^{J} f_i$$

**Example**

| Mechanism | $N$ | $J$ | $\sum f_i$ | $M$ |
| --- | --- | --- | --- | --- |
| 6R serial arm | 7 | 6 | 6 | $6(7-1-6)+6 = 6$ |
| Planar 3-RRR parallel | 8 | 9 | 9 | $3(8-1-9)+9 = 3$ |
| Spatial 6-UPS hexapod | 14 | 18 | 36 | $6(14-1-18)+36 = 6$ |
| Spatial 6-SPS hexapod | 14 | 18 | 42 | $6(14-1-18)+42 = 12$ |

The 6-SPS result of 12 includes six idle rotations of the legs about their own axes (spherical joints at both ends allow this). Replacing one spherical joint per leg with a universal joint removes them, which is why 6-UPS is the usual kinematic description. The criterion also fails for **overconstrained** mechanisms, such as the Delta robot with its parallelogram legs, because redundant constraints are not counted correctly. Such mechanisms need screw-theory analysis or a geometric argument, and the formula should be treated as a first estimate only.

#### Kinematic Graph

A mechanism can be drawn as a graph with links as nodes and joints as edges. A serial chain is a path, a parallel mechanism contains independent paths between the same two nodes (closed loops), and a hybrid contains both.

```mermaid
flowchart LR
    subgraph S["Serial chain"]
        G1["Ground"] --> L1["Link 1"] --> L2["Link 2"] --> L3["Link 3"] --> E1["End effector"]
    end
    subgraph P["Parallel mechanism"]
        G2["Ground"] --> A1["Leg 1"] --> E2["Platform"]
        G2 --> A2["Leg 2"] --> E2
        G2 --> A3["Leg 3"] --> E2
    end
    subgraph H["Hybrid"]
        G3["Ground"] --> PM["Parallel module"] --> W["Serial wrist"] --> E3["Tool"]
    end
    subgraph C["Cable driven"]
        G4["Frame and winches"] -.-> K1["Cable 1 tension only"] -.-> E4["Platform"]
        G4 -.-> K2["Cable 2 tension only"] -.-> E4
        G4 -.-> K3["Cable 3 tension only"] -.-> E4
    end
```

#### Velocity Kinematics and Performance Indices

With $\dot{\mathbf{x}}=[\mathbf v^T,\ \boldsymbol\omega^T]^T$ the end-effector twist and $\dot{\mathbf q}$ the joint rates, a serial arm satisfies

$$\dot{\mathbf{x}}=\mathbf{J}(\mathbf q)\,\dot{\mathbf q},\qquad \boldsymbol\tau=\mathbf{J}^T\mathbf{w}$$

where $\mathbf w$ is the end-effector wrench and $\boldsymbol\tau$ the joint torques that resist it. Two indices are widely used:

- **Yoshikawa manipulability:** $w_m=\sqrt{\det(\mathbf J\mathbf J^T)}$, which vanishes at a singularity.
- **Condition number:** $\kappa=\sigma_{max}/\sigma_{min}$ (or its inverse, local isotropy), which measures how unevenly the mechanism transmits motion and force in different directions.

Both are meaningful only when the Jacobian has consistent units. Translation and rotation rows or columns mix meters and radians, so a **characteristic length** $L$ is used to normalize rotational terms before computing singular values.

---

### Serial Mechanisms

#### Structure and Variants

| Variant | Joint sequence | Typical property |
| --- | --- | --- |
| Articulated 6R | R-R-R-R-R-R | Large workspace, full orientation, dominant in industrial automation |
| SCARA | R-R-P-R | High stiffness vertically and compliance in the horizontal plane (the origin of the name), fast planar assembly |
| Cartesian / gantry | P-P-P (plus optional wrist) | Simple kinematics, very large work volumes, decoupled axes |
| Cylindrical / spherical | R-P-P, R-R-P | Legacy or niche designs |
| Redundant (7R and above) | Extra joints | Obstacle avoidance, singularity avoidance, joint-limit handling |

#### Forward Kinematics

Each joint contributes a homogeneous transform. With the standard Denavit-Hartenberg convention (joint angle $\theta_i$, offset $d_i$, link length $a_i$, twist $\alpha_i$):

$${}^{i-1}\mathbf T_i=\mathrm{Rot}_z(\theta_i)\,\mathrm{Trans}_z(d_i)\,\mathrm{Trans}_x(a_i)\,\mathrm{Rot}_x(\alpha_i)=
\begin{bmatrix}
c\theta_i & -s\theta_i c\alpha_i & s\theta_i s\alpha_i & a_i c\theta_i\\
s\theta_i & c\theta_i c\alpha_i & -c\theta_i s\alpha_i & a_i s\theta_i\\
0 & s\alpha_i & c\alpha_i & d_i\\
0 & 0 & 0 & 1
\end{bmatrix}$$



$${}^{0}\mathbf T_n=\prod_{i=1}^{n}{}^{i-1}\mathbf T_i$$

FK is a closed-form product and is always unique.

#### Inverse Kinematics

- A 6R arm with three consecutive joint axes intersecting at a point (a spherical wrist), or three parallel axes, admits a closed-form IK (Pieper's criterion). Such arms have up to 8 solutions (elbow up/down, shoulder left/right, wrist flip).
- A general 6R arm with no special geometry has at most 16 solutions, found by solving a polynomial system numerically.
- Redundant arms have a continuum of solutions, resolved with the pseudoinverse and null-space projection:

$$\dot{\mathbf q}=\mathbf J^{+}\dot{\mathbf x}+(\mathbf I-\mathbf J^{+}\mathbf J)\,\dot{\mathbf q}_0$$

where $\dot{\mathbf q}_0$ is a secondary objective such as joint-limit avoidance.

#### Singularities

- **Boundary singularities:** arm fully stretched or folded, where motion along the radial direction is lost.
- **Internal singularities:** for a spherical-wrist arm, the wrist singularity (axes 4 and 6 aligned) and the elbow and shoulder alignments. Near a singularity, small Cartesian velocities demand very large joint velocities.

**Example**

Planar 2R arm with link lengths $l_1=0.40\ \text{m}$ and $l_2=0.30\ \text{m}$. The Jacobian determinant is $\det(\mathbf J)=l_1 l_2\sin q_2$, which vanishes when the arm is fully stretched ($q_2=0$) or folded ($q_2=\pi$).

```python
import numpy as np

L1, L2 = 0.40, 0.30

def fk(q1, q2):
    return np.array([L1*np.cos(q1) + L2*np.cos(q1+q2),
                     L1*np.sin(q1) + L2*np.sin(q1+q2)])

def ik(x, y, elbow=+1):
    c2 = (x*x + y*y - L1**2 - L2**2) / (2*L1*L2)
    if abs(c2) > 1.0:
        return None
    q2 = elbow*np.arccos(c2)
    q1 = np.arctan2(y, x) - np.arctan2(L2*np.sin(q2), L1 + L2*np.cos(q2))
    return q1, q2

def jac(q1, q2):
    s1, c1 = np.sin(q1), np.cos(q1)
    s12, c12 = np.sin(q1+q2), np.cos(q1+q2)
    return np.array([[-L1*s1 - L2*s12, -L2*s12],
                     [ L1*c1 + L2*c12,  L2*c12]])

target = (0.50, 0.20)
for name, e in (("elbow-down", +1), ("elbow-up", -1)):
    q1, q2 = ik(*target, elbow=e)
    assert np.linalg.norm(fk(q1, q2) - np.array(target)) < 1e-12
    J = jac(q1, q2)
    w = abs(np.linalg.det(J))
    print(f"{name:10s} q1={np.degrees(q1):7.2f} deg q2={np.degrees(q2):7.2f} deg "
          f"det(J)={w:.4f}")

for q2d in (90.0, 30.0, 5.0, 0.0):
    J = jac(0.0, np.radians(q2d))
    sv = np.linalg.svd(J, compute_uv=False)
    print(f"q2={q2d:5.1f} deg  det(J)={np.linalg.det(J):+.4f}  "
          f"sigma_min/sigma_max={sv[-1]/sv[0]:.4f}")
```

**Output**



```
elbow-down q1= -11.52 deg q2=  80.41 deg det(J)=0.1183
elbow-up   q1=  55.12 deg q2= -80.41 deg det(J)=0.1183
q2= 90.0 deg  det(J)=+0.1200  sigma_min/sigma_max=0.4132
q2= 30.0 deg  det(J)=+0.0600  sigma_min/sigma_max=0.1109
q2=  5.0 deg  det(J)=+0.0105  sigma_min/sigma_max=0.0181
q2=  0.0 deg  det(J)=+0.0000  sigma_min/sigma_max=0.0000
```

Two IK solutions reach the same point, and the Jacobian degrades smoothly as the elbow straightens. At $q_2=5^\circ$ the smallest singular value is already under 2% of the largest, so the tool can barely move in one direction.

#### Structural Behavior of Serial Chains

- **Compliance accumulates:** stiffnesses of elements in series combine as $C_{total}=\sum_i C_i$. The tip stiffness is governed by the softest elements, which in geared robots are usually the joint transmissions (strain-wave or cycloidal reducers) rather than the links.
- **Joint compliance at the tip:** a joint of torsional stiffness $k_\theta$ at distance $L$ from the tip gives a tip stiffness of roughly $k_\theta/L^2$. An assumed $k_\theta=5\times10^4\ \text{N·m/rad}$ at $L=1\ \text{m}$ gives about $5\times10^4\ \text{N/m}$, or 0.05 N/µm.
- **Link bending:** a cantilever link deflects by $\delta=FL^3/(3EI)$. For an aluminum tube (outer diameter 60 mm, inner 52 mm, $E=70\ \text{GPa}$, so $I\approx2.77\times10^{-7}\ \text{m}^4$) of length 0.8 m under a 100 N tip load, $\delta\approx0.88\ \text{mm}$, and the tube has a mass of about 1.5 kg.
- **Error accumulation:** angular encoder and structural errors at proximal joints are multiplied by the distance to the tip (an error of $\epsilon$ rad at a joint 1 m from the tip becomes $\epsilon$ meters of tip error).
- **Moving mass:** actuators on the links must be accelerated by the proximal joints, so the moving mass is large relative to the payload. Industrial arms commonly carry payloads of only a few percent to around ten percent of their own mass [Inference: rule of thumb, varies widely by design].
- **Gravity loading:** link weight produces static joint torques, handled by gear ratio, counterbalance springs, or parallelogram counterbalance linkages.

---

### Parallel Mechanisms

#### Structure and Variants

In a parallel mechanism, a moving platform is connected to the base by $k\ge2$ kinematic chains (legs), each containing at least one actuated joint. Typical forms:

| Variant | Legs | DOF | Notes |
| --- | --- | --- | --- |
| Stewart-Gough hexapod | 6 UPS (or SPS) with actuated prismatic joints | 6 | Precision positioning, flight and driving simulators, machine tool and optics alignment |
| Delta | 3 RUU-type arms with parallelograms | 3 translations (plus an optional fourth rotation via a central shaft) | High-speed pick-and-place; actuators on the base, very light arms |
| Planar 3-RRR / 3-RPR | 3 legs in a plane | 3 (x, y, rotation) | Planar positioning stages |
| Spherical parallel (for example Agile Eye) | 3 RRR legs with axes meeting at a point | 3 rotations | Camera orienting, wrists |
| 3-PRS / tripod | 3 legs | 3 (one translation, two rotations) | Machining heads |

```mermaid
flowchart TD
    A["Parallel mechanism"] --> B["Fully parallel: one actuator per leg, DOF equals leg count"]
    A --> C["Translational: Delta, Orthoglide style"]
    A --> D["Rotational: spherical wrists"]
    A --> E["Redundant: extra legs or actuators"]
    B --> B1["6-UPS hexapod"]
    B --> B2["Planar 3-RRR / 3-RPR"]
    E --> E1["Removes internal singularities, adds internal forces"]
```

#### Kinematics: Easy Inverse, Hard Forward

For a hexapod with base joint positions $\mathbf a_i$, platform joint positions $\mathbf b_i$ in the platform frame, platform position $\mathbf p$, and rotation $\mathbf R$, the leg lengths follow directly from the pose:

$$l_i=\left\|\mathbf p+\mathbf R\mathbf b_i-\mathbf a_i\right\|$$

This IK is a closed-form, unique solution. Forward kinematics requires solving the same six equations for the six pose unknowns. The general Stewart-Gough platform has up to 40 solutions, real or complex, so FK is typically solved by Newton iteration starting from the previous pose, or by polynomial and homotopy methods for initialization. Sensor-based direct measurement of the platform pose is sometimes added to resolve assembly modes.

**Velocity relation.** Differentiating the leg equations gives, with $\hat{\mathbf s}_i$ the unit vector along leg $i$ from base to platform and $\mathbf r_i=\mathbf R\mathbf b_i$:

$$\dot l_i=\hat{\mathbf s}_i^T\mathbf v+(\mathbf r_i\times\hat{\mathbf s}_i)^T\boldsymbol\omega$$

Stacking the six rows gives the inverse Jacobian $\dot{\mathbf l}=\mathbf J_{inv}\dot{\mathbf x}$. The actuator force vector $\boldsymbol\tau$ that resists a platform wrench $\mathbf w$ satisfies $\mathbf w=\mathbf J_{inv}^T\boldsymbol\tau$.

#### Singularities

Gosselin and Angeles classified the singularities of the relation $\mathbf A\dot{\mathbf x}=\mathbf B\dot{\mathbf q}$:

| Type | Condition | Consequence |
| --- | --- | --- |
| Type I (inverse kinematic) | $\det\mathbf B=0$ | Loss of mobility, typically at the workspace boundary |
| Type II (direct kinematic) | $\det\mathbf A=0$ | The platform gains an uncontrolled motion even with all actuators locked, and cannot resist certain wrenches; these can occur inside the workspace |
| Type III | Both | Special geometries |

Type II singularities are the characteristic hazard of parallel robots: stresses in the legs can become unbounded. Designs avoid them by workspace restriction, extra (redundant) legs or actuators, or additional sensing.

#### Stiffness

With leg-level (actuator plus joint plus strut) stiffness $k$ along each axis, and neglecting geometric (preload) stiffness terms, the platform stiffness matrix is

$$\mathbf K=\mathbf J_{inv}^T\,\mathrm{diag}(k_i)\,\mathbf J_{inv}$$

**Example**

Hexapod geometry: base joint radius 0.30 m at angles $-15^\circ,15^\circ,105^\circ,135^\circ,225^\circ,255^\circ$; platform joint radius 0.15 m at angles $315^\circ,45^\circ,75^\circ,165^\circ,195^\circ,285^\circ$ (legs cross between adjacent joint pairs); home height 0.30 m. Leg stiffness is assumed to be 5 N/µm. Rotational columns of the Jacobian are divided by the characteristic length 0.15 m before computing singular values.

```python
import numpy as np

def rot_zyx(roll, pitch, yaw):
    cr, sr = np.cos(roll), np.sin(roll)
    cp, sp = np.cos(pitch), np.sin(pitch)
    cy, sy = np.cos(yaw), np.sin(yaw)
    Rx = np.array([[1, 0, 0], [0, cr, -sr], [0, sr, cr]])
    Ry = np.array([[cp, 0, sp], [0, 1, 0], [-sp, 0, cp]])
    Rz = np.array([[cy, -sy, 0], [sy, cy, 0], [0, 0, 1]])
    return Rz @ Ry @ Rx

def ring(radius, angles_deg, z=0.0):
    a = np.radians(angles_deg)
    return np.stack([radius*np.cos(a), radius*np.sin(a), np.full_like(a, z)], axis=1)

A = ring(0.30, [-15, 15, 105, 135, 225, 255])    # base joints (world frame)
B = ring(0.15, [315, 45, 75, 165, 195, 285])     # platform joints (platform frame)
CHAR_LEN = 0.15                                   # characteristic length for unit normalization (m)

def inverse_kinematics(p, R):
    r = (R @ B.T).T                               # platform joints, world orientation
    legs = p + r - A
    L = np.linalg.norm(legs, axis=1)
    return L, legs / L[:, None], r

def inverse_jacobian(p, R):
    L, s, r = inverse_kinematics(p, R)
    return np.hstack([s, np.cross(r, s)]), L      # rows: [s^T, (r x s)^T]

home_p, home_R = np.array([0.0, 0.0, 0.30]), np.eye(3)
pose_p = np.array([0.02, -0.01, 0.32])
pose_R = rot_zyx(np.radians(5), np.radians(3), np.radians(2))

for name, (p, R) in (("home", (home_p, home_R)), ("pose", (pose_p, pose_R))):
    Jinv, L = inverse_jacobian(p, R)
    Js = Jinv.copy(); Js[:, 3:] /= CHAR_LEN       # normalize units (omega*L has velocity units)
    sv = np.linalg.svd(Js, compute_uv=False)
    K = Jinv.T @ (5.0e6 * np.eye(6)) @ Jinv       # K = J^T Kq J, Kq = 5 N/um per leg (assumed)
    print(f"{name}: leg lengths (m) = {np.round(L, 4)}")
    print(f"      stroke used: min={L.min():.4f} max={L.max():.4f}")
    print(f"      sigma_min/sigma_max = {sv[-1]/sv[0]:.3f}")
    print(f"      K_zz = {K[2,2]/1e6:.2f} N/um  K_xx = {K[0,0]/1e6:.2f} N/um")
```

**Output**



```
home: leg lengths (m) = [0.3529 0.3529 0.3529 0.3529 0.3529 0.3529]
      stroke used: min=0.3529 max=0.3529
      sigma_min/sigma_max = 0.327
      K_zz = 21.68 N/um  K_xx = 4.16 N/um
pose: leg lengths (m) = [0.3466 0.3649 0.3879 0.3906 0.3716 0.363]
      stroke used: min=0.3466 max=0.3906
      sigma_min/sigma_max = 0.295
      K_zz = 22.38 N/um  K_xx = 3.98 N/um
```

Six legs, each assumed to be 5 N/µm, produce about 22 N/µm of vertical platform stiffness and about 4 N/µm of lateral stiffness. The legs are steep, so vertical loads are shared almost axially. Directional stiffness is strongly anisotropic, and lateral stiffness depends on leg inclination. The stiffness figures depend on the assumed leg stiffness, which in practice is limited by actuators, joints, and bearings rather than by the strut material itself. Changing the joint layout (pair spacing, radii, height) changes these ratios, and a poor layout can be close to singular even at the home pose.

#### Structural Behavior of Parallel Mechanisms

- **Load sharing:** legs are designed as two-force members loaded mainly in tension or compression, which favors slender, light struts and high payload-to-weight ratios.
- **Strut stiffness is rarely the limit:** a steel strut of 20 mm diameter and 0.5 m length has an axial stiffness $EA/L\approx1.3\times10^8\ \text{N/m}$ (about 130 N/µm), far above typical actuator and joint stiffness.
- **Buckling:** a pinned-pinned strut buckles at the Euler load $P_{cr}=\pi^2EI/L^2$, which for the same steel strut is about 65 kN. Long, thin struts in compression must be checked against this limit.
- **Joints dominate error:** ball joints and universal joints carry clearance and friction. Preloaded joints, or flexure joints for small strokes, are used for precision.
- **Low moving mass and high acceleration:** actuators sit on the base, so moving parts are light. Vendors of Delta robots commonly quote pick rates above 100 cycles per minute for light payloads, but this depends strongly on payload and stroke.
- **Limited workspace and orientation range:** the workspace is small relative to the footprint, and the tilt range of a hexapod is typically limited to tens of degrees because of joint limits and leg collisions [Inference: depends on joint design].
- **Calibration sensitivity:** because every leg contributes, geometric errors in joint positions and leg-length offsets map into platform error and must be calibrated (for example with a laser tracker).
- **Thermal effects:** all legs grow with temperature. Low-expansion materials are used for precision hexapods, and a symmetric layout reduces drift.

---

### Hybrid Mechanisms

#### Architectures

| Architecture | Description | Examples |
| --- | --- | --- |
| Parallel module in series with a serial module | A stiff 3-DOF parallel head carries a 2-DOF or 3-DOF serial wrist | Tricept-type machining heads, Delta robots with a central rotation shaft |
| Serial chains connected in parallel | Several arms hold one object, forming closed loops through the object | Dual-arm manipulation, cooperative arms carrying a large part |
| Closed loops inside a serial arm | Parallelogram or four-bar linkages in an otherwise open chain | Palletizing robots with parallelogram links, excavators (hydraulic cylinders form loops) |
| Macro-micro | A long-stroke, low-precision axis (gantry or arm) carries a short-stroke, high-precision stage | Wafer handling, precision dispensing, optical alignment on a gantry |
| Rigid plus cable | Cables position a coarse platform, and a small rigid stage or Stewart platform refines it | The feed support of the FAST radio telescope |
| Mobile manipulator | A mobile base (possibly holonomic) in series with an arm | Warehouse and service robots |
| Legged robots in stance | Serial legs form a closed chain through the ground and body | Quadrupeds and humanoids when several feet are in contact |

#### Design Rationale

Parallel modules are attractive for translation: high stiffness and speed. Serial wrists are attractive for orientation: large angular range. A parallel head with a serial wrist therefore can give machine-tool stiffness over a compact footprint with an orientation range that a pure parallel design would not achieve. The interface between modules must carry the wrist and payload loads, so the stiffness budget should be allocated across both modules.

#### Kinematics and Control

- **Cascaded kinematics:** the overall transform is the product of the parallel-module transform and the serial-module transform, and the Jacobians combine block-wise.
- **Redundancy resolution:** when a macro axis and a micro axis can both produce a motion, a weighted pseudoinverse distributes the motion:

$$\dot{\mathbf q}=\mathbf W^{-1}\mathbf J^T\left(\mathbf J\mathbf W^{-1}\mathbf J^T\right)^{-1}\dot{\mathbf x}$$

A large weight on a heavy, slow axis makes it move less, leaving fast fine motion to the light axis.

- **Cooperative arms:** with a rigid grasp, the twist of each arm's end effector, expressed at a common point on the object, must equal the object twist (so $\mathbf J_1\dot{\mathbf q}_1=\mathbf J_2\dot{\mathbf q}_2$ in a consistent frame). The forces also admit an internal (squeezing) component that does no work on the object and must be regulated.
- **Closed-loop constraints in arms:** parallelogram loops add constraint equations that keep certain link orientations fixed. Controllers use the reduced (independent) coordinates, and FK/IK must respect the loop closure.

**Key Points**

- Hybrids inherit the failure modes of both parents: serial wrist singularities plus parallel Type II singularities.
- Each interface adds compliance and backlash, and the combined stiffness is governed by series compliance across interfaces.
- Modular hybrid design needs a clear allocation: which module provides range, which provides stiffness, and which provides precision.

---

### Cable-Driven Mechanisms

Cable-driven systems come in two structurally different forms:

1. **Cable-driven parallel robots (CDPRs):** a platform suspended by $m$ cables from a fixed frame, each cable wound on a winch.
2. **Tendon or Bowden-cable transmissions:** cables route motion and force from remote actuators to joints of a serial or hand-like structure. Examples include the Barrett WAM arm, wristed surgical instruments, tendon-driven hands, and soft exosuits.

#### CDPR Kinematics

Let $\mathbf a_i$ be the cable exit point on the frame (winch or pulley), $\mathbf b_i$ the attachment point on the platform in the platform frame, $\mathbf r_i=\mathbf R\mathbf b_i$, and

$$l_i=\left\|\mathbf a_i-\mathbf p-\mathbf r_i\right\|,\qquad \hat{\mathbf u}_i=\frac{\mathbf a_i-\mathbf p-\mathbf r_i}{l_i}$$

As in the parallel case, the inverse kinematics is closed-form (each cable length is computed from the pose). The forward kinematics is a nonlinear system with multiple solutions and is solved iteratively.

**Structure matrix.** With $\hat{\mathbf u}_i$ pointing from the platform to the anchor, the cable-length rates and the wrench produced by the cable tensions $f_i\ge0$ are related by

$$\dot{\mathbf l}=-\mathbf A\dot{\mathbf x},\qquad \mathbf w_c=\mathbf A^T\mathbf f,\qquad \mathbf A=\begin{bmatrix}\hat{\mathbf u}_1^T & (\mathbf r_1\times\hat{\mathbf u}_1)^T\\ \vdots & \vdots\\ \hat{\mathbf u}_m^T & (\mathbf r_m\times\hat{\mathbf u}_m)^T\end{bmatrix}$$

Static equilibrium with an external wrench $\mathbf w_e$ (gravity included) and the dynamic equation are

$$\mathbf A^T\mathbf f+\mathbf w_e=\mathbf 0,\qquad \mathbf M(\mathbf x)\ddot{\mathbf x}+\mathbf C(\mathbf x,\dot{\mathbf x})=\mathbf A^T\mathbf f+\mathbf w_e$$

#### Classification by Cable Count

For a platform with $n$ degrees of freedom and $m$ cables:

| Class | Condition | Behavior |
| --- | --- | --- |
| Under-constrained (suspended) | $m\le n$ | Relies on gravity or an external load to keep cables taut; the pose is not fully determined by cable lengths alone |
| Fully constrained | $m=n+1$ | Can resist any wrench in part of the workspace; the tension solution has a one-dimensional freedom |
| Redundantly constrained | $m>n+1$ | Larger wrench-feasible workspace, more freedom to optimize tensions, more stiffness, more winches |

A spatial 6-DOF CDPR that must resist arbitrary loads therefore needs at least seven cables, and eight is a common choice for a box-like frame.

#### Unilateral Constraint and Wrench-Feasible Workspace

Cables cannot push, so the tension must stay within limits $f_{min}\le f_i\le f_{max}$, with $f_{min}>0$ to avoid slack and $f_{max}$ set by the cable, winch, and frame. Three workspace definitions matter:

- **Geometric (reachable) workspace:** poses where cable lengths are feasible and no collision occurs.
- **Wrench-closure workspace:** poses where $\mathrm{rank}(\mathbf A)=n$ and a strictly positive tension vector exists in the null space of $\mathbf A^T$, so the platform can resist any wrench with sufficiently large tensions.
- **Wrench-feasible workspace:** poses where a tension vector within $[f_{min},f_{max}]$ can balance a specified set of wrenches (payload, process forces, inertia).

#### Tension Distribution

For $m>n$, the equilibrium equation has infinitely many solutions $\mathbf f=\mathbf f_p+\mathbf N\boldsymbol\lambda$ with $\mathbf N$ spanning the null space of $\mathbf A^T$. Common choices are the minimum 2-norm solution, a solution with the minimum tension equal to $f_{min}$, or a quadratic or linear program with the bounds as constraints. Since jumps in the tension solution excite vibration, real-time algorithms add continuity requirements.

**Example**

A 2-DOF point-mass payload of 2 kg (weight wrench $[0,-19.62]\ \text{N}$) hangs in a 1 m by 1 m frame from three cables with anchors at $(0,1)$, $(1,1)$, and $(0.5,0)$ (so $m=n+1$). Tension limits are 10 N to 200 N. For $m=n+1$ the null space is one-dimensional, so the feasible tension set is an interval along that direction.

```python
import numpy as np

anchors = np.array([[0.0, 1.0], [1.0, 1.0], [0.5, 0.0]])   # 3 cables, 2-DOF point mass
mass, g = 2.0, 9.81
w_ext = np.array([0.0, -mass * g])                          # gravity wrench on the platform
F_MIN, F_MAX = 10.0, 200.0                                  # tension limits (N)

def tension_distribution(p):
    d = anchors - p
    L = np.linalg.norm(d, axis=1)
    U = (d / L[:, None]).T                                  # columns = unit vectors toward anchors
    f_p = np.linalg.lstsq(U, -w_ext, rcond=None)[0]         # min-norm solution of U f = -w
    n = np.cross(U[0], U[1]); n /= np.linalg.norm(n)        # 1-D null space (m - n = 1)
    lo, hi = -np.inf, np.inf
    for i in range(3):
        if abs(n[i]) < 1e-12:
            if not (F_MIN <= f_p[i] <= F_MAX):
                return L, n, None
            continue
        a, b = (F_MIN - f_p[i]) / n[i], (F_MAX - f_p[i]) / n[i]
        lo, hi = max(lo, min(a, b)), min(hi, max(a, b))
    if lo > hi:
        return L, n, None
    lam = np.clip(0.0, lo, hi)                              # f_p is orthogonal to n, so lam=0 is min-norm
    return L, n, f_p + lam * n

for p in ([0.5, 0.5], [0.5, 0.1], [0.35, 0.5], [0.25, 0.5], [0.9, 0.05]):
    L, n, f = tension_distribution(np.array(p))
    same_sign = bool(np.all(n > 0) or np.all(n < 0))
    if f is None:
        print(f"p={p}  lengths={np.round(L, 3)}  null-space same sign={same_sign}  -> NO feasible tension set")
    else:
        d = anchors - np.array(p); U = (d / np.linalg.norm(d, axis=1)[:, None]).T
        res = np.linalg.norm(U @ f + w_ext)
        print(f"p={p}  lengths={np.round(L, 3)}  tensions={np.round(f, 1)} N  residual={res:.1e}")
```

**Output**



```
p=[0.5, 0.5]  lengths=[0.707 0.707 0.5  ]  tensions=[20.9 20.9 10. ] N  residual=3.7e-15
p=[0.5, 0.1]  lengths=[1.03 1.03 0.1 ]  tensions=[16.9 16.9 10. ] N  residual=3.6e-15
p=[0.35, 0.5]  lengths=[0.61  0.82  0.522]  tensions=[24.9 14.4 10. ] N  residual=2.2e-15
p=[0.25, 0.5]  lengths=[0.559 0.901 0.559]  null-space same sign=False  -> NO feasible tension set
p=[0.9, 0.05]  lengths=[1.309 0.955 0.403]  null-space same sign=False  -> NO feasible tension set
```

The feasible poses are those inside the triangle of anchors, where the null-space direction has consistent sign. At $(0.25,0.5)$ the payload sits on the triangle edge, and at $(0.9,0.05)$ it is outside, so no positive tension set exists even though cable lengths are geometrically valid. This is the difference between the geometric workspace and the wrench-closure workspace.

#### Cable Modeling and Structural Behavior

- **Elasticity:** a cable of length $l$, cross-section $A$, and effective modulus $E$ has stiffness $k=EA/l$, which falls as the cable lengthens. The effective modulus of a wire rope is lower than that of solid steel and depends on construction [Inference]. Synthetic fibers such as UHMWPE offer high strength per weight at lower modulus and with creep.
- **Platform stiffness:** the stiffness matrix combines an elastic term and a geometric term due to pretension:

$$\mathbf K\approx\mathbf A^T\mathrm{diag}(k_i)\,\mathbf A+\mathbf K_g$$

where $\mathbf K_g$ depends on the cable tensions. Raising the pretension raises stiffness but loads the frame and winches.

- **Sag:** for a horizontal span $l$ with cable weight per unit length $w_c$ and horizontal tension $H$, the maximum sag of the shallow-parabola approximation is $y_{max}\approx w_cl^2/(8H)$. For $l=10\ \text{m}$, $w_c=0.05\ \text{kg/m}\times9.81=0.49\ \text{N/m}$, and $H=500\ \text{N}$, the sag is about 12 mm. When sag is significant, the straight-line cable model fails and an elastic catenary model is used.
- **Cable vibration:** the fundamental transverse frequency of a taut cable is $f_1=\frac{1}{2l}\sqrt{T/\mu}$, where $\mu$ is the mass per unit length. With $l=10\ \text{m}$, $T=500\ \text{N}$, and $\mu=0.05\ \text{kg/m}$, $f_1=5\ \text{Hz}$. Platform modes arise from the cable stiffness and platform mass, $f\approx\frac{1}{2\pi}\sqrt{k/m}$. Long cables therefore have low natural frequencies, which limits bandwidth.
- **Winch and pulley kinematics:** with a single-layer grooved drum of radius $r$, the length change is $\Delta l=r\,\Delta\theta$. Multi-layer winding changes the effective radius, and swivelling pulleys add a wrap length to $l_i$. Both should be modeled for accuracy.
- **Frame structure:** a large frame flexes under cable tension, and its stiffness and natural frequency enter the overall stiffness. The exit-point positions $\mathbf a_i$ must be calibrated.
- **Other effects:** cable creep and stretch over time, friction at pulleys, and cable wear and fatigue.

#### Tendon and Bowden-Cable Transmissions

Tendon-driven serial joints use moment arms to convert tendon tension into joint torque:

$$\boldsymbol\tau=\mathbf R\,\mathbf f,\qquad \mathbf f\ge\mathbf 0$$

where $\mathbf R$ ($n\times m$) holds the pulley radii or moment arms. Producing torque in both directions on all $n$ joints with positive tensions requires $m\ge n+1$ tendons, the same counting argument as for CDPRs. Antagonistic pairs also allow joint stiffness to be adjusted through co-contraction.

A Bowden cable (cable inside a sheath) transmits force around bends, but friction accumulates with the total bend angle $\theta$. With friction coefficient $\mu$ the capstan relation gives

$$T_{out}=T_{in}\,e^{-\mu\theta}$$

For an assumed $\mu=0.1$ and a total bend of $180^\circ$ ($\theta=\pi$), $T_{out}/T_{in}=e^{-0.314}\approx0.73$, so 27% of the force is lost, in addition to backlash and hysteresis. Tendon transmissions therefore need tension sensing or compensation if precise force or position control is required.

#### Safety Considerations

- Cable failure releases stored elastic energy and may drop the platform, so the design needs redundancy, overload detection, and a fail-safe (brakes on winches, safe payload path).
- Cables cross the workspace, creating collision and entanglement hazards for people and equipment. Monitor tension and cable length for anomalies.
- Keep cable tensions within the winch and anchor ratings at every pose, including during emergency stops.

---

### Comparison

Values are qualitative and typical; specific designs vary widely.

| Attribute | Serial | Parallel | Hybrid | Cable driven |
| --- | --- | --- | --- | --- |
| Workspace vs footprint | Large | Small | Medium | Very large |
| Orientation range | Large | Limited | Large (via serial wrist) | Limited for full 6-DOF, larger for translation |
| Stiffness | Low to moderate (compliances add) | High (legs share load) | Depends on interfaces | Low to moderate, tension dependent |
| Moving mass | High (actuators on links) | Low (actuators on base) | Mixed | Very low |
| Speed and acceleration | Moderate | High | Mixed | High for light platforms, limited by vibration |
| Payload-to-weight ratio | Low | High | Moderate | High over large spans |
| Inverse kinematics | Closed form for common geometries | Simple and unique | Mixed | Simple and unique |
| Forward kinematics | Simple | Hard, multiple solutions | Mixed | Hard, multiple solutions |
| Singularities | Boundary and internal | Adds Type II inside the workspace | Both | Wrench-infeasible regions and slack cables |
| Error behavior | Errors accumulate along the chain | Errors average, but clearances and geometry need calibration | Interface errors add | Cable stretch, sag, and anchor position errors |
| Typical uses | General manufacturing, welding, assembly, palletizing | Pick-and-place, simulators, precision positioning | Machining heads, cooperative handling, macro-micro stages | Large-scale handling, camera systems, facade and stage automation |

---

### Selection Guide

```mermaid
flowchart TD
    A["Define task: DOF, workspace, payload, accuracy, speed"] --> B{"Large workspace relative to footprint?"}
    B -- "Yes" --> C{"Very large span, light payload, low stiffness acceptable?"}
    C -- "Yes" --> D["Cable driven parallel robot"]
    C -- "No" --> E["Serial arm or gantry"]
    B -- "No" --> F{"High stiffness, speed or accuracy needed at compact size?"}
    F -- "Yes" --> G{"Large orientation range needed?"}
    G -- "Yes" --> H["Hybrid: parallel positioning plus serial wrist"]
    G -- "No" --> I["Parallel mechanism: Delta, hexapod or planar"]
    F -- "No" --> J["Serial arm: articulated, SCARA or Cartesian"]
```

| Requirement | Suggested direction | Reason |
| --- | --- | --- |
| Reach around obstacles, full orientation, general-purpose | Articulated 6R (or 7R) | Large workspace and dexterity |
| Fast vertical assembly in a plane | SCARA | Stiff vertically, fast planar motion |
| Very large linear work volume, simple control | Cartesian gantry | Decoupled axes, modular length |
| Light payloads at very high cycle rates | Delta | Low moving mass, base-mounted actuators |
| Micro-positioning with 6 DOF and high stiffness | Hexapod | Load sharing, compact |
| High-stiffness machining with orientation range | Hybrid parallel head with wrist | Stiff positioning and wrist reach |
| Stadium, warehouse, or facade scale, light platform | Cable driven parallel robot | Large workspace at low structural mass |
| Remote actuation, light distal links, sealed or sterile distal end | Tendon-driven transmission | Actuators away from joints |

---

### Structural Design Considerations

1. **Stiffness budget:** identify the compliance contributors (joint transmissions, bearings, links, base or frame, cables) and allocate targets by the topology. For serial chains the joint transmissions dominate. For parallel ones the legs' actuators and joints dominate. For CDPRs the cables and frame do.
2. **Natural frequency:** the first mode $f_1\approx\frac{1}{2\pi}\sqrt{k/m}$ sets the achievable servo bandwidth. Parallel mechanisms typically have higher $f_1$ because of low moving mass, and CDPRs lower.
3. **Backlash and clearance:** serial joints with gear trains, parallel joints with ball sockets, and cable systems with slack each require a preload strategy.
4. **Gravity and counterbalance:** serial arms use springs or parallelogram linkages. Parallel platforms support weight axially. Cable platforms rely on pretension and gravity direction.
5. **Collision and range limits:** hexapod legs collide with each other and with the platform, and joints have angular limits. Cables can collide with the platform or the environment.
6. **Thermal stability:** symmetric layouts and low-expansion materials reduce drift, especially in precision parallel stages.
7. **Calibration:** serial arms calibrate kinematic parameters (for example DH errors), parallel mechanisms calibrate joint locations and leg offsets, and CDPRs calibrate anchor positions, pulley geometry, and cable length references.
8. **Manufacturability and cost:** parallel mechanisms use many precision joints, cable systems need large frames and winch synchronization, and hybrids need well-defined interfaces.

---

### Validation and Testing

- **Kinematic verification:** compare FK against measured poses from a laser tracker or motion capture, and confirm that every IK solution reproduces the commanded pose.
- **Workspace verification:** map the reachable, dexterous, and (for cables) wrench-feasible regions experimentally, including joint limit and collision limit checks.
- **Stiffness identification:** apply known static loads in several directions and measure deflection. Compare with the stiffness matrix model and the modal test results.
- **Performance criteria:** industrial manipulators are commonly evaluated with the ISO 9283 pose accuracy and repeatability tests. Typical datasheet repeatability values for industrial arms are small fractions of a millimeter, but absolute accuracy without calibration is usually worse [Inference: varies by model].
- **Singularity testing:** verify controller behavior near singularities (speed limiting, damping, or avoidance).
- **Cable-specific tests:** tension measurement at all cables, slack detection, winch synchronization, cable stretch and creep over time, and fault injection (cable break, winch stall).

| Failure mode | Effect | Typical mitigation |
| --- | --- | --- |
| Serial wrist or elbow singularity | Large joint velocities, loss of a motion direction | Path planning away from singularities, damped least squares |
| Parallel Type II singularity | Uncontrolled platform motion, leg overload | Workspace limits, redundant actuation, pose sensing |
| Joint clearance or backlash | Positioning error, vibration | Preloaded joints, calibration, flexure joints |
| Strut buckling | Structural failure | Euler check with margin, larger section |
| Slack cable | Loss of control, platform swing | Minimum tension enforcement, tension sensing |
| Cable break | Platform drop or swing | Safety factor, redundant cables, brakes |
| Bowden friction and hysteresis | Force and position errors | Tension sensors, friction compensation, short and straight routing |

---

### Design Checklist

1. Define the task in terms of required DOF, workspace shape and size, payload, stiffness, accuracy, speed, and footprint limits.
2. Identify which requirement dominates (reach, stiffness, speed, or workspace size) and shortlist the structure families that favor it.
3. Count mobility with the Kutzbach-Grübler criterion and check for overconstraint and idle DOF.
4. Derive FK, IK, and the Jacobian, and map singularities, manipulability, and condition number over the workspace using a consistent characteristic length.
5. For cables, compute the wrench-feasible workspace and the tension distribution, and include cable elasticity, sag, and vibration modes.
6. Build a stiffness and compliance budget from joints, links, actuators, frame, and cables, and compute the first natural frequency.
7. Check buckling, fatigue, and thermal drift of critical members.
8. Plan calibration and the measurement equipment needed before detailed design is frozen.
9. Define safe-state behavior for each failure mode, especially for cable breakage and singularity approach.

**Conclusion**

Serial, parallel, hybrid, and cable-driven structures are different answers to the same tradeoff between reach, stiffness, speed, and structural mass. Serial chains give workspace and dexterity, parallel mechanisms give stiffness and speed at compact size, hybrids allocate each function to the structure best suited for it, and cables give the largest workspaces at the lowest moving mass with the constraint that they can only pull. The kinematic model (mobility, Jacobian, singularity map, and for cables the wrench-feasible workspace) and the structural model (stiffness budget, natural frequency, buckling, and calibration) must be developed together, because the topology determines how errors, loads, and flexibility propagate through the design.

**Related Topics**

- Screw theory and Lie-group methods for mobility analysis of overconstrained mechanisms
- Dimensional synthesis and multi-objective optimization of parallel mechanisms
- Kinematic calibration methods (laser tracker, vision, and self-calibration)
- Actuation redundancy and internal-force control in parallel and cable robots
- Elastic catenary models and dynamic modeling of cable-driven parallel robots
- Flexure-based and compliant mechanisms for precision parallel stages
- Stiffness modeling and modal analysis of robot structures
- Reconfigurable and modular cable robots