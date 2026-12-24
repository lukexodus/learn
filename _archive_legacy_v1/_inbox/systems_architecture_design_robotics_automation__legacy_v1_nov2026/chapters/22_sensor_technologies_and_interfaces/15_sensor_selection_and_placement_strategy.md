## Sensor Selection and Placement Strategy


### Overview and Design Philosophy

**Sensor selection** is choosing which sensing technologies and specific devices a robotic or automation system uses. **Sensor placement** is deciding where each sensor is mounted, how it is oriented, and how it is mechanically, electrically, and thermally integrated. The two decisions are coupled. A premium LiDAR in an occluded position performs worse than a modest one with a clean view, and a perfect mounting location cannot compensate for a modality whose physics do not suit the environment.

A selection and placement strategy rests on seven principles:

1. **Requirements first, hardware second.** Every sensor must trace to a function (localization, obstacle avoidance, control feedback, safety) and a quantified requirement (range, accuracy, latency, coverage).
2. **Design to the error budget.** System-level accuracy comes from the combined contribution of sensor noise, calibration error, mounting error, timing error, and environmental effects. The weakest large term dominates.
3. **Match physics to environment, and diversify.** Cameras, LiDAR, radar, and ultrasonic fail under different conditions. Complementary physics reduces common-cause failure.
4. **Treat placement as geometry plus mechanics plus environment plus service.** Field of view (FOV), occlusion, vibration, thermal load, contamination, cable routing, and maintenance access all constrain where a sensor can live.
5. **Design for calibration and diagnostics.** A sensor whose pose cannot be calibrated or whose health cannot be monitored becomes a liability.
6. **Budget every shared resource.** Bandwidth, compute, power, mass, volume, timing, and cost must all close.
7. **Validate and iterate.** Use simulation for coverage and geometry, then use prototypes in the target environment for truth.

**Key Points**

- Selection answers "which physics and which device". Placement answers "where, at what pose, and how mounted". Both are derived from the same requirements.
- Datasheet numbers are conditional on test setups (target reflectivity, temperature, ambient light), so convert them into requirements-relevant quantities before comparing.
- A sensor layout is a design artifact. It should be documented with poses, tolerances, FOVs, and interfaces, and kept consistent with the robot model.

---

### The Selection and Placement Workflow

```mermaid
flowchart TD
    A["Define mission and operating envelope"] --> B["Derive quantified sensing requirements"]
    B --> C["Shortlist modalities and candidate devices"]
    C --> D["Trade study: hard constraints then weighted scoring"]
    D --> E["Draft placement layout and mounting concept"]
    E --> F["Coverage, occlusion and blind-zone analysis"]
    F --> G{"Requirements met?"}
    G -->|"No, geometry issue"| E
    G -->|"No, wrong sensor"| C
    G -->|"Yes"| H["Interface, power, compute and timing budgets"]
    H --> I["Prototype, calibrate and test in target environment"]
    I --> J{"Validated?"}
    J -->|"No"| B
    J -->|"Yes"| K["Freeze design and record in sensor layout specification"]
```

The loop is deliberately iterative. A placement analysis often reveals that a requirement cannot be met by the shortlisted sensor, and prototype testing often reveals requirements that were never written down (for example, glare at a particular time of day).

---

### Requirements Engineering for Sensing

#### From Functions to Measurands

| Robot function | Typical measurands | Commonly used sensors |
| --- | --- | --- |
| Joint and wheel control | Position, velocity, torque, motor current | Encoders, resolvers, current sensors, torque sensors |
| State estimation | Acceleration, angular rate, heading, velocity | IMU, wheel odometry, GNSS, magnetometer, visual or LiDAR odometry |
| Localization and mapping | Range, bearing, visual features | 2D and 3D LiDAR, cameras, radar, UWB |
| Obstacle detection and avoidance | Range, occupancy, relative velocity | LiDAR, depth cameras, radar, ultrasonic, safety scanners |
| Manipulation and grasping | Object pose, contact force, slip | RGB-D cameras, force/torque sensors, tactile sensors, wrist cameras |
| Process and quality inspection | Dimensions, defects, presence | Machine vision, laser triangulation, photoelectric and inductive sensors |
| Human safety | Presence, distance, relative speed | Safety laser scanners, light curtains, safety radar, safe encoders |
| Health monitoring | Temperature, vibration, current | Thermistors, accelerometers, current sensors |

#### Requirement Attributes to Quantify

For each function, write requirements for:

- **Measurand and range:** what is measured and over what span (for example, obstacles from 0.3 m to 10 m).
- **Accuracy and precision:** systematic error versus repeatability, stated at a confidence level.
- **Resolution:** the smallest distinguishable change.
- **Update rate and latency:** how often data arrives and how stale it is on arrival.
- **Coverage:** horizontal and vertical FOV, minimum range, and acceptable blind zones.
- **Environment:** temperature, humidity, ingress, vibration, lighting, EMI, contamination.
- **Integration limits:** size, weight, power, interface, supply voltage, cost, availability.
- **Safety and compliance:** integrity level, laser class, EMC, applicable robot or machine standards.
- **Lifecycle:** expected service life, calibration interval, obsolescence risk.

A useful rule of thumb from metrology is that sensor uncertainty should be a fraction of the tolerance it controls or verifies, often between $1/4$ and $1/10$ [common guidance, application-dependent].

#### Deriving Detection Range from Vehicle Dynamics

For a mobile platform, the minimum useful obstacle detection range follows from stopping dynamics. The reaction time $t_r$ is the total delay from the physical event to braking onset. The braking deceleration $a$ should be a conservative guaranteed value (loaded, on the worst expected floor).

$$t_r=t_{sensor}+t_{proc}+t_{comm}+t_{act}$$



$$R_{det}\ge v\,t_r+\frac{v^2}{2a}+m$$

Here $v$ is the maximum speed, and $m$ is a margin covering measurement error, localization uncertainty, and mounting tolerance.

**Example:** $v=1.5$ m/s, $t_r=0.4$ s, $a=1.0$ m/s², $m=0.5$ m:

$$R_{det}\ge 1.5(0.4)+\frac{1.5^2}{2(1.0)}+0.5=0.6+1.125+0.5=2.225\ \text{m}$$

Doubling the speed to 3.0 m/s raises the requirement to $1.2+4.5+0.5=6.2$ m. Required range grows quadratically with speed, so a speed limit is often the cheapest "sensor upgrade".

#### Update Rate and Sampling

The **Nyquist–Shannon sampling theorem** states that a signal must be sampled at more than twice its highest frequency component to avoid aliasing (high-frequency content folding into the measurement band). For feedback control, sensors are commonly sampled at roughly 5 to 10 times the closed-loop bandwidth [rule of thumb]. Analog anti-aliasing filtering or an internal digital filter must precede the sampler, because aliased vibration cannot be removed afterward.

---

### Interpreting Specifications

#### Core Terms

| Term | Meaning | Note |
| --- | --- | --- |
| Accuracy | Closeness of measurement to the true value | Includes systematic error (bias, scale, nonlinearity) |
| Precision (repeatability) | Spread of repeated measurements of the same quantity | A sensor can be precise but inaccurate |
| Resolution | Smallest change the output can represent or detect | Never greater than accuracy in a useful sense |
| Sensitivity | Output change per unit input change | Units such as mV/g or counts/deg |
| Linearity and hysteresis | Deviation from a straight line, and path-dependent offset | Matter for load cells, potentiometers, pressure sensors |
| Bandwidth | Frequency range over which response is within tolerance | Usually the $-3$ dB point |
| Noise density | Noise per $\sqrt{\text{Hz}}$ | Convert to RMS noise using bandwidth |
| Dynamic range | Ratio of largest to smallest measurable signal | Often in dB |
| Drift and stability | Output change over time and temperature | Drives calibration interval |
| Latency | Delay from physical event to data availability | Distinct from update rate |

#### Converting Specs into Requirement-Level Quantities

**Resolution and bit depth.** To represent a range with a required resolution, the number of bits must satisfy:

$$N\ge\log_2\!\left(\frac{\text{range}}{\text{resolution}}\right)$$

For a 360° range at 0.05° resolution: $\log_2(7200)\approx12.8$, so at least 13 bits are needed.

**Noise density to RMS noise.** For a noise density $\text{ND}$ and noise bandwidth $B_n$:

$$\sigma=\text{ND}\sqrt{B_n}$$

For a single-pole low-pass filter, the equivalent noise bandwidth is about $1.57$ times the $-3$ dB cutoff. An accelerometer with $\text{ND}=150\,\mu g/\sqrt{\text{Hz}}$ and a $100$ Hz noise bandwidth has $\sigma=150\times10^{-6}\times10=1.5$ mg. If instead the $-3$ dB cutoff is 100 Hz, then $B_n\approx157$ Hz and $\sigma\approx1.9$ mg.

**Dynamic range.**

$$DR=20\log_{10}\!\left(\frac{x_{max}}{x_{min}}\right)\ \text{dB}$$

#### Datasheet Traps

| Specification | Common trap | What to do |
| --- | --- | --- |
| LiDAR range | Quoted at high reflectivity (for example 90%) | Ask for range at 10% reflectivity and in sunlight |
| Accuracy | Given as percent of reading in one datasheet and percent of full scale in another | Convert both to absolute units at the operating point |
| "Typical" versus "maximum" | Typical values are not guarantees | Design to guaranteed or maximum values |
| Temperature | Specs hold at 25 °C | Check drift curves across the operating range |
| FOV | Definition varies (horizontal, diagonal, usable versus nominal) | Verify the usable FOV and edge-of-field performance |
| Update rate | Mistaken for latency | Request end-to-end latency, including buffering and filtering |
| Resolution | Mistaken for accuracy | A 20-bit encoder is not a 20-bit-accurate encoder |
| Depth cameras | Range quoted indoors, no sunlight | Test under expected ambient light |
| Point rate | Depends on return mode (single, dual) | Confirm points per second in the mode you will use |

For a diffuse target that fills the beam, received optical power scales as $\rho/R^2$, where $\rho$ is reflectivity. Under a noise-limited detection threshold, maximum range then scales as $\sqrt{\rho}$:

$$R_{max}(\rho_2)\approx R_{max}(\rho_1)\sqrt{\frac{\rho_2}{\rho_1}}$$

A sensor rated at 100 m for 90% targets may reach only about $100\sqrt{0.1/0.9}\approx33$ m on a 10% target [simplified model that ignores atmospheric loss and detector nonlinearity; use the vendor curves for design].

---

### Sensor Modality Landscape

Sensors are often grouped as **proprioceptive** (measuring the robot's own state: encoders, IMUs, motor current) and **exteroceptive** (measuring the environment: cameras, LiDAR, radar). Typical figures below are indicative and device-dependent.

| Modality | Primary measurand | Strengths | Limitations | Typical role |
| --- | --- | --- | --- | --- |
| Incremental and absolute encoders | Joint or wheel angle | High resolution, mature, low latency | Measure at the mounting point, so backlash and compliance are invisible | Servo feedback, odometry |
| MEMS IMU | Angular rate, acceleration | High rate, self-contained | Bias drift, vibration sensitivity, integration error | State estimation, motion compensation |
| Wheel odometry | Distance and heading change | Cheap, always available | Slip, wear, uneven terrain | Dead reckoning |
| 2D LiDAR | Planar range scan | Accurate ranging, simple data | Sees only one plane, misses off-plane obstacles | Navigation, safety, localization |
| 3D LiDAR | Point cloud | Wide coverage, accurate geometry | Cost, weather clutter, sparse at distance | Mapping, 3D obstacle detection |
| Stereo camera | Depth from disparity | Passive, rich texture, low cost | Depth error grows with range squared, needs texture and light | Perception, short-range 3D |
| Active depth (ToF, structured light) | Depth image | Dense depth at short range | Sunlight sensitivity, short range, multi-device interference | Manipulation, indoor close range |
| Monocular camera | Intensity, color, semantics | Rich information, low cost | No direct scale, lighting-dependent | Recognition, visual odometry |
| Radar | Range, bearing, radial velocity | Weather robust, direct velocity | Low angular resolution, multipath, clutter | Outdoor obstacle detection, vehicles |
| Ultrasonic | Near-field range | Very cheap, simple | Wide beam, specular reflections, speed of sound varies with temperature | Close-range proximity |
| Force/torque | Contact force and moment | Direct interaction sensing | Drift, overload fragility, temperature sensitivity | Manipulation, collaboration |
| Tactile and capacitive proximity | Contact, near-contact | Fine local sensing | Small area, wear | Grippers, skin |
| GNSS and RTK | Global position | Absolute reference | Requires sky view, multipath, outages | Outdoor localization |
| Photoelectric, inductive, capacitive | Discrete presence or distance | Robust, standardized, cheap | Limited information | Machine and cell I/O |
| Safety laser scanner | Protective-field intrusion | Certified safety function | Cost, planar | Human protection |
| Thermal camera | Infrared radiance | Works without visible light | Low resolution, no scale | Night, fire, human detection |

#### Rules of Thumb for Modality Choice

- **Indoor with people:** 2D safety LiDAR for the protective function, plus a 3D sensor for overhangs and low objects.
- **Outdoor and weather exposure:** combine LiDAR, radar, and cameras so that no single weather condition removes all sensing.
- **Contact-rich manipulation:** force/torque sensing at the wrist plus a camera for pose, and joint torque sensing if the arm supports it.
- **High-speed servo loops:** high-resolution, low-latency absolute encoders over a deterministic interface.
- **Cost-sensitive proximity:** ultrasonic or time-of-flight point sensors, accepting their limitations.
- **Absolute outdoor position:** GNSS with inertial aiding, with LiDAR or visual fallback for outages.

---

### Sizing Calculations

#### Angular Resolution and Points on Target

For a scanning sensor with angular resolution $\Delta\theta$ (radians), the lateral spacing between adjacent samples at range $R$ is approximately:

$$s=R\,\Delta\theta$$

To obtain at least $N$ samples across a target of width $w$:

$$\Delta\theta\le\frac{w}{N\,R}$$

**Example:** detect a 0.3 m wide object with at least 5 points at 20 m: $\Delta\theta\le0.3/(5\times20)=0.003$ rad $\approx0.17^\circ$. A sensor with $0.2^\circ$ resolution gives a spacing of $20\times0.00349=0.070$ m and about 4 points on the target, which is marginal.

#### Camera Field of View and Pixel Footprint

For sensor width $W$ and focal length $f$:

$$\text{HFOV}=2\arctan\!\left(\frac{W}{2f}\right)$$

The footprint of one pixel on a surface at range $R$, for pixel pitch $p$, is:

$$p(R)\approx R\,\frac{p}{f}$$

**Example:** a 5.6 mm wide sensor with 1920 pixels (pitch $2.92,\mu$m) and $f=4$ mm gives $\text{HFOV}=2\arctan(0.7)\approx70^\circ$. At 10 m, one pixel covers $10\times(2.92\times10^{-6}/4\times10^{-3})\approx7.3$ mm, so a 0.3 m object spans about 41 pixels.

#### Stereo Depth Error

For focal length $f_{px}$ in pixels, baseline $B$, and disparity error $\delta d$ in pixels:

$$\delta z\approx\frac{z^2}{f_{px}\,B}\,\delta d$$

Depth error grows with the square of range, and widening the baseline is the main lever for improving it.

**Example**

```python
def stereo_depth_error(z, f_px, baseline, disp_err_px):
    return z**2 / (f_px * baseline) * disp_err_px

for z in (2, 5, 10, 20):
    print(f"z={z:>2} m  dz={stereo_depth_error(z, 640, 0.12, 0.25):.3f} m")
```

**Output**

```text
z= 2 m  dz=0.013 m
z= 5 m  dz=0.081 m
z=10 m  dz=0.326 m
z=20 m  dz=1.302 m
```

A baseline of 0.12 m with 0.25 pixel matching error gives centimeter accuracy at 2 m but over a meter of uncertainty at 20 m. The disparity error depends on texture, calibration, and matching algorithm and should be measured, not assumed.

#### Machine Vision Sizing for Inspection

For inspection, the smallest feature must span several pixels. With $k$ pixels per feature (commonly 2 to 4 [rule of thumb]), a field of view $\text{FOV}$, and a smallest feature $d_f$:

$$N_{px}\ge\frac{\text{FOV}}{d_f/k}$$

For magnification $m=s/\text{FOV}$ (sensor dimension over field of view) and object distance $u$, the thin-lens focal length is:

$$f=\frac{u\,m}{1+m}$$

**Example**

```python
def lens_for_inspection(fov_mm, feature_mm, px_per_feature, sensor_w_mm, wd_mm):
    px_needed = fov_mm / (feature_mm / px_per_feature)
    m = sensor_w_mm / fov_mm
    f = wd_mm * m / (1.0 + m)            # thin-lens focal length
    return px_needed, f

px, f = lens_for_inspection(200, 0.2, 3, 8.8, 400)
print(f"min pixels across FOV: {px:.0f}, focal length ~ {f:.1f} mm")
```

**Output**

```text
min pixels across FOV: 3000, focal length ~ 16.9 mm
```

A standard 16 mm lens on this 8.8 mm wide sensor at 400 mm gives a field of view of about 211 mm, which is close enough to adjust the working distance. Lens distortion, depth of field, illumination, and exposure time still need to be checked for the real part.

#### Encoder Resolution at the Output Shaft

An encoder on the motor side of a gearbox with ratio $G$ improves output-side resolution by $G$, but not accuracy. A 17-bit single-turn motor encoder behind a 100:1 gearbox yields $131072\times100=13{,}107{,}200$ counts per output revolution, or about $2.7\times10^{-5}$ degrees per count. Gear transmission error, backlash, and compliance are not visible to the motor-side encoder, so output position accuracy can be orders of magnitude worse than the count resolution. A load-side encoder measures the actual output position and adds the ability to detect compliance and backlash, at the cost of a harder control problem because the sensor is no longer rigidly coupled to the actuator.

#### Discrete Industrial Sensors

**Photoelectric sensors.** Excess gain is the ratio of received light energy to the energy needed to switch the output. Higher excess gain is needed in contaminated environments. Typical manufacturer guidance (vendor-dependent):

| Environment | Typical excess gain |
| --- | --- |
| Clean air | About 1.5 |
| Slightly dirty | About 5 |
| Moderately dirty | About 10 |
| Heavily contaminated | 50 or more |

The sensing mode (through-beam, retro-reflective, diffuse, background suppression) determines alignment sensitivity and the effect of the target's color and surface.

**Inductive sensors.** The rated sensing distance $S_n$ applies to a standard steel target. Practical operating distance is usually kept to about 80% of $S_n$ or less to leave margin for temperature and tolerance, and non-ferrous targets reduce the effective distance through material correction factors that vary by product (steel 1.0, stainless and brass lower, aluminum and copper lower again). Flush versus non-flush mounting, side-by-side spacing, and the surrounding metal all change the sensing field.

---

### Trade Studies and Decision Methods

#### Two-Stage Selection

1. **Hard constraints (pass/fail).** Eliminate any candidate that fails a non-negotiable requirement, such as interface compatibility, ingress rating, certification level, supply voltage, or temperature range. Scoring should never trade a failed hard constraint against a good price.
2. **Weighted scoring of the survivors.** Choose criteria, assign weights summing to 1, score each candidate (for example 1 to 5), and compute:

$$S_j=\sum_i w_i\,s_{ij}$$

**Example**

```python
weights = {"range": 0.25, "ambient": 0.20, "cost": 0.15, "maturity": 0.15, "safety": 0.25}
candidates = {
    "2D safety LiDAR":      {"range": 4, "ambient": 4, "cost": 3, "maturity": 5, "safety": 5},
    "3D solid-state LiDAR": {"range": 4, "ambient": 4, "cost": 2, "maturity": 4, "safety": 2},
    "Stereo camera":        {"range": 3, "ambient": 2, "cost": 5, "maturity": 4, "safety": 1},
    "ToF depth camera":     {"range": 2, "ambient": 2, "cost": 4, "maturity": 4, "safety": 1},
}
assert abs(sum(weights.values()) - 1.0) < 1e-9

scores = {name: sum(weights[k] * v for k, v in s.items()) for name, s in candidates.items()}
for name, sc in sorted(scores.items(), key=lambda kv: -kv[1]):
    print(f"{name:<20} {sc:.2f}")
```

**Output**

```text
2D safety LiDAR      4.25
3D solid-state LiDAR 3.20
Stereo camera        2.75
ToF depth camera     2.35
```

The scores and weights above are illustrative inputs, and the arithmetic is only as good as those subjective judgments. Always run a **sensitivity analysis**: vary each weight by a plausible amount and check whether the ranking changes. If it flips under small changes, the criteria do not discriminate well, and the decision should rest on testing instead.

#### Additional Selection Criteria

- **Integration cost:** driver availability (Linux, ROS 2), SDK licensing, time-synchronization support, documentation quality, and vendor support responsiveness.
- **Supply and lifecycle:** lead times, second-source options, product obsolescence notices, and firmware update policy.
- **Calibration:** whether factory calibration is traceable, whether intrinsic parameters are stored on the device, and whether re-calibration is practical in the field.
- **Eye safety and regulatory:** laser products are classified under IEC 60825-1, and most robotics LiDARs target Class 1. Radar and wireless emitters have regional spectrum regulations.
- **Cybersecurity:** network-attached sensors expose services and firmware update paths that need access control.
- **Total cost of ownership:**

$$TCO=C_{hw}+C_{integration}+\sum_{y=1}^{Y}\left(C_{maint,y}+C_{downtime,y}\right)$$

A cheaper sensor that fouls quickly or needs frequent recalibration can cost more over its life.

---

### Placement Fundamentals

#### Coordinate Frames and Conventions

Every sensor has a **sensor frame**. The **extrinsic calibration** is the rigid-body transform (translation plus rotation) from the sensor frame to a robot reference frame, commonly called the base frame. ROS conventions (REP-103) use $x$ forward, $y$ left, $z$ up for body frames, and camera optical frames use $z$ forward, $x$ right, $y$ down. Mixing conventions is a frequent source of silent errors.

#### Geometric Placement Constraints

- **Field of view and occlusion.** Mounting structure, masts, other sensors, payloads, and the robot's own motion (an arm sweeping through the FOV) can all occlude a sensor.
- **Minimum range and blind zones.** Many sensors have a near-field dead zone, and mounting height creates a ground blind zone.
- **Overlap.** Adjacent sensors need overlapping FOV where fusion or extrinsic calibration relies on shared observations.
- **Height and pitch.** Mounting height sets which obstacle heights are visible. Pitch trades near-ground visibility against horizon range.
- **Lever arm.** The offset between sensor and reference point couples rotational motion into the measurement.

#### Ground Visibility for Tilted Cameras and LiDAR

For a camera or scanner at height $h$, pitched down by $\theta_p$ with vertical FOV $\phi$, the nearest and farthest visible ground points are:

$$d_{near}=\frac{h}{\tan(\theta_p+\phi/2)},\qquad d_{far}=\frac{h}{\tan(\theta_p-\phi/2)}\ \ (\text{infinite if }\theta_p\le\phi/2)$$

For a spinning 3D LiDAR at height $h$ whose lowest beam points at $-\alpha$ below horizontal, the ground blind radius is:

$$d_{blind}=\frac{h}{\tan\alpha}$$

A LiDAR at 1.2 m with a lowest beam of $-15^\circ$ has $d_{blind}=1.2/\tan15^\circ\approx4.5$ m, so objects on the ground within about 4.5 m are not seen by that LiDAR.

**Example**

```python
import math

def ground_visibility(h, pitch_deg, vfov_deg):
    lo = math.radians(pitch_deg + vfov_deg / 2.0)   # lower edge ray, depression below horizon
    hi = math.radians(pitch_deg - vfov_deg / 2.0)   # upper edge ray
    d_near = h / math.tan(lo)
    d_far = h / math.tan(hi) if hi > 0 else math.inf
    return d_near, d_far

for pitch in (15, 30):
    n, f = ground_visibility(1.0, pitch, 50)
    print(f"pitch={pitch:>2} deg  near={n:.2f} m  far={f:.2f} m")
```

**Output**

```text
pitch=15 deg  near=1.19 m  far=inf m
pitch=30 deg  near=0.70 m  far=11.43 m
```

A steeper pitch brings the visible ground closer but loses the horizon. Which pitch is correct depends on the stopping-distance requirement and on what other sensors cover the near and far zones.

#### Planar Sensors and Off-Plane Obstacles

A 2D scanner senses only a plane. Objects entirely below or above that plane (a pallet fork, a table edge, an overhanging shelf) are invisible to it. Mounting at low height catches feet and low obstacles but misses overhangs. Tilting the plane downward detects low objects at the cost of ground returns beyond $h/\tan\alpha$. The standard remedy is to pair the planar sensor with a 3D or multi-plane sensor.

#### Co-Location versus Distribution

| Strategy | Advantages | Drawbacks |
| --- | --- | --- |
| Co-locate sensors on a rigid common plate | Small parallax, calibration less sensitive to range, simpler cabling | Shared occlusion, a single mounting failure affects all |
| Distribute sensors around the robot | Wider coverage, redundancy, fewer self-occlusions | More extrinsic parameters to calibrate, more cabling, more timing complexity |

---

### Placement Guidelines by Sensor Type

| Sensor | Placement guidance | Reason and pitfalls |
| --- | --- | --- |
| IMU | Mount rigidly to the main structure, close to the center of rotation or at a known lever arm, aligned with body axes, away from motors and heat sources | Compliant plates add resonances. Lever arms add centripetal and tangential acceleration. Thermal gradients cause drift |
| Joint and wheel encoders | Motor-side for high-bandwidth control, load-side for position accuracy, dual encoders where compliance matters | Motor-side sensing cannot see backlash. Load-side sensing complicates control |
| Wheel odometry | Use non-slipping drive wheels with the encoder on the wheel shaft | Casters and slipping wheels corrupt odometry |
| 2D LiDAR | Corner mounting at low height gives a wide FOV along the body sides, with two diagonal units covering 360° | A mounting recess or the body can cut the FOV. Low height misses overhangs |
| 3D LiDAR | High, central, and unobstructed for 360° localization, or tilted forward for obstacle detection | Masts, antennas, and payloads occlude. Ground blind radius grows with height. Nearby LiDARs can interfere |
| Cameras | Clear view, rigid mount, shaded from direct sun, close to co-calibrated sensors to limit parallax | Window reflections and glare, rolling-shutter distortion under vibration, thermal focus shift |
| Stereo pairs | Rigid shared bar, longer baseline for longer range, protected from flexing | Any baseline flex or relative rotation appears as depth error |
| Active depth cameras | Avoid pointing at windows and strongly specular floors, keep several units apart or time-multiplexed | Sunlight saturation and cross-device interference |
| Radar | Behind a radome that is transparent at the radar frequency, with no metal in the beam, accurately boresighted | Metallic paint or mounts distort the pattern, and elevation misalignment shifts the beam |
| Ultrasonic arrays | Spacing chosen so adjacent beams overlap at the range of interest, sequenced firing | Crosstalk, floor returns if angled down, temperature-dependent speed of sound |
| GNSS antenna | Highest point with open sky, on a ground plane, away from other transmitters and switching converters | Multipath from nearby structures. The lever arm to the IMU must be calibrated |
| Dual-antenna GNSS heading | Maximize baseline length and keep it rigid | Heading error scales inversely with baseline |
| Magnetometer | Far from motors, battery cables, and ferrous parts | Hard-iron and soft-iron effects, motor current fields |
| Force/torque sensor | Between wrist flange and tool, on a stiff structure | Tool weight needs gravity compensation, and overload stops protect the element |
| Photoelectric and inductive | Aligned to the target path, spaced against mutual interference | Background and mounting metal affect switching distance |
| Safety laser scanner | Low, clear plane, positioned so no dead zone remains in the protective field | Recesses and mounting brackets can produce blind zones that invalidate the safety function |

#### Dual-Antenna GNSS Heading

A baseline $L$ between two antennas and a relative position error $\sigma_{rel}$ give a heading error of approximately:

$$\sigma_\psi\approx\arctan\!\left(\frac{\sigma_{rel}}{L}\right)$$

With 0.02 m relative error, a 1.0 m baseline gives about $1.15^\circ$, and a 0.5 m baseline gives about $2.3^\circ$.

#### Manipulator Camera Placement

| Configuration | Advantage | Drawback |
| --- | --- | --- |
| Eye-to-hand (fixed camera observing the workspace) | Stable viewpoint, simple calibration, sees the whole scene | Arm can occlude the target, fixed resolution at the workspace |
| Eye-in-hand (camera on the wrist or gripper) | Close, high-detail view of the target, view improves as the arm approaches | Moving viewpoint, minimum focus distance, cabling through the wrist, calibration of hand-eye transform |

---

### Coverage, Overlap, and Redundancy Analysis

#### Sensor Count for a Ring Layout

To cover 360° with sensors of horizontal FOV $\phi$ and a required overlap $\omega$ between neighbors:

$$N=\left\lceil\frac{360^\circ}{\phi-\omega}\right\rceil$$

With $\phi=90^\circ$ and $\omega=10^\circ$, $N=\lceil4.5\rceil=5$. With $\phi=120^\circ$ and $\omega=15^\circ$, $N=\lceil3.43\rceil=4$.

#### Angular Coverage Check

This check approximates coverage around the robot center and ignores parallax, so it suits a first pass. A full analysis should include sensor positions, occluding geometry, and range.

**Example**

```python
import numpy as np

def coverage(sensors, step_deg=0.5):
    """sensors: list of (center_yaw_deg, hfov_deg). Returns angles and per-angle coverage count."""
    angles = np.arange(0.0, 360.0, step_deg)
    count = np.zeros_like(angles, dtype=int)
    for yaw, hfov in sensors:
        diff = (angles - yaw + 180.0) % 360.0 - 180.0     # signed angular difference
        count += (np.abs(diff) <= hfov / 2.0).astype(int)
    return angles, count

ring = [(0, 100), (90, 100), (180, 100), (270, 100)]
angles, count = coverage(ring)
print(f"covered: {100*np.mean(count >= 1):.1f}%  dual: {100*np.mean(count >= 2):.1f}%")
```

**Output**

```text
covered: 100.0%  dual: 11.7%
```

Four 100° sensors cover the full ring, but only the 10° seams between neighbors are seen by two sensors. For redundancy or safety, the dual-coverage fraction would need to be much higher.

#### Greedy Layout Selection

Choosing a minimum-cost set of sensor poses that covers a region is a **set cover** or **maximum coverage** problem. These are NP-hard in general, and the greedy cost-benefit heuristic (repeatedly picking the candidate with the best new coverage per unit cost) is a standard approach with proven approximation guarantees for coverage-type objectives.

**Example**

```python
bins = set(range(12))             # 12 sectors of 30 degrees around the robot
candidates = {
    "A": ({0, 1, 2, 3}, 1.0),
    "B": ({3, 4, 5, 6}, 1.0),
    "C": ({6, 7, 8, 9}, 1.0),
    "D": ({9, 10, 11, 0}, 1.0),
    "E": ({0, 1, 2, 3, 4, 5, 6, 7}, 3.0),
    "F": ({2, 3, 4, 5, 6, 7}, 2.0),
    "G": (set(range(12)), 5.0),
}

covered, chosen, total_cost = set(), [], 0.0
while covered != bins:
    name, (cells, cost) = max(
        ((n, c) for n, c in candidates.items() if n not in chosen),
        key=lambda item: len(item[1][0] - covered) / item[1][1],
    )
    if not (cells - covered):
        break                      # nothing left that adds coverage
    chosen.append(name)
    covered |= cells
    total_cost += cost
print(chosen, f"cost={total_cost}", f"covered={len(covered)}/12")
```

**Output**

```text
['A', 'C', 'B', 'D'] cost=4.0 covered=12/12
```

Greedy selection ignores mounting constraints, occlusion interactions, and redundancy requirements unless those are encoded in the candidate set and objective. Use it to explore options, not to replace engineering review.

#### Redundancy and Diversity

A **coverage matrix** maps each safety-relevant region and function to the sensors that observe it, marking each as primary or secondary. Gaps (regions with one sensor) and shared dependencies (the same cable, power rail, or mounting plate) should be visible in the matrix. Redundant sensors with identical physics, supplier, firmware, and mounting share common-cause failures such as the same fog, EMI burst, firmware bug, or bracket failure. **Diverse redundancy** (different physics, vendor, and routing) reduces that exposure.

---

### Rigid-Body Effects: Lever Arms and Mounting Stiffness

#### Lever-Arm Effects

A sensor offset by $\mathbf{r}$ from the robot reference point, on a body with angular velocity $\boldsymbol\omega$ and angular acceleration $\boldsymbol\alpha$, experiences additional acceleration and velocity:

$$\mathbf{a}_S=\mathbf{a}_O+\boldsymbol\alpha\times\mathbf{r}+\boldsymbol\omega\times(\boldsymbol\omega\times\mathbf{r}),\qquad \mathbf{v}_S=\mathbf{v}_O+\boldsymbol\omega\times\mathbf{r}$$

A LiDAR 0.5 m ahead of the reference point on a robot turning at 1 rad/s sees an extra lateral velocity of 0.5 m/s, which matters for motion compensation.

**Example**

```python
import numpy as np

def lever_arm_accel(omega, alpha, r):
    """Extra acceleration seen by a sensor at offset r (body frame) from the reference point."""
    omega, alpha, r = map(np.asarray, (omega, alpha, r))
    return np.cross(alpha, r) + np.cross(omega, np.cross(omega, r))

a = lever_arm_accel(omega=[0, 0, 2.0], alpha=[0, 0, 3.0], r=[0.3, 0, 0])
print(np.round(a, 3))
```

**Output**

```text
[-1.2  0.9  0. ]
```

An IMU 0.3 m from the rotation axis on a platform spinning at 2 rad/s and accelerating at 3 rad/s² sees about 1.2 m/s² of centripetal and 0.9 m/s² of tangential acceleration (total about 1.5 m/s², or roughly 0.15 g). Either mount the IMU near the reference point or include the calibrated lever arm in the estimator.

#### Mounting Stiffness and Vibration

- A sensor on a flexible bracket measures the bracket's dynamics as well as the robot's. Keep the first mounting resonance well above the frequency band of interest.
- Co-calibrated sensors (for example, a camera and an IMU, or a LiDAR and a camera) should be rigidly coupled, or isolated together, because relative motion invalidates their extrinsic calibration.
- Use dowel pins or machined datum features for repeatable placement, and thread-locking or locking hardware for vibration-prone assemblies.
- Thermal expansion of long brackets and stereo bars shifts geometry, so use low-expansion materials or measure the effect for precision-critical sensors.

---

### Extrinsics, Calibration Access, and Error Budgets

#### Sensitivity to Extrinsic Errors

An angular misalignment $\delta\theta$ produces a lateral position error at range $R$:

$$\delta_{lat}=R\tan\delta\theta\approx R\,\delta\theta$$

| Angular error | Lateral error at 20 m |
| --- | --- |
| $0.1^\circ$ | 0.035 m |
| $0.25^\circ$ | 0.087 m |
| $0.5^\circ$ | 0.175 m |
| $1.0^\circ$ | 0.349 m |

Translational extrinsic errors matter most at short range, and angular errors matter most at long range. Fusion between a camera and a LiDAR is sensitive to both.

#### Combining Error Terms

For independent error sources, the root-sum-square (RSS) gives the combined standard deviation:

$$\sigma_{tot}=\sqrt{\sum_i\sigma_i^2}$$

**Example:** a stereo camera at 5 m has a depth error of 0.081 m. A $0.5^\circ$ extrinsic error contributes $5\tan0.5^\circ\approx0.044$ m laterally. A 10 ms timestamp error at 1.5 m/s adds 0.015 m. Then:

$$\sigma_{tot}=\sqrt{0.081^2+0.044^2+0.015^2}\approx0.093\ \text{m}$$

The depth term dominates here, so improving the extrinsic calibration would help little, while a wider baseline would help considerably. Real error sources are often correlated, so RSS is an optimistic estimate and testing is the check.

#### Designing for Calibration

- Place calibration targets and fiducials in the workspace where sensors can observe them, and provide mounting features for calibration fixtures.
- Ensure the overlap of FOVs needed for the chosen calibration method (for example, a camera and a LiDAR observing the same target).
- Keep sensor mounts adjustable only if the adjustment can be locked and re-verified. Fixed, machined mounts are preferred when tolerances allow.
- Plan for re-calibration after sensor replacement, impact, or major maintenance, and make it a documented procedure.

---

### Environmental, Safety, and Serviceability Constraints

#### Environment-Driven Placement

- **Contamination:** place optical windows where splash and dust are least likely to land, and consider shields, air knives, or cleaning access.
- **Thermal:** keep sensors away from motor drivers, processors, and exhaust paths, and shade cameras and LiDAR from direct heating.
- **EMI:** route signal cables away from motor and power cables, and keep radios and switching supplies away from magnetometers and analog sensors.
- **Impact:** protect sensors with guards, recess them behind bumpers, or mount them where an impact with a typical obstacle is unlikely.
- **Sunlight:** orient cameras and active-light sensors to limit direct sun, using hoods and baffles where needed.

#### Safety Sensor Placement and Protective Fields

For safety-rated sensing, the placement is part of the certified safety function. A protective field must be long enough that the machine stops before reaching a person. In general terms, the required protective distance is the distance traveled during the total response time plus the braking distance plus tolerance allowances:

$$S\ge v\,t_{total}+d_{brake}+Z$$

where $t_{total}$ includes the sensor response, controller, and brake reaction, and $Z$ collects measurement tolerance, braking variation, and mounting offsets. For safeguards against hazardous machine motion, ISO 13855 uses the form $S=K\,T+C$, with $K$ an approach speed, $T$ the total stopping time, and $C$ an intrusion allowance. Relevant standards depend on the application (for example, ISO 3691-4 for driverless industrial trucks, ISO 10218 and ISO/TS 15066 for industrial and collaborative robots, IEC 61496 for electro-sensitive protective equipment). Confirm applicability and current formulas against the standard and the vendor manual, and have the layout validated by qualified safety personnel.

Placement checks specific to safety sensors include:

- No dead zones between the sensor, the robot body, and the protective field boundary.
- Detection verified with the standard test objects, which are small, low-reflectivity targets.
- Protection against manipulation, misalignment, and accidental repositioning (fixed, keyed, or tamper-evident mounts).

#### Serviceability

- Keep sensors accessible for cleaning and replacement without disassembling the robot.
- Use connectors with clear keying and strain relief, and cable lengths that allow replacement without re-routing.
- Add status indicators or diagnostic outputs so a technician can find a degraded sensor quickly.
- Define cleaning intervals from measured fouling rates and keep spare parts for long-lead items.

---

### Integration Budgets

#### Bandwidth, Power, Compute, and Timing

A sensor selection is incomplete until shared resources close. For each candidate, estimate:

- **Data bandwidth.** Uncompressed image streams of width $W$, height $H$, $b$ bytes per pixel, and frame rate $f$ require $W\,H\,b\,f$ bytes per second. A 1280×720 mono8 stream at 30 fps is about 27.6 MB/s (221 Mbit/s). A LiDAR producing 640,000 points per second at 16 bytes per point is about 10.2 MB/s (82 Mbit/s).
- **Power.** Sum sensor power at the supply voltage, including heaters and startup transients, and check cable voltage drop.
- **Compute.** Estimate CPU, GPU, or accelerator load for drivers and perception, including copy and decode overhead.
- **Timing.** Choose the time-synchronization method (hardware trigger, PPS, PTP, or device timestamps) and the timestamp capture point.
- **Interface count.** Count ports, switch capacity, and CAN or serial bus loading.

| Resource | Typical question | Typical mitigation |
| --- | --- | --- |
| Network bandwidth | Do all streams fit with headroom? | Separate NICs or VLANs, lower resolution or rate, compression where acceptable |
| Power | Does the peak load fit the supply and thermal budget? | Staged startup, efficient converters, local regulation |
| Compute | Can the compute keep up with all streams? | Hardware acceleration, region-of-interest processing, lower rates |
| Timing | Are timestamps accurate enough for fusion? | Hardware triggering, PTP, device timestamps with offset estimation |

---

### Documenting the Design

#### Sensor Layout Specification

A **sensor layout specification** (sometimes called a sensor interface control document) records, for each sensor, its identity, pose in the robot frame, tolerances, FOV, interface, power, ingress rating, and service intervals. It is the single source of truth for the mechanical design, the robot model, calibration, and maintenance.

**Example**

```yaml
sensors:
  - id: lidar_front_left
    type: safety_laser_scanner_2d
    frame_id: lidar_front_left
    parent_frame: base_link
    pose:                      # metres and radians, x forward, y left, z up
      xyz: [0.40, 0.30, 0.18]
      rpy: [0.0, 0.0, 0.785]
    tolerance:
      position_mm: 2.0
      angle_deg: 0.1
    fov: {horizontal_deg: 270, vertical_deg: 0}
    interface: {type: ethernet, rate_hz: 50, timesync: ptp}
    power: {voltage_v: 24, max_w: 8}
    ingress: IP65
    service: {clean_interval_days: 30, replace_interval_years: 5}
```

#### Robot Model and Transform Tree

The same poses should appear in the robot description so that perception, planning, and visualization use consistent geometry.

```xml
<joint name="lidar_front_left_joint" type="fixed">
  <parent link="base_link"/>
  <child link="lidar_front_left"/>
  <origin xyz="0.40 0.30 0.18" rpy="0 0 0.785"/>
</joint>
```

A static transform can also be published from the command line while prototyping (ROS 2 syntax varies between distributions, so check the installed version):

```text
ros2 run tf2_ros static_transform_publisher --x 0.40 --y 0.30 --z 0.18 --roll 0 --pitch 0 --yaw 0.785 --frame-id base_link --child-frame-id lidar_front_left
```

```mermaid
flowchart TD
    MAP["map"] --> ODOM["odom"]
    ODOM --> BASE["base_link"]
    BASE --> IMU["imu_link"]
    BASE --> LA["lidar_front_left"]
    BASE --> LB["lidar_rear_right"]
    BASE --> CAM["camera_link"]
    CAM --> CAMO["camera_optical_frame"]
    BASE --> WL["wheel_left"]
    BASE --> WR["wheel_right"]
```

Calibrated extrinsics should be loaded from versioned configuration, not hard-coded, so a re-calibration updates one file rather than source code.

---

### Simulation and Validation

#### Simulation for Layout Exploration

Robot simulators (for example Gazebo, NVIDIA Isaac Sim, Webots, CoppeliaSim) provide ray-cast LiDAR, camera, depth, and IMU models with configurable noise. They are useful for:

- Visualizing FOV, occlusion by the robot body, and blind zones before hardware exists.
- Comparing candidate layouts by coverage metrics and detection of test objects at standard distances.
- Testing the robot model, transform tree, and fusion pipeline.
- Running Monte Carlo studies of mounting tolerance and extrinsic error.

Simulation does not reproduce multipath, rain and fog scattering, real contamination, rolling-shutter artifacts, or electrical interference faithfully, so it screens layouts but does not validate them.

#### Physical Validation

| Test | Purpose |
| --- | --- |
| Static coverage mapping with test objects | Verify real FOV, blind zones, and detection ranges per sector |
| Extrinsic repeatability test | Measure calibration spread across repeated runs and after reassembly |
| Vibration and thermal runs | Check drift, resonance, and timing under operating conditions |
| Ambient light and weather trials | Confirm performance under sun, glare, rain, dust, and darkness |
| Latency measurement | Measure end-to-end delay from a physical event to controller input |
| Field trials with logging | Capture realistic conditions and failure modes that lab tests miss |

Define acceptance criteria numerically before testing (for example, minimum detection range per sector for a given test object, maximum extrinsic drift over a shift) so that results are a pass or fail, not an opinion.

---

### Worked Case: Warehouse Autonomous Mobile Robot

#### Requirements

A warehouse AMR travels at up to 1.5 m/s among pedestrians and forklifts on a flat concrete floor with LED lighting and occasional sunlight through dock doors. It must localize against a pre-built map, avoid obstacles including low items and overhangs, and provide a certified personnel-detection function.

Using the stopping-distance relation with $t_r=0.4$ s and $a=1.0$ m/s², the stopping distance is $1.5(0.4)+1.5^2/2=1.725$ m. Adding allowances for tolerance and braking variation gives a protective field of roughly 2.0 to 2.2 m [illustrative; the final value is set by the safety analysis and the standard that applies].

#### Selected Layout

| Function | Sensor | Quantity | Location | Rationale |
| --- | --- | --- | --- | --- |
| Personnel and obstacle protection | Safety laser scanner, 270° | 2 | Diagonal corners (front-left and rear-right), low height | Two 270° units give a 360° ring with the body not blocking the view |
| Localization and mapping | The same scanners (if the vendor allows data output) or separate 2D LiDAR | 2 | As above | Planar scan matching against the map |
| Overhang and 3D obstacle detection | Depth camera | 1 | Front, upper, pitched down about 15° | Sees above and below the scan plane and the ground ahead |
| Motion and state estimation | MEMS IMU | 1 | Near center of mass on a stiff chassis plate | Small lever arm and low vibration |
| Odometry | Wheel encoders | 2 | Drive wheel motors | Differential-drive odometry |
| Last-resort contact | Tactile bumper | 1 | Front | Backup if a non-detected obstacle is hit |

Checking the depth camera: with $h=1.0$ m, pitch $15^\circ$, and a vertical FOV of $50^\circ$, the nearest visible ground is $1.19$ m. This is inside the stopping distance, so the near zone must be covered by the low scanners, and the camera adds coverage beyond the scan plane at longer range.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" width="760" height="520" role="img" aria-labelledby="amr_layout_title">
<title id="amr_layout_title">Top-Down Sensor Placement on a Warehouse AMR (svg_diagram)</title>
<rect width="760" height="520" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Top-Down Sensor Placement on a Warehouse AMR (svg_diagram)</text>
<path d="M 280 190 L 280 320 A 130 130 0 1 1 410 190 Z" fill="#60a5fa" fill-opacity="0.30" stroke="#1d4ed8" stroke-width="1.5" />
<path d="M 400 350 L 400 220 A 130 130 0 1 1 270 350 Z" fill="#fb923c" fill-opacity="0.30" stroke="#c2410c" stroke-width="1.5" />
<path d="M 340 190 L 237 81 A 150 150 0 0 1 443 81 Z" fill="#4ade80" fill-opacity="0.30" stroke="#15803d" stroke-width="1.5" />
<rect x="280" y="190" width="120" height="160" rx="8" fill="#e5e7eb" stroke="#111827" stroke-width="2" />
<rect x="266" y="250" width="14" height="50" fill="#374151" />
<rect x="400" y="250" width="14" height="50" fill="#374151" />
<text x="340" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">FRONT</text>
<text x="340" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">REAR</text>
<circle cx="340" cy="270" r="6" fill="#7c3aed" />
<text x="352" y="274" font-family="Arial, sans-serif" font-size="11" fill="#111111">IMU</text>
<circle cx="280" cy="190" r="7" fill="#1d4ed8" />
<circle cx="400" cy="350" r="7" fill="#c2410c" />
<rect x="333" y="186" width="14" height="8" fill="#15803d" />

<text x="270" y="178" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">LiDAR A</text>

<text x="412" y="372" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">LiDAR B</text>

<text x="455" y="100" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Depth camera</text>

<text x="455" y="116" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">HFOV 87°</text>

<text x="560" y="150" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Design notes</text>

<text x="560" y="172" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Two diagonal 270° LiDARs</text>

<text x="560" y="188" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">give a 360° ring with</text>

<text x="560" y="204" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">redundant side coverage.</text>

<text x="560" y="228" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Front depth camera adds</text>

<text x="560" y="244" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">3D detail ahead.</text>

<text x="560" y="268" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">IMU sits near the center</text>

<text x="560" y="284" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">of mass; encoders on the</text>

<text x="560" y="300" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">two drive wheels.</text>

<rect x="20" y="392" width="14" height="14" fill="#60a5fa" fill-opacity="0.6" stroke="#1d4ed8" />
<text x="44" y="404" font-family="Arial, sans-serif" font-size="12" fill="#111111">LiDAR A: 270° (front-left)</text>
<rect x="20" y="414" width="14" height="14" fill="#fb923c" fill-opacity="0.6" stroke="#c2410c" />
<text x="44" y="426" font-family="Arial, sans-serif" font-size="12" fill="#111111">LiDAR B: 270° (rear-right)</text>
<rect x="20" y="436" width="14" height="14" fill="#4ade80" fill-opacity="0.6" stroke="#15803d" />
<text x="44" y="448" font-family="Arial, sans-serif" font-size="12" fill="#111111">Front depth camera</text>
<circle cx="27" cy="465" r="6" fill="#7c3aed" />
<text x="44" y="470" font-family="Arial, sans-serif" font-size="12" fill="#111111">IMU near center of mass</text>
<rect x="20" y="480" width="14" height="14" fill="#374151" />
<text x="44" y="492" font-family="Arial, sans-serif" font-size="12" fill="#111111">Drive wheel and encoder</text>
<text x="20" y="512" font-family="Arial, sans-serif" font-size="11" fill="#555555">Sector radii are schematic, not to scale.</text>
</svg>

#### Verification Highlights

- Both scanners together leave no angular gap, but the protective-field shape must still be validated at the robot's corners and along its sides.
- The depth camera's blind zone is covered by the scanners, and the scanners' blind zone above their plane is covered by the camera, so each sensor's weakness is covered by a different sensor.
- The IMU lever arm to the base frame is under 5 cm, and the extrinsics are stored in versioned configuration.
- Sunlight through dock doors is tested at several times of day, and the camera exposure and hood design are adjusted from those logs.

---

### Common Pitfalls and Design Checklist

**Design checklist**

1. Write quantified requirements (range, accuracy, latency, FOV, environment) for each function before choosing hardware.
2. Convert datasheet figures into operating-condition values (reflectivity, temperature, ambient light), and design to guaranteed values.
3. Apply hard constraints first, then a weighted trade study with sensitivity analysis.
4. Derive detection range from stopping dynamics and check blind zones against it.
5. Analyze coverage, occlusion, and overlap geometrically, then confirm with a prototype.
6. Pair each sensor's weakness with another sensor's strength, and use diverse physics where failure is costly.
7. Place sensors for calibration access, serviceability, and environmental protection.
8. Close the bandwidth, power, compute, and timing budgets.
9. Document poses, tolerances, and interfaces in a sensor layout specification that also drives the robot model.
10. Validate in the target environment with defined pass or fail criteria.

**Common pitfalls**

- Picking a sensor from its maximum-range headline figure instead of its range on dark targets.
- Placing a sensor first and discovering occlusion by the robot's own structure afterward.
- Relying on a single planar sensor for obstacle avoidance.
- Mounting co-calibrated sensors on separate compliant brackets.
- Treating encoder resolution as output accuracy.
- Ignoring the lever arm between the IMU and the reference point.
- Redundant sensors that share a power supply, cable path, or mounting plate.
- Testing only in good lighting and weather.
- Forgetting that angular extrinsic errors scale with range.
- Making no provision for cleaning, recalibration, or replacement.

**Conclusion**

Sensor selection and placement is a systems design problem that links requirements, physics, geometry, mechanics, environment, and lifecycle. A sound strategy derives quantified requirements from the robot's functions, interprets datasheets in terms of real operating conditions, narrows candidates with hard constraints and transparent scoring, and places sensors using explicit coverage, blind-zone, lever-arm, and error-budget analysis. The result is documented in a layout specification that drives the robot model and calibration, then verified with simulation and real-environment testing. Actual performance depends on the specific devices, mounting, firmware, and site conditions, so confirm each design choice on the target hardware.

**Related Topics**

- Sensor calibration: intrinsic, extrinsic, and hand-eye methods
- Sensor interface protocols and time synchronization
- Sensor degradation and environmental robustness
- Sensor fusion architectures and estimator design
- Safety-rated sensing and protective-field design (ISO 13849, ISO 3691-4, IEC 61496)
- Multi-LiDAR and multi-camera rig design
- Simulation of sensors and synthetic data generation
- Perception range and speed envelope planning
- Lifecycle management, obsolescence planning, and second-source strategy
- Machine vision illumination and lens selection