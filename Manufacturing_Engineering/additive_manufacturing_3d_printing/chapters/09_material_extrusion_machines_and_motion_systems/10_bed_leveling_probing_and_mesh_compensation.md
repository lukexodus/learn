## Bed Leveling, Probing and Mesh Compensation


### Purpose and Scope

In material extrusion (FDM/FFF), the first layer is deposited at a controlled distance between the nozzle tip and the build surface. If that distance varies across the bed, adhesion, line width and surface quality vary with it. Three techniques address this variation:

- **Leveling (tramming):** mechanically aligning the bed plane with the plane of nozzle travel.
- **Probing:** measuring the bed-to-nozzle distance with a sensor.
- **Mesh compensation:** applying software Z corrections, interpolated from a grid of probed heights, so the nozzle follows the real bed surface.

**Key Points**

- Leveling removes the large, linear error (tilt). Mesh compensation handles the small residual, non-planar error (bow, twist, local warp).
- Probe accuracy and repeatability set the floor for what mesh compensation can achieve.
- Firmware option names, defaults and behavior vary between versions. Verify details against the documentation for the installed release.

### Core Terminology

| Term | Definition |
| --- | --- |
| Tramming | Mechanically adjusting the bed (or gantry) so the bed plane is parallel to the XY motion plane. |
| Probe | A sensor that reports when the nozzle (or a sensor body) reaches a defined distance from the bed. |
| Z-offset | The nozzle-to-bed distance at the moment the probe triggers. It converts the probe's trigger event into the true first-layer height. |
| Probe offset (X/Y) | The horizontal displacement between the nozzle and the probe sensing point. |
| Mesh (height map) | A grid of measured Z deviations over the bed. |
| Interpolation | Estimating Z corrections between probed points. |
| Fade height | The Z height over which the correction is gradually reduced to zero. |
| Gantry leveling | Aligning independently driven Z motors or axes (Z-tilt, quad gantry leveling). |
| Babystepping | Small live Z adjustments during a print. |

### Why the First Layer Is Sensitive

The first layer typically has a height $h$ of about 0.2–0.3 mm, so a deviation of a few hundredths of a millimeter is a large fraction of the intended height. A common slicer model treats an extruded line as a rectangle with semicircular ends. For line width $w$ and layer height $h$, the cross-sectional area is:

$$A \approx h\,(w-h) + \pi\left(\frac{h}{2}\right)^2$$

For $h=0.2$ mm and $w=0.4$ mm, $A \approx 0.04 + 0.0314 = 0.0714$ mm². The slicer computes extrusion volume from this area. If the real gap differs from $h$, the deposited volume no longer matches the available space.

| Actual gap vs. intended | Typical result |
| --- | --- |
| Too large | Round, poorly bonded lines, gaps between lines, lifting or detachment. |
| Correct | Slightly flattened lines that fuse into a uniform, smooth surface. |
| Too small | Over-squish, ridged or rough top surface, elephant foot, extruder skipping, or nozzle scraping the bed. |

A commonly cited target is to hold the gap within roughly ±0.02–0.05 mm of the intended first-layer height [Inference: rule of thumb that depends on nozzle diameter, material and surface].

### Sources of Bed-to-Nozzle Error

1. **Bed tilt:** the bed is not parallel to the nozzle motion plane. This error is linear.
2. **Gantry tilt or racking:** the X-axis (or both Z screws) is out of level, so the nozzle plane itself is tilted. Racking in a dual-Z machine shows up as a twist in the mesh.
3. **Bed non-flatness:** manufacturing tolerance, warped plates, or uneven adhesive or magnetic sheets.
4. **Thermal effects:** a heated aluminum bed grows in-plane by $\Delta L = \alpha L \Delta T$. For aluminum ($\alpha \approx 23\times10^{-6}$ K⁻¹), a 250 mm span heated by 60 K grows by about $23\times10^{-6}\times250\times60 \approx 0.35$ mm. Temperature gradients can also bow the bed.
5. **Frame and gantry thermal drift:** enclosure or chamber heating can shift Z reference by tens of microns over time [Inference: magnitude depends on frame material and design].
6. **Probe errors:** noise, thermal drift, trigger-angle dependence and surface-material dependence.
7. **Mechanical compliance:** flex in a nozzle-contact setup or a probe mount, and a nozzle with plastic residue.

### Mechanical Leveling (Tramming)

Tramming reduces the correction the mesh must absorb. Common methods:

- **Paper or feeler-gauge method:** heat the bed, move the nozzle to each adjustment point, and tune each screw until the gauge drags with light, uniform resistance.
- **Probe-assisted tramming:** the firmware probes each screw location and reports the correction, such as Klipper's `SCREWS_TILT_CALCULATE` or Marlin's assisted-leveling menus.
- **Three-point kinematic mounting:** three supports define a plane exactly. This avoids the over-constraint of four screws on a bed that is not perfectly flat.

**Example**

A four-screw bed with M3 adjusters (thread pitch 0.5 mm per revolution) is probed at its screw locations. Heights are measured as bed height relative to the front-left screw, where positive means the bed surface is higher and closer to the nozzle. The sign convention varies between firmware.

| Screw | Relative height (mm) | Correction (mm) | Turns = correction / 0.5 | Angle |
| --- | --- | --- | --- | --- |
| Front-left (reference) | 0.00 | 0.00 | 0.00 | 0° |
| Front-right | +0.10 | lower by 0.10 | 0.20 | 72° |
| Rear-right | +0.15 | lower by 0.15 | 0.30 | 108° |
| Rear-left | +0.05 | lower by 0.05 | 0.10 | 36° |

Klipper reports adjustments as clock-face values, where one full turn is 60 minutes. A 0.20-turn correction would appear as `00:12`.

Klipper configuration for screw-based tramming:



```
[screws_tilt_adjust]
screw1: 30, 30
screw1_name: front left
screw2: 200, 30
screw2_name: front right
screw3: 200, 200
screw3_name: rear right
screw4: 30, 200
screw4_name: rear left
horizontal_move_z: 10
speed: 150
screw_thread: CW-M3
```

### Probe Technologies

| Type | Sensing principle | Strengths | Limitations | Examples |
| --- | --- | --- | --- | --- |
| Deployable mechanical probe | A servo-driven pin touches the bed. A magnet and Hall sensor detect pin displacement. | Works on any surface material and is widely supported. | Mechanical wear, deploy/stow time, offset from nozzle. | BLTouch and clones |
| Inductive | Detects metal near the sensor face through an oscillator shift. | Simple, fast, no moving parts. | Needs a conductive target. Trigger distance drifts with temperature and varies with the target. | LJ12A3-class sensors, PINDA-type probes |
| Capacitive | Detects capacitance change near the target. | Can sense non-metallic targets. | Sensitive to humidity, temperature and nearby materials. | Generic capacitive proximity sensors |
| Dockable microswitch | A mechanical switch on a retractable carriage. | Low cost, repeatable. | Needs dock/undock hardware and macros. | Klicky-style probes |
| Nozzle-contact | A switch or flexure in the toolhead triggers when the nozzle touches the bed. | No XY probe offset, so it measures the surface the nozzle actually sees. | Nozzle cleanliness matters. Residue produces false heights. | Voron Tap-style probes |
| Load cell / strain gauge | Measures force on the nozzle or hotend assembly. | No XY offset and a very small trigger force. | Needs calibration and temperature handling. Details are vendor-dependent. | Load-cell toolheads |
| Eddy current | Measures coil impedance or frequency shift against a conductive bed to estimate distance. | Supports fast scanning without stopping, so dense meshes are cheap. | Needs a calibrated frequency-to-height model, a conductive bed, and temperature compensation. | Beacon- or Cartographer-style probes |

Nozzle-contact and load-cell probes are often run with the nozzle at a reduced temperature so that oozing plastic does not corrupt the reading. The exact temperature is vendor-dependent.

### Probe Geometry and Offsets

Because most probes sit beside the nozzle, the nozzle must be moved to a position shifted by the offset in order to probe a given bed location. If the probe is at $(x_{off}, y_{off})$ relative to the nozzle, then probing bed location $(x, y)$ requires the nozzle at $(x - x_{off},\; y - y_{off})$. Two consequences follow:

- The meshable region is bounded by the probe's reachable positions, not the nozzle's. Mesh bounds in some firmwares are specified in probe coordinates.
- A tilted gantry combined with an offset probe produces a systematic error (an Abbe-type error). For a probe offset $d$ and gantry tilt angle $\varphi$, the error is approximately $\Delta z \approx d\sin\varphi$. With $d=25$ mm and $\varphi=0.1^\circ$: $25\times0.001745 \approx 0.044$ mm.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 270" width="640" height="270" role="img">
<title>Mesh compensation concept (svg_diagram)</title>
<rect width="640" height="270" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold">Mesh Compensation Concept (svg_diagram)</text>
<line x1="40" y1="190" x2="600" y2="190" stroke="#888888" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="44" y="184" font-family="sans-serif" font-size="11" fill="#666666">Ideal plane</text>
<path d="M60 200 C 100 182, 130 172, 170 170 S 250 156, 280 158 S 350 178, 390 184 S 470 210, 500 214 S 560 196, 580 200" fill="none" stroke="#c0392b" stroke-width="3" />
<polyline points="60,164 170,134 280,122 390,148 500,178 580,164" fill="none" stroke="#1e8449" stroke-width="2.5" />
<polygon points="270,92 290,92 290,104 285,122 275,122 270,104" fill="#7f8c8d" />
<text x="280" y="86" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Nozzle</text>
<circle cx="60" cy="200" r="4" fill="#2c3e50" />
<circle cx="170" cy="170" r="4" fill="#2c3e50" />
<circle cx="280" cy="158" r="4" fill="#2c3e50" />
<circle cx="390" cy="184" r="4" fill="#2c3e50" />
<circle cx="500" cy="214" r="4" fill="#2c3e50" />
<circle cx="580" cy="200" r="4" fill="#2c3e50" />
<text x="60" y="226" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#2c3e50">P1</text>
<text x="170" y="196" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#2c3e50">P2</text>
<text x="280" y="184" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#2c3e50">P3</text>
<text x="390" y="210" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#2c3e50">P4</text>
<text x="500" y="240" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#2c3e50">P5</text>
<text x="580" y="226" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#2c3e50">P6</text>
<line x1="420" y1="152" x2="420" y2="190" stroke="#444444" stroke-width="1.2" />
<text x="428" y="174" font-family="sans-serif" font-size="11" fill="#444444">gap h (constant)</text>
<line x1="60" y1="252" x2="90" y2="252" stroke="#c0392b" stroke-width="3" />
<text x="96" y="256" font-family="sans-serif" font-size="11" fill="#444444">Actual bed surface</text>
<line x1="230" y1="252" x2="260" y2="252" stroke="#1e8449" stroke-width="2.5" />
<text x="266" y="256" font-family="sans-serif" font-size="11" fill="#444444">Compensated nozzle path</text>
<circle cx="450" cy="252" r="4" fill="#2c3e50" />
<text x="460" y="256" font-family="sans-serif" font-size="11" fill="#444444">Probe point</text>
</svg>

**Sign conventions.** Klipper's `z_offset` is the nozzle-to-bed distance when the probe triggers, which is positive for a typical probe that triggers while the nozzle is still above the bed. Marlin's probe Z offset is the trigger point relative to the nozzle, which is typically negative for the same physical situation. Treat the two as opposite in sign [behavior may vary by firmware version].

### Probe Quality Metrics

- **Repeatability:** the spread of repeated probes at one point. It is estimated by the sample standard deviation:

$$\sigma=\sqrt{\frac{1}{n-1}\sum_{i=1}^{n}\left(z_i-\bar{z}\right)^2}$$

- **Accuracy:** how close the average reading is to the true surface height. It depends on calibration and on the surface material.
- **Drift:** change in trigger height with probe or bed temperature, or over time.
- **Surface dependence:** the same bed with different sheets (glass, textured PEI, spring steel) can shift trigger height for inductive and capacitive probes.

Klipper's `PROBE_ACCURACY` reports range, minimum, maximum, average, median and standard deviation over repeated probes. As a rule of thumb, mesh features smaller than a few times $\sigma$ are indistinguishable from noise [Inference].

### Z-Offset Calibration

The Z-offset ties the probe's trigger event to the actual nozzle-to-bed gap. Common calibration methods:

1. **Paper test:** with the bed at print temperature, lower the nozzle until a sheet of paper drags lightly. Record that position as the offset.
2. **Live adjustment during a first-layer print:** print a large single-layer pattern and babystep Z while watching the line quality.
3. **Nozzle-contact probes:** the offset is mostly the compensation for nozzle flex and trigger force, and is usually small.

Calibrate hot, with the bed at printing temperature and the nozzle clean. A cold calibration followed by a hot print will typically shift the first-layer height because of thermal expansion and probe drift.

**Example**

A first-layer test prints single-layer squares at the four corners and the center. If the corners are well-formed while the center shows scraped, ridged lines, the bed has a central bulge that the mesh is not capturing. If all five squares are uniformly too thin or too thick, the Z-offset is wrong rather than the mesh.

### Multi-Motor Gantry Leveling

When the X gantry is carried by two or more independent Z motors, each leadscrew can be adjusted in software so the gantry becomes parallel to the bed:

- **Z-tilt (two motors):** probe near each motor, compute the height difference, and move the motors differentially. Repeat until the residual is under a tolerance.
- **Quad gantry leveling:** four independent Z motors are probed at four points and adjusted to remove tilt and twist.

Klipper configuration for a two-motor Z-tilt:



```
[z_tilt]
z_positions:
    -50, 18
    150, 348
    350, 18
points:
    30, 5
    150, 245
    270, 5
speed: 80
horizontal_move_z: 10
retries: 5
retry_tolerance: 0.0075
```

Marlin provides this through `Z_STEPPER_AUTO_ALIGN` and the `G34` command. RepRapFirmware uses `G32` (running `bed.g`) with `M671` defining leadscrew positions. Gantry leveling should be run before mesh probing, since it changes the plane the mesh is measured against.

### Mesh Compensation Theory

#### Grid Sampling

The probe visits an $N_x \times N_y$ grid. The spacing should be small enough to resolve the bed's features. As a sampling heuristic, spacing should be no larger than half the shortest wavelength of the warp that matters [Inference]. For a 220 mm span with 5 points per axis, the spacing is 55 mm.

Probe time scales with point count. A 7×7 grid has 49 points, and at roughly 3 s per point the run takes about 2.5 minutes [Inference: depends on probe speed, travel speed and sample count].

#### Plane Fit

A first step is fitting a plane to the data in the least-squares sense:

$$\min_{a,b,c}\sum_{i=1}^{n}\left(z_i-(ax_i+by_i+c)\right)^2$$

The plane is $z = ax + by + c$, and the tilt angle is:

$$\theta=\arctan\left(\sqrt{a^2+b^2}\right)$$

Residuals after subtracting the plane show the non-planar shape that the mesh must handle.

#### Interpolation

Between probed points the firmware estimates corrections. For a cell with corner heights $z_{00}, z_{10}, z_{01}, z_{11}$ and normalized coordinates $t_x, t_y \in [0,1]$, bilinear interpolation gives:

$$z(t_x,t_y)=(1-t_x)(1-t_y)z_{00}+t_x(1-t_y)z_{10}+(1-t_x)t_y z_{01}+t_x t_y z_{11}$$

**Example**

With $z_{00}=0.00$, $z_{10}=0.06$, $z_{01}=0.04$, $z_{11}=0.12$ mm at $t_x=0.25$, $t_y=0.5$:

$$z=0.375(0.00)+0.125(0.06)+0.375(0.04)+0.125(0.12)=0.0375\ \text{mm}$$

Other interpolation schemes:

- **Bicubic:** smooth surfaces with continuous slope, usually needing at least four points per axis. It can overshoot slightly between points.
- **Lagrange polynomial:** high-order polynomials can oscillate near the edges (Runge's phenomenon), which is why implementations limit the point count. Klipper's documentation limits Lagrange to about six probed points per axis [verify against the installed version].

#### Fade

Applying the full correction at every layer would reproduce the bed's warp throughout the print. Fade reduces the correction linearly between a start height $z_s$ and an end height $z_e$:

$$c(z)=c_0\left(1-\frac{z-z_s}{z_e-z_s}\right),\quad z_s\le z\le z_e$$

Below $z_s$ the full correction applies, and above $z_e$ none does.

**Example**

With $c_0=0.20$ mm, $z_s=1$ mm and $z_e=10$ mm, at $z=5.5$ mm the factor is $1-\frac{4.5}{9}=0.5$, so the applied correction is 0.10 mm. A long fade preserves flat upper layers poorly if the bed is warped. A very short fade can leave a visible step in the model. Fade heights of about 5–10 mm are common starting points [Inference].

#### Move Splitting and Adaptive Meshing

Corrections are applied to long moves by splitting them into short segments so Z can vary smoothly along the move. Adaptive meshing probes only the region covered by the objects to be printed, which shortens probing time while keeping resolution where it matters.

### Firmware Implementations

#### Klipper



```
[probe]
pin: ^PA1
x_offset: 0
y_offset: 25.0
z_offset: 1.20
speed: 5.0
lift_speed: 10.0
samples: 3
samples_result: median
sample_retract_dist: 2.0
samples_tolerance: 0.010
samples_tolerance_retries: 3

[bed_mesh]
speed: 150
horizontal_move_z: 5
mesh_min: 20, 30
mesh_max: 200, 210
probe_count: 7, 7
algorithm: bicubic
mesh_pps: 2, 2
fade_start: 1
fade_end: 10
fade_target: 0
```

Useful commands:

| Command | Purpose |
| --- | --- |
| `PROBE_ACCURACY` | Measure probe repeatability at the current location. |
| `PROBE_CALIBRATE` | Interactive Z-offset calibration (followed by `SAVE_CONFIG`). |
| `BED_MESH_CALIBRATE` | Probe and build a mesh (with `ADAPTIVE=1` for an adaptive region where supported). |
| `BED_MESH_PROFILE SAVE=name` / `LOAD=name` | Store and recall named meshes. |
| `BED_MESH_OUTPUT` | Print the current mesh values. |
| `BED_MESH_CLEAR` | Disable compensation. |

A print-start macro fragment:



```
G28
Z_TILT_ADJUST
G28 Z
BED_MESH_CALIBRATE ADAPTIVE=1
```

#### Marlin



```
#define AUTO_BED_LEVELING_BILINEAR
#define GRID_MAX_POINTS_X 5
#define NOZZLE_TO_PROBE_OFFSET { 0, 25, -1.2 }
#define PROBING_MARGIN 10
#define MULTIPLE_PROBING 2
#define Z_SAFE_HOMING
#define ENABLE_LEVELING_FADE_HEIGHT
#define DEFAULT_LEVELING_FADE_HEIGHT 10.0
#define RESTORE_LEVELING_AFTER_G28
```

Print-start G-code sequence:



```
G28
G34
G29
M420 S1 Z10
```

`G34` applies only if `Z_STEPPER_AUTO_ALIGN` is enabled. `M420 S1 Z10` enables leveling with a 10 mm fade height, `M420 V1 T1` prints the mesh, `M851 Z-1.20` sets the probe Z offset, and `M290 Z0.02` applies a live babystep. Marlin's Unified Bed Leveling (UBL) provides a richer workflow: `G29 P1` probes, `G29 P3` fills unprobed points, `G29 S1` saves, `G29 A` activates, and `G26` prints a validation pattern.

#### RepRapFirmware



```
M557 X20:200 Y30:210 S45
G29
G29 S1
M376 H10
```

`M557` defines the probe grid, `G29` probes and writes `heightmap.csv`, `G29 S1` loads a saved height map, and `M376 H10` sets the taper height. `G29 S2` clears the compensation.

### Workflow

```mermaid
flowchart TD
    A[Heat bed and chamber to print temperature] --> B[Heat soak for thermal stabilization]
    B --> C[Home all axes]
    C --> D{Multi-motor Z?}
    D -- Yes --> E[Z tilt adjust or quad gantry leveling]
    D -- No --> F[Optional tram check]
    E --> G[Re-home Z]
    F --> G
    G --> H[Probe grid or adaptive mesh]
    H --> I[Validate mesh range and noise]
    I --> J{Within tolerance?}
    J -- No --> K[Diagnose mechanical or probe fault]
    K --> C
    J -- Yes --> L[Apply mesh with fade]
    L --> M[Print first layer with verified Z offset]
```

### Mesh Analysis Example

The following script fits a plane to a probed grid and reports how much of the variation is tilt versus residual shape. Values are bed height relative to the reference, in mm.

```python
import numpy as np

# Rows correspond to Y positions, columns to X positions (mm of height).
mesh = np.array([
    [0.000, 0.040, 0.090],
    [0.020, 0.075, 0.120],
    [0.050, 0.100, 0.160],
])
xs = np.linspace(20, 200, mesh.shape[1])
ys = np.linspace(30, 210, mesh.shape[0])
X, Y = np.meshgrid(xs, ys)

A = np.column_stack([X.ravel(), Y.ravel(), np.ones(X.size)])
(a, b, c), *_ = np.linalg.lstsq(A, mesh.ravel(), rcond=None)
residual = mesh.ravel() - A @ np.array([a, b, c])
tilt_deg = np.degrees(np.arctan(np.hypot(a, b)))

print(f"Plane: a={a:.3e}, b={b:.3e}, c={c:.4f}")
print(f"Tilt: {tilt_deg:.3f} deg")
print(f"Total range: {np.ptp(mesh):.3f} mm")
print(f"Residual range: {np.ptp(residual):.3f} mm")
print(f"Residual RMS: {np.sqrt(np.mean(residual**2)):.4f} mm")
```

**Output**



```
Plane: a=5.556e-04, b=3.333e-04, c=-0.0283
Tilt: 0.037 deg
Total range: 0.160 mm
Residual range: 0.010 mm
Residual RMS: 0.0042 mm
```

**Interpretation:** the total range of 0.160 mm is almost entirely planar tilt, since the non-planar residual spans only 0.010 mm. Tramming or gantry leveling would remove most of the 0.160 mm, and the mesh would then only need to handle a residual on the order of 0.01 mm.

### Interpreting Mesh Patterns

| Pattern | Likely cause | Action |
| --- | --- | --- |
| Uniform tilt | Bed or gantry out of level. | Tram the bed, or run Z-tilt or QGL. |
| Bowl or dome | Thermal bowing, or a warped heater plate. | Compare hot and cold meshes. Consider a flatter plate or heat soak. |
| Saddle or twist | Gantry racking, or a twisted bed. | Re-level the gantry. Check Z-motor synchronization. |
| Row-wise stripes | X-axis flex or a loose carriage. | Inspect the rail and the carriage preload. |
| Random scatter | Probe noise, vibration, or a dirty nozzle. | Run `PROBE_ACCURACY`, add samples, clean the nozzle. |
| Edge outliers | Proximity effects (screws, magnets, clips) on inductive probes. | Reduce mesh bounds or relocate hardware. |
| Cold and hot meshes differ | Thermal expansion or probe drift. | Mesh hot after soaking, and re-check Z-offset hot. |

Rough thresholds: a mesh range below roughly 0.1 mm is often considered healthy, and a range above roughly 0.3 mm suggests mechanical problems that mesh compensation should not be asked to hide [Inference: rule of thumb that varies by machine and material].

### Troubleshooting

| Symptom | Likely causes | Actions |
| --- | --- | --- |
| First layer is good at the center but fails at the edges | Mesh bounds too narrow, or a bow beyond mesh resolution. | Widen the mesh, add points, check the bed. |
| First layer good until the nozzle heats up | Thermal drift of the probe or the frame. | Heat soak, probe hot, check probe temperature behavior. |
| Z-offset must be re-tuned every print | Probe drift, loose probe mount, dirty nozzle. | Secure the mount, clean the nozzle, run repeatability tests. |
| Probe results vary between runs | Electrical noise, slow or inconsistent trigger. | Check wiring and grounding, lower probe speed, add samples. |
| Wavy first layer after mesh | Interpolation overshoot, or too coarse a grid. | Change the algorithm, increase points, check probe noise. |
| Nozzle scrapes the bed after a long probe run | Mesh stale or cleared by a homing command. | Confirm the mesh is active after homing and before printing. |

### Best Practices

- Probe and calibrate at print temperature, after a consistent heat-soak time.
- Fix mechanical problems first. Treat the mesh as a refinement.
- Keep the nozzle clean, especially with nozzle-contact probes.
- Re-run the mesh when the bed surface, nozzle or probe hardware changes.
- Re-home after leveling, and make sure the mesh is active during the print.
- Validate with a first-layer test pattern across the whole bed.
- Use a short fade height unless the bed's warp is meant to be followed.
- Store named mesh profiles for different bed temperatures if the printer is used with several materials.

**Conclusion**

Bed leveling, probing and mesh compensation form a chain. Tramming and gantry leveling remove the large linear error, the probe supplies the measurement, and mesh compensation absorbs the remaining non-planar variation. The quality of the result is limited by the probe's repeatability, the calibrated Z-offset, and thermal stability. A well-built machine needs only a small mesh correction, and a large mesh range is a signal to investigate the mechanics.

**Related Topics**

- Z-axis mechanics: leadscrews, step quantization and layer-height selection
- Thermal management of heated beds and enclosures
- Build surfaces and adhesion: PEI, glass, textured spring steel
- Delta printer auto-calibration (endstops, tower angles, radius)
- Input shaping and motion-system tuning
- First-layer inspection and closed-loop calibration
- Extruder calibration and flow control
- Firmware configuration for Klipper, Marlin and RepRapFirmware