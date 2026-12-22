## Standard Frame Conventions: ENU, NED and Robot Frames


### Overview

Every robotic system must agree on how coordinate axes are oriented relative to the physical world and relative to the robot body. Different communities adopted different conventions: robotics middleware (ROS) favors East-North-Up (ENU) for the world and a forward-left-up body frame, while aerospace and aviation favor North-East-Down (NED) for the world and a forward-right-down body frame. Camera vision libraries add yet another convention (right-down-forward optical frames). Mixing these without explicit conversion is one of the most common sources of integration bugs in autonomous systems, such as flipped altitude, mirrored turns, and 90° heading errors.

A **coordinate frame** is defined by an origin and three orthonormal, right-handed axes. A **frame convention** is a rule that fixes which physical directions the axes point toward. Converting between conventions is a rigid change of basis, represented by a constant rotation matrix $R \in SO(3)$ (a proper rotation with $\det R = +1$), or, when the frames have different origins, a transform in $SE(3)$.

**Key Points**

- ENU: $x$ = East, $y$ = North, $z$ = Up. NED: $x$ = North, $y$ = East, $z$ = Down.
- Both ENU and NED are right-handed. Converting between them swaps $x$/$y$ and negates $z$.
- Body frames follow the same split: FLU (Forward-Left-Up) in ROS and FRD (Forward-Right-Down) in aerospace.
- Camera optical frames (right-down-forward) differ from body frames and require an explicit fixed transform.
- Yaw, pitch, and roll signs depend on the frame convention; the same physical heading has different numerical yaw values in ENU vs. NED.
- Conversion errors typically appear as mirrored motion, inverted altitude, or a constant 90° heading offset.

---

### Right-Handedness and Basis Change

A frame is right-handed if $\hat{\mathbf{x}} \times \hat{\mathbf{y}} = \hat{\mathbf{z}}$. A rotation matrix whose columns are the axes of frame $B$ expressed in frame $A$ is written $^{A}R_{B}$ and maps $B$-coordinates to $A$-coordinates:

$$^{A}\mathbf{v} = {}^{A}R_{B}\,{}^{B}\mathbf{v}, \qquad {}^{A}R_{B}^{-1} = {}^{A}R_{B}^{\top} = {}^{B}R_{A}$$

Pure axis relabeling with one reflection-like sign change can still be a proper rotation, as long as the determinant is $+1$. For example, swapping two axes alone has determinant $-1$ (a reflection, which would convert a right-handed frame to a left-handed one), so a conversion between right-handed frames must combine the swap with a sign flip.

---

### World Frames: ENU and NED

#### Definitions

| Property | ENU | NED |
| --- | --- | --- |
| $x$ axis | East | North |
| $y$ axis | North | East |
| $z$ axis | Up (away from Earth's center) | Down (toward Earth's center) |
| Handedness | Right-handed | Right-handed |
| Typical users | ROS (REP-103), geodesy/GIS software, many ground and mobile robots | Aerospace, avionics, PX4/ArduPilot internals, MAVLink, aircraft navigation |
| Positive yaw (rotation about $z$) | Counter-clockwise viewed from above (from East toward North) | Clockwise viewed from above (from North toward East) |
| Yaw reference | Zero yaw points East | Zero yaw points North (compass-like heading) |
| Altitude sign | Positive $z$ = higher | Positive $z$ = lower (so altitude $= -z$) |

The NED positive-yaw direction matches compass heading (clockwise from North), which is why aviation prefers it. ENU aligns with map coordinates (east = right, north = up on a page) and the common right-handed mathematical convention of counter-clockwise-positive angles.

#### Local Tangent Plane

Both ENU and NED are typically **local tangent plane** frames anchored at a reference point on the Earth's surface (a geodetic origin with latitude $\varphi_0$, longitude $\lambda_0$, height $h_0$). They approximate the Earth's surface as flat near the origin; the approximation degrades over distances of tens of kilometers. Related global frames include:

- **ECEF** (Earth-Centered, Earth-Fixed): origin at Earth's center, $z$ toward the North Pole, $x$ toward the intersection of the equator and prime meridian; rotates with the Earth.
- **ECI** (Earth-Centered Inertial): non-rotating; used for orbital and high-precision inertial navigation.
- **Geodetic** (latitude, longitude, height on an ellipsoid such as WGS 84): not Cartesian.

#### ENU ↔ NED Conversion

Column vectors map as:

$$\mathbf{v}_{NED} = \begin{bmatrix}0 & 1 & 0\\ 1 & 0 & 0\\ 0 & 0 & -1\end{bmatrix}\mathbf{v}_{ENU}, \qquad \mathbf{v}_{ENU} = \begin{bmatrix}0 & 1 & 0\\ 1 & 0 & 0\\ 0 & 0 & -1\end{bmatrix}\mathbf{v}_{NED}$$

The matrix $C_{NE}$ is symmetric and involutory ($C^2 = I$), so the same matrix converts in both directions. Its determinant is

$$\det\begin{bmatrix}0 & 1 & 0\\ 1 & 0 & 0\\ 0 & 0 & -1\end{bmatrix} = (-1)(-1) = +1$$

(swap contributes $-1$, the $z$ negation contributes $-1$), so it is a proper rotation: a 180° rotation about the axis $(1,1,0)/\sqrt{2}$.

**Component mapping:**

| ENU component | NED component |
| --- | --- |
| East | $y$ |
| North | $x$ |
| Up | $-z$ |

**Yaw conversion (heading about the vertical axis):** with $\psi_{ENU}$ measured counter-clockwise from East and $\psi_{NED}$ measured clockwise from North:

$$\psi_{NED} = \frac{\pi}{2} - \psi_{ENU} \pmod{2\pi}$$

For example, a robot facing North has $\psi_{ENU} = 90°$ and $\psi_{NED} = 0°$; facing East has $\psi_{ENU}=0°$ and $\psi_{NED}=90°$.

---

### Body Frames: FLU, FRD, and Others

| Frame | $x$ | $y$ | $z$ | Typical Use |
| --- | --- | --- | --- | --- |
| FLU (Forward-Left-Up) | Forward | Left | Up | ROS body frames (`base_link`), ground robots, manipulators' mobile bases |
| FRD (Forward-Right-Down) | Forward | Right | Down | Aircraft body frame, PX4/ArduPilot, MAVLink attitude messages |
| RFU (Right-Forward-Up) | Right | Forward | Up | Some game engines and CAD tools |
| Optical (camera) | Right | Down | Forward | OpenCV, ROS optical frames (`*_optical_frame`) |

Both FLU and FRD are right-handed. FLU→FRD conversion is a 180° rotation about the forward ($x$) axis:

$$R_{FRD \leftarrow FLU} = \operatorname{diag}(1,-1,-1)$$

which negates the $y$ and $z$ components. It has determinant $+1$ and is also its own inverse.

#### Roll, Pitch, Yaw Sign Conventions

Under FRD with NED world, the standard aerospace attitude uses ZYX intrinsic Euler angles (yaw-pitch-roll):

- Roll positive: right wing down.
- Pitch positive: nose up.
- Yaw positive: nose turns right (clockwise from above), i.e., increasing compass heading.

Under FLU with ENU world (ROS convention), the same ZYX sequence yields:

- Roll positive: right side goes down (rotation about forward $x$ using the right-hand rule, with $y$ = left and $z$ = up, so positive roll lowers the *left*... see note below).
- Pitch positive: nose goes down (positive rotation about the left-pointing $y$ axis).
- Yaw positive: counter-clockwise from above (nose turns left).

**Sign check for FLU:** rotation about $+x$ (forward) by a positive angle by the right-hand rule moves $+y$ (left) toward $+z$ (up), so the left side rises and the right side goes down. Rotation about $+y$ (left) by a positive angle moves $+z$ (up) toward $+x$ (forward), so the nose goes down. Rotation about $+z$ (up) by a positive angle moves $+x$ toward $+y$, turning the nose left (counter-clockwise from above).

Corresponding checks under FRD: rotation about $+x$ moves $+y$ (right) toward $+z$ (down), so the right side goes down; rotation about $+y$ (right) moves $+z$ (down) toward $+x$ (forward), so the nose rises; rotation about $+z$ (down) moves $+x$ toward $+y$ (right), turning the nose right (clockwise from above).

Because the roll/pitch/yaw signs differ between FLU/ENU and FRD/NED, avoid converting by negating individual Euler angles; convert the full rotation (quaternion or matrix) instead.

---

### Full Attitude Conversion Between Conventions

Let $^{W}R_{B}$ denote body-to-world rotation. Given an attitude estimate expressed in one convention pair, the equivalent attitude in the other pair uses both a world-frame change and a body-frame change:

$$^{ENU}R_{FLU} = C_{ENU\leftarrow NED}\ \,{}^{NED}R_{FRD}\ \,C_{FRD\leftarrow FLU}$$

with

$$C_{ENU\leftarrow NED} = \begin{bmatrix}0&1&0\\1&0&0\\0&0&-1\end{bmatrix}, \qquad C_{FRD\leftarrow FLU} = \begin{bmatrix}1&0&0\\0&-1&0\\0&0&-1\end{bmatrix}$$

This is a **similarity-like sandwich**: pre-multiplication changes the world basis, post-multiplication changes the body basis. Forgetting one side produces attitude errors that appear correct at level flight but wrong during rolls or turns.

In terms of quaternions, if $q_{NED}^{FRD}$ is the quaternion for $^{NED}R_{FRD}$, then

$$q_{ENU}^{FLU} = q_{ENU\leftarrow NED} \otimes q_{NED}^{FRD} \otimes q_{FRD\leftarrow FLU}$$

where $q_{ENU\leftarrow NED}$ corresponds to the 180° rotation about $(1,1,0)/\sqrt{2}$ and $q_{FRD\leftarrow FLU}$ to the 180° rotation about $x$. Component ordering (w-first vs. w-last) varies by library and must be checked.

**Vectors and angular velocity:** position, velocity, acceleration, and angular velocity are true vectors (or pseudo-vectors under proper rotations) and transform by the same matrix as the frame change. Angular velocity in the body frame converts as $\boldsymbol{\omega}_{FLU} = C_{FLU\leftarrow FRD}\,\boldsymbol{\omega}_{FRD}$, i.e., $(\omega_x,-\omega_y,-\omega_z)$.

---

### Camera Optical Frames

A pinhole camera model conventionally uses:

- $x$: right in the image
- $y$: down in the image
- $z$: forward along the optical axis

A point in the optical frame is projected as $u = f_x x/z + c_x$, $v = f_y y/z + c_y$. The transform from an FLU body-style camera frame (forward $x$, left $y$, up $z$) to the optical frame:

$$R_{optical \leftarrow FLU} = \begin{bmatrix}0 & -1 & 0\\ 0 & 0 & -1\\ 1 & 0 & 0\end{bmatrix}$$

Reading the rows: optical $x$ (right) $= -$FLU $y$ (left); optical $y$ (down) $= -$FLU $z$ (up); optical $z$ (forward) $=$ FLU $x$. Its determinant is $+1$. In ROS, this is commonly expressed as a fixed transform between `camera_link` (FLU) and `camera_optical_frame`, equivalent to a rotation of roughly $(-90°, 0°, -90°)$ in roll-pitch-yaw applied to the parent frame (order and sign depend on the exact convention used to specify the fixed transform, so verify by transforming a test vector).

Other sensor frame conventions:

| Sensor | Typical Convention |
| --- | --- |
| Lidar (spinning) | Sensor frame with $x$ forward, $y$ left, $z$ up (FLU-like); vendors differ |
| IMU | Vendor-defined; datasheet axes may be forward-right-down or forward-left-up; check the silkscreen or datasheet |
| GNSS receiver | Outputs geodetic or NED/ENU velocity; check the message definition |
| Magnetometer | Reports the field in the sensor frame; heading requires tilt compensation and declination correction |
| Depth camera | Often optical (right-down-forward); some publish a body-style frame |

---

### Illustration: ENU and NED Axes

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 300" role="img" aria-label="ENU versus NED axis orientation (svg_diagram)">
<title>ENU vs NED Axes (svg_diagram)</title>
<rect x="0" y="0" width="560" height="300" fill="#ffffff" stroke="#cccccc" />
<text x="280" y="24" font-family="sans-serif" font-size="14" text-anchor="middle" font-weight="bold">ENU vs. NED Horizontal Axes, Top-Down View (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" text-anchor="middle">
<text x="140" y="55" font-weight="bold" fill="#1f77b4">ENU</text>
<circle cx="140" cy="170" r="4" fill="#333" />
<line x1="140" y1="170" x2="230" y2="170" stroke="#1f77b4" stroke-width="2.5" marker-end="url(#ar1)" />
<text x="245" y="174" fill="#1f77b4">x = East</text>
<line x1="140" y1="170" x2="140" y2="80" stroke="#1f77b4" stroke-width="2.5" marker-end="url(#ar1)" />
<text x="140" y="72" fill="#1f77b4">y = North</text>
<text x="140" y="200" fill="#1f77b4">z = Up (out of page)</text>
<text x="420" y="55" font-weight="bold" fill="#d62728">NED</text>
<circle cx="420" cy="170" r="4" fill="#333" />
<line x1="420" y1="170" x2="420" y2="80" stroke="#d62728" stroke-width="2.5" marker-end="url(#ar2)" />
<text x="420" y="72" fill="#d62728">x = North</text>
<line x1="420" y1="170" x2="510" y2="170" stroke="#d62728" stroke-width="2.5" marker-end="url(#ar2)" />
<text x="525" y="174" fill="#d62728">y = East</text>
<text x="420" y="200" fill="#d62728">z = Down (into page)</text>
<text x="280" y="270" fill="#333">Both are right-handed; the swap of x/y is paired with negating z</text>
</g>
</svg>

---

### Transform Chain in a Typical System

```mermaid
flowchart TD
    ECEF[ECEF Global Frame] --> ENU[Local ENU or NED Tangent Frame]
    ENU --> ODOM[odom / local world]
    ODOM --> BASE[base_link FLU]
    BASE --> IMU[imu_link<br/>vendor axes]
    BASE --> CAM[camera_link FLU]
    CAM --> OPT[camera_optical_frame<br/>right-down-forward]
    BASE --> LIDAR[lidar_link]
    NED[NED World] -.C_ENU_NED.-> ENU
    FRD[FRD Body] -.C_FLU_FRD.-> BASE
```

Design guidance:

- Choose one internal convention for the whole software stack and convert at the boundary where external data enters (flight controller, GNSS driver, vendor SDK).
- Name variables with frame suffixes, such as `pos_enu`, `vel_ned`, `q_flu_enu` or `T_enu_flu`, so mismatches are visible in code review.
- Keep conversion functions in a single, unit-tested module.

---

### Implementation Examples

#### Example: ENU/NED and FLU/FRD Conversions (Python)

```python
import numpy as np

# World conversion: ENU <-> NED (self-inverse)
C_ENU_NED = np.array([[0, 1, 0],
                      [1, 0, 0],
                      [0, 0, -1]], dtype=float)

# Body conversion: FLU <-> FRD (self-inverse)
C_FLU_FRD = np.diag([1.0, -1.0, -1.0])

def vec_enu_to_ned(v):
    return C_ENU_NED @ v

def vec_ned_to_enu(v):
    return C_ENU_NED @ v

def rot_ned_frd_to_enu_flu(R_ned_frd):
    """Body-to-world rotation: (NED, FRD) -> (ENU, FLU)."""
    return C_ENU_NED @ R_ned_frd @ C_FLU_FRD

def rot_enu_flu_to_ned_frd(R_enu_flu):
    return C_ENU_NED @ R_enu_flu @ C_FLU_FRD  # both matrices are involutions

# Sanity checks
assert np.isclose(np.linalg.det(C_ENU_NED), 1.0)
assert np.isclose(np.linalg.det(C_FLU_FRD), 1.0)
assert np.allclose(C_ENU_NED @ C_ENU_NED, np.eye(3))

# A vehicle heading North, level. NED/FRD: yaw = 0 -> identity rotation.
R_ned_frd = np.eye(3)
R_enu_flu = rot_ned_frd_to_enu_flu(R_ned_frd)

forward_body_flu = np.array([1.0, 0.0, 0.0])
forward_world_enu = R_enu_flu @ forward_body_flu
print("Forward direction in ENU:", np.round(forward_world_enu, 3))
```

**Output:**



```
Forward direction in ENU: [0. 1. 0.]
```

The forward axis maps to the ENU $y$ axis (North), confirming the vehicle is heading North.

#### Example: Yaw Conversion and Wrapping

```python
def yaw_enu_to_ned(yaw_enu):
    """Both in radians. ENU: CCW from East. NED: CW from North."""
    yaw = np.pi / 2 - yaw_enu
    return (yaw + np.pi) % (2 * np.pi) - np.pi   # wrap to [-pi, pi)

def yaw_ned_to_enu(yaw_ned):
    return yaw_enu_to_ned(yaw_ned)               # same formula (self-inverse)

print(np.degrees(yaw_enu_to_ned(np.radians(90))))   # facing North
print(np.degrees(yaw_enu_to_ned(np.radians(0))))    # facing East
print(np.degrees(yaw_enu_to_ned(np.radians(180))))  # facing West
```

**Output:**



```
0.0
90.0
-90.0
```

Facing West in NED is a heading of $-90°$ (equivalently $270°$).

#### Example: Quaternion Conversion Using SciPy

```python
from scipy.spatial.transform import Rotation as R

def q_ned_frd_to_enu_flu(q_xyzw):
    """Input/output quaternions in SciPy's [x, y, z, w] order (body-to-world)."""
    R_in = R.from_quat(q_xyzw).as_matrix()
    R_out = C_ENU_NED @ R_in @ C_FLU_FRD
    return R.from_matrix(R_out).as_quat()

# Vehicle heading East, level, in NED/FRD: yaw = +90 deg about Down
q_ned = R.from_euler('z', 90, degrees=True).as_quat()
q_enu = q_ned_frd_to_enu_flu(q_ned)
yaw_enu = R.from_quat(q_enu).as_euler('zyx', degrees=True)[0]
print("ENU yaw (deg):", round(yaw_enu, 1))
```

**Output:**



```
ENU yaw (deg): 0.0
```

Facing East corresponds to zero yaw in ENU, as the definition requires.

#### Example: Publishing a Fixed Optical-Frame Transform (ROS 2, Python)

```python
from tf2_ros import StaticTransformBroadcaster
from geometry_msgs.msg import TransformStamped
from rclpy.node import Node
import numpy as np
from scipy.spatial.transform import Rotation as R

class CameraFramePublisher(Node):
    def __init__(self):
        super().__init__("camera_frame_pub")
        br = StaticTransformBroadcaster(self)
        # optical = right(-left), down(-up), forward(forward)
        R_flu_opt = np.array([[0, 0, 1],
                              [-1, 0, 0],
                              [0, -1, 0]], dtype=float)  # columns: optical axes in FLU
        q = R.from_matrix(R_flu_opt).as_quat()           # x, y, z, w
        t = TransformStamped()
        t.header.stamp = self.get_clock().now().to_msg()
        t.header.frame_id = "camera_link"
        t.child_frame_id = "camera_optical_frame"
        t.transform.rotation.x, t.transform.rotation.y = q[0], q[1]
        t.transform.rotation.z, t.transform.rotation.w = q[2], q[3]
        br.sendTransform(t)
```

Here the matrix columns are the optical axes expressed in the parent FLU frame: optical $x$ (right) $= (0,-1,0)$, optical $y$ (down) $= (0,0,-1)$, optical $z$ (forward) $= (1,0,0)$. This is $^{FLU}R_{optical}$, the transpose of $R_{optical\leftarrow FLU}$ given earlier.

#### Example: Geodetic to Local ENU (Flat-Earth Approximation)

```python
def geodetic_to_enu_approx(lat, lon, alt, lat0, lon0, alt0):
    """Small-area approximation on WGS 84. Angles in degrees, meters out."""
    a = 6378137.0
    e2 = 6.69437999014e-3
    lat0r = np.radians(lat0)
    s = np.sin(lat0r)
    N = a / np.sqrt(1 - e2 * s**2)                    # prime vertical radius
    M = a * (1 - e2) / (1 - e2 * s**2) ** 1.5         # meridional radius
    east = np.radians(lon - lon0) * (N + alt0) * np.cos(lat0r)
    north = np.radians(lat - lat0) * (M + alt0)
    up = alt - alt0
    return np.array([east, north, up])

enu = geodetic_to_enu_approx(14.5995, 120.9842 + 0.001, 10.0, 14.5995, 120.9842, 10.0)
print(np.round(enu, 2))   # about 108 m east for 0.001 deg of longitude near 14.6 N
```

For accurate results over larger areas, convert geodetic to ECEF and then rotate into the local tangent frame using the origin's latitude and longitude:

$$R_{ENU \leftarrow ECEF} = \begin{bmatrix}-\sin\lambda_0 & \cos\lambda_0 & 0\\ -\sin\varphi_0\cos\lambda_0 & -\sin\varphi_0\sin\lambda_0 & \cos\varphi_0\\ \cos\varphi_0\cos\lambda_0 & \cos\varphi_0\sin\lambda_0 & \sin\varphi_0\end{bmatrix}$$



$$\mathbf{p}_{ENU} = R_{ENU\leftarrow ECEF}\,(\mathbf{p}_{ECEF} - \mathbf{p}_{ECEF,0})$$

The corresponding NED rotation has rows North, East, Down:

$$R_{NED \leftarrow ECEF} = \begin{bmatrix}-\sin\varphi_0\cos\lambda_0 & -\sin\varphi_0\sin\lambda_0 & \cos\varphi_0\\ -\sin\lambda_0 & \cos\lambda_0 & 0\\ -\cos\varphi_0\cos\lambda_0 & -\cos\varphi_0\sin\lambda_0 & -\sin\varphi_0\end{bmatrix}$$



---

### ROS Conventions (REP-103 and REP-105)

- **Units and handedness (REP-103):** meters, seconds, radians, kilograms; right-handed frames.
- **Body frame:** $x$ forward, $y$ left, $z$ up.
- **Suffix convention:** when a frame is conventionally optical, the suffix `_optical` denotes right-down-forward.
- **Global frame convention:** ROS prefers ENU; if a source (e.g., a flight controller) reports NED, convert at the boundary. Some ROS packages (such as MAVROS) convert between NED/FRD and ENU/FLU internally, so verify what a given driver publishes.
- **Frame chain (REP-105):** `earth → map → odom → base_link`. `map` and `odom` are typically ENU-aligned or arbitrarily aligned local frames; an `earth` (ECEF) frame is optional.
- **Compass heading:** the `sensor_msgs/Imu` orientation is expected in ENU-based conventions when a magnetometer is used, so a heading of zero corresponds to East; consult the driver documentation, as some drivers deviate.

Details of these REPs and specific driver behaviors can change between releases, so check the current documentation of your distribution.

---

### Other Platform Conventions

| Platform / Library | World | Body | Notes |
| --- | --- | --- | --- |
| ROS / ROS 2 | ENU (map/odom) | FLU | REP-103 |
| PX4 (internal) | NED | FRD | Uplink to ROS through conversion |
| ArduPilot / MAVLink | NED | FRD | Local position messages are NED |
| Aircraft dynamics (Stevens & Lewis) | NED | FRD | Standard flight mechanics texts |
| Unity (game engine) | Y-up, left-handed | — | Left-handed; conversion needs a handedness flip |
| Unreal Engine | Z-up, left-handed | X forward, Y right | Left-handed; requires a reflection when interfacing with right-handed robotics stacks |
| OpenCV | — | Optical (right-down-forward) | Camera pose conventions differ (world-to-camera vs. camera-to-world) |
| Gazebo / SDF | Right-handed, Z-up | FLU | ENU-aligned by default, but world orientation is configurable |
| Automotive (ISO 8855) | Right-handed | x forward, y left, z up | Yaw positive counter-clockwise |
| SAE J670 (vehicle) | Right-handed | x forward, y right, z down | Similar to aerospace |

Handedness conversion (right ↔ left) is a reflection with $\det=-1$ and is not expressible as an $SO(3)$ rotation; it must be handled explicitly, and it also flips the sign of pseudo-vectors (like angular velocity) relative to a simple component relabeling.

---

### Common Pitfalls

| Pitfall | Symptom | Fix |
| --- | --- | --- |
| Treating NED $z$ as up | Altitude reversed; vehicle "climbs" when it descends | Use $\text{altitude} = -z_{NED}$ or convert to ENU |
| Converting only the world frame, not the body frame | Correct at level flight, wrong in rolls and pitches | Apply both sides of the sandwich: $C_{world}RC_{body}$ |
| Negating individual Euler angles | Incorrect results away from small angles | Convert full quaternions or rotation matrices |
| Applying $\psi_{ENU}=\psi_{NED}$ | Constant offset and mirrored turns | Use $\psi_{NED} = \pi/2 - \psi_{ENU}$ |
| Camera in body-style axes when a model expects optical | Projection errors, mirrored maps | Insert the fixed optical transform |
| Confusing $^{A}R_{B}$ with $^{B}R_{A}$ | Inverted motion direction | Use frame-suffixed naming; test with a known vector |
| Quaternion component order mismatch (wxyz vs. xyzw) | Garbage attitudes | Check the library and message definitions |
| Assuming IMU axes match the robot body | Axes swapped or inverted | Read the datasheet; calibrate or add a fixed transform |
| Ignoring magnetic declination | Heading offset relative to true North | Add the local declination to magnetic heading |
| Using flat-earth ENU over large areas | Growing position error | Use ECEF-based conversion or a map projection such as UTM |
| Forgetting angular velocity and covariance conversion | Filter divergence | Transform angular velocity by the frame-change matrix, and covariances by $C\Sigma C^\top$ |
| Mixing left-handed engine frames with right-handed stacks | Mirror-image scenes | Apply an explicit reflection at the interface |

---

### Testing and Verification Checklist

1. **Determinant test:** all frame-change matrices must satisfy $\det=+1$ (unless deliberately handling handedness).
2. **Cardinal direction tests:** North-facing level vehicle should produce forward $= (0,1,0)$ in ENU and $(1,0,0)$ in NED.
3. **Altitude test:** raise the vehicle physically or in simulation and confirm the sign of $z$ in each convention.
4. **Roll and pitch test:** roll the platform physically and check the sign of the rotation rate about each axis against expectations (right wing down = positive roll in FRD).
5. **Round trip:** convert NED→ENU→NED for random rotations and confirm the identity within numerical tolerance.
6. **Visual check:** display all frames in a 3D viewer (red = $x$, green = $y$, blue = $z$ by common convention).
7. **Covariance rotation:** verify that eigenvalues are preserved and eigenvectors rotate when converting covariances.
8. **Sensor cross-check:** compare GNSS-derived heading, magnetometer heading, and odometry heading, and confirm they agree after conversion.

---

**Conclusion**

ENU and NED are two right-handed conventions for local world frames, and FLU and FRD are their body-frame counterparts. Robotics software built around ROS uses ENU with FLU, while aviation systems and flight controllers use NED with FRD. Converting between them requires a fixed change-of-basis matrix on each side of an attitude rotation, plus consistent handling of yaw definition, angular velocity, and covariances. Camera optical frames add a third convention that requires an explicit fixed transform. Robust systems choose a single internal convention, convert at hardware and middleware boundaries, encode frame names in variable names, and verify conversions with unit tests on known orientations. Behavior of specific drivers, message definitions, and simulators may vary by version and configuration, so confirm each component's documented convention before integration.

**Next Steps**

- Geodetic coordinates, ECEF, and map projections (WGS 84, UTM) for large-scale navigation
- Sensor extrinsic calibration between IMU, camera, and lidar frames
- Magnetometer calibration, declination, and heading estimation
- Attitude representations: Euler angle sequences, quaternions, and gimbal lock
- MAVROS and PX4-ROS 2 bridging conventions
- Inertial navigation in rotating Earth frames (Coriolis and transport rate)
- Handedness conversion for game-engine and simulation interfaces
- Frame naming policies and TF tree design for multi-robot systems