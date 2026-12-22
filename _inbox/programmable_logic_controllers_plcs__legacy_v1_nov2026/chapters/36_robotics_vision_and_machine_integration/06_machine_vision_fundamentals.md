## Machine Vision Fundamentals


### Overview

**Machine vision** is the use of imaging hardware and software to extract measurements or decisions from images in an automated process. In a PLC-centered cell, a vision system typically acts as a smart sensor: it receives a trigger, captures an image, processes it, and returns a result (pass/fail, a measured value, a code string, or a pose) that the PLC uses to control the process.

Machine vision differs from general computer vision in its constraints. The environment is controlled (lighting, fixturing, background), cycle times are deterministic and short, and results must be repeatable and traceable. A successful vision application is usually decided by the **imaging setup** (optics, lighting, mounting) far more than by the algorithm.

**Key Points**

- Good images make processing simple; poor images cannot be fully rescued by software.
- Vision is an integrated subsystem: optics, illumination, sensor, processing, communication, and PLC logic must be designed together.
- Result data must be unambiguous (valid flag, status codes, timestamps) so the PLC can distinguish "no part found" from "camera failure".
- Specific parameters, feature names, and protocol behavior vary by vendor and firmware. Confirm against manufacturer documentation.

### Typical Applications

| Application | Task | Typical PLC use of the result |
| --- | --- | --- |
| Presence/absence | Is a component, cap, or label present? | Accept or reject, stop the line |
| Dimensional measurement (gauging) | Measure length, diameter, gap, hole position | Compare to tolerance, SPC logging |
| Defect inspection | Scratches, cracks, voids, contamination | Reject gate, quality counters |
| Identification | Read 1D/2D codes, OCR text | Recipe selection, traceability |
| Guidance | Find part position and orientation | Send offsets to a robot or motion axis |
| Assembly verification | Check orientation, completeness, alignment | Release to next station |
| Sorting/classification | Color, shape, type | Divert to the correct lane |

### System Architecture

```mermaid
flowchart LR
    A[Part in position] --> B[Trigger: sensor or PLC]
    B --> C[Illumination strobe]
    C --> D[Image acquisition: lens and sensor]
    D --> E[Image processing and measurement]
    E --> F[Result and status]
    F --> G[PLC: decision and sequencing]
    G --> H[Actuators: reject, robot, conveyor]
    E --> I[Image archive and HMI display]
```

A vision system has five functional blocks:

1. **Illumination**: creates contrast on the features of interest.
2. **Optics**: lens, filters, and mounting geometry that form the image.
3. **Sensor and camera**: converts light to a digital image.
4. **Processing**: embedded or PC-based software that analyzes the image.
5. **Interface**: discrete I/O or industrial network connection to the PLC.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Vision Imaging Chain (svg_diagram)</title>
<rect x="0" y="0" width="760" height="300" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">Vision Imaging Chain (svg_diagram)</text>
<rect x="20" y="110" width="110" height="60" rx="6" fill="#fff4d6" stroke="#a07a00" />
<text x="75" y="136" text-anchor="middle" fill="#1a1a1a" font-weight="bold">Light source</text>
<text x="75" y="153" text-anchor="middle" fill="#1a1a1a">(LED, strobe)</text>
<rect x="170" y="110" width="110" height="60" rx="6" fill="#e8f0fe" stroke="#3a5ba0" />
<text x="225" y="136" text-anchor="middle" fill="#1a1a1a" font-weight="bold">Object</text>
<text x="225" y="153" text-anchor="middle" fill="#1a1a1a">(part, surface)</text>
<rect x="320" y="110" width="110" height="60" rx="6" fill="#efe6fa" stroke="#6a45a0" />
<text x="375" y="136" text-anchor="middle" fill="#1a1a1a" font-weight="bold">Lens + filter</text>
<text x="375" y="153" text-anchor="middle" fill="#1a1a1a">(optics)</text>
<rect x="470" y="110" width="110" height="60" rx="6" fill="#dff5e1" stroke="#2f7d3a" />
<text x="525" y="136" text-anchor="middle" fill="#1a1a1a" font-weight="bold">Image sensor</text>
<text x="525" y="153" text-anchor="middle" fill="#1a1a1a">(CMOS / CCD)</text>
<rect x="620" y="110" width="120" height="60" rx="6" fill="#fde2e2" stroke="#b02a2a" />
<text x="680" y="136" text-anchor="middle" fill="#1a1a1a" font-weight="bold">Processor</text>
<text x="680" y="153" text-anchor="middle" fill="#1a1a1a">(algorithms, I/O)</text>
<line x1="130" y1="140" x2="170" y2="140" stroke="#1a1a1a" stroke-width="2" />
<line x1="280" y1="140" x2="320" y2="140" stroke="#1a1a1a" stroke-width="2" />
<line x1="430" y1="140" x2="470" y2="140" stroke="#1a1a1a" stroke-width="2" />
<line x1="580" y1="140" x2="620" y2="140" stroke="#1a1a1a" stroke-width="2" />
<text x="150" y="132" text-anchor="middle" fill="#1a1a1a" font-size="10">light</text>
<text x="300" y="132" text-anchor="middle" fill="#1a1a1a" font-size="10">reflected</text>
<text x="450" y="132" text-anchor="middle" fill="#1a1a1a" font-size="10">focused</text>
<text x="600" y="132" text-anchor="middle" fill="#1a1a1a" font-size="10">pixels</text>
<rect x="320" y="220" width="260" height="46" rx="6" fill="#fff4d6" stroke="#a07a00" />
<text x="450" y="240" text-anchor="middle" fill="#1a1a1a">Trigger (PLC or sensor) synchronizes</text>
<text x="450" y="256" text-anchor="middle" fill="#1a1a1a">strobe and exposure</text>
<line x1="450" y1="220" x2="450" y2="185" stroke="#a07a00" stroke-width="2" stroke-dasharray="5,4" />
<line x1="450" y1="185" x2="75" y2="185" stroke="#a07a00" stroke-width="2" stroke-dasharray="5,4" />
<line x1="75" y1="185" x2="75" y2="170" stroke="#a07a00" stroke-width="2" stroke-dasharray="5,4" />
<line x1="450" y1="185" x2="525" y2="185" stroke="#a07a00" stroke-width="2" stroke-dasharray="5,4" />
<line x1="525" y1="185" x2="525" y2="170" stroke="#a07a00" stroke-width="2" stroke-dasharray="5,4" />
</svg>

### Illumination

Lighting is the most influential design choice. The goal is to maximize contrast between features of interest and the background while minimizing sensitivity to variations such as ambient light and part tolerance.

#### Lighting Techniques

| Technique | Geometry | Best for | Avoid when |
| --- | --- | --- | --- |
| Bright-field front (ring) light | Light near the lens axis, hits the surface directly | Matte, non-reflective parts, general presence checks | Shiny surfaces (hot spots) |
| Dark-field | Low-angle light, only scattered light enters the lens | Scratches, embossed text, edge defects | Highly textured backgrounds |
| Backlight | Light behind the object, silhouette imaging | Precise edge measurement, hole and contour detection | Surface details are needed |
| Diffuse dome | Light scattered from all directions | Curved, glossy, or irregular surfaces | Very large working distance |
| Coaxial (on-axis) diffuse | Light passes through a beam splitter along the optical axis | Flat, shiny surfaces, reading marks on metal | Rough surfaces |
| Structured light (line or pattern) | Projected stripe or grid | 3D height, profile, volume | Highly transparent materials |
| Polarized | Cross-polarized filters | Reducing glare on glossy surfaces | Strong light loss is not acceptable |

#### Wavelength and Color

- **Monochrome sensors** with colored light and matching **bandpass filters** often outperform color cameras for contrast and resolution.
- **Red** light is common for general-purpose use and penetrates some translucent plastics; **blue** light improves resolution on fine detail and makes some surfaces more distinct; **infrared** reduces sensitivity to ambient visible light.
- Complementary colors darken each other and similar colors brighten each other, which can be used to enhance or suppress features.

#### Strobing and Ambient Light

- **Strobed LED lighting** (short, high-intensity pulses) freezes motion and allows overdriving the LED beyond continuous ratings, within manufacturer limits.
- Use **shrouds, enclosures, or bandpass filters** to reduce ambient light interference.
- Observe photobiological safety limits for bright LEDs and IR sources; consult the lighting manufacturer's risk group classification.

### Optics

#### Field of View, Working Distance, and Magnification

For a simple thin-lens model:

$$m = \frac{h_s}{h_o}$$

where $m$ is the optical magnification, $h_s$ is the sensor dimension, and $h_o$ is the object (field of view) dimension.

$$f \approx \frac{WD \cdot m}{1 + m}$$

where $f$ is the focal length and $WD$ is the working distance (object to lens). This is a first approximation. Thick-lens and telecentric designs deviate, so confirm with the lens datasheet or manufacturer calculators.

**Example**

A sensor is 8.8 mm wide, and the field of view must be 88 mm wide at a working distance of 300 mm.

$$m = \frac{8.8}{88} = 0.1$$



$$f \approx \frac{300 \cdot 0.1}{1 + 0.1} = 27.3 \text{ mm}$$

**Output**

A lens with a 25 mm focal length is the nearest common size. With 25 mm, the actual field of view at 300 mm is slightly larger than 88 mm, so the layout leaves a small margin. Verify with the lens datasheet.

#### Lens Types

| Lens type | Characteristic | Use |
| --- | --- | --- |
| Fixed focal length (C-mount, S-mount, M12) | Compact and economical | Most general applications |
| Telecentric | Constant magnification across a depth range, minimal perspective error | Precision gauging, backlit measurement |
| Macro | High magnification at short working distance | Small parts |
| Zoom and variable-focus | Adjustable field of view | Format-changeover applications, lab setups |
| Liquid lens (autofocus) | Electrically tunable focus | Variable part heights, mixed-product lines |
| Line-scan lens | Wide image circle for linear sensors | Web inspection |

#### Depth of Field, Aperture, and Resolution Trade-offs

- **Depth of field** increases with a smaller aperture (higher f-number) and shorter focal length, but a smaller aperture reduces light and, at very small apertures, introduces diffraction blur.
- **Distortion** (barrel or pincushion) shifts measured positions. Correct it by calibration or use telecentric optics for accurate gauging.
- The lens must **resolve** the sensor's pixel size. A lens that is not matched to the sensor limits effective resolution regardless of megapixels.
- **Perspective error**: a part closer to the lens appears larger. Telecentric optics eliminate it within their working range.

### Image Sensors and Cameras

#### Sensor Technologies

| Attribute | CMOS | CCD |
| --- | --- | --- |
| Readout | Parallel, per-pixel or per-column | Serial charge transfer |
| Speed | Generally higher | Generally lower |
| Power | Lower | Higher |
| Current prevalence | Dominant in new designs | Largely legacy |
| Noise | Modern sensors are competitive | Historically lower noise |

#### Shutter Types

| Shutter | Behavior | Consequence |
| --- | --- | --- |
| Global shutter | All pixels exposed simultaneously | Preferred for moving objects; no motion skew |
| Rolling shutter | Rows exposed sequentially | Skew or distortion for moving parts |

#### Area-Scan versus Line-Scan

| Attribute | Area-scan | Line-scan |
| --- | --- | --- |
| Sensor | 2D pixel array | Single line (or a few lines) |
| Image formation | One exposure per frame | Image built line by line as the object moves |
| Strength | Discrete parts, flexible setup | Continuous webs, very large or fast-moving objects, very high resolution along the motion axis |
| Requirement | Trigger per part | Encoder synchronization for consistent aspect ratio |

#### 3D Imaging Methods

| Method | Principle | Typical use |
| --- | --- | --- |
| Laser triangulation | Laser line and offset camera; shape from line displacement | Profile, height, volume on moving objects |
| Stereo vision | Two cameras and disparity | Bin picking, general 3D scenes |
| Structured light | Projected patterns | High-accuracy static 3D scans |
| Time of flight | Light travel time per pixel | Longer range, moderate accuracy |

#### Resolution, Pixel Size, and Sampling

The **spatial resolution** in object space is the object size covered by a single pixel:

$$R_{px} = \frac{FOV}{N_{px}}$$

where $FOV$ is the field of view along one axis and $N_{px}$ is the number of pixels along that axis.

As a rule of thumb, a feature should span **at least 3 to 5 pixels** to be detected reliably, and measurement tolerances should be several times larger than the measurement uncertainty. Edge-finding algorithms can achieve subpixel precision under good conditions, but the achievable value depends on contrast, noise, optics, and calibration [Inference: commonly quoted subpixel factors of 1/10 pixel or better are application-dependent and should be validated].

**Example**

Inspect a 100 mm wide field and detect a 0.2 mm defect using 4 pixels across the defect.

$$R_{px,required} = \frac{0.2}{4} = 0.05 \text{ mm/pixel}$$



$$N_{px} = \frac{100}{0.05} = 2000 \text{ pixels}$$

**Output**

At least 2000 pixels are needed along the 100 mm axis. A 5 MP sensor (2448 x 2048) satisfies this on its long axis if the field of view is oriented accordingly; verify the same condition on the short axis for the actual part geometry.

#### Exposure, Motion Blur, and Frame Rate

Motion blur in object space is:

$$B = v \cdot t_{exp}$$

where $v$ is the object speed and $t_{exp}$ is the exposure (or strobe) time. Blur should typically be less than one pixel in object space:

$$t_{exp} \le \frac{R_{px}}{v}$$

**Example**

A conveyor moves at 0.5 m/s (500 mm/s) and the pixel resolution is 0.1 mm/pixel.

$$t_{exp} \le \frac{0.1}{500} = 0.0002 \text{ s} = 200\ \mu\text{s}$$

**Output**

Exposure or strobe duration must be 200 microseconds or shorter to keep blur under one pixel. In practice, a strobe pulse of a few tens of microseconds is typical.

The **maximum parts per second** is bounded by camera frame rate, trigger-to-result latency, and processing time:

$$f_{parts} \le \frac{1}{t_{acq} + t_{proc} + t_{comm}}$$

where $t_{acq}$ is acquisition and readout time, $t_{proc}$ is image processing time, and $t_{comm}$ is communication time to the PLC. Pipelined systems (acquiring the next image while processing the current one) can exceed this serial bound.

#### Camera Interfaces

| Interface | Typical bandwidth | Typical cable length | Notes |
| --- | --- | --- | --- |
| USB3 Vision | About 5 Gbit/s | Few meters (longer with active cables) | Simple, low cost; weaker industrial robustness |
| GigE Vision | 1 Gbit/s | Up to 100 m | Common, supports PoE; needs network design for multi-camera systems |
| 10GigE Vision | 10 Gbit/s | Up to 100 m (copper, cable class dependent) | High-resolution and high-speed |
| Camera Link / CoaXPress | Multi-Gbit/s | Meters to tens of meters | Frame grabber required; very high speed |
| GenICam standard | Software interface | Not applicable | Standard feature naming across GigE Vision, USB3 Vision, and others |

Bandwidth required by the image stream is:

$$BW = W \cdot H \cdot b \cdot f_{fps}$$

where $W$ and $H$ are the image width and height in pixels, $b$ is the bits per pixel, and $f_{fps}$ is the frames per second.

**Example**

A 5 MP monochrome camera (2448 x 2048, 8 bits per pixel) at 30 fps:

$$BW = 2448 \cdot 2048 \cdot 8 \cdot 30 \approx 1.2 \times 10^9 \text{ bit/s}$$

**Output**

About 1.2 Gbit/s exceeds the practical capacity of a single 1 Gbit/s GigE link, so this camera would need 10GigE, USB3, a lower frame rate, or a region of interest (ROI). Protocol overhead reduces usable throughput further.

### Image Processing Pipeline

```mermaid
flowchart TD
    A[Acquire image] --> B[Pre-processing: filtering, shading correction, ROI]
    B --> C[Segmentation: threshold, edge, region]
    C --> D[Feature extraction: blob, edge, pattern]
    D --> E[Measurement and classification]
    E --> F[Decision: pass, fail, value, pose]
    F --> G[Output to PLC]
```

#### Image Representation

A digital image is a matrix $I(x, y)$ of intensity values. A monochrome 8-bit image has gray levels from 0 (black) to 255 (white). Color images use multiple channels (for example RGB), and pixel format (Mono8, Mono12, Bayer, RGB8) determines data volume and processing options.

#### Pre-processing

| Operation | Purpose |
| --- | --- |
| Region of interest (ROI) | Restrict processing to relevant area; reduces time and false detections |
| Smoothing (Gaussian, median) | Suppress noise; median removes salt-and-pepper noise |
| Sharpening | Emphasize edges |
| Contrast stretch and histogram equalization | Improve visibility of low-contrast features |
| Shading (flat-field) correction | Compensate uneven illumination and lens vignetting |
| Morphology (erosion, dilation, opening, closing) | Remove small artifacts, fill gaps, separate touching blobs |
| Geometric correction | Undistort lens effects, rectify perspective |

#### Segmentation

**Thresholding** converts a gray-level image to binary:

$$B(x, y) = \begin{cases} 1 & \text{if } I(x, y) \ge T \\ 0 & \text{otherwise} \end{cases}$$

- **Global threshold**: one value $T$ for the whole image; works with uniform lighting.
- **Adaptive (local) threshold**: $T$ varies by neighborhood; copes with uneven lighting.
- **Otsu's method**: selects $T$ automatically by maximizing between-class variance of the histogram, effective when the histogram is bimodal.

**Edge detection** finds intensity transitions. The gradient magnitude is:

$$|\nabla I| = \sqrt{G_x^2 + G_y^2}$$

where $G_x$ and $G_y$ are horizontal and vertical derivative estimates (for example from Sobel kernels). The **Canny** detector adds smoothing, non-maximum suppression, and hysteresis thresholding.

#### Feature Analysis

| Technique | Output | Typical use |
| --- | --- | --- |
| Blob analysis (connected components) | Area, centroid, perimeter, bounding box, orientation | Presence, counting, defect size |
| Edge/caliper tools | Edge positions along a scan line | Gauging, widths, gaps |
| Pattern matching (correlation or geometric) | Match score, position, angle, scale | Part location, guidance |
| Contour and shape fitting | Circles, lines, ellipses, radii | Hole position, diameter |
| Color analysis | Color distance, histogram | Sorting, color verification |
| Texture analysis | Statistical texture measures | Surface quality |
| Code reading (1D, 2D) | Decoded string, quality grade | Traceability |
| OCR/OCV | Recognized or verified text | Date and lot codes |

**Normalized cross-correlation** for template matching is:

$$\gamma(u, v) = \frac{\sum_{x,y}\left[I(x,y) - \bar{I}_{u,v}\right]\left[T(x-u, y-v) - \bar{T}\right]}{\sqrt{\sum_{x,y}\left[I(x,y) - \bar{I}_{u,v}\right]^2 \sum_{x,y}\left[T(x-u, y-v) - \bar{T}\right]^2}}$$

where $T$ is the template, $\bar{T}$ its mean, and $\bar{I}_{u,v}$ the image mean under the template at offset $(u, v)$. The result ranges from $-1$ to $1$, and a score threshold decides acceptance. Geometric (edge-based) matching tends to tolerate lighting changes and partial occlusion better than gray-level correlation.

#### Rule-Based versus Learning-Based Methods

| Aspect | Rule-based (classical) | Learning-based (deep learning) |
| --- | --- | --- |
| Setup | Tool configuration and tuning | Labeled image dataset and training |
| Strength | Deterministic, explainable, fast, small data needs | Handles variable, complex, or subjective defects |
| Weakness | Brittle on natural variation | Needs representative data, compute, and ongoing validation |
| Typical use | Gauging, presence, code reading, matching | Cosmetic defect detection, complex classification, difficult surface inspection |
| Validation | Check threshold margins | Check precision, recall, drift over time |

**Key Points**

- Deterministic tools are preferred when they work; learning-based tools suit cases where defects are hard to define by rules.
- Learning-based inspection requires a documented process for data collection, labeling, validation, and model change control [Inference: regulated industries typically need formal change management for retraining].

### Calibration

#### Types of Calibration

| Calibration | Purpose | Method |
| --- | --- | --- |
| Pixel-to-world scale | Convert pixels to millimeters | Image a target of known size, compute mm/pixel |
| Lens distortion | Remove barrel/pincushion error | Image a calibration grid or dot pattern at several poses |
| Camera pose (extrinsic) | Relate the camera to a work plane | Calibration plate in the work plane |
| Hand-eye (robot) | Relate camera coordinates to robot coordinates | Robot moves a target or the camera while images are captured |
| Color and white balance | Consistent color measurement | Reference color chart |
| Intensity (flat-field) | Even illumination response | Image a uniform target |

#### Pinhole Camera Model

Mapping a 3D point $(X, Y, Z)$ in camera coordinates to pixel coordinates $(u, v)$:

$$u = f_x \frac{X}{Z} + c_x, \qquad v = f_y \frac{Y}{Z} + c_y$$

where $f_x$ and $f_y$ are focal lengths expressed in pixels and $(c_x, c_y)$ is the principal point. Radial distortion is commonly modeled as:

$$x_d = x(1 + k_1 r^2 + k_2 r^4), \qquad r^2 = x^2 + y^2$$

where $(x, y)$ are normalized image coordinates and $k_1, k_2$ are distortion coefficients obtained during calibration.

#### Mapping Image Coordinates to a Machine Frame

For a planar work surface, a 2D rigid transform maps image coordinates to machine coordinates:

$$\begin{bmatrix} X_w \\ Y_w \end{bmatrix} = s \begin{bmatrix} \cos\theta & -\sin\theta \\ \sin\theta & \cos\theta \end{bmatrix} \begin{bmatrix} u \\ v \end{bmatrix} + \begin{bmatrix} t_x \\ t_y \end{bmatrix}$$

where $s$ is the scale (mm/pixel), $\theta$ is the rotation between frames, and $(t_x, t_y)$ is the translation. This assumes a calibrated, undistorted image of a flat surface. Mirrored axes (a negative determinant) must be handled explicitly when the camera's image axes oppose the machine axes.

**Key Points**

- Recalibrate after any mechanical change: lens swap, camera bump, fixture repositioning, or temperature-related drift.
- Store calibration data with the application backup, and version it.
- Verify calibration with a known reference part and record the residual error.

### Measurement Quality and Gauge Studies

| Quantity | Meaning |
| --- | --- |
| Accuracy | Closeness of the average measurement to the true value |
| Precision (repeatability) | Spread of repeated measurements of the same part |
| Reproducibility | Variation across operators, stations, or setups |
| Resolution | Smallest distinguishable change (pixel size in object space) |
| Bias | Systematic offset from the reference |

A common acceptance practice is a **gauge repeatability and reproducibility (Gauge R&R)** study. The measurement system capability index is:

$$C_{g} = \frac{0.2 \cdot T}{6 \cdot s_g}$$

where $T$ is the tolerance width and $s_g$ is the standard deviation of repeated measurements. Many organizations require $C_g \ge 1.33$, though the acceptance limit depends on company or customer policy.

**Example**

Tolerance $T = 0.20$ mm; repeated measurement of one part gives $s_g = 0.004$ mm.

$$C_g = \frac{0.2 \cdot 0.20}{6 \cdot 0.004} = \frac{0.04}{0.024} \approx 1.67$$

**Output**

$C_g \approx 1.67$ would meet a 1.33 requirement. A full study should also assess bias, linearity, and reproducibility.

### Inspection Statistics: Detection Performance

| Outcome | Meaning |
| --- | --- |
| True positive (TP) | Defective part correctly rejected |
| False positive (FP) | Good part wrongly rejected (false reject) |
| True negative (TN) | Good part correctly accepted |
| False negative (FN) | Defective part wrongly accepted (escape) |

$$\text{Recall} = \frac{TP}{TP + FN}, \qquad \text{Precision} = \frac{TP}{TP + FP}$$



$$\text{False reject rate} = \frac{FP}{FP + TN}$$

**Example**

A test set has 1000 good and 100 defective parts. The system rejects 95 defective parts and wrongly rejects 20 good parts.

$$\text{Recall} = \frac{95}{100} = 0.95$$



$$\text{Precision} = \frac{95}{95 + 20} \approx 0.826$$



$$\text{False reject rate} = \frac{20}{1000} = 0.02$$

**Output**

The system catches 95% of defects, 82.6% of rejected parts are truly defective, and 2% of good parts are scrapped or reworked. Thresholds trade escapes against false rejects, and the right balance depends on the cost of each.

### Vision-to-PLC Integration

#### Interface Options

| Method | Description | Strength | Limitation |
| --- | --- | --- | --- |
| Discrete I/O | Trigger in; pass/fail and ready out | Simple, fast, robust | Little data; one bit per signal |
| Fieldbus (PROFINET, EtherNet/IP, EtherCAT, others) | Cyclic process data | Deterministic, structured data, standard in PLC tooling | Needs device description file; fixed data layout |
| Modbus TCP or vendor protocol over TCP/UDP | Register or message exchange | Easy to adopt | Handshake and data consistency are the programmer's responsibility |
| Serial (RS-232/485) | Legacy ASCII | Common on code readers | Slow; parsing needed |
| OPC UA (including the OPC UA Machine Vision companion specification) | Information-model-based access | Standardized semantics, supports recipes and results | Typically not hard real-time |
| Camera triggers and encoder | Hardware trigger, encoder input | Precise position-based acquisition | Wiring and configuration effort |

#### Process Image Layout (Illustrative)

PLC to vision (outputs):

| Offset | Type | Signal | Notes |
| --- | --- | --- | --- |
| 0.0 | BOOL | Trigger | Request acquisition |
| 0.1 | BOOL | ResultAck | Result received |
| 0.2 | BOOL | ResetError | Edge-triggered |
| 0.3 | BOOL | Online | Request run mode |
| 2 to 3 | INT | JobId | Recipe/program selection |

Vision to PLC (inputs):

| Offset | Type | Signal | Notes |
| --- | --- | --- | --- |
| 0.0 | BOOL | Ready | Able to accept trigger |
| 0.1 | BOOL | Busy | Acquiring or processing |
| 0.2 | BOOL | ResultValid | Result data are valid |
| 0.3 | BOOL | Pass | Inspection passed |
| 0.4 | BOOL | Fail | Inspection failed |
| 0.5 | BOOL | Error | System error |
| 2 to 3 | INT | ActiveJobId | Running recipe |
| 4 to 5 | INT | ResultCode | Status or defect class |
| 6 to 9 | DINT | PosX | 0.01 mm |
| 10 to 13 | DINT | PosY | 0.01 mm |
| 14 to 17 | DINT | Angle | 0.001 degree |
| 18 to 19 | INT | Score | Match score, percent |

**Key Points**

- Provide both **Pass** and **Fail** (or Pass plus ResultValid). A single Pass bit cannot distinguish "failed" from "no result yet".
- Include **ResultValid** and a handshake so the PLC reads results only when they are stable.
- Use a **result counter or timestamp** so the PLC can detect missing or duplicated results.
- Confirm the job number was actually loaded (ActiveJobId) before the trigger.

#### Trigger and Result Handshake

```mermaid
sequenceDiagram
    participant PLC
    participant VIS as Vision System
    PLC->>PLC: Part in position (sensor)
    PLC->>VIS: Trigger = 1 (when Ready = 1)
    VIS->>PLC: Busy = 1, Ready = 0
    Note over VIS: Strobe, expose, process
    VIS->>PLC: ResultValid = 1, Pass or Fail, Busy = 0
    PLC->>PLC: Latch result data
    PLC->>VIS: ResultAck = 1
    PLC->>VIS: Trigger = 0
    VIS->>PLC: ResultValid = 0, Ready = 1
    PLC->>VIS: ResultAck = 0
```

#### Structured Text Example

**Example**

The following IEC 61131-3 function block triggers an inspection, waits for the result with a timeout, latches the data, and reports pass, fail, or an error. Mapping of `stOut` and `stIn` to the vision device's process image is vendor-specific.

```pascal
TYPE E_VisionState :
(
    VS_IDLE := 0,
    VS_WAIT_READY := 10,
    VS_TRIGGER := 20,
    VS_WAIT_RESULT := 30,
    VS_LATCH := 40,
    VS_WAIT_RELEASE := 50,
    VS_DONE := 90,
    VS_ERROR := 99
);
END_TYPE

TYPE E_VisionError :
(
    VE_NONE := 0,
    VE_NOT_READY := 1,
    VE_RESULT_TIMEOUT := 2,
    VE_DEVICE_ERROR := 3,
    VE_WRONG_JOB := 4
);
END_TYPE

TYPE ST_VisionOut :
STRUCT
    bTrigger   : BOOL;
    bResultAck : BOOL;
    bResetErr  : BOOL;
    bOnline    : BOOL;
    iJobId     : INT;
END_STRUCT
END_TYPE

TYPE ST_VisionIn :
STRUCT
    bReady       : BOOL;
    bBusy        : BOOL;
    bResultValid : BOOL;
    bPass        : BOOL;
    bFail        : BOOL;
    bError       : BOOL;
    iActiveJobId : INT;
    iResultCode  : INT;
    diPosX       : DINT;   // 0.01 mm
    diPosY       : DINT;   // 0.01 mm
    diAngle      : DINT;   // 0.001 deg
    iScore       : INT;    // percent
END_STRUCT
END_TYPE
```

```pascal
FUNCTION_BLOCK FB_VisionInspect
VAR_INPUT
    bExecute     : BOOL;
    iJobId       : INT;
    tReadyTimeout  : TIME := T#2S;
    tResultTimeout : TIME := T#3S;
END_VAR
VAR_IN_OUT
    stOut : ST_VisionOut;
    stIn  : ST_VisionIn;
END_VAR
VAR_OUTPUT
    bBusy      : BOOL;
    bDone      : BOOL;
    bPass      : BOOL;
    bFail      : BOOL;
    bError     : BOOL;
    eError     : E_VisionError;
    diPosX     : DINT;
    diPosY     : DINT;
    diAngle    : DINT;
    iScore     : INT;
    iResultCode: INT;
END_VAR
VAR
    eState    : E_VisionState := VS_IDLE;
    rtExec    : R_TRIG;
    tonReady  : TON;
    tonResult : TON;
END_VAR

rtExec(CLK := bExecute);

tonReady(IN := (eState = VS_WAIT_READY), PT := tReadyTimeout);
tonResult(IN := (eState = VS_WAIT_RESULT), PT := tResultTimeout);

// Release the block when Execute drops after completion or error
IF NOT bExecute AND (eState = VS_DONE OR eState = VS_ERROR) THEN
    bDone  := FALSE;
    bPass  := FALSE;
    bFail  := FALSE;
    bError := FALSE;
    eError := VE_NONE;
    eState := VS_IDLE;
END_IF

// Device error supervision while a request is active
IF bBusy AND stIn.bError THEN
    stOut.bTrigger   := FALSE;
    stOut.bResultAck := FALSE;
    eError := VE_DEVICE_ERROR;
    bError := TRUE;
    bBusy  := FALSE;
    eState := VS_ERROR;
END_IF

CASE eState OF

    VS_IDLE:
        IF rtExec.Q THEN
            bDone := FALSE; bPass := FALSE; bFail := FALSE;
            bError := FALSE; eError := VE_NONE;
            stOut.iJobId := iJobId;
            stOut.bOnline := TRUE;
            bBusy  := TRUE;
            eState := VS_WAIT_READY;
        END_IF

    VS_WAIT_READY:
        // Job must be active and device must be ready before triggering
        IF stIn.bReady AND (stIn.iActiveJobId = iJobId) THEN
            eState := VS_TRIGGER;
        ELSIF tonReady.Q THEN
            IF stIn.iActiveJobId <> iJobId THEN
                eError := VE_WRONG_JOB;
            ELSE
                eError := VE_NOT_READY;
            END_IF
            bError := TRUE;
            bBusy  := FALSE;
            eState := VS_ERROR;
        END_IF

    VS_TRIGGER:
        stOut.bTrigger := TRUE;
        eState := VS_WAIT_RESULT;

    VS_WAIT_RESULT:
        IF stIn.bResultValid THEN
            eState := VS_LATCH;
        ELSIF tonResult.Q THEN
            stOut.bTrigger := FALSE;
            eError := VE_RESULT_TIMEOUT;
            bError := TRUE;
            bBusy  := FALSE;
            eState := VS_ERROR;
        END_IF

    VS_LATCH:
        // Latch data while ResultValid is asserted, then acknowledge
        bPass       := stIn.bPass AND NOT stIn.bFail;
        bFail       := stIn.bFail OR NOT stIn.bPass;
        diPosX      := stIn.diPosX;
        diPosY      := stIn.diPosY;
        diAngle     := stIn.diAngle;
        iScore      := stIn.iScore;
        iResultCode := stIn.iResultCode;
        stOut.bResultAck := TRUE;
        stOut.bTrigger   := FALSE;
        eState := VS_WAIT_RELEASE;

    VS_WAIT_RELEASE:
        IF NOT stIn.bResultValid THEN
            stOut.bResultAck := FALSE;
            bDone  := TRUE;
            bBusy  := FALSE;
            eState := VS_DONE;
        END_IF

    VS_DONE:
        ; // Wait for Execute to drop

    VS_ERROR:
        ; // Wait for Execute to drop; reset handled by the caller

END_CASE
```

**Key Points**

- The block treats "not Pass" as a failure when ResultValid is set, which is the safe default when results are ambiguous [Inference: some applications may prefer to flag an inconsistent Pass/Fail pair as a device error instead].
- The trigger is asserted one scan after the job and readiness are confirmed, so the vision system never sees a trigger with a stale recipe.
- Rejection actuation should be tied to part tracking (see next section), not merely to the moment the result arrives.

### Part Tracking and Reject Synchronization

On a moving conveyor, the result arrives after the part has moved. The PLC must associate each result with the correct physical part.

**Position-based approach (encoder).** The PLC reads a conveyor encoder. At trigger time it records the encoder count. The reject gate fires when the part reaches the gate:

$$N_{reject} = N_{trigger} + \frac{D_{gate}}{R_{enc}}$$

where $N_{trigger}$ is the encoder count at the vision trigger, $D_{gate}$ is the distance from the camera position to the reject gate, and $R_{enc}$ is the encoder resolution expressed as distance per count.

**Example**

Camera-to-gate distance is 600 mm, the encoder gives 0.05 mm/count, and the trigger occurs at count 120000.

$$N_{reject} = 120000 + \frac{600}{0.05} = 120000 + 12000 = 132000$$

**Output**

The reject output fires when the encoder reaches 132000 counts (accounting for actuator response time by advancing the target count). Queue entries (a FIFO or shift register) hold the target count and the result for each part.

**Tracking recommendations**

- Use a **FIFO queue** of result records (part ID, target count, pass/fail).
- Use a **part-presence sensor** to start each record, so skipped triggers do not cause a one-part offset.
- Include a **missing-result policy**: if a result is not received by the gate, reject by default (fail-safe for quality).
- Include **sensor-to-camera latency compensation**: trigger delay settings in the camera or PLC.

### Vision-Guided Robot Operation

Guidance applications return a part pose that the PLC passes to a robot as offsets or absolute coordinates.

| Topic | Guidance |
| --- | --- |
| Frame definition | Define the vision frame, robot base frame, and tool frame; document the rotation convention |
| Hand-eye calibration | Fixed camera (eye-to-hand) or camera on the arm (eye-in-hand); use a calibration target and sufficient pose variety |
| Offset vs absolute | Sending offsets relative to a taught reference position is often easier to maintain than absolute coordinates |
| Validity checks | Reject poses outside the expected work area or with low match scores |
| Latency | Account for conveyor motion between image capture and pick time (tracking) |
| Gripper clearance | Use 3D or height information if parts vary in height or stack |

Pose offset relative to a reference (2D case):

$$\Delta x = x_{found} - x_{ref}, \quad \Delta y = y_{found} - y_{ref}, \quad \Delta\theta = \theta_{found} - \theta_{ref}$$

where $(x_{ref}, y_{ref}, \theta_{ref})$ is the pose recorded at teach time. When the robot's pick point is not at the vision frame origin, rotate the offset about the pick point rather than the frame origin.

### Setup and Commissioning Workflow

1. **Define requirements.** Features to detect, tolerances, part variation, cycle time, environment, required traceability, and interface.
2. **Select imaging components.** Compute field of view, resolution, lens focal length, working distance, exposure time, and lighting technique.
3. **Mount and align.** Rigid mounting, vibration isolation, cable strain relief, protective housing for dust, oil, and washdown conditions.
4. **Acquire representative images.** Include good parts, defective parts, worst-case variation, and ambient light changes.
5. **Develop the vision job.** Build pre-processing and tools with margin on thresholds.
6. **Calibrate.** Pixel scale, distortion, and robot hand-eye if applicable.
7. **Integrate with the PLC.** Install the device description file, assign network parameters, map I/O, and test the handshake with fault injection.
8. **Validate.** Run a statistically meaningful sample, determine false reject and escape rates, and perform a measurement study if the system gauges.
9. **Document and back up.** Archive the vision job, calibration, lens settings, lighting settings, and PLC code.
10. **Monitor.** Track image quality metrics, result statistics, and rejection rates over time.

### Environment and Mounting

| Factor | Effect | Mitigation |
| --- | --- | --- |
| Ambient light | Changes contrast, threshold stability | Enclosures, shrouds, bandpass filters, strobed lighting |
| Vibration | Blur, changed calibration | Rigid mounts, short exposures, isolation |
| Temperature | Sensor noise, focus drift, LED output change | Thermal management, recalibration schedule |
| Dust, oil, moisture | Lens contamination | IP-rated housings, air curtains, scheduled cleaning |
| Electrical noise | Communication errors | Shielded cables, proper grounding, separation from power cables |
| Part variability | Missed or false detections | Robust lighting, tolerant tools, learning-based methods where applicable |
| LED aging | Gradual brightness loss | Monitor image brightness, adjust or replace lighting |

### Image Quality Monitoring

Simple metrics make drift visible before it causes failures:

- **Mean gray level** in a reference region (detects lighting degradation).
- **Contrast** between feature and background.
- **Sharpness** (for example, gradient energy or Laplacian variance) to detect focus loss or lens contamination.
- **Saturation percentage** (the fraction of pixels at maximum value) to detect overexposure.

$$\text{Contrast} = \frac{I_{max} - I_{min}}{I_{max} + I_{min}}$$

Alert thresholds on these metrics can trigger maintenance before inspection reliability drops.

### Diagnostics and Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Intermittent false rejects | Lighting variation, vibration, thresholds with no margin | Review archived images, check ambient light, widen tolerance windows |
| Missed defects | Insufficient resolution or contrast, wrong lighting technique | Check pixels per defect, test dark-field or alternative angles |
| Blurred images | Exposure too long, focus drift, vibration | Shorten exposure or strobe, refocus, secure mounting |
| Unstable measurements | Poor edge contrast, perspective error, unstable fixturing | Use telecentric optics or backlight, improve part presentation |
| Trigger missed | Trigger during Busy, short trigger pulse, network delay | Check Ready before trigger, hold trigger until Busy asserts |
| Wrong recipe running | Job change not confirmed | Verify ActiveJobId before triggering |
| Communication loss | Cable, switch, IP conflict, network load | Check link status, IP configuration, switch diagnostics |
| Robot misses picks | Calibration drift, frame mismatch, latency | Re-run hand-eye calibration, verify units and rotation conventions |
| Slow results | Large images, heavy tools, serial processing | Use ROI, reduce resolution where acceptable, pipeline acquisition |

### Safety and Regulatory Considerations

- A vision system is normally a **process sensor**. It must not be used as a safety function unless it is a certified safety device designed and validated for that purpose (for example, a safety camera system with the appropriate performance level or SIL certification) [Inference: general-purpose vision systems are not certified for personnel protection].
- **Bright LEDs, lasers, and IR illuminators** may require eye-safety assessment (for example under IEC 62471 for lamp photobiological safety or IEC 60825-1 for lasers). Follow the manufacturer's classification and labeling.
- Use **traceable calibration artifacts** and documented procedures when the measurement supports regulated quality records.
- **Cybersecurity**: secure vision devices and networks (disable unused services, change default credentials, segment networks, restrict image and recipe access).

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Selecting the camera before the lighting | Poor contrast; software cannot compensate | Prototype lighting and optics first |
| Resolution too low for the defect | Missed defects | Require at least 3 to 5 pixels across the smallest feature |
| Ignoring motion blur | Smeared edges, unstable measurements | Calculate exposure limit and use strobing |
| Using only pass bit | Ambiguous "no result" versus "fail" | Provide ResultValid, Pass, Fail, and an error status |
| No result-to-part association | Wrong part rejected | Use FIFO tracking with encoder or part IDs |
| Thresholds tuned on a small sample | Poor field performance | Validate with a representative, varied image set |
| No calibration records | Hard to re-establish after maintenance | Archive calibration with versioned backups |
| Unit or frame mismatch with the robot | Pick errors | Document units, axes, and rotation convention |
| Exposed lens and lights | Contamination, drift | Use protective housings and a cleaning schedule |
| Treating lighting as constant | Gradual failure as LEDs age or ambient light changes | Monitor image metrics and shroud the station |

### Conclusion

Machine vision fundamentals rest on a chain of design decisions: lighting creates contrast, optics define the field of view and measurement geometry, the sensor sets resolution and speed, algorithms convert pixels into measurements, calibration ties pixels to physical units, and a robust handshake delivers unambiguous results to the PLC. Quantitative checks (pixel resolution, exposure time, bandwidth, measurement capability, and detection statistics) turn a vision concept into a defensible design. Parameters and behavior vary by manufacturer, so confirm specifics against the device documentation and validate performance with representative parts before release.

**Related Topics**

- Vision-guided robotics and hand-eye calibration
- GenICam, GigE Vision, and USB3 Vision standards
- OPC UA Machine Vision companion specification
- Smart cameras versus PC-based vision systems
- 3D vision: laser triangulation, stereo, and structured light
- Deep learning for industrial inspection and anomaly detection
- Telecentric optics and precision gauging
- Code reading (1D, 2D) and print-quality grading
- Encoder-synchronized line-scan inspection
- Conveyor tracking and reject station design
- Gauge R&R and measurement system analysis
- Photobiological and laser safety for industrial lighting