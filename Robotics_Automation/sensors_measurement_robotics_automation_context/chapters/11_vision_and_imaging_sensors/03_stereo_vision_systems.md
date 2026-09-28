## Stereo Vision Systems

### Physical Principle: Binocular Disparity

A stereo vision system estimates depth (distance to scene points) by capturing the same scene from two horizontally offset cameras and measuring the resulting positional shift (disparity) of corresponding features between the two images—the same geometric principle underlying human binocular depth perception.

$$Z = \frac{f \cdot B}{d}$$

Where $Z$ is the depth (distance from the camera baseline to the scene point), $f$ is the camera's focal length (in pixels), $B$ is the baseline distance between the two camera centers, and $d$ is the measured disparity (the difference in horizontal pixel position of the same scene feature between the left and right images).

**Key Points**

- Depth resolution is inversely proportional to disparity, meaning near objects (large disparity) are resolved with much finer depth precision than distant objects (small disparity, approaching the sensor's minimum resolvable disparity of one pixel), producing a characteristic depth-accuracy falloff with increasing distance shared by essentially all stereo vision systems.
- Baseline distance $B$ directly trades off against effective operating range and depth precision: a wider baseline improves depth precision and extends useful range for distant objects but requires larger physical separation between the two cameras and increases the minimum distance at which the two cameras' fields of view sufficiently overlap to compute disparity at all.
- Because depth is derived purely from geometric triangulation using passive ambient or scene illumination (no dedicated illuminator or projected pattern required, in the base form of the technique), stereo vision can operate under normal ambient lighting conditions across large fields of view and extended range, distinguishing it from active depth-sensing approaches like structured light or time-of-flight.

### Correspondence Problem and Stereo Matching

The core computational challenge in stereo vision is the correspondence problem: identifying which pixel in the right image corresponds to the same physical scene point as a given pixel in the left image, from which disparity (and thus depth) is computed.

`(svg_diagram)` — Stereo camera baseline and triangulation geometry:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 220">
<title>Stereo Vision Triangulation Geometry (svg_diagram)</title>
<rect x="60" y="150" width="25" height="20" fill="#555" />
<text x="45" y="185" font-size="9" fill="#333">Left Camera</text>
<rect x="160" y="150" width="25" height="20" fill="#555" />
<text x="145" y="185" font-size="9" fill="#333">Right Camera</text>
<line x1="85" y1="160" x2="160" y2="160" stroke="#000" stroke-width="1" stroke-dasharray="2,2" />
<text x="95" y="145" font-size="9" fill="#333">Baseline B</text>
<circle cx="280" cy="60" r="6" fill="#b5651d" />
<text x="260" y="45" font-size="9" fill="#333">Scene point (depth Z)</text>
<line x1="72" y1="150" x2="280" y2="60" stroke="#4a7ba6" stroke-width="1.2" />
<line x1="172" y1="150" x2="280" y2="60" stroke="#4a7ba6" stroke-width="1.2" />
<line x1="72" y1="30" x2="72" y2="150" stroke="#999" stroke-width="1" stroke-dasharray="1,2" />
<text x="30" y="90" font-size="8" fill="#333">Z (depth)</text>
</svg>

**Key Points**

- Epipolar geometry constrains the search for a corresponding point to a single line (the epipolar line) in the other image rather than the full 2D image plane, substantially reducing the computational search space; camera rectification (a geometric image transformation applied using calibrated camera parameters) aligns the epipolar lines horizontally, so that correspondence search reduces to a simple 1D horizontal scan along matching image rows.
- Stereo matching algorithms range from simple block-matching approaches (comparing small image patches between left and right images to find the best-matching disparity via a similarity metric) to more computationally intensive semi-global and deep-learning-based matching methods that incorporate broader scene context and smoothness constraints to produce denser, more accurate, and more robust disparity maps, particularly in textureless or repetitive-pattern regions where simple block matching is prone to ambiguous or incorrect matches.
- Textureless surfaces (uniform color/brightness regions lacking distinguishing local features) are a fundamental challenge for passive stereo matching, since the correspondence problem becomes ill-posed when multiple candidate matches along the epipolar line appear equally plausible—a limitation that active stereo systems (below) specifically address.

### Active Stereo Vision

Some stereo systems incorporate a projected infrared pattern (a "structured" or pseudo-random dot pattern) onto the scene, providing artificial texture that improves correspondence matching reliability on otherwise textureless surfaces.

**Key Points**

- The projected pattern is typically in the infrared spectrum (invisible to the human eye and to standard visible-spectrum imaging, avoiding interference with any simultaneous visible-light imaging or human visual perception of the scene) and is captured by both stereo cameras (which are correspondingly infrared-sensitive) alongside or instead of any ambient visible-light texture.
- Active stereo substantially improves depth-map density and reliability on smooth, uniformly colored, or repetitively textured surfaces (common in many industrial parts and packaging) compared to passive stereo relying solely on ambient scene texture, at the cost of requiring an active illuminator (added power consumption, potential interference between multiple active stereo units operating in close proximity, and generally reduced outdoor performance where strong ambient infrared from sunlight can overwhelm the projected pattern).

```mermaid
flowchart LR
    A[Left Camera Image] --> C[Stereo Rectification]
    B[Right Camera Image] --> C
    C --> D[Epipolar-Constrained Correspondence Matching]
    D --> E[Disparity Map]
    E --> F[Depth Map: Z = f B / d]
    G[Optional IR Pattern Projector] -.->|Active Stereo| A
    G -.->|Active Stereo| B
```

### Calibration Requirements

**Key Points**

- Accurate stereo depth estimation fundamentally depends on precise intrinsic calibration (each camera's own focal length, principal point, and lens distortion parameters) and extrinsic calibration (the precise relative position and orientation between the two cameras, particularly the baseline distance and any small rotational misalignment), typically performed using a checkerboard or similar calibration target imaged from multiple angles.
- Mechanical stability of the stereo camera assembly over time and across temperature variation is important for maintaining calibration accuracy, since any physical shift in the relative camera positions (from thermal expansion, vibration, or mechanical shock) directly introduces depth measurement error unless the system is recalibrated.

### Comparison to Other Depth-Sensing Technologies

**Key Points**

- Compared to time-of-flight depth sensing, passive stereo vision generally achieves higher spatial resolution (limited primarily by camera pixel count rather than a typically coarser dedicated depth-sensor array) and can operate at longer range without the range-ambiguity considerations inherent to phase-based indirect ToF, but is more dependent on adequate ambient lighting and scene texture, and requires more intensive computation to derive depth from the raw stereo image pair compared to ToF's more direct depth-per-pixel measurement.
- Compared to structured-light depth sensing (which, in its typical single-projector-plus-single-camera form, projects a known pattern and observes its geometric distortion from a single camera viewpoint), active stereo vision uses the projected pattern purely as a texture aid for two-camera triangulation rather than as the primary geometric depth cue itself, generally offering better performance in bright ambient light (including outdoor sunlight) where a single-camera structured-light system's projected pattern can become difficult to distinguish from ambient illumination.
- [Inference] Stereo vision systems are generally favored in robotics applications requiring longer-range depth sensing, outdoor or variable-lighting operation, or high spatial resolution depth maps, while dedicated ToF or structured-light depth cameras are often favored for compact, shorter-range, indoor applications where their simpler per-pixel depth computation and typically lower computational burden are advantageous—though the specific optimal choice depends heavily on the particular application's range, lighting, and computational resource constraints.

### Application Context in Robotics & Automation

**Example**

An outdoor autonomous mobile robot uses a passive stereo vision system as its primary depth-sensing modality for navigation and obstacle detection, since the system's ability to operate reliably in direct sunlight (where active infrared-pattern-based depth sensors can be overwhelmed by ambient infrared) and its extended effective range compared to typical indoor-oriented depth cameras make it well suited to the outdoor operating environment. In a separate indoor application, a robotic bin-picking system uses an active stereo camera (with an integrated infrared pattern projector) to generate dense, reliable depth maps of a bin containing smooth, uniformly colored plastic parts that would otherwise present a textureless-surface challenge for passive stereo matching, enabling accurate individual part pose estimation for robotic grasp planning.

**Key Points**

- Standard applications: outdoor and long-range mobile robot navigation and obstacle avoidance, robotic bin-picking and part-pose estimation (particularly active stereo variants for textureless industrial parts), 3D scene reconstruction for robotic mapping, and any application requiring depth sensing across a wide range of ambient lighting conditions including bright outdoor sunlight.
- Multi-camera stereo configurations (more than two cameras, or combining stereo with additional visible-spectrum or thermal imaging) are used in some advanced robotic perception systems to extend field of view, improve robustness, or combine depth information with other sensing modalities within a unified perception pipeline.

**Related Topics**

- CCD Versus CMOS Sensor Architecture
- Time-of-Flight Proximity Sensors
- Depth Cameras and 3D Perception for Robotic Bin-Picking
- Camera Calibration for Robotic Vision
- Structured Light and Strobe Illumination Systems
- Mobile Robot Obstacle Avoidance Architectures