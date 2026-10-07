## RGB and RGB-D Cameras


### Overview

Cameras provide dense visual information for Autonomous Mobile Robots (AMRs), capturing rich texture, color, and semantic content that geometric-only sensors (LiDAR, ultrasonic) cannot directly provide. RGB cameras capture standard color imagery, while RGB-D cameras additionally provide per-pixel depth, enabling direct 3D perception from a single sensor. This section covers camera operating principles, the major depth-sensing technologies underlying RGB-D cameras, and their characteristic strengths and limitations relative to the other exteroceptive sensors covered in this chapter.

### RGB Camera Fundamentals

**Key Points**

- A standard RGB camera captures light through a lens onto an **image sensor** (predominantly CMOS in modern designs), with a **Bayer color filter array** (or similar pattern) overlaid on the sensor to enable per-pixel color capture from an inherently monochromatic sensing element, followed by **demosaicing** (interpolation) to reconstruct a full-color image.
- Key parameters include **resolution** (pixel count), **frame rate**, **field of view** (determined by lens focal length and sensor size), **dynamic range** (ability to capture detail across both bright and dark regions of a scene simultaneously), and **low-light sensitivity**.
- Unlike LiDAR/ultrasonic sensors, a standard monocular RGB camera provides **no direct depth information** — a single 2D image is fundamentally a projection of the 3D world onto a 2D plane, with depth ambiguity inherent to any single viewpoint, motivating the additional depth-sensing approaches (RGB-D, described below) or multi-view/motion-based depth-recovery techniques (stereo vision, visual SLAM) used when 3D geometric information is required from camera data alone.
- Despite lacking direct depth, RGB cameras provide uniquely valuable **semantic and appearance information** unavailable from geometric-only sensors — object classification, text/sign reading, color-based sorting, and visual feature matching for place recognition all fundamentally depend on RGB (or grayscale intensity) image content.

### RGB-D Depth-Sensing Technologies

**Stereo Vision**

- **Key Points**: uses two (or more) cameras with a known, fixed baseline separation, computing depth via **triangulation** from the disparity (pixel offset) between corresponding features seen in each camera's image — analogous in principle to human binocular depth perception. Depth accuracy is fundamentally dependent on baseline distance (wider baseline improves depth precision, particularly at longer range, at the cost of a physically larger sensor housing) and on the presence of sufficient visual texture in the scene to reliably match corresponding points between the two images — depth estimation fails or becomes unreliable in low-texture regions (e.g., a plain, uniformly-colored wall) where no distinguishable features exist to match.

**Structured Light**

- **Key Points**: projects a known pattern (commonly an infrared dot pattern or grid) onto the scene and observes the pattern's distortion, as captured by an IR camera, to infer depth via the geometric relationship between the known projected pattern and its observed deformation. Performs well indoors under controlled lighting but is vulnerable to **interference from bright ambient light** (particularly direct sunlight, which can overwhelm the comparatively faint projected IR pattern), making structured-light RGB-D cameras generally better suited to indoor than outdoor AMR deployment.

**Time-of-Flight (ToF) RGB-D**

- **Key Points**: extends the ToF ranging principle (already introduced for LiDAR) to a full 2D array of sensing elements, each independently measuring depth via light travel time or phase shift, producing a complete depth image in a single capture without requiring the pattern-matching or triangulation computation of the stereo/structured-light approaches. Offers generally good performance across a range of scene textures (not dependent on visual feature richness, unlike stereo) but can suffer from **multi-path interference** (light bouncing off multiple surfaces before returning, corrupting the depth measurement, particularly problematic in corners or near reflective/specular surfaces) and, like structured light, faces reduced performance under strong ambient IR interference (sunlight).

### Depth-Sensing Technology Comparison Table

| Property | Stereo vision | Structured light | Time-of-Flight (ToF) |
| --- | --- | --- | --- |
| Depth computation | Disparity/triangulation between two views | Pattern distortion analysis | Direct per-pixel time/phase measurement |
| Requires scene texture | Yes (fails on plain surfaces) | No (uses its own projected pattern) | No |
| Outdoor/sunlight performance | Generally better (relies on ambient RGB) | Poor (IR pattern washed out) | Poor–moderate (IR-based) |
| Typical effective range | Short–long (baseline-dependent) | Short–moderate | Short–moderate |
| Susceptibility to multi-path/reflective surfaces | Lower | Moderate | Higher |
| Relative cost/complexity | Moderate (two cameras + processing) | Moderate (projector + IR camera) | Moderate–higher (specialized sensor array) |

### System Diagram: RGB-D Sensing Approaches

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">RGB-D Depth Sensing Approaches (svg_diagram)</text>


<text x="115" y="55" text-anchor="middle" font-size="12" font-weight="bold">Stereo</text>

<circle cx="90" cy="100" r="10" fill="`#1f6feb`" />

<circle cx="140" cy="100" r="10" fill="`#1f6feb`" />

<path d="M90,100 L230,220" stroke="`#1f6feb`" stroke-width="1.5" stroke-dasharray="3,2" />

<path d="M140,100 L230,220" stroke="`#1f6feb`" stroke-width="1.5" stroke-dasharray="3,2" />

<circle cx="230" cy="220" r="8" fill="#333" />

<text x="115" y="130" text-anchor="middle" font-size="10">Baseline</text>



<text x="350" y="55" text-anchor="middle" font-size="12" font-weight="bold">Structured Light</text>

<circle cx="320" cy="100" r="10" fill="`#e05d44`" />

<text x="320" y="85" text-anchor="middle" font-size="9">Projector</text>

<circle cx="380" cy="100" r="10" fill="`#e05d44`" />

<text x="380" y="85" text-anchor="middle" font-size="9">IR cam</text>

<path d="M320,100 L360,220 L400,100" fill="none" stroke="`#e05d44`" stroke-width="1.5" stroke-dasharray="3,2" />

<rect x="345" y="215" width="30" height="10" fill="#333" />



<text x="580" y="55" text-anchor="middle" font-size="12" font-weight="bold">Time-of-Flight</text>

<circle cx="580" cy="100" r="12" fill="#0a9" />

<text x="580" y="85" text-anchor="middle" font-size="9">ToF sensor array</text>

<path d="M580,100 L560,220" stroke="#0a9" stroke-width="1.5" />

<path d="M580,100 L600,220" stroke="#0a9" stroke-width="1.5" />

<rect x="555" y="215" width="50" height="10" fill="#333" />

<text x="350" y="300" text-anchor="middle" font-size="11" fill="#555">Each approach trades scene-dependence, range, and ambient-light robustness differently</text>

</svg>

### Point Cloud Generation from RGB-D Data

**Key Points**

- Combining per-pixel depth with the camera's known **intrinsic parameters** (focal length, principal point, lens distortion coefficients — obtained via a camera calibration procedure) allows each depth pixel to be projected into a 3D point in the camera's coordinate frame, producing a colored 3D point cloud directly from a single RGB-D frame — a capability distinguishing RGB-D cameras from standard RGB cameras and providing dense, textured 3D data more directly than the sparser (though typically longer-range and more precise) point clouds from LiDAR.
- This direct RGB-D point cloud generation underlies many AMR applications combining geometric obstacle/mapping data with visual appearance in a single sensing modality — useful for tasks requiring both spatial and semantic understanding (e.g., identifying and localizing a specific object type for manipulation) without requiring separate sensor fusion between distinct RGB and depth-only sensors.

### Worked Example: Stereo Depth from Disparity

**Example**

Given: stereo camera baseline $b = 0.06\ \text{m}$ (60 mm), focal length $f = 700\ \text{pixels}$ (a representative calibrated value), measured disparity $D = 15\ \text{pixels}$ for a matched feature point between left and right images.

$$\text{Depth} = \frac{b \times f}{D} = \frac{0.06 \times 700}{15} = \frac{42}{15} = 2.8\ \text{m}$$

**Output**

The estimated depth to the matched feature is 2.8 meters — this inverse relationship between disparity and depth ($\text{Depth} \propto 1/D$) means depth precision degrades markedly at longer range for a fixed baseline (since a small disparity measurement error translates to a proportionally larger depth error as true depth increases), which is precisely why applications requiring accurate long-range stereo depth favor a wider physical baseline, at the cost of a bulkier sensor housing.

### RGB-D Processing Pipeline

```mermaid
flowchart TD
    A[RGB image capture] --> B[Depth sensing: stereo, structured light, or ToF]
    B --> C[Depth image, aligned to RGB frame]
    C --> D[Apply camera intrinsics: project depth pixels to 3D points]
    D --> E[Colored 3D point cloud output]
    E --> F[Downstream: obstacle detection, SLAM/visual odometry]
    E --> G[Downstream: object detection/recognition using RGB channel]
    A --> G
```

### Practical Implementation Notes

**Key Points**

- **Field of view and range trade-offs** vary substantially across RGB-D technologies and specific products — most RGB-D cameras have comparatively **short effective range** (often on the order of a few meters or less for reliable depth) relative to dedicated LiDAR, making them generally more suited to close-range manipulation, near-field obstacle detection, or indoor navigation than long-range outdoor sensing.
- **Calibration** (both intrinsic, for the camera's own lens/sensor characteristics, and extrinsic, for the camera's mounted position/orientation relative to the AMR chassis and other sensors) is essential for accurate 3D point-cloud generation and for correctly fusing camera-derived data with other sensors (LiDAR, IMU) in a shared reference frame — calibration drift over time (from mechanical shock, thermal cycling, or mounting loosening) is a practical maintenance consideration for camera-equipped AMRs.
- Cameras (RGB and RGB-D alike) are foundational to **visual SLAM** and **visual odometry** approaches (tracking visual features across frames to estimate camera/robot motion, complementing or in some designs substituting for LiDAR-based and wheel-encoder-based motion estimation), and to modern **learning-based perception** (object detection, semantic segmentation, obstacle classification) increasingly deployed on commercial AMR platforms alongside or in place of purely geometric obstacle-detection approaches.
- Environmental lighting variability (bright sunlight through windows, sudden lighting changes between warehouse zones, low-light conditions) is a practically significant challenge for camera-based perception generally, motivating deliberate consideration of lighting-robust algorithm design or sensor fusion with lighting-independent modalities (LiDAR, radar) for safety-critical detection tasks rather than relying on cameras alone in highly lighting-variable environments.

**Related Topics**

- Proprioceptive vs. exteroceptive sensing
- 2D and 3D LiDAR fundamentals
- Visual SLAM and visual odometry
- Sensor fusion and state estimation
- Camera intrinsic and extrinsic calibration
- Object detection and semantic perception for AMRs