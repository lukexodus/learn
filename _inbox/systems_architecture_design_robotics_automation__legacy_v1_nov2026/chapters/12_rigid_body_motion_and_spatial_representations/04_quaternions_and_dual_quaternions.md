## Quaternions and Dual Quaternions


### Overview

A **quaternion** is a four-component hypercomplex number $q = w + x\,i + y\,j + z\,k$ that extends the complex numbers. **Unit quaternions** provide a compact, singularity-free representation of 3D orientation. A **dual quaternion** extends the idea to rigid motion: it pairs two quaternions (a real part and a dual part) to encode rotation and translation together in eight numbers, with one unit-norm constraint and one orthogonality constraint.

In Robotics & Automation, unit quaternions are the standard internal orientation format in flight controllers, AHRS and state estimators, ROS message types (`geometry_msgs/Quaternion`), and graphics and animation pipelines. Dual quaternions are used for screw-based interpolation, kinematic chains, hand-eye calibration, and skinning of articulated or deformable models.

A refresher on the underlying object: a **rotation matrix** $R \in SO(3)$ is a $3\times3$ matrix with $R^\top R = I$ and $\det R = +1$. It has nine entries but only three degrees of freedom. Unit quaternions and unit dual quaternions are alternative parameterizations of $SO(3)$ and $SE(3)$ respectively, with different trade-offs in size, composition cost, and interpolation quality.

**Key Points**

- Unit quaternions have four parameters with one constraint ($\|q\| = 1$) and no singularities, so they avoid gimbal lock.
- They form a **double cover** of $SO(3)$: $q$ and $-q$ encode the same rotation.
- Quaternion multiplication is **non-commutative** but associative; composition of rotations corresponds to quaternion products.
- Constant-angular-velocity interpolation between orientations is provided by **SLERP** (spherical linear interpolation).
- Unit dual quaternions have eight parameters with two constraints and represent full $SE(3)$ rigid transforms; they enable **ScLERP** (screw linear interpolation) along a constant screw axis.
- Convention differences (Hamilton vs. JPL, component order, active vs. passive) are the leading source of integration bugs.

### Quaternion Algebra

#### Definition and Basis Rules

A quaternion can be written as a scalar part and a vector part:

$$q = (w, \mathbf{v}) = w + x\,i + y\,j + z\,k, \qquad \mathbf{v} = (x, y, z)$$

The imaginary units obey the **Hamilton relations**:

$$i^2 = j^2 = k^2 = ijk = -1$$



$$ij = k,\quad jk = i,\quad ki = j,\quad ji = -k,\quad kj = -i,\quad ik = -j$$

#### Core Operations

| Operation | Definition |
| --- | --- |
| **Addition** | Component-wise |
| **Conjugate** | $q^* = (w, -\mathbf{v})$ |
| **Norm** | $\|q\| = \sqrt{w^2 + x^2 + y^2 + z^2}$ |
| **Inverse** | $q^{-1} = q^* / \|q\|^2$ (equals $q^*$ for unit $q$) |
| **Product** | $q_1 q_2 = (w_1 w_2 - \mathbf{v}_1\cdot\mathbf{v}_2,\; w_1\mathbf{v}_2 + w_2\mathbf{v}_1 + \mathbf{v}_1\times\mathbf{v}_2)$ |
| **Dot product** | $q_1\cdot q_2 = w_1w_2 + x_1x_2 + y_1y_2 + z_1z_2$ |

The product is non-commutative because of the cross-product term: in general $q_1q_2 \ne q_2q_1$. The norm is multiplicative: $\|q_1q_2\| = \|q_1\|\,\|q_2\|$, so the product of unit quaternions is a unit quaternion, and unit quaternions form a group.

The Hamilton product can be written as a matrix–vector product using the left-multiplication matrix:

$$q_1 q_2 = \begin{bmatrix} w_1 & -x_1 & -y_1 & -z_1 \\ x_1 & w_1 & -z_1 & y_1 \\ y_1 & z_1 & w_1 & -x_1 \\ z_1 & -y_1 & x_1 & w_1 \end{bmatrix}\begin{bmatrix} w_2 \\ x_2 \\ y_2 \\ z_2 \end{bmatrix}$$

### Unit Quaternions and Rotation

#### Axis–Angle Correspondence

A rotation by angle $\theta$ about unit axis $\hat{\mathbf{k}}$ corresponds to:

$$q = \left(\cos\tfrac{\theta}{2},\; \sin\tfrac{\theta}{2}\,\hat{\mathbf{k}}\right)$$

The half-angle explains the double cover: $\theta \to \theta + 2\pi$ flips the sign of $q$ while leaving the rotation unchanged. The inverse map is:

$$\theta = 2\operatorname{atan2}(\|\mathbf{v}\|, w), \qquad \hat{\mathbf{k}} = \mathbf{v}/\|\mathbf{v}\| \quad (\|\mathbf{v}\| \ne 0)$$

To obtain $\theta \in [0, \pi]$, negate $q$ when $w < 0$ before extraction.

#### Rotating a Vector

Embed a vector $\mathbf{p}$ as a pure quaternion $p = (0, \mathbf{p})$. The rotated vector is:

$$p' = q\,p\,q^{*}$$

Equivalent expanded form, avoiding two full quaternion products, with $\mathbf{u} = \mathbf{v}$ the vector part of $q$:

$$\mathbf{p}' = \mathbf{p} + 2w\,(\mathbf{u}\times\mathbf{p}) + 2\,\mathbf{u}\times(\mathbf{u}\times\mathbf{p})$$

This costs two cross products and a few additions, which is cheaper than building the matrix when rotating a small number of points.

#### Composition

If $q_1$ rotates from frame $\{B\}$ to $\{A\}$ and $q_2$ from $\{C\}$ to $\{B\}$, then:

$$q_{AC} = q_{AB}\,q_{BC}$$

The frame-label cancellation rule matches that of rotation matrices. The order follows the Hamilton convention with active rotation $p' = qpq^*$; other conventions reverse it (see below).

#### Conversion to a Rotation Matrix

For unit $q = (w, x, y, z)$:

$$R = \begin{bmatrix} 1 - 2(y^2 + z^2) & 2(xy - wz) & 2(xz + wy) \\ 2(xy + wz) & 1 - 2(x^2 + z^2) & 2(yz - wx) \\ 2(xz - wy) & 2(yz + wx) & 1 - 2(x^2 + y^2) \end{bmatrix}$$

#### Conversion from a Rotation Matrix

A numerically robust method branches on the largest of $\{\operatorname{tr}R,\, R_{11},\, R_{22},\, R_{33}\}$ to avoid dividing by a small number. For the case $\operatorname{tr}R > 0$:

$$w = \tfrac{1}{2}\sqrt{1 + \operatorname{tr}R}, \quad x = \frac{R_{32} - R_{23}}{4w}, \quad y = \frac{R_{13} - R_{31}}{4w}, \quad z = \frac{R_{21} - R_{12}}{4w}$$

The other three branches are analogous, using the largest diagonal element as the pivot. Finally, apply a sign convention (for example, $w \ge 0$).

### Conventions: What Must Be Specified

| Choice | Options | Consequence of mismatch |
| --- | --- | --- |
| **Multiplication rule** | **Hamilton** ($ij = k$) vs. **JPL** ($ij = -k$) | Products and rotation direction differ; conversions between them are required. |
| **Component order** | $(w, x, y, z)$ vs. $(x, y, z, w)$ | Silent misinterpretation. Eigen stores $(x, y, z, w)$ in memory but constructs with $(w, x, y, z)$; ROS messages use $(x, y, z, w)$. Verify against the library documentation used. |
| **Active vs. passive** | $qpq^*$ rotates the vector, or re-expresses it in a rotated frame | Equivalent to swapping $q$ and $q^*$. |
| **Sign canonicalization** | $w \ge 0$ or unrestricted | Comparison and averaging give wrong answers if $q$ and $-q$ are treated as distinct. |
| **Frame naming** | e.g. $q_{AB}$ vs. $q_{BA}$ | Inverted transforms. |

### Interpolation

#### Normalized Linear Interpolation (NLERP)

$$q(t) = \frac{(1-t)\,q_0 + t\,q_1}{\|(1-t)\,q_0 + t\,q_1\|}$$

NLERP is cheap and follows the shortest arc after sign alignment, but angular velocity is not constant along the path.

#### Spherical Linear Interpolation (SLERP)

For unit quaternions with $\cos\Omega = q_0\cdot q_1$:

$$\operatorname{slerp}(q_0, q_1; t) = \frac{\sin((1-t)\Omega)}{\sin\Omega}\,q_0 + \frac{\sin(t\Omega)}{\sin\Omega}\,q_1$$

Equivalent form: $q(t) = q_0\,(q_0^{*}q_1)^t$, which is the geodesic on $SO(3)$ with constant angular velocity.

Implementation rules:

- If $q_0\cdot q_1 < 0$, negate one quaternion so that interpolation takes the **shorter** arc.
- If $\sin\Omega$ is near zero (nearly identical orientations), fall back to NLERP to avoid division by a tiny number.

### Angular Velocity and Integration

The quaternion kinematics for body-frame angular velocity $\boldsymbol{\omega}_b$ (Hamilton convention) are:

$$\dot{q} = \tfrac{1}{2}\,q \otimes (0, \boldsymbol{\omega}_b)$$

A first-order update followed by renormalization is common, but the exact update over a step $\Delta t$ with constant $\boldsymbol{\omega}_b$ uses the exponential map:

$$q_{k+1} = q_k \otimes \left(\cos\tfrac{\|\boldsymbol{\omega}_b\|\Delta t}{2},\; \sin\tfrac{\|\boldsymbol{\omega}_b\|\Delta t}{2}\,\frac{\boldsymbol{\omega}_b}{\|\boldsymbol{\omega}_b\|}\right)$$

Because rounding gradually violates $\|q\| = 1$, renormalize periodically. This is a single division, far cheaper than re-orthonormalizing a rotation matrix.

### Structural View of Representations

```mermaid
flowchart LR
    AA["Axis-angle<br/>(k, theta)"] -->|"q = (cos(t/2), sin(t/2) k)"| Q["Unit quaternion q<br/>(SU(2), double cover)"]
    Q -->|"theta = 2 atan2(|v|, w)"| AA
    Q -->|"quat to matrix"| R["Rotation matrix R<br/>(SO(3))"]
    R -->|"branching extraction"| Q
    Q -->|"pair with translation t"| DQ["Unit dual quaternion<br/>q_r + eps q_d (SE(3))"]
    DQ -->|"q_r = rotation, t = 2 q_d q_r*"| Q
    DQ -->|"to 4x4"| T["Homogeneous transform T"]
    T -->|"from 4x4"| DQ
```

### Dual Numbers and Dual Quaternions

#### Dual Numbers

A **dual number** is $a + \varepsilon b$ with $a, b \in \mathbb{R}$ and $\varepsilon^2 = 0$, $\varepsilon \ne 0$. Arithmetic is component-wise with the rule that the $\varepsilon^2$ term vanishes:

$$(a_1 + \varepsilon b_1)(a_2 + \varepsilon b_2) = a_1a_2 + \varepsilon(a_1b_2 + a_2b_1)$$

#### Dual Quaternions

A **dual quaternion** is a quaternion whose coefficients are dual numbers, equivalently an ordered pair of quaternions:

$$\hat{q} = q_r + \varepsilon\,q_d$$

with $q_r$ the **real (rotation) part** and $q_d$ the **dual part**. The product is:

$$\hat{q}_1\hat{q}_2 = q_{r1}q_{r2} + \varepsilon\,(q_{r1}q_{d2} + q_{d1}q_{r2})$$

The conjugates used are the **quaternion conjugate** $\hat{q}^{*} = q_r^{*} + \varepsilon q_d^{*}$ and the **dual-number conjugate** $\bar{\hat{q}} = q_r - \varepsilon q_d$; the combination $q_r^{*} - \varepsilon q_d^{*}$ is also used in the point-transformation formula below.

#### Unit Dual Quaternions as Rigid Transforms

A unit dual quaternion satisfies two constraints:

$$\|q_r\| = 1, \qquad q_r \cdot q_d = 0$$

Given a rotation quaternion $q_r$ and translation $\mathbf{t}$, with $t = (0, \mathbf{t})$ as a pure quaternion:

$$q_d = \tfrac{1}{2}\,t\,q_r, \qquad \hat{q} = q_r + \tfrac{\varepsilon}{2}\,t\,q_r$$

The translation is recovered by:

$$t = 2\,q_d\,q_r^{*}$$

This form applies the rotation first and then the translation expressed in the destination frame; other texts define $q_d = \tfrac12 q_r t'$ with $t'$ expressed in the source frame. Both are valid but not interchangeable, so verify the convention before combining code from different sources.

**Composition.** Rigid transforms compose by dual-quaternion multiplication, with the same left-to-right frame cancellation as $4\times4$ matrices: $\hat{q}_{AC} = \hat{q}_{AB}\,\hat{q}_{BC}$.

**Transforming a point.** Embed $\mathbf{p}$ as $\hat{p} = 1 + \varepsilon\,(0, \mathbf{p})$. Then:

$$\hat{p}' = \hat{q}\,\hat{p}\,\hat{q}^{\,\dagger}, \qquad \hat{q}^{\,\dagger} = q_r^{*} - \varepsilon\,q_d^{*}$$

and the transformed point is the vector part of the dual component of $\hat{p}'$. This is equivalent to $R\mathbf{p} + \mathbf{t}$.

### Screw Motion and ScLERP

**Chasles' theorem** states that every rigid displacement is a **screw motion**: a rotation by $\theta$ about an axis line together with a translation $d$ along that line. A unit dual quaternion encodes this via the **dual angle** $\hat{\theta} = \theta + \varepsilon d$ and a **dual axis** (the Plücker line of the screw axis, $\hat{\mathbf{l}} = \mathbf{l} + \varepsilon\,\mathbf{m}$):

$$\hat{q} = \left(\cos\tfrac{\hat{\theta}}{2},\; \sin\tfrac{\hat{\theta}}{2}\,\hat{\mathbf{l}}\right)$$

This is the exact analogue of $q = (\cos\tfrac{\theta}{2}, \sin\tfrac{\theta}{2}\hat{\mathbf{k}})$ with real quantities replaced by dual ones.

**ScLERP (screw linear interpolation)** interpolates between two poses along a constant screw:

$$\operatorname{ScLERP}(\hat{q}_0, \hat{q}_1; t) = \hat{q}_0\,\big(\hat{q}_0^{*}\hat{q}_1\big)^{t}$$

The power is computed through the dual angle and axis: scale both $\theta$ and $d$ by $t$. The result is a constant-rate rotation with simultaneous constant-rate translation along one screw axis. This is coordinate-frame independent (the path is the same regardless of the world origin), a property that independent SLERP-plus-linear-translation interpolation does not have.

### Practical Example: Quaternions and Dual Quaternions in Python

**Example**

```python
import numpy as np


# ---------- Quaternion utilities (Hamilton, order = w, x, y, z) ----------
def qmul(a, b):
    w1, x1, y1, z1 = a
    w2, x2, y2, z2 = b
    return np.array([
        w1*w2 - x1*x2 - y1*y2 - z1*z2,
        w1*x2 + x1*w2 + y1*z2 - z1*y2,
        w1*y2 - x1*z2 + y1*w2 + z1*x2,
        w1*z2 + x1*y2 - y1*x2 + z1*w2,
    ])


def qconj(q):
    return np.array([q[0], -q[1], -q[2], -q[3]])


def qnorm(q):
    return q / np.linalg.norm(q)


def from_axis_angle(axis, theta):
    axis = np.asarray(axis, dtype=float)
    axis = axis / np.linalg.norm(axis)
    return np.concatenate(([np.cos(theta / 2)], np.sin(theta / 2) * axis))


def rotate(q, p):
    pq = np.concatenate(([0.0], p))
    return qmul(qmul(q, pq), qconj(q))[1:]


def to_matrix(q):
    w, x, y, z = q
    return np.array([
        [1 - 2*(y*y + z*z), 2*(x*y - w*z),     2*(x*z + w*y)],
        [2*(x*y + w*z),     1 - 2*(x*x + z*z), 2*(y*z - w*x)],
        [2*(x*z - w*y),     2*(y*z + w*x),     1 - 2*(x*x + y*y)],
    ])


def slerp(q0, q1, t, eps=1e-8):
    d = float(np.dot(q0, q1))
    if d < 0.0:                      # take the shorter arc
        q1, d = -q1, -d
    if d > 1.0 - eps:                # nearly identical: fall back to NLERP
        return qnorm((1 - t) * q0 + t * q1)
    omega = np.arccos(np.clip(d, -1.0, 1.0))
    return (np.sin((1 - t) * omega) * q0 + np.sin(t * omega) * q1) / np.sin(omega)


# ---------- Dual quaternion utilities (pair of quaternions) ----------
def dq_from_rt(q_r, t):
    return q_r, 0.5 * qmul(np.concatenate(([0.0], t)), q_r)


def dq_mul(a, b):
    return qmul(a[0], b[0]), qmul(a[0], b[1]) + qmul(a[1], b[0])


def dq_to_rt(dq):
    q_r, q_d = dq
    t = 2.0 * qmul(q_d, qconj(q_r))[1:]
    return q_r, t


def dq_transform_point(dq, p):
    q_r, t = dq_to_rt(dq)
    return rotate(q_r, p) + t


# 1. Rotation by quaternion vs. matrix
q = from_axis_angle([0, 0, 1], np.pi / 2)
p = np.array([1.0, 0.0, 0.0])
print("rotate:", np.round(rotate(q, p), 6))
print("matrix agrees:", np.allclose(to_matrix(q) @ p, rotate(q, p)))

# 2. Composition and non-commutativity
qx = from_axis_angle([1, 0, 0], np.pi / 2)
qz = from_axis_angle([0, 0, 1], np.pi / 2)
print("commute:", np.allclose(qmul(qx, qz), qmul(qz, qx)))

# 3. Double cover
print("q and -q same rotation:", np.allclose(to_matrix(q), to_matrix(-q)))

# 4. SLERP midpoint of 0 and 90 deg about z
q0 = from_axis_angle([0, 0, 1], 0.0)
q1 = from_axis_angle([0, 0, 1], np.pi / 2)
qm = slerp(q0, q1, 0.5)
print("slerp angle (deg):", round(np.degrees(2 * np.arctan2(np.linalg.norm(qm[1:]), qm[0])), 6))

# 5. Dual quaternion: rotate 90 deg about z, then translate (1, 2, 3)
dq = dq_from_rt(q, np.array([1.0, 2.0, 3.0]))
print("dq point:", np.round(dq_transform_point(dq, p), 6))

# 6. Composition of two rigid transforms
dq2 = dq_from_rt(from_axis_angle([0, 0, 1], np.pi / 2), np.array([0.0, 0.0, 1.0]))
dq12 = dq_mul(dq, dq2)
Rt = to_matrix(dq[0]); t1 = np.array([1.0, 2.0, 3.0])
R2 = to_matrix(dq2[0]); t2 = np.array([0.0, 0.0, 1.0])
p_ref = Rt @ (R2 @ p + t2) + t1
print("composition matches matrices:", np.allclose(dq_transform_point(dq12, p), p_ref))
```

**Output**

```text
rotate: [0. 1. 0.]
matrix agrees: True
commute: False
q and -q same rotation: True
slerp angle (deg): 45.0
dq point: [1. 3. 3.]
composition matches matrices: True
```

**Notes on the example**

- The dual-quaternion translation convention here is $q_d = \tfrac12 t\,q_r$, so $t = 2\,q_d q_r^*$, and a point is transformed as $R\mathbf{p} + \mathbf{t}$. The composition check in step 6 confirms consistency with $4\times4$ matrix chaining.
- The utilities are teaching implementations. Production libraries (for example SciPy `Rotation`, Eigen `Quaternion`, `transforms3d`, Sophus, and `pytransform3d`) provide vectorized, edge-case-tested equivalents.
- The SLERP fallback threshold of $10^{-8}$ is illustrative and should be tuned to the target precision [Inference].

### Representation Comparison

| Property | Rotation matrix | Euler angles | Axis–angle / rotation vector | Unit quaternion | Unit dual quaternion | Homogeneous $4\times4$ |
| --- | --- | --- | --- | --- | --- | --- |
| **Group** | $SO(3)$ | (chart) | (chart) | double cover of $SO(3)$ | double cover of $SE(3)$ | $SE(3)$ |
| **Parameters** | 9 (6 constraints) | 3 | 3 (or 4) | 4 (1 constraint) | 8 (2 constraints) | 16 (structured) |
| **Singularities** | None | Gimbal lock | Axis at $\theta = 0$; jump at $\pi$ | None | None | None |
| **Composition** | 27 multiplies | Convert first | Convert first | 16 multiplies | 48 multiplies (textbook) | 64 multiplies (naive) |
| **Interpolation** | log/exp | Poor | Geodesic via exp/log | SLERP | ScLERP | log/exp on $SE(3)$ |
| **Renormalization** | SVD or Gram–Schmidt | n/a | n/a | One division | Two-step (norm and orthogonality) | SVD on the $R$ block |
| **Human readability** | Low | High | Medium | Low | Low | Medium |

Operation counts are textbook figures for naive implementations; real cost depends on hardware, vectorization, and compiler behavior [Inference].

### Quaternion Averaging and Filtering

Quaternions cannot be averaged component-wise without care, because $q$ and $-q$ are the same rotation and the unit-sphere constraint is nonlinear.

- **Sign alignment.** Flip signs so all samples lie in one hemisphere relative to a reference, then apply weighted averaging and renormalize. This is acceptable for tightly clustered samples.
- **Eigenvector method (Markley et al.).** The weighted average minimizing the sum of squared chordal distances is the eigenvector of $M = \sum_i w_i\,q_i q_i^\top$ with the largest eigenvalue. It is sign-invariant.
- **Error-state (multiplicative) filtering.** Estimators such as the multiplicative EKF keep a nominal unit quaternion and estimate a 3-element small-angle error vector $\delta\boldsymbol{\theta}$, applied as $q \leftarrow q \otimes (1, \tfrac12\delta\boldsymbol{\theta})$ then normalized. This avoids a singular 4×4 covariance for a 3-DOF quantity.

### Robotics and Automation Applications

| Domain | Use |
| --- | --- |
| **UAV and multirotor flight control** | Attitude state and setpoints stored as quaternions; Euler angles only for display. |
| **Inertial navigation and AHRS** | Gyro integration, complementary and Madgwick/Mahony filters, EKF/UKF attitude estimation. |
| **ROS 2 and middleware** | `geometry_msgs/Quaternion` in poses and transforms; frame-tree services store quaternion plus translation. |
| **Visual SLAM and odometry** | Pose graphs with quaternion or rotation-vector parameterization; keyframe interpolation. |
| **Manipulator control** | Orientation error $q_e = q_d \otimes q^{*}$; vector part gives a 3-vector feedback signal (sign-fixed via $w \ge 0$). |
| **Trajectory generation** | SLERP or ScLERP between waypoint orientations or poses with a time-scaling profile. |
| **Hand-eye calibration** | Dual-quaternion formulations solve for $AX = XB$ rotation and translation jointly (Daniilidis-style approaches). |
| **Animation and skinning** | Dual-quaternion skinning reduces the "candy-wrapper" volume-loss artifact of linear blend skinning, at the cost of possible bulging artifacts in some poses [Inference]. |
| **Kinematic chains** | Forward kinematics via dual-quaternion products of per-joint screw transforms. |
| **Spacecraft and gimbal control** | Attitude control laws on quaternion error with unwinding-avoidance logic. |

### Architectural Considerations

- **Convention as part of the interface contract.** Document multiplication rule (Hamilton/JPL), component order, active/passive interpretation, frame naming ($q_{AB}$), and sign canonicalization in every message definition and API.
- **Internal representation policy.** Use quaternions for orientation state, dual quaternions where joint pose interpolation or screw-based blending is required, and convert to matrices at boundaries that need them (rendering, legacy kinematics libraries, sensor calibration files).
- **Centralize conversions.** Implement quaternion, matrix, axis–angle, Euler, and dual-quaternion conversions once, in a tested shared library, with round-trip and cross-reference tests against an independent implementation.
- **Enforce normalization.** Renormalize after integration and after deserialization. Reject or flag non-finite values and norms far from 1 at system boundaries.
- **Canonicalize sign.** Choose $w \ge 0$ (or a continuity-preserving sign policy for time series) before logging, comparing, or averaging.
- **Continuity in streaming data.** For control loops, prefer a sign policy that keeps successive quaternions in the same hemisphere ($q_k\cdot q_{k-1} \ge 0$) to avoid apparent jumps and unwinding.
- **Serialization.** Four floats per orientation and eight per rigid pose are compact for network traffic; note that some middleware imposes a fixed field order.
- **Safety-relevant limits.** Compute tilt, orientation, and workspace limits from singularity-free quantities such as the geodesic angle $2\arccos(|q_1\cdot q_2|)$ between orientations rather than from individual components.
- **Testing strategy.** Include identity, 180° rotations, near-antipodal pairs for SLERP, small-angle cases, sign-flipped inputs, random orientations, and pose-composition cross-checks against $4\times4$ matrix chains.

### Common Pitfalls

- Mixing Hamilton and JPL conventions, or $(w,x,y,z)$ and $(x,y,z,w)$ ordering, between libraries.
- Treating $q$ and $-q$ as different orientations in comparisons, averaging, or error computation.
- Forgetting to normalize after integration, interpolation with NLERP, or parsing external data.
- Using SLERP without flipping to the shorter arc, causing a long-way rotation.
- Dividing by $\sin\Omega \approx 0$ in SLERP without a fallback.
- Adding or linearly averaging quaternions from widely spread samples.
- Assuming quaternion multiplication order matches matrix order under a different active/passive convention.
- Using a quaternion's four components as independent state variables in a filter, yielding a singular covariance.
- Confusing the dual-quaternion translation convention ($\tfrac12 t q_r$ vs. $\tfrac12 q_r t'$) when combining code sources.
- Interpolating dual quaternions component-wise without renormalizing both the norm and the orthogonality constraint.
- Assuming dual-quaternion blending (skinning) is artifact-free for all poses.

**Conclusion**

Unit quaternions give a compact, singularity-free, cheaply renormalized representation of orientation whose products correspond to rotation composition and whose geodesics are given by SLERP. Dual quaternions extend the same algebra to full rigid motion by attaching a dual part, giving screw-based interpolation and a unified rotation-plus-translation product. Both come with structural caveats: the double cover ($q \equiv -q$), non-commutativity, convention fragmentation, and normalization constraints. Robust systems fix and document conventions at every interface, canonicalize signs, centralize tested conversion code, use error-state formulations in estimators, and evaluate safety limits on singularity-free geometric quantities.

**Related Topics**

- Rotation Matrices and Their Properties
- Axis Angle and Rotation Vectors
- Euler Angles and Gimbal Lock
- Lie Groups and Lie Algebras for Robotics ($SO(3)$, $SE(3)$)
- Screw Theory, Twists, and Chasles' Theorem
- Homogeneous Transformations and $SE(3)$
- Spherical Linear Interpolation and Screw Linear Interpolation
- Multiplicative Extended Kalman Filter for Attitude Estimation
- Hand-Eye Calibration and Dual-Quaternion Formulations
- Attitude and Heading Reference Systems (Madgwick, Mahony)