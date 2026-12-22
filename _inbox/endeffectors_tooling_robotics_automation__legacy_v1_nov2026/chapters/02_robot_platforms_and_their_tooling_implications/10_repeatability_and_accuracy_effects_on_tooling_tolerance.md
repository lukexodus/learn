## Repeatability and Accuracy Effects on Tooling Tolerance

### Overview

**Repeatability** is how closely a robot returns to the same pose when commanded to the same pose repeatedly under the same conditions. **Accuracy** (absolute positioning accuracy) is how close the attained pose is to a pose commanded in space. ISO 9283 (manipulating industrial robots, performance criteria and related test methods) defines both and specifies how to measure them.

**Tooling tolerance** has two related meanings in end-effector design:

1. The allowable deviation in position and orientation between the tool and the process (a hole, a pocket, a seam, a conveyor part) before the process fails.
2. The dimensional and geometric tolerances placed on the tool itself (mounting interface, locating pins, finger geometry, the features that define the Tool Center Point, or TCP).

The robot's repeatability and accuracy consume part of the process tolerance. What remains must cover the tool, the gripper, the tool changer, the part, and the fixture. A tool design is only as good as the error budget behind it.

**Key Points**

- Repeatability governs **taught** points approached the same way each time. Accuracy governs **programmed, offline-generated, or sensor-corrected** points.
- Datasheet values are measured under standardized conditions (rated load, defined speed, thermal state). Installed performance is often worse.
- Angular errors are multiplied by tool length, so a long tool turns a small wrist error into a larger tip error.
- Tool-side contributors (TCP calibration, changer repeatability, finger deflection, thermal growth) often exceed the robot's own repeatability.
- Systematic errors can be calibrated out. Random errors can only be absorbed by tolerance, compliance, or sensing.
- A statistical (root-sum-square) stack-up is realistic only for independent, random errors. Systematic terms should be added linearly or removed.
- A common design target is a total error stack of roughly 25 to 50 percent of the process tolerance [common practice, not a standard requirement].

### Definitions and Metrics

| Term | Meaning |
| --- | --- |
| **Resolution** | Smallest commanded or measurable increment. It is not a statement about accuracy or repeatability. |
| **Pose** | Position plus orientation of the flange or TCP. |
| **Pose accuracy ($AP_P$, $AP_a$)** | Deviation between a commanded pose and the mean of the attained poses (position and orientation parts). |
| **Pose repeatability ($RP$, $RP_a$)** | Scatter of attained poses around their own mean when the same pose is commanded repeatedly. |
| **Distance accuracy / repeatability** | Same ideas applied to the distance between two poses rather than an absolute pose. |
| **Path accuracy / repeatability** | Deviation of the traced path from the commanded path in continuous-path motion, and the scatter of that path between runs. |
| **Positioning stabilization time and overshoot** | Time to settle within a band after a move, and the transient excursion past the target. |
| **Multi-directional pose accuracy variation** | How much accuracy changes when the same pose is approached from different directions. |
| **TCP** | The working point of the tool, defined as an offset from the flange. |

#### ISO 9283 Statistics

The standard's test (typically 30 cycles per pose, at the rated load, at several test points) computes the barycenter of the attained positions:

$$\bar{x}=\frac{1}{n}\sum_{j=1}^{n}x_j,\qquad \bar{y}=\frac{1}{n}\sum_{j=1}^{n}y_j,\qquad \bar{z}=\frac{1}{n}\sum_{j=1}^{n}z_j$$

**Position accuracy** is the distance from the commanded point $(x_c,y_c,z_c)$ to the barycenter:

$$AP_P=\sqrt{(\bar{x}-x_c)^2+(\bar{y}-y_c)^2+(\bar{z}-z_c)^2}$$

**Position repeatability** uses the distances $l_j$ of each attained point from the barycenter:

$$l_j=\sqrt{(x_j-\bar{x})^2+(y_j-\bar{y})^2+(z_j-\bar{z})^2},\qquad \bar{l}=\frac{1}{n}\sum_{j=1}^{n}l_j$$



$$S_l=\sqrt{\frac{\sum_{j=1}^{n}(l_j-\bar{l})^2}{n-1}},\qquad RP=\bar{l}+3S_l$$

$RP$ is the radius of a sphere centered on the barycenter. Orientation repeatability is reported per rotation axis as $RP_a=\pm 3S_a$. Test point locations, load, speed, and the number of cycles are defined by the standard, so confirm details against the edition your supplier cites.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 350" width="640" height="350" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="350" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">ISO 9283 Pose Accuracy and Repeatability (svg_diagram)</text>
<rect x="40" y="40" width="560" height="220" fill="#f6f8fb" stroke="#cccccc" />
<circle cx="381" cy="172" r="46" fill="#e3eefb" stroke="#2a4f9a" stroke-width="1.5" stroke-dasharray="5,3" />
<g fill="#2a4f9a">
<circle cx="366" cy="152" r="3" />
<circle cx="392" cy="158" r="3" />
<circle cx="404" cy="176" r="3" />
<circle cx="385" cy="194" r="3" />
<circle cx="360" cy="185" r="3" />
<circle cx="372" cy="170" r="3" />
<circle cx="395" cy="172" r="3" />
<circle cx="378" cy="162" r="3" />
<circle cx="410" cy="150" r="3" />
<circle cx="355" cy="164" r="3" />
<circle cx="388" cy="185" r="3" />
<circle cx="368" cy="198" r="3" />
</g>
<line x1="381" y1="172" x2="410.6" y2="136.8" stroke="#2a4f9a" stroke-width="1.5" />
<text x="418" y="134" font-size="11" fill="#2a4f9a">RP</text>
<line x1="296" y1="172" x2="375" y2="172" stroke="#a02020" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="318" y="164" text-anchor="middle" font-size="11" fill="#a02020">AP_p</text>
<line x1="280" y1="172" x2="300" y2="172" stroke="#c02020" stroke-width="2" />
<line x1="290" y1="162" x2="290" y2="182" stroke="#c02020" stroke-width="2" />
<circle cx="290" cy="172" r="6" fill="none" stroke="#c02020" stroke-width="1.5" />
<polygon points="381,166 387,172 381,178 375,172" fill="#111111" />
<text x="381" y="116" text-anchor="middle" font-size="11" fill="#111111">Attained poses (illustrative scatter, 30 cycles in a standard test)</text>
<text x="290" y="204" text-anchor="middle" font-size="11" fill="#c02020">Commanded pose</text>
<line x1="50" y1="278" x2="68" y2="278" stroke="#c02020" stroke-width="2" />
<line x1="59" y1="269" x2="59" y2="287" stroke="#c02020" stroke-width="2" />
<circle cx="59" cy="278" r="5" fill="none" stroke="#c02020" stroke-width="1.5" />
<text x="76" y="282" font-size="11" fill="#111111">Commanded pose</text>
<polygon points="215,272 221,278 215,284 209,278" fill="#111111" />
<text x="229" y="282" font-size="11" fill="#111111">Barycenter of attained poses</text>
<circle cx="395" cy="278" r="3" fill="#2a4f9a" />
<text x="404" y="282" font-size="11" fill="#111111">Attained pose</text>
<circle cx="500" cy="278" r="7" fill="#e3eefb" stroke="#2a4f9a" stroke-width="1.2" stroke-dasharray="3,2" />
<text x="512" y="282" font-size="11" fill="#111111">RP sphere (circle in 2-D)</text>
<text x="40" y="306" font-size="11" fill="#111111">AP_p: distance from the commanded pose to the barycenter (systematic error).</text>
<text x="40" y="322" font-size="11" fill="#111111">RP: radius around the barycenter, mean distance + 3 standard deviations (random error).</text>
<text x="40" y="338" font-size="11" fill="#111111">A single attempt lands at roughly the systematic offset plus a random scatter.</text>
</svg>

### Systematic Versus Random Error

Any single attempt at reaching a pose lands at approximately:

$$\vec{e}\approx\vec{e}_{sys}+\vec{e}_{rand}$$

| Aspect | Systematic error (accuracy) | Random error (repeatability) |
| --- | --- | --- |
| Behavior | Consistent offset for a given pose and conditions | Scatter from attempt to attempt |
| Typical causes | Kinematic parameter errors, joint zero offsets, TCP error, tool mounting offset, gravity-induced deflection | Backlash and hysteresis, servo noise, encoder quantization, friction variation, thermal fluctuation, changer seating variation |
| Can be calibrated out | Largely yes | No |
| How to handle | Calibration, compensation, touch-up, closed-loop sensing | Tolerance, compliance, lead-in geometry, sensing |

#### Programming Method Determines Which Error Dominates

| Method | Dominant error | Tooling implication |
| --- | --- | --- |
| **Teach and playback** at the real fixture | Repeatability, plus teaching error | Excellent for tight placement relative to that fixture. Sensitive to fixture shifts and to any tool change that moves the TCP. |
| **Offline programming** from CAD | Absolute accuracy, plus cell and tool calibration error | Uncalibrated programs commonly need touch-up. Accuracy and TCP calibration dominate the budget. |
| **Calibrated offline programming** | Residual accuracy after calibration | Budget depends on calibration quality and on how far the pose is from the calibrated region. |
| **Vision-guided** (eye-in-hand or fixed camera) | Camera and hand-eye calibration, plus repeatability | Corrects part pose uncertainty. Robot systematic errors near the correction point are partly compensated. |
| **Sensor-guided or search** (touch, force, laser) | Sensor resolution and repeatability | Removes much positional uncertainty at the cost of cycle time. |

### Typical Magnitudes

The ranges below are order-of-magnitude values for typical product classes. [Inference: compiled from general industry experience, not from any specific vendor. Real values depend on model, payload, reach, speed, and configuration. Always use the data sheet and your own measurements.]

| Platform | Datasheet repeatability class | Absolute accuracy class |
| --- | --- | --- |
| 6-axis industrial arm | about ±0.02 to ±0.1 mm | Uncalibrated: often several tenths of a mm to a few mm. Calibrated: often a few tenths of a mm or better. |
| Collaborative robot | about ±0.02 to ±0.1 mm | Typically no better than industrial arms, and often worse |
| SCARA | about ±0.005 to ±0.05 mm | Better in-plane than 6-axis arms, still well above repeatability |
| Delta / parallel | about ±0.01 to ±0.1 mm | Depends strongly on calibration |
| Cartesian / gantry | about ±0.005 to ±0.05 mm | Depends on axis straightness, squareness, thermal growth, and scale accuracy |
| Mobile base docking (AMR) | Millimeter-class without fiducial refinement | Arm repeatability is small compared with base positioning error |

The gap between repeatability and accuracy is often an order of magnitude or more on arms. That gap is why an offline-programmed tool path can miss by far more than the repeatability figure suggests.

### Sources of Error at the Tool Tip

| Category | Source | Nature | Common mitigation |
| --- | --- | --- | --- |
| **Robot** | Kinematic parameter errors (link lengths, zero offsets) | Systematic, position dependent | Kinematic calibration |
|  | Gear backlash and lost motion | Random and direction dependent | Consistent approach direction, final move in one direction |
|  | Joint and link compliance under load and posture | Systematic, load dependent | Correct payload data, calibration with the real tool |
|  | Servo noise, encoder quantization | Random | Controller tuning |
|  | Thermal drift during warm-up | Systematic, time dependent | Warm-up routine, periodic re-measurement |
|  | Settling and vibration | Random and transient | In-position wait, lower acceleration |
| **Tool** | TCP calibration error | Systematic | Better calibration method, TCP measurement device |
|  | Tool-to-flange mounting repeatability | Random on re-mount, systematic otherwise | Dowel pins, spigot, re-calibrate after removal |
|  | Quick changer coupling repeatability | Random | Precision changer, re-calibrate per tool, hard stops |
|  | Gripper centering repeatability | Random | Self-centering design, quality grippers |
|  | Finger and structure deflection | Systematic (grip-force dependent) | Stiffer fingers, shorter overhang |
|  | Thermal expansion of tool | Systematic, temperature dependent | Low-CTE materials, symmetric design |
|  | Wear of fingers, pins, locking elements | Systematic drift | Inspection interval, wear plates |
| **Process** | Part dimensional variation | Random | Self-centering, compliance, sensing |
|  | Part presentation (pallet, tray, conveyor) | Random and systematic | Fixtures, locating features, vision |
|  | Fixture location and wear | Systematic and random | Kinematic location, calibration |
|  | Vision or sensor calibration error | Systematic | Calibration artifacts, periodic checks |
|  | Part slip in the gripper | Random | Grip force and friction design |

### Lever-Arm Amplification of Angular Error

A small angular error $\theta$ of the wrist produces a tip displacement proportional to the distance $L$ from the rotation center to the TCP:

$$\delta_{tip}\approx\theta\,L\qquad(\theta\ \text{in radians})$$

| Angular error | $L=100$ mm | $L=200$ mm | $L=300$ mm | $L=500$ mm |
| --- | --- | --- | --- | --- |
| 0.01° ($1.745\times10^{-4}$ rad) | 0.017 mm | 0.035 mm | 0.052 mm | 0.087 mm |
| 0.05° ($8.727\times10^{-4}$ rad) | 0.087 mm | 0.175 mm | 0.262 mm | 0.436 mm |
| 0.10° ($1.745\times10^{-3}$ rad) | 0.175 mm | 0.349 mm | 0.524 mm | 0.873 mm |

The same scaling applies to errors in how the tool is mounted. A 0.1° tilt of an adapter plate moves a TCP located 200 mm away by about 0.35 mm.

#### TCP Calibration Error Amplified by Reorientation

If the TCP offset stored in the controller has a residual error $\varepsilon$, that error is invisible while the tool keeps the same orientation, because the error acts as a constant offset. When the tool is rotated by $\Delta\theta$ between two moves (for example between a pick and a place), the error vector rotates and the true tip moves relative to the commanded point by:

$$\delta=2\,\varepsilon\,\sin\!\left(\frac{\Delta\theta}{2}\right)$$

This is the worst case, with the error vector perpendicular to the rotation axis. For $\varepsilon=0.10$ mm:

| Reorientation $\Delta\theta$ | Resulting error $\delta$ |
| --- | --- |
| 10° | 0.017 mm |
| 30° | 0.052 mm |
| 60° | 0.100 mm |
| 90° | 0.141 mm |
| 180° | 0.200 mm |

Two practical consequences follow:

- Keeping the tool orientation the same at pick and place removes most of the TCP error from the budget.
- A TCP offset from the flange axis (a side-mounted nozzle, for example) sweeps a circle when the last axis rotates. A rotation $\Delta\varphi$ of that axis moves the tip by $2r\sin(\Delta\varphi/2)$, where $r$ is the offset.

### Tolerance Stack-Up

#### Worst-Case Stack

Adding every contributor linearly guarantees nothing about probability, but it bounds the problem:

$$E_{wc}=\sum_{i=1}^{n}e_i$$

This is conservative. It is appropriate for safety-critical fits or when the error sources may be correlated.

#### Statistical (RSS) Stack

For independent, roughly symmetric, zero-mean random errors expressed at the same confidence level:

$$E_{rss}=\sqrt{\sum_{i=1}^{n}e_i^2}$$

RSS can mislead when one term dominates, when errors are correlated (for example a thermal drift that affects several terms together), or when terms are systematic. A more defensible hybrid adds systematic terms linearly in magnitude and combines random terms by RSS:

$$E=\sum_{j}\lvert e_{sys,j}\rvert+\sqrt{\sum_{i}e_{rand,i}^2}$$

#### Relationship to Process Capability

If $E_{rss}$ represents a centered 3-sigma bound of a roughly normal distribution and the process tolerance is $T_p$ (as a half-width), then:

$$C_{pk}\approx\frac{T_p}{E_{rss}}$$

So an error stack at 75 percent of the tolerance corresponds to $C_{pk}\approx1.33$, and a stack at 50 percent corresponds to $C_{pk}\approx2$. [Inference: assumes normal, independent, centered errors.] This is why a 50 percent utilization target is a common design rule.

#### Converting a Datasheet Repeatability to a Per-Axis Sigma

Because $RP=\bar{l}+3S_l$ is a radial 3-D statistic, a per-axis standard deviation can be estimated under an isotropic Gaussian assumption. The radial distance then follows a Maxwell distribution with mean $2\sigma\sqrt{2/\pi}$ and variance $\sigma^2(3-8/\pi)$:

$$RP\approx\left(2\sqrt{\frac{2}{\pi}}+3\sqrt{3-\frac{8}{\pi}}\right)\sigma\approx3.62\,\sigma$$

```python
import math

factor = 2 * math.sqrt(2 / math.pi) + 3 * math.sqrt(3 - 8 / math.pi)
rp = 0.030          # mm, datasheet repeatability radius (assumed)
tol = 0.05          # mm, per-axis half tolerance (assumed)

sigma = rp / factor
print(f"RP / sigma factor : {factor:.3f}")
print(f"sigma per axis    : {sigma:.4f} mm")
print(f"Cp for +/-{tol} mm : {tol / (3 * sigma):.2f}")
```

**Output**



```
RP / sigma factor : 3.616
sigma per axis    : 0.0083 mm
Cp for +/-0.05 mm : 2.01
```

[Inference: real robot errors are rarely isotropic or Gaussian, and repeatability varies with direction and pose, so treat this as an estimate.]

### Process-Side Tolerance Requirements

Typical required placement tolerances for common processes help decide whether robot repeatability or something else governs. [Inference: indicative ranges only. Actual tolerances depend on the application and part.]

| Process | Typical positional tolerance | What usually dominates |
| --- | --- | --- |
| Palletizing and depalletizing | several mm | Pallet and load variation, not robot repeatability |
| Machine tending (chuck or fixture loading) | about 0.05 to 0.5 mm clearance | Fit clearance, centering features, TCP calibration |
| Tray and pocket pick-and-place | about 0.2 to 1 mm | Pocket clearance, part variation, gripper centering |
| Peg or press-fit insertion | about 0.02 to 0.1 mm clearance | Needs compliance or sensing. Robot repeatability alone is usually insufficient. |
| Screwdriving | about ±0.5 mm with a guide cone, ±2° angular | Fastener guide geometry, tool tilt |
| Adhesive or sealant dispensing | about ±0.1 to ±0.3 mm | Path accuracy and speed, TCP accuracy |
| Arc welding | about ±0.5 to ±1 mm with seam tracking | Part fit-up, seam tracking |
| Laser processing | about ±0.05 to ±0.2 mm | Path accuracy, focus distance, thermal drift |
| Electronics assembly (SCARA) | about ±0.01 to ±0.05 mm | Repeatability, vision, and nozzle tolerance |
| Deburring and polishing | about ±0.1 to ±0.5 mm with a compliant tool | Compliance stiffness, path accuracy |

#### Peg-in-Hole Capture Condition

For a peg of diameter $d$ entering a hole of diameter $D$, the diametral clearance is $D-d$ and the radial clearance is:

$$c=\frac{D-d}{2}$$

Without a lead-in chamfer, the lateral error must stay inside $c$. A chamfer of width $w_c$ (measured radially on the hole edge) enlarges the capture range to approximately:

$$c_{capture}\approx c+w_c$$

Angular misalignment is limited by the peg's engagement length $L$. A tilted peg occupies an effective width of $d\cos\theta+L\sin\theta$ inside the hole, so for small angles:

$$\theta_{max}\approx\frac{D-d}{L}$$

This ignores friction-induced wedging and jamming, which can occur below this limit depending on friction, insertion force, and compliance. Evaluate those effects with a dedicated assembly analysis or tests.

### Gripper and Tool Changer Effects

#### Gripper Centering Versus Part Variation

| Gripper type | Effect of part size variation on part position |
| --- | --- |
| **Symmetric, self-centering (parallel or centering jaws)** | The part center stays near the gripper center. Position error comes mainly from the gripper's centering repeatability, not from part size. |
| **One fixed jaw (reference jaw)** | A size variation $\Delta D$ shifts the part center by $\Delta D/2$ relative to the fixed jaw. |
| **Non-centering with compliant pads or vacuum cups** | Part position depends on grasp location and may shift under acceleration. |

Datasheet gripper repeatability describes the jaw position scatter, not part position scatter in the gripper. Check with the actual part, finger geometry, and grip force.

#### Finger Deflection

Fingers deform under grip force, which shifts the contact point and can tilt the part. For a cantilever finger of length $L$ loaded at the tip with force $F$:

$$\delta=\frac{F\,L^{3}}{3\,E\,I},\qquad I=\frac{b\,h^{3}}{12}$$

Example with 6061-T6 aluminum ($E\approx69$ GPa), a finger 10 mm wide ($b$) and 8 mm thick in the bending direction ($h$), 60 mm long, loaded with 50 N:

$$I=\frac{10\times8^{3}}{12}\approx426.7\ \text{mm}^4,\qquad \delta=\frac{50\times60^{3}}{3\times69000\times426.7}\approx0.12\ \text{mm}$$

At constant force the deflection is largely repeatable and can be compensated by calibration. What matters for the budget is its variation with grip force, part size, and wear. Thickness enters as $h^3$, so doubling the finger thickness reduces deflection by a factor of eight.

#### Tool Changer Repeatability

A quick changer introduces a new, slightly different tool-to-flange pose on every coupling cycle. Precision changers specify repeatability on the order of hundredths of a millimeter. [Inference: typical order of magnitude. Check the manufacturer's value, which depends on model, load, and wear.]

| Consideration | Guidance |
| --- | --- |
| TCP offsets | Store a TCP per tool. Re-verify after changeover when the process tolerance is tight. |
| Wear | Locking elements and locating surfaces wear. Include an inspection interval. |
| Contamination | Chips, adhesive, or debris on the interface cause seating errors. Use covers and air purge where appropriate. |
| Load path | The changer is also a compliant link. Its stiffness under moment load contributes to deflection. |
| Hard stops | Use mechanical locating features rather than relying on the robot's position to define the tool pose. |

### Thermal Effects

Tool dimensions change with temperature:

$$\Delta L=\alpha\,L\,\Delta T$$

For a 100 mm lateral tool arm and a 10 K temperature change:

| Material | $\alpha$ (approx., $10^{-6}$/K) | $\Delta L$ |
| --- | --- | --- |
| Aluminum alloy | 23 | 0.023 mm |
| Carbon steel | 12 | 0.012 mm |
| Stainless steel (austenitic) | 17 | 0.017 mm |
| Titanium alloy | 9 | 0.009 mm |
| Carbon fiber composite | roughly 0 to 3, layup dependent | about 0 to 0.003 mm |

The robot itself also drifts as it warms up, and axis lengths on gantries grow with temperature. [Inference: magnitude of warm-up drift varies widely between models and cells. Measure it in your cell if the process tolerance is tight.]

### Calibration and Compensation

| Technique | What it removes | Notes |
| --- | --- | --- |
| **Kinematic (robot) calibration** | Systematic accuracy errors from link and zero-offset errors | Needs a metrology system (laser tracker or similar) and controller support. Improvement is largest away from taught points. |
| **TCP calibration** (multi-point, orientation-based, or measured with a device) | TCP offset and orientation error | Re-run after tool changes, collisions, or finger replacement. |
| **Work object (user frame) calibration** | Offset between the robot base and the fixture or part | Use at least three well-spread reference points. |
| **Hand-eye / camera calibration** | Offset between the camera and the robot frame | Verify with a known artifact at several poses. |
| **Touch sensing / probing** | Part and fixture location | Adds cycle time, removes much of the part-presentation uncertainty. |
| **Warm-up cycles** | Thermal drift during the first minutes of operation | Run a representative motion before critical production. |
| **Periodic re-validation** | Gradual wear and drift | Use a reference artifact or fixture with a scheduled check. |

Calibration reduces systematic error only. It does nothing for repeatability, so calibrated accuracy is still limited by the robot's repeatability and by how stable the corrected parameters stay over time.

### Passive and Active Compliance

When the budget cannot be met with accuracy alone, change the problem so that errors are absorbed instead of eliminated:

| Strategy | Effect | Trade-off |
| --- | --- | --- |
| **Lead-in chamfers and funnels** | Increase the capture range for lateral error | Needs geometry control on the part and fixture |
| **Remote Center Compliance (RCC) devices** | Passively accommodate lateral and angular errors during insertion | Reduces stiffness and positional determinacy. Limited error range. |
| **Floating tool plates or compliant holders** | Allow the tool to self-align with the fixture | Can sag, rattle, or lock up under load |
| **Self-centering fixtures** | Locate the part independently of robot error | Cost and wear |
| **Force-controlled search (spiral, wiggle, admittance)** | Active compensation using contact feedback | Adds cycle time and needs force sensing |

Compliance reduces the position error that matters for assembly but can increase the error under process forces, so its stiffness must be chosen against those forces.

### Dynamic Effects

Static accuracy figures do not capture motion-induced error:

- **Settling and overshoot:** the tool may still oscillate when the move command completes. ISO 9283 defines positioning stabilization time and overshoot as separate criteria.
- **Tool stiffness:** a long, light, or flexible tool lowers its natural frequency and rings longer. [Behavior depends on the tool structure and the robot's servo settings.]
- **Speed and acceleration:** error at the TCP typically grows with speed. Reduce acceleration in the final approach if tolerance is tight.
- **Cable and hose drag:** dress packs apply forces that shift position depending on posture.
- **Process forces:** reaction forces (screwdriving, pressing, contact) deflect the joints and tool by amounts that depend on stiffness.

### Platform-Specific Considerations

| Platform | Notes for tooling tolerance |
| --- | --- |
| **6-axis articulated** | Wrist orientation error amplified by tool length. Repeatability varies with pose, direction, and load. |
| **Collaborative robot** | Joint compliance and gear hysteresis can add position-dependent errors. Payload settings also affect motion quality. |
| **SCARA** | Strong in-plane repeatability. Z and rotation tolerances are specified separately. Tooling inertia about the vertical axis affects settling. |
| **Delta / parallel** | Accuracy varies across the workspace. Very light tooling is the norm, so deflection of thin end-effector parts matters. |
| **Cartesian / gantry** | Abbe offset between the scale and the TCP converts axis pitch and yaw errors into tip error. Straightness, squareness, and thermal growth also contribute. |
| **Mobile manipulator** | Base docking error is typically far larger than arm repeatability. Tooling needs a large capture range or fiducial and vision referencing. |

### Worked Example: Error Budget for a Pin Insertion Tool

#### Scenario

A 6-axis robot carries a parallel gripper on a quick changer and inserts a pin into a fixture hole. All values are illustrative assumptions, not any specific product.

**Process requirement**

| Item | Value |
| --- | --- |
| Peg diameter | 12.00 mm, tolerance +0 / −0.02 mm |
| Hole diameter | 12.20 mm ± 0.02 mm (12.18 to 12.22 mm) |
| Minimum diametral clearance | $12.18-12.00=0.18$ mm |
| Minimum radial clearance $c$ | 0.09 mm |
| Lead-in chamfer width | 1.0 mm (optional design feature) |
| Engagement length $L$ | 15 mm |
| Design target | Error stack at 50 percent or less of the available range |

**Error sources (each expressed as a radial error at the TCP)**

| # | Term | Value | Basis |
| --- | --- | --- | --- |
| 1 | Robot position repeatability | 0.030 mm | Assumed datasheet value |
| 2 | Wrist angular repeatability × tool length | 0.038 mm | 0.01° × 220 mm |
| 3 | Tool changer repeatability | 0.020 mm | Assumed value |
| 4 | TCP error amplified by reorientation | 0.052 mm | 0.10 mm residual TCP error, 30° reorientation |
| 5 | Gripper centering repeatability | 0.030 mm | Assumed value |
| 6 | Finger deflection variation | 0.040 mm | Assumed variation with grip force and part size |
| 7 | Fixture hole location tolerance | 0.050 mm | Assumed value |
| 8 | Thermal growth of tool arm | 0.023 mm | Aluminum, 100 mm arm, 10 K |

Terms 1 and 2 may partly overlap, because datasheet repeatability is typically measured near the flange or a standard tool point. Counting both is conservative. [Inference]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 390" width="640" height="390" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="390" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Radial Error Budget at the Tool Center Point (svg_diagram)</text>
<g stroke="#e3e3e3" stroke-width="1">
<line x1="100" y1="60" x2="100" y2="190" />
<line x1="170" y1="60" x2="170" y2="190" />
<line x1="240" y1="60" x2="240" y2="190" />
<line x1="310" y1="60" x2="310" y2="190" />
<line x1="380" y1="60" x2="380" y2="190" />
<line x1="450" y1="60" x2="450" y2="190" />
<line x1="520" y1="60" x2="520" y2="190" />
</g>
<g stroke="#ffffff" stroke-width="1">
<rect x="100" y="70" width="42" height="40" fill="#8fb8de" />
<rect x="142" y="70" width="53.8" height="40" fill="#f2c078" />
<rect x="195.8" y="70" width="28" height="40" fill="#9bd0a5" />
<rect x="223.8" y="70" width="72.5" height="40" fill="#e59a9a" />
<rect x="296.3" y="70" width="42" height="40" fill="#c3a6dd" />
<rect x="338.3" y="70" width="56" height="40" fill="#e8d98a" />
<rect x="394.3" y="70" width="70" height="40" fill="#8ed0d0" />
<rect x="464.3" y="70" width="32.2" height="40" fill="#c8c8c8" />
</g>
<rect x="100" y="135" width="146.7" height="40" fill="#5b7fb5" />
<g font-size="12" font-weight="bold" fill="#111111" text-anchor="middle">
<text x="121" y="94">1</text>
<text x="168.9" y="94">2</text>
<text x="209.8" y="94">3</text>
<text x="260" y="94">4</text>
<text x="317.3" y="94">5</text>
<text x="366.3" y="94">6</text>
<text x="429.3" y="94">7</text>
<text x="480.4" y="94">8</text>
</g>
<line x1="226" y1="52" x2="226" y2="190" stroke="#c02020" stroke-width="2" stroke-dasharray="6,4" />
<text x="226" y="46" text-anchor="middle" font-size="11" fill="#c02020">Min radial clearance = 0.09 mm</text>
<line x1="100" y1="190" x2="520" y2="190" stroke="#111111" stroke-width="2" />
<g stroke="#111111" stroke-width="1">
<line x1="100" y1="190" x2="100" y2="195" />
<line x1="170" y1="190" x2="170" y2="195" />
<line x1="240" y1="190" x2="240" y2="195" />
<line x1="310" y1="190" x2="310" y2="195" />
<line x1="380" y1="190" x2="380" y2="195" />
<line x1="450" y1="190" x2="450" y2="195" />
<line x1="520" y1="190" x2="520" y2="195" />
</g>
<g font-size="11" fill="#111111" text-anchor="middle">
<text x="100" y="208">0</text>
<text x="170" y="208">0.05</text>
<text x="240" y="208">0.10</text>
<text x="310" y="208">0.15</text>
<text x="380" y="208">0.20</text>
<text x="450" y="208">0.25</text>
<text x="520" y="208">0.30</text>
</g>
<text x="310" y="226" text-anchor="middle" font-size="12" fill="#111111">Radial error at the TCP (mm)</text>
<g font-size="11" fill="#111111" text-anchor="end">
<text x="92" y="94">Worst-case sum</text>
<text x="92" y="159">RSS</text>
</g>
<text x="502" y="94" font-size="11" fill="#111111">0.283 mm</text>
<text x="252" y="159" font-size="11" fill="#111111">0.105 mm</text>
<text x="40" y="246" font-size="11" font-weight="bold" fill="#111111">Error terms (mm):</text>
<g fill="#111111" font-size="11">
<rect x="40" y="255" width="10" height="10" fill="#8fb8de" />
<text x="56" y="264">1 Robot position repeatability, 0.030</text>
<rect x="40" y="273" width="10" height="10" fill="#f2c078" />
<text x="56" y="282">2 Wrist angular repeatability × tool length, 0.038</text>
<rect x="40" y="291" width="10" height="10" fill="#9bd0a5" />
<text x="56" y="300">3 Tool changer repeatability, 0.020</text>
<rect x="40" y="309" width="10" height="10" fill="#e59a9a" />
<text x="56" y="318">4 TCP error amplified by reorientation, 0.052</text>
<rect x="330" y="255" width="10" height="10" fill="#c3a6dd" />
<text x="346" y="264">5 Gripper centering repeatability, 0.030</text>
<rect x="330" y="273" width="10" height="10" fill="#e8d98a" />
<text x="346" y="282">6 Finger deflection variation, 0.040</text>
<rect x="330" y="291" width="10" height="10" fill="#8ed0d0" />
<text x="346" y="300">7 Fixture hole location tolerance, 0.050</text>
<rect x="330" y="309" width="10" height="10" fill="#c8c8c8" />
<text x="346" y="318">8 Thermal growth of tool arm, 0.023</text>
</g>
<text x="40" y="344" font-size="11" fill="#111111">Capture range with a 1.0 mm lead-in chamfer is 1.09 mm (off scale).</text>
<text x="40" y="360" font-size="11" fill="#111111">RSS assumes independent, zero-mean errors. The worst-case sum adds every term linearly.</text>
<text x="40" y="376" font-size="10" fill="#555555">Illustrative values. Not vendor data.</text>
</svg>

#### Python Verification Script

```python
import math

# --- Process requirement (assumed, illustrative) ---------------------------
D_HOLE_MIN = 12.18      # mm, smallest hole diameter (12.20 +/- 0.02)
D_PEG_MAX  = 12.00      # mm, largest peg diameter (12.00 +0/-0.02)
CHAMFER    = 1.0        # mm, radial width of lead-in chamfer
INSERT_LEN = 15.0       # mm, engagement length

clearance_r = (D_HOLE_MIN - D_PEG_MAX) / 2.0
capture     = clearance_r + CHAMFER          # first-order capture range

# --- Error sources, each a radial error at the TCP (mm) --------------------
TOOL_LEN = 220.0        # mm, flange to TCP
ANG_REP  = 0.01         # deg, wrist angular repeatability (assumed)
TCP_ERR  = 0.10         # mm, residual TCP calibration error (assumed)
REORIENT = 30.0         # deg, reorientation between pick and place
ALPHA_AL = 23e-6        # 1/K, aluminum
LATERAL  = 100.0        # mm, lateral tool arm length
DELTA_T  = 10.0         # K

errors = [
    ("Robot position repeatability (RP)",         0.030),
    ("Wrist angular repeatability x tool length", math.radians(ANG_REP) * TOOL_LEN),
    ("Tool changer repeatability",                0.020),
    ("TCP error amplified by reorientation",      2 * TCP_ERR * math.sin(math.radians(REORIENT) / 2)),
    ("Gripper centering repeatability",           0.030),
    ("Finger deflection variation",               0.040),
    ("Fixture hole location tolerance",           0.050),
    ("Thermal growth of tool arm",                ALPHA_AL * LATERAL * DELTA_T),
]

worst = sum(v for _, v in errors)
sum_sq = sum(v * v for _, v in errors)
rss = math.sqrt(sum_sq)

for name, v in errors:
    print(f"{name:<46s}{v:.4f} mm  {100 * v * v / sum_sq:5.1f} %")

print("-" * 55)
print(f"{'Worst-case (arithmetic) stack':<46s}{worst:.4f} mm")
print(f"{'Statistical (RSS) stack':<46s}{rss:.4f} mm")
print(f"{'Min radial clearance (no chamfer)':<46s}{clearance_r:.4f} mm")
print(f"{'Capture range with 1.0 mm chamfer':<46s}{capture:.4f} mm")

# Design rule (assumed): stack should use 50 % or less of the available range
checks = [
    ("Worst-case stack / radial clearance", worst, clearance_r),
    ("RSS stack / radial clearance",        rss,   clearance_r),
    ("Worst-case stack / capture range",    worst, capture),
    ("RSS stack / capture range",           rss,   capture),
]
for label, e, ref in checks:
    pct = 100 * e / ref
    print(f"{label:<46s}{pct:.1f} % {'PASS' if pct <= 50 else 'FAIL'}")

tilt_deg = math.degrees((D_HOLE_MIN - D_PEG_MAX) / INSERT_LEN)
print(f"{'Tilt allowance, theta ~ (D - d)/L':<46s}{tilt_deg:.2f} deg")
```

**Output**

Values are rounded. Exact formatting depends on the Python version. The percentage after each term is its share of the sum of squares.



```
Robot position repeatability (RP)             0.0300 mm    8.2 %
Wrist angular repeatability x tool length     0.0384 mm   13.4 %
Tool changer repeatability                    0.0200 mm    3.6 %
TCP error amplified by reorientation          0.0518 mm   24.4 %
Gripper centering repeatability               0.0300 mm    8.2 %
Finger deflection variation                   0.0400 mm   14.6 %
Fixture hole location tolerance               0.0500 mm   22.8 %
Thermal growth of tool arm                    0.0230 mm    4.8 %
-------------------------------------------------------
Worst-case (arithmetic) stack                 0.2832 mm
Statistical (RSS) stack                       0.1048 mm
Min radial clearance (no chamfer)             0.0900 mm
Capture range with 1.0 mm chamfer             1.0900 mm
Worst-case stack / radial clearance           314.6 % FAIL
RSS stack / radial clearance                  116.4 % FAIL
Worst-case stack / capture range              26.0 % PASS
RSS stack / capture range                     9.6 % PASS
Tilt allowance, theta ~ (D - d)/L             0.69 deg
```

#### Interpretation

- **Without a chamfer, the design fails.** Even the optimistic RSS stack (0.105 mm) exceeds the 0.09 mm radial clearance, and the worst case is more than three times the clearance.
- **Robot repeatability is not the main driver.** The robot position repeatability term is about 8 percent of the sum of squares. TCP reorientation (about 24 percent) and fixture location (about 23 percent) are larger.
- **The tool-side terms add up.** Wrist lever arm, changer, TCP, gripper, deflection, and thermal terms together account for most of the stack.
- **A 1 mm lead-in chamfer changes the picture.** The capture range is 1.09 mm, and the RSS stack uses under 10 percent of it.
- **Tilt is not the constraint.** The 0.69° tilt allowance is far larger than the 0.01° wrist repeatability. Fixture tilt and part tilt in the gripper still need checking against it.

#### Mitigation Options

The cases below reuse the same model with one change at a time. The ratio is the RSS stack divided by the 0.09 mm radial clearance.

| Case | Worst-case | RSS | RSS / clearance |
| --- | --- | --- | --- |
| Baseline | 0.2832 mm | 0.1048 mm | 116.4 % |
| Same tool orientation at pick and place (term 4 removed) | 0.2314 mm | 0.0911 mm | 101.2 % |
| Also tighten fixture location from 0.05 to 0.02 mm | 0.2014 mm | 0.0788 mm | 87.5 % |

Even after those two changes, the stack uses about 88 percent of the clearance. Meeting a 50 percent target against clearance alone would need an RSS stack near 0.045 mm, which is about 43 percent lower again and would demand a tighter changer, gripper, and fixture. The practical answer is to change the geometry: add the chamfer, use a compliance device, or add sensing. [Inference: cost and feasibility trade-offs depend on the application.]

### Setting Tolerances on the Tool Itself

| Tool feature | Typical control | Rationale |
| --- | --- | --- |
| **Flange mounting face and locating feature** | Flatness and perpendicularity to the locating axis, with a locating fit such as H7/h6 per ISO 286 | Defines the tool pose relative to the flange. Align with the ISO 9409-1 interface. |
| **TCP-defining features** (pins, nozzle tip, cup center) | Position tolerance relative to the mounting datums | Error here goes directly into TCP offset. Calibration removes the systematic part. |
| **Finger contact surfaces** | Parallelism, flatness, hardness | Controls part tilt and wear. |
| **Locating pins on the tool** | Tight position relative to the mounting datum, with fit to the part | Defines part pose in the gripper when a mechanical stop is used. |
| **Changer interface** | Per manufacturer specification | Do not machine over it. Use the changer's own datum features. |

A common rule is to allocate the tool's own manufacturing tolerance a small share (for example 10 to 25 percent) of the process tolerance. [Inference: common practice, not a standard.] Also apply geometric dimensioning and tolerancing (for example ISO 1101 or ASME Y14.5) to define datums that match how the tool is mounted and measured.

### Verification and Measurement

| Method | What it measures | Notes |
| --- | --- | --- |
| **Laser tracker or optical tracker** | Absolute pose and repeatability at the TCP | Standard in ISO 9283 style testing. High cost. |
| **Dial indicators on a reference cube** | Repeatability along three axes | Simple and low cost. Limited to small ranges. |
| **Touch probe or sensor on a reference artifact** | TCP and fixture location | Well suited to production checks. |
| **Camera-based measurement** | Placement error of parts | Fast, but needs its own calibration and verification. |
| **CMM measurement of placed parts** | Final part position in the process | Measures the combined system, including all tooling error. |
| **Gauge R&R and capability study** | Measurement system and process capability | Verify the measurement system before concluding anything about the robot. |

Practical guidance:

- Measure after the robot and tool have reached thermal steady state.
- Use at least 30 repetitions per pose for repeatability, and more for capability claims. [Common practice.]
- Test at the speed, load, orientation, and approach direction used in production.
- A capability target of $C_{pk}\ge1.33$ is common in many industries, and higher targets are used for critical features. [Common practice, not a universal requirement.]
- Record the TCP, user frame, and payload data with each validated tool, and re-validate after any change.

### Design Workflow

```mermaid
flowchart TD
    A["Define process tolerance: clearance, capture range, angular limits"] --> B["List error sources: robot, wrist, changer, TCP, gripper, deflection, thermal, fixture, part"]
    B --> C["Classify each as systematic or random"]
    C --> D["Express each as radial error at the TCP"]
    D --> E["Stack: worst-case sum and RSS, with systematic terms added linearly"]
    E --> F{"Stack within target share of tolerance, for example 50 percent?"}
    F -- Yes --> G["Prototype and measure: repeatability, capability, drift"]
    F -- No --> H["Choose strategy: eliminate, absorb, tighten, relocate"]
    H --> D
    G --> I{"Capability target met?"}
    I -- Yes --> J["Release: record TCP, frames, payload, inspection interval"]
    I -- No --> H
```

The four strategies in the workflow:

- **Eliminate:** calibrate (TCP, kinematics, frames), match tool orientation between moves, use closed-loop sensing.
- **Absorb:** chamfers, compliance devices, self-centering fixtures, force-guided search.
- **Tighten:** better changer, stiffer fingers, lower-CTE materials, tighter fixture location.
- **Relocate:** let a fixture or locating feature define the final position so the robot only needs to place within a capture range.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Treating datasheet repeatability as the total positioning error | Underestimated budget, because tool, TCP, part, and fixture errors are missing. |
| Using offline-programmed points without calibration or touch-up | Errors in the millimeter range may appear, because accuracy is much worse than repeatability. |
| Ignoring tool length when assessing angular error | Tip error is underestimated, since it scales as $\theta L$. |
| Changing tool orientation between pick and place with a poor TCP | TCP error is amplified by $2\varepsilon\sin(\Delta\theta/2)$. |
| Not recalibrating the TCP after tool change, collision, or finger replacement | Systematic offset in every cycle. |
| Using RSS for correlated or systematic errors | Optimistic stack that fails in production. |
| Assuming gripper repeatability equals part placement repeatability | Part variation, finger geometry, and slip are not included. |
| Testing at room temperature and low speed only | Missed drift and settling errors in production conditions. |
| Over-tightening the tool tolerance while ignoring the fixture and part | Cost increases without improving the stack. |
| Using compliance without checking stiffness against process forces | Position error under load, or part sag. |

### Best-Practice Checklist

- Define the process tolerance and capture geometry before selecting robot and tooling.
- Build a written error budget with each term, its source, its nature (systematic or random), and its value.
- Keep tool orientation constant between critical moves where possible.
- Calibrate the TCP and frames with a method whose uncertainty is much smaller than the budget.
- Approach critical points from a consistent direction to limit backlash effects.
- Choose materials and geometry that limit thermal and deflection error.
- Add lead-ins, compliance, or sensing when a tight clearance would otherwise force an expensive tolerance.
- Measure the finished system in production conditions and track drift over time.
- Re-validate after any change to the tool, part, fixture, speed, or cell layout.

**Conclusion**

Repeatability and accuracy set the floor of what a robot-and-tool system can achieve, but the tool, the part, and the fixture usually determine whether a process is feasible. A reliable design separates systematic from random errors, expresses every contributor as an error at the TCP, accounts for lever-arm amplification and reorientation effects, and compares the combined stack to the process tolerance with margin. When the stack cannot be made small enough, adding capture geometry, compliance, or sensing is usually more effective than tightening every tolerance.

**Related Topics**

- Tool Center Point (TCP) definition and calibration methods
- Robot kinematic calibration and absolute accuracy improvement
- Quick-change tool coupler selection, repeatability, and wear
- Gripper sizing, finger design, and grip-force calculation
- Remote Center Compliance and floating compliance devices
- Vision-guided robotics and hand-eye calibration
- Fixture design and kinematic location principles
- Geometric dimensioning and tolerancing for end-effectors
- Thermal management and low-CTE tool materials
- Robot performance testing methods and metrology (laser tracker, probing)