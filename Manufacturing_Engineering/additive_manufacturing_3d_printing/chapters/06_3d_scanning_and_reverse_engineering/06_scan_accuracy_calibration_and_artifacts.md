## Scan Accuracy, Calibration and Artifacts


### Overview

**Scan accuracy** describes how closely a 3D scan represents the true geometry of a physical object. **Calibration** is the procedure that estimates and corrects the systematic errors of the scanner (optical, mechanical, and thermal) so measurements are traceable to a length standard. **Artifacts** are errors in the captured data that do not correspond to real geometry: noise, holes, ghost surfaces, warping, scale errors, and surface-dependent distortions. In additive manufacturing (AM) workflows, scan quality sets a ceiling on everything downstream: reverse-engineered CAD fidelity, shrinkage compensation, inspection of printed parts, and fit-critical redesign. A scan can look visually convincing and still carry dimensional errors larger than the tolerance of the part it represents.

**Key Points**

- Accuracy, precision, resolution, and point density are **different quantities**. A dense, low-noise scan can still be inaccurate if it is miscalibrated or scaled wrongly.
- Quoted accuracy specifications apply only under stated conditions (volume, temperature, target object, evaluation method). Surface condition, working distance, incidence angle, and operator technique often dominate real-world error.
- Calibration corrects **systematic** error. It cannot remove **random** error (noise), which is reduced by averaging, better exposure, and better technique.
- Verification with **traceable reference artifacts** (calibrated spheres, step gauges, ball bars, gauge blocks) is the only reliable way to know a specific scanner's performance on a specific day.
- Optical scanners measure surfaces, not the part's function. Edges, specular finishes, translucent materials, and deep features are systematically problematic.
- Numeric values in this reference are representative starting points and vary by device, technology, and conditions. Take specifications from manufacturer documentation and verify them independently.

### Accuracy Terminology

| Term | Definition | Common confusion |
| --- | --- | --- |
| **Accuracy** | Closeness of a measured value to the true (reference) value | Often quoted without conditions or method |
| **Trueness** | Closeness of the mean of many measurements to the true value (systematic error) | Frequently merged with accuracy |
| **Precision / repeatability** | Closeness of repeated measurements to each other under the same conditions | A precise scanner can be inaccurate |
| **Reproducibility** | Agreement across operators, instruments, days, or setups | Needs different conditions |
| **Resolution** | Smallest detail the sensor can distinguish (point spacing, pixel footprint) | Not the same as accuracy |
| **Point density / sampling distance** | Spacing between recorded points | High density does not mean low error |
| **Noise** | Random point scatter about the true surface | Dominates fine-detail quality |
| **Uncertainty** | Quantified doubt about a result, expressed as an interval with a coverage factor | Needed for tolerance decisions |

Relationship between accuracy components: total measurement error combines a systematic bias $b$ and a random component with standard deviation $\sigma$. The mean squared error is:

$$\text{MSE} = b^2 + \sigma^2$$

Calibration targets $b$. Averaging, filtering, and stable conditions target $\sigma$.

### Error Sources in Optical Scanning

#### Instrument-Related (Systematic)

| Source | Effect | Typical correction |
| --- | --- | --- |
| Camera intrinsics (focal length, principal point, lens distortion) | Scale and warping errors that vary across the field of view | Camera calibration |
| Projector or laser-to-camera extrinsics (baseline, angle) | Depth scale and tilt errors | System (stereo) calibration |
| Mechanical drift, flexure, or loosened mounts | Slowly changing bias | Recalibration, rigid mounting |
| Thermal expansion of housing and optics | Scale drift with temperature | Warm-up time, stable environment, thermal compensation |
| Turntable or stage axis errors | Misaligned or wobbling multi-view data | Axis calibration |
| Tracker or articulated-arm kinematic error | Position error that grows with reach | Arm and tracker calibration |
| Projector nonlinearity (gamma) | Phase errors in fringe projection | Gamma correction, more phase steps |

#### Environment-Related

| Source | Effect | Mitigation |
| --- | --- | --- |
| Ambient light, especially sunlight | Reduces pattern contrast, adds noise | Shade the scan area, use filters, increase exposure control |
| Temperature gradients and drafts | Refractive index variation, thermal drift | Stable room, warm-up |
| Vibration | Blur and misregistration | Rigid stands, isolation, fast capture |
| Dust, fog, or vapor | Scatter and spurious points | Clean environment |

#### Object and Surface-Related

| Source | Effect | Mitigation |
| --- | --- | --- |
| Specular (shiny) surfaces | Saturation, missing data, multipath reflection | Removable matte coating, cross-polarization, change angle |
| Transparent or translucent materials | Subsurface scattering biases depth; light passes through | Opaque coating, alternative method |
| Very dark surfaces | Weak signal, higher noise | Longer exposure, lighter coating |
| Steep incidence angle | Elongated spot footprint, reduced quality | Orient surface closer to normal |
| Edges and thin features | Edge rounding, mixed-pixel "fly" points | Scan from multiple angles, use edge-aware filtering |
| Deep holes, grooves, undercuts | Occlusion, multipath inside cavities | Additional viewpoints, probing, or CT |
| Moving or deforming subjects | Distortion | Fixturing, fast one-shot capture |
| Part temperature and thermal expansion | Scale error | Let the part reach ambient temperature |

#### Operator and Processing-Related

| Source | Effect | Mitigation |
| --- | --- | --- |
| Insufficient overlap or poor path planning | Registration drift, holes | Planned scan paths, markers |
| Inconsistent distance and angle (handheld) | Variable noise and density | Training, guidance features |
| Registration error | Double surfaces, warping | Targets, global optimization |
| Over-smoothing and over-decimation | Lost detail, shifted edges | Edge-preserving filters, tolerance-controlled decimation |
| Meshing artifacts (balloons, rounded corners) | Geometry not present in the data | Trim by support density, feature-preserving methods |
| Incorrect units or scale | Gross dimension errors | Verify with a known length |

### Triangulation Error Behavior

For a triangulation-based system with baseline $B$, focal length $f$ in pixels, working distance $Z$, and disparity measurement error $\delta d$, the depth uncertainty is approximately:

$$\delta Z \approx \frac{Z^2}{f\,B}\,\delta d$$

Practical consequences:

- Depth error grows with the **square of distance**, so halving the working distance roughly quarters the depth uncertainty (all else equal).
- A larger baseline improves depth precision but increases occlusion.
- Lateral resolution scales with the pixel footprint at the working distance:

$$\text{GSD} = \frac{Z\,p_{\text{pix}}}{f}$$

where $p_{\text{pix}}$ is the pixel pitch.

**Laser speckle** adds noise to laser line scanners on rough surfaces, and the achievable sub-pixel centroid precision depends on the signal-to-noise ratio of the stripe image. **Fringe projection systems** estimate phase with sub-pixel sensitivity, and phase noise relates to the fringe modulation and the number of phase steps $N$. A commonly cited approximation for the phase standard deviation of $N$-step phase shifting with image noise $\sigma_I$ and modulation amplitude $B_m$ is:

$$\sigma_\phi \approx \sqrt{\frac{2}{N}}\,\frac{\sigma_I}{B_m}$$

[Inference] This relation assumes uniform, Gaussian image noise and an ideal sinusoidal pattern. Real systems deviate from it. The qualitative lesson holds: higher fringe contrast and more phase steps lower phase noise.

### Calibration

#### Camera Intrinsic Calibration

A pinhole camera maps a 3D point $\mathbf{X}$ to image coordinates:

$$\mathbf{x}\sim K\,[R\mid\mathbf{t}]\,\mathbf{X},\qquad K=\begin{bmatrix}f_x&s&c_x\\0&f_y&c_y\\0&0&1\end{bmatrix}$$

where $K$ holds focal lengths, skew, and principal point. Lens distortion is modeled with radial and tangential terms:

$$x_d = x\,(1+k_1r^2+k_2r^4+k_3r^6)+\left[2p_1xy+p_2(r^2+2x^2)\right],\quad r^2=x^2+y^2$$



$$y_d = y\,(1+k_1r^2+k_2r^4+k_3r^6)+\left[p_1(r^2+2y^2)+2p_2xy\right]$$

Calibration typically photographs a planar target of known geometry (checkerboard, circle grid, or coded targets) in many orientations (Zhang's method). Parameters are refined by minimizing the **reprojection error**:

$$E=\sum_{i}\sum_{j}\left\lVert \mathbf{x}_{ij}-\pi\!\left(K,\mathbf{d},R_i,\mathbf{t}_i,\mathbf{X}_j\right)\right\rVert^2$$

where $\mathbf{d}$ are distortion coefficients. The RMS reprojection error (often a fraction of a pixel for a good calibration) is a **necessary but not sufficient** quality indicator: a low value can coexist with poorly constrained parameters if target poses lack variety (for example, no tilt).

Good calibration practice:

| Practice | Reason |
| --- | --- |
| Use many poses with strong tilt, rotation, and coverage of the whole image, including corners | Constrains focal length and distortion independently |
| Fill the field of view at the working distance | Distortion is distance dependent in practice |
| Use a rigid, flat, dimensionally stable target with known accuracy | Target error becomes scanner error |
| Keep focus and zoom fixed during and after calibration | Changing them invalidates the intrinsics |
| Use identical lens, resolution, and mode as in scanning | Calibration is mode specific |
| Check parameter uncertainty (covariance), not only RMS error | Detects weak constraints |
| Recalibrate after impact, transport, lens change, or large temperature change | Mechanical shifts change the geometry |

#### Projector and System (Extrinsic) Calibration

A structured-light projector is calibrated as an inverse camera: the pattern coordinates it emits are matched to the camera pixels through decoded phase or code. The extrinsic transform between camera(s) and projector (rotation and baseline) is estimated jointly with intrinsics, usually by projecting patterns onto a calibration target and optimizing reprojection error across all devices. The baseline length scale is only known if the target dimensions are known, so **target dimensional accuracy sets the scale accuracy**.

For laser line scanners, calibration determines the laser plane equation in the camera frame:

$$\mathbf{n}_L\cdot\mathbf{X}+d_L=0$$

Points on the laser stripe are intersected with this plane using the camera ray to obtain 3D coordinates. Plane estimation requires observing the stripe on a target at several known poses.

#### Photogrammetry Calibration and Scale

Photogrammetry solves for camera parameters in a **self-calibrating bundle adjustment**, minimizing reprojection error over all cameras and points:

$$\min_{\{P_i\},\{\mathbf{X}_j\},K,\mathbf{d}}\ \sum_{i,j}\rho\!\left(\left\lVert\mathbf{x}_{ij}-\pi(P_i,\mathbf{X}_j)\right\rVert^2\right)$$

Because pure image-based reconstruction has an inherent **scale ambiguity**, metric scale must come from scale bars, coded targets with known separations, or surveyed control points. Accuracy improves with strong network geometry: convergent views with varied roll angles, high overlap, and well-distributed targets.

#### Turntable, Stage, and Tracker Calibration

- **Turntable axis calibration**: scan a known target at multiple rotation angles, then estimate the axis of rotation (a line in space) and verify rotation repeatability. A small axis tilt or offset produces systematic registration error that grows with part radius.
- **Positioning-stage calibration**: verify straightness and orthogonality of linear axes with reference artifacts.
- **Optical trackers and articulated arms** carry kinematic parameters that are calibrated against length standards, and their error typically grows with measurement volume.

#### Color and Radiometric Calibration

When texture or reflectance is used, calibrate white balance, exposure linearity, and (where relevant) lighting uniformity, using gray or color reference charts. This affects appearance accuracy, not dimensional accuracy.

#### Calibration Intervals and Triggers

| Trigger | Action |
| --- | --- |
| Manufacturer-recommended interval | Scheduled calibration or verification |
| Physical shock, drop, or transport | Verify immediately, recalibrate if needed |
| Lens, focus, or aperture changes | Full recalibration |
| Significant ambient temperature change | Warm-up and recheck with a reference |
| Verification measurement outside limits | Recalibrate and document |
| Software or firmware updates affecting algorithms | Re-verify against artifacts |

### Verification and Performance Evaluation

Calibration estimates parameters. **Verification** independently checks that the calibrated system meets its specification, using artifacts with known (calibrated) dimensions.

#### Reference Artifacts

| Artifact | What it tests |
| --- | --- |
| **Calibrated spheres** (single or on a bar) | Probing form error and size error, sphere-spacing (length measurement) error, and position of sphere centers |
| **Ball bar / multi-sphere plate** | Length measurement error across the volume and orientations |
| **Step gauge or gauge blocks** | Depth, step height, and linearity |
| **Flat reference plate (planarity artifact)** | Flatness error and local noise |
| **Cylinder or ring gauge** | Diameter, roundness, and cylindricity |
| **Cube or corner artifact** | Orthogonality and axis scale |
| **Freeform reference part** (calibrated on a CMM) | Realistic surface performance |
| **Scale bars with coded targets** | Photogrammetric scale and length accuracy |

#### Common Performance Metrics

| Metric | Definition | Notes |
| --- | --- | --- |
| **Probing form error** | Range of residuals when fitting a sphere to scanned points | Measures noise and local form fidelity |
| **Probing size error** | Difference between fitted and calibrated sphere diameter | Reveals systematic scale bias |
| **Sphere-spacing error** | Difference between measured and calibrated center-to-center distances | Primary length-accuracy indicator |
| **Flatness error** | Peak-to-valley or RMS residual of a plane fit | Sensitive to distortion and noise |
| **Repeatability** | Standard deviation of repeated measurements | Conditions must be stated |
| **Maximum permissible error (MPE)** | Specified upper limit of error | Manufacturer specification |

For a sphere fit to $n$ scanned points, form error is computed from radial residuals about the fitted center $\mathbf{c}$ and radius $r$:

$$e_i=\lVert\mathbf{p}_i-\mathbf{c}\rVert-r,\qquad \text{Form error}=\max_i e_i-\min_i e_i,\qquad \text{RMS}=\sqrt{\tfrac{1}{n}\sum_i e_i^2}$$

The length-measurement error between two sphere centers with measured distance $L_m$ and calibrated distance $L_c$ is:

$$E_L = L_m - L_c$$

Rather than a single number, a good evaluation reports errors across **many positions and orientations** within the measuring volume, since error is not uniform.

#### Standards and Guidelines

Optical 3D measuring systems are commonly evaluated under guidelines such as **VDI/VDE 2634 Part 2** (optical systems based on area scanning), and coordinate measuring system standards such as the **ISO 10360** series. Metrology organizations and industry bodies also publish guidance on traceability and uncertainty (for example, the ISO/IEC 17025 framework for calibration laboratories and the GUM approach to uncertainty expression). [Unverified] Specific part numbers, editions, and applicability to a given scanner technology should be confirmed against the current standards and the manufacturer's documentation.

### Measurement Uncertainty

An uncertainty budget combines contributions from the instrument, environment, object, and processing. For independent contributions $u_k$, the combined standard uncertainty is:

$$u_c=\sqrt{\sum_k u_k^2}$$

and the expanded uncertainty with coverage factor $k$ (commonly $k=2$, roughly 95 percent coverage for a normal distribution) is:

$$U=k\,u_c$$

Typical contributors:

| Contributor | Example |
| --- | --- |
| Scanner (calibration and verification) | Length-measurement error from artifact tests |
| Noise | Standard deviation of residuals on a flat or sphere |
| Registration | Residual of aligned targets or overlap RMSE |
| Surface condition | Bias from coating thickness or specular effects |
| Temperature | Thermal expansion of part and scanner, $\Delta L = \alpha\,L\,\Delta T$ |
| Fitting and processing | Fit residuals, smoothing bias |
| Operator and repeatability | Variation across repeat scans |

The thermal term follows from the linear expansion of the part with coefficient $\alpha$, length $L$, and temperature deviation $\Delta T$ from the reference temperature (conventionally 20 degrees Celsius in dimensional metrology):

$$\Delta L=\alpha\,L\,\Delta T$$

For example, an aluminum part ($\alpha \approx 23\times10^{-6}\,\text{K}^{-1}$) of length 200 mm that is 5 K above reference is about 0.023 mm longer, which can exceed the scanner's stated accuracy. Polymers expand more strongly, so printed parts are particularly sensitive.

[Inference] Treating these terms as independent is a simplification. Correlated errors (for example, a shared calibration error affecting many measurements) do not combine in quadrature. Where decisions depend on conformity to a tolerance, apply decision rules that account for uncertainty (guard bands) rather than comparing a single measured value directly to the limit.

A practical rule is the **test uncertainty ratio**: the measurement uncertainty should be a small fraction of the tolerance being verified. Ratios of around 1:4 to 1:10 are commonly cited as guidance. [Inference] The acceptable ratio depends on the quality system and risk tolerance.

### Common Scan Artifacts

| Artifact | Appearance | Cause | Remedy |
| --- | --- | --- | --- |
| **Noise / fuzzy surface** | Rough scatter around smooth surfaces | Sensor noise, speckle, low signal, long distance | Shorter distance, better exposure, averaging, filtering |
| **Holes / missing data** | Gaps in coverage | Occlusion, specular or dark surfaces, shadows | More viewpoints, matte coating, polarization |
| **Ghost / double surfaces** | Two offset layers | Registration error, drift, object movement, calibration error | Better registration, fixturing, recalibration, volumetric fusion |
| **Flying pixels / edge halo** | Stray points at depth discontinuities | Mixed signal from foreground and background | Edge filters, angle-based rejection |
| **Edge rounding** | Sharp edges appear softened | Finite spot size, smoothing, mesh resolution | Higher resolution, scan along the edge from multiple sides, fit primitives and intersect |
| **Multipath / interreflection artifacts** | Bulges or false surfaces in concave regions | Light bouncing between surfaces | Matte coating, cross-polarization, reduce projected area |
| **Subsurface scattering bias** | Surface appears deeper than reality (translucent materials) | Light penetrates and scatters | Opaque coating, correct measured offset |
| **Specular saturation** | Blown-out regions | Reflection into the sensor | Multi-exposure (HDR), angle change, spray |
| **Warping / banana effect** | Flat parts appear curved; long parts bend | Accumulated registration drift, calibration error, thermal change | Targets, global optimization, verify with a flat or long reference |
| **Scale error** | All dimensions off by a consistent ratio | Calibration, units, or scale reference error | Verify with a known length |
| **Stair-step / banding** | Periodic ridges | Stage steps, fringe phase error, rolling shutter, vibration | Calibration, global-shutter cameras, stable mounting |
| **Moiré / pattern artifacts** | Wave-like patterns | Interaction of projected pattern and sensor sampling | Adjust fringe frequency, change angle |
| **Texture bleed into geometry** | Color influences depth | Surface reflectance affects phase or centroid | Calibration of reflectance sensitivity, matte coating |
| **Meshing balloons / filled-in gaps** | Smooth surface where no data exist | Implicit reconstruction extrapolating over holes | Trim by sample support, rescan |
| **Staircase from decimation or low voxel resolution** | Faceted curved surfaces | Over-aggressive decimation or coarse TSDF voxels | Tolerance-controlled decimation, finer voxel size |
| **Coating thickness bias** | Systematic outward offset | Developer spray layer | Use thin, uniform coating; account for the offset |

Spray coatings add a layer whose thickness depends on the product, technique, and surface. Thicknesses on the order of micrometers to a few tens of micrometers are commonly reported for scanning sprays. [Unverified] The actual value varies by product and application, so measure it where the tolerance demands.

### Registration and Accumulated Error

When a scan is built from many views, registration errors accumulate. If each pairwise alignment has a small angular error $\epsilon$, the position error at a distance $R$ from the rotation center grows roughly as:

$$\delta \approx R\,\epsilon$$

and errors compound along a chain of $N$ registrations (for random independent errors, roughly with $\sqrt{N}$ growth, for systematic ones closer to linear). The consequence is **drift**, visible as a failure to close loops when returning to the starting view.

Mitigations:

| Strategy | Effect |
| --- | --- |
| Reference targets (markers) fixed to the part or surroundings | Anchors every view to a common frame and limits drift |
| Photogrammetric target network measured first | Provides a global accuracy backbone for the later scan |
| Tracker-based or arm-based scanning | Provides absolute positioning, with error tied to tracker accuracy |
| Pose graph optimization with loop closure | Distributes error across all views |
| Large overlap and diverse geometry | Better-conditioned alignment |
| Avoid degenerate geometry (large flats, symmetric cylinders) without targets | Prevents sliding along unconstrained directions |

### Practical Example: Evaluating Scanner Performance with a Sphere Bar

The example fits spheres to scanned data of a calibrated two-sphere bar and reports probing form error, size error, and sphere-spacing error. It uses NumPy and SciPy, and the API reflects common usage. File names, values, and units are placeholders.

```python
import numpy as np
from scipy.optimize import least_squares

def fit_sphere(points, r0=None):
    """Geometric (orthogonal-distance) sphere fit. Returns center, radius, residuals."""
    c0 = points.mean(axis=0)
    r_init = r0 if r0 is not None else np.linalg.norm(points - c0, axis=1).mean()

    def residuals(params):
        c, r = params[:3], params[3]
        return np.linalg.norm(points - c, axis=1) - r

    sol = least_squares(residuals, np.r_[c0, r_init])
    c, r = sol.x[:3], sol.x[3]
    return c, r, residuals(sol.x)

# Scanned points on each sphere (already segmented); placeholder file names
pts_a = np.loadtxt("sphere_a.xyz")
pts_b = np.loadtxt("sphere_b.xyz")

# Calibrated reference values from the artifact certificate (placeholders, mm)
ref_diameter = 25.000
ref_spacing  = 150.000

ca, ra, ea = fit_sphere(pts_a)
cb, rb, eb = fit_sphere(pts_b)

for name, r, e in (("A", ra, ea), ("B", rb, eb)):
    print(f"Sphere {name}: size error = {2*r - ref_diameter:+.4f} mm, "
          f"form error = {e.max() - e.min():.4f} mm, RMS = {np.sqrt((e**2).mean()):.4f} mm")

spacing = np.linalg.norm(ca - cb)
print(f"Sphere-spacing error = {spacing - ref_spacing:+.4f} mm")
```

**Output**

The script prints, for each sphere, the signed size error (fitted diameter minus certified diameter), the form error (peak-to-valley of radial residuals), and the RMS residual, then the signed sphere-spacing error. Actual values depend on the scanner, calibration state, coating, orientation, and data processing. To characterize a system rather than a single measurement, repeat across multiple positions and orientations of the artifact within the measuring volume, and report the maximum error and its dependence on position. Point selection matters: include only points well within the sphere cap that the scanner can see, and exclude edge regions near the visibility limit, which carry elevated error.

### Calibration and Verification Workflow

```mermaid
flowchart TD
    A[Warm up scanner and stabilize environment] --> B[Inspect optics, mounts, and coating of target surfaces]
    B --> C[Run calibration: camera, projector, laser plane, axes]
    C --> D{Reprojection error and parameter uncertainty acceptable?}
    D -- No --> C
    D -- Yes --> E[Scan certified reference artifacts at multiple positions and orientations]
    E --> F[Compute size, form, spacing, flatness errors]
    F --> G{Within manufacturer spec and project tolerance?}
    G -- No --> H[Diagnose: recalibrate, service, change setup]
    H --> C
    G -- Yes --> I[Record results, conditions, and uncertainty budget]
    I --> J[Scan the object with targets, coating, and planned overlap]
    J --> K[Register, merge, mesh, and measure deviation]
    K --> L{Artifacts or drift visible?}
    L -- Yes --> M[Rescan problem areas, add targets, improve technique]
    M --> J
    L -- No --> N[Report results with uncertainty and release data]
```

### Improving Accuracy in Practice

| Area | Recommended practice |
| --- | --- |
| Preparation | Let scanner and part reach thermal equilibrium; clean optics and part; remove contamination |
| Surface treatment | Use thin, uniform, removable matte coating on shiny or transparent parts; consider cross-polarization |
| Fixturing | Hold the part rigidly with minimal contact; avoid deformation; mark or add targets on fixtures instead of the part when contact is not allowed |
| Targets | Place non-coplanar, asymmetric reference targets; ensure several are visible in each view |
| Standoff and angle | Work within the optimal working distance; keep the angle of incidence moderate |
| Coverage | Plan views for overlap and for critical features; scan edges and holes from several directions |
| Exposure | Adjust for surface reflectivity; avoid saturation; use multiple exposures where supported |
| Environment | Control lighting, temperature, and vibration |
| Verification | Verify with artifacts before critical work; keep records |
| Processing | Use edge-preserving filtering and tolerance-controlled decimation; avoid over-smoothing |
| Cross-checking | Compare critical dimensions with calipers, micrometers, or a coordinate measuring machine (CMM) |
| Documentation | Record the scanner, settings, calibration date, coating, temperature, software versions, and operators |

### Accuracy Requirements for AM Applications

The required scan accuracy follows from the task.

| Application | Consideration |
| --- | --- |
| Visual replicas, figurines, artifacts | Moderate accuracy is generally acceptable; texture and surface detail matter more |
| Custom-fit products (orthotics, prosthetic sockets, wearables) | Accuracy relative to soft-tissue deformation and posture often dominates scanner error |
| Reverse engineering of functional parts | Needs enough accuracy for fits and interfaces; target uncertainty a small fraction of the tolerance |
| Inspection of printed parts versus CAD | Scanner uncertainty must be well below the process tolerance to be meaningful |
| Shrinkage and warpage compensation | Systematic scale and warp errors in the scan contaminate the measured distortion pattern |
| Dental and medical models | Often subject to regulatory and clinical accuracy requirements; follow applicable guidance |
| Large structures and tooling | Drift and thermal effects dominate; target networks are important |

A quick plausibility check is to compare the scanner's verified length error with the process capability being measured. If the printer's typical dimensional variation is comparable to the scanner's uncertainty, the scan cannot distinguish a good print from a poor one.

### Common Problems and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| All dimensions consistently too large or small | Scale or calibration error, wrong units, thermal effect | Verify with a certified length, recalibrate, check units and temperature |
| Flat surfaces appear curved | Lens distortion error, drift, or poor calibration | Recalibrate with varied poses; check against a flat artifact |
| Sphere-spacing error grows with distance | Scale or axis error, drift | Recalibrate; use a target network |
| Noisy data despite good calibration | Surface properties, exposure, distance, ambient light | Coating, exposure, closer standoff, shading |
| Missing data on shiny regions | Specular reflection | Matte coating, polarization, angle change |
| Double surfaces after merging | Registration residual or object movement | Improve fixturing, targets, and global optimization |
| Good global fit but a small feature is wrong | Local error hidden by global statistics | Check feature-level measurement against independent gauge |
| Edge dimensions biased | Edge rounding or mixed-pixel effects | Scan edges from multiple angles; fit adjacent surfaces and intersect |
| Results vary between days | Thermal drift, calibration drift, setup variation | Warm-up, standardized procedure, regular verification |
| Reprojection error low but 3D accuracy poor | Poorly constrained calibration, target error | Add varied target poses, use a better target, verify with artifacts |
| Coating makes parts non-conforming | Thickness not accounted for | Use thin coating; quantify and compensate where required |
| Handheld scan drifts on large flat part | Geometry lacks constraints | Add targets or distinctive fixtures |

### Practical Guidance

1. **Define the requirement first**: derive the needed uncertainty from the tolerance and the process, then select the scanner and method to meet it with margin.
2. **Know the spec conditions**: read how the manufacturer defines accuracy (volume, artifact, evaluation standard) and compare with your use case.
3. **Calibrate and verify**: after calibration, always verify with certified artifacts before critical measurement.
4. **Control the environment and the part**: temperature, light, vibration, fixturing, and surface condition often dominate the error.
5. **Use targets for large or multi-view scans** to bound drift.
6. **Separate bias from noise**: bias needs recalibration or correction, and noise needs better acquisition and averaging.
7. **Check at the feature level** and with an independent measurement for critical dimensions.
8. **Report results with uncertainty**, and apply guard bands when judging conformance.
9. **Maintain records** of calibration, verification, conditions, and processing so results are reproducible and traceable.

**Conclusion**

Scan accuracy depends on a chain of factors: the instrument and its calibration, the environment, the object's surface and geometry, the scanning strategy, and the processing pipeline. Calibration removes systematic instrument error, verification against traceable artifacts confirms that the system performs to specification, and an uncertainty budget translates that performance into confidence about measured values. Many artifacts (noise, holes, ghost surfaces, warping, edge rounding, multipath, and scale errors) have recognizable signatures and known remedies, but they are best prevented through preparation, targets, stable conditions, and careful technique rather than corrected afterward. Quoted specifications and the numeric ranges in this reference are starting points, since real accuracy is device, setup, and surface specific and should always be verified for the application at hand.

**Related Topics**

- Camera calibration (Zhang's method, distortion models, bundle adjustment)
- VDI/VDE 2634 and ISO 10360 acceptance and verification testing
- Measurement uncertainty (GUM), guard banding, and decision rules
- Photogrammetric target networks and scale bars
- Point cloud registration, pose graph optimization, and loop closure
- Cross-polarization, scanning sprays, and difficult-surface strategies
- Thermal effects and dimensional metrology reference conditions
- Reference artifacts: sphere bars, step gauges, and freeform calibration parts
- Deviation analysis and GD&T inspection from scan data
- Industrial CT scanning for internal geometry and its accuracy considerations