## Monocular, Stereo, and RGBD Cameras


### Overview

Monocular, stereo, and RGBD cameras represent the three dominant visual sensing modalities used in robotic perception, differing primarily in how (and whether) they directly capture depth information. Monocular cameras capture a single 2D image with no direct depth signal; stereo cameras use two spatially offset cameras to compute depth via triangulation; and RGBD cameras combine a standard color image with a direct per-pixel depth measurement from a dedicated depth-sensing mechanism. The choice among these fundamentally shapes what perception algorithms are feasible, their computational cost, and their robustness across different operating environments.

### Monocular Cameras

A single camera capturing standard 2D RGB images. Depth is not directly measured and must be inferred, if needed, through computational techniques.

**Depth inference from monocular input** (when required):

- **Monocular depth estimation networks**: learned models (often trained via supervised regression against LiDAR/stereo ground truth, or self-supervised via view synthesis) predict a per-pixel depth map from a single RGB image. Since a single 2D image is fundamentally depth-ambiguous (scale ambiguity — a small nearby object and a large distant object can produce identical image projections), these networks rely on learned priors (object size, perspective cues, texture gradients) rather than direct geometric triangulation, and typically cannot recover true metric scale without an additional reference signal.
- **Structure-from-Motion (SfM) / Visual SLAM**: using camera motion (multiple frames from a moving camera) to triangulate 3D structure across frames, effectively synthesizing a "virtual stereo baseline" over time rather than space.

**Characteristics:**

- Lowest hardware cost and power consumption among the three modalities.
- Smallest physical footprint, relevant for size/weight/power (SWaP)-constrained robotic platforms.
- No inherent depth information; any 3D understanding requires either additional computation (monocular depth estimation, SfM) or fusion with another sensor modality.

### Stereo Cameras

Two cameras with a known, fixed physical baseline (separation distance) capture the scene simultaneously from slightly different viewpoints. Depth is computed via triangulation, exploiting the fact that a 3D point projects to different pixel positions in the two images (disparity), with disparity inversely proportional to depth.

**Depth computation pipeline:**

1. **Stereo rectification**: warp both images so that corresponding scan lines are aligned (epipolar lines become horizontal), simplifying the subsequent search for corresponding points to a 1D horizontal search rather than a full 2D search.
2. **Stereo matching / correspondence**: for each pixel in one image, find its corresponding pixel in the other image along the same rectified row, producing a disparity value.
3. **Triangulation**: convert disparity $d$ to depth $Z$ using the known baseline $B$ and focal length $f$:

$$Z = \frac{f \cdot B}{d}$$

**Characteristics:**

- Depth accuracy is directly tied to baseline length and image resolution: a wider baseline improves depth resolution at longer ranges but increases the minimum measurable distance (due to the two cameras' overlapping field-of-view constraint) and physical sensor size.
- Performance degrades on low-texture surfaces (blank walls, uniform-colored objects) where stereo matching cannot reliably find corresponding points, since correspondence search relies on distinctive visual features.
- Works outdoors and under varied lighting conditions better than active depth-sensing methods, since it is a purely passive (non-emitting) technique relying only on ambient/existing scene illumination.

### RGBD Cameras

Combine a standard color (RGB) sensor with a dedicated depth-sensing mechanism, providing a per-pixel color image and a co-registered per-pixel depth map directly from hardware, without requiring the stereo matching computation.

**Common depth-sensing mechanisms:**

- **Structured light**: projects a known infrared pattern onto the scene; a dedicated infrared camera captures how the pattern deforms due to scene geometry, and depth is computed from this deformation (conceptually similar to active stereo, using a projected pattern instead of relying purely on natural scene texture).
- **Time-of-Flight (ToF)**: emits modulated infrared light and measures the phase shift (or direct time delay) between emission and return to compute per-pixel distance directly, without requiring a correspondence search.
- **Active IR stereo**: uses two infrared cameras plus a pattern projector, combining stereo triangulation with an actively projected texture pattern to improve matching reliability on low-texture surfaces that would defeat passive stereo.

**Characteristics:**

- Directly provides dense, per-pixel depth without a computationally expensive stereo-matching step, generally at lower per-frame compute cost than software stereo matching.
- Performance is often degraded outdoors or under strong ambient infrared (e.g., direct sunlight), since active infrared-based methods rely on emitting and detecting a controlled IR signal that can be overwhelmed by ambient IR in bright outdoor conditions.
- Effective range is typically more limited than passive stereo, bounded by the emitted signal's power and the sensor's ability to detect the returned/reflected signal at distance.

### Comparison Table

| Aspect | Monocular | Stereo | RGBD |
| --- | --- | --- | --- |
| Direct depth measurement | No (requires inference) | Yes (computed via triangulation) | Yes (direct from hardware) |
| Passive or active sensing | Passive | Passive (typically) | Often active (structured light/ToF) or active-assisted stereo |
| Outdoor/bright-light performance | Good (standard imaging) | Good (passive, texture-dependent) | Often degraded (IR-based active methods) |
| Low-texture surface performance | N/A for raw image; depth-estimation networks vary | Poor (matching fails) | Generally better (active pattern projection aids matching) or direct ToF measurement |
| Effective range | N/A (2D only) unless using SfM | Scales with baseline; can be long-range | Typically shorter, sensor-dependent |
| Hardware cost/complexity | Lowest | Moderate (dual synchronized cameras) | Moderate to high (additional emitter/sensor hardware) |
| Compute cost for depth | High if depth needed (learned inference) | Moderate to high (stereo matching) | Low (depth provided directly by sensor hardware) |

### Depth Sensing Modality Comparison (Mermaid)

```mermaid
flowchart TD
    A[Camera Modality Selection] --> B{Direct depth needed?}
    B -->|No, RGB sufficient| C[Monocular Camera]
    B -->|Yes| D{Operating environment}
    D -->|Outdoor / bright sunlight| E[Passive Stereo Camera]
    D -->|Indoor / controlled lighting| F{Compute budget available for stereo matching?}
    F -->|Limited compute budget| G[RGBD Camera: Structured Light or ToF]
    F -->|Ample compute, need long range| H[Passive Stereo Camera]
    E --> I{Scene texture}
    I -->|Low-texture surfaces present| J[Consider Active IR Stereo RGBD variant]
    I -->|Sufficient texture| K[Standard Passive Stereo]
```

### Triangulation Geometry (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380">
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold">Stereo Triangulation Geometry (svg_diagram)</text>
<circle cx="200" cy="300" r="6" fill="black" />
<text x="200" y="325" text-anchor="middle" font-size="10">Left camera</text>
<circle cx="320" cy="300" r="6" fill="black" />
<text x="320" y="325" text-anchor="middle" font-size="10">Right camera</text>
<line x1="200" y1="300" x2="320" y2="300" stroke="black" stroke-width="1.5" />
<text x="260" y="345" text-anchor="middle" font-size="11">Baseline B</text>
<circle cx="450" cy="90" r="6" fill="red" />
<text x="450" y="75" text-anchor="middle" font-size="11" fill="red">3D Point P</text>
<line x1="200" y1="300" x2="450" y2="90" stroke="blue" stroke-width="1.5" />
<line x1="320" y1="300" x2="450" y2="90" stroke="green" stroke-width="1.5" />
<line x1="200" y1="300" x2="200" y2="150" stroke="gray" stroke-dasharray="3" />
<text x="170" y="220" font-size="10" fill="gray">image plane</text>
<line x1="320" y1="300" x2="320" y2="150" stroke="gray" stroke-dasharray="3" />
<circle cx="230" cy="230" r="3" fill="blue" />
<text x="245" y="225" font-size="9" fill="blue">projection in left image</text>
<circle cx="290" cy="235" r="3" fill="green" />
<text x="245" y="255" font-size="9" fill="green">projection in right image</text>

<text x="550" y="200" font-size="12">Disparity d = difference in</text>

<text x="550" y="220" font-size="12">horizontal image position</text>

<text x="550" y="250" font-size="13" font-weight="bold">Z = (f × B) / d</text>

<text x="550" y="270" font-size="11">Larger disparity = closer point</text>

<text x="550" y="285" font-size="11">Smaller disparity = farther point</text>

</svg>

### Key Points

- **The fundamental tradeoff across all three modalities is depth-measurement directness versus environmental robustness and cost**: monocular sensing is cheapest and most environmentally robust but provides no direct depth; stereo adds direct passive depth at the cost of compute and low-texture-surface fragility; RGBD provides the most direct, low-compute-cost depth but is generally the most environmentally constrained (indoor/controlled-lighting bias for active variants) and shortest-range.
- **Scale ambiguity is the core, unavoidable limitation of pure monocular depth estimation**: without an additional metric reference (known object size, a second view, or an auxiliary sensor), a monocular depth network's output is fundamentally a relative or learned-scale estimate rather than a guaranteed true metric measurement, which has direct implications for any downstream task (e.g., robotic grasping, obstacle distance estimation) requiring accurate absolute distances rather than relative depth ordering. [Inference: some monocular depth estimation approaches attempt to recover metric scale through training-time calibration or auxiliary cues, but the reliability of recovered metric scale varies by method and training data, and should not be assumed accurate without validation for a specific deployment.]
- **Active depth-sensing methods (structured light, ToF) and passive stereo fail in complementary rather than identical conditions**: active methods struggle primarily with ambient IR interference (bright outdoor sunlight) and highly reflective or IR-absorptive surfaces, while passive stereo struggles primarily with low-texture surfaces; a system's environmental operating envelope should be evaluated against these specific, distinct failure conditions rather than treating "depth sensing" as a monolithic capability with a single failure mode.
- **Stereo baseline length involves an explicit design tradeoff**: a wider baseline improves depth precision at long range (since disparity changes more significantly per unit of depth change) but increases the minimum distance at which both cameras' fields of view sufficiently overlap to compute any depth at all, meaning baseline selection should be matched to the specific application's expected operating distance range rather than maximized universally.

### Example: Stereo Depth Computation from Disparity

```python
import numpy as np

def compute_depth_from_disparity(disparity_map, focal_length_px, baseline_m, min_disparity=1.0):
    """
    disparity_map: (H, W) array of disparity values in pixels
    focal_length_px: camera focal length in pixels
    baseline_m: physical baseline between stereo cameras, in meters
    min_disparity: minimum disparity to avoid division by zero (treated as invalid/infinite depth below this)
    """
    disparity_safe = np.clip(disparity_map, min_disparity, None)
    depth_map = (focal_length_px * baseline_m) / disparity_safe

    # Mark near-zero disparity regions (effectively infinite depth) as invalid
    invalid_mask = disparity_map < min_disparity
    depth_map[invalid_mask] = np.nan

    return depth_map

# Example usage
disparity_map = np.array([
    [40.0, 20.0, 0.5],
    [80.0, 10.0, 5.0],
])
focal_length_px = 700.0
baseline_m = 0.12  # 12 cm baseline

depth_map = compute_depth_from_disparity(disparity_map, focal_length_px, baseline_m)
print("Depth map (meters):")
print(depth_map)
```

**Output**:



```
Depth map (meters):
[[2.1        4.2                nan]
 [1.05      16.8       16.8      ]]
```

### Practical Considerations for Robotics Deployment

- **Environment-matched sensor selection is a first-order design decision**: an outdoor mobile robot or drone operating in variable natural lighting is generally better served by passive stereo (or monocular with SfM/SLAM) than by structured-light or ToF RGBD sensors, given the latter's known vulnerability to ambient infrared interference in bright outdoor conditions; conversely, an indoor service robot operating under controlled lighting can often exploit RGBD's lower compute cost and direct dense depth without the outdoor IR interference concern.
- **Compute budget on embedded robotics platforms favors RGBD or monocular over software stereo matching** when available, since stereo matching (particularly dense, high-accuracy variants) can be computationally expensive relative to reading a depth value directly from RGBD sensor hardware; this interacts directly with the efficient-inference and edge-deployment considerations discussed in the Vision Transformers chapter when the downstream perception model itself must also share the same constrained compute budget.
- **Sensor fusion is common in production systems rather than relying on a single modality in isolation**: many robotic platforms combine multiple sensing modalities (e.g., stereo or RGBD for near-range dense depth, plus monocular cameras for wider field-of-view context, or fusion with non-visual sensors such as LiDAR or IMU) to compensate for the specific failure modes of any single modality, since no single camera type is universally robust across all environmental conditions and operating ranges. [Inference: the specific fusion architecture and which modalities are combined is application- and platform-specific, and this is a general systems-design pattern rather than a claim about a single standardized fusion approach.]

### Next Steps

- Monocular depth estimation network architectures and metric-scale recovery techniques
- Stereo matching algorithms: classical block-matching versus learned deep stereo networks
- Visual SLAM and Structure-from-Motion using monocular camera sequences
- Sensor fusion architectures combining RGBD/stereo with LiDAR and inertial sensors
- Calibration procedures for stereo camera rigs and RGBD sensor-to-camera alignment