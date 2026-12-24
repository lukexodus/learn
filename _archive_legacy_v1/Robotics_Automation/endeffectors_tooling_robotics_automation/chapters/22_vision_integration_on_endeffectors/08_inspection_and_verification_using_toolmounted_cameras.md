## Inspection and Verification Using Tool-Mounted Cameras


### Overview

A **tool-mounted camera** (also called an eye-in-hand or end-of-arm camera) is an imaging sensor fixed to the robot flange, the tool body, or a gripper. Because the camera moves with the end-effector, it can inspect a part from many viewpoints, at close range, and at the exact moment and location where the tool acts. This makes it well suited to two related functions:

- **Inspection:** measuring or classifying properties of a part or process result (presence, position, dimensions, surface defects, assembly correctness, weld or bead quality).
- **Verification:** confirming that a tool action succeeded or that a precondition holds (a screw is seated, a part is gripped in the right pose, a nozzle is clean, a label is present, a connector is latched).

Typical use cases:

- post-weld or post-dispense bead inspection with the torch or nozzle still in place
- fastener presence and seating checks after nutrunner or screwdriver operation
- gripper verification: part present, part orientation, part not dropped
- in-process tool condition monitoring (worn drill bit, clogged nozzle, damaged suction cup)
- dimensional checks of features (hole diameter, edge gap, flush and gap)
- surface defect detection (scratches, dents, contamination) by scanning the part with the arm
- reading barcodes, data matrix codes, and text (OCR) on parts and labels

Compared with fixed inspection stations, tool-mounted cameras trade some repeatability and stable lighting for **flexibility** (one camera covers many features and part variants) and **proximity** (higher spatial resolution, and the ability to view occluded features by moving).

### Core Concepts and Refresher Terms

- **Tool Center Point (TCP):** the reference point and frame on the tool that interacts with the workpiece, defined relative to the robot flange.
- **Hand-eye calibration:** estimation of the fixed rigid transform between the camera frame and the robot flange (eye-in-hand), typically solved from the equation $AX = XB$ using multiple robot and camera pose pairs.
- **Intrinsic calibration:** estimation of focal lengths, principal point, and lens distortion coefficients for a camera and lens.
- **Ground sample distance (GSD):** the physical size on the object that one pixel covers, in mm/pixel.
- **Depth of field (DoF):** the range of object distances that appear acceptably sharp.
- **Golden sample (reference part):** a known-good part used to teach nominal appearance or geometry.
- **Gauge R&R (repeatability and reproducibility):** a study quantifying how much of the measurement variation comes from the measurement system itself versus part-to-part variation.

### System Architecture

```mermaid
flowchart LR
    PLC[Cell PLC / Robot Controller] -->|Trigger + pose + part ID| ACQ[Image Acquisition]
    ILL[Illumination Controller] --> ACQ
    ACQ --> PRE[Preprocessing: undistort, normalize, ROI]
    PRE --> ALG[Inspection Algorithm: classical or learned]
    ALG --> MEAS[Measurement / Classification]
    MEAS --> DEC[Decision: pass / fail / uncertain]
    DEC -->|Result + data| PLC
    DEC --> LOG[Traceability Store: images, results, pose, timestamp]
    PLC --> MOTION[Motion: next viewpoint / rework / reject]
```

The main functional blocks are:

1. **Acquisition and synchronization:** the robot reaches a viewpoint, a trigger (hardware or software) fires the camera and lighting, and the system records the robot pose at the exact moment of exposure.
2. **Preprocessing:** lens undistortion, flat-field or shading correction, region-of-interest extraction, and normalization.
3. **Analysis:** classical machine vision (thresholding, edges, blob analysis, template matching, geometric fitting) or learned models (classification, detection, segmentation, anomaly detection).
4. **Decision and communication:** conversion of measurements into a pass/fail or three-state result, sent to the controller over fieldbus or network.
5. **Traceability:** storage of images and metadata for audits, root-cause analysis, and model retraining.

### Mounting and Optical Design

**Mounting choices**

| Mount location | Advantages | Drawbacks |
| --- | --- | --- |
| Flange-mounted (beside tool) | Simple, large field of view, tool may stay attached | Camera-to-TCP offset; tool may occlude the target |
| Tool-body mounted (looking at TCP) | Direct view of the process zone | Exposed to spatter, dust, and collisions; needs protection |
| Coaxial (beam-splitter or through-tool) | Views exactly along the tool axis | Complex, costly, reduced light throughput |
| Gripper finger mounted | Views the grasped part and the grasp area | Small size and weight limits; cabling through moving parts |
| Swappable inspection tool | Dedicated optics and lighting | Tool-change time; needs repeatable tool changer geometry |

**Choosing resolution.** To detect a feature of size $d_{min}$ reliably, a common rule of thumb is to cover it with at least 3 to 5 pixels across its smallest dimension (the minimum depends on the algorithm and contrast). Then:

$$\text{GSD} \le \frac{d_{min}}{n_{px}}, \qquad \text{GSD} = \frac{\text{FOV}}{N_{px}}$$

where $n_{px}$ is the required pixels per feature and $N_{px}$ is the sensor pixel count across the field of view. For example, detecting a 0.2 mm scratch with 4 pixels across requires a GSD of about 0.05 mm/pixel. A 40 mm field of view then needs at least 800 pixels across (illustrative numbers).

**Lens and working distance.** For a thin-lens approximation with focal length $f$, sensor width $w$, and working distance $D$:

$$\text{FOV} \approx \frac{w \, D}{f}$$

- Shorter focal length gives a wider field of view but more perspective distortion.
- **Telecentric lenses** hold magnification nearly constant over the depth of field, which is valuable for dimensional measurement, but they are bulky and their field of view is limited to the lens diameter.
- Smaller apertures increase depth of field but reduce light and can introduce diffraction blur. Robot positioning error must stay within the depth of field, or an autofocus or liquid lens may be needed.

**Shutter and exposure.** Use a **global shutter** when the camera moves during exposure. If inspecting on the fly, motion blur in pixels is approximately

$$b_{px} = \frac{v \, t_{exp}}{\text{GSD}}$$

with $v$ the camera speed relative to the part and $t_{exp}$ the exposure time. Keep $b_{px}$ well below one pixel for measurement tasks (a common target is under 0.3 to 0.5 pixel). Strobed LED lighting allows very short effective exposures.

### Illumination Design

Lighting often determines inspection success more than the algorithm does. Because the camera moves, lighting must be either mounted with it or controlled per viewpoint.

| Technique | Setup | Best for |
| --- | --- | --- |
| Bright-field (diffuse ring or dome) | Light and camera on the same side | Even illumination, matte parts, reading text |
| Dark-field (low-angle) | Light at a grazing angle | Scratches, engraving, surface texture, edges |
| Backlight | Light behind the part | Silhouette measurements, hole presence, contour |
| Coaxial diffuse | Light along the optical axis | Flat, shiny surfaces; reducing glare |
| Structured light / laser line | Projected pattern | 3D shape, height, weld seam geometry |
| Polarized light | Crossed polarizers | Suppressing specular glare on metal and plastic |
| Multispectral / UV | Selected wavelengths | Fluorescent sealants, contamination, glue detection |

Practical points:

- Enclose or shield the camera and light from ambient light, or use pulsed light synchronized to the exposure and a narrow-band filter matching the LED wavelength.
- Specular parts (machined metal, glossy plastic) change appearance with viewing angle, so viewpoint repeatability and lighting angle should be specified together.
- Keep lighting intensity stable over the LED lifetime (use constant-current drivers and periodic intensity checks against a reference target).

### Calibration for Metrology-Grade Inspection

Accuracy depends on a chain of calibrations:

1. **Intrinsic calibration** (e.g. checkerboard or circle-grid target) to correct distortion and give a metric scale relationship.
2. **Hand-eye calibration** to relate camera measurements to the flange and robot base frames.
3. **TCP calibration** to define the tool frame relative to the flange.
4. **Scale and plane calibration** for 2D measurements: for a camera looking perpendicular to a plane at known distance, pixels convert to millimetres through the GSD, and this holds only near the calibrated plane.
5. **Part or fixture registration** to relate the nominal CAD model to the measured part.

When the camera measures a feature in its own frame, the position in the robot base frame is

$${}^{b}p = {}^{b}T_{e}(q) \; {}^{e}T_{c} \; {}^{c}p$$

where ${}^{b}T_{e}(q)$ is the forward kinematics (flange pose in the base frame), ${}^{e}T_{c}$ is the hand-eye transform, and ${}^{c}p$ is the point in the camera frame. Errors in each factor add up. In particular, a rotation error in ${}^{e}T_c$ produces a position error that grows with working distance (lever-arm effect). The robot's **repeatability** is normally far better than its **absolute accuracy**, so for high-precision checks it is common to compare against a golden sample captured at the same taught pose rather than rely on absolute robot accuracy.

A simple error budget (root-sum-square, assuming independent contributions):

$$\sigma_{total} = \sqrt{\sigma_{pixel}^2 + \sigma_{calib}^2 + \sigma_{robot}^2 + \sigma_{thermal}^2 + \sigma_{part}^2}$$

Use it to decide which contributor to improve first. A useful rule of thumb in gauging is that the measurement system's uncertainty should be a small fraction of the tolerance (often 10 percent or less is targeted, per the applicable quality standard).

### Viewpoint Planning

Because the camera can move, the inspection plan defines a set of **viewpoints** that cover all required features. Each viewpoint is characterized by camera pose, lighting configuration, and the features it inspects.

Constraints and considerations:

- **Coverage:** every required surface or feature must be visible in at least one view, with sufficient resolution and acceptable viewing angle (avoid grazing angles unless using dark-field intentionally).
- **Reachability and collision:** viewpoints must be kinematically reachable without singularities and collision-free with the tool, part, and fixtures.
- **Depth of field:** the surface must lie within the focus range at the planned distance.
- **Cycle time:** minimizing the number of viewpoints and the travel path (a traveling-salesman-like ordering problem).
- **Specular reflection:** avoid viewpoints where the light source reflects directly into the lens, unless intended.
- **Repeatability:** use viewpoints reachable in a consistent joint configuration to reduce variance from redundancy.

Approaches to generate viewpoints include manual teaching for fixed products, CAD-based automatic planning (sampling candidate poses on a sphere or offset surface, scoring visibility and resolution, then solving a set-cover problem), and adaptive next-best-view strategies for unknown or variable parts.

### Inspection Methods

#### Presence and Absence Checks

Verify that a component (screw, clip, seal) exists in a region of interest. Common techniques:

- mean intensity or contrast in an ROI compared against a threshold
- blob analysis (area, shape) after thresholding
- template matching against a reference image
- a small classifier for robustness to lighting or part variation

#### Position and Alignment Verification

Measure feature location and orientation relative to a nominal pose:

- locate features using edge fitting, circle fitting, or pattern matching with subpixel refinement
- compute the deviation $\Delta p = p_{measured} - p_{nominal}$ in the part frame
- compare against tolerance limits

For a circular feature such as a hole, a least-squares circle fit to edge points $(x_i, y_i)$ minimizes

$$\sum_i \left( \sqrt{(x_i - x_c)^2 + (y_i - y_c)^2} - r \right)^2$$

giving center $(x_c, y_c)$ and radius $r$. Subpixel edge localization is what allows measurement precision below one GSD, though the achievable gain depends on image noise, edge sharpness, and lighting.

#### Dimensional Measurement

Convert pixel distances to physical units using the calibrated scale. For a 2D measurement perpendicular to the optical axis:

$$L_{mm} = L_{px} \cdot \text{GSD}$$

For non-perpendicular or 3D measurements, use the full camera model with known intrinsics and pose, a laser triangulation sensor, or stereo/depth data. Perspective effects mean that features at different depths have different scales.

#### Surface Defect Detection

| Approach | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Classical (thresholding, morphology, filtering) | Detect deviations in intensity or texture | Fast, interpretable, no training data | Sensitive to lighting variation; hand-tuned |
| Reference comparison (golden template) | Subtract aligned reference from the image | Good for repeatable viewpoints | Needs precise alignment; variation causes false positives |
| Supervised deep learning (classification, detection, segmentation) | Trained on labeled defect examples | Handles complex defects | Needs labeled defect data, which is often scarce |
| Unsupervised / anomaly detection | Trained on good samples only; flags deviations | No defect examples required | Anomaly scores need threshold calibration; less specific about defect type |

Anomaly detection methods commonly compare feature embeddings of a test patch against a memory of normal patches. A basic scoring form is

$$a(x) = \min_{m \in \mathcal{M}} \| f(x) - m \|_2$$

where $f(x)$ is a patch feature and $\mathcal{M}$ is the stored set of normal features. A threshold on $a(x)$ determines the flag. [Inference] Thresholds chosen on a small validation set may not hold under drift in lighting or part appearance, so periodic recalibration is advisable.

#### Weld and Bead Inspection

For welding torches and dispensing nozzles, a camera or a laser line profiler mounted near the tool can measure:

- **Seam tracking and verification:** position of the joint before the process, position of the finished bead after.
- **Bead geometry:** width, height, continuity, and voids from a 3D profile or from 2D contrast.
- **Adhesive/sealant coverage:** presence, width, gaps, and overflow, sometimes with UV illumination for fluorescent compounds.

Laser triangulation converts the stripe's position shift in the image into height. For a sensor with triangulation angle $\alpha$ and magnification $m$, the height change $\Delta h$ relates to the image shift $\Delta u$ approximately by

$$\Delta h \approx \frac{\Delta u}{m \sin\alpha}$$

(simplified geometry; actual sensors use a full calibration). A larger triangulation angle improves sensitivity but increases occlusion and shadowing.

#### Gripper and Grasp Verification

After a grasp, a gripper-mounted camera can confirm:

- the part is present between the fingers
- the part's pose in the gripper (to correct subsequent placement)
- the correct part variant was picked (by shape, color, or code)
- the part has not slipped during transport

Combining vision with gripper finger position and force/current signals gives a more reliable grasp status than any single signal. Pose-in-hand estimates can be used to adjust the placement target: if the measured in-hand offset is ${}^{g}\Delta T$, the corrected place pose becomes

$${}^{b}T_{place}' = {}^{b}T_{place} \; ({}^{g}\Delta T)^{-1}$$

(the composition order depends on the frame conventions used, so confirm it in simulation).

#### Tool Condition Monitoring

Inspect the tool itself:

- drill bit or cutter wear and breakage, by imaging the cutting edges in a fixed station or a tool-mounted mirror setup
- nozzle clogging or contamination
- suction cup damage or debris
- fastener bit wear

These checks are commonly triggered by cycle count or by process signals (torque, current) and then confirmed visually.

#### Code Reading and Text Verification

1D barcodes, 2D data matrix or QR codes, and OCR verify part identity, traceability, and label content. A robot-mounted reader can reach codes on different faces. Considerations include quiet zone size, module size in pixels (commonly 4 or more pixels per module is recommended for reliable decoding), and print quality grading.

### Moving Inspection and On-the-Fly Acquisition

To save cycle time, images can be captured while the arm moves:

1. **Trigger by position:** the robot controller emits a hardware trigger when the flange crosses a position, minimizing timing jitter.
2. **Timestamp and pose latching:** record the robot pose at the trigger instant, not when the image is processed.
3. **Exposure control:** short exposure with strobed lighting to limit motion blur.
4. **Pose interpolation:** if the pose sampling rate is lower than the camera rate, interpolate between poses using the timestamps.

The error from a timing offset $\delta t$ between image and pose is approximately

$$\epsilon \approx v \, \delta t$$

so at 250 mm/s a 4 ms offset gives about 1 mm of position error, which can dominate a precision measurement. Hardware synchronization is therefore preferred over software timestamps for metrology tasks.

### Inspection with Learned Models

Deep learning extends inspection to variable appearance and complex defects.

**Model selection**

| Task | Typical model family | Notes |
| --- | --- | --- |
| Pass/fail classification | CNN or vision transformer classifier | Simple, needs balanced data |
| Defect localization | Object detector (e.g. YOLO-style, Faster R-CNN-style) | Bounding boxes; needs box labels |
| Defect segmentation | U-Net-style, Mask R-CNN-style | Pixel-level area measurement possible |
| Anomaly detection | Autoencoders, feature-embedding methods | Works with only good samples |
| Keypoint/pose | Keypoint networks, pose regression | For alignment and in-hand pose |

**Deployment concerns**

- **Data:** capture training data with the actual tool-mounted camera, lighting, and viewpoints, and include natural variation (part tolerance, lighting drift, dirt, lens contamination).
- **Class imbalance:** defects are rare. Use augmentation, synthetic defects, weighted loss, or anomaly detection.
- **Edge inference:** models typically run on an industrial PC with a GPU or on an embedded accelerator near the cell. Latency should fit within the cycle time. Model export and optimization tools (e.g. ONNX, TensorRT) vary by hardware and version.
- **Explainability:** heatmaps and overlays help operators trust and debug results. [Inference] They indicate where the model is sensitive but do not by themselves prove why a decision is correct.
- **Drift monitoring:** track score distributions and false-reject/false-accept rates over time, and retrain or recalibrate when they shift.

### Decision Logic and Performance Metrics

**Three-state outcomes.** Most robust systems use pass, fail, and **uncertain/review**, with the uncertain band routed to re-inspection (different viewpoint, lighting, or a human).

**Metrics** for a defect detector with true positives (TP), false positives (FP), false negatives (FN), and true negatives (TN):

$$\text{Recall} = \frac{TP}{TP + FN}, \qquad \text{Precision} = \frac{TP}{TP + FP}$$



$$\text{False accept rate} = \frac{FN}{TP + FN}, \qquad \text{False reject rate} = \frac{FP}{FP + TN}$$

In safety- or quality-critical settings, false accepts (escaped defects) are usually far costlier than false rejects, so thresholds are set to prioritize recall, with the extra rejects handled by re-inspection.

**Measurement capability.** For dimensional gauging, evaluate:

- **Bias:** difference between the mean measurement and a traceable reference.
- **Repeatability:** variation from repeated measurements of the same part without disturbing the setup.
- **Reproducibility:** variation across operators, days, tool changes, or robots.
- **Capability indices:** for example $C_g$ and $C_{gk}$ in gauge capability studies, computed from the measurement spread relative to the tolerance. Required values depend on the quality standard or customer specification.

### Integration with Robot Control and Process Feedback

Verification results can drive actions beyond pass/fail:

| Result | Possible action |
| --- | --- |
| Pass | Continue to the next operation; log the result |
| Fail (rework possible) | Reposition and repeat the operation (re-drive screw, re-dispense bead) |
| Fail (scrap) | Divert the part; alert operator |
| Uncertain | Re-image from another viewpoint or with different lighting |
| Systematic drift | Adjust process offsets (closed-loop correction) or trigger recalibration |
| Tool fault | Stop; request tool change or cleaning |

**Closed-loop process correction.** Measured deviations from a post-process check can update the offsets for the next cycle. A filtered update avoids chasing noise:

$$\Delta_{k+1} = \Delta_k + \beta \, (m_k - \Delta_k)$$

where $m_k$ is the latest measured offset and $0 < \beta \le 1$ is a smoothing factor. This is an exponential moving average, and smaller $\beta$ gives more smoothing but slower response.

**Communication.** Results are exchanged with the robot controller and PLC via fieldbus or Ethernet protocols (for example PROFINET, EtherNet/IP, or OPC UA, depending on the installation), with handshake signals for trigger, busy, done, and result. A watchdog should treat a missing or late result as a fault and never as a pass.

### Reliability and Environmental Challenges

| Challenge | Effect | Mitigation |
| --- | --- | --- |
| Lens contamination (dust, spatter, oil mist) | Blur, false defects | Protective window, air knife, cover glass replacement schedule, contamination detection check |
| Vibration and cable flex | Blur, connector failures | Rigid mounting, strain relief, torsion-rated cables |
| Thermal drift | Focus shift, calibration change | Warm-up period, temperature-stable mounts, periodic verification target |
| Ambient light variation | Threshold instability | Shrouding, strobed light, narrow-band filters |
| Part variation (color, finish) | Model or threshold failure | Diverse training or reference data, adaptive thresholds |
| Tool change or collision | Camera pose shift | Re-run hand-eye calibration or verification against a reference artifact |
| Reflective surfaces | Glare, saturation | Polarization, diffuse dome, viewpoint choice |

**Self-checking.** A reference artifact (a calibration plate or a certified master part) mounted in the cell can be imaged periodically. Deviations in measured position or scale indicate lens, camera pose, or lighting issues and trigger maintenance before bad data is produced.

### Example Implementation

The following Python example shows a simplified inspection routine: it undistorts an image, locates a circular hole with a Hough transform, refines the center, converts the result to millimetres using the GSD, and checks it against a tolerance. It also demonstrates a pose-latched conversion to the robot base frame. It is a teaching sketch; production systems require calibrated parameters, error handling, and validation.

```python
import cv2
import numpy as np

def undistort(img, K, dist):
    return cv2.undistort(img, K, dist)

def find_hole(gray, min_r_px, max_r_px):
    """Return (cx, cy, r) in pixels for the most prominent circle, or None."""
    blur = cv2.medianBlur(gray, 5)
    circles = cv2.HoughCircles(
        blur, cv2.HOUGH_GRADIENT, dp=1.2, minDist=gray.shape[0] // 4,
        param1=120, param2=40, minRadius=min_r_px, maxRadius=max_r_px)
    if circles is None:
        return None
    cx, cy, r = circles[0][0]
    return float(cx), float(cy), float(r)

def refine_circle(gray, cx, cy, r, n_rays=90, search=6):
    """Refine circle fit using edge points along radial rays (least-squares)."""
    edge_pts = []
    grad = cv2.GaussianBlur(gray, (5, 5), 0).astype(np.float32)
    for a in np.linspace(0, 2 * np.pi, n_rays, endpoint=False):
        rs = np.arange(r - search, r + search, 0.5)
        xs = cx + rs * np.cos(a)
        ys = cy + rs * np.sin(a)
        vals = cv2.remap(grad, xs.astype(np.float32).reshape(1, -1),
                         ys.astype(np.float32).reshape(1, -1),
                         cv2.INTER_LINEAR).ravel()
        i = np.argmax(np.abs(np.gradient(vals)))
        edge_pts.append((xs[i], ys[i]))
    pts = np.array(edge_pts)
    # Algebraic least-squares circle fit
    A = np.c_[2 * pts[:, 0], 2 * pts[:, 1], np.ones(len(pts))]
    b = (pts ** 2).sum(axis=1)
    sol, *_ = np.linalg.lstsq(A, b, rcond=None)
    xc, yc = sol[0], sol[1]
    rr = np.sqrt(sol[2] + xc ** 2 + yc ** 2)
    return xc, yc, rr

def inspect_hole(img, K, dist, gsd_mm_per_px, nominal_center_px,
                 nominal_diam_mm, pos_tol_mm, diam_tol_mm):
    gray = cv2.cvtColor(undistort(img, K, dist), cv2.COLOR_BGR2GRAY)
    r_nom_px = 0.5 * nominal_diam_mm / gsd_mm_per_px
    found = find_hole(gray, int(0.7 * r_nom_px), int(1.3 * r_nom_px))
    if found is None:
        return {"status": "FAIL", "reason": "hole not found"}
    xc, yc, rr = refine_circle(gray, *found)
    dx = (xc - nominal_center_px[0]) * gsd_mm_per_px
    dy = (yc - nominal_center_px[1]) * gsd_mm_per_px
    pos_err = float(np.hypot(dx, dy))
    diam = 2 * rr * gsd_mm_per_px
    ok = pos_err <= pos_tol_mm and abs(diam - nominal_diam_mm) <= diam_tol_mm
    return {"status": "PASS" if ok else "FAIL",
            "pos_err_mm": round(pos_err, 3),
            "diam_mm": round(diam, 3)}

def point_to_base(T_base_flange, T_flange_cam, p_cam):
    """Transform a camera-frame point to the robot base frame (pose latched at exposure)."""
    p_h = np.append(p_cam, 1.0)
    return (T_base_flange @ T_flange_cam @ p_h)[:3]
```

**Output** (illustrative only; values depend on the part, optics, and calibration):

```text
{'status': 'PASS', 'pos_err_mm': 0.041, 'diam_mm': 6.012}
```

**Deployment workflow**

1. Perform intrinsic calibration, then hand-eye calibration, and validate with a reference artifact.
2. Teach viewpoints and lighting settings; capture golden-sample images and store nominal poses.
3. Tune algorithms on a representative set covering normal variation and known defects.
4. Run a measurement system analysis (repeatability, reproducibility, bias) against certified references.
5. Set decision thresholds, including the uncertain band, based on the cost of false accepts versus false rejects.
6. Integrate handshakes with the PLC and robot program, including watchdog and fault handling.
7. Enable logging of images, poses, and results for traceability.
8. Schedule periodic self-checks, cleaning, and recalibration.

### Design Checklist

- Define the inspection requirement first: feature size, tolerance, and required detection rate, then derive GSD and lighting.
- Use a global shutter and hardware-synchronized strobe for any inspection during motion.
- Latch the robot pose at the exposure instant.
- Verify against a golden sample or reference artifact rather than relying on absolute robot accuracy.
- Protect optics from spatter, dust, and collision; monitor for contamination.
- Include an uncertain/review outcome and treat missing results as faults, not passes.
- Store images and metadata for traceability and retraining.
- Recheck calibration after any collision, tool change, or mount adjustment.
- Follow the applicable standards for measurement systems, functional safety, and robot safety (for example ISO 10218 and ISO/TS 15066 for collaborative operation); requirements depend on the application and jurisdiction.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Inconsistent measurements between cycles | Robot pose variation, focus shift, or timing jitter | Use hardware trigger and pose latching; check depth of field; compare against reference artifact |
| Systematic offset in measured positions | Hand-eye or TCP calibration error | Recalibrate; verify with a reference plate at several poses |
| False rejects on shiny parts | Specular glare | Polarizers, diffuse dome, adjust viewpoint or light angle |
| Missed defects | Insufficient resolution or contrast | Increase GSD resolution, change lighting technique (e.g. dark-field) |
| Blurry images during motion | Long exposure or rolling shutter | Shorten exposure, use strobe and global shutter |
| Drift in accept/reject rate over weeks | Lighting aging, lens contamination, part supplier change | Monitor score statistics, clean optics, retrain or recalibrate |
| Model performs well in lab but poorly in production | Training data not representative | Collect production data with the real setup; add augmentation |
| Late or missing results stall the cell | Processing latency, communication fault | Profile the pipeline; add timeouts and safe fault states |

**Key Points**

- Tool-mounted cameras provide flexible, high-resolution, close-range inspection and can verify tool actions at the point of use.
- Required GSD, depth of field, exposure, and illumination follow from the smallest feature and tolerance, and lighting is often the deciding factor.
- Accuracy depends on a calibration chain (intrinsics, hand-eye, TCP) and on synchronization between image capture and robot pose.
- Comparing against a golden sample or reference artifact is more robust than depending on absolute robot accuracy.
- Classical vision suits well-controlled measurements. Learned models suit variable appearance, and anomaly detection helps when defect examples are scarce.
- Use pass/fail/uncertain decisions, treat missing results as faults, log everything for traceability, and validate the system with measurement capability studies.

**Conclusion**

Inspection and verification with tool-mounted cameras turns the end-effector into a measurement and quality-assurance device. Reliable results come from matching optics and lighting to the defect or tolerance, controlling the calibration and timing chain, choosing suitable analysis methods, and integrating decisions and traceability into the cell's control system. Ongoing self-checks, cleaning, and drift monitoring keep performance stable in production.

**Related Topics**

- Hand-eye calibration and TCP calibration methods
- Structured light and laser line profiling on end-effectors
- Lighting design and polarization for machine vision
- Visual servoing for tool alignment and process-guided correction
- Anomaly detection and few-shot defect learning
- Measurement system analysis (Gauge R&R) for vision systems
- Viewpoint planning and next-best-view algorithms
- Hybrid vision, force, and torque verification of fastening and assembly
- Traceability, data management, and MLOps for inspection models
- Safety and standards for vision-equipped collaborative robots