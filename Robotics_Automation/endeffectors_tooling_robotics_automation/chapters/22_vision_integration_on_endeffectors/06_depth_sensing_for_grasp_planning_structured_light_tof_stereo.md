## Depth Sensing for Grasp Planning


### Overview and Purpose

Grasp planning needs metric 3D information about the workspace: where surfaces are, how they are oriented, how far the gripper can descend before contact, and which regions are free of collisions. A depth sensor supplies this as a **depth map** (a 2D array of range values) or a **point cloud** (a set of 3D points). The three dominant depth-sensing principles in robotic manipulation are **structured light**, **time-of-flight (ToF)**, and **stereo vision**. Each converts a physical measurement (pattern deformation, light travel time, or pixel disparity) into distance, and each has characteristic error behavior that directly affects grasp quality.

A depth map $Z(u, v)$ is back-projected into a 3D point in the camera frame using the pinhole model:

$$X = \frac{(u - c_x)\, Z}{f_x}, \quad Y = \frac{(v - c_y)\, Z}{f_y}, \quad Z = Z(u, v)$$

where $(f_x, f_y)$ are focal lengths in pixels and $(c_x, c_y)$ is the principal point. The point is then mapped to the robot base frame with the calibrated transform $T_{b,c}$ (hand-eye result, composed with forward kinematics for an eye-in-hand camera):

$$p_b = T_{b,c}\, p_c$$

**Key Points**

- No depth technology is best in all conditions. The choice depends on working distance, required accuracy, object materials, ambient light, cycle time, and mounting (fixed or wrist-mounted).
- Depth error is not uniform. It grows with range, changes with surface material and angle, and concentrates at object edges.
- Grasp planners are sensitive to surface normals and edges, which are the quantities that depth sensors estimate worst.
- Depth quality must be assessed on the actual objects, because datasheet accuracy figures are typically measured on ideal matte targets.

### Sensing Principles Compared

| Property | Structured Light | Time-of-Flight (ToF) | Stereo (Passive) | Active Stereo |
| --- | --- | --- | --- | --- |
| Measurement principle | Triangulation of a projected pattern | Light round-trip time or phase shift | Triangulation from disparity between two views | Stereo plus projected texture |
| Typical working range | Short to medium (tens of cm to ~1-2 m for many industrial units) | Short to long (about 0.2 to several meters) | Baseline-dependent, medium to long | Baseline-dependent, short to medium |
| Depth precision at short range | Very high | Moderate | Moderate to high, depends on texture | Moderate to high |
| Depth resolution / density | High, dense | Lower sensor resolution, dense | Dense where texture exists | Dense |
| Capture time | Slower for multi-shot patterns, fast for single-shot | Very fast (single frame) | Fast | Fast |
| Ambient light sensitivity | High (sunlight washes out pattern) | Moderate (sunlight adds noise) | Low for passive | Moderate |
| Textureless surfaces | Handled (pattern supplies texture) | Handled | Fails without texture | Handled |
| Reflective / specular | Problematic (saturation, missing data) | Multipath and saturation errors | Problematic (view-dependent) | Problematic |
| Transparent objects | Problematic | Problematic | Problematic | Problematic |
| Multi-sensor interference | Possible with overlapping patterns | Possible with overlapping modulation | None (passive) | Possible |
| Relative cost and complexity | Medium to high | Low to medium | Low | Low to medium |

Values above are indicative. Actual range, accuracy, and resolution vary widely by product, so consult the specific datasheet and verify on the target objects.

### Structured Light

#### Principle

A projector casts a known pattern onto the scene, and a camera offset by a baseline $b$ observes it. Each projected feature is displaced in the image according to the surface depth. The geometry is the same triangulation as stereo, with the projector acting as an inverse camera.

**Pattern families**

| Pattern Type | Method | Characteristics |
| --- | --- | --- |
| Temporal Gray code + phase shift | Multiple sequential patterns decode a unique projector coordinate per pixel | Very high accuracy, needs a static scene during the sequence |
| Sinusoidal phase shifting | Several shifted sinusoids; phase computed per pixel | Sub-pixel accuracy, requires phase unwrapping |
| Single-shot spatial coding (speckle, de Bruijn, M-array) | One pattern with locally unique neighborhoods | Fast, suits moving scenes, lower accuracy |
| Laser line scanning | Sweep a laser line across the object | High accuracy, needs motion or a scan mechanism |
| Fringe projection profilometry | Phase-encoded fringes with multiple frequencies | High precision for inspection and precise picking |

#### Phase Shifting Relations

For an $N$-step phase-shifting scheme with intensity images $I_k$ at shifts $\delta_k = 2\pi k/N$, the wrapped phase at each pixel is:

$$\phi(u, v) = \arctan\!\left(\frac{-\sum_{k=0}^{N-1} I_k \sin\delta_k}{\sum_{k=0}^{N-1} I_k \cos\delta_k}\right)$$

The wrapped phase is unwrapped (using additional coarse patterns, Gray code, or multi-frequency methods) to obtain an absolute projector coordinate, and depth follows by triangulation.

#### Triangulation Depth Error

For a triangulation-based sensor with baseline $b$, focal length $f$ (pixels), and disparity precision $\sigma_d$ (pixels), depth uncertainty is approximately:

$$\sigma_Z \approx \frac{Z^2}{f\, b}\, \sigma_d$$

Error grows with the **square of distance** and shrinks with a longer baseline. This is the main reason triangulation sensors excel at short range and degrade quickly at long range.

#### Strengths and Weaknesses

- **Strengths:** High accuracy and density at short range, works on textureless surfaces, well suited to precise bin picking of small parts.
- **Weaknesses:** Sensitive to ambient light (especially sunlight), problems with shiny, dark, or translucent materials, occlusion and shadowing between the projector and the camera, multi-shot patterns require a stationary scene, and cross-talk when several projectors overlap.
- **Mitigations:** Shielding or enclosing the workcell, narrow-band optical filters matched to the projector wavelength, polarizers, HDR (multiple exposure) capture, and sequential triggering of multiple sensors.

### Time-of-Flight

#### Principle

ToF sensors emit modulated or pulsed light and measure the time the light takes to return. Two families exist:

| Type | Method | Notes |
| --- | --- | --- |
| Direct ToF (dToF) | Measures the round-trip time of a light pulse per pixel or per zone (for example with SPAD arrays or scanning LiDAR) | Long range possible, coarse resolution in low-cost units |
| Indirect ToF (iToF, continuous wave) | Measures phase shift between emitted and received amplitude-modulated light | Common in RGB-D cameras; range limited by modulation frequency |

For direct ToF, range is:

$$Z = \frac{c\, \Delta t}{2}$$

For indirect ToF with modulation frequency $f_m$ and measured phase shift $\Delta\varphi$:

$$Z = \frac{c}{4\pi f_m}\, \Delta\varphi$$

The **unambiguous range** before the phase wraps is:

$$Z_{max} = \frac{c}{2 f_m}$$

Higher modulation frequency improves precision but shortens the unambiguous range. Many iToF sensors combine two or more frequencies to extend range and maintain precision.

Phase is typically recovered from four correlation samples $A_0, A_1, A_2, A_3$ taken at $0°, 90°, 180°, 270°$:

$$\Delta\varphi = \arctan\!\left(\frac{A_3 - A_1}{A_0 - A_2}\right)$$

with amplitude $A = \tfrac{1}{2}\sqrt{(A_3 - A_1)^2 + (A_0 - A_2)^2}$, which is also a useful confidence indicator.

#### Error Characteristics

| Error | Cause | Effect on Grasp Planning |
| --- | --- | --- |
| Multipath interference | Light reaching a pixel via several paths (corners, concave shapes, bin walls) | Depth bias inside bins and concavities; curved walls where surfaces are flat |
| Flying pixels | Mixed returns at depth discontinuities | Spurious points floating between an object and its background; corrupt edge normals |
| Reflectivity-dependent bias | Low albedo returns weak signal | Depth noise and bias on dark objects |
| Saturation | Strong specular returns | Missing or wrong depth on shiny objects |
| Temperature drift | Component warming | Slow depth offset; warm-up and drift compensation needed |
| Motion artifacts | Multiple correlation samples taken over time | Blur on moving objects or during arm motion |
| Interference | Other ToF cameras on similar modulation | Noise when several sensors overlap |

Standard deviation of ToF depth noise is often modeled as inversely proportional to signal amplitude and modulation frequency:

$$\sigma_Z \propto \frac{c}{4\pi f_m}\cdot\frac{1}{\text{SNR}}$$

#### Strengths and Weaknesses

- **Strengths:** Single-frame capture at video rates, compact, no baseline occlusion problem (emitter and receiver nearly coaxial), works on textureless surfaces, often robust to moderate ambient light.
- **Weaknesses:** Lower spatial resolution and precision than structured light at short range in most devices, multipath in bins, flying pixels at edges, and surface-dependent bias.
- **Mitigations:** Flying-pixel filtering using the angle between the ray and the local surface, amplitude and confidence thresholds, temporal averaging for static scenes, and avoiding highly concave placements in the field of view.

### Stereo Vision

#### Principle

Two cameras separated by baseline $b$ view the same scene. After **rectification**, corresponding points lie on the same image row, and depth follows from disparity $d = u_L - u_R$:

$$Z = \frac{f\, b}{d}$$

Depth uncertainty for a disparity error $\sigma_d$ follows the same quadratic law:

$$\sigma_Z \approx \frac{Z^2}{f\, b}\, \sigma_d$$

Disparity has a minimum resolvable step (often sub-pixel, for example 1/16 pixel in many hardware matchers), which sets the far-range limit. The **minimum working distance** is set by the maximum disparity search range and the region of overlap between the two views.

#### Stereo Pipeline

```mermaid
flowchart LR
    A[Left and right images] --> B[Undistort and rectify]
    B --> C[Matching cost computation]
    C --> D[Cost aggregation]
    D --> E[Disparity selection]
    E --> F[Sub-pixel refinement and consistency check]
    F --> G[Disparity to depth]
    G --> H[Point cloud]
```

**Matching algorithms**

| Algorithm | Idea | Characteristics |
| --- | --- | --- |
| Block matching (BM) | Compare fixed windows along the epipolar line | Fast, coarse, noisy on weak texture |
| Semi-Global Matching (SGM / SGBM) | Aggregate matching costs along several image paths with smoothness penalties | Good quality/speed balance, widely used in hardware |
| Learned cost-volume networks | CNNs or transformers build and regularize a cost volume | High accuracy, better on difficult regions, needs GPU or accelerator |
| Iterative recurrent refinement models | Update disparity estimates iteratively from correlation volumes | Strong accuracy and generalization, higher compute |

The SGM energy function penalizes disparity differences between neighboring pixels:

$$E(D) = \sum_p \left( C(p, D_p) + \sum_{q \in N_p} P_1\, T\!\left[|D_p - D_q| = 1\right] + \sum_{q \in N_p} P_2\, T\!\left[|D_p - D_q| > 1\right] \right)$$

where $C$ is the matching cost, $P_1$ a small penalty for one-level disparity changes, $P_2$ a larger penalty for bigger jumps (with $P_2 \ge P_1$), and $T[\cdot]$ is an indicator function.

#### Passive versus Active Stereo

Passive stereo relies on natural scene texture, so it fails on uniform, matte, low-texture surfaces such as plain plastic, cardboard, or painted metal. **Active stereo** adds a projected texture pattern (often infrared, with no need to be a known pattern) so that matching succeeds on textureless surfaces. The projector improves matching but does not need to be calibrated to the cameras, which distinguishes active stereo from structured light.

#### Strengths and Weaknesses

- **Strengths:** Inexpensive, scalable baseline and resolution, passive versions work outdoors and have no interference between units, and dense output at video rate.
- **Weaknesses:** Fails on textureless regions without projected texture, sensitive to calibration drift (baseline and relative rotation must be stable), occlusion between the two views produces holes near depth discontinuities, and repeating patterns cause ambiguous matches.
- **Mitigations:** Rigid mounting and periodic stereo recalibration, left-right consistency checks, texture projectors, and learned matchers for difficult scenes.

**Example: Semi-global stereo depth with OpenCV**

```python
import cv2
import numpy as np

def stereo_depth(left_gray, right_gray, K, baseline_m,
                 num_disp=128, block=5):
    """
    left_gray, right_gray: rectified 8-bit grayscale images.
    K: 3x3 rectified left-camera intrinsic matrix.
    baseline_m: stereo baseline in meters.
    Returns (depth_m, valid_mask).
    Parameters are illustrative and must be tuned per sensor and scene.
    """
    sgbm = cv2.StereoSGBM_create(
        minDisparity=0,
        numDisparities=num_disp,          # must be divisible by 16
        blockSize=block,
        P1=8 * block * block,
        P2=32 * block * block,
        uniquenessRatio=10,
        speckleWindowSize=100,
        speckleRange=2,
        disp12MaxDiff=1,                  # left-right consistency check
        mode=cv2.STEREO_SGBM_MODE_SGBM_3WAY,
    )
    disp = sgbm.compute(left_gray, right_gray).astype(np.float32) / 16.0
    valid = disp > 0.5
    fx = K[0, 0]
    depth = np.zeros_like(disp)
    depth[valid] = fx * baseline_m / disp[valid]
    return depth, valid
```

OpenCV's SGBM returns fixed-point disparities scaled by 16, so the division shown is required. Verify parameter meanings against the installed OpenCV version.

### Comparison of Depth Error Behavior

The three technologies fail differently, and the failure pattern determines which grasp errors to expect.

| Failure Mode | Structured Light | ToF | Stereo |
| --- | --- | --- | --- |
| Dark, absorbent surfaces | Weak pattern return, holes | Low amplitude, high noise | Low contrast, matching noise |
| Shiny, specular surfaces | Saturation, missing data | Saturation, multipath | View-dependent appearance, failed matches |
| Transparent objects | Depth of background or holes | Depth of background or bias | Depth of background or holes |
| Object edges | Shadowed regions from the projector-camera offset | Flying pixels | Occlusion holes, edge fattening |
| Deep concavities (bins) | Shadows, inter-reflection | Multipath bias | Occlusion, matching failures |
| Bright ambient light | Pattern contrast loss | Increased noise | Least affected (passive) |
| Motion during capture | Pattern misregistration in multi-shot | Blur across correlation samples | Minimal if exposures are synchronized |

### Impact on Grasp Planning

#### Surface Normals and Edge Quality

Grasp planners rely on local normals for antipodal checks and suction alignment. Normals are estimated from local neighborhoods, so depth noise $\sigma_Z$ produces normal error that grows as the neighborhood radius shrinks:

$$\delta\theta_n \sim \frac{\sigma_Z}{r}$$

where $r$ is the neighborhood radius over which the plane is fit [Inference; approximate scaling for small noise]. For a suction grasp this translates into tilt error, and for a parallel-jaw grasp into contact-point misplacement.

**Example: Normal estimation and confidence from a point cloud**

```python
import numpy as np
import open3d as o3d

def estimate_normals_with_quality(pcd, radius=0.01, max_nn=30):
    pcd.estimate_normals(
        search_param=o3d.geometry.KDTreeSearchParamHybrid(
            radius=radius, max_nn=max_nn))
    # Orient toward the camera at the origin (points are in the camera frame)
    pcd.orient_normals_towards_camera_location(np.zeros(3))

    pts = np.asarray(pcd.points)
    tree = o3d.geometry.KDTreeFlann(pcd)
    planarity = np.zeros(len(pts))
    for i in range(len(pts)):
        k, idx, _ = tree.search_radius_vector_3d(pts[i], radius)
        if k < 5:
            continue
        c = np.cov((pts[idx] - pts[idx].mean(axis=0)).T)
        w = np.sort(np.linalg.eigvalsh(c))            # ascending
        planarity[i] = 1.0 - w[0] / (w.sum() + 1e-12)  # near 1 => planar
    return pcd, planarity
```

Points with low planarity or few neighbors lie on edges, corners, or noisy regions and should be down-weighted or excluded as contact candidates.

#### Flying-Pixel and Edge Filtering

Points at depth discontinuities can be removed by rejecting points whose viewing ray is nearly parallel to the local surface:

$$\text{reject if } \; \left| \hat{r} \cdot \hat{n} \right| < \cos(\theta_{max})$$

where $\hat r$ is the unit ray direction from the camera and $\hat n$ the estimated local normal, with $\theta_{max}$ typically chosen in the range of roughly 75 to 85 degrees [Inference; tune per sensor].

**Example: Depth-map cleanup before point cloud generation**

```python
import numpy as np
import cv2

def clean_depth(depth_m, min_z=0.15, max_z=1.5, grad_thresh=0.02):
    """
    depth_m: HxW float32 depth in meters, 0 = invalid.
    Removes out-of-range values and depth-discontinuity (flying-pixel) points.
    Thresholds are illustrative.
    """
    d = depth_m.copy()
    d[(d < min_z) | (d > max_z)] = 0

    # Reject pixels with large local depth gradients (edges / flying pixels)
    gx = cv2.Sobel(d, cv2.CV_32F, 1, 0, ksize=3)
    gy = cv2.Sobel(d, cv2.CV_32F, 0, 1, ksize=3)
    grad = np.hypot(gx, gy)
    d[grad > grad_thresh * np.maximum(d, 1e-3) * 8] = 0
    return d

def depth_to_cloud(depth_m, K):
    h, w = depth_m.shape
    u, v = np.meshgrid(np.arange(w), np.arange(h))
    z = depth_m
    valid = z > 0
    x = (u[valid] - K[0, 2]) * z[valid] / K[0, 0]
    y = (v[valid] - K[1, 2]) * z[valid] / K[1, 1]
    return np.column_stack([x, y, z[valid]])
```

#### Voxel and Volumetric Representation

Fusing depth into a **truncated signed distance function (TSDF)** volume reduces noise and fills small holes, and it provides free-space information for collision checking. For a voxel $x$ observed with depth measurement $D$ and camera-frame depth $z_x$, the truncated signed distance is:

$$\text{sdf}(x) = \text{clip}\!\left(\frac{D - z_x}{\mu},\, -1,\, 1\right)$$

with truncation distance $\mu$. Running weighted averages across views give the fused value, so multi-view or eye-in-hand scanning improves accuracy for static scenes.

### Calibration of Depth Sensors

| Calibration | Purpose |
| --- | --- |
| Intrinsic calibration | Focal length, principal point, distortion for each camera or emitter |
| Stereo extrinsic calibration | Relative pose between the two cameras (baseline, rotation) |
| Projector-camera calibration (structured light) | Projector intrinsics and pose relative to the camera |
| Depth-to-color registration | Aligns the depth map with the RGB image for segmentation and learned detectors |
| Depth offset / scale correction | Corrects systematic range bias (ToF, factory drift) |
| Hand-eye calibration | Camera pose relative to the robot flange or base |

**Depth offset check.** Present a flat, matte reference plane (calibration board) at several distances. Fit a plane to the measured points and compare its distance against a known reference (robot-positioned target or a measured standoff). A depth error that varies linearly with range indicates a scale error, and a constant offset indicates a bias.

$$Z_{meas} = s\, Z_{true} + \beta$$

with scale $s$ and offset $\beta$ estimated by linear regression. Both can be applied as a correction to the depth map, though many devices ship with factory correction and may not expose it.

A key point for grasp planning: hand-eye calibration accuracy is limited by depth accuracy for a depth-based method, and residual depth bias appears as a systematic offset of the tool in the camera's viewing direction.

### Mounting Strategies and Viewpoint Planning

| Mounting | Advantages | Disadvantages |
| --- | --- | --- |
| Fixed overhead (eye-to-hand) | Constant view, no robot motion needed for sensing, easy to calibrate once | Robot arm can occlude the scene; fixed resolution and range |
| Wrist-mounted (eye-in-hand) | Multiple viewpoints, closer range, fine refinement before grasp | Motion time, calibration must hold across poses, tool occludes part of the view |
| Hybrid | Coarse global view plus close-up refinement | More hardware and software complexity |

Practical guidelines:

- Keep the sensor within its recommended working range. Accuracy and fill rate can degrade both when too close (below minimum range) and too far.
- Avoid viewing surfaces at grazing angles. Accuracy falls quickly as the angle between the surface normal and the viewing ray increases.
- For bins, tilt or offset the sensor to reduce shadowing and multipath from the walls, and use multiple views when the pile depth is large.
- For a wrist camera, choose an observation pose that keeps the sensor within range while leaving the arm out of the field of view, and allow the arm to settle before capture.
- Use multiple viewpoints or a multi-sensor setup when a single view leaves holes on critical surfaces, and fuse the data into a common frame.

### Selecting a Sensor for a Grasping Application

| Application Scenario | Suitable Technology | Reasoning |
| --- | --- | --- |
| Small precise parts, short range, enclosed cell | Structured light | High accuracy and density; ambient light can be controlled |
| Mixed-SKU logistics, moderate accuracy, large field of view | Active stereo or ToF | Fast capture, robust to varied textures |
| Moving objects or conveyors | ToF, single-shot structured light, or global-shutter active stereo | Short capture time avoids motion artifacts |
| Outdoor or bright-light environments | Passive stereo (or specialized industrial sensors with filtering) | Less sensitive to ambient illumination |
| Large pallets / depalletizing, long range | ToF, stereo with wide baseline, or LiDAR | Range and field of view |
| Wrist-mounted close-range refinement | Compact structured light, active stereo, or ToF with short minimum range | Size, weight, and minimum distance |
| Highly reflective metal parts | Structured light with polarization/HDR or laser line scanning | Special handling for specular returns |
| Transparent or translucent objects | RGB-based learned methods, polarization, or depth completion networks | Standard depth methods return incorrect data |

### Integration Workflow

```mermaid
flowchart TD
    A[Trigger capture with robot stationary] --> B[Acquire depth + RGB]
    B --> C[Apply device filters: confidence, temporal, spatial]
    C --> D[Register depth to color if needed]
    D --> E[Convert to point cloud in camera frame]
    E --> F[Transform to base frame using hand-eye + FK]
    F --> G[Crop workspace and remove support plane]
    G --> H[Estimate normals and edge confidence]
    H --> I[Generate and score grasp candidates]
    I --> J[Check collisions using fused depth / occupancy map]
    J --> K[Plan and execute approach]
    K --> L[Post-grasp verification]
```

**Example: Publishing a depth-derived cloud into the base frame**

```python
import numpy as np

def cloud_to_base(points_c, T_b_e, X_e_c):
    """
    points_c: Nx3 points in the camera frame.
    T_b_e   : 4x4 flange pose in base frame at capture time (FK).
    X_e_c   : 4x4 camera pose in flange frame (hand-eye result).
    """
    T_b_c = T_b_e @ X_e_c
    homo = np.hstack([points_c, np.ones((len(points_c), 1))])
    return (T_b_c @ homo.T).T[:, :3]
```

The joint state used for `T_b_e` must correspond to the capture instant. Stop the arm or use timestamp interpolation, because motion during exposure produces systematic offsets.

### Device-Level Filtering and Configuration

Most depth cameras expose configurable on-device or SDK-level processing.

| Setting | Effect | Trade-off |
| --- | --- | --- |
| Exposure / gain / HDR | Matches signal level to material reflectance | Longer capture time, more data |
| Projector power (active sensors) | Improves signal on dark surfaces | Can saturate shiny surfaces; eye-safety limits apply |
| Temporal filter | Averages across frames to reduce noise | Motion blur for dynamic scenes |
| Spatial (edge-preserving) filter | Smooths noise and fills small holes | Can blur fine edges and thin features |
| Confidence / amplitude threshold | Discards low-quality pixels | Reduces coverage on dark objects |
| Hole filling | Interpolates missing values | Can invent geometry over real holes; avoid for grasp contact points |
| Resolution / frame rate | Sets data volume and latency | Higher resolution costs compute and bandwidth |
| Minimum / maximum depth clip | Rejects out-of-range points | Must match the task volume |

Hole-filled or heavily smoothed regions should generally not be used as grasp contact points, because the depth there is interpolated rather than measured. Where possible, propagate a per-pixel validity or confidence flag into the grasp planner.

### Evaluating a Depth Sensor for a Cell

1. **Flat-plane test:** Image a flat matte board at several ranges. Measure RMS plane-fit residual (precision) and offset from ground truth (accuracy).
2. **Step-edge test:** Image a block with a sharp edge and measure edge sharpness, flying pixels, and shadow width.
3. **Material test:** Image the actual objects (dark, glossy, transparent, textured) and measure fill rate (fraction of valid pixels) and depth error against a reference.
4. **Bin test:** Image a loaded bin and check for multipath bias near walls and deformed flat floors.
5. **Angle test:** Rotate a plane relative to the sensor and record accuracy as a function of incidence angle.
6. **Repeatability test:** Repeat captures of a static scene and measure noise over time and drift after warm-up.
7. **End-to-end test:** Run the full grasp pipeline on representative objects and compare grasp success rates across sensors and settings.

Report precision (repeatability) and accuracy (bias) separately, since planners are sensitive to both in different ways.

$$\text{RMSE} = \sqrt{\frac{1}{N}\sum_{i=1}^{N}\left(Z_i - Z_i^{ref}\right)^2}$$

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Missing depth on dark or shiny parts | Low return or saturation | Adjust exposure or projector power; use HDR; apply polarization; try a different technology |
| Ghost points floating near object edges | Flying pixels (ToF) or edge mixing | Enable flying-pixel filter; reject points at grazing incidence |
| Curved or bowed flat surfaces in a bin | ToF multipath or lens distortion residual | Change view angle; use structured light; recalibrate intrinsics |
| Grasps consistently miss along the optical axis | Depth scale or offset error | Run a depth offset check; recalibrate hand-eye with depth-based validation |
| Noisy normals and unstable suction points | Depth noise at small neighborhood radius | Increase the fitting radius; apply temporal averaging; use a closer view |
| Holes near object edges (stereo) | Occlusion between the two views | Use a smaller baseline for close range, add a second sensor, or fuse multi-view data |
| Depth noise varies over time | Thermal drift or ambient light change | Warm up the sensor; shield ambient light; recalibrate offset |
| Interference between sensors | Overlapping projectors or ToF modulation | Time-multiplex triggering; use different modulation channels; separate fields of view |
| Depth misaligned with RGB segmentation | Depth-to-color registration error | Recalibrate extrinsics; use the vendor's aligned stream; check timestamps |
| Long processing latency | High resolution or heavy filtering | Downsample, crop to the region of interest, use GPU or hardware acceleration |
| Grasp collision with unseen geometry | Occluded regions treated as free | Treat unknown space as occupied for collision checking; add viewpoints |

**Conclusion**

Structured light, time-of-flight, and stereo each convert a different physical measurement into depth, and each has a distinct accuracy envelope and failure pattern. Structured light gives the highest short-range precision for controlled cells, ToF offers fast single-frame capture with lower resolution and multipath sensitivity, and stereo provides scalable, ambient-tolerant depth that needs texture (natural or projected) to match reliably. For grasp planning, the decisive factors are the quality of surface normals and edges, coverage on the actual object materials, calibration consistency with the robot, and correct treatment of invalid or interpolated regions. Sensor selection should be validated on representative objects in the real cell, using end-to-end grasp success as the final criterion.

**Related Topics**

- Camera intrinsic calibration and stereo rectification
- Hand-eye calibration methods and depth-based validation
- Point cloud filtering, normal estimation, and registration (ICP)
- TSDF fusion and multi-view scene reconstruction
- Depth completion for transparent and reflective objects
- Polarization imaging and HDR depth capture
- Vision-guided grasping and pick point detection
- Suction grasp quality estimation from depth data
- Collision checking with occupancy maps and voxel grids
- LiDAR and laser line scanners for logistics and depalletizing
- Multi-sensor synchronization and interference management
- Learned stereo and monocular depth estimation for manipulation