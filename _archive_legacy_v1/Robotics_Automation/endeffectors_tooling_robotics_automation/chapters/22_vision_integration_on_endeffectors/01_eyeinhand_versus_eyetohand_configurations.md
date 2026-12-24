## Eye-in-Hand versus Eye-to-Hand Configurations


### Overview

A robot vision system must place its camera somewhere. The two canonical placements are:

- **Eye-in-hand (EIH, also called eye-on-hand or wrist-mounted):** the camera is rigidly attached to the robot's end-effector, flange, or wrist. It moves with the tool, so its viewpoint changes whenever the robot moves.
- **Eye-to-hand (ETH, also called eye-on-base, fixed-camera, or stand-alone):** the camera is fixed in the workspace (on a frame, ceiling, wall, or the robot base). It observes the scene and often the robot itself from a constant viewpoint.

The choice sets the coordinate-frame relationships, the calibration procedure, the achievable resolution and accuracy, the occlusion behavior, the control strategy, and the mechanical and electrical design of the tool. Many production systems use both.

**Key Points**

- In EIH, the camera-to-flange transform is constant and the camera-to-base transform changes with the robot pose. In ETH, the camera-to-base transform is constant and the camera-to-flange transform changes.
- EIH gives close-range, high-resolution, viewpoint-adjustable sensing but adds payload, cabling, motion blur, and gripper occlusion. ETH gives a stable global view that can watch the robot and the workpiece together but suffers from robot self-occlusion and coarser resolution per field of view.
- Both configurations need **hand-eye calibration** (estimating the constant unknown transform between the camera and the robot), but the meaning of the unknown differs.
- Hybrid systems use a fixed camera for coarse localization and a wrist camera for fine alignment.
- Final accuracy comes from the whole chain: detection, camera intrinsics, hand-eye calibration, robot kinematic accuracy, and time synchronization.

### Coordinate Frames and Transform Chains

Define these frames: base $\{B\}$, end-effector or flange $\{E\}$, camera $\{C\}$, and object $\{O\}$. A homogeneous transform ${}^{A}T_{B}$ expresses frame $\{B\}$ in frame $\{A\}$, and chains compose by matrix multiplication. The robot's forward kinematics supplies ${}^{B}T_{E}(\mathbf{q})$ from joint angles $\mathbf{q}$. The vision system supplies ${}^{C}T_{O}$, the object pose in the camera frame.

**Eye-in-hand:** the object pose in the base frame is

$${}^{B}T_{O} = {}^{B}T_{E}(\mathbf{q})\;{}^{E}T_{C}\;{}^{C}T_{O}$$

Here ${}^{E}T_{C}$ is the constant **hand-eye transform** (found by calibration), and ${}^{B}T_{E}(\mathbf{q})$ changes with every robot motion.

**Eye-to-hand:** the object pose in the base frame is

$${}^{B}T_{O} = {}^{B}T_{C}\;{}^{C}T_{O}$$

Here ${}^{B}T_{C}$ is constant (found by calibration), and the robot pose is not needed to interpret a static scene. It is needed when relating the tool to the object, because the tool pose in the camera frame is ${}^{C}T_{E} = ({}^{B}T_{C})^{-1}\,{}^{B}T_{E}(\mathbf{q})$.

### Configuration Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 430" width="960" height="430" role="img">
<title>Eye-in-Hand versus Eye-to-Hand Configurations (svg_diagram)</title>
<text x="480" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Eye-in-Hand versus Eye-to-Hand Configurations (svg_diagram)</text>
<line x1="480" y1="44" x2="480" y2="410" stroke="#999999" stroke-width="1" stroke-dasharray="5,5" />
<text x="240" y="58" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Eye-in-Hand: camera moves with the tool</text>
<text x="720" y="58" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Eye-to-Hand: camera fixed in the workspace</text>
<rect x="30" y="350" width="420" height="14" fill="#dddddd" stroke="#555555" stroke-width="2" />
<rect x="60" y="318" width="70" height="32" fill="#eaf2ff" stroke="#3b6ea5" stroke-width="2" />
<polyline points="95,318 150,230 260,215" fill="none" stroke="#3b6ea5" stroke-width="10" stroke-linecap="round" stroke-linejoin="round" />
<rect x="250" y="222" width="20" height="44" fill="#fff4d6" stroke="#b58900" stroke-width="2" />
<line x1="252" y1="266" x2="252" y2="290" stroke="#b58900" stroke-width="4" />
<line x1="268" y1="266" x2="268" y2="290" stroke="#b58900" stroke-width="4" />
<rect x="272" y="226" width="28" height="16" rx="3" fill="#e6f4ea" stroke="#2e7d32" stroke-width="2" />
<polygon points="286,242 235,348 345,348" fill="#e6f4ea" fill-opacity="0.55" stroke="#2e7d32" stroke-width="1.5" />
<rect x="272" y="330" width="44" height="20" fill="#f5c6a5" stroke="#8a5a2b" stroke-width="2" />
<text x="62" y="312" font-family="sans-serif" font-size="12" fill="#111111">{B} base</text>
<text x="200" y="205" font-family="sans-serif" font-size="12" fill="#111111">{E} flange</text>
<text x="305" y="222" font-family="sans-serif" font-size="12" fill="#111111">{C} camera</text>
<text x="322" y="344" font-family="sans-serif" font-size="12" fill="#111111">{O} object</text>
<text x="240" y="392" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Constant: E_T_C. Varies: B_T_E(q).</text>
<text x="240" y="410" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Close range, high resolution, narrow view.</text>
<rect x="510" y="350" width="420" height="14" fill="#dddddd" stroke="#555555" stroke-width="2" />
<rect x="540" y="318" width="70" height="32" fill="#eaf2ff" stroke="#3b6ea5" stroke-width="2" />
<polyline points="575,318 630,230 740,215" fill="none" stroke="#3b6ea5" stroke-width="10" stroke-linecap="round" stroke-linejoin="round" />
<rect x="730" y="222" width="20" height="44" fill="#fff4d6" stroke="#b58900" stroke-width="2" />
<line x1="732" y1="266" x2="732" y2="290" stroke="#b58900" stroke-width="4" />
<line x1="748" y1="266" x2="748" y2="290" stroke="#b58900" stroke-width="4" />
<line x1="895" y1="350" x2="895" y2="96" stroke="#555555" stroke-width="8" />
<line x1="895" y1="96" x2="815" y2="96" stroke="#555555" stroke-width="8" />
<rect x="785" y="84" width="30" height="24" rx="3" fill="#e6f4ea" stroke="#2e7d32" stroke-width="2" />
<polygon points="800,108 610,348 880,348" fill="#e6f4ea" fill-opacity="0.45" stroke="#2e7d32" stroke-width="1.5" />
<rect x="770" y="330" width="44" height="20" fill="#f5c6a5" stroke="#8a5a2b" stroke-width="2" />
<text x="542" y="312" font-family="sans-serif" font-size="12" fill="#111111">{B} base</text>
<text x="820" y="80" font-family="sans-serif" font-size="12" fill="#111111">{C} camera</text>
<text x="820" y="344" font-family="sans-serif" font-size="12" fill="#111111">{O} object</text>
<text x="720" y="392" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Constant: B_T_C. Varies: B_T_E(q).</text>
<text x="720" y="410" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Global view, sees robot and object, can be occluded by the arm.</text>
</svg>

### Camera Geometry Refresher

The **pinhole camera model** maps a 3D point $(X, Y, Z)$ in the camera frame to pixel coordinates $(u, v)$:

$$u = f_x\,\frac{X}{Z} + c_x, \qquad v = f_y\,\frac{Y}{Z} + c_y$$

where $f_x, f_y$ are focal lengths expressed in pixels and $(c_x, c_y)$ is the principal point. These **intrinsic parameters** (plus lens distortion coefficients) come from camera calibration and must be known before hand-eye calibration.

Several derived quantities drive the EIH versus ETH trade-off.

**Pixel footprint (ground sampling distance)** at working distance $Z$ on a fronto-parallel surface:

$$\Delta_{px} = \frac{Z}{f_{px}}$$

The footprint grows linearly with distance, so a camera 1.5 m from the workpiece resolves details five times more coarsely than one 0.3 m away with the same optics.

**Field of view** for a sensor of width $W_s$ and focal length $f$ (same length units):

$$\text{FOV} = 2\arctan\!\left(\frac{W_s}{2f}\right)$$

**Depth uncertainty for a stereo camera** with baseline $b$ and disparity noise $\delta d$ (in pixels):

$$\delta Z \approx \frac{Z^{2}}{f_{px}\,b}\,\delta d$$

Depth error grows with the square of distance, which penalizes far-mounted ETH stereo or depth cameras. Many active depth cameras also have a minimum working distance, which constrains close-range EIH mounting. Check each device datasheet.

**Motion blur** limits EIH imaging while the arm moves. For lateral camera speed $v$ at distance $Z$, the image speed is approximately $f_{px}\,v/Z$ pixels per second, so the exposure time needed to keep blur under $b_{max}$ pixels is:

$$t_{exp} \le \frac{b_{max}\,Z}{f_{px}\,v}$$

**Rotation lever arm:** a small angular error $\varepsilon_\theta$ in a calibrated transform produces a position error at distance $d$ of approximately:

$$\varepsilon_p \approx \varepsilon_\theta\, d$$

Hand-eye rotation error therefore matters more when the camera is far from the workpiece (ETH) and when the flange-to-target distance is large (EIH).

### Hand-Eye Calibration

**Hand-eye calibration** estimates the constant unknown transform relating the camera to the robot. The standard procedure moves the robot to many poses while the camera observes a calibration target (a checkerboard, ChArUco board, or AprilTag board) and records pairs of robot poses and camera-measured target poses. The problem reduces to the matrix equation $AX = XB$.

#### Eye-in-Hand: Fixed Target, Unknown ${}^{E}T_{C}$

The target is fixed in the world, so ${}^{B}T_{O}$ is constant. At robot pose $i$, with $M_i = {}^{C}T_{O,i}$ measured by the camera and $T_i = {}^{B}T_{E,i}$ from the robot:

$$T_i\,X\,M_i = {}^{B}T_{O} \quad\Rightarrow\quad \underbrace{T_j^{-1}T_i}_{A}\,X = X\,\underbrace{M_j M_i^{-1}}_{B}, \qquad X = {}^{E}T_{C}$$

#### Eye-to-Hand: Target on the Flange, Unknown ${}^{B}T_{C}$

The target is rigidly attached to the flange with an unknown constant offset $Y = {}^{E}T_{O}$, and the camera is fixed:

$$X\,M_i = T_i\,Y \quad\Rightarrow\quad \underbrace{T_j T_i^{-1}}_{A}\,X = X\,\underbrace{M_j M_i^{-1}}_{B}, \qquad X = {}^{B}T_{C}$$

The equations have the same form $AX = XB$, but $A$ and $B$ are built differently. Solvers include Tsai–Lenz, Park–Martin, Horaud–Dornaika, Andreff, and Daniilidis (dual quaternion). Notation and inversion conventions differ between textbooks and libraries, so verify conventions before mixing tools.

**Data collection guidance:**

- Use at least three poses with non-parallel rotation axes for a unique solution, and typically 15 to 30 well-spread poses in practice.
- Include large rotations about different axes, because pure translations carry no rotation information.
- Keep the target in sharp focus and fully in view. Reject frames with motion blur or partial detection.
- Use a rigid target and a rigid mount. A mount that flexes during motion corrupts the solution.
- Wait for the robot to settle before capturing (avoid capturing during vibration).
- Check the result with a residual metric and with an independent validation (a touch or reprojection test) on poses that were not used in the fit.

### Comparison of the Two Configurations

| Aspect | Eye-in-Hand | Eye-to-Hand |
| --- | --- | --- |
| Camera pose in base frame | Varies with robot pose | Constant |
| Unknown from hand-eye calibration | ${}^{E}T_{C}$ | ${}^{B}T_{C}$ |
| Typical working distance | Short, adjustable | Longer, fixed |
| Spatial resolution on the object | High (close range) | Lower per field of view |
| Field of view | Narrow at close range, but the camera can be moved to cover a large area | Wide, fixed |
| Viewpoint flexibility | High (can look from the best angle, scan, and do next-best-view) | None (multiple cameras needed) |
| Occlusion source | Gripper, fingers, and held workpiece | Robot arm, gripper, operators, and fixtures |
| Sees the tool and the object together | Rarely (the tool is usually only partly in view) | Yes, when the tool is in the field of view |
| Payload and inertia | Adds mass to the wrist | None on the robot |
| Cabling | Cable must flex through the wrist | Static cable |
| Motion blur | A concern when the arm moves | Absent for static scenes |
| Vibration | Wrist vibration moves the camera | Mount vibration only |
| Contamination risk | Higher (near the process) | Lower (can be shielded) |
| Sensitivity to robot accuracy | High (the robot pose is part of the measurement chain) | Lower for measuring the scene, but relevant for tool-to-object relations |
| Sensitivity to cell shifts | Low if control is relative to the camera | High: if the camera or robot moves, ${}^{B}T_{C}$ is invalid |
| Sharing between robots | No (one camera per tool) | Yes, if all robots are calibrated to the camera |
| Throughput impact | Robot must move to look (unless it looks during transit) | Image processing can overlap with robot motion |
| Human/safety monitoring | Not suitable | Suitable for monitoring the cell |
| Typical failure modes | Loose mount, cable fatigue, lens contamination, hand-eye drift | Bumped mount, occlusion, lighting change, calibration drift |

Entries in the table are general tendencies, and the details depend on the optics, mounting, and task.

### Occlusion and Visibility

**Eye-in-hand occlusion.** The gripper fingers, the held workpiece, and the tool itself can block the camera's view of the target, particularly in the final approach and during grasp. Design responses:

- Mount the camera offset from the gripper axis, with a view angle that keeps the fingers in a known image region that can be masked.
- Use an in-palm or through-the-tool camera when the gripper geometry allows, so that the object stays visible between the fingers.
- Plan a separate "look" pose before the grasp and a "verify" pose afterward, instead of relying on continuous view.
- Model the finger regions as known occluders so detection ignores them.

**Eye-to-hand occlusion.** The arm itself blocks the view whenever it reaches between the camera and the workpiece, and bin walls, fixtures, and operators can add occlusion. Responses:

- Choose camera height and angle so that the arm does not cross the line of sight during the grasp.
- Use two or more cameras with different viewpoints and fuse the results.
- Schedule the image capture while the arm is retracted, then process during arm motion.
- Confirm coverage by sweeping the planned robot trajectories against the camera frustum in simulation.

### Control Architectures

#### Look-Then-Move Versus Visual Servoing

- **Look-then-move (open-loop, "static look and move"):** the camera measures the object pose once, the system converts it to the base frame, and the robot moves there without further visual feedback. Final accuracy depends on calibration and robot accuracy.
- **Visual servoing (closed-loop):** the camera feeds back continuously during the motion and the controller reduces an image-derived error. Final accuracy depends far less on calibration because the error is regulated where it is measured, but the approach needs fast, reliable image processing.

Two visual servoing families exist. **Position-based visual servoing (PBVS)** estimates the 3D pose of the target relative to the camera and regulates that pose error. **Image-based visual servoing (IBVS)** regulates the error directly between current image features $\mathbf{s}$ and desired features $\mathbf{s}^{*}$.

#### Interaction Matrix

For a point with normalized image coordinates $x = (u-c_x)/f_x$ and $y = (v-c_y)/f_y$ at depth $Z$ in the camera frame, the **interaction matrix** (image Jacobian) $L_s$ relates feature velocity to the camera twist $\mathbf{v}_c = [v_x, v_y, v_z, \omega_x, \omega_y, \omega_z]^T$:

$$\dot{\mathbf{s}} = L_s\,\mathbf{v}_c, \qquad L_s = \begin{bmatrix} -\dfrac{1}{Z} & 0 & \dfrac{x}{Z} & xy & -(1+x^2) & y \\[2mm] 0 & -\dfrac{1}{Z} & \dfrac{y}{Z} & 1+y^2 & -xy & -x \end{bmatrix}$$

Requiring an exponential decay $\dot{\mathbf{e}} = -\lambda\,\mathbf{e}$ of the feature error $\mathbf{e} = \mathbf{s} - \mathbf{s}^{*}$ gives the classic control law, with $\widehat{L}_s^{+}$ the pseudo-inverse of an estimate of the stacked interaction matrix:

$$\mathbf{v}_c = -\lambda\,\widehat{L}_s^{+}\,\mathbf{e}$$

Stacking at least four non-degenerate points gives a full six-degree-of-freedom control. Depths $Z$ are unknown in a monocular setup and are approximated, for example by the desired depth.

#### Sign Difference in Eye-to-Hand

In EIH, the camera moves and observes a static scene, so the interaction matrix above applies directly. In ETH, the camera is static and the features belong to the moving tool. A point rigidly attached to the tool moves with the tool twist, so it has the opposite sign of the relative motion a moving camera would see:

$$\dot{\mathbf{s}} = -L_s\,\mathbf{v}_{tool}^{C}$$

where $\mathbf{v}_{tool}^{C}$ is the tool twist expressed in the camera frame. The control law becomes $\mathbf{v}_{tool}^{C} = +\lambda\,\widehat{L}_s^{+}\mathbf{e}$, followed by a change of frame to the robot base. Getting this sign wrong produces divergence, so simulate the loop before running on hardware.

**Key Points**

- EIH servoing keeps the target in view by construction, because the camera moves toward the goal, but the tool can hide the target near the goal.
- ETH servoing observes both the tool and the target, so the error can be computed between two objects seen in the same image, which makes the result insensitive to camera calibration errors in the common part of the chain.
- In both cases, latency between exposure and command limits the usable gain $\lambda$. [Inference] Too high a gain with a delayed image causes oscillation, so measure the end-to-end latency and set the gain accordingly.

### Hybrid and Multi-Camera Strategies

| Strategy | Description | Typical Benefit |
| --- | --- | --- |
| Coarse-to-fine | A fixed camera finds the object roughly, and the wrist camera refines the pose before the grasp | Combines global coverage and close-range accuracy |
| Fixed monitor plus wrist inspector | A fixed camera watches the cell and verifies gross outcomes, and the wrist camera inspects features | Adds process monitoring without moving the robot |
| Multiple fixed cameras | Several ETH cameras with known extrinsics are fused | Reduces occlusion and improves depth |
| Multi-view EIH | The wrist camera captures the scene from several poses and fuses them | Builds 3D models or occupancy maps from a single sensor |
| Dual-arm with mixed cameras | One arm carries a camera while the other manipulates | Active viewpoint control during bimanual tasks |
| Tool-tip camera plus external camera | A camera inside or beside the gripper sees the contact, and a fixed camera sees the scene | Contact-level and scene-level information together |

Multi-camera and multi-view fusion needs extrinsic calibration between all cameras and the robot, and a common time base. In multi-view EIH, the accuracy of each view's pose comes from the robot's **absolute** accuracy, which is usually worse than its **repeatability**. [Inference] A robot may repeat a pose to within a fraction of a millimeter and still miss the commanded pose by more, so fused geometry from many poses can blur unless kinematic calibration or visual pose refinement is applied.

### Error Budget

The total position error at the grasp combines several sources. Assuming independent, zero-mean errors (an [Inference] that should be checked against measured data), a root-sum-square estimate is:

$$\varepsilon_{tot} \approx \sqrt{\varepsilon_{det}^{2} + \varepsilon_{intr}^{2} + \varepsilon_{hec}^{2} + \varepsilon_{rob}^{2} + \varepsilon_{sync}^{2}}$$

| Term | Source | EIH Tendency | ETH Tendency |
| --- | --- | --- | --- |
| $\varepsilon_{det}$ | Detection and pose estimation noise | Lower (finer pixel footprint) | Higher (coarser footprint at range) |
| $\varepsilon_{intr}$ | Intrinsics and lens distortion | Similar | Similar, with larger distortion effects at wide angles |
| $\varepsilon_{hec}$ | Hand-eye calibration error | Enters through ${}^{E}T_{C}$ | Enters through ${}^{B}T_{C}$, amplified by the lever arm to the workpiece |
| $\varepsilon_{rob}$ | Robot kinematic and pose error | In the measurement chain via ${}^{B}T_{E}(\mathbf{q})$ | Enters mainly when relating the tool and the object |
| $\varepsilon_{sync}$ | Timing mismatch between image and robot state | About $v\,\Delta t$ when the camera moves | Small for a static scene, but latency still matters for moving objects |

The synchronization term for a camera moving at speed $v$ with a timestamp mismatch $\Delta t$ is:

$$\varepsilon_{sync} \approx v\,\Delta t$$

For example, at 0.25 m/s a 20 ms mismatch is 5 mm, which is often larger than every other term. Timestamp the image at exposure and pair it with an interpolated robot pose for that time, or capture while the robot is stationary.

### Mechanical and Optical Design of the Mount

#### Eye-in-Hand Mount

- **Rigidity:** the camera must not move relative to the flange between calibration and use. Use a stiff bracket, dowel pins or a keyed seat, and thread-locking or a positive lock. Any change in the mount invalidates ${}^{E}T_{C}$.
- **Mass and center of gravity:** keep the camera, lens, illumination, and cable light and close to the flange axis. Update the payload mass and center of gravity in the controller.
- **Cable management:** provide strain relief at the camera and at the flange, a continuous-flex rated cable, and a service loop through the wrist rotation range. Cameras with USB or high-speed links need cables and connectors rated for the environment. Verify link stability throughout the full range of motion.
- **Field of view versus the gripper:** choose focal length and mounting angle so the fingers appear in a known image region, and the workpiece is visible before and during grasp.
- **Working distance and focus:** lock the focus and aperture after calibration, because a change in focus can change the effective focal length and principal point. Choose an aperture that gives adequate depth of field for the approach range.
- **Illumination:** mount lighting with the camera (ring or bar light) so that illumination is consistent as the arm moves, and shield against ambient light or use a band-pass filter matched to the light source.
- **Protection:** add a window or shroud to keep dust, coolant, and spatter off the lens, and provide a cleaning or replacement path.
- **Shutter type:** prefer a global shutter for cameras that image while the arm moves, because rolling shutters distort fast motion.
- **Collaborative safety:** camera housing edges and added mass affect the contact hazards of the tool, so round the edges and include the camera in the tool's mass and geometry data.

#### Eye-to-Hand Mount

- **Mounting structure:** attach to a rigid frame that does not vibrate with the robot's motion. Mounting on the robot base is convenient but transmits vibration. A separate frame can be affected by floor vibration and thermal drift.
- **Placement:** choose height and angle to cover the workspace, minimize arm occlusion, and avoid specular reflections. Verify the field of view over the whole reachable area that the task uses.
- **Distance and resolution:** compute the pixel footprint $Z/f_{px}$ at the farthest required point and confirm it meets the accuracy target with margin.
- **Lighting control:** fixed lighting can be optimized for the task (dark-field, backlight, structured, or diffuse dome), and shielded from ambient light.
- **Recalibration triggers:** record a reference image or fiducial check at every start-up so a bumped camera or moved robot is detected. Fixed fiducial markers visible to the camera help confirm that ${}^{B}T_{C}$ is still valid.

### Selection Guidance

| Application | Common Choice | Reasoning |
| --- | --- | --- |
| Bin picking of varied parts | ETH overhead camera for coarse pose, with optional EIH refinement | Global view of the bin, close-range refinement for the grasp |
| Conveyor tracking | ETH camera upstream with conveyor encoder synchronization | Static viewpoint and known motion make timing simpler |
| Precision assembly and peg-in-hole | EIH (often with force feedback) | Fine relative alignment at short range |
| Inspection of large or complex parts | EIH scanning over the part | Viewpoint flexibility and high resolution |
| Mobile manipulation | EIH | The robot moves through unstructured space, and a fixed camera is not available |
| Human–robot collaboration monitoring | ETH | Observes people and the robot from a constant view |
| Robot calibration and accuracy measurement | ETH observing markers on the tool | The fixed camera provides an independent measurement of the tool pose |
| Grasp verification | EIH or in-palm camera, optionally with an ETH check | Close view of the grasped object |
| Teleoperation and remote supervision | Both | Wrist view for detail, fixed view for context |
| Palletizing and depalletizing | ETH overhead scanner, with optional EIH for verification | Large, structured scene |

### Decision Flow

```mermaid
flowchart TD
    A[Define Task, Accuracy Target, and Workspace] --> B{Is Required Resolution Achievable From a Fixed Camera?}
    B -- Yes --> C{Can the Arm Be Kept Out of the Line of Sight?}
    B -- No --> D[Use Eye-in-Hand or Add Eye-in-Hand Refinement]
    C -- Yes --> E[Eye-to-Hand]
    C -- No --> F[Multiple Fixed Cameras or Hybrid]
    D --> G{Can the Tool Carry the Added Mass, Cable, and Light?}
    G -- Yes --> H[Eye-in-Hand Mount Design]
    G -- No --> I[Fixed Camera Plus Smaller Sensor, or Redesign the Tool]
    E --> J[Hand-Eye Calibration: Camera to Base]
    F --> J
    H --> K[Hand-Eye Calibration: Camera to Flange]
    I --> J
    J --> L[Validate With Independent Touch or Reprojection Test]
    K --> L
    L --> M{Within Accuracy and Latency Budget?}
    M -- No --> N[Improve Calibration, Timing, Optics, or Add Servoing]
    N --> L
    M -- Yes --> O[Deploy With Drift Monitoring and Recalibration Triggers]
```

### Example: Transform Chains, Hand-Eye Calibration, and Visual Servoing

**Example**

```python
import numpy as np
import cv2


# ---------- Homogeneous transform utilities ----------
def make_T(R, t):
    T = np.eye(4)
    T[:3, :3] = R
    T[:3, 3] = np.asarray(t).ravel()
    return T


def inv_T(T):
    R, t = T[:3, :3], T[:3, 3]
    Ti = np.eye(4)
    Ti[:3, :3] = R.T
    Ti[:3, 3] = -R.T @ t
    return Ti


def skew(v):
    return np.array([[0.0, -v[2], v[1]],
                     [v[2], 0.0, -v[0]],
                     [-v[1], v[0], 0.0]])


def adjoint(T):
    """Twist transform for twists ordered [v; w]: V_a = Ad(T_a_b) @ V_b."""
    R, t = T[:3, :3], T[:3, 3]
    Ad = np.zeros((6, 6))
    Ad[:3, :3] = R
    Ad[:3, 3:] = skew(t) @ R
    Ad[3:, 3:] = R
    return Ad


# ---------- Object pose in the robot base frame ----------
def object_in_base_eye_in_hand(T_base_ee, T_ee_cam, T_cam_obj):
    return T_base_ee @ T_ee_cam @ T_cam_obj


def object_in_base_eye_to_hand(T_base_cam, T_cam_obj):
    return T_base_cam @ T_cam_obj


# ---------- Hand-eye calibration with OpenCV ----------
def _split(Ts):
    Rs = [T[:3, :3].copy() for T in Ts]
    ts = [T[:3, 3].reshape(3, 1).copy() for T in Ts]
    return Rs, ts


def calibrate_eye_in_hand(T_base_ee_list, T_cam_target_list,
                          method=cv2.CALIB_HAND_EYE_TSAI):
    """Fixed target, camera on the flange. Returns T_ee_cam."""
    Rg, tg = _split(T_base_ee_list)
    Rt, tt = _split(T_cam_target_list)
    R, t = cv2.calibrateHandEye(Rg, tg, Rt, tt, method=method)
    return make_T(R, t)


def calibrate_eye_to_hand(T_base_ee_list, T_cam_target_list,
                          method=cv2.CALIB_HAND_EYE_TSAI):
    """
    Fixed camera, target on the flange. A common approach passes the INVERTED
    robot poses to the same solver, so the returned transform is T_base_cam.
    Verify this convention against your OpenCV version's documentation.
    """
    Rg, tg = _split([inv_T(T) for T in T_base_ee_list])
    Rt, tt = _split(T_cam_target_list)
    R, t = cv2.calibrateHandEye(Rg, tg, Rt, tt, method=method)
    return make_T(R, t)


# ---------- Image-based visual servoing ----------
def interaction_matrix(x, y, Z):
    return np.array([
        [-1.0 / Z, 0.0, x / Z, x * y, -(1.0 + x * x), y],
        [0.0, -1.0 / Z, y / Z, 1.0 + y * y, -x * y, -x],
    ])


def ibvs_twist_in_camera(s, s_star, depths, gain=0.5, eye_to_hand=False):
    """
    s, s_star: flat arrays [x1, y1, x2, y2, ...] of normalized image coordinates.
    Returns a 6-vector twist in the camera frame:
      eye-in-hand : camera twist,  v = -gain * pinv(L) e
      eye-to-hand : TOOL twist,    v = +gain * pinv(L) e   (sign flips)
    """
    L = np.vstack([interaction_matrix(s[2 * i], s[2 * i + 1], depths[i])
                   for i in range(len(depths))])
    e = np.asarray(s, float) - np.asarray(s_star, float)
    v = np.linalg.pinv(L) @ e
    return gain * v if eye_to_hand else -gain * v


def twist_in_base_eye_in_hand(v_cam, T_base_ee, T_ee_cam):
    return adjoint(T_base_ee @ T_ee_cam) @ v_cam


def twist_in_base_eye_to_hand(v_cam, T_base_cam):
    return adjoint(T_base_cam) @ v_cam


# ---------- Simple design-budget helpers ----------
def pixel_footprint_mm(z_m, f_px):
    return 1e3 * z_m / f_px


def max_exposure_s(v_mps, z_m, f_px, blur_px=1.0):
    return blur_px * z_m / (f_px * v_mps)


def lever_arm_error_mm(angle_deg, dist_m):
    return np.deg2rad(angle_deg) * dist_m * 1e3


if __name__ == "__main__":
    f_px = 1000.0   # placeholder focal length in pixels
    for z in (0.30, 1.50):
        print(f"Pixel footprint at {z:.2f} m: {pixel_footprint_mm(z, f_px):.2f} mm/px")
    t_exp = max_exposure_s(v_mps=0.25, z_m=0.30, f_px=f_px, blur_px=1.0)
    print(f"Max exposure for 1 px blur: {t_exp * 1e3:.2f} ms")
    for d in (0.30, 1.50):
        print(f"Rotation error 0.1 deg at {d:.2f} m: {lever_arm_error_mm(0.1, d):.2f} mm")
```

**Output**

Illustrative results computed from the placeholder values in the script (not measured data):

```plaintext
Pixel footprint at 0.30 m: 0.30 mm/px
Pixel footprint at 1.50 m: 1.50 mm/px
Max exposure for 1 px blur: 1.20 ms
Rotation error 0.1 deg at 0.30 m: 0.52 mm
Rotation error 0.1 deg at 1.50 m: 2.62 mm
```

Interpretation: with the same optics, the camera at 0.30 m resolves five times finer than the one at 1.50 m, which is why EIH is favored for fine work. The same 0.1° rotation error in a calibrated transform causes five times more position error at the longer distance, which is why ETH calibration quality matters so much. The exposure result shows that moving-camera imaging at modest speed already needs millisecond exposures, so EIH systems need adequate lighting or must capture while the robot is stopped.

### Time Synchronization and Latency

- **Timestamp at exposure**, not at frame arrival. Use hardware triggering where possible so the camera and robot state are sampled together.
- **Interpolate the robot pose** to the exposure time when the arm is moving, using the controller's timestamped joint states.
- **Measure the end-to-end latency** from exposure to the robot's command, including exposure, readout, transfer, driver buffering, processing, and communication. Use a physical event (an LED flash observed by both the camera and a logged signal) for the measurement.
- **Capture on a stationary arm** for the most accurate look-then-move EIH measurements, at the cost of cycle time.
- **Account for latency in servoing loops.** Delay reduces the stable gain and can cause overshoot.

$$t_{lat} = t_{exp} + t_{readout} + t_{transfer} + t_{proc} + t_{comm}$$

### Failure Modes and Diagnostics

| Symptom | Likely Cause | Diagnostic Approach |
| --- | --- | --- |
| Grasp offset that depends on robot pose (EIH) | Hand-eye rotation error, robot absolute-accuracy error, or lens distortion | Test the same target from several poses and check whether the computed base-frame position agrees |
| Consistent offset that grows with distance from the camera (ETH) | Rotation error in ${}^{B}T_{C}$ | Measure error at several points and check for a lever-arm trend |
| Calibration was good and then degraded | Bumped camera, loosened mount, moved robot base, thermal drift, or a changed focus | Re-image a fixed fiducial and compare with the stored reference |
| Position error that varies with arm speed | Timestamp mismatch between the image and the robot state | Repeat at different speeds. Check the trigger and the timestamp source |
| Blurred images during motion (EIH) | Long exposure, insufficient light, or vibration | Reduce exposure, add illumination, or capture while stationary |
| Detection failures near the grasp (EIH) | Fingers or workpiece occlude the target, or the object is closer than the minimum focus distance | Plan a look pose, adjust the mounting angle, or add an in-palm camera |
| Detection failures when the arm reaches in (ETH) | Arm self-occlusion | Change camera position, add a second camera, or capture before the reach |
| Intermittent image loss | Cable fatigue, connector wear, or link bandwidth limits | Log dropped frames against wrist angle and check cable strain relief |
| Drift over a shift | Thermal expansion of the mount, warming lens or electronics | Log temperature and residual error, and add periodic reference checks |
| Poor calibration convergence | Insufficient rotation diversity, noisy target detection, or a flexible mount | Add more diverse poses, improve target quality and mounting rigidity |

### Validation Procedure

1. **Calibrate intrinsics first**, and record the reprojection error. Lock focus and aperture afterward.
2. **Collect diverse hand-eye poses**, with well-spread rotations and the target in sharp focus, then solve with more than one method and compare the results.
3. **Inspect residuals**: check the per-pose consistency of the recovered constant transform and remove outliers only with justification.
4. **Independent accuracy test:** command the tool to touch known points (a probe on a fixture or a machined reference plate) using camera-derived positions, and record the errors on poses not used for calibration.
5. **Repeatability test:** repeat the measurement many times from the same and from different starting poses, and report the mean and spread.
6. **Speed and timing test:** repeat at increasing arm speeds to reveal synchronization error and motion blur.
7. **Occlusion and coverage test:** run the real trajectories and confirm the target stays visible when it must.
8. **Environmental test:** vary ambient light, temperature, vibration, and contamination to the extent the application requires.
9. **Drift monitoring:** define a fiducial check that runs at start-up or periodically, with thresholds that trigger recalibration.
10. **Record the calibration:** store the transforms, intrinsics, method, date, residuals, mount revision, and camera settings together.

**Conclusion**

Eye-in-hand and eye-to-hand configurations trade viewpoint flexibility and resolution against global context and mechanical simplicity. A wrist-mounted camera sees closely and adaptively, so it favors fine alignment, inspection, and mobile manipulation, but it adds mass and cabling, suffers motion blur and gripper occlusion, and depends on the robot's absolute accuracy. A fixed camera keeps the tool light, observes the whole cell including the robot, and is easy to shield and light, but its resolution is limited by distance, the arm can block its view, and its calibration is only as good as its mount. Hybrid designs combine the two, using a fixed camera to find and a wrist camera to refine. In every case, reliable results come from a rigid mount, careful intrinsic and hand-eye calibration, accurate time synchronization, an explicit error budget, and independent validation on the target robot. Actual performance depends on the specific camera, optics, robot, and environment, so measure it on the real system.

**Related Topics**

- Camera intrinsic calibration and lens distortion models
- Hand-eye calibration algorithms (Tsai–Lenz, Park–Martin, dual-quaternion methods)
- Position-based and image-based visual servoing, and hybrid 2.5D servoing
- Robot kinematic calibration and absolute accuracy improvement
- Depth sensing options for end-effectors (stereo, structured light, time-of-flight)
- Illumination design for machine vision at the tool
- Time synchronization and latency measurement for vision-guided motion
- Next-best-view planning and active perception with wrist cameras
- Multi-camera extrinsic calibration and sensor fusion
- Camera mounting, cabling, and protection at the tool flange