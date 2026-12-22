## Coordinate Frames and Transform Conventions


### Overview

A **coordinate frame** is an origin plus an ordered set of basis vectors (axes) used to assign numerical coordinates to points, vectors, and other geometric quantities. A **transform** relates the coordinates of the same physical entity expressed in two different frames. A **convention** is the set of choices (axis directions, handedness, rotation order, notation, storage layout, direction of the transform) that must be agreed upon for numbers to be interpreted consistently.

Most robotics integration bugs are convention bugs: a pose is correct in the producer's convention but wrong in the consumer's. The numbers are valid; their meaning is misread. Because a wrong convention typically yields a plausible, smoothly wrong result (a mirrored map, a robot arm reaching to the wrong side, a camera pose that is the inverse of the intended one), these errors survive casual inspection.

| Concern | Typical question |
| --- | --- |
| Frame definition | Where is the origin, and which way do the axes point? |
| Handedness | Right-handed or left-handed? |
| Transform direction | Does $T$ map $B$ coordinates to $A$ coordinates, or the reverse? |
| Composition order | Are transforms multiplied on the left or right, and in which frame is a motion expressed? |
| Rotation parameterization | Matrix, quaternion (which component order), Euler angles (which sequence, intrinsic or extrinsic)? |
| Units | Meters versus millimeters, radians versus degrees? |
| Time | At what timestamp is the transform valid? |
| Storage | Row-major or column-major, row-vector or column-vector convention? |

**Key Points**

- A transform is meaningful only together with its source frame, target frame, and direction; a bare matrix is ambiguous.
- Adopt one explicit notation, document it, and make every interface state its convention.
- Prefer conventions that make errors visible through the notation itself (for example, matching inner frame labels when chaining).

### Frames, Points, and Vectors

Three kinds of quantities behave differently under frame changes:

| Quantity | Example | Under translation of frame | Under rotation of frame |
| --- | --- | --- | --- |
| **Point** (position) | Location of a landmark | Coordinates change | Coordinates change |
| **Free vector** (displacement, velocity, force direction) | Linear velocity | Unchanged | Coordinates change |
| **Bound vector / wrench** | Force applied at a point | Moment changes with reference point | Coordinates change |

The notation used throughout this reference writes the frame in which a quantity is expressed as a left superscript:

$$^{A}\mathbf{p}$$

denotes the coordinates of point $\mathbf{p}$ expressed in frame $\{A\}$. A rigid transform is written with source as a subscript and target (expressed-in frame) as a superscript:

$$^{A}T_{B}\in SE(3):\quad {}^{A}\mathbf{p}={}^{A}T_{B}\,{}^{B}\mathbf{p}$$

Read it as "the pose of $\{B\}$ in $\{A\}$", equivalently "the transform that converts $B$ coordinates into $A$ coordinates". Its components are:

$$^{A}T_{B}=\begin{bmatrix}{}^{A}R_{B}&{}^{A}\mathbf{t}_{B}\\ \mathbf{0}^T&1\end{bmatrix}$$

where ${}^{A}\mathbf{t}_{B}$ is the position of the origin of $\{B\}$ expressed in $\{A\}$, and the columns of ${}^{A}R_{B}$ are the axes of $\{B\}$ expressed in $\{A\}$.

**The two interpretations of the same matrix** (active versus passive):

- **Passive (change of coordinates)**: the point stays fixed; $T$ re-expresses it in another frame.
- **Active (motion)**: the frame is fixed; $T$ moves a point to a new location within it.

The numerical operation is identical, and the distinction is in the reading. Mixing the two readings within one codebase is a common source of sign and inverse errors.

### Notation Systems

Several notations are in use; a project should choose one and translate at boundaries.

| Source | Style | Meaning of $T^A_B$ or similar |
| --- | --- | --- |
| Craig (Introduction to Robotics) | ${}^{A}_{B}T$ | Frame $\{B\}$ described relative to $\{A\}$; maps $B$ coordinates to $A$ |
| Lynch and Park (Modern Robotics) | $T_{ab}$ | Pose of $\{b\}$ in $\{a\}$; $T_{ab}T_{bc}=T_{ac}$ |
| Barfoot / many estimation texts | $\mathbf{T}_{a,b}$ or $\mathbf{T}_{ab}$ | Varies; some define it as mapping from $a$ to $b$ |
| ROS / TF | `parent -> child` transform with `frame_id` and `child_frame_id` | Pose of child expressed in parent (see below) |
| Photogrammetry / computer vision | $[R|\mathbf{t}]$ world-to-camera | Extrinsics map world points into the camera frame |

**Subscript-cancellation rule.** With the convention $T_{ab}T_{bc}=T_{ac}$, adjacent inner labels cancel, so a chain is valid only when they match. This is a built-in consistency check that catches direction errors at code-review time:

$$T_{ad}=T_{ab}\,T_{bc}\,T_{cd}$$

**Inverse.** Reversing direction gives the inverse, $T_{ba}=T_{ab}^{-1}$, computed in closed form:

$$T^{-1}=\begin{bmatrix}R^T&-R^T\mathbf{t}\\ \mathbf{0}^T&1\end{bmatrix}$$

### Handedness and Axis Conventions

A frame is **right-handed** if $\mathbf{x}\times\mathbf{y}=\mathbf{z}$ (equivalently $\det[\mathbf{x}\ \mathbf{y}\ \mathbf{z}]=+1$). Mixed handedness across components is a classic source of mirrored results, because a reflection is not a rotation ($\det=-1$) and cannot be corrected by rotating.

| Domain | Typical convention |
| --- | --- |
| ROS REP-103 body frame | $x$ forward, $y$ left, $z$ up (right-handed) |
| ROS REP-103 optical (camera) frame | $z$ forward (out of lens), $x$ right, $y$ down |
| Aerospace / aircraft body (NED-style) | $x$ forward, $y$ right, $z$ down |
| ENU (East-North-Up) | $x$ east, $y$ north, $z$ up; common for ground robots and local maps |
| NED (North-East-Down) | $x$ north, $y$ east, $z$ down; common in aviation and many autopilots |
| Computer vision image plane | $u$ right, $v$ down, origin at the top-left pixel |
| OpenGL camera | Looks along $-z$, $y$ up |
| Some game engines and graphics APIs | Left-handed variants (verify per engine) |

*Note: Conventions differ across libraries, vendors, and versions; verify against the documentation of each component in use.*

**Converting between ENU and NED** is a fixed rotation (a $180^\circ$ rotation about the axis $(1,1,0)/\sqrt2$ combined as an axis permutation with sign change), commonly written as a permutation matrix acting on the position vector:

$$\begin{bmatrix}N\\E\\D\end{bmatrix}=\begin{bmatrix}0&1&0\\1&0&0\\0&0&-1\end{bmatrix}\begin{bmatrix}E\\N\\U\end{bmatrix}$$

This matrix has $\det=+1$ (it swaps two axes, contributing $-1$, and negates one, contributing another $-1$), so it is a proper rotation and preserves handedness.

**Converting body FLU (forward-left-up) to FRD (forward-right-down)** is a $180^\circ$ rotation about the $x$ axis:

$$R_{\text{FLU}\to\text{FRD}}=\begin{bmatrix}1&0&0\\0&-1&0\\0&0&-1\end{bmatrix}$$

**Camera optical versus body frame (REP-103).** Going from a body-aligned camera frame ($x$ forward, $y$ left, $z$ up) to the optical frame ($z$ forward, $x$ right, $y$ down):

$$R_{\text{body}\to\text{optical}}=\begin{bmatrix}0&-1&0\\0&0&-1\\1&0&0\end{bmatrix}$$

That is, ${}^{\text{opt}}\mathbf{p}=R\,{}^{\text{body}}\mathbf{p}$ maps body $x$ (forward) to optical $z$, body $y$ (left) to optical $-x$, and body $z$ (up) to optical $-y$.

```python
import numpy as np

# ENU -> NED, FLU -> FRD, body -> optical, all as coordinate changes
R_enu_to_ned = np.array([[0, 1, 0],
                         [1, 0, 0],
                         [0, 0, -1]], dtype=float)
R_flu_to_frd = np.diag([1.0, -1.0, -1.0])
R_body_to_opt = np.array([[0, -1, 0],
                          [0, 0, -1],
                          [1, 0, 0]], dtype=float)

for name, R in [("ENU->NED", R_enu_to_ned),
                ("FLU->FRD", R_flu_to_frd),
                ("body->opt", R_body_to_opt)]:
    print(f"{name:10s} det={np.linalg.det(R):+.0f}  orthogonal={np.allclose(R.T @ R, np.eye(3))}")

# A point 10 m east, 5 m north, 2 m up (ENU)
p_enu = np.array([10.0, 5.0, 2.0])
print("NED coords:", R_enu_to_ned @ p_enu)

# A point 3 m ahead of the camera in the body frame lies on the optical z axis
p_body = np.array([3.0, 0.0, 0.0])
print("optical   :", R_body_to_opt @ p_body)
```

**Output**

```text
ENU->NED   det=+1  orthogonal=True
FLU->FRD   det=+1  orthogonal=True
body->opt  det=+1  orthogonal=True
NED coords: [ 5. 10. -2.]
optical   : [0. 0. 3.]
```

The determinant check (all $+1$) confirms these are proper rotations rather than reflections.

### Composition Order and Motion Expressed in Different Frames

Given a current pose $T_{ab}$ and an incremental motion $\Delta$, the result depends on whether $\Delta$ is expressed in the **world (fixed) frame** or in the **body (moving) frame**:

| Increment expressed in | Update rule | Reading |
| --- | --- | --- |
| Moving (body) frame $\{b\}$ | $T_{ab}^{\text{new}}=T_{ab}\,\Delta$ | Right-multiply: "move relative to yourself" |
| Fixed (world) frame $\{a\}$ | $T_{ab}^{\text{new}}=\Delta\,T_{ab}$ | Left-multiply: "move relative to the world" |

Since $SE(3)$ is non-commutative, swapping the order gives a different pose. For example, "rotate $90^\circ$ then translate 1 m forward" differs from "translate 1 m forward then rotate $90^\circ$" when the translation is expressed in the frame being rotated.

**Intrinsic versus extrinsic rotation sequences (Euler angles).** A sequence of rotations about the *moving* axes (intrinsic) equals the reverse-order sequence about the *fixed* axes (extrinsic):

$$R=R_z(\psi)\,R_y(\theta)\,R_x(\phi)\quad\Longleftrightarrow\quad\text{intrinsic }z\text{-}y'\text{-}x''\ (\psi,\theta,\phi)\ \text{or extrinsic }x\text{-}y\text{-}z\ (\phi,\theta,\psi)$$

The common **roll-pitch-yaw** convention in robotics is $R=R_z(\text{yaw})R_y(\text{pitch})R_x(\text{roll})$ (ZYX intrinsic), applied to body coordinates to obtain world coordinates. Libraries name and order sequences differently, so always confirm the axis order, the intrinsic/extrinsic choice, and the angle ranges.

```python
import numpy as np

def Rz(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])

def make_T(R, t):
    T = np.eye(4); T[:3, :3] = R; T[:3, 3] = t
    return T

# Pose of body in world: at origin, yaw 90 degrees
T_wb = make_T(Rz(np.pi / 2), [0.0, 0.0, 0.0])

# Increment: move 1 m along x
delta = make_T(np.eye(3), [1.0, 0.0, 0.0])

body_frame_step  = T_wb @ delta       # increment expressed in the body frame
world_frame_step = delta @ T_wb       # increment expressed in the world frame

print("body-frame step  -> position:", np.round(body_frame_step[:3, 3], 6))
print("world-frame step -> position:", np.round(world_frame_step[:3, 3], 6))
```

**Output**

```text
body-frame step  -> position: [0. 1. 0.]
world-frame step -> position: [1. 0. 0.]
```

After a $90^\circ$ yaw, "1 m forward in the body frame" moves the robot along world $+y$, whereas "1 m along world $x$" moves it along world $+x$. The same matrices, multiplied in the other order, give different motions.

### Rotation Representations and Their Conventions

| Representation | Parameters | Singularities / ambiguities | Convention risks |
| --- | --- | --- | --- |
| Rotation matrix $R\in SO(3)$ | 9 (6 constraints) | None; needs re-orthonormalization | Row- versus column-vector use; active versus passive meaning |
| Euler angles | 3 | Gimbal lock at a middle-angle singularity; multiple equivalent triplets | 12 sequences (six Tait-Bryan, six proper Euler), intrinsic versus extrinsic, degrees versus radians |
| Axis-angle / rotation vector $\boldsymbol{\omega}\theta$ | 3 or 4 | Ambiguity at $\theta=0$ and $\theta=\pi$ | Whether the vector encodes angle in its norm |
| Unit quaternion | 4 (norm 1) | Double cover: $\mathbf{q}$ and $-\mathbf{q}$ give the same rotation | **Component order** (wxyz versus xyzw), Hamilton versus JPL handedness, active versus passive |
| Lie algebra $\mathfrak{so}(3)$ / $\mathfrak{se}(3)$ | 3 / 6 | Wrapping at $\pi$ | Ordering of translational and rotational components in twists ($[\mathbf{v},\boldsymbol{\omega}]$ versus $[\boldsymbol{\omega},\mathbf{v}]$) |

**Quaternion conventions.** A unit quaternion $\mathbf{q}=(q_w,\mathbf{q}_v)$ acts on a vector by $\mathbf{v}'=\mathbf{q}\otimes\mathbf{v}\otimes\mathbf{q}^{*}$ (Hamilton convention, active rotation). Known divergences:

- **Storage order**: Eigen stores as $(x,y,z,w)$ in memory but its constructor takes $(w,x,y,z)$; ROS messages use $(x,y,z,w)$; many math libraries and papers use $(w,x,y,z)$.
- **Hamilton versus JPL**: the multiplication rule for the imaginary units differs in handedness, changing the composition order, and JPL quaternions by default describe the *passive* (frame-to-frame) rotation. Mixing the two produces a rotation that is the inverse of the intended one.
- **Sign ambiguity**: $\mathbf{q}$ and $-\mathbf{q}$ are the same rotation, so comparison and interpolation must account for it (for example, flip sign so $q_w\ge0$ or the dot product is positive before averaging or SLERP).

```python
import numpy as np

def quat_mul(a, b):
    # Hamilton product, (w, x, y, z)
    aw, ax, ay, az = a
    bw, bx, by, bz = b
    return np.array([
        aw*bw - ax*bx - ay*by - az*bz,
        aw*bx + ax*bw + ay*bz - az*by,
        aw*by - ax*bz + ay*bw + az*bx,
        aw*bz + ax*by - ay*bx + az*bw])

def quat_conj(q):
    return np.array([q[0], -q[1], -q[2], -q[3]])

def rotate(q, v):
    qv = np.concatenate([[0.0], v])
    return quat_mul(quat_mul(q, qv), quat_conj(q))[1:]

def quat_from_axis_angle(axis, angle):
    axis = np.asarray(axis, float) / np.linalg.norm(axis)
    return np.concatenate([[np.cos(angle / 2)], np.sin(angle / 2) * axis])

def quat_to_R(q):
    w, x, y, z = q
    return np.array([
        [1 - 2*(y*y + z*z), 2*(x*y - z*w),     2*(x*z + y*w)],
        [2*(x*y + z*w),     1 - 2*(x*x + z*z), 2*(y*z - x*w)],
        [2*(x*z - y*w),     2*(y*z + x*w),     1 - 2*(x*x + y*y)]])

q = quat_from_axis_angle([0, 0, 1], np.pi / 2)
v = np.array([1.0, 0.0, 0.0])
print("rotate x by +90deg about z :", np.round(rotate(q, v), 6))
print("matches matrix form         :", np.allclose(quat_to_R(q) @ v, rotate(q, v)))
print("q and -q same rotation      :", np.allclose(rotate(-q, v), rotate(q, v)))

# Wrong component order silently gives a different rotation
q_xyzw_misread = np.array([q[1], q[2], q[3], q[0]])   # (x,y,z,w) read as (w,x,y,z)
print("misread order rotates x to  :", np.round(rotate(q_xyzw_misread / np.linalg.norm(q_xyzw_misread), v), 6))
```

**Output**

```text
rotate x by +90deg about z : [0. 1. 0.]
matches matrix form         : True
q and -q same rotation      : True
misread order rotates x to  : [ 0.  0. -1.]
```

Reading an $(x,y,z,w)$ quaternion as $(w,x,y,z)$ produces a valid-looking unit quaternion that represents a completely different rotation, which is why the component order must be documented at every interface.

### Row-Vector versus Column-Vector Conventions

Two matrix conventions coexist:

| Convention | Point transform | Chain of transforms | Typical users |
| --- | --- | --- | --- |
| **Column-vector** | $\mathbf{x}'=T\mathbf{x}$ | $T_{\text{total}}=T_3T_2T_1$ (rightmost applied first) | Robotics texts, ROS, Eigen, NumPy examples, most mathematics |
| **Row-vector** | $\mathbf{x}'=\mathbf{x}\,T$ | $T_{\text{total}}=T_1T_2T_3$ (leftmost applied first) | Some graphics APIs and legacy code |

The row-vector matrix is the transpose of the column-vector matrix ($T_{\text{row}}=T_{\text{col}}^T$), so translation appears in the last **row** rather than the last column. Memory layout is a separate axis: **row-major** (C, NumPy default) versus **column-major** (Fortran, Eigen default, OpenGL) determines how a flat array is interpreted. A column-major buffer read as row-major produces the transpose, which for a rotation is the inverse rotation and for an $SE(3)$ matrix breaks the last row, so an unexpectedly transposed pose is a signature of a layout mismatch.

### Frame Trees, TF, and Time

A robot's frames form a **tree** (each frame has exactly one parent), which guarantees a unique path between any two frames and avoids inconsistent loops. In ROS, the `tf2` library maintains this tree.

| Frame | Role | Continuity |
| --- | --- | --- |
| `map` | Global, world-fixed reference | May jump when localization corrects drift |
| `odom` | Locally consistent, drifts over time | Continuous (no jumps), but unbounded drift |
| `base_link` | Rigidly attached to the robot body | Continuous |
| Sensor frames (`camera_link`, `lidar`, `imu`) | Fixed relative to the body via extrinsic calibration | Static transforms |
| Tool / end-effector frames | Attached through the kinematic chain | Change with joint angles |

REP-105 defines the typical chain $\text{map}\to\text{odom}\to\text{base\_link}$. The localization module publishes the $\text{map}\to\text{odom}$ correction, while odometry publishes $\text{odom}\to\text{base\_link}$, so that the pose in `map` is the composition:

$$T_{\text{map,base}}=T_{\text{map,odom}}\,T_{\text{odom,base}}$$

In `tf2`, a transform message carries `header.frame_id` (the parent) and `child_frame_id`. The transform is described as **the pose of the child frame in the parent frame**, which also converts child coordinates into parent coordinates. [Inference] Because some texts describe TF transforms as "parent to child" they are easily misread as mapping parent coordinates to child coordinates; the safe reading is "pose of child in parent", and mapping a point from child coordinates to parent coordinates uses the transform as published.

**Time.** Frames move, so every transform has a validity time. Composing a transform at time $t_1$ with one at $t_2$ silently mixes different robot states. Practical rules:

- Timestamp each measurement at its **acquisition time**, not its arrival time.
- Query transforms at the measurement timestamp, using interpolation between buffered samples rather than the latest available.
- For fast-moving sensors (spinning lidar, rolling-shutter cameras), a single transform per scan is insufficient; apply **motion compensation** (deskewing) using a continuous-time or per-point pose.
- Distinguish **static** transforms (fixed extrinsics, time-independent) from **dynamic** ones, and treat clock offsets between devices as a calibration parameter.

```python
import numpy as np

def slerp(q0, q1, u):
    q0 = q0 / np.linalg.norm(q0); q1 = q1 / np.linalg.norm(q1)
    d = q0 @ q1
    if d < 0:                       # take the shorter arc (double-cover handling)
        q1, d = -q1, -d
    if d > 0.9995:                  # nearly parallel -> linear interpolation
        q = q0 + u * (q1 - q0)
        return q / np.linalg.norm(q)
    th = np.arccos(d)
    return (np.sin((1 - u) * th) * q0 + np.sin(u * th) * q1) / np.sin(th)

def interp_pose(t, t0, p0, q0, t1, p1, q1):
    u = (t - t0) / (t1 - t0)
    return (1 - u) * p0 + u * p1, slerp(q0, q1, u)

# Two buffered poses; query at a measurement timestamp between them
t0, t1 = 10.00, 10.10
p0, p1 = np.array([0.0, 0.0, 0.0]), np.array([0.5, 0.0, 0.0])
qz = lambda a: np.array([np.cos(a / 2), 0, 0, np.sin(a / 2)])
q0, q1 = qz(0.0), qz(0.2)

t_meas = 10.04
p, q = interp_pose(t_meas, t0, p0, q0, t1, p1, q1)
yaw = 2 * np.arctan2(q[3], q[0])
print("interpolated position:", np.round(p, 4))
print("interpolated yaw (rad):", round(yaw, 4))
```

**Output**

```text
interpolated position: [0.2 0. 0. ]
interpolated yaw (rad): 0.08
```

### Sensor Extrinsics and Calibration Conventions

An extrinsic calibration is a rigid transform between a sensor frame and a body frame. Typical pitfalls: reporting $T_{\text{sensor,body}}$ when the consumer expects $T_{\text{body,sensor}}$ (the inverse), or reporting the camera pose in the world versus the world pose in the camera.

| Quantity | Common name | Relationship |
| --- | --- | --- |
| ${}^{C}T_{W}$ (world in camera) | World-to-camera extrinsics, "view matrix" | Used to project world points: $\mathbf{x}_c=T_{cw}\mathbf{X}_w$ |
| ${}^{W}T_{C}$ (camera in world) | Camera pose, "camera-to-world" | Inverse of the above; the camera position in world is its translation part |

Computer-vision libraries (for example, OpenCV `solvePnP`, `rvec`/`tvec`) return the **world-to-camera** transform, while SLAM systems and ROS typically publish the **camera-in-world** pose. The camera center in world coordinates is $\mathbf{C}=-R_{cw}^T\mathbf{t}_{cw}$, not $\mathbf{t}_{cw}$.

**Hand-eye calibration** solves $AX=XB$ (eye-in-hand) or $AX=ZB$ variants, where $X$ is the fixed camera-to-flange (or camera-to-base) transform and $A$, $B$ are relative motions. Which of the several equivalent formulations the library implements, and whether outputs are $T_{\text{gripper,cam}}$ or $T_{\text{cam,gripper}}$, must be checked in the documentation.

**Camera model conventions**: the intrinsic matrix $K$ assumes pixel coordinates with origin at the top-left pixel center or corner (a half-pixel offset difference between libraries), and a specific distortion model (radial-tangential, equidistant/fisheye), and its parameters are in pixel units.

```python
import numpy as np

def make_T(R, t):
    T = np.eye(4); T[:3, :3] = R; T[:3, 3] = t
    return T

def inv_T(T):
    R, t = T[:3, :3], T[:3, 3]
    Ti = np.eye(4); Ti[:3, :3] = R.T; Ti[:3, 3] = -R.T @ t
    return Ti

def Rz(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])

# Camera located at (2, 1, 0) in the world, rotated 30 deg about z
T_wc = make_T(Rz(np.deg2rad(30)), [2.0, 1.0, 0.0])   # camera pose in world
T_cw = inv_T(T_wc)                                    # world-to-camera extrinsics

print("camera centre from T_wc     :", T_wc[:3, 3])
print("naive t of T_cw (WRONG)     :", np.round(T_cw[:3, 3], 4))
print("-R^T t of T_cw (correct)    :", np.round(-T_cw[:3, :3].T @ T_cw[:3, 3], 4))

# A world point projected through the extrinsics
X_w = np.array([4.0, 1.0, 0.0, 1.0])
print("point in camera frame       :", np.round((T_cw @ X_w)[:3], 4))
```

**Output**

```text
camera centre from T_wc     : [2. 1. 0.]
naive t of T_cw (WRONG)     : [-1.7321  0.2679  0.    ]
-R^T t of T_cw (correct)    : [2. 1. 0.]
point in camera frame       : [ 1.7321 -1.   0.   ]
```

### Robot Kinematics Conventions

Serial-chain forward kinematics assigns a frame to each link. Two widely used parameterizations:

| Convention | Idea | Parameters per joint | Notes |
| --- | --- | --- | --- |
| **Standard (distal) Denavit-Hartenberg** | Frame $i$ attached to the distal end of link $i$; $T_{i-1,i}=R_z(\theta_i)T_z(d_i)T_x(a_i)R_x(\alpha_i)$ | $\theta,d,a,\alpha$ | Original form (Denavit and Hartenberg, Paul) |
| **Modified (proximal) DH** | Frame $i$ attached to the proximal end; $T_{i-1,i}=R_x(\alpha_{i-1})T_x(a_{i-1})R_z(\theta_i)T_z(d_i)$ | $\alpha_{i-1},a_{i-1},\theta_i,d_i$ | Craig's convention; parameter indices shift |
| **Product of exponentials (POE)** | $T=e^{[\mathcal{S}_1]\theta_1}\cdots e^{[\mathcal{S}_n]\theta_n}M$ | Screw axes $\mathcal{S}_i$ plus home pose $M$ | No per-link frame assignment; well suited to calibration |
| **URDF** | Joint origin (`xyz`, `rpy`) and axis relative to parent link | Origin pose plus axis | `rpy` is extrinsic roll-pitch-yaw applied as $R_z R_y R_x$ |

The two DH variants produce different tables for the same robot, so a parameter table copied from a datasheet is meaningful only with its convention stated. Vendors also differ in the zero-position of joints, joint sign, and whether a $\pm\pi$ offset is folded into $\theta$.

**Screw and twist ordering.** A twist $\mathcal{V}$ combines angular and linear velocity, but the order is $[\boldsymbol{\omega};\mathbf{v}]$ in Modern Robotics and $[\mathbf{v};\boldsymbol{\omega}]$ in many other sources; wrenches similarly appear as $[\mathbf{m};\mathbf{f}]$ or $[\mathbf{f};\mathbf{m}]$. The Jacobian's rows and the adjoint matrix are permuted accordingly. Whether a twist is expressed in the **space frame** (fixed) or **body frame** (moving) also changes the Jacobian and the adjoint transform used to convert between them.

**Tool center point (TCP) and flange**: controllers report the pose of the flange or TCP relative to the robot base, with tool offsets configurable on the pendant. A pose commanded to the wrong tool definition places the end effector at a consistent but wrong offset.

### Geodetic and Global Frames

Robots that use GNSS work with several earth-related frames:

| Frame | Description |
| --- | --- |
| **WGS84 geodetic** (latitude, longitude, altitude) | Angular coordinates on the reference ellipsoid; not Cartesian |
| **ECEF** (Earth-Centered, Earth-Fixed) | Cartesian, origin at the Earth's center, rotates with the Earth |
| **ENU / NED local tangent plane** | Cartesian frame tangent to the ellipsoid at a chosen origin |
| **UTM / projected map coordinates** | Planar projection with a zone-dependent origin and distortion |

Local navigation typically converts geodetic fixes to a local ENU frame anchored at a survey origin, so that the numerics stay small and well conditioned (large ECEF magnitudes of about $6.4\times10^6$ m stress single-precision arithmetic). Altitude has several definitions (ellipsoidal height versus height above the geoid or mean sea level), and heading may be referenced to true north, magnetic north, or grid north, with declination and grid convergence differing between them. [Inference] Mixing these references without explicit conversion can produce heading and altitude errors of several degrees or many meters depending on location.

### Errors, Uncertainty, and Perturbation Conventions

Pose uncertainty is a covariance over a minimal representation, and the convention determines what the covariance means:

- **Left versus right perturbation**: $T=\exp(\boldsymbol{\xi}^\wedge)\bar{T}$ (left, world-frame) versus $T=\bar{T}\exp(\boldsymbol{\xi}^\wedge)$ (right, body-frame). Covariances and Jacobians differ between the two, and they are related by the adjoint $\text{Ad}_{\bar T}$.
- **Ordering of the 6-vector**: $[\text{translation};\text{rotation}]$ versus $[\text{rotation};\text{translation}]$, and whether rotation is a rotation vector or small Euler angles.
- **Frame of expression**: a covariance expressed in the body frame must be rotated into the world frame (via $\text{Ad}$) before fusion with world-frame measurements.

A covariance given without its perturbation side, parameter ordering, and reference frame cannot be fused safely. Robot state estimators (EKF, factor graphs) must use one convention consistently between the prediction model, measurement Jacobians, and the state update, because mixing left and right perturbations yields subtly inconsistent filters.

### Cross-Component Convention Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" font-family="sans-serif" font-size="13">
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold">Typical Frame Chain and Convention Boundaries (svg_diagram)</text>
<rect x="20" y="60" width="120" height="60" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="80" y="86" text-anchor="middle" font-weight="bold">earth / ECEF</text>
<text x="80" y="104" text-anchor="middle">GNSS, geodetic</text>
<rect x="170" y="60" width="120" height="60" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="230" y="86" text-anchor="middle" font-weight="bold">map (ENU)</text>
<text x="230" y="104" text-anchor="middle">global, may jump</text>
<rect x="320" y="60" width="120" height="60" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="380" y="86" text-anchor="middle" font-weight="bold">odom</text>
<text x="380" y="104" text-anchor="middle">smooth, drifts</text>
<rect x="470" y="60" width="120" height="60" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="530" y="86" text-anchor="middle" font-weight="bold">base_link</text>
<text x="530" y="104" text-anchor="middle">robot body (FLU)</text>
<line x1="140" y1="90" x2="170" y2="90" stroke="#374151" stroke-width="2" />
<line x1="290" y1="90" x2="320" y2="90" stroke="#374151" stroke-width="2" />
<line x1="440" y1="90" x2="470" y2="90" stroke="#374151" stroke-width="2" />
<rect x="260" y="200" width="130" height="60" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="325" y="226" text-anchor="middle" font-weight="bold">camera_link</text>
<text x="325" y="244" text-anchor="middle">body-aligned axes</text>
<rect x="430" y="200" width="130" height="60" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="495" y="226" text-anchor="middle" font-weight="bold">camera_optical</text>
<text x="495" y="244" text-anchor="middle">z forward, y down</text>
<rect x="90" y="200" width="130" height="60" rx="6" fill="#fce7f3" stroke="#be185d" />
<text x="155" y="226" text-anchor="middle" font-weight="bold">imu / lidar</text>
<text x="155" y="244" text-anchor="middle">static extrinsics</text>
<line x1="530" y1="120" x2="325" y2="200" stroke="#374151" />
<line x1="530" y1="120" x2="155" y2="200" stroke="#374151" />
<line x1="390" y1="230" x2="430" y2="230" stroke="#374151" stroke-width="2" />
<rect x="470" y="300" width="230" height="42" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="585" y="326" text-anchor="middle">pixels (u right, v down)</text>
<line x1="495" y1="260" x2="585" y2="300" stroke="#374151" />
<text x="200" y="320" text-anchor="middle" font-size="12">Each arrow is a transform with a documented direction,</text>
<text x="200" y="338" text-anchor="middle" font-size="12">timestamp, and convention; conversions happen at boundaries</text>
</svg>

```mermaid
flowchart TD
    A["Receive pose / transform from a component"] --> B{"Source and target
frame stated?"}
    B -- "No" --> X1["Reject or document
before use"]
    B -- "Yes" --> C{"Direction:
pose of child in parent
or inverse?"}
    C --> D["Normalize to project convention
(invert if needed)"]
    D --> E{"Rotation format?
matrix / quaternion / Euler"}
    E --> F["Convert with explicit order:
wxyz vs xyzw, sequence,
intrinsic vs extrinsic"]
    F --> G{"Axis convention?
ENU/NED, FLU/FRD,
optical"}
    G --> H["Apply fixed axis-change rotation
(check det = +1)"]
    H --> I{"Timestamp and
frame-tree path valid?"}
    I -- "No" --> X2["Interpolate / wait / drop
never use stale transform"]
    I -- "Yes" --> J["Compose in project notation
(inner labels cancel)"]
    J --> K["Validate: orthogonality, units,
known-answer test"]
```

### Design Guidelines for a Consistent Convention Policy

1. **Pick one internal convention and document it.** Recommended: right-handed frames, column vectors, transform named $T_{\text{target,source}}$ (or "pose of source in target"), quaternions as Hamilton $(x,y,z,w)$ or $(w,x,y,z)$ (state which), SI units, radians.
2. **Encode frames in names.** Use variable names that carry the labels (for example, `T_world_base`, `p_cam`, `v_body`), so that chaining errors are visible in code review.
3. **Convert only at system boundaries.** Wrap third-party libraries and hardware drivers in adapters that translate to the internal convention, and never let foreign conventions leak inward.
4. **Represent poses as a typed object**, not a raw 4x4 array or loose lists of floats, so that a transform carries its frame labels and cannot be applied to the wrong quantity.
5. **Store a single frame tree** with unique parents, distinguish static from dynamic transforms, and version calibration files with their convention.
6. **Test with known-answer cases**: identity, pure yaw of $90^\circ$, a point on each axis, a round trip $T\,T^{-1}=I$, and an independent hand computation for each conversion.
7. **Assert invariants at runtime**: $R^TR\approx I$, $\det R\approx+1$, unit quaternion norm, finite values, monotonic timestamps.
8. **Log frame IDs and timestamps** with every pose message to allow post-hoc diagnosis.

```python
import numpy as np
from dataclasses import dataclass

@dataclass(frozen=True)
class Transform:
    """Pose of `source` expressed in `target`: p_target = T @ p_source."""
    target: str
    source: str
    T: np.ndarray                                   # 4x4, column-vector convention

    def __post_init__(self):
        R = self.T[:3, :3]
        assert np.allclose(R.T @ R, np.eye(3), atol=1e-9), "R not orthonormal"
        assert np.isclose(np.linalg.det(R), 1.0, atol=1e-9), "R is a reflection"

    def inverse(self) -> "Transform":
        R, t = self.T[:3, :3], self.T[:3, 3]
        Ti = np.eye(4); Ti[:3, :3] = R.T; Ti[:3, 3] = -R.T @ t
        return Transform(self.source, self.target, Ti)

    def __matmul__(self, other: "Transform") -> "Transform":
        if self.source != other.target:
            raise ValueError(f"frame mismatch: {self.target}<-{self.source} "
                             f"cannot chain with {other.target}<-{other.source}")
        return Transform(self.target, other.source, self.T @ other.T)

    def apply(self, p_source: np.ndarray) -> np.ndarray:
        return self.T[:3, :3] @ p_source + self.T[:3, 3]

def Rz(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])

def make(target, source, R, t):
    T = np.eye(4); T[:3, :3] = R; T[:3, 3] = t
    return Transform(target, source, T)

T_world_base = make("world", "base", Rz(np.pi / 2), [1.0, 0.0, 0.0])
T_base_cam   = make("base", "cam", np.eye(3), [0.2, 0.0, 0.5])

T_world_cam = T_world_base @ T_base_cam             # labels cancel: base == base
print("chain OK, camera in world:", np.round(T_world_cam.T[:3, 3], 4))

try:
    T_base_cam @ T_world_base                       # wrong order -> caught immediately
except ValueError as e:
    print("caught:", e)
```

**Output**

```text
chain OK, camera in world: [0.5 0.2 0.5]
caught: frame mismatch: base<-cam cannot chain with world<-base
```

Encoding labels in the type turns a silent geometric error into an immediate exception.

### Debugging Convention Errors

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Result mirrored left-right or up-down | Handedness mismatch, or a reflection instead of a rotation | Compute $\det$ of the axis-change matrix; verify axes with a known asymmetric object |
| Rotation by the right angle in the wrong direction | Inverse used (active versus passive), or transposed matrix | Round trip test; compare against a known $+90^\circ$ yaw |
| Pose "moves opposite" to the robot | World-to-camera versus camera-to-world swapped | Print camera center as $-R^T\mathbf{t}$ |
| Small motions correct, large motions wrong | Composition order (left versus right multiply) | Test with a $90^\circ$ rotation followed by translation |
| Correct on one axis only | Euler sequence or angle order wrong; axes permuted | Test each axis individually with $\pm90^\circ$ |
| Rotation off by a fixed constant | Frame offset (for example, optical versus body frame, or heading reference) | Compare with a static calibration target |
| Values right but orientation garbled | Quaternion order (wxyz versus xyzw) or sign convention | Check the unit norm and apply to a known vector |
| Position off by a constant offset | Origin mismatch (map origin, tool center, flange versus TCP) | Command the origin and measure |
| Position off by a factor of 1000 or 57.3 | Unit mismatch (mm versus m, degrees versus radians) | Inspect magnitudes |
| Jitter or lag only while moving | Timestamp misalignment or latest-transform lookup | Query at measurement time; check clock sync |
| Transposed 4x4 | Row/column-major or row/column-vector mismatch | Inspect the last row versus the last column |

### Common Pitfalls

- **Bare matrices without labels**: a transform named `T` or `pose` invites direction errors; label with source and target.
- **Mixing active and passive interpretations** within one module.
- **Assuming all libraries agree**: quaternion order, Euler sequences, DH variants, camera axes, and image origins all vary.
- **Applying Euler angles without specifying sequence, intrinsic versus extrinsic, or units.**
- **Treating `tvec` from vision libraries as the camera position**: it is the world origin expressed in the camera frame.
- **Composing transforms from different timestamps**, or using the newest transform instead of the one valid at measurement time.
- **Interpolating rotations linearly** (matrix or Euler components) rather than with SLERP or on the manifold.
- **Ignoring quaternion sign ambiguity** when averaging, differencing, or interpolating.
- **Transforming normals, planes, or covariances as if they were points**: they use the rotation or adjoint, not the full point transform.
- **Reflecting instead of rotating** when converting between handedness systems.
- **Mixing meters and millimeters, degrees and radians**, especially across vendor SDKs and configuration files.
- **Ignoring geodetic subtleties**: ellipsoidal versus geoid height, true versus magnetic heading, and precision loss for large ECEF coordinates in float32.
- **Loops in the frame tree or multiple publishers for the same transform**, causing jumps or inconsistency.
- **Using rolled-in calibrations without their convention metadata**, so a recalibration silently inverts a transform.
- **Forgetting to re-orthonormalize** rotations accumulated over many compositions.

### Evaluation Checklist

1. Is every transform, pose, and vector named with its frames (source, target, or expressed-in), and is the direction unambiguous?
2. Is there a single documented internal convention for handedness, axes, units, rotation representation, quaternion order, and composition order?
3. Are third-party conventions (ROS REP-103/105, ENU/NED, optical frames, DH variants, URDF `rpy`) translated at explicit adapter boundaries?
4. Do chained transforms have matching inner frame labels, and is a mismatch detected automatically?
5. Are inverses computed in closed form for $SE(3)$, and are round trips $T\,T^{-1}=I$ tested?
6. Are all axis-change matrices verified to have $\det=+1$ and to be orthonormal?
7. Are frames arranged in a single tree with unique parents and clear static versus dynamic roles?
8. Is every measurement timestamped at acquisition, and are transforms queried at that time with proper interpolation?
9. Is motion compensation applied to sensors that move during a scan?
10. Are extrinsic calibrations stored with source and target frame, direction, units, and calibration method?
11. Are covariance conventions (perturbation side, ordering, frame of expression) specified and consistent across the estimator?
12. Are known-answer tests and runtime invariant checks in place for every conversion?

### Conclusion

Coordinate frames and transform conventions are the interface contract of a robot's geometry. The mathematics of $SE(3)$ is unambiguous, but its numerical use depends on choices that vary across libraries, vendors, and disciplines: handedness and axis directions, the direction and labeling of transforms, active versus passive interpretation, composition order, rotation parameterization and quaternion order, row versus column vector layout, DH variant, twist ordering, perturbation side, and time. Reliable systems fix one internal convention, encode frame labels in names and types so that errors surface as exceptions, convert foreign conventions only at boundaries, manage frames as a timestamped tree, and verify every conversion with known-answer tests and runtime invariants. Treated this way, convention bugs become detectable and localized instead of silent and pervasive.

**Related Topics**

- Homogeneous transforms, $SE(3)$, and Lie-group / Lie-algebra pose representations
- ROS REP-103 (units and coordinate conventions) and REP-105 (mobile robot frames), and `tf2` usage
- Euler angles, gimbal lock, quaternions, and SLERP interpolation
- Denavit-Hartenberg (standard and modified), product of exponentials, and URDF/SDF kinematic descriptions
- Camera intrinsics, extrinsics, distortion models, and hand-eye calibration
- Twists, wrenches, adjoint maps, and space versus body Jacobians
- Left/right perturbation models and covariance transformation via the adjoint
- Geodetic coordinate systems: WGS84, ECEF, ENU/NED, UTM, geoid height, and magnetic declination
- Time synchronization, timestamp handling, and motion compensation for spinning sensors
- Frame-aware typed pose libraries (for example, Sophus, manif, GTSAM, tf2 geometry types)