## Cameras: Monocular, Stereo, RGBD, Event and Thermal


### Scope and Conventions

This reference covers the five camera families used for robotic perception: monocular (single passive imager), stereo (two passive imagers with triangulation), RGBD (active depth plus color), event (asynchronous change-detecting sensors), and thermal (long-wave infrared imagers). It spans image formation, sensor physics, geometry, calibration, algorithms, interfaces, synchronization, failure modes, and selection criteria.

Part numbers, resolutions, ranges, and noise figures are typical product-class values. Real behavior varies by manufacturer, firmware, optics, scene, and operating conditions, so validate against current datasheets and bench tests. Coordinate convention: camera frame with $X$ right, $Y$ down, $Z$ forward (optical axis); pixel coordinates $(u,v)$ with the origin at the top-left.

**Key Points**

- Every camera maps a 3D scene to a 2D measurement through a projection model. Depth is lost in projection and must be recovered by motion, triangulation, active illumination, learned priors, or time-of-flight.
- Monocular cameras are the cheapest and densest but provide no metric scale on their own.
- Stereo recovers metric depth passively. Depth error grows with the square of range.
- RGBD sensors give dense depth at short to medium range by projecting their own light, which makes them sensitive to ambient infrared and surface reflectance.
- Event cameras report per-pixel brightness changes with microsecond-class timestamps and very high dynamic range, but they require different algorithms and see nothing in static scenes.
- Thermal cameras measure emitted long-wave infrared radiation, so they work in darkness and through some smoke, but they have low resolution, cannot see through glass, and need emissivity-aware interpretation.

### Spectral Coverage

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 240" width="100%" role="img" aria-label="Spectral bands used by robotic cameras">
<title>Spectral Bands of Robotic Cameras (svg_diagram)</title>
<g font-family="sans-serif" fill="currentColor" text-anchor="middle">
<text x="450" y="26" font-size="16" font-weight="bold">Spectral Bands of Robotic Cameras (svg_diagram)</text>
<text x="450" y="44" font-size="11">Illustrative, not to scale</text>
<rect x="15" y="58" width="170" height="130" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="100" y="82" font-size="13" font-weight="bold">Visible</text>
<text x="100" y="102" font-size="11">0.4 - 0.7 um</text>
<text x="100" y="124" font-size="11">Silicon CMOS</text>
<text x="100" y="142" font-size="11">Monocular, stereo</text>
<text x="100" y="160" font-size="11">Event (visible-NIR)</text>
<rect x="190" y="58" width="170" height="130" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="275" y="82" font-size="13" font-weight="bold">Near-IR</text>
<text x="275" y="102" font-size="11">0.7 - 1.1 um</text>
<text x="275" y="124" font-size="11">Silicon CMOS</text>
<text x="275" y="142" font-size="11">Active depth (850/940 nm)</text>
<text x="275" y="160" font-size="11">Night illumination</text>
<rect x="365" y="58" width="170" height="130" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="450" y="82" font-size="13" font-weight="bold">SWIR</text>
<text x="450" y="102" font-size="11">1.0 - 2.5 um</text>
<text x="450" y="124" font-size="11">InGaAs detectors</text>
<text x="450" y="142" font-size="11">Reflective imaging</text>
<text x="450" y="160" font-size="11">Haze, moisture contrast</text>
<rect x="540" y="58" width="170" height="130" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="625" y="82" font-size="13" font-weight="bold">MWIR</text>
<text x="625" y="102" font-size="11">3 - 5 um</text>
<text x="625" y="124" font-size="11">Cooled InSb / MCT</text>
<text x="625" y="142" font-size="11">Emitted + hot targets</text>
<text x="625" y="160" font-size="11">High cost, cryocooler</text>
<rect x="715" y="58" width="170" height="130" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="800" y="82" font-size="13" font-weight="bold">LWIR</text>
<text x="800" y="102" font-size="11">8 - 14 um</text>
<text x="800" y="124" font-size="11">Uncooled microbolometer</text>
<text x="800" y="142" font-size="11">Emitted radiation</text>
<text x="800" y="160" font-size="11">Robotic thermal imaging</text>
<text x="450" y="216" font-size="12">Thermal cameras image emitted radiation; the other bands image reflected or projected light.</text>
</g>
</svg>

### Camera Family Overview

| Family | Measurement | Direct Depth | Illumination | Primary Strength | Primary Weakness |
| --- | --- | --- | --- | --- | --- |
| Monocular | Intensity/color image | No | Ambient | Density, resolution, low cost | Scale ambiguity |
| Stereo | Two images, disparity | Yes (passive) | Ambient | Metric depth, works outdoors | Textureless regions, quadratic error growth |
| RGBD | Color plus per-pixel range | Yes (active) | Self-projected NIR | Dense indoor depth | Sunlight, reflective/dark surfaces |
| Event | Async stream $(x,y,t,p)$ | No (stereo possible) | Ambient | Latency, dynamic range | Needs motion; unconventional algorithms |
| Thermal | Radiometric LWIR image | No | None (emission) | Darkness, smoke, temperature | Low resolution, glass opaque |

### Part 1: Image Formation Fundamentals

#### Pinhole Camera Model

A 3D point $\mathbf{X}=(X,Y,Z)^T$ in the world projects to pixel $(u,v)$ through the extrinsics $[R\,|\,\mathbf{t}]$ and intrinsics $K$:

$$s\begin{bmatrix}u\\v\\1\end{bmatrix}=K\,[R\,|\,\mathbf{t}]\begin{bmatrix}X\\Y\\Z\\1\end{bmatrix},\qquad K=\begin{bmatrix}f_x&0&c_x\\0&f_y&c_y\\0&0&1\end{bmatrix}$$

The focal length in pixels is $f_x=f_{mm}/p$, where $p$ is the pixel pitch. The horizontal field of view is:

$$\text{HFOV}=2\arctan\!\left(\frac{w}{2f_x}\right)$$

**Example**

A 3.6 mm lens on a sensor with 3 µm pixels and 1280 px width:

$$f_x=\frac{3.6\ \text{mm}}{0.003\ \text{mm}}=1200\ \text{px},\qquad \text{HFOV}=2\arctan\!\left(\frac{1280}{2400}\right)\approx 56^\circ$$

#### Lens Distortion (Brown-Conrady)

With normalized coordinates $x=X/Z$, $y=Y/Z$, and $r^2=x^2+y^2$:

$$x_d=x\,(1+k_1r^2+k_2r^4+k_3r^6)+2p_1xy+p_2(r^2+2x^2)$$



$$y_d=y\,(1+k_1r^2+k_2r^4+k_3r^6)+p_1(r^2+2y^2)+2p_2xy$$

Wide-angle and fisheye lenses (roughly above 100-120° FOV) are usually better served by fisheye or equidistant-style models than by polynomial radial models. Calibration tools expose such alternatives, for example OpenCV's `cv2.fisheye` module.

#### Sensor and Exposure Properties

| Property | Description | Robotics Impact |
| --- | --- | --- |
| Global shutter | All rows exposed simultaneously | No motion skew; preferred for VO/SLAM and fast motion |
| Rolling shutter | Row $r$ starts exposure at $r\,t_{line}$ | Skew and wobble under motion; requires rolling-shutter-aware models or correction |
| Exposure time | Integration time per frame | Longer exposure raises SNR but causes motion blur |
| Dynamic range | $DR=20\log_{10}(\text{FWC}/\sigma_{read})$ | A 10,000 e⁻ full well with 2 e⁻ read noise gives about 74 dB |
| Shot noise | $\text{SNR}\approx\sqrt{N_e}$ when shot-noise-limited | Low light degrades features and depth matching |
| HDR modes | Multi-exposure or dual-gain readout | Handles sun and shadow; can introduce motion artifacts |
| Bayer pattern | Color via a filter mosaic, demosaiced | Reduces effective resolution; mono sensors are sharper per pixel |

Motion blur extent in pixels is $b=\dot{u}\,t_{exp}$. For a camera rotating at 90°/s with $f=600$ px and a 10 ms exposure, the angular travel is $0.0157$ rad, giving $b\approx 9.4$ px.

#### Data Interfaces

| Interface | Typical Bandwidth | Cable | Typical Use |
| --- | --- | --- | --- |
| MIPI CSI-2 | Multi-Gb/s per lane group | Short (board-level) | Embedded compute modules |
| USB 3.x (UVC / USB3 Vision) | 5 Gb/s signaling, lower sustained | Few meters | Development, RGBD, machine vision |
| GigE Vision / 10GigE | 1 / 10 Gb/s | 100 m (Ethernet) | Industrial, PoE, long runs |
| GMSL2 / FPD-Link | Multi-Gb/s serialized | Coax, about 15 m | Automotive and mobile robots |
| SPI/VoSPI, parallel | Low | Short | Small thermal cores |

Raw bandwidth estimate:

$$BW=W\cdot H\cdot\text{bytes/px}\cdot f_{fps}$$

Uncompressed 1920×1080 RGB (3 bytes) at 30 fps: $2{,}073{,}600\times3\times30=186.6$ MB/s ≈ 1.5 Gb/s. This exceeds Gigabit Ethernet, so the options are a faster link, compression, or onboard processing.

#### Intrinsic Calibration

```python
import cv2
import glob
import numpy as np

PATTERN = (9, 6)          # inner corners (cols, rows)
SQUARE_M = 0.025          # square size in meters

objp = np.zeros((PATTERN[0] * PATTERN[1], 3), np.float32)
objp[:, :2] = np.mgrid[0:PATTERN[0], 0:PATTERN[1]].T.reshape(-1, 2) * SQUARE_M

obj_pts, img_pts, size = [], [], None
crit = (cv2.TERM_CRITERIA_EPS + cv2.TERM_CRITERIA_MAX_ITER, 30, 1e-3)

for path in sorted(glob.glob("calib/*.png")):
    gray = cv2.imread(path, cv2.IMREAD_GRAYSCALE)
    size = gray.shape[::-1]                       # (width, height)
    ok, corners = cv2.findChessboardCorners(gray, PATTERN)
    if not ok:
        continue
    corners = cv2.cornerSubPix(gray, corners, (11, 11), (-1, -1), crit)
    obj_pts.append(objp)
    img_pts.append(corners)

rms, K, dist, rvecs, tvecs = cv2.calibrateCamera(obj_pts, img_pts, size, None, None)
print(f"RMS reprojection error: {rms:.3f} px")

new_K, roi = cv2.getOptimalNewCameraMatrix(K, dist, size, alpha=0)
map1, map2 = cv2.initUndistortRectifyMap(K, dist, None, new_K, size, cv2.CV_16SC2)
undistorted = cv2.remap(cv2.imread("frame.png"), map1, map2, cv2.INTER_LINEAR)
```

Calibration practice:

- Capture 20-50 views with varied tilt, distance, and coverage of the image corners.
- Keep the target rigid and flat.
- Lock focus and zoom, since changing them invalidates the calibration.
- Inspect per-view residuals. An RMS reprojection error well below 1 px is typical, but a low RMS with poor view diversity can still hide wrong parameters.

### Part 2: Monocular Cameras

#### Depth Cues and Scale Ambiguity

A single image does not determine metric depth. Scaling the whole scene and the translation by a constant leaves all projections unchanged. For two views related by rotation $R$ and translation $\mathbf{t}$, the epipolar constraint with the essential matrix is:

$$\mathbf{x}_2^T\,E\,\mathbf{x}_1=0,\qquad E=[\mathbf{t}]_\times R$$

This recovers $R$ and the direction of $\mathbf{t}$, but not its magnitude. Metric scale must come from an external source.

| Scale Source | Mechanism | Limitation |
| --- | --- | --- |
| IMU (visual-inertial) | Accelerometer observes metric acceleration | Needs excitation and calibration |
| Wheel/leg odometry | Known displacement | Slip, drift |
| Known object size | Fiducial tags (AprilTag-style) or known geometry | Requires the object in view |
| Ground plane with known camera height $h$ | $Z=\dfrac{f_y\,h}{v-v_h}$ for zero pitch, with horizon row $v_h$ | Flat-ground assumption |
| Learned metric depth | Network regresses depth from appearance | Depends on training distribution and intrinsics |
| Range sensor fusion | LiDAR or depth camera anchors scale | Extra hardware |

#### Learned Monocular Depth

Neural networks (families such as MiDaS/DPT-style, Depth Anything-style, and metric-depth models) predict per-pixel depth from one image. Two output types matter:

- **Relative (affine-invariant) depth:** correct ordering and shape up to unknown scale and shift. Useful for obstacle ordering, but not directly for metric planning.
- **Metric depth:** absolute meters. [Inference] Accuracy typically degrades under focal-length changes or in scenes unlike the training data, so validate on target-environment data before relying on it for safety.

Predictions are dense, but errors on thin structures, glass, and reflective surfaces can be large and are not reliably flagged by the network.

#### Monocular Pose Estimation with Known Geometry

Given 3D model points and their 2D detections, the Perspective-n-Point (PnP) problem recovers the camera pose:

```python
import cv2
import numpy as np

# Four corners of a 0.10 m square tag in the tag frame (z = 0 plane)
s = 0.05
obj = np.array([[-s,  s, 0], [ s,  s, 0], [ s, -s, 0], [-s, -s, 0]], dtype=np.float32)
img = np.array([[310, 220], [402, 224], [398, 318], [306, 312]], dtype=np.float32)  # detected corners

ok, rvec, tvec = cv2.solvePnP(obj, img, K, dist, flags=cv2.SOLVEPNP_IPPE_SQUARE)
R, _ = cv2.Rodrigues(rvec)
print("Tag position in camera frame (m):", tvec.ravel())
```

The planar-tag formulation yields metric pose because the tag size is known. Accuracy degrades with range and oblique viewing angles, and planar pose ambiguity exists at small tag sizes in the image.

#### Image-Based Visual Servoing

Visual servoing drives image features $\mathbf{s}$ toward a target $\mathbf{s}^*$ by commanding camera velocity $\mathbf{v}_c$:

$$\mathbf{v}_c=-\lambda\,\hat{L}_s^{+}(\mathbf{s}-\mathbf{s}^*)$$

For a point feature with normalized coordinates $(x,y)$ and depth $Z$, the interaction matrix is:

$$L_s=\begin{bmatrix}-\dfrac{1}{Z}&0&\dfrac{x}{Z}&xy&-(1+x^2)&y\\[2mm]0&-\dfrac{1}{Z}&\dfrac{y}{Z}&1+y^2&-xy&-x\end{bmatrix}$$

The depth $Z$ is usually approximated or estimated, and servoing is commonly tolerant of moderate depth error. Large errors can cause unstable trajectories or lost features.

#### Monocular Visual Odometry and SLAM

Feature-based pipelines (for example ORB-SLAM-style systems) detect and track keypoints, estimate pose from epipolar geometry, triangulate landmarks, and optimize via bundle adjustment. Monocular mode has three characteristic issues:

- **Scale drift:** scale is arbitrary at initialization and can drift over time.
- **Initialization:** requires sufficient parallax between initial frames, and pure rotation gives no triangulation baseline.
- **Degenerate motion:** planar scenes and pure-rotation segments cause estimation ambiguity.

Fusing an IMU removes the scale ambiguity and stabilizes tracking during fast motion or brief feature loss.

#### Monocular Strengths and Limits

| Aspect | Assessment |
| --- | --- |
| Cost, size, power | Lowest of all families |
| Resolution | Highest (multi-megapixel common) |
| Semantic tasks | Excellent: detection, segmentation, classification, OCR |
| Metric geometry | Requires external scale source |
| Failure conditions | Low light, glare, textureless surfaces, motion blur |

### Part 3: Stereo Cameras

#### Geometry

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="100%" role="img" aria-label="Rectified stereo geometry">
<title>Rectified Stereo Geometry (svg_diagram)</title>
<g font-family="sans-serif" fill="currentColor" text-anchor="middle">
<text x="350" y="24" font-size="16" font-weight="bold">Rectified Stereo Geometry (svg_diagram)</text>
<text x="420" y="48" font-size="13">P (X, Y, Z)</text>
<text x="200" y="326" font-size="12">Left center</text>
<text x="500" y="326" font-size="12">Right center</text>
<text x="350" y="318" font-size="12">Baseline B</text>
<text x="436" y="190" font-size="12" text-anchor="start">Z</text>
<text x="184" y="275" font-size="12">f</text>
<text x="255" y="228" font-size="11">u_L</text>
<text x="480" y="228" font-size="11">u_R</text>
<text x="200" y="258" font-size="11">image plane L</text>
<text x="500" y="258" font-size="11">image plane R</text>
<text x="350" y="356" font-size="14">Z = f B / d, with disparity d = u_L - u_R</text>
</g>
<g stroke="#888" stroke-width="1.5" fill="none">
<line x1="140" y1="240" x2="260" y2="240" />
<line x1="440" y1="240" x2="560" y2="240" />
<line x1="200" y1="300" x2="500" y2="300" />
<line x1="200" y1="300" x2="420" y2="60" />
<line x1="500" y1="300" x2="420" y2="60" />
</g>
<g stroke="#888" stroke-width="1" fill="none" stroke-dasharray="5 4">
<line x1="420" y1="300" x2="420" y2="60" />
<line x1="200" y1="300" x2="200" y2="240" />
<line x1="500" y1="300" x2="500" y2="240" />
</g>
<g fill="#888">
<circle cx="200" cy="300" r="4" />
<circle cx="500" cy="300" r="4" />
<circle cx="420" cy="60" r="5" />
<circle cx="255" cy="240" r="3.5" />
<circle cx="480" cy="240" r="3.5" />
</g>
</svg>

In a rectified pair (parallel optical axes, row-aligned images), a scene point appears on the same row in both images with horizontal offset (disparity) $d=u_L-u_R$. Similar triangles give:

$$Z=\frac{f\,B}{d},\qquad X=\frac{(u_L-c_x)\,Z}{f},\qquad Y=\frac{(v-c_y)\,Z}{f}$$

Differentiating gives the depth uncertainty from a disparity error $\Delta d$:

$$\left|\frac{\partial Z}{\partial d}\right|=\frac{fB}{d^2}=\frac{Z^2}{fB}\quad\Rightarrow\quad\Delta Z\approx\frac{Z^2}{fB}\,\Delta d$$

**Example**

A stereo rig with $f=700$ px, $B=0.12$ m, and sub-pixel matching accuracy $\Delta d=0.25$ px:

$$fB=700\times0.12=84\ \text{px·m}$$



$$d(5\ \text{m})=\frac{84}{5}=16.8\ \text{px},\qquad \Delta Z(5\ \text{m})=\frac{25\times0.25}{84}\approx0.074\ \text{m}$$



$$\Delta Z(1\ \text{m})=\frac{1\times0.25}{84}\approx3\ \text{mm},\qquad \Delta Z(10\ \text{m})=\frac{100\times0.25}{84}\approx0.30\ \text{m}$$

With a disparity search range of 128 px, the minimum measurable depth is $Z_{min}=84/128\approx0.66$ m.

**Output**

- Depth error is about 3 mm at 1 m, 7.4 cm at 5 m, and 30 cm at 10 m. Error grows quadratically with range.
- Doubling the baseline or the focal length halves the error at a given range.

#### Baseline Selection

To meet a depth-error requirement $\Delta Z_{max}$ at range $Z$:

$$B\ge\frac{Z^2\,\Delta d}{f\,\Delta Z_{max}}$$

For $Z=10$ m, $\Delta Z_{max}=0.2$ m, $f=700$ px, and $\Delta d=0.25$ px: $B\ge\dfrac{100\times0.25}{700\times0.2}\approx0.18$ m.

| Larger Baseline | Smaller Baseline |
| --- | --- |
| Better far-range accuracy | Better near-range coverage and smaller minimum depth |
| Larger minimum depth, more occlusion | Fewer occlusions, easier matching |
| Needs a stiffer mount (flex shifts calibration) | Compact; less sensitive to mount flex |

Required disparity search range grows with decreasing $Z$ (as $d=fB/Z$), which increases compute cost.

#### Stereo Calibration and Rectification

```python
import cv2
import numpy as np

# obj_pts, pts_l, pts_r: lists of calibration target points; K1,D1,K2,D2 from per-camera calibration
flags = cv2.CALIB_FIX_INTRINSIC
rms, K1, D1, K2, D2, R, T, E, F = cv2.stereoCalibrate(
    obj_pts, pts_l, pts_r, K1, D1, K2, D2, size, flags=flags)

R1, R2, P1, P2, Q, roi1, roi2 = cv2.stereoRectify(
    K1, D1, K2, D2, size, R, T, flags=cv2.CALIB_ZERO_DISPARITY, alpha=0)

map_l = cv2.initUndistortRectifyMap(K1, D1, R1, P1, size, cv2.CV_16SC2)
map_r = cv2.initUndistortRectifyMap(K2, D2, R2, P2, size, cv2.CV_16SC2)

def compute_depth(img_l, img_r):
    gl = cv2.remap(img_l, *map_l, cv2.INTER_LINEAR)
    gr = cv2.remap(img_r, *map_r, cv2.INTER_LINEAR)

    block = 5
    sgbm = cv2.StereoSGBM_create(
        minDisparity=0, numDisparities=128, blockSize=block,
        P1=8 * block ** 2, P2=32 * block ** 2,           # grayscale input
        disp12MaxDiff=1, uniquenessRatio=10,
        speckleWindowSize=100, speckleRange=2,
        mode=cv2.STEREO_SGBM_MODE_SGBM_3WAY)

    disp = sgbm.compute(gl, gr).astype(np.float32) / 16.0   # fixed-point to pixels
    valid = disp > 0

    f = P1[0, 0]
    baseline = -P2[0, 3] / P2[0, 0]                          # meters (units of T)
    depth = np.zeros_like(disp)
    depth[valid] = f * baseline / disp[valid]
    return disp, depth
```

Rectification is critical. A vertical misalignment of even one pixel degrades matching because the search assumes same-row correspondence. Check epipolar alignment by drawing horizontal lines over the rectified pair.

#### Correspondence Algorithms

| Method | Idea | Properties |
| --- | --- | --- |
| Block matching (SAD/SSD/census) | Window cost along the epipolar line | Fast, noisy on weak texture |
| Semi-Global Matching (SGM) | Aggregates costs along many 1D paths with smoothness penalties | Good accuracy/speed trade-off, hardware-friendly |
| Learned cost-volume networks | 3D/4D cost volume with convolutional or recurrent refinement | Better in hard regions; GPU/NPU cost |
| Iterative recurrent stereo (RAFT-Stereo-style) | Correlation volume with iterative update | Strong accuracy, higher latency |

SGM path cost along direction $\mathbf{r}$:

$$L_{\mathbf{r}}(p,d)=C(p,d)+\min\Big(L_{\mathbf{r}}(p-\mathbf{r},d),\;L_{\mathbf{r}}(p-\mathbf{r},d\pm1)+P_1,\;\min_i L_{\mathbf{r}}(p-\mathbf{r},i)+P_2\Big)-\min_k L_{\mathbf{r}}(p-\mathbf{r},k)$$

Summing $L_{\mathbf{r}}$ over directions and picking the $d$ with minimum total cost gives the disparity. $P_1$ penalizes small disparity steps (slanted surfaces) and $P_2\ge P_1$ penalizes jumps (depth edges).

Post-processing: sub-pixel parabola fit, left-right consistency check (reject if $\left|d_L-d_R\right|$ exceeds a tolerance), speckle removal, and confidence masking.

#### Stereo Failure Modes

| Cause | Effect | Mitigation |
| --- | --- | --- |
| Textureless surfaces (white walls) | Holes or noisy disparity | Add an IR pattern projector (active stereo), larger windows, learned stereo |
| Repetitive patterns | Wrong matches (aliasing) | Uniqueness ratio, global optimization, learned stereo |
| Specular/transparent surfaces | Inconsistent views | Polarizing filters; accept holes |
| Occlusions | Unmatched pixels near depth edges | Left-right check, fill from background |
| Calibration drift (thermal, vibration) | Systematic depth bias, vertical disparity | Rigid mount, periodic check, online recalibration |
| Unsynchronized exposure | Mismatch on moving scenes | Hardware sync/trigger, global shutters |
| Photometric mismatch | Cost errors | Matched sensors, census transform |

Use global-shutter sensors with hardware-triggered synchronization for moving platforms.

### Part 4: RGBD Cameras

#### Depth Sensing Principles

| Principle | Mechanism | Typical Strength | Typical Weakness |
| --- | --- | --- | --- |
| Structured light | Projector casts a known IR pattern; a camera triangulates deformations | High near-field accuracy | Sunlight washout, multi-device interference |
| Active stereo | IR dot projector adds texture to a stereo IR pair | Works indoors and passively outdoors | Texture-dependent matching quality |
| Indirect ToF (iToF) | Modulated NIR; phase shift of the returned light gives range | Dense, compact, no baseline | Multipath, flying pixels, ambiguity range |
| Direct ToF (dToF/SPAD) | Pulse round-trip timing | Long range, sunlight robustness | Lower resolution (often sparse or low-res arrays) |

#### Structured Light and Active Stereo

Both triangulate like stereo: the projector acts as a virtual second camera, or an extra IR pattern gives matching texture. The depth-error behavior follows $\Delta Z\approx Z^2\Delta d/(fB)$. Accuracy is best at short range and degrades quadratically.

#### Indirect Time of Flight

A light source is amplitude-modulated at $f_{mod}$. Each pixel correlates the returned signal with reference demodulation at phase offsets. With four samples $A_0,\dots,A_3$ at 0°, 90°, 180°, and 270° (sign conventions vary by device):

$$\varphi=\operatorname{atan2}(A_3-A_1,\;A_0-A_2),\qquad A=\tfrac12\sqrt{(A_3-A_1)^2+(A_0-A_2)^2}$$



$$d=\frac{c}{4\pi f_{mod}}\,\varphi,\qquad d_{max}=\frac{c}{2f_{mod}}$$

The unambiguous range is $d_{max}=7.5$ m at 20 MHz and $1.5$ m at 100 MHz. Higher modulation frequency improves depth precision but shortens the ambiguity range, so devices often combine two frequencies to unwrap the phase. The amplitude $A$ serves as a per-pixel confidence measure.

#### Direct Time of Flight

$$d=\frac{c\,\Delta t}{2}$$

A timing resolution of 1 ns corresponds to 15 cm of range, so direct ToF uses picosecond-class timing electronics (such as SPAD arrays with histogramming) for fine resolution.

#### Depth Artifacts

| Artifact | Cause | Mitigation |
| --- | --- | --- |
| Flying pixels | Mixed returns at depth edges | Edge/confidence filtering |
| Multipath interference (ToF) | Light bouncing between surfaces (corners, glossy floors) | Multi-frequency methods, avoid corners at normal incidence, filtering |
| Ambient IR saturation | Sunlight or strong NIR sources | Indoor use, narrow-band filters, dToF, or passive stereo fallback |
| Dark/absorbing surfaces | Weak returned signal | Longer exposure, confidence masking |
| Specular/transparent/mirror | Missing or wrong returns | Treat as invalid; fuse with other sensing |
| Device-to-device interference | Overlapping projections or modulation | Frequency/time multiplexing, sync, or separation |
| Motion artifacts (iToF) | Multi-sample capture during motion | Short integration, motion compensation |

Typical practical limits [Inference: vary widely by device and conditions]: structured-light and active-stereo sensors perform best at roughly 0.3-3 m indoors; iToF devices commonly span about 0.2-5 m; accuracy figures are specified per device and scene.

#### Depth Image Conventions

ROS conventions (REP 118) encode depth as 16-bit unsigned integers in millimeters (`16UC1`) or 32-bit floats in meters (`32FC1`). Zero or NaN indicates an invalid pixel. Check the unit before back-projecting.

#### Depth-to-Color Registration

The depth and color imagers are different sensors with different intrinsics and a rigid transform $[R_{dc}\,|\,\mathbf{t}_{dc}]$. To align depth to color, back-project each depth pixel, transform it, and reproject into the color image:

$$\mathbf{X}_d=Z_d\,K_d^{-1}[u_d,v_d,1]^T,\qquad \mathbf{X}_c=R_{dc}\mathbf{X}_d+\mathbf{t}_{dc},\qquad [u_c,v_c,1]^T\sim K_c\,\mathbf{X}_c/Z_c$$

When several depth pixels land on the same color pixel, keep the nearest (z-buffer). Many drivers provide aligned streams, so prefer them when available.

#### Back-Projection to a Point Cloud

```python
import numpy as np

def depth_to_points(depth, K, rgb=None, depth_scale=0.001, z_max=6.0):
    """depth: HxW uint16 (mm) or float; K: 3x3 intrinsics of the depth image."""
    z = depth.astype(np.float32) * depth_scale          # to meters
    h, w = z.shape
    u, v = np.meshgrid(np.arange(w), np.arange(h))

    valid = np.isfinite(z) & (z > 0.0) & (z < z_max)
    x = (u - K[0, 2]) * z / K[0, 0]
    y = (v - K[1, 2]) * z / K[1, 1]

    pts = np.stack([x, y, z], axis=-1)[valid]           # Nx3 in the camera frame
    if rgb is None:
        return pts
    return pts, rgb[valid]                              # colors aligned to depth
```

#### Depth Filtering

| Filter | Purpose |
| --- | --- |
| Temporal (exponential/median) | Reduce frame-to-frame noise; adds lag on moving objects |
| Spatial edge-preserving (bilateral, domain transform) | Smooth surfaces while retaining edges |
| Hole filling | Fill small invalid regions; do not fill large occlusion holes blindly |
| Decimation | Reduce resolution and compute |
| Confidence/amplitude gating | Drop low-quality pixels |

#### Passive Stereo Cameras with Neural Depth

Some commercial stereo cameras (for example, those marketed with neural depth modes) use passive RGB stereo plus learned matching rather than an IR projector. They are not "RGBD" in the active-illumination sense and avoid the projector's sunlight sensitivity, but they inherit passive stereo failure modes such as textureless regions.

### Part 5: Event Cameras

#### Operating Principle

Each pixel independently monitors log intensity $L=\log I$ and emits an event when the change since its last event exceeds a contrast threshold $C$:

$$\left|L(\mathbf{x},t)-L(\mathbf{x},t_{last})\right|\ge C\;\Rightarrow\;e=(x,y,t,p),\quad p=\operatorname{sign}\big(L(\mathbf{x},t)-L(\mathbf{x},t_{last})\big)$$

There is no global frame. The output is a sparse asynchronous stream with timestamps in microseconds. The contrast threshold is configurable on many sensors through bias settings, and typical values are on the order of tens of percent contrast [Inference: sensor- and bias-dependent].

Under brightness constancy, the rate of log-intensity change relates to image motion:

$$\frac{\partial L}{\partial t}\approx-\nabla L\cdot\mathbf{u}$$

where $\mathbf{u}$ is the image-plane velocity. Event density is therefore proportional to edge contrast and speed: events are generated at moving edges, and a static scene produces none.

#### Characteristics

| Property | Event Camera (typical) | Frame Camera (typical) |
| --- | --- | --- |
| Temporal resolution | Microseconds | Frame interval (for example 8-33 ms) |
| Latency | Microseconds to sub-millisecond | Exposure plus readout plus frame period |
| Dynamic range | Often above 120 dB | About 60-70 dB (standard), higher in HDR modes |
| Motion blur | None in the usual sense | Present at long exposure |
| Data rate | Scales with scene activity | Constant |
| Static scenes | Silent (no output) | Full image every frame |
| Absolute intensity | Not measured directly | Measured |
| Typical resolution | VGA to about 1 MP | Several MP common |

Examples of device classes: DVS/DAVIS-style research sensors (DAVIS adds a frame channel), ATIS-style sensors with exposure-measurement pixels, and commercial high-resolution sensors with onboard event filtering. Check each device's event rate ceiling, since saturation at high activity drops or delays events.

#### Event Representations

| Representation | Description | Use |
| --- | --- | --- |
| Event frame (count/polarity) | Accumulate events over a time window | Feeding standard CNNs |
| Time surface (SAE) | Per-pixel latest timestamp, usually exponentially decayed | Fast features, optical flow, corners |
| Voxel grid | Events binned in $(x,y,t)$ with interpolation | Deep learning with temporal detail |
| Event-by-event processing | Update state per event | Lowest-latency tracking |
| Graph/point set | Events as a spatio-temporal point cloud | Graph neural networks |
| Spike trains | Native spikes for spiking neural networks | Neuromorphic hardware |

Windowing choice matters. A fixed time window yields variable event counts, and a fixed count window yields variable duration. Fast motion with a long window smears edges.

#### Processing Example

```python
import numpy as np

EV_DTYPE = np.dtype([("x", "<u2"), ("y", "<u2"), ("p", "i1"), ("t", "<i8")])  # t in microseconds

def event_frame(ev, shape):
    """Signed accumulation: +1 for ON events, -1 for OFF events."""
    h, w = shape
    img = np.zeros((h, w), np.int32)
    np.add.at(img, (ev["y"], ev["x"]), np.where(ev["p"] > 0, 1, -1))
    return img

def time_surface(ev, shape, t_ref, tau_us=20_000):
    """Exponentially decayed latest-event timestamp per pixel."""
    h, w = shape
    last = np.full((h, w), -(10 ** 12), np.int64)
    np.maximum.at(last, (ev["y"], ev["x"]), ev["t"])   # order-independent latest timestamp
    ts = np.exp(-(t_ref - last).astype(np.float64) / tau_us)
    ts[last < 0] = 0.0
    return ts

def background_activity_filter(ev, shape, dt_us=2000):
    """Keep an event only if a neighboring pixel fired within dt_us (reference implementation)."""
    h, w = shape
    NEG = -(10 ** 12)
    last = np.full((h + 2, w + 2), NEG, np.int64)       # padded to avoid border checks
    keep = np.zeros(len(ev), bool)
    for i in range(len(ev)):
        x, y, t = int(ev["x"][i]) + 1, int(ev["y"][i]) + 1, int(ev["t"][i])
        last[y, x] = NEG                                 # exclude the pixel itself
        keep[i] = (t - last[y - 1:y + 2, x - 1:x + 2].max()) <= dt_us
        last[y, x] = t
    return ev[keep]
```

The Python loop is a reference only. Real-time systems implement filtering in C++, on an FPGA, or on the sensor itself, since many devices offer hardware noise and refractory-period filters.

#### Noise and Artifacts

| Issue | Cause | Mitigation |
| --- | --- | --- |
| Background activity | Shot noise and leakage, worse in low light and at high temperature | Spatiotemporal filter, bias tuning |
| Hot pixels | Pixels firing continuously | Mask list from dark capture |
| Flicker | Mains-powered lighting (100/120 Hz) modulates intensity | Frequency notch filters, avoid or filter such scenes |
| Event rate saturation | Very high scene activity exceeds the readout capacity | Region-of-interest, rate limiting, bias adjustment |
| Contrast threshold mismatch | Pixel-to-pixel variation | Calibration, robust algorithms |
| No absolute brightness | Differential sensing | Hybrid frame+event sensors, or image reconstruction from events |

#### Algorithms and Applications

- **Optical flow and motion estimation:** local plane fitting on time surfaces, or contrast maximization. Contrast maximization warps events by a candidate motion model and selects the model that maximizes the sharpness (for example, variance) of the warped event image.
- **High-speed tracking and visual odometry:** low-latency feature tracking, event-based SLAM, often fused with an IMU and frames.
- **Image reconstruction:** learned reconstruction produces high-frame-rate, high-dynamic-range video from events.
- **Obstacle avoidance:** fast-moving object detection with latency in the sub-millisecond to millisecond range [Inference: end-to-end latency depends on the full processing stack].
- **Low-power wake-up and monitoring:** activity-triggered processing.
- **Stereo and depth:** two event cameras with temporal coincidence matching, or event+frame fusion.

#### Calibration and Synchronization

Intrinsic calibration uses blinking patterns (for example, flashing LED grids or screens displaying flickering checkerboards) or reconstructed images. Hybrid sensors with a frame channel can use standard checkerboard calibration on the frames. Event-to-frame-camera extrinsics and timing alignment are best done with hardware synchronization: many event cameras provide trigger-in and trigger-out lines that insert timestamped sync events into the stream.

### Part 6: Thermal Cameras

#### Radiometric Physics

Every object above absolute zero emits electromagnetic radiation. Key laws:

$$M_\lambda(T)=\frac{2\pi hc^2}{\lambda^5}\,\frac{1}{e^{hc/(\lambda kT)}-1}\quad\text{(Planck)}$$



$$\lambda_{max}=\frac{b}{T},\ \ b\approx2898\ \mu\text{m·K}\quad\text{(Wien)},\qquad M=\varepsilon\,\sigma\,T^4,\ \ \sigma=5.67\times10^{-8}\ \text{W m}^{-2}\text{K}^{-4}\quad\text{(Stefan-Boltzmann)}$$

At 300 K, $\lambda_{max}\approx9.7$ µm, in the 8-14 µm LWIR atmospheric window, which is why uncooled LWIR cameras suit ambient-temperature scenes. The total exitance changes by about $4\,dT/T\approx1.3\%$ per kelvin at 300 K.

#### Sensor Technologies

| Type | Detector | Band | Characteristics |
| --- | --- | --- | --- |
| Uncooled microbolometer | VOx or amorphous silicon resistive array | LWIR (8-14 µm) | No cryocooler, low cost and power, thermal time constant of several ms, NETD typically about 30-60 mK |
| Cooled photon detector | InSb, MCT (HgCdTe), quantum-well | MWIR (3-5 µm) or LWIR | Very high sensitivity and frame rate, cryocooler required, high cost, mostly specialized use |

Typical uncooled formats: 80×60, 160×120, 320×240, 640×512, with pixel pitches of 12-17 µm. Many low-rate variants (about 9 Hz) exist because of export-control categories, while faster variants (30-60 Hz) may be subject to licensing in some jurisdictions. Verify applicable regulations for the target market.

Optics: LWIR lenses use germanium or chalcalogenide materials, are fast (low f-number), and cost far more than visible lenses. Ordinary glass and most plastics are opaque to LWIR, so a thermal camera cannot see through a car windshield or a glass window and instead sees the glass surface temperature and reflections.

#### Radiometric Measurement

A radiometric camera estimates object temperature, but the signal includes emitted, reflected, and atmospheric contributions:

$$W_{tot}=\varepsilon\,\tau\,W_{obj}+(1-\varepsilon)\,\tau\,W_{refl}+(1-\tau)\,W_{atm}$$

Here $\varepsilon$ is the surface emissivity, $\tau$ the atmospheric transmittance, and $W_{refl}$ and $W_{atm}$ the signals corresponding to the reflected apparent temperature and the atmosphere. Because the three coefficients sum to one, offsets are preserved when the same calibration function converts temperature to signal.

**Example**

A polished metal part at 80 °C (353.15 K) with $\varepsilon=0.1$, in surroundings at 20 °C (293.15 K), $\tau=1$. Using a broadband $T^4$ approximation for illustration:

$$W_{tot}\propto0.1\,(353.15^4)+0.9\,(293.15^4)\approx0.1(1.555\times10^{10})+0.9(7.385\times10^{9})\approx8.20\times10^{9}$$



$$T_{apparent}=\left(8.20\times10^{9}\right)^{1/4}\approx300.9\ \text{K}\approx27.8^\circ\text{C}$$

**Output**

- With the camera set to $\varepsilon=1$, the 80 °C polished metal reads about 28 °C, an error of over 50 K. Real cameras use band-limited responses, so exact numbers differ, but the effect is large.
- Low-emissivity (shiny) surfaces mostly reflect the environment. Reading their temperature requires a known emissivity, high-emissivity tape or paint, or a different measurement method.

Typical emissivities [vary with surface condition, wavelength, and angle]: human skin about 0.98, water about 0.96, painted surfaces about 0.9, oxidized metals moderate, polished metals about 0.05-0.1.

```python
import numpy as np

def planck_signal(T_k, R, B, F, O):
    """FLIR-style calibration: S = R/(exp(B/T) - F) + O (constant naming varies by vendor)."""
    return R / (np.exp(B / T_k) - F) + O

def signal_to_temp(S, R, B, F, O):
    return B / np.log(R / (S - O) + F)

def corrected_temp_c(raw, eps, tau, t_refl_k, t_atm_k, cal):
    """Remove reflected and atmospheric contributions, then convert to Celsius."""
    s_refl = planck_signal(t_refl_k, *cal)
    s_atm = planck_signal(t_atm_k, *cal)
    s_obj = (raw - (1 - eps) * tau * s_refl - (1 - tau) * s_atm) / (eps * tau)
    return signal_to_temp(s_obj, *cal) - 273.15

def linear_raw_to_celsius(raw, scale=0.01):
    """For devices that output linear temperature counts (for example, 0.01 K per count). Check the datasheet."""
    return raw.astype(np.float32) * scale - 273.15
```

#### Non-Uniformity Correction and Drift

Microbolometer pixels have individual offset and gain variations that drift as the camera body temperature changes. The camera periodically performs flat-field correction (FFC) using an internal shutter, which briefly freezes the image (commonly on the order of a fraction of a second). Shutterless designs use model-based correction. Plan for FFC events in control loops, and stabilize or compensate camera body temperature for radiometric accuracy.

#### Image Processing

Raw thermal data (for example, 14-bit) has a large dynamic range, while the scene content of interest often occupies a narrow band. Automatic gain control (AGC) maps raw values to 8-bit display. Common approaches include linear stretch, histogram equalization, and plateau-limited equalization. For perception pipelines, normalize consistently, or train models on raw or calibrated temperature rather than AGC output whose mapping changes with scene content.

#### Thermal Calibration

Intrinsic calibration needs a target with thermal contrast, such as a heated pattern, a checkerboard whose squares differ in emissivity or temperature, or an active grid of heated or LED markers. Standard checkerboards printed on paper show no contrast unless heated or lit appropriately. Extrinsic calibration to an RGB camera uses a common target visible to both modalities.

#### Applications and Limits

| Application | Why Thermal |
| --- | --- |
| Night and low-visibility navigation | Independent of visible light |
| Person and animal detection | Warm bodies contrast with background |
| Smoke and dust penetration | Longer wavelength scatters less than visible light [Inference: degree depends on particle size and density] |
| Industrial inspection | Overheating components, insulation faults, leaks |
| Fire detection and search and rescue | Hot-spot detection |
| Process monitoring | Non-contact temperature measurement |

| Limitation | Detail |
| --- | --- |
| Low resolution | Typically 160×120 to 640×512 |
| Little texture | Weak features for classic SLAM in thermally uniform scenes |
| Glass opacity | Windows and many transparent materials block LWIR |
| Thermal crossover | Contrast between objects can vanish at certain times of day |
| Rain/fog | Water absorbs and scatters LWIR; performance degrades in heavy conditions |
| Cost and regulation | Higher cost, export controls for some variants |

#### Thermal-Visible Fusion

| Level | Method | Notes |
| --- | --- | --- |
| Pixel-level | Registered overlay or blending | Needs accurate alignment; parallax depends on depth |
| Feature-level | Concatenate or cross-attend features from separate networks | Common in detection |
| Decision-level | Combine detections or tracks | Robust to registration error |

Registration by a single homography is exact only for a planar scene or distant objects. Use depth or stereo information for close-range scenes with significant parallax.

### Part 7: Comparative Analysis

#### Quantitative Comparison

| Attribute | Monocular | Stereo | RGBD (active) | Event | Thermal (uncooled) |
| --- | --- | --- | --- | --- | --- |
| Typical resolution | 1-12+ MP | 1-5 MP per camera | Depth 0.3-1 MP, color 2+ MP | 0.3-1 MP | 0.005-0.3 MP |
| Temporal behavior | 30-120+ fps | 30-90 fps typical | 15-90 fps | Microsecond timestamps | 9-60 Hz |
| Depth output | None | Dense, passive | Dense, active | None | None |
| Typical working depth range | N/A | Tens of meters (baseline-dependent) | Roughly 0.2-5 m (device-dependent) | N/A | N/A |
| Dynamic range | 60-70 dB (HDR higher) | Same as monocular | Limited by active channel | Often >120 dB | Scene temperature range |
| Works in darkness | No | No | Depth yes, color no | Limited by sensor noise | Yes |
| Works in direct sunlight | Yes | Yes | Often degraded | Yes | Yes |
| Relative power/cost | Low | Low to medium | Medium | Medium to high | Medium to high |

These ranges are typical product-class figures, not guarantees.

#### Task-Oriented Selection

| Task | Recommended | Rationale |
| --- | --- | --- |
| Indoor mobile manipulation, close range | RGBD (active stereo or structured light) | Dense metric depth at short range |
| Outdoor navigation in sunlight | Passive stereo (long baseline) | Sunlight does not affect passive sensing |
| Low-cost or small platform | Monocular plus IMU or learned depth | Minimal hardware |
| High-speed or fast-rotation robots | Event (plus frame) or global-shutter high-fps | Latency and blur |
| High-contrast lighting (tunnels, sun/shade) | Event or HDR sensor | Dynamic range |
| Night, smoke, search and rescue | Thermal (plus visible) | Emission-based imaging |
| Equipment inspection | Radiometric thermal | Temperature measurement |
| Semantic scene understanding | Monocular RGB (high resolution) | Texture and color |
| Safety-critical obstacle detection | Redundant modalities | Failure-mode diversity |

#### Selection Flow

```mermaid
flowchart TD
    A["Define requirements: range, speed, lighting, environment"] --> B{"Need metric depth?"}
    B -- No --> C{"Fast motion or extreme dynamic range?"}
    C -- Yes --> D["Event camera, ideally with a frame camera and IMU"]
    C -- No --> E{"Dark, smoke, or temperature needed?"}
    E -- Yes --> F["Thermal camera, fused with RGB if possible"]
    E -- No --> G["Monocular RGB with IMU or learned depth for scale"]
    B -- Yes --> H{"Direct sunlight or range above about 5 m?"}
    H -- Yes --> I["Passive stereo, with baseline sized from the error budget"]
    H -- No --> J{"Range under about 5 m, textureless scene?"}
    J -- Yes --> K["RGBD: active stereo, structured light, or iToF"]
    J -- No --> L["Passive or active stereo"]
    I --> M["Add redundancy: second modality for degraded conditions"]
    K --> M
    L --> M
    D --> M
    F --> M
    G --> M
```

### Part 8: Multi-Camera System Integration

#### Time Synchronization

| Method | Accuracy | Notes |
| --- | --- | --- |
| Hardware trigger (shared GPIO/strobe) | Sub-microsecond to microseconds | Best for stereo and multi-camera rigs; all sensors expose together |
| PTP (IEEE 1588) over Ethernet | Microsecond-class on suitable hardware | Aligns clocks across networked sensors |
| Hardware timestamping at the sensor | Depends on the device | Preferable to arrival-time stamps |
| Software timestamps on arrival | Milliseconds with jitter | Last resort; includes transport and OS latency |

Stamp frames at the exposure midpoint, not at arrival or readout completion. For rolling shutters, record the line time. Event cameras can accept trigger pulses that appear as sync events in the stream, which allows alignment against frame cameras at event-timestamp resolution.

#### Extrinsic Calibration

Multi-camera and camera-IMU extrinsics and time offsets can be calibrated jointly with toolchains such as Kalibr, using an AprilGrid-style target and sufficiently exciting motion. Thermal and event cameras need targets that produce signal in their modality (heated patterns, blinking markers). Re-verify extrinsics after mechanical changes or major temperature swings.

#### ROS 2 Synchronized RGBD Subscriber

```python
import numpy as np
import rclpy
from rclpy.node import Node
from message_filters import Subscriber, ApproximateTimeSynchronizer
from sensor_msgs.msg import Image, CameraInfo
from cv_bridge import CvBridge


class RgbdSync(Node):
    def __init__(self):
        super().__init__("rgbd_sync")
        self.bridge = CvBridge()
        # Topic names depend on the camera driver; adjust to the actual driver output.
        self.rgb = Subscriber(self, Image, "/camera/color/image_raw")
        self.depth = Subscriber(self, Image, "/camera/aligned_depth_to_color/image_raw")
        self.info = Subscriber(self, CameraInfo, "/camera/color/camera_info")
        self.sync = ApproximateTimeSynchronizer(
            [self.rgb, self.depth, self.info], queue_size=10, slop=0.02)
        self.sync.registerCallback(self.on_frames)

    def on_frames(self, rgb_msg, depth_msg, info_msg):
        rgb = self.bridge.imgmsg_to_cv2(rgb_msg, "bgr8")
        depth = self.bridge.imgmsg_to_cv2(depth_msg, "passthrough")   # 16UC1 (mm) or 32FC1 (m)
        K = np.array(info_msg.k).reshape(3, 3)
        stamp = rgb_msg.header.stamp.sec + rgb_msg.header.stamp.nanosec * 1e-9
        self.get_logger().info(f"t={stamp:.3f} rgb={rgb.shape} depth={depth.shape} fx={K[0,0]:.1f}")


def main():
    rclpy.init()
    rclpy.spin(RgbdSync())
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

`ApproximateTimeSynchronizer` relies on header timestamps. If the driver stamps messages by arrival time, the slop window hides real misalignment rather than removing it.

#### Compute and Latency Budget

| Stage | Typical Cost Driver |
| --- | --- |
| Capture and transport | Resolution, frame rate, interface |
| Debayer, rectification, undistortion | Resolution; offload to ISP, GPU, or FPGA |
| Stereo matching | Disparity range and resolution; hardware accelerators are common in dedicated cameras |
| Learned depth/detection | Network size; GPU or NPU |
| Event processing | Event rate; scales with scene activity |
| Fusion and mapping | Point count, map size |

End-to-end latency is the sum of exposure, readout, transport, processing, and scheduling delays. For control loops, characterize it empirically.

### Part 9: Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Depth from stereo has systematic bias | Calibration drift or wrong baseline units | Recalibrate; verify $T$ units and rectification quality |
| Vertical disparity visible after rectification | Mechanical shift or poor calibration | Re-run stereo calibration; stiffen mount |
| RGBD depth holes on dark or shiny surfaces | Weak or specular return | Accept holes with confidence masks; change viewpoint; fuse with other sensing |
| ToF depth bends near corners | Multipath interference | Avoid corner-facing geometry; multi-frequency modes; filtering |
| Active depth fails outdoors | Sunlight NIR overpowers projector | Use passive stereo or dToF; shade; use narrow-band filters |
| Two RGBD cameras corrupt each other | Interference between projectors/modulation | Time or frequency multiplexing; hardware sync; angular separation |
| Visual odometry jumps or drifts | Rolling shutter skew, motion blur, low texture | Global shutter, shorter exposure, inertial fusion |
| Scale changes over a run (monocular) | Scale drift | Add IMU, wheel odometry, or loop closure |
| Event stream is flooded with events | Flicker lighting or high activity | Adjust biases, add frequency filter, region of interest |
| Event camera shows nothing | Static scene and static camera | Introduce motion; use a hybrid sensor with frames |
| Thermal temperature wrong on metal | Low emissivity and reflection | Apply high-emissivity coating or tape; set emissivity and reflected temperature |
| Thermal image freezes briefly | Flat-field correction | Schedule around FFC or use a shutterless model |
| Thermal drift over time | Camera body temperature change | Warm up, temperature-stabilize, recalibrate |
| Dropped frames over USB or Ethernet | Bandwidth, hub contention, CPU load | Reduce resolution, use dedicated controllers, check cable and link speed |

#### Redundancy and Safety Considerations

No single modality covers all failure conditions. Diverse sensing (for example, stereo plus thermal, or RGBD plus LiDAR) provides common-cause fault tolerance when the sensor failure mechanisms are independent. Treat camera-based perception as probabilistic: use confidence outputs, plausibility checks (such as depth-range limits and temporal consistency), and defined fallback behavior when sensing degrades. For safety functions, consult the applicable standards (for example, ISO 13849, IEC 61508, ISO 10218 for industrial robots) and a qualified assessor.

**Key Points**

- Metric depth from stereo follows $Z=fB/d$, and its error scales as $Z^2\Delta d/(fB)$, so baseline and focal length are the design levers for range accuracy.
- Monocular systems need an external scale source; IMU fusion, known-size targets, and range sensors are the standard remedies.
- Active depth (structured light, active stereo, ToF) trades ambient-light sensitivity and surface-dependent failures for dense short-range depth.
- Event cameras provide microsecond-class timing and very high dynamic range, but they output differential data that needs specialized representations and algorithms.
- Thermal imaging measures emitted radiation, and accurate temperature requires correct emissivity, reflected temperature, and atmospheric compensation.
- Hardware-triggered synchronization, rigid mounting, and periodic calibration verification matter as much as sensor choice.
- Combine modalities with different failure modes when the application is safety-relevant.

**Conclusion**

Camera selection for robotics is a systems decision that balances geometry, physics, compute, and environment. Monocular cameras supply dense appearance and semantics. Stereo and RGBD sensors add metric depth through triangulation or active illumination, with different range, lighting, and surface sensitivities. Event cameras address latency and dynamic-range limits of frame-based sensing, and thermal cameras extend perception to darkness and to temperature measurement. Robust systems pair accurate calibration and time synchronization with complementary sensing modes and explicit handling of each modality's failure conditions.

**Related Topics**

- Camera calibration theory: bundle adjustment, hand-eye and camera-IMU calibration
- Epipolar geometry, essential and fundamental matrices, and multi-view geometry
- Visual odometry and SLAM: feature-based, direct, and visual-inertial methods
- Learned stereo and monocular depth estimation: training data, domain shift, uncertainty
- LiDAR and radar sensing, and camera-LiDAR fusion
- Event-based vision: contrast maximization, event SLAM, spiking neural networks
- Thermal imaging: radiometric calibration, thermography standards, thermal-visible fusion
- Image signal processing: demosaicing, HDR, noise models, auto-exposure
- Time synchronization: PTP, hardware triggering, and sensor timestamping
- Camera interfaces and embedded vision pipelines: MIPI CSI-2, GMSL, GenICam
- Polarization and multispectral imaging for material and glare handling
- Perception safety and sensor redundancy architectures