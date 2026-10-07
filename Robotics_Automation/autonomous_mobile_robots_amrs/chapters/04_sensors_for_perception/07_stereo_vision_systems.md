## Stereo Vision Systems

### Overview

Stereo vision is a passive depth-sensing technique that estimates distance to objects by comparing two (or more) images of the same scene captured from slightly different viewpoints, mimicking binocular human vision. By finding corresponding points between the left and right images and measuring their pixel-coordinate displacement (disparity), a stereo system can triangulate the depth of every matched point, producing a dense depth map without emitting any signal into the environment.

For Autonomous Mobile Robots (AMRs), stereo cameras are a common perception sensor for obstacle detection, terrain analysis, and local 3D reconstruction, often complementing LiDAR by providing dense, textured, colorized depth information at a lower cost and power budget.

### Core Principle: Triangulation

Given two cameras with parallel optical axes separated by a baseline distance $b$, and a point $P$ in the world visible in both images, the depth $Z$ of that point is inversely proportional to its disparity $d$ (the difference in horizontal pixel position between the left and right image projections):

$$Z = \frac{f \cdot b}{d}$$

Where:

- $Z$ is depth (distance from the camera baseline to the point)
- $f$ is the focal length in pixels
- $b$ is the baseline (physical distance between the two camera centers)
- $d$ is the disparity in pixels ($x_{left} - x_{right}$)

**Key Points**

- Larger baseline $b$ improves depth accuracy at long range but reduces the minimum measurable distance and shrinks the overlapping field of view.
- Depth resolution degrades quadratically with distance: small disparity errors cause large depth errors far from the camera, since $Z \propto 1/d$.
- Disparity is only computable where texture exists; featureless surfaces (blank walls, glass) cannot be reliably matched.

### System Pipeline

```mermaid
flowchart LR
    A[Left Camera Image] --> C[Stereo Rectification]
    B[Right Camera Image] --> C
    C --> D[Stereo Matching / Correspondence]
    D --> E[Disparity Map]
    E --> F[Triangulation]
    F --> G[Depth Map / Point Cloud]
    G --> H[Downstream Perception:<br/>Obstacle Detection, SLAM, Terrain Mapping]
```

#### 1. Camera Calibration

Before rectification, both cameras must be individually and jointly calibrated:

- **Intrinsic calibration**: determines each camera's focal length, principal point, and lens distortion coefficients (typically via a checkerboard or ChArUco pattern, using a Zhang's method-style calibration routine, as implemented in OpenCV's `calibrateCamera`).
- **Extrinsic calibration**: determines the rotation $R$ and translation $t$ between the left and right camera coordinate frames, establishing the physical baseline and any angular misalignment.

#### 2. Stereo Rectification

Raw stereo image pairs are rarely perfectly aligned — the cameras may have slight rotational or vertical offsets. Rectification warps both images so that corresponding epipolar lines become horizontal and aligned on the same row. This reduces the correspondence search from a 2D problem to a 1D horizontal search, which is essential for real-time performance. OpenCV's `stereoRectify` and `initUndistortRectifyMap` are the standard tools for this step.

#### 3. Stereo Matching (Correspondence)

This is the computationally dominant stage: for each pixel in the left image, the algorithm searches along the corresponding row in the right image for the best-matching pixel, producing a disparity value.

**Common algorithms:**

| Method | Type | Characteristics |
| --- | --- | --- |
| Block Matching (BM) | Local | Fast, simple sum-of-absolute-differences (SAD) window matching; noisy in low-texture regions |
| Semi-Global Matching (SGM) | Semi-global | Aggregates matching costs along multiple directions; good accuracy/speed tradeoff; widely used on embedded AMR hardware |
| Graph Cuts / Belief Propagation | Global | High accuracy, computationally expensive; rarely real-time on embedded platforms |
| Deep learning (e.g., RAFT-Stereo, PSMNet-style architectures) | Learned | Higher accuracy on textureless/reflective surfaces; requires GPU/accelerator and training data; [Inference] generalization to unseen environments depends heavily on training distribution |

Semi-Global Matching remains the most common choice for onboard AMR stereo pipelines (e.g., via OpenCV's `StereoSGBM` or dedicated depth-camera SDKs) because it balances real-time throughput with reasonable disparity quality on standard embedded compute.

#### 4. Post-Processing

- **Disparity filtering**: median filtering, speckle removal, and left-right consistency checks discard unreliable matches.
- **Hole filling**: interpolates gaps in low-texture or occluded regions.
- **Point cloud generation**: reprojects the filtered disparity map into 3D coordinates using the calibrated intrinsics (`reprojectImageTo3D` in OpenCV).

### Hardware Considerations for AMRs

- **Baseline selection**: a wider baseline (e.g., 12–20 cm) suits longer-range outdoor navigation; a narrower baseline (e.g., 5–7 cm) suits close-range indoor manipulation and obstacle avoidance.
- **Global shutter vs. rolling shutter**: global shutter sensors are strongly preferred on moving platforms, since rolling shutter introduces motion-dependent geometric distortion that corrupts correspondence matching.
- **Synchronization**: the left and right sensors must be hardware-triggered simultaneously; even millisecond-level timing skew produces disparity errors during robot motion.
- **Onboard compute**: SGM-class algorithms can run on embedded GPUs (e.g., NVIDIA Jetson-class modules) or dedicated depth-processing ASICs found in commercial depth cameras; some platforms perform stereo matching in an FPGA or ASIC pipeline to offload the host CPU/GPU entirely.
- **Illumination dependency**: as a passive sensing method, stereo vision degrades in low light and in scenes with repetitive or low-texture patterns; some commercial stereo cameras add a fixed infrared texture projector to inject artificial texture onto otherwise featureless surfaces.

### Comparison to Other Depth Sensors

| Sensor | Depth Method | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Stereo Vision | Passive triangulation | Dense depth + color/texture, low power, no emitted interference, works with multiple units in same space | Fails on low-texture/low-light scenes, accuracy degrades with distance |
| LiDAR | Active time-of-flight (pulsed or phase-based) | High accuracy at range, texture-independent | Sparse point density (mechanical), higher cost/power, moving parts (mechanical variants) |
| Structured Light | Active pattern projection | High accuracy at close range | Fails outdoors in sunlight, limited range |
| Time-of-Flight (ToF) Camera | Active phase-shift | Dense depth, compact | Lower resolution, susceptible to multi-path interference |

### Example: Depth Computation

Given a stereo pair with focal length $f = 700$ px, baseline $b = 0.12$ m, and a measured disparity $d = 35$ px for a detected obstacle:

$$Z = \frac{700 \times 0.12}{35} = 2.4 \text{ m}$$

This computed depth would then be fused into the AMR's occupancy grid or costmap for local obstacle avoidance.

### Sample Pipeline Snippet (OpenCV, Python)

```python
import cv2
import numpy as np

# Load rectified stereo pair
left_img = cv2.imread('left_rectified.png', cv2.IMREAD_GRAYSCALE)
right_img = cv2.imread('right_rectified.png', cv2.IMREAD_GRAYSCALE)

# Configure Semi-Global Block Matching
stereo = cv2.StereoSGBM_create(
    minDisparity=0,
    numDisparities=128,      # must be divisible by 16
    blockSize=5,
    P1=8 * 3 * 5**2,
    P2=32 * 3 * 5**2,
    disp12MaxDiff=1,
    uniquenessRatio=10,
    speckleWindowSize=100,
    speckleRange=32
)

disparity = stereo.compute(left_img, right_img).astype(np.float32) / 16.0

# Reproject to 3D using calibration matrix Q (from stereoRectify)
# points_3d = cv2.reprojectImageTo3D(disparity, Q)
```

**Note**: exact parameter tuning (`numDisparities`, `blockSize`, penalty terms `P1`/`P2`) is scene- and hardware-dependent; behavior may vary across lighting conditions and texture density.

### Common Failure Modes

- **Textureless surfaces**: plain walls, floors, and skies yield ambiguous or noisy disparity.
- **Repetitive patterns**: tiled floors or fences can cause aliased, incorrect matches.
- **Specular reflections and transparency**: glass and mirrors violate the Lambertian reflectance assumption underlying most matching cost functions.
- **Occlusions**: points visible in one camera but not the other create disparity holes near depth discontinuities.
- **Calibration drift**: mechanical vibration or thermal expansion on a moving AMR can shift the baseline/rotation over time, degrading rectification accuracy; periodic recalibration or online self-calibration routines are often used to mitigate this. [Inference] The degree of drift is platform- and mounting-dependent.

**Related Topics**

- Structured light depth sensing
- Time-of-flight (ToF) cameras
- Visual SLAM using stereo camera input
- Sensor fusion: stereo vision with LiDAR/IMU
- Epipolar geometry and camera calibration techniques
- Semi-Global Matching (SGM) algorithm internals
- Deep learning-based stereo matching (e.g., RAFT-Stereo)
- Costmap and occupancy grid construction from depth data