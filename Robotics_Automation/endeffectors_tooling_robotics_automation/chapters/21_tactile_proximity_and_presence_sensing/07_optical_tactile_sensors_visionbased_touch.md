## Optical Tactile Sensors (Vision-Based Touch)


### Overview

**Optical tactile sensors**, also called **vision-based tactile sensors**, measure touch by imaging the deformation of a soft, illuminated contact surface with a camera. An elastomer gel (or another compliant membrane) is pressed against an object. A camera behind the gel records how the gel surface or embedded features change, and software converts each image into contact geometry, force, shear, slip, and texture information.

**Key Points**

- The sensing element is the **gel plus the optical system**, not a grid of discrete electrical transducers. Spatial resolution is set mainly by camera pixel density and optics, not by taxel pitch or wiring.
- Because the camera output is an image, standard computer vision and deep learning tools apply directly.
- The main trade-offs are bulk (camera focal distance), frame-rate-limited latency, gel wear, illumination stability, and processing load.
- Most designs measure deformation directly and infer force through calibration, because the image responds to displacement and shape, not force itself.

### Operating Principle

A vision-based tactile sensor is built from a compliant contact layer, an illumination system, and an imager:

1. An object presses into the gel and deforms its outer surface.
2. Illumination interacts with the deformed surface. Depending on the design, the light is shaded by a reflective coating, blocked or displaced by markers, or scattered by internal features.
3. The camera captures the resulting image.
4. Software compares the image with a **reference image** (no contact) and reconstructs contact geometry, displacement fields, and loads.

Three sensing cues are commonly used, alone or combined:

| Cue | What Changes in the Image | What It Reveals |
| --- | --- | --- |
| Shading (photometric) | Pixel color and intensity change with local surface orientation under multi-directional lighting | Fine 3D shape, texture, contact area, indentation depth |
| Marker or dot displacement | Printed dots or embedded pins move | Shear field, strain, torsion, incipient slip |
| Direct view or transparency | Objects or gel features seen through a transparent skin | Proximity, pre-contact visual information, contact events |

### Sensor Cross-Section

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" role="img">
<title>Vision-Based Tactile Sensor Cross-Section (svg_diagram)</title>
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Vision-Based Tactile Sensor Cross-Section (svg_diagram)</text>
<path d="M240,120 L400,120 Q450,170 500,120 L660,120 L660,165 L240,165 Z" fill="#cfe8ff" stroke="#3b6ea5" stroke-width="2" />
<path d="M400,120 Q450,170 500,120 L500,64 L400,64 Z" fill="#b0b0b0" stroke="#555555" stroke-width="2" />
<path d="M240,120 L400,120 Q450,170 500,120 L660,120" fill="none" stroke="#7a7a7a" stroke-width="5" />
<rect x="240" y="165" width="420" height="26" fill="#eeeeee" stroke="#777777" stroke-width="2" />
<rect x="200" y="191" width="500" height="230" fill="#f7f7f7" stroke="#333333" stroke-width="3" />
<circle cx="228" cy="210" r="9" fill="#e53935" stroke="#333333" />
<circle cx="672" cy="210" r="9" fill="#1e63d6" stroke="#333333" />
<circle cx="450" cy="210" r="9" fill="#2e9d4a" stroke="#333333" />
<rect x="400" y="350" width="100" height="42" rx="6" fill="#fff4d6" stroke="#b58900" stroke-width="2" />
<polygon points="415,350 485,350 470,332 430,332" fill="#dddddd" stroke="#555555" stroke-width="2" />
<line x1="228" y1="210" x2="340" y2="191" stroke="#e53935" stroke-width="2" stroke-dasharray="6,4" />
<line x1="672" y1="210" x2="560" y2="191" stroke="#1e63d6" stroke-width="2" stroke-dasharray="6,4" />
<line x1="450" y1="210" x2="450" y2="191" stroke="#2e9d4a" stroke-width="2" stroke-dasharray="6,4" />
<line x1="400" y1="191" x2="440" y2="332" stroke="#444444" stroke-width="1.5" />
<line x1="500" y1="191" x2="460" y2="332" stroke="#444444" stroke-width="1.5" />
<text x="520" y="80" font-family="sans-serif" font-size="13" fill="#111111">Contacting object (indenter)</text>
<text x="20" y="128" font-family="sans-serif" font-size="13" fill="#111111">Reflective coating</text>
<line x1="150" y1="124" x2="236" y2="121" stroke="#111111" stroke-width="1" />
<text x="20" y="152" font-family="sans-serif" font-size="13" fill="#111111">Elastomer gel</text>
<line x1="115" y1="148" x2="238" y2="148" stroke="#111111" stroke-width="1" />
<text x="20" y="182" font-family="sans-serif" font-size="13" fill="#111111">Rigid transparent plate</text>
<line x1="160" y1="178" x2="238" y2="178" stroke="#111111" stroke-width="1" />
<text x="710" y="150" font-family="sans-serif" font-size="13" fill="#111111">Deformed gel surface</text>
<line x1="708" y1="146" x2="470" y2="146" stroke="#111111" stroke-width="1" />
<text x="20" y="214" font-family="sans-serif" font-size="13" fill="#111111">LED (red)</text>
<text x="730" y="214" font-family="sans-serif" font-size="13" fill="#111111">LED (blue)</text>
<text x="470" y="234" font-family="sans-serif" font-size="13" fill="#111111">LED (green)</text>
<text x="520" y="376" font-family="sans-serif" font-size="13" fill="#111111">Camera and lens</text>
<text x="450" y="446" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Dashed lines: illumination paths. Solid lines: camera field of view.</text>
</svg>

### Major Sensor Families

| Family | Sensing Principle | Primary Outputs | Notable Design Traits |
| --- | --- | --- | --- |
| GelSight-style | Reflective coated gel, multi-color side illumination, photometric stereo | High-resolution surface shape, contact geometry, texture | Very fine spatial detail. Original concept from Johnson and Adelson (2009). |
| GelSlim | GelSight principle in a slim finger using mirrors and light guides, with a durable fabric-like skin | Contact geometry, shear via markers | Slender form factor for confined grasping, tuned for wear resistance |
| DIGIT | Compact, low-cost photometric design with an integrated PCB and LEDs | Contact geometry, shading images | Open hardware design from Meta AI (Lambeta et al., 2020). Widely used in research. |
| GelSight Mini and Wedge variants | Photometric designs in compact commercial or specialized geometries | Depth maps, marker fields | Commercial availability and specifications change, so check vendor documentation. |
| TacTip | Internal pins (papillae) tracked by a camera behind a soft dome | Contact position, edge angle, shear, pin displacement | Biomimetic. Tracks pin tips instead of relying on shading. |
| GelForce and marker-based sensors | Colored dot grids in a clear gel, tracked by a camera | 3D force vector field over the surface | Direct displacement measurement, requires marker tracking |
| FingerVision | Transparent skin with markers, camera sees through the skin | Marker displacement plus a view of the object | Enables proximity and slip cues from vision of the object itself |
| Soft-bubble | Inflated membrane viewed by an internal depth camera | Dense membrane deformation and depth | Large compliant contact surface, membrane pressure affects stiffness |
| Stereo and depth-based (for example GelStereo, DTact, 9DTact) | Binocular imaging or darkness/shading-to-depth mapping | Depth maps and, in some designs, 6-axis force estimates | Reduce reliance on multi-color lighting. Details vary by design. |
| Omnidirectional and multimodal (for example AllSight, Digit 360) | Curved or fingertip-shaped gel imaged with wide-angle optics, sometimes with added sensing channels | Broad contact coverage, sometimes vibration, temperature, or other modalities | [Unverified] Specification details of recent multimodal sensors come from public announcements, so consult primary sources. |

### Hardware Design

#### Elastomer Gel

- **Material:** platinum-cure silicones (for example PDMS, Ecoflex-type, or clear casting silicones) are common. They are optically clear, elastic, and cure with low shrinkage.
- **Hardness:** softer gels increase sensitivity and conform to small features but wear faster and show more hysteresis. Harder gels are more durable and less sensitive. Hardness is often given in Shore 00 or Shore A.
- **Thickness:** typically from about 1 mm to several millimeters [Unverified: specific values depend on the design]. Thicker gels tolerate larger indentation and spread loads, while thinner gels give sharper detail and shorter optical paths.
- **Viscoelasticity:** silicones show creep and rate-dependent behavior, which affects force estimation for long holds and fast transients.

#### Reflective Coating (Shading-Based Designs)

A thin opaque layer on the outer gel surface blocks ambient light and gives the surface a well-defined reflectance so that pixel color depends on local surface orientation. Metallic flake pigments (aluminum or bronze) are common, applied as a paint or spray film. Coatings can be Lambertian (matte) or semi-specular, and they are usually protected by an overcoat. Coating quality strongly affects sensitivity, uniformity, and lifetime.

#### Illumination

- Multiple LEDs of different colors (often red, green, blue) are placed at different azimuth angles around the gel. The three color channels act as three simultaneous lighting directions for photometric stereo.
- Uniform lighting across the whole gel area matters. Poor uniformity causes position-dependent color response, which the calibration must absorb.
- Light guides, diffusers, and baffles improve uniformity and block stray light.
- LED output drifts with temperature and current, so stable constant-current drivers are preferred.

#### Camera and Optics

- Miniature USB or MIPI camera modules are typical, often with wide-angle lenses to image a large area from a short distance.
- **Fixed settings:** exposure, gain, white balance, and focus should be locked, because automatic adjustment changes pixel values without any change in touch and corrupts the reference comparison.
- **Lens distortion:** wide-angle lenses need intrinsic calibration when metric measurements are required.
- **Depth of field:** the gel surface should stay in focus across its whole area, including under indentation.
- **Shutter type:** rolling shutters can distort fast motion, so global shutters help dynamic sensing.
- **Frame rate:** common sensors run at tens of frames per second, with some reaching higher rates. Frame rate directly limits temporal bandwidth.

#### Mechanical Integration

- A rigid, transparent support plate (for example acrylic) backs the gel and defines the sensing surface.
- Optical path length is set by lens focal characteristics. Mirrors or folded paths shorten the sensor depth (used in slim designs).
- Housing must block ambient light and hold the camera, LEDs, and gel in fixed alignment. Small shifts change the image and invalidate calibration.
- Gels are typically replaceable, and a fresh gel needs a new reference image and often recalibration.

### Image Formation and Reconstruction

#### Photometric Stereo Refresher

**Photometric stereo** estimates surface orientation from several images of the same surface under different lighting directions. For a Lambertian surface with albedo $\rho$ and unit normal $\mathbf{n}$, illuminated from direction $\mathbf{l}_c$ in color channel $c$:

$$I_c(x,y) \approx \rho(x,y)\,L_c(x,y)\,\max\left(0,\ \mathbf{n}(x,y)\cdot\mathbf{l}_c(x,y)\right)$$

where $L_c$ is the local light intensity. In a tactile sensor the LEDs are close to the gel, so both $L_c$ and $\mathbf{l}_c$ vary with position. Instead of solving this analytically, sensors use **empirical calibration**, mapping pixel color to surface gradient from known indentations.

#### Surface Gradients and Normals

Let $z(x,y)$ be the surface height. The gradients are:

$$p = \frac{\partial z}{\partial x}, \qquad q = \frac{\partial z}{\partial y}$$

and the unit normal is:

$$\mathbf{n} = \frac{(-p,\ -q,\ 1)}{\sqrt{p^2 + q^2 + 1}}$$

#### Calibration with a Known Indenter

A common calibration presses a small sphere of known radius $R$ into the gel at many positions. Where the gel conforms to the ball, the surface is spherical, so the gradients are known analytically. For a sphere centered at $(x_c, y_c)$, with $d^2 = (x-x_c)^2 + (y-y_c)^2$:

$$p = -\frac{x - x_c}{\sqrt{R^2 - d^2}}, \qquad q = -\frac{y - y_c}{\sqrt{R^2 - d^2}}$$

Sign conventions depend on how the height axis is defined. What matters is consistency between calibration and reconstruction. Each contact pixel supplies one training pair: the color change relative to the reference image, and the known gradient $(p, q)$. The pairs populate a **lookup table** or train a small neural network. Some implementations also include pixel coordinates in the input to compensate for non-uniform lighting.

#### Height Integration

The height map is recovered from the gradient field by solving a Poisson equation:

$$\nabla^2 z = \frac{\partial p}{\partial x} + \frac{\partial q}{\partial y}$$

Common solvers include the Frankot–Chellappa Fourier method, DCT-based Poisson solvers, and least-squares integration. Fourier methods assume periodic boundaries, so padding or mirroring at the image edge reduces boundary artifacts. Integration also accumulates error, so the absolute depth is typically less reliable than the local shape.

#### Marker Tracking and Displacement Fields

For sensors with printed dots or internal pins, each marker $i$ has a reference position $\mathbf{x}_i^{0}$ and a current position $\mathbf{x}_i$:

$$\mathbf{u}_i = \mathbf{x}_i - \mathbf{x}_i^{0}$$

The displacement field $\mathbf{u}(x,y)$ contains shear and torsion information. The small-strain tensor derived from it is:

$$\varepsilon = \tfrac{1}{2}\left(\nabla\mathbf{u} + \nabla\mathbf{u}^{T}\right)$$

Tracking methods include blob detection with nearest-neighbor association, Lucas–Kanade optical flow, and dense optical flow. Markers can be lost or confused under large deformation, so robust re-association or resetting is needed.

#### Learning-Based Reconstruction

Neural networks can map raw images directly to depth maps, contact masks, force vectors, or object properties. They can absorb non-idealities (non-uniform lighting, nonlinear coating response) that hand-built models handle poorly. [Inference] Learned models typically transfer imperfectly between individual sensors and gel batches, so per-sensor fine-tuning or normalization is often needed.

### Estimating Contact Quantities

#### Contact Region, Area, and Center of Pressure

Contact segmentation thresholds the difference between the current and reference image, then cleans it with filtering and morphological operations. From the resulting mask:

$$A_c = N_{contact}\,\Delta_{px}^2$$

where $N_{contact}$ is the number of contact pixels and $\Delta_{px}$ is the physical footprint of one pixel. With depth or intensity weighting $w_j$, the contact centroid is:

$$\mathbf{x}_{c} = \frac{\sum_j w_j\,\mathbf{x}_j}{\sum_j w_j}$$

#### Normal Force

Three modeling levels are common:

**1. Winkler (spring-bed) model:** treats the gel as independent springs with stiffness per unit area $k_w$ and indentation depth $d(x,y)$:

$$F_n \approx k_w \iint d(x,y)\,dA$$

This is simple and works reasonably for thin gels, but real elastomers couple neighboring points, particularly when they are thick and nearly incompressible.

**2. Elastic half-space model:** for a point load $F$ on an elastic half-space with modulus $E$ and Poisson's ratio $\nu$, the surface displacement at distance $r$ is given by the Boussinesq solution:

$$u_z(r) = \frac{1-\nu^2}{\pi E}\,\frac{F}{r}$$

Superposing this over a pressure distribution yields a linear system that can be inverted for pressure given measured depth. It is sensitive to noise and to the finite gel thickness, since a thin layer on a rigid plate is stiffer than a half-space.

**3. Data-driven regression:** fit a mapping from image features (depth statistics, marker fields, or raw pixels) to the reference wrench measured with a calibrated force/torque sensor. This is the most common approach in practice, and it absorbs viscoelasticity and geometry effects inside the training set.

#### Shear, Torsion, and Slip

- **Shear force:** the mean marker displacement scales roughly with the applied tangential load for small deformations: $\mathbf{F}_t \approx \mathbf{K}_s\,\bar{\mathbf{u}}$, with $\mathbf{K}_s$ found by calibration.
- **Torsion (rotation about the contact normal):** the small-angle rotation estimated from marker displacements about a center $\mathbf{c}$, with $\mathbf{r}_i = \mathbf{x}_i^{0} - \mathbf{c}$, is:

$$\bar{\theta} = \frac{1}{N}\sum_{i=1}^{N}\frac{r_{i,x}\,u_{i,y} - r_{i,y}\,u_{i,x}}{\lVert\mathbf{r}_i\rVert^{2}}$$

- **Partial (incipient) slip refresher:** when a soft contact is loaded tangentially, a central **stick region** remains adhered while a peripheral annulus of micro-slip grows. As tangential load approaches the friction limit, the stick region shrinks, and the contact eventually slides as a whole. Vision-based sensors can observe this because markers in the stick region move together with the object, while markers in the slip annulus lag.
- **Stick ratio (heuristic):** the fraction of contact markers whose displacement matches the object's rigid motion within a tolerance $\epsilon$:

$$s = \frac{\#\{i \in \mathcal{C} : \lVert\mathbf{u}_i - \mathbf{u}_{rigid}\rVert < \epsilon\}}{\#\mathcal{C}}$$

where $\mathcal{C}$ is the set of markers inside the contact region. A falling $s$ indicates approaching slip. Definitions of stick ratio vary between studies, so treat this as one workable formulation.

#### Texture, Shape, and Pose

High-resolution depth or shading images support texture classification, edge and corner detection, small-feature localization, and in-hand pose estimation by matching the tactile image to a known object geometry.

### Processing Pipeline

```mermaid
flowchart LR
    A[Camera Frame] --> B[Preprocessing: Undistort, Normalize, Reference Subtraction]
    B --> C[Contact Segmentation]
    B --> D[Marker Detection and Tracking]
    B --> E[Color-to-Gradient Mapping]
    E --> F[Height Integration: Poisson Solver]
    C --> G[Feature Extraction]
    D --> G
    F --> G
    G --> H[Estimators: Force, Torque, Slip, Pose, Texture]
    H --> I[Grasp or Manipulation Controller]
    I -.physical contact.-> A
    H --> J[Reference and Baseline Maintenance]
    J --> B
```

Design notes:

- The three parallel branches (segmentation, marker tracking, shading reconstruction) can run on the same frame, and different applications use different subsets.
- GPU or optimized CPU implementations are usually needed for dense depth reconstruction at video rate.
- Reference maintenance (updating the no-contact baseline when the sensor is definitely unloaded) compensates for lighting and temperature drift.

### Example: Contact Segmentation and Marker-Based Shear

**Example**

```python
import cv2
import numpy as np


class VisionTactileProcessor:
    """
    Reference-based contact segmentation and marker-based shear/twist
    estimation for a gel sensor with a printed dot pattern.
    Assumes locked camera exposure/white balance and BGR uint8 frames.
    """

    def __init__(self, mm_per_px=0.05, diff_thresh=10.0, min_contact_px=150,
                 blur_sigma=2.0, lk_win=(21, 21), lk_levels=3):
        self.mm_per_px = mm_per_px
        self.diff_thresh = diff_thresh
        self.min_contact_px = min_contact_px
        self.blur_sigma = blur_sigma
        self.lk_params = dict(
            winSize=lk_win,
            maxLevel=lk_levels,
            criteria=(cv2.TERM_CRITERIA_EPS | cv2.TERM_CRITERIA_COUNT, 20, 0.01),
            flags=cv2.OPTFLOW_USE_INITIAL_FLOW,
        )
        self.ref_bgr = None
        self.ref_gray = None
        self.ref_pts = None   # (N,1,2) float32 reference marker positions
        self.pts = None       # (N,1,2) float32 latest tracked positions

    @staticmethod
    def _detect_markers(gray, min_area=6, max_area=200):
        blur = cv2.GaussianBlur(gray, (5, 5), 0)
        bw = cv2.adaptiveThreshold(blur, 255, cv2.ADAPTIVE_THRESH_GAUSSIAN_C,
                                   cv2.THRESH_BINARY_INV, 31, 8)
        n, _, stats, cents = cv2.connectedComponentsWithStats(bw, connectivity=8)
        keep = [i for i in range(1, n)
                if min_area <= stats[i, cv2.CC_STAT_AREA] <= max_area]
        return cents[keep].astype(np.float32).reshape(-1, 1, 2)

    def set_reference(self, frames):
        """frames: list of BGR frames captured with no contact."""
        self.ref_bgr = np.mean(np.stack(frames).astype(np.float32), axis=0)
        ref_u8 = np.clip(self.ref_bgr, 0, 255).astype(np.uint8)
        self.ref_gray = cv2.cvtColor(ref_u8, cv2.COLOR_BGR2GRAY)
        self.ref_pts = self._detect_markers(self.ref_gray)
        self.pts = self.ref_pts.copy()

    def process(self, frame_bgr):
        gray = cv2.cvtColor(frame_bgr, cv2.COLOR_BGR2GRAY)

        # --- Contact segmentation from the reference difference ---
        # Note: moving markers also change pixels; production code often
        # inpaints markers or down-weights them before thresholding.
        diff = np.abs(frame_bgr.astype(np.float32) - self.ref_bgr).max(axis=2)
        diff = cv2.GaussianBlur(diff, (0, 0), self.blur_sigma)
        mask = (diff > self.diff_thresh).astype(np.uint8)
        mask = cv2.morphologyEx(mask, cv2.MORPH_OPEN, np.ones((3, 3), np.uint8))
        area_px = int(mask.sum())
        in_contact = area_px >= self.min_contact_px

        m = cv2.moments(mask, binaryImage=True)
        if m["m00"] > 0:
            centroid = np.array([m["m10"] / m["m00"], m["m01"] / m["m00"]],
                                dtype=np.float32)
        else:
            h, w = gray.shape
            centroid = np.array([w / 2.0, h / 2.0], dtype=np.float32)

        result = {
            "in_contact": in_contact,
            "contact_area_mm2": area_px * self.mm_per_px ** 2,
            "contact_centroid_px": centroid.tolist(),
            "mean_shear_mm": (0.0, 0.0),
            "max_marker_disp_mm": 0.0,
            "twist_rad": 0.0,
            "tracked_markers": 0,
        }

        if not in_contact:
            self.pts = self.ref_pts.copy()   # reset tracking to avoid drift
            return result

        # --- Marker tracking: reference frame -> current frame ---
        nxt, status, _ = cv2.calcOpticalFlowPyrLK(
            self.ref_gray, gray, self.ref_pts, self.pts.copy(), **self.lk_params)
        ok = status.ravel() == 1
        self.pts = np.where(ok[:, None, None], nxt, self.ref_pts)

        if ok.sum() < 3:
            return result

        r = self.ref_pts[ok, 0, :] - centroid       # radius vectors
        u = self.pts[ok, 0, :] - self.ref_pts[ok, 0, :]   # displacements (px)

        mean_u = u.mean(axis=0)
        r2 = np.sum(r ** 2, axis=1) + 1e-6
        twist = float(np.mean((r[:, 0] * u[:, 1] - r[:, 1] * u[:, 0]) / r2))

        result.update({
            "mean_shear_mm": tuple((mean_u * self.mm_per_px).tolist()),
            "max_marker_disp_mm": float(np.linalg.norm(u, axis=1).max() * self.mm_per_px),
            "twist_rad": twist,
            "tracked_markers": int(ok.sum()),
        })
        return result
```

**Output**

Illustrative behavior (not measured data): with no object touching the gel, `in_contact` is `False`, tracking is reset to the reference markers, and shear and twist are zero. When an object presses on the gel, `contact_area_mm2` grows and `contact_centroid_px` moves to the pressed region. If the object is then dragged sideways, `mean_shear_mm` points along the drag direction and grows with the tangential load. If the object rotates about the contact normal, `twist_rad` becomes nonzero while the mean shear stays small.

### Example: Gradient Lookup, Height Reconstruction, and Force Estimate

**Example**

```python
import numpy as np


class GradientLUT:
    """Maps the (R,G,B) change relative to the reference image to (p, q) gradients."""

    def __init__(self, bins=32):
        self.bins = bins
        self.acc = np.zeros((bins, bins, bins, 2), dtype=np.float64)
        self.cnt = np.zeros((bins, bins, bins), dtype=np.float64)
        self.table = None

    def _index(self, rgb_diff):
        idx = np.rint((rgb_diff + 255.0) / 510.0 * (self.bins - 1)).astype(int)
        return np.clip(idx, 0, self.bins - 1)

    def add(self, rgb_diff, pq):
        """rgb_diff: (N,3) color changes; pq: (N,2) known gradients."""
        i = self._index(rgb_diff)
        np.add.at(self.acc, (i[:, 0], i[:, 1], i[:, 2]), pq)
        np.add.at(self.cnt, (i[:, 0], i[:, 1], i[:, 2]), 1.0)

    def finalize(self):
        self.table = self.acc / np.maximum(self.cnt, 1.0)[..., None]

    def query(self, rgb_diff_img):
        h, w, _ = rgb_diff_img.shape
        i = self._index(rgb_diff_img.reshape(-1, 3))
        pq = self.table[i[:, 0], i[:, 1], i[:, 2]]   # empty bins return zeros
        return pq[:, 0].reshape(h, w), pq[:, 1].reshape(h, w)


def sphere_gradients(xs, ys, cx, cy, ball_radius_px):
    """Analytic gradients of a spherical indenter surface z = sqrt(R^2 - d^2)."""
    dx, dy = xs - cx, ys - cy
    d2 = dx ** 2 + dy ** 2
    z = np.sqrt(np.maximum(ball_radius_px ** 2 - d2, 1e-6))
    return -dx / z, -dy / z


def integrate_gradients(p, q):
    """Frankot-Chellappa integration (assumes periodic boundaries)."""
    h, w = p.shape
    wx = np.fft.fftfreq(w) * 2.0 * np.pi
    wy = np.fft.fftfreq(h) * 2.0 * np.pi
    u, v = np.meshgrid(wx, wy)
    P, Q = np.fft.fft2(p), np.fft.fft2(q)
    denom = u ** 2 + v ** 2
    denom[0, 0] = 1.0
    Z = (-1j * u * P - 1j * v * Q) / denom
    Z[0, 0] = 0.0                       # height offset is unobservable
    return np.real(np.fft.ifft2(Z))     # units: pixels


def reconstruct_height_mm(frame_bgr, ref_bgr, lut, mm_per_px, contact_mask=None):
    diff = frame_bgr.astype(np.float32) - ref_bgr.astype(np.float32)
    p, q = lut.query(diff)
    if contact_mask is not None:
        p, q = p * contact_mask, q * contact_mask
    return integrate_gradients(p, q) * mm_per_px


def normal_force_winkler(indentation_mm, mm_per_px, k_w_N_per_mm3):
    """
    Spring-bed estimate. indentation_mm >= 0 is depth into the gel.
    Units: k_w [N/mm^3] * depth [mm] * area [mm^2] = N.
    k_w must be found by calibration against a reference force sensor.
    """
    return float(k_w_N_per_mm3 * np.sum(indentation_mm) * mm_per_px ** 2)
```

**Output**

Illustrative behavior (not measured data): after the lookup table is filled from ball-indentation images and finalized, `reconstruct_height_mm` returns a height map whose deformed region reproduces the shape of the indenter, for example a shallow bowl for a sphere. The Winkler force estimate rises with the total indentation volume. Its accuracy depends entirely on how well $k_w$ was calibrated, and it will typically deviate for thick gels, large contact patches, or rapid loading because of the neglected coupling and viscoelasticity.

### Calibration Workflow

1. **Fix camera settings:** lock exposure, gain, white balance, and focus. Let LEDs and the camera reach thermal steady state.
2. **Capture the reference image:** average many no-contact frames to reduce noise.
3. **Calibrate optics:** determine lens distortion and the physical scale ($\Delta_{px}$, in mm per pixel) using a target of known dimensions pressed against the sensing surface.
4. **Indentation calibration:** press a ball of known radius at many locations, and record color changes together with analytic gradients. Build the lookup table or train a network.
5. **Force calibration:** mount the sensor on a reference force/torque sensor. Apply normal loads, tangential loads, and torques across the working range, in loading and unloading directions. Fit the force model.
6. **Validation:** test on indenters and loading profiles not used in fitting.
7. **Record metadata:** store the calibration alongside the gel batch, the coating, the LED settings, and the camera settings.
8. **Periodic maintenance:** update the reference image when unloaded, and re-run calibration after gel replacement or significant wear.

### Performance Characteristics and Latency

#### Spatial Sampling

The physical footprint of a pixel is:

$$\Delta_{px} = \frac{W}{N_{px}}$$

where $W$ is the width of the gel area imaged and $N_{px}$ is the number of pixels across it. For example, imaging 20 mm of gel across 640 pixels gives $\Delta_{px} \approx 31\ \mu\text{m}$ (illustrative). Effective resolution is usually coarser than one pixel because of gel softness, lighting noise, and reconstruction smoothing. Sampling theory (Nyquist) limits the smallest resolvable feature to about two pixels.

#### Latency Budget

The end-to-end delay from touch to controller input is:

$$t_{lat} \approx \tfrac{1}{2}t_{exp} + t_{readout} + t_{transfer} + t_{process} + t_{comm}$$

The frame period ($1/f_{frame}$, for example about 16.7 ms at 60 fps) is a lower bound on temporal resolution. Transfer, driver buffering, and processing frequently add more delay than exposure. Measure the real end-to-end latency on the target system, for example by synchronizing a physical tap with a hardware trigger and timestamping the estimator output.

#### General Range and Sensitivity Trends

| Characteristic | Typical Trend | Comment |
| --- | --- | --- |
| Spatial resolution | Very high compared with taxel arrays | Set by camera and optics. Limited by gel softness and noise. |
| Force range | From small forces (soft gels) up to larger loads (firm gels, thick support) | Depends heavily on gel stiffness and thickness. Verify per design. |
| Indentation depth | Around a millimeter or so before saturation or damage [Unverified] | Depends on gel thickness and hardness |
| Bandwidth | Limited by frame rate | Not suited to high-frequency vibration unless the camera is fast |
| Repeatability | Affected by hysteresis, creep, and wear | Re-calibration and reference updates help |
| Multi-axis capability | Normal, shear, and torsion inferable | Requires markers or learning-based models |

### Failure Modes and Diagnostics

| Symptom | Likely Cause | Diagnostic Approach |
| --- | --- | --- |
| Baseline color drift | LED intensity or temperature drift, auto-exposure enabled | Log the mean unloaded image versus time and temperature. Confirm camera controls are locked. |
| Ghost contact with no load | Stale reference, ambient light leak, gel deformation from preload | Recapture the reference and inspect the housing for light leaks |
| Patchy or blotchy depth | Non-uniform lighting, coating flaking or scratches | Inspect the unloaded image for spatial gradients and coating damage |
| Marker tracking errors | Large strain, marker occlusion, blur | Compare with a lower-frame-rate or higher-window tracker. Check exposure time. |
| Reduced sensitivity over time | Gel wear, compaction, or stiffening | Compare against reference indentation tests and replace the gel |
| Force estimate offset between sessions | Different gel batch, changed preload, thermal change | Re-run force calibration and log the environmental conditions |
| Dropped or delayed frames | USB bandwidth, buffering, CPU load | Monitor frame timestamps and buffer occupancy |
| Halos or reflections at edges | Stray internal reflections, specular coating | Add baffles, adjust LED angle, mask the edge region |

### Comparison with Other Tactile Technologies

| Aspect | Vision-Based Tactile | Taxel Arrays (Resistive/Capacitive) | Strain-Gauge Force/Torque Sensor |
| --- | --- | --- | --- |
| Spatial detail | Very high | Limited by taxel pitch and wiring | None (single lumped measurement) |
| Direct force measurement | Indirect, needs calibration | Indirect, needs calibration | Direct, traceable |
| Wiring complexity | One camera cable, little scaling with resolution | Grows with array size | Low |
| Dynamic bandwidth | Frame-rate limited | Moderate to high | High |
| Size and integration | Bulky (optical path) | Thin, conformable | Compact but rigid |
| Data volume and compute | High | Low to moderate | Very low |
| Susceptibility | Lighting drift, gel wear | Hysteresis, crosstalk, drift | Temperature drift, overload |

[Inference] Hybrid fingertips that combine an optical sensor for shape and shear with a fast vibration channel (for slip transients) cover the frame-rate gap of camera-based sensing.

### Simulation and Learning

- **Simulators:** tactile simulators such as TACTO and Taxim, among others, render synthetic tactile images from object geometry and contact depth, so that policies and perception models can be trained without physical hardware.
- **Sim-to-real gap:** differences in gel mechanics, lighting, and optical response mean that synthetic images rarely match real ones exactly. Domain randomization, image translation, and calibration to a specific sensor help narrow the gap.
- **Learned representations:** self-supervised and large-scale pretrained tactile models have been proposed to reuse learned features across sensors and tasks. [Unverified] Generalization across different sensor designs is an active research question, so evaluate on the target sensor.
- **Typical tasks:** contact-state classification, force and pose regression, slip prediction, texture recognition, and end-to-end reinforcement or imitation learning for manipulation.

### Applications

- Fine manipulation and insertion (connectors, cables, plugs) using contact geometry and shear feedback
- In-hand pose estimation and object recognition from local contact patches
- Slip detection and grip force regulation via marker fields or stick-ratio changes
- Edge, contour, and surface following for inspection and tracing
- Surface quality inspection and texture measurement (roughness, defects)
- Manipulation of deformable objects (cloth, cables, food)
- Palpation-style sensing for medical and biomechanical research
- Tactile data collection for teleoperation, demonstration learning, and dexterous hand research

### Validation and Testing

1. **Flat-punch and ball indentation:** press indenters of known geometry to measure depth accuracy, contact area error, and reconstruction distortion.
2. **Spatial resolution targets:** press patterned targets (gratings, dot arrays, edges) to find the smallest reliably resolved feature and the modulation transfer at different spatial frequencies.
3. **Force calibration and repeatability:** use a reference force/torque sensor for normal, shear, and torsion sweeps, and quantify hysteresis and repeatability across cycles.
4. **Creep and relaxation:** hold a constant load and log outputs over minutes to hours.
5. **Latency test:** trigger a physical event (a tap or LED flash) with a hardware timestamp and compare with the estimator output timestamp.
6. **Environmental tests:** vary temperature, ambient light, and contamination (oil, dust, moisture).
7. **Endurance:** run many press cycles with abrasive and sharp-edged objects, and track sensitivity, coating condition, and calibration drift.
8. **Cross-unit consistency:** compare multiple gels and sensor units to quantify how much per-unit calibration is needed.

### Emerging Directions

- Multimodal fingertips that add vibration, temperature, or other sensing channels to the optical channel [Unverified: consult primary sources for capability claims]
- Curved and omnidirectional sensing surfaces with wide-angle optics for whole-fingertip coverage
- Sensors that use fewer illumination channels or reconstruct depth from darkness or stereo cues, reducing hardware complexity
- Transparent or partially transparent skins that combine touch with proximity vision
- Improved gel materials and coatings for longer life, lower hysteresis, and easier replacement
- Shared, open hardware and datasets to standardize benchmarks and reduce per-lab calibration effort

**Conclusion**

Optical tactile sensors turn touch into an imaging problem. A soft, illuminated gel deforms under contact, and a camera captures shading, marker motion, or pin displacement that software converts into contact shape, shear, torsion, slip cues, and force. Their strengths are very high spatial detail and access to vision tools, and their limits are camera-bound bandwidth, bulk, gel wear, and the need for careful calibration of illumination, optics, and mechanics. Reliable use requires treating the sensor as a system (gel, coating, lighting, camera, reconstruction, and force model) that is calibrated, monitored for drift, and validated on the target hardware. Reported performance varies by design, so verify specifications and behavior against the actual sensor.

**Related Topics**

- Photometric stereo and surface reconstruction for tactile imaging
- Marker tracking and optical flow methods for shear estimation
- Elastomer and coating materials for vision-based tactile sensors
- Force and torque estimation from tactile images
- Slip detection and grip force adaptation
- Fingertip force and pressure sensing with taxel arrays
- Tactile simulation and sim-to-real transfer
- Learning-based tactile perception and pretrained tactile representations
- Camera calibration, lens distortion, and illumination design
- Multimodal tactile sensing (vibration, temperature, proximity)