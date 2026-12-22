## Vision Guided Robotics Integration


### Overview

Vision guided robotics (VGR) lets a robot adapt to part position and orientation instead of relying on fixtures that place every part at the same spot. A camera (2D or 3D) measures where a part is, software converts that measurement into the robot's coordinate system, and the robot controller moves to the computed pose. The core integration problem is **making a measurement in camera pixels or camera-frame millimeters usable as a motion target in robot-base coordinates, at the right time, with known accuracy, and with defined behavior when anything fails.**

A VGR cell combines four disciplines: optics and imaging, calibration and geometry, communication and timing, and robot application logic. Weakness in any one limits the whole system.

**Key Points**

- Accuracy is dominated by calibration quality, robot absolute accuracy, and timing, not only by camera resolution.
- Every result must carry a sequence ID, a validity flag, and a quality score, so the robot never acts on stale or low-confidence data.
- Decide early whether the vision system returns an absolute pose in a calibrated robot frame or an offset relative to a taught reference.
- Vision is a non-safety function. Protective functions must remain on certified safety channels.

### Cell Architecture Reference

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 480" width="800" height="480" role="img">
<title>Camera and Robot Coordinate Frames (svg_diagram)</title>
<rect x="0" y="0" width="800" height="480" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Camera and Robot Coordinate Frames (svg_diagram)</text>
<text x="200" y="52" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Eye-in-hand</text>
<text x="600" y="52" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Eye-to-hand (fixed camera)</text>
<line x1="400" y1="40" x2="400" y2="380" stroke="#cccccc" stroke-width="1" />
<line x1="20" y1="360" x2="380" y2="360" stroke="#888888" stroke-width="3" />
<rect x="40" y="330" width="60" height="30" fill="#e8f0fe" stroke="#1a56db" stroke-width="2" />
<text x="70" y="350" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">{B}</text>
<polyline points="70,330 70,250 170,190" fill="none" stroke="#555555" stroke-width="6" />
<circle cx="170" cy="190" r="6" fill="#1e8e3e" />
<text x="172" y="218" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">{F}</text>
<rect x="182" y="178" width="44" height="24" fill="#e6f6ec" stroke="#1e8e3e" stroke-width="2" />
<text x="204" y="194" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">{C}</text>
<rect x="250" y="340" width="70" height="20" fill="#fff4e0" stroke="#e8710a" stroke-width="2" />
<text x="285" y="355" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">{O}</text>
<line x1="204" y1="202" x2="285" y2="340" stroke="#e8710a" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="40" y="404" font-family="sans-serif" font-size="11" fill="#111111">T_BF robot (forward kinematics)</text>
<text x="40" y="420" font-family="sans-serif" font-size="11" fill="#111111">T_FC hand-eye calibration (fixed)</text>
<text x="40" y="436" font-family="sans-serif" font-size="11" fill="#111111">T_CO vision measurement</text>
<text x="40" y="454" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">T_BO = T_BF · T_FC · T_CO</text>
<line x1="420" y1="360" x2="780" y2="360" stroke="#888888" stroke-width="3" />
<rect x="430" y="330" width="60" height="30" fill="#e8f0fe" stroke="#1a56db" stroke-width="2" />
<text x="460" y="350" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">{B}</text>
<polyline points="460,330 460,260 540,230" fill="none" stroke="#555555" stroke-width="6" />
<circle cx="540" cy="230" r="6" fill="#1e8e3e" />
<text x="556" y="252" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">{F}</text>
<polyline points="675,70 675,62 760,62 760,360" fill="none" stroke="#555555" stroke-width="4" />
<rect x="650" y="70" width="50" height="24" fill="#e6f6ec" stroke="#1e8e3e" stroke-width="2" />
<text x="675" y="86" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">{C}</text>
<rect x="600" y="340" width="70" height="20" fill="#fff4e0" stroke="#e8710a" stroke-width="2" />
<text x="635" y="355" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">{O}</text>
<line x1="675" y1="94" x2="635" y2="340" stroke="#e8710a" stroke-width="1.5" stroke-dasharray="5,4" />
<path d="M 490 335 Q 560 120 650 90" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#a)" />
<text x="440" y="120" font-family="sans-serif" font-size="11" fill="#111111">T_BC hand-eye calibration</text>
<text x="430" y="404" font-family="sans-serif" font-size="11" fill="#111111">T_BC hand-eye calibration (fixed)</text>
<text x="430" y="420" font-family="sans-serif" font-size="11" fill="#111111">T_CO vision measurement</text>
<text x="430" y="438" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">T_BO = T_BC · T_CO</text>

<text x="400" y="472" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Grasp pose: T_BG = T_BO · T_OG (T_OG taught or derived from a part model)</text>

</svg>

In the diagram, $\{B\}$ is the robot base frame, $\{F\}$ the flange (or tool) frame, $\{C\}$ the camera frame and $\{O\}$ the object frame. $T_{XY}$ denotes the pose of frame $Y$ expressed in frame $X$.

### Camera Placement Configurations

| Configuration | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Eye-to-hand (fixed camera)** | Camera mounted on a stand or frame, viewing the pick area | Simple geometry, camera never moves, can image while robot works elsewhere, one calibration to maintain | Fixed FOV and resolution trade-off, robot or tooling can occlude, vibration of the mount directly affects accuracy |
| **Eye-in-hand (robot-mounted)** | Camera mounted on the flange or tool | Variable viewpoint, close range gives higher effective resolution, one camera covers many stations, errors are partly absorbed by local calibration | Needs the robot pose at the moment of exposure, motion blur if imaging in motion, cable management, payload and reach impact, tool changes affect the view |
| **Hybrid (global + local)** | Fixed camera for coarse localization, eye-in-hand for fine refinement | Best accuracy for large FOV with tight tolerances | More calibration, more integration logic, longer cycle |
| **Line-scan / conveyor camera** | Camera or laser profiler scans parts as the conveyor moves | Very high resolution on long or fast products | Needs encoder synchronization, scan direction fixed |

| Dimensionality | Output | Typical applications |
| --- | --- | --- |
| **2D** | Position $(x, y)$ and rotation about the optical axis on a known plane | Flat parts on conveyors or trays, kitting, labeling, screw driving on planar surfaces |
| **2.5D** | 2D plus height from a known Z, a laser point, or scale change | Layered pallets, stacked flat items |
| **3D** | Full 6-DOF pose from point clouds or depth images | Bin picking, depalletizing mixed cases, unstructured parts, welding seam finding |

### Imaging Fundamentals for Integrators

**Pixel resolution and field of view.** The spatial sampling (millimeters per pixel) over a field of view is:

$$p = \frac{FOV}{N_{px}}$$

For example, a 300 mm field of view imaged on 2448 pixels gives $p = 300/2448 \approx 0.1225$ mm/px. Detection precision is not the same as pixel size. As a rule of thumb, a feature that must be located reliably should span at least 3 to 5 pixels, and sub-pixel algorithms can locate edges to a fraction of a pixel [Inference: achievable sub-pixel precision depends on contrast, edge quality, lens quality and the algorithm].

**Lens and FOV.** For working distance much larger than focal length, the field of view is approximately:

$$FOV \approx \frac{s \cdot WD}{f}$$

where $s$ is the sensor dimension, $WD$ the working distance and $f$ the focal length. Choose the lens for distortion, depth of field, and mounting stability, not only for FOV. Telecentric lenses remove perspective error for 2D measurement of parts with height variation but are larger and have a limited FOV.

**Pinhole camera model.** With intrinsic parameters (focal lengths $f_x, f_y$ in pixels and principal point $c_x, c_y$), a point $(X, Y, Z)$ in the camera frame projects to:

$$u = f_x \frac{X}{Z} + c_x, \qquad v = f_y \frac{Y}{Z} + c_y$$

Real lenses add radial and tangential distortion. The commonly used radial model is:

$$x_d = x\left(1 + k_1 r^2 + k_2 r^4 + k_3 r^6\right), \qquad r^2 = x^2 + y^2$$

where $(x, y)$ are normalized image coordinates. Distortion must be corrected (undistortion) before mapping pixels to a plane with a homography.

**Lighting.** Lighting is usually the highest-leverage design choice. Poor lighting cannot be fixed in software reliably.

| Technique | Use |
| --- | --- |
| Backlight | Silhouettes, through-holes, dimensional measurement |
| Diffuse dome | Curved or shiny parts, removes glare |
| Coaxial | Flat reflective surfaces |
| Bright/dark field (angled) | Surface texture, scratches, embossed text |
| Structured light (pattern projection) | 3D depth acquisition |
| Strobed LED + bandpass filter | Freeze motion and reject ambient light; match filter to LED wavelength |

**Motion blur.** When imaging a moving part or moving camera, blur in pixels is:

$$b_{px} = \frac{v \cdot t_{exp}}{p}$$

For $v = 200$ mm/s, $t_{exp} = 100\ \mu s$ and $p = 0.12$ mm/px, $b_{px} = 0.02/0.12 \approx 0.17$ px. Use global-shutter sensors and strobed lighting for moving scenes.

**3D sensing technologies**

| Technology | Principle | Notes |
| --- | --- | --- |
| Stereo (passive or active) | Triangulation from two views | Needs texture, or a projected pattern in active stereo |
| Structured light | Projected patterns decoded to depth | High accuracy at short range, sensitive to ambient light and shiny or dark surfaces |
| Laser line triangulation | Laser profile scanned by relative motion | Very accurate, needs motion or a scanner |
| Time-of-flight | Phase or pulse timing | Robust and fast, generally lower precision [Inference: varies by sensor] |

**Camera interfaces.** GigE Vision, USB3 Vision, CoaXPress and Camera Link are common. GenICam provides a standard feature description layer across vendors. For GigE cameras, use a dedicated network interface, enable jumbo frames where supported, and keep camera traffic off the control network.

### Coordinate Frames and Transforms

Rigid-body poses are expressed as 4x4 homogeneous transforms:

$$T = \begin{bmatrix} R & \mathbf{t} \\ \mathbf{0}^T & 1 \end{bmatrix}, \qquad T^{-1} = \begin{bmatrix} R^T & -R^T\mathbf{t} \\ \mathbf{0}^T & 1 \end{bmatrix}$$

where $R$ is a 3x3 rotation matrix and $\mathbf{t}$ a translation vector. Poses compose by matrix multiplication.

**Eye-to-hand:**

$$T_{BO} = T_{BC}\, T_{CO}$$

**Eye-in-hand** (robot pose must be the pose at the exposure instant, $t_{exp}$):

$$T_{BO} = T_{BF}(t_{exp})\, T_{FC}\, T_{CO}$$

**Grasp pose** from a part-relative grasp $T_{OG}$ (taught, or from a model):

$$T_{BG} = T_{BO}\, T_{OG}$$

**Reference-offset form.** If a reference part pose $T_{ref}$ was recorded in the base frame when the pick was taught ($T_{taught}$), then for a newly found part pose $T_{found}$:

$$T_{pick} = T_{found}\; T_{ref}^{-1}\; T_{taught}$$

This is the formulation behind many vendor "offset" interfaces. It cancels some systematic errors, because the same calibration and measurement bias appears in both $T_{found}$ and $T_{ref}$.

**Conventions to document and verify.** Mismatches here cause most first-day failures.

- Units: mm versus m, degrees versus radians.
- Rotation representation: Euler angle order (for example ZYX versus XYZ), roll-pitch-yaw definitions, quaternion order (xyzw versus wxyz) and axis-angle conventions differ across vendors and libraries.
- Frame definitions: which frame is "user frame", "tool frame" and "base frame" on this controller.
- Image axis: pixel origin top-left, $v$ increases downward, so an image rotation angle is the negative of a standard counterclockwise angle in a right-handed frame viewed from above.
- Symmetry: parts with 180 degree or n-fold symmetry yield ambiguous angles. Normalize to the range the gripper supports.

### Calibration

Calibration has several layers. Each must be done and validated.

| Layer | Quantity | Method |
| --- | --- | --- |
| Intrinsic | $f_x, f_y, c_x, c_y$, distortion | Checkerboard, ChArUco or dot-grid images at several poses |
| Robot TCP / tool | Tool center point relative to flange | Multi-point TCP method on the controller |
| User/base frame | Work-plane or fixture frame | Three-point or four-point teach on the controller |
| Extrinsic (hand-eye) | $T_{FC}$ or $T_{BC}$ | Multiple robot poses viewing a fixed target |
| 2D plane mapping | Pixels to robot XY on a plane | Homography from corresponding points |
| Depth/scale | mm per pixel at a given Z | Included in intrinsics plus extrinsics for 3D, or measured for 2D |

#### Hand-Eye Calibration

The robot moves to several poses (typically 10 to 20 or more, with large rotation diversity) while the camera views a fixed target. Pairs of relative motions give the classical equation:

$$A X = X B$$

where $A$ is the relative motion of the flange between two poses, $B$ the relative motion of the camera observed through the target, and $X = T_{FC}$ (eye-in-hand). Algorithms such as Tsai-Lenz, Park, Horaud and Daniilidis solve for $X$. Rotation diversity about at least two non-parallel axes is required for a well-conditioned solution.

**Example: eye-in-hand calibration with OpenCV**

```python
import cv2
import numpy as np


def to_T(R, t):
    T = np.eye(4)
    T[:3, :3] = R
    T[:3, 3] = np.asarray(t).ravel()
    return T


def board_pose_in_camera(gray, K, dist, pattern=(9, 6), square_mm=20.0):
    """Return T_cam_target (4x4) from a chessboard image, or None.
    pattern = number of INNER corners (columns, rows)."""
    found, corners = cv2.findChessboardCorners(gray, pattern)
    if not found:
        return None
    criteria = (cv2.TERM_CRITERIA_EPS + cv2.TERM_CRITERIA_MAX_ITER, 30, 1e-3)
    corners = cv2.cornerSubPix(gray, corners, (11, 11), (-1, -1), criteria)

    objp = np.zeros((pattern[0] * pattern[1], 3), np.float32)
    objp[:, :2] = np.mgrid[0:pattern[0], 0:pattern[1]].T.reshape(-1, 2) * square_mm

    ok, rvec, tvec = cv2.solvePnP(objp, corners, K, dist)
    if not ok:
        return None
    R, _ = cv2.Rodrigues(rvec)
    return to_T(R, tvec)


def hand_eye_eye_in_hand(T_base_flange_list, T_cam_target_list):
    """Camera on the flange, target fixed in the cell. Returns T_flange_cam."""
    R_g2b = [T[:3, :3] for T in T_base_flange_list]
    t_g2b = [T[:3, 3].reshape(3, 1) for T in T_base_flange_list]
    R_t2c = [T[:3, :3] for T in T_cam_target_list]
    t_t2c = [T[:3, 3].reshape(3, 1) for T in T_cam_target_list]
    R, t = cv2.calibrateHandEye(R_g2b, t_g2b, R_t2c, t_t2c,
                                method=cv2.CALIB_HAND_EYE_PARK)
    return to_T(R, t)


def hand_eye_eye_to_hand(T_base_flange_list, T_cam_target_list):
    """Camera fixed, target rigidly mounted on the flange. Returns T_base_cam.
    The robot poses are inverted before being passed in."""
    T_flange_base = [np.linalg.inv(T) for T in T_base_flange_list]
    R_b2g = [T[:3, :3] for T in T_flange_base]
    t_b2g = [T[:3, 3].reshape(3, 1) for T in T_flange_base]
    R_t2c = [T[:3, :3] for T in T_cam_target_list]
    t_t2c = [T[:3, 3].reshape(3, 1) for T in T_cam_target_list]
    R, t = cv2.calibrateHandEye(R_b2g, t_b2g, R_t2c, t_t2c,
                                method=cv2.CALIB_HAND_EYE_PARK)
    return to_T(R, t)


def consistency_eye_in_hand(T_bf_list, T_fc, T_ct_list):
    """The fixed target should map to the SAME base-frame position for every
    sample. The spread is a direct, unit-bearing quality metric (e.g. mm)."""
    P = np.array([(Tbf @ T_fc @ Tct)[:3, 3]
                  for Tbf, Tct in zip(T_bf_list, T_ct_list)])
    return P.mean(axis=0), P.std(axis=0)
```

Translations are returned in the same unit as the input (millimeters in this example), so keep robot poses and target square size in one unit system. Calibration quality depends on robot pose accuracy, target flatness, and corner detection quality.

#### 2D Plane Calibration (Pixel to Robot XY)

For parts on a flat, fixed-height surface, a homography maps undistorted pixel coordinates to robot XY. Touch (or place a calibrated target at) at least four well-spread points, ideally 9 or more, and record both the pixel location and the robot XY.

$$\begin{bmatrix} x \\ y \\ 1 \end{bmatrix} \sim H \begin{bmatrix} u \\ v \\ 1 \end{bmatrix}$$

```python
import cv2
import numpy as np

# Corresponding points: undistorted pixels and robot XY in the user frame (mm)
pix = np.array([[210, 180], [1180, 175], [1190, 920], [205, 930], [700, 550]], np.float32)
rob = np.array([[100.0, 50.0], [400.0, 52.0], [402.0, 280.0], [98.0, 281.0], [250.0, 165.0]], np.float32)

H, inliers = cv2.findHomography(pix, rob, cv2.RANSAC, 1.0)
np.save("pix_to_robot_H.npy", H)


def pixel_to_robot(u, v):
    p = H @ np.array([u, v, 1.0])
    return p[:2] / p[2]
```

The homography is valid only for the calibrated plane. If the part surface height changes, the scale and mapping change, so recalibrate at the new height or move to 3D.

### Pose Strategy: Absolute Versus Offset

| Strategy | What vision returns | Robot action | Trade-offs |
| --- | --- | --- | --- |
| **Absolute pose** | $T_{BO}$ or $(x, y, z, r_x, r_y, r_z)$ in a robot frame | Compute grasp from a part model and move there | Requires accurate calibration and TCP. Flexible for many part types. Errors accumulate from every stage. |
| **Offset to reference** | $T_{found} T_{ref}^{-1}$ (delta) relative to a taught position | Apply the offset to a taught pick position | Teaching hides systematic errors and is intuitive for robot programmers. Less flexible for varied grasps. |

Many vendor-integrated systems use the offset form. Many custom, ROS-based or 3D bin-picking systems use the absolute form.

### Integration Architectures

| Architecture | Data path | Typical use | Notes |
| --- | --- | --- | --- |
| **A. Smart camera to robot controller** | Camera talks directly to the robot over Ethernet (socket or vendor protocol) | Compact cells, fastest integration, vendor-integrated vision | Fewer devices, but the PLC has less visibility |
| **B. Smart camera to PLC to robot** | Camera result enters the PLC, which forwards to the robot via fieldbus | PLC-centric plants that want one point of control | Extra latency, PLC must carry vision data structures |
| **C. PC/industrial vision system to robot** | Vision PC runs algorithms (OpenCV, Halcon, deep learning), talks to robot via socket or fieldbus | 3D, bin picking, complex recognition | Most flexible, needs software lifecycle management |
| **D. PC vision with PLC mediation** | Vision PC to PLC (fieldbus/OPC UA/socket), PLC supervises the cell and hands the robot a job | Plants where the PLC owns recipe, sequencing and diagnostics | Clear ownership, a standardized interface is essential |
| **E. ROS 2 based** | Perception nodes, TF2 transforms, MoveIt 2 planning | Research and flexible automation, advanced planning | Requires real-time and safety considerations for production use |

Vendor-integrated ecosystems exist at all major robot manufacturers (examples include robot-controller-embedded vision options and camera-vendor robot integration packages). Exact features, interfaces and licensing differ by vendor and version, so consult the vendor documentation.

**PLC handshake refresher.** A common PLC-to-robot interface is the **sequence-counter echo handshake**: the sender writes command data, then increments a sequence number. The receiver echoes it in an acknowledgment field when it accepts the command and in a done field when it completes. The sender knows the transaction finished when the done echo equals the command number, which avoids stale-bit and clear-order races. The same idea applies to vision requests and results.

### Vision-to-Robot Message Design

A well-defined message contract is more important than the transport. Minimum content:

| Field | Purpose |
| --- | --- |
| `seq` | Echoes the request ID so results are matched to requests and stale results are discarded |
| `found` | Distinguishes "no part" from an error |
| `x, y, z, rx, ry, rz` | Pose in a documented frame and unit (for example, mm and degrees in the robot user frame) |
| `score` | Match or confidence quality, so the robot or PLC can enforce a threshold |
| `timestamp` | Exposure time for latency compensation and diagnostics |
| `part_type` / `model_id` | Selects gripper or program branch when parts are mixed |
| `error_code` | Distinguishes acquisition, processing, and communication faults |
| `count` | Number of additional candidates in the queue (multi-pick) |

**Transport options**

| Transport | Comments |
| --- | --- |
| TCP socket (line- or length-framed) | Universal. Define framing, handle partial reads, set timeouts. |
| Fieldbus cyclic I/O | Deterministic, suited to a small fixed record. Mind data consistency across words and endianness. |
| UDP | Low overhead, but no delivery guarantee. Use only with sequence checks and retry logic. |
| OPC UA | Typed structured data, good for PLC and supervisory integration. Not a hard real-time motion path. |
| Vendor protocols | Often the shortest path for vendor-integrated vision. |

**Example: minimal vision server (Python)**

```python
import math
import socketserver
import time

import numpy as np

H = np.load("pix_to_robot_H.npy")   # 3x3 homography for the pick plane
PICK_Z_MM = 12.5                    # constant pick height on that plane
SCORE_MIN = 0.80


def grab_image():
    """Placeholder: hardware-triggered, strobed acquisition in production."""
    raise NotImplementedError


def locate_part(image):
    """Placeholder detector. Return (u, v, angle_deg, score) in UNDISTORTED
    pixel coordinates, or None if nothing was found."""
    raise NotImplementedError


def _map(u, v):
    p = H @ np.array([u, v, 1.0])
    return p[:2] / p[2]


def pixel_pose_to_robot(u, v, angle_img_deg):
    """Map position AND in-plane angle through the plane homography by
    transforming a second point along the part's axis direction."""
    a = math.radians(angle_img_deg)
    x, y = _map(u, v)
    x2, y2 = _map(u + 10.0 * math.cos(a), v + 10.0 * math.sin(a))
    rz = math.degrees(math.atan2(y2 - y, x2 - x))
    return x, y, rz


class VisionHandler(socketserver.StreamRequestHandler):
    def handle(self):
        for raw in self.rfile:                    # one command per line
            line = raw.decode("ascii", "ignore").strip()
            self.wfile.write(self.process(line).encode("ascii"))

    def process(self, line):
        fields = line.split(",")
        if len(fields) != 2 or fields[0] != "TRIG" or not fields[1].isdigit():
            return "ERR,0,BAD_COMMAND\n"
        seq = int(fields[1])

        t_exp = time.time()
        try:
            hit = locate_part(grab_image())
        except Exception:
            return f"ERR,{seq},ACQ_OR_PROCESSING\n"

        if hit is None:
            return f"RES,{seq},0,0,0,0,0,0,{int(t_exp * 1000)}\n"

        u, v, ang, score = hit
        if score < SCORE_MIN:
            return f"RES,{seq},0,0,0,0,0,{score:.3f},{int(t_exp * 1000)}\n"

        x, y, rz = pixel_pose_to_robot(u, v, ang)
        return (f"RES,{seq},1,{x:.3f},{y:.3f},{PICK_Z_MM:.3f},"
                f"{rz:.3f},{score:.3f},{int(t_exp * 1000)}\n")


if __name__ == "__main__":
    socketserver.TCPServer.allow_reuse_address = True
    with socketserver.TCPServer(("0.0.0.0", 5000), VisionHandler) as srv:
        srv.serve_forever()
```

**Example: robot-side logic (illustrative pseudocode)**

```plaintext
// Map to RAPID / KRL / TP / URScript / INFORM equivalents on your controller.
seq = seq + 1
MoveJ(P_CLEAR_OF_FOV)                       // keep arm out of the camera view
send_line("TRIG," + seq)
reply = receive_line(timeout = 1.0 s)

IF timeout THEN                      raise VISION_TIMEOUT
fields = split(reply, ",")
IF fields[0] == "ERR" THEN           raise VISION_ERROR(fields[2])
IF int(fields[1]) <> seq THEN        raise VISION_STALE_RESULT   // discard
IF fields[2] == 0 THEN               signal NO_PART_FOUND; RETURN

x = real(fields[3]); y = real(fields[4]); z = real(fields[5]); rz = real(fields[6])
IF NOT inside_workspace_limits(x, y, z, rz) THEN  raise OUT_OF_LIMITS

P_pick = pose_from_xyz_rz(x, y, z, rz, TOOL_DOWN_ORIENTATION, USER_FRAME_PICK)
MoveJ(offset(P_pick, 0, 0, APPROACH_Z))
MoveL(P_pick)
close_gripper()
IF NOT grip_confirmed(timeout = 0.5 s) THEN  raise GRIP_FAIL
MoveL(offset(P_pick, 0, 0, APPROACH_Z))
```

Behavior details such as blocking socket calls, timeouts, and pose-construction functions vary by controller.

### Cycle Sequence

```mermaid
sequenceDiagram
    participant PLC as Cell PLC
    participant ROB as Robot Controller
    participant VIS as Vision System
    PLC->>ROB: Start cycle, job request (seq n)
    ROB->>ROB: Move to clear camera field of view
    ROB->>VIS: TRIG seq=k
    VIS->>VIS: Strobe and acquire image
    VIS->>VIS: Detect, score, convert to robot frame
    VIS-->>ROB: RES seq=k found=1 pose score
    ROB->>ROB: Validate seq, score, workspace limits
    ROB->>ROB: Plan approach, pick, verify grip
    ROB->>ROB: Place part
    ROB-->>PLC: Done seq n, result code
    Note over ROB,VIS: Overlap next image with place motion when the robot is clear of the FOV
```

### Timing, Latency and Conveyor Tracking

**Latency budget.** The delay between exposure and the robot using the pose is:

$$T_{lat} = t_{exp} + t_{transfer} + t_{process} + t_{comm} + t_{robot\ interp}$$

- For a **static** part and a stationary robot, latency affects only cycle time.
- For a **moving** part (conveyor) or a **moving camera** (eye-in-hand imaging in motion), latency must be compensated using the exposure timestamp or an encoder or pose latch captured at exposure.

**Eye-in-hand timing.** The robot pose used in $T_{BF}$ must correspond to the exposure instant. Options include:

1. Stop the robot (or settle) before exposure, the simplest method.
2. Hardware-trigger the camera and latch the robot pose at the trigger (most major controllers offer some form of position capture at trigger [feature names and availability vary]).
3. Synchronize clocks (for example, IEEE 1588 PTP) and interpolate the robot's logged pose at the exposure timestamp.

**Conveyor tracking.** An encoder counts belt motion. At exposure, the system records the encoder count $E_{exp}$ and the detected position $x_{det}$. At any later time with encoder count $E_{now}$, the current part position along the belt is:

$$x(t) = x_{det} + k_{enc}\,\left(E_{now} - E_{exp}\right)$$

where $k_{enc}$ is the belt travel per encoder count. Equivalently, with constant belt speed $v$, $x(t) = x_{det} + v\,(t - t_{exp})$, but encoder-based tracking is preferred because belt speed varies.

Design points:

- Maintain a **queue** of detected parts with their exposure encoder counts and unique IDs.
- Define upstream and downstream **tracking limits**, so the robot does not attempt to pick before or after reachable positions.
- Prevent double picks of the same part when images overlap (de-duplicate by position and encoder-aware tolerance).
- For multiple robots on one belt, distribute parts to balance load (for example, first-reachable or round-robin by queue ownership).
- Verify that the belt speed and acceleration, the robot's tracking acceleration limits and the gripper's closing time are compatible.

### Pick Planning and 3D Bin Picking

A 3D bin-picking pipeline typically includes:

1. **Acquire** a point cloud or depth image, optionally multiple views.
2. **Preprocess**: remove outliers, crop to the bin volume, downsample.
3. **Segment and match**: find candidate parts using model matching (for example, point-pair features, ICP refinement) or a learned detector with pose estimation.
4. **Generate grasps**: map candidate poses through $T_{OG}$ (one or more valid grasps per part).
5. **Filter and rank**: reachability (inverse kinematics success, joint limits, singularity margins), collision of the gripper and arm with bin walls and neighbors, approach direction, and part accessibility.
6. **Execute** with approach, guarded descent, grip verification.
7. **Handle failures**: re-image after each pick or after a failed grasp, shake or re-pile the bin if no accessible parts remain.

```mermaid
flowchart TD
    A["Trigger"] --> B["Acquire image or point cloud"]
    B --> C["Undistort, preprocess"]
    C --> D["Detect and estimate pose"]
    D --> E{"Score above threshold?"}
    E -- "No" --> F["Retry with new exposure or view"]
    F --> G{"Retries exhausted?"}
    G -- "No" --> B
    G -- "Yes" --> H["Report NO_PART or VISION_FAULT to PLC"]
    E -- "Yes" --> I["Transform to robot frame"]
    I --> J{"Reachable and collision free?"}
    J -- "No" --> K["Try next candidate"]
    K --> L{"Candidates left?"}
    L -- "Yes" --> J
    L -- "No" --> H
    J -- "Yes" --> M["Send pose with seq to robot"]
    M --> N["Pick"]
    N --> O{"Grip confirmed?"}
    O -- "No" --> P["Recover, re-image, count retry"]
    P --> B
    O -- "Yes" --> Q["Place and report done"]
```

### Visual Servoing

In **look-and-move** (the common industrial approach), the camera measures once, the robot moves open-loop to the computed pose, and an optional second look refines. In **visual servoing**, camera feedback closes the control loop during motion.

| Type | Feedback | Notes |
| --- | --- | --- |
| **Position-based (PBVS)** | Estimated 3D pose of the target | Sensitive to calibration and model errors |
| **Image-based (IBVS)** | Image feature positions | More robust to calibration errors, but camera trajectories may be less predictable |

For IBVS the classic control law commands a camera velocity:

$$\mathbf{v}_c = -\lambda\, \hat{L}_e^{+}\, \mathbf{e}, \qquad \mathbf{e} = \mathbf{s} - \mathbf{s}^*$$

where $\mathbf{s}$ are the measured image features, $\mathbf{s}^*$ the desired features, $\hat{L}_e^{+}$ the pseudo-inverse of the estimated interaction matrix and $\lambda$ a gain. Visual servoing requires a robot interface that accepts real-time corrections, a fast and low-jitter vision loop, and careful gain and stability tuning. A pragmatic compromise is a "two-look" strategy: a coarse global look, a move to a close standoff pose, then a precise local look before the final approach.

### Error Handling and Recovery

| Fault | Detection | Recommended reaction |
| --- | --- | --- |
| Vision timeout | No reply within timeout | Abort the transaction, raise an alarm, optionally retry once, then fault to PLC |
| Stale result | Sequence mismatch | Discard silently, log, wait for the correct sequence number |
| No part found | `found = 0` | Report to PLC (starved feeder or empty tray) and do not treat it as a fault |
| Low score | `score < threshold` | Retry with alternate lighting or exposure, reject the part, or flag it |
| Out of workspace or unreachable | Limit check or IK failure | Skip candidate, try next, report if none |
| Grip failure | Gripper feedback, vacuum level | Re-image and retry, count retries, escalate |
| Camera disconnect | Link loss or heartbeat | Stop requesting, raise alarm, hold in a safe state |
| Calibration drift | Periodic check target error | Block production, require recalibration |
| Illumination change | Brightness/contrast out of range | Alarm, avoid silently relying on auto-exposure |

**Diagnosability.** Save an image (with seq, pose, score and timestamp) for every failure and for a sample of successes. Without logged images, intermittent vision faults are very difficult to diagnose.

### Accuracy Budget

Independent error sources combine approximately in quadrature (root-sum-square):

$$\sigma_{total} = \sqrt{\sum_i \sigma_i^2}$$

**Illustrative budget** (values are examples, not typical guarantees):

| Source | 1-sigma (mm) |
| --- | --- |
| Detection (sub-pixel location) | 0.04 |
| Camera and hand-eye calibration residual | 0.15 |
| Robot absolute positioning in the local work area | 0.20 |
| TCP and gripper/part compliance | 0.10 |

$$\sigma_{total} = \sqrt{0.04^2 + 0.15^2 + 0.20^2 + 0.10^2} \approx 0.27\ \text{mm}$$

A $\pm 3\sigma$ range is roughly $\pm 0.8$ mm, which must fit within the gripper's capture range and the part clearance. Note that robots are typically specified with good **repeatability** but worse **absolute accuracy**. Since vision-guided motion commands absolute positions, calibrate the robot in the working region or use a taught-reference offset strategy to reduce this contribution [Inference: the improvement depends on the robot model and the work area].

**Common accuracy killers:** thermal drift of the mount or camera, loose camera brackets, flexing of long stands, lens focus or zoom changes, calibration target not flat or not rigid, incorrect TCP, mixing units, motion blur, and unmodeled latency.

### Commissioning, Validation and Maintenance

1. **Mechanical**: rigid camera and light mounts, locked focus and aperture, strain-relieved cables.
2. **Intrinsics**: calibrate, record reprojection error, and store the parameters with a version and date.
3. **Robot frames**: validate TCP, base and user frames before hand-eye calibration.
4. **Hand-eye or plane calibration**: collect diverse poses, check the consistency metric, and keep a record of residuals.
5. **Accuracy test**: place a part (or calibrated target) at many known positions and orientations across the whole working area, command a pick or touch, and measure the error statistics (mean, standard deviation, maximum). Include extremes of the FOV, where lens distortion is largest.
6. **Repeatability test**: repeat the same placement many times (statistical tests on several hundred picks are common practice).
7. **Robustness test**: vary lighting (ambient light, shift changes), part finish, orientation, overlaps, and contamination.
8. **Fault injection**: unplug the camera, drop packets, send malformed messages, stall the vision PC, and verify the documented reactions.
9. **Timing measurement**: measure real end-to-end latency, including worst case under load.
10. **Maintenance**: schedule periodic verification with a reference target, recalibrate after any collision, camera or mount service, lens change, or robot repair, and back up all calibration and model data with the robot program.

### Safety and Cybersecurity

- Standard (non-safety) vision must not implement protective functions such as human detection or stopping the robot for operator protection. Use safety-rated devices and certified safety channels for these, with a documented risk assessment (for example, under ISO 10218 and ISO 13849 / IEC 62061).
- The vision system may influence motion targets, so enforce **independent limits on the robot side** (workspace bounds, speed limits, collision zones). A faulty or tampered vision result must not command an unsafe pose.
- Segment and restrict the vision network. Disable unused services on cameras and vision PCs, control who can change recipes, models or calibration, and validate message lengths, ranges and part IDs before acting. Use secured protocol variants where available.
- Use dedicated NICs or VLANs for camera streaming to prevent bandwidth interference with control traffic.

### Design Guidelines and Anti-Patterns

**Guidelines**

- Define one interface specification: frames, units, angle conventions, message fields, timeouts and error codes.
- Always echo a request sequence ID and reject stale results.
- Carry a quality score and enforce a threshold on the receiving side.
- Image while the robot is clear of the FOV, and overlap processing with robot motion to reduce cycle time.
- Keep the calibration, models and parameters under version control and linked to the robot program version.
- Log images and metadata on failures.
- Prefer a hardware trigger and strobe over software triggers for any timing-sensitive acquisition.

**Anti-patterns**

- Relying on automatic exposure or gain with variable ambient light and no limits.
- Using a homography for parts at varying heights.
- Assuming pixel size equals achievable positioning accuracy.
- Using the robot pose at result time instead of exposure time for eye-in-hand.
- Acting on a result without a sequence check or timeout.
- Hard-coding calibration values in robot code without a record of how they were produced.
- Skipping undistortion before a plane mapping.
- Ignoring symmetric-part angle ambiguity.
- Treating "no part found" and "vision fault" as the same condition.

**Conclusion**

Vision guided robotics integration is a chain of geometric, temporal and communication contracts. Good results come from rigid mechanics and controlled lighting, calibrated intrinsics and hand-eye extrinsics validated with measurable metrics, an explicit decision between absolute and offset pose strategies, timestamp-correct data, a message contract with sequence IDs and quality scores, and defined recovery behavior for each fault. Verify the whole chain with accuracy, repeatability and fault-injection tests before production, and keep periodic calibration checks in the maintenance plan.

**Related Topics**

- Camera intrinsic and distortion calibration with ChArUco boards
- Hand-eye calibration algorithms (Tsai-Lenz, Park, Daniilidis) and conditioning
- Rotation representations (Euler, quaternion, axis-angle) and vendor conventions
- Point cloud processing, ICP and model-based 6-DOF pose estimation
- Deep-learning detection and grasp-pose estimation for bin picking
- Robot kinematics, reachability analysis and singularity avoidance
- Conveyor tracking and multi-robot load balancing
- GenICam, GigE Vision and time synchronization (IEEE 1588 PTP)
- ROS 2 TF2, MoveIt 2 and perception pipelines
- Functional safety for robot cells and safety-rated vision