## Structured Light Depth Sensing

### Physical Principle

Structured light depth sensing projects a known pattern of light onto a scene and computes depth from the geometric distortion of that pattern as observed by a camera, exploiting triangulation between the projector and camera viewpoints in a manner conceptually related to the stereo vision triangulation principle but replacing one of the two cameras with an active projector of known, calibrated geometry.

$$Z = \frac{f \cdot B}{d}$$

Where $Z$ is depth, $f$ is the camera's focal length, $B$ is the baseline distance between the projector and camera, and $d$ is the observed pattern displacement (analogous to stereo disparity, but measured as the shift of the projected pattern's features rather than between two camera images).

**Key Points**

- Because the projector emits a precisely known pattern (rather than relying on ambient scene texture as passive stereo does), the correspondence problem is effectively solved by design: each projected pattern element has a known origin position, so the camera-observed distortion or displacement of that specific pattern element directly yields disparity without the ambiguous, texture-dependent correspondence search required in passive stereo matching.
- This design-based solution to the correspondence problem is the core structural advantage of structured light over passive stereo, particularly on smooth, uniformly colored, or repetitively textured surfaces where passive stereo matching struggles.

### Pattern Projection Approaches

**Single-Shot (Spatial Encoding) Patterns**

A single static pattern (commonly a pseudo-random dot pattern, or a spatially varying encoded pattern) is projected once, and depth is computed from a single captured frame.

**Key Points**

- Single-shot patterns enable real-time depth capture of dynamic or moving scenes, since only one projection-and-capture cycle is needed per depth frame, making this approach the dominant choice for robotics and consumer depth-camera applications requiring continuous, real-time depth streams.
- Pseudo-random dot patterns (a well-known example being the pattern used in early consumer depth cameras) are designed so that each local neighborhood of dots forms a locally unique spatial signature, allowing the camera to identify which specific region of the known projected pattern corresponds to each observed image region despite the pattern's overall repetitive appearance.

**Multi-Shot (Temporal Encoding) Patterns**

A sequence of multiple different patterns (commonly binary or gray-code stripe patterns, or phase-shifted sinusoidal fringe patterns) is projected in rapid succession, with depth computed from the combined information across the full sequence.

**Key Points**

- Multi-shot approaches generally achieve substantially higher spatial resolution and depth accuracy than single-shot methods, since the sequential pattern set can encode pixel-level correspondence unambiguously (each pixel's unique binary code or phase value across the sequence directly identifies its exact position within the projected pattern), at the cost of requiring the scene to remain essentially static throughout the multi-frame capture sequence.
- Because of this static-scene requirement, multi-shot structured light is generally reserved for high-precision 3D scanning and metrology applications (where the scanned object can be held stationary during capture) rather than real-time robotic perception of dynamic scenes, distinguishing its typical use case from single-shot approaches.

```mermaid
flowchart TD
    A[Structured Light Approach] --> B{Real-time / dynamic scene?}
    B -->|Yes| C[Single-Shot Spatial Encoding: Pseudo-random Dot Pattern]
    B -->|No, static object acceptable| D[Multi-Shot Temporal Encoding: Gray-code / Phase-shift Patterns]
    C --> E[Real-time robotic depth streams]
    D --> F[High-precision 3D scanning / metrology]
```

### Pattern Wavelength and Illumination Considerations

`(svg_diagram)` — Structured light projector-camera triangulation:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 380 200">
<title>Structured Light Triangulation Geometry (svg_diagram)</title>
<rect x="50" y="140" width="25" height="20" fill="#333" />
<text x="30" y="175" font-size="9" fill="#333">IR Projector</text>
<rect x="150" y="140" width="25" height="20" fill="#555" />
<text x="135" y="175" font-size="9" fill="#333">IR Camera</text>
<path d="M 65 140 L 230 60 L 240 80 L 75 150 Z" fill="#e8d5c4" opacity="0.4" stroke="#b5651d" stroke-width="1" />
<circle cx="240" cy="70" r="6" fill="#b5651d" />
<text x="220" y="55" font-size="9" fill="#333">Scene surface: pattern deforms with depth</text>
<line x1="60" y1="140" x2="240" y2="70" stroke="#8a4a12" stroke-width="1.2" />
<line x1="162" y1="140" x2="240" y2="70" stroke="#4a7ba6" stroke-width="1.2" />
</svg>

**Key Points**

- Most structured light depth cameras use near-infrared pattern projection (invisible to human eyes and to standard visible-spectrum imaging) to avoid visually distracting the scene or interfering with any simultaneous visible-spectrum imaging occurring alongside the depth sensor.
- Structured light performance degrades significantly in strong ambient infrared conditions (particularly direct sunlight, which contains substantial infrared energy that can overwhelm the comparatively weaker projected pattern), making structured light generally less suitable for outdoor or brightly sunlit robotic applications compared to passive stereo vision or direct time-of-flight sensing.
- Effective range is generally limited compared to passive stereo or time-of-flight sensing, since the projected pattern's intensity and resolvable feature size both diminish with distance, imposing a practical maximum operating range beyond which pattern features become too faint or too small to reliably resolve.

### Comparison to Alternative Depth-Sensing Technologies

**Key Points**

- Compared to passive stereo vision, structured light provides substantially more reliable depth estimation on smooth, uniformly colored, or textureless surfaces (a common challenge for passive stereo matching), at the cost of requiring active illumination (added power and cost) and reduced performance in strong ambient light/outdoor conditions where passive stereo is unaffected.
- Compared to time-of-flight depth sensing, structured light (particularly multi-shot variants) can achieve substantially higher spatial resolution and depth accuracy, but at correspondingly higher computational cost for the pattern-decoding/correspondence calculation and, for multi-shot methods, an inherent requirement for scene stillness during capture that ToF sensing does not share.
- [Inference] Selection among structured light, stereo, and ToF depth-sensing technologies in a given robotics application generally involves weighing ambient lighting conditions (structured light and stereo both favor controlled or moderate lighting; ToF is comparatively more tolerant of ambient light, though not immune), required spatial resolution and accuracy, scene dynamics (static versus moving targets), and effective range requirements, since no single technology dominates across all these dimensions simultaneously.

### Application Context in Robotics & Automation

**Example**

A robotic bin-picking system operating in a controlled indoor lighting environment uses a single-shot structured-light depth camera mounted above a parts bin to generate a real-time depth map of randomly oriented, uniformly colored plastic components, exploiting the projected pattern's ability to provide reliable depth resolution on the parts' smooth, textureless surfaces that would otherwise challenge passive stereo matching, while the system's indoor, sunlight-free operating environment avoids the ambient-infrared performance degradation that would be a concern in an outdoor deployment. In a separate application, an industrial 3D scanning station uses a multi-shot phase-shifting structured light system to capture a high-precision 3D surface model of a manufactured part for automated dimensional quality inspection, exploiting the multi-shot approach's superior spatial resolution and accuracy given that the part can be held stationary throughout the multi-frame capture sequence.

**Key Points**

- Standard applications: indoor robotic bin-picking and part-pose estimation (single-shot structured light), high-precision industrial 3D scanning and dimensional metrology (multi-shot structured light), and general indoor 3D scene capture for robotic perception where controlled lighting can be assured.
- Structured light depth cameras are generally deployed in indoor, controlled-lighting robotic applications rather than outdoor or highly variable-lighting deployments, where passive stereo vision or direct time-of-flight sensing are more commonly favored given their comparatively greater tolerance to strong ambient light.

**Related Topics**

- Stereo Vision Systems
- Time-of-Flight Proximity Sensors
- Depth Cameras and 3D Perception for Robotic Bin-Picking
- CCD Versus CMOS Sensor Architecture
- Camera Calibration for Robotic Vision
- Machine Vision Systems for Robotic Perception