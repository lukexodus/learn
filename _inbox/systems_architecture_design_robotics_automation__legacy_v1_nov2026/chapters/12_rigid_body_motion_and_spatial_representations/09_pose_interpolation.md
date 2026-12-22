## Pose Interpolation


### Overview

Pose interpolation is the problem of generating a continuous family of rigid-body poses $T(s) \in SE(3)$, parameterized by $s \in [0,1]$ (or by time $t$), that connects one or more given key poses. A pose combines a position $\mathbf{p} \in \mathbb{R}^3$ and an orientation $R \in SO(3)$. Because $SO(3)$ and $SE(3)$ are curved manifolds rather than vector spaces, naive component-wise linear interpolation of matrices or angles does not yield valid rotations, constant angular speed, or geometrically meaningful paths.

Pose interpolation underpins:

- Cartesian motion planning (linear and circular tool paths for manipulators)
- Trajectory generation for mobile manipulators and aerial vehicles
- Animation, teleoperation smoothing, and sensor-fusion timestamp alignment (e.g., interpolating IMU/camera/lidar poses at measurement timestamps)
- Visual servoing, SLAM pose-graph resampling, and motion retargeting

**Key Points**

- Position interpolates in a vector space; orientation interpolates on a manifold.
- Euler-angle interpolation suffers from gimbal singularities and non-uniform angular velocity.
- Quaternion SLERP gives the constant-speed shortest geodesic between two orientations.
- Screw (SE(3) geodesic) interpolation couples rotation and translation; decoupled interpolation does not.
- Smooth multi-waypoint paths need higher-order methods (SQUAD, splines on $SO(3)$, cumulative B-splines).
- Time parameterization (velocity/acceleration profiles) is separate from path geometry.

---

### Pose Representations Relevant to Interpolation

| Representation | Dimension | Singularities | Interpolation Suitability |
| --- | --- | --- | --- |
| Euler angles (e.g., ZYX) | 3 | Gimbal lock | Poor; path depends on convention, non-uniform velocity |
| Rotation matrix | 9 (6 constraints) | None | Linear blending leaves $SO(3)$; needs re-orthonormalization |
| Axis-angle / rotation vector | 3 | At $\theta = \pi$ (wrap) | Good locally via logarithm map |
| Unit quaternion | 4 (1 constraint) | None (double cover: $q \equiv -q$) | Excellent: SLERP, NLERP, SQUAD |
| Homogeneous transform | 16 | None | Requires Lie-group operations |
| Dual quaternion | 8 | None | Screw-consistent blending (DLB, ScLERP) |
| Twist / se(3) vector | 6 | At rotation $\pi$ | Excellent for geodesic and spline interpolation |

---

### Position Interpolation

Position lives in $\mathbb{R}^3$, so standard vector-space techniques apply.

**Linear interpolation (LERP):**

$$\mathbf{p}(s) = (1-s)\,\mathbf{p}_0 + s\,\mathbf{p}_1, \quad s \in [0,1]$$

**Cubic Hermite** (given endpoint positions and velocities):

$$\mathbf{p}(s) = h_{00}(s)\mathbf{p}_0 + h_{10}(s)\Delta\,\mathbf{m}_0 + h_{01}(s)\mathbf{p}_1 + h_{11}(s)\Delta\,\mathbf{m}_1$$

with basis functions

$$h_{00}=2s^3-3s^2+1,\quad h_{10}=s^3-2s^2+s,\quad h_{01}=-2s^3+3s^2,\quad h_{11}=s^3-s^2$$

where $\Delta$ is the segment duration and $\mathbf{m}_0, \mathbf{m}_1$ are endpoint velocities.

Other common choices: Catmull-Rom splines (C1, passes through waypoints), cubic/quintic polynomials (C2 or higher, specified boundary velocity and acceleration), B-splines (local control, C2 for cubic), and minimum-jerk or minimum-snap polynomials for aerial robots.

---

### Orientation Interpolation

#### Why Component-Wise Methods Fail

Linearly blending two rotation matrices $R(s) = (1-s)R_0 + sR_1$ generally produces a matrix that is not orthogonal (it shrinks toward a non-rotation, e.g., halfway between $0°$ and $180°$ about the same axis yields a singular-like matrix). Euler-angle blending produces paths whose angular velocity varies and whose shape changes when the convention (e.g., XYZ vs. ZYX) changes.

#### Geodesic Interpolation on SO(3)

The shortest path between $R_0$ and $R_1$ under the bi-invariant metric is

$$R(s) = R_0 \exp\!\big(s \,\log(R_0^{\top}R_1)\big)$$

where $\log(R)$ returns the skew-symmetric matrix $[\boldsymbol{\omega}]_\times$ with $\|\boldsymbol{\omega}\| = \theta$, the rotation angle:

$$\theta = \arccos\!\left(\frac{\operatorname{tr}(R) - 1}{2}\right)$$

The Rodrigues formula recovers the exponential:

$$\exp([\hat{\boldsymbol{\omega}}]_\times\theta) = I + \sin\theta\,[\hat{\boldsymbol{\omega}}]_\times + (1-\cos\theta)\,[\hat{\boldsymbol{\omega}}]_\times^2$$

This path has constant angular velocity $\|\boldsymbol{\omega}\|/\Delta t$ and is a great circle on the unit sphere of quaternions.

#### Quaternion SLERP

For unit quaternions $q_0, q_1$ with $\cos\Omega = q_0 \cdot q_1$:

$$\operatorname{slerp}(q_0, q_1; s) = \frac{\sin((1-s)\Omega)}{\sin\Omega}\,q_0 + \frac{\sin(s\Omega)}{\sin\Omega}\,q_1$$

Equivalent Lie form: $q(s) = q_0 \otimes (q_0^{-1} \otimes q_1)^{s}$.

**Practical details:**

1. **Shortest path:** If $q_0 \cdot q_1 < 0$, negate $q_1$ (since $q$ and $-q$ encode the same rotation). Otherwise the interpolation travels the long way around.
2. **Small-angle fallback:** When $\sin\Omega \to 0$ (e.g., $q_0 \cdot q_1 > 0.9995$), fall back to NLERP to avoid division by near-zero.
3. **Constant speed:** SLERP has uniform angular speed in $s$; NLERP does not, though its speed variation is small for small angles.

#### NLERP (Normalized LERP)

$$\operatorname{nlerp}(q_0,q_1;s) = \frac{(1-s)q_0 + sq_1}{\|(1-s)q_0 + sq_1\|}$$

It is cheaper than SLERP, follows the same path (same great-circle arc) but with non-constant angular velocity. Frequently adequate when consecutive samples are close together.

#### Comparison of Orientation Methods

| Method | Path | Angular Speed | Cost | Continuity |
| --- | --- | --- | --- | --- |
| Euler LERP | Convention-dependent | Non-uniform | Lowest | C0 |
| Matrix LERP + re-orthonormalize | Approximate | Non-uniform | Medium | C0 |
| NLERP | Great-circle arc | Non-uniform | Low | C0 |
| SLERP | Great-circle arc | Constant | Medium | C0 |
| SQUAD | Smooth curve through keys | Varies | Higher | C1 |
| Cumulative B-spline on $SO(3)$ | Approximating curve | Smooth | Higher | C2 (cubic) |

---

### Rigid Transform Interpolation

#### Decoupled Interpolation

Interpolate translation and rotation independently with a shared parameter $s$:

$$\mathbf{p}(s) = (1-s)\mathbf{p}_0 + s\mathbf{p}_1, \qquad q(s) = \operatorname{slerp}(q_0, q_1; s)$$

This is simple, predictable in Cartesian space (the tool tip moves on a straight line), and the standard choice in industrial robot linear moves (e.g., "MoveL"-style motions). The motion is not a screw motion and depends on the choice of reference frame in which the position is expressed.

#### Screw (SE(3) Geodesic) Interpolation

Given $T_0, T_1 \in SE(3)$, the relative transform $T_{01} = T_0^{-1}T_1$ has a matrix logarithm giving a twist $\boldsymbol{\xi} = (\mathbf{v}, \boldsymbol{\omega}) \in \mathbb{R}^6$:

$$T(s) = T_0 \exp\!\big(s\,[\boldsymbol{\xi}]^{\wedge}\big), \qquad [\boldsymbol{\xi}]^{\wedge} = \begin{bmatrix} [\boldsymbol{\omega}]_\times & \mathbf{v} \\ \mathbf{0}^\top & 0 \end{bmatrix} = \log(T_0^{-1}T_1)$$

This is a constant-twist (helical) motion about a fixed screw axis: every point rotates about, and translates along, that axis at uniform rates. It is frame-invariant under left multiplication by a common transform (i.e., $T(s)$ is independent of the world frame choice) and is the natural "straight line" in $SE(3)$ from a body-centric point of view. The tool-tip path is generally curved in Cartesian space when rotation is present.

The $SE(3)$ exponential uses the left Jacobian $J(\boldsymbol{\omega})$:

$$\exp\begin{bmatrix}[\boldsymbol{\omega}]_\times & \mathbf{v}\\ \mathbf{0}&0\end{bmatrix} = \begin{bmatrix} \exp([\boldsymbol{\omega}]_\times) & J(\boldsymbol{\omega})\,\mathbf{v}\\ \mathbf{0}^\top & 1\end{bmatrix}$$



$$J(\boldsymbol{\omega}) = I + \frac{1-\cos\theta}{\theta^2}[\boldsymbol{\omega}]_\times + \frac{\theta-\sin\theta}{\theta^3}[\boldsymbol{\omega}]_\times^2$$

**Decision guide:**

- Need a straight-line tool path (welding, dispensing, insertion)? Use decoupled interpolation.
- Need a frame-invariant, momentum-natural, screw-consistent path (e.g., dual-arm coordination, grasped-object motion, some optimization contexts)? Use screw interpolation.

#### Dual Quaternion Methods

A rigid transform is a unit dual quaternion $\hat{q} = q_r + \varepsilon q_d$ with $q_d = \tfrac12 \mathbf{t}\otimes q_r$ (where $\mathbf{t}$ is the pure-quaternion translation).

- **ScLERP (screw linear interpolation):** $\hat{q}(s) = \hat{q}_0 \otimes (\hat{q}_0^{-1}\otimes \hat{q}_1)^s$, equivalent to screw interpolation above.
- **DLB (dual-quaternion linear blending):** normalized linear blend of dual quaternions; cheap, used widely in skinning; analogous to NLERP for poses.

As with quaternions, choose the sign of $\hat{q}_1$ so that $q_{r,0}\cdot q_{r,1} \ge 0$.

---

### Multi-Waypoint Interpolation

#### Position Splines

Given waypoints $\{\mathbf{p}_i\}$ and times $\{t_i\}$, common choices are:

- Piecewise-linear with parabolic blends (LSPB)
- Cubic splines (C2), natural or clamped
- Catmull-Rom (local, C1)
- Minimum-snap polynomial trajectories

#### SQUAD (Spherical Quadrangle Interpolation)

For key quaternions $q_i$, define inner control quaternions

$$s_i = q_i \otimes \exp\!\left(-\frac{\log(q_i^{-1}q_{i+1}) + \log(q_i^{-1}q_{i-1})}{4}\right)$$

Then

$$\operatorname{squad}(q_i,q_{i+1},s_i,s_{i+1};h) = \operatorname{slerp}\big(\operatorname{slerp}(q_i,q_{i+1};h),\ \operatorname{slerp}(s_i,s_{i+1};h);\ 2h(1-h)\big)$$

SQUAD interpolates the keys with C1 continuity (continuous angular velocity), but angular acceleration is generally discontinuous.

#### Cumulative B-Splines on SO(3) and SE(3)

For a cubic uniform B-spline with control poses $T_i$ and normalized time $u \in [0,1)$ in segment $i$:

$$T(u) = T_{i-1}\prod_{j=1}^{3}\exp\!\big(\tilde{B}_j(u)\,\boldsymbol{\Omega}_{i+j}\big)^{\wedge}, \qquad \boldsymbol{\Omega}_k = \log(T_{k-1}^{-1}T_k)$$

with cumulative basis functions

$$\tilde{B}_1(u) = \tfrac{1}{6}(5+3u-3u^2+u^3),\quad \tilde{B}_2(u) = \tfrac{1}{6}(1+3u+3u^2-2u^3),\quad \tilde{B}_3(u)=\tfrac{1}{6}u^3$$

This yields C2-continuous trajectories with closed-form derivatives, which is why continuous-time SLAM and calibration frameworks favor it. It approximates rather than interpolates the control poses; to interpolate, solve for control poses via a linear or nonlinear system.

#### Interpolation vs. Approximation

| Property | Interpolating (SQUAD, Catmull-Rom) | Approximating (B-spline) |
| --- | --- | --- |
| Passes through keys | Yes | No (stays in convex-hull-like neighborhood) |
| Local support | Partial | Yes |
| Smoothness | C1 typical | C2 or higher |
| Use case | Waypoint tracking | Smoothing, continuous-time estimation |

---

### Time Parameterization

Geometry and timing are decoupled: pick a path $T(s)$ and a scalar profile $s(t)$.

**Trapezoidal velocity profile** (limits $\dot s_{\max}$, $\ddot s_{\max}$): accelerate at $\ddot s_{\max}$, cruise at $\dot s_{\max}$, decelerate symmetrically. For total path parameter length 1 with no cruise (triangular):

$$t_f = 2\sqrt{\frac{1}{\ddot s_{\max}}}$$

**Quintic (minimum-jerk) time scaling:**

$$s(t) = 10\tau^3 - 15\tau^4 + 6\tau^5,\quad \tau = t/t_f$$

This gives zero velocity and acceleration at both ends.

**Limits for pose paths:** To respect both linear and angular limits, compute the required duration for each and use the maximum:

$$t_f = \max\!\left(\frac{\|\Delta\mathbf{p}\|}{v_{\max}},\ \frac{\theta}{\omega_{\max}}\right)\cdot k$$

where $k \ge 1$ accounts for acceleration phases (profile dependent).

Time-optimal parameterization along a fixed path under joint torque limits is handled by algorithms such as TOPP/TOPP-RA (out of scope here but the natural downstream step).

---

### Angular Velocity and Derivatives

For SLERP with constant relative rotation $\Delta R = R_0^\top R_1 = \exp([\hat{\mathbf{n}}]_\times\theta)$ and $s = t/t_f$:

$$\boldsymbol{\omega}_{\text{body}}(t) = \frac{\theta}{t_f}\hat{\mathbf{n}}$$

The angular velocity is constant in the body frame (and in the world frame it is $R_0\hat{\mathbf{n}}\,\theta/t_f$, also constant). With a non-linear time scaling $s(t)$, the magnitude scales by $\dot s(t)$:

$$\boldsymbol{\omega}(t) = \theta\,\dot s(t)\,\hat{\mathbf{n}}_{\text{world}}$$

For splines, the angular velocity from quaternion derivatives is $\boldsymbol{\omega}_{\text{world}} = 2\,\dot q \otimes q^{-1}$ (vector part) or $\boldsymbol{\omega}_{\text{body}} = 2\,q^{-1}\otimes\dot q$ (vector part).

---

### Architecture in a Robotics Software Stack

```mermaid
flowchart LR
    A[Task / Waypoints<br/>poses + constraints] --> B[Path Generator<br/>SLERP / Screw / SQUAD]
    B --> C[Time Parameterizer<br/>trapezoid / quintic / TOPP-RA]
    C --> D[Sampler @ control rate<br/>T of t, twist of t]
    D --> E[IK / Cartesian Controller]
    E --> F[Joint Commands]
    G[Limits<br/>v, w, a, jerk] --> C
    H[Feasibility Check<br/>singularities, joint limits] --> E
    H -.-> B
```

Design guidance:

- Generate poses **and** twists (velocity feedforward) at the controller rate.
- Keep interpolation in a well-defined reference frame; document whether translation is expressed in world, tool, or a task frame.
- Validate reachability and singularity proximity along the sampled path, since a valid Cartesian path may be infeasible in joint space.
- Normalize quaternions after each operation to counter numerical drift.

---

### Illustration: SLERP vs. NLERP Angular Speed

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 300" role="img" aria-label="SLERP versus NLERP angular speed (svg_diagram)">
<title>SLERP vs NLERP Angular Speed (svg_diagram)</title>
<rect x="0" y="0" width="520" height="300" fill="#ffffff" stroke="#cccccc" />
<text x="260" y="24" font-family="sans-serif" font-size="14" text-anchor="middle" font-weight="bold">Angular Speed vs. Parameter s (svg_diagram)</text>
<line x1="60" y1="250" x2="480" y2="250" stroke="#333" stroke-width="1.5" />
<line x1="60" y1="250" x2="60" y2="50" stroke="#333" stroke-width="1.5" />
<text x="270" y="282" font-family="sans-serif" font-size="12" text-anchor="middle">Interpolation parameter s (0 to 1)</text>
<text x="18" y="150" font-family="sans-serif" font-size="12" text-anchor="middle" transform="rotate(-90 18 150)">Angular speed</text>
<text x="60" y="266" font-family="sans-serif" font-size="11" text-anchor="middle">0</text>
<text x="480" y="266" font-family="sans-serif" font-size="11" text-anchor="middle">1</text>
<line x1="60" y1="130" x2="480" y2="130" stroke="#1f77b4" stroke-width="3" />
<text x="485" y="134" font-family="sans-serif" font-size="12" fill="#1f77b4">SLERP</text>
<path d="M 60 165 Q 270 75 480 165" fill="none" stroke="#d62728" stroke-width="3" stroke-dasharray="6,4" />
<text x="485" y="169" font-family="sans-serif" font-size="12" fill="#d62728">NLERP</text>
<text x="270" y="60" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#555">NLERP is fastest mid-path and slowest at the ends (schematic, not to scale)</text>
</svg>

---

### Implementation Examples

**Example: Python (NumPy) Quaternion SLERP and Pose Interpolation**

```python
import numpy as np

def q_normalize(q):
    return q / np.linalg.norm(q)

def q_slerp(q0, q1, s, dot_threshold=0.9995):
    """q = [w, x, y, z], unit quaternions."""
    q0, q1 = q_normalize(q0), q_normalize(q1)
    d = np.dot(q0, q1)
    if d < 0.0:              # take the shortest path
        q1, d = -q1, -d
    if d > dot_threshold:    # nearly parallel -> NLERP fallback
        return q_normalize((1 - s) * q0 + s * q1)
    omega = np.arccos(np.clip(d, -1.0, 1.0))
    so = np.sin(omega)
    return (np.sin((1 - s) * omega) / so) * q0 + (np.sin(s * omega) / so) * q1

def interpolate_pose_decoupled(p0, q0, p1, q1, s):
    p = (1 - s) * p0 + s * p1
    q = q_slerp(q0, q1, s)
    return p, q

# Example usage
p0, q0 = np.array([0.0, 0.0, 0.0]), np.array([1.0, 0.0, 0.0, 0.0])
# 90 deg rotation about z: [cos(45), 0, 0, sin(45)]
p1, q1 = np.array([1.0, 0.5, 0.2]), np.array([np.cos(np.pi/4), 0, 0, np.sin(np.pi/4)])

for s in np.linspace(0, 1, 5):
    p, q = interpolate_pose_decoupled(p0, q0, p1, q1, s)
    print(f"s={s:.2f}  p={np.round(p,3)}  q={np.round(q,3)}")
```

**Output** (approximate, values rounded):



```
s=0.00  p=[0. 0. 0.]        q=[1. 0. 0. 0.]
s=0.25  p=[0.25 0.125 0.05] q=[0.981 0. 0. 0.195]
s=0.50  p=[0.5 0.25 0.1]    q=[0.924 0. 0. 0.383]
s=0.75  p=[0.75 0.375 0.15] q=[0.831 0. 0. 0.556]
s=1.00  p=[1. 0.5 0.2]      q=[0.707 0. 0. 0.707]
```

**Example: Screw Interpolation on SE(3) with SciPy/NumPy**

```python
import numpy as np
from scipy.linalg import expm, logm

def screw_interpolate(T0, T1, s):
    """T0, T1: 4x4 homogeneous transforms. Returns T(s) on the SE(3) geodesic."""
    rel = np.linalg.inv(T0) @ T1
    xi_hat = logm(rel).real          # 4x4 se(3) matrix
    return T0 @ expm(s * xi_hat)

def make_T(R, p):
    T = np.eye(4)
    T[:3, :3], T[:3, 3] = R, p
    return T

def Rz(a):
    c, s_ = np.cos(a), np.sin(a)
    return np.array([[c, -s_, 0], [s_, c, 0], [0, 0, 1]])

T0 = make_T(np.eye(3), np.zeros(3))
T1 = make_T(Rz(np.pi / 2), np.array([1.0, 0.0, 0.0]))

for s in (0.0, 0.5, 1.0):
    print(f"s={s}\n{np.round(screw_interpolate(T0, T1, s), 3)}\n")
```

The result is a helical motion; at $s=0.5$ the translation is not $(0.5, 0, 0)$ but lies on the circular arc traced by the screw axis, illustrating the difference from decoupled interpolation. (Numerical `logm` behavior may vary near rotation angles of $\pi$.)

**Example: Quintic Time Scaling Applied to a Pose Path**

```python
def quintic_s(t, tf):
    tau = np.clip(t / tf, 0.0, 1.0)
    s = 10*tau**3 - 15*tau**4 + 6*tau**5
    sdot = (30*tau**2 - 60*tau**3 + 30*tau**4) / tf
    return s, sdot

tf = 2.0
for t in np.linspace(0, tf, 5):
    s, sdot = quintic_s(t, tf)
    p, q = interpolate_pose_decoupled(p0, q0, p1, q1, s)
    # angular speed magnitude = theta * sdot, theta = 2*arccos(|q0.q1|)
    theta = 2*np.arccos(abs(np.dot(q0, q1)))
    print(f"t={t:.2f} s={s:.3f} |omega|={theta*sdot:.3f} rad/s")
```

**Example: ROS 2 / Eigen (C++) Snippet**

```cpp
#include <Eigen/Geometry>

Eigen::Isometry3d interpolatePose(const Eigen::Isometry3d& A,
                                  const Eigen::Isometry3d& B, double s) {
  Eigen::Quaterniond qa(A.rotation()), qb(B.rotation());
  Eigen::Quaterniond q = qa.slerp(s, qb);            // Eigen handles shortest path
  Eigen::Vector3d p = (1.0 - s) * A.translation() + s * B.translation();
  Eigen::Isometry3d T = Eigen::Isometry3d::Identity();
  T.linear() = q.normalized().toRotationMatrix();
  T.translation() = p;
  return T;
}
```

---

### Common Pitfalls and Edge Cases

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Ignoring $q \equiv -q$ | Long-way rotation, sudden flips | Enforce $q_0\cdot q_1 \ge 0$ before interpolating |
| Dividing by $\sin\Omega \approx 0$ | NaN / instability | NLERP fallback for small angles |
| Rotation of exactly $\pi$ | Geodesic is non-unique | Choose axis by a policy (e.g., a prior direction, or a task hint) |
| Interpolating Euler angles across wrap-around ($\pm\pi$) | Spurious full spins | Unwrap angles or use quaternions |
| Using LERP on rotation matrices | Non-orthogonal matrices | Use SLERP or exp/log; if unavoidable, project via SVD |
| Quaternion drift in long integration | Non-unit norm | Renormalize each step |
| Sign flips across spline segments | Discontinuous orientation | Enforce hemisphere continuity across all keys |
| Mixing frames (world vs. tool) for translation | Unexpected path shape | Document and fix a single interpolation frame |
| Ignoring joint-space feasibility | IK failure, singularities | Sample and check along the path; replan if needed |
| Time scaling only on position | Angular limits violated | Use the max of linear and angular duration estimates |

---

### Choosing a Method

| Requirement | Recommended Approach |
| --- | --- |
| Straight-line tool path with smooth rotation | Decoupled: LERP + SLERP with quintic time scaling |
| Frame-invariant relative motion | Screw / ScLERP interpolation |
| Smooth path through many orientation waypoints | SQUAD or interpolating spline on $SO(3)$ |
| Continuous-time estimation (SLAM, calibration) | Cumulative cubic B-spline on $SE(3)$ |
| Resampling sensor poses at arbitrary timestamps | SLERP + LERP between neighbors (or spline if rates are low) |
| Real-time, low-compute, small steps | NLERP or DLB |
| Aerial vehicle aggressive trajectories | Minimum-snap polynomials in position/yaw (flat outputs) |

---

**Conclusion**

Pose interpolation requires respecting the geometry of $SO(3)$ and $SE(3)$. Position can be interpolated with any vector-space technique, while orientation should be interpolated with quaternion SLERP/NLERP or Lie-group exponential/logarithm maps. Decoupled interpolation yields straight Cartesian paths, whereas screw interpolation yields frame-invariant helical motions. For multi-waypoint paths, SQUAD gives C1 orientation continuity and cumulative B-splines give C2, and any of these paths must be paired with a time parameterization that respects both linear and angular velocity and acceleration limits. Behavior around singular cases (rotations near $\pi$, near-parallel quaternions) and numerical details may vary by library and implementation, so these cases should be tested explicitly.

**Next Steps**

- Trajectory generation with trapezoidal, S-curve, and minimum-jerk profiles
- Time-optimal path parameterization (TOPP, TOPP-RA)
- Continuous-time trajectory estimation with $SE(3)$ B-splines
- Minimum-snap trajectory optimization and differential flatness for multirotors
- Cartesian path planning and singularity avoidance (e.g., damped least squares IK)
- Circular and blended (fly-by) path segments in industrial robot programming
- Dual quaternion skinning and blending
- Interpolation on Lie groups: Riemannian means, geodesic regression, and Lie-group splines
- Extended Kalman filters and pose-graph optimization on manifolds