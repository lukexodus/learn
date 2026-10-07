## Non-Destructive Inspection End-Effectors


### Overview

A **Non-Destructive Inspection (NDI) end-effector** is the tool mounted on a robot flange, gantry carriage, or crawler that positions, orients, couples, and registers one or more non-destructive testing (NDT) sensors against a workpiece. In aerospace, the workpiece is typically a large composite or metallic structure such as a fuselage barrel, wing skin, spar, stringer-stiffened panel, or sandwich component.

Terminology:

- **NDT (Non-Destructive Testing):** the general discipline of examining a part without damaging it.
- **NDI (Non-Destructive Inspection):** the term most common in aerospace for production and in-service inspection.
- **NDE (Non-Destructive Evaluation):** quantitative characterization, such as sizing a flaw or estimating porosity content.
- **TCP (Tool Center Point):** the reference frame at the working point of the tool, here the sensor's acoustic, optical, or electromagnetic interaction point.
- **A-scan / B-scan / C-scan:** a single time-domain waveform, a cross-sectional image, and a plan-view image (amplitude or time-of-flight versus position), respectively.

The end-effector performs five functions:

1. **Holds** the sensor or sensor array rigidly enough to maintain acoustic, optical, or electromagnetic alignment.
2. **Maintains geometry**: surface normality, standoff distance, contact force, and lift-off.
3. **Provides coupling**: water jet, water-filled roller, gel, air, or no medium for non-contact methods.
4. **Registers position**: ties every data sample to a location on the part.
5. **Protects** the part and sensor through compliance, breakaway collision protection, and sealing.

**Key Points**

- The sensor is only half the system. Data quality is limited by how well the end-effector maintains normality, standoff, and coupling while the robot moves.
- Robot repeatability is much better than its absolute accuracy, so position registration often relies on external metrology or part-based calibration.
- Coverage rate is bounded by acoustic or optical acquisition limits *and* by mechanical scan speed.
- Method selection depends on material, defect type, geometry, and access (single-sided versus two-sided).
- Acceptance criteria, sensitivity levels, and calibration standards are normally defined by the OEM process specification. Numeric values in this reference are representative and vary by system and application.

---

### Inspection Context in Aerospace Structures

#### Structure Types and Inspection Challenges

| Structure | Typical Material | Challenge for the End-Effector |
| --- | --- | --- |
| Skins (wing, fuselage) | CFRP laminate | Large area, gentle curvature, need for high coverage rate |
| Stringers (T, blade, hat, omega) | CFRP | Radii, blind sides, limited access |
| Spars, ribs, frames | CFRP / Al / Ti | Tight geometry, variable thickness |
| Sandwich panels | Honeycomb core + skins | Skin-to-core disbonds, water ingress, core damage |
| Bonded joints | Adhesive / co-cured | Weak bonds are hard to detect with conventional UT |
| Fastener holes and rows | Al / Ti / CFRP | Small cracks, edge effects, precise positioning |
| Thick sections | CFRP, forged metals | Attenuation, depth resolution |
| Fan/rotor blades, radomes, nacelles | Composites, 3D-woven | Complex curvature, tolerance to alignment error |

#### Typical Defects and Applicable Methods

| Defect | Typical Methods | Notes |
| --- | --- | --- |
| Delamination | Pulse-echo UT, through-transmission UT (TTU), PAUT, thermography, shearography | The most common composite defect class |
| Porosity | UT attenuation (TTU), PAUT, backwall amplitude | Quantified by attenuation versus a reference panel |
| Skin-to-core disbond | Air-coupled UT, tap testing, shearography, thermography | Water coupling is often avoided on honeycomb |
| Barely visible impact damage (BVID) | UT C-scan, thermography, shearography | Surface may look intact |
| Foreign object / inclusion | UT, thermography, radiography | Backing film or peel-ply remnants are a classic example |
| Fiber waviness / wrinkles | PAUT, specialized UT, high-frequency eddy current on CFRP | Technique is highly application-specific |
| Water ingress / core crush | Radiography (including backscatter), thermography, air-coupled UT |  |
| Cracks and corrosion (metals) | Eddy current, UT thickness mapping, radiography |  |
| Fastener-hole cracks | Rotating-probe eddy current, bolt-hole probes | Often integrated with drilling or fastening tooling |
| AFP gaps/overlaps, tow defects | Laser profilometry, machine vision | In-process inspection on the layup head |

---

### Physics Relevant to End-Effector Design

#### Ultrasonic Testing

**Acoustic impedance** governs how much energy crosses an interface:

$$Z=\rho c$$

The pressure reflection coefficient at normal incidence between media 1 and 2, and the intensity transmission coefficient, are:

$$R=\frac{Z_2-Z_1}{Z_2+Z_1},\qquad T_I=1-R^2$$

**Time of flight** in pulse-echo gives depth:

$$z=\frac{c\,t}{2}$$

**Near-field length** of a circular unfocused transducer of diameter $D$ and frequency $f$ in a medium with sound speed $c$:

$$N=\frac{D^2 f}{4c}$$

**Focused-beam spot size** (approximate $-6$ dB width) for focal length $F$ and wavelength $\lambda=c/f$:

$$d_{-6\,\mathrm{dB}}\approx 1.02\,\frac{\lambda F}{D}$$

**Example**

A 5 MHz focused probe with $D=12.7$ mm and $F=76$ mm, coupled by water ($c\approx1480$ m/s) into CFRP ($\rho\approx1560$ kg/m³, through-thickness $c\approx2900$ m/s):

- $Z_{water}\approx1.48$ MRayl, $Z_{CFRP}\approx4.5$ MRayl
- $R=(4.5-1.48)/(4.5+1.48)\approx0.51$
- $T_I\approx1-0.51^2\approx0.74$ per interface, so about $0.55$ (roughly $-2.6$ dB) through both faces in through-transmission, before material attenuation
- $\lambda=1480/5\times10^6\approx0.296$ mm, so $d_{-6\,\mathrm{dB}}\approx1.02\times0.296\times76/12.7\approx1.8$ mm
- The unfocused near field would be $N\approx136$ mm, which is why focused probes are used at typical water paths

**Output**

| Quantity | Value (approximate) |
| --- | --- |
| Reflection coefficient, water to CFRP | 0.51 |
| Two-interface TTU intensity loss | about 2.6 dB |
| Focused spot size | about 1.8 mm |
| Unfocused near-field length in water | about 136 mm |

A delamination presents an air gap with an impedance mismatch of roughly three to four orders of magnitude. It reflects nearly all incident energy, so a through-transmission signal drops sharply, which is the basis of TTU C-scan flaw detection.

#### Eddy Current Testing

Eddy currents decay with depth. The **standard depth of penetration** is:

$$\delta=\frac{1}{\sqrt{\pi f\mu\sigma}}$$

**Example:** for 2024-T3 aluminum ($\sigma\approx1.7\times10^7$ S/m, about 30% IACS, $\mu\approx\mu_0$) at 100 kHz, $\delta\approx0.38$ mm. Higher frequencies suit surface cracks, and lower frequencies reach subsurface features. **Lift-off** (probe-to-surface gap) strongly affects the signal, so the end-effector must hold it tightly or compensate for it.

#### Active Thermography

Heat diffusing into a laminate reaches a defect at depth $z$ after a characteristic time:

$$t_c\approx\frac{z^2}{\alpha}$$

where $\alpha$ is thermal diffusivity. For CFRP through-thickness, $\alpha$ is on the order of 0.4 to 0.6 mm²/s [Inference: representative value, material-dependent], so a defect at 1 mm depth appears on the order of 2 s after excitation. Deeper defects appear later with lower contrast, which limits flash thermography to relatively thin laminates.

#### Radiography

Photon attenuation follows the Beer-Lambert law:

$$I=I_0e^{-\mu x}$$

Contrast depends on the attenuation coefficient $\mu$ and thickness $x$. The end-effector pair (source and detector) must maintain a known source-to-detector geometry, and the cell must meet radiation shielding requirements.

#### Shearography

Digital shearography measures the spatial derivative of out-of-plane surface displacement under a small load (thermal, vacuum, or vibration), revealing defects as local strain anomalies. It is sensitive to relative motion, so the end-effector must be mechanically stable during the measurement.

---

### End-Effector Architecture

An NDI end-effector decomposes into subsystems:

| Subsystem | Function | Typical Implementation |
| --- | --- | --- |
| Mechanical interface | Attach to robot, enable tool change | ISO 9409-1 flange, quick-change tool changer |
| Compliance / gimbal | Follow surface, absorb error | Spring or pneumatic Z-axis, 2-DOF pitch/roll gimbal |
| Normality and standoff sensing | Measure tilt and distance | 3+ laser/ultrasonic distance sensors, or force sensing |
| Sensor payload | Generate and receive signal | UT probe/array, ECA coil array, IR camera + flash, laser head, X-ray source/detector |
| Coupling system | Transmit energy | Water jet, water-filled tire, gel, air, none |
| Position registration | Tag data | Robot pose stream, encoder pulses, external tracker |
| Cable and fluid management | Route signals/water | Dress pack, rotary unions, sealed connectors |
| Safety | Protect part/people | Breakaway clutch, e-stop interlocks, laser/X-ray interlocks |

(svg_diagram) The following figure shows a through-transmission squirter pair on a C-frame yoke, a common two-sided ultrasonic configuration.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" aria-label="Through-transmission squirter end-effector pair (svg_diagram)">
<title>Through-Transmission Squirter End-Effector Pair (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#f7f7f7" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Through-Transmission Squirter End-Effector Pair (svg_diagram)</text>
<rect x="60" y="190" width="440" height="14" fill="#9aa5b1" stroke="#333333" />
<rect x="340" y="50" width="80" height="30" fill="#d9e2ec" stroke="#333333" />
<rect x="372" y="80" width="16" height="10" fill="#bbbbbb" stroke="#333333" />
<rect x="360" y="90" width="40" height="50" fill="#f0c674" stroke="#333333" />
<polygon points="365,140 395,140 388,160 372,160" fill="#cccccc" stroke="#333333" />
<rect x="377" y="160" width="6" height="30" fill="#4aa3df" />
<rect x="377" y="204" width="6" height="30" fill="#4aa3df" />
<polygon points="372,234 388,234 395,254 365,254" fill="#cccccc" stroke="#333333" />
<rect x="360" y="254" width="40" height="50" fill="#f0c674" stroke="#333333" />
<rect x="372" y="304" width="16" height="10" fill="#bbbbbb" stroke="#333333" />
<rect x="340" y="314" width="80" height="30" fill="#d9e2ec" stroke="#333333" />
<path d="M420 65 H525 V329 H420" fill="none" stroke="#666666" stroke-width="8" />
<rect x="530" y="177" width="70" height="40" fill="#c8d6a8" stroke="#333333" />
<line x1="380" y1="165" x2="380" y2="232" stroke="#c0392b" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#arrR)" />
<line x1="100" y1="372" x2="300" y2="372" stroke="#222222" stroke-width="2" marker-end="url(#arrK)" />
<g font-family="Arial, sans-serif" font-size="12" fill="#222222">
<text x="332" y="69" text-anchor="end">Compliant gimbal + normal sensors</text>
<text x="352" y="119" text-anchor="end">Transmitter (Tx) focused probe</text>
<text x="370" y="178" text-anchor="end">Laminar water jet</text>
<text x="352" y="283" text-anchor="end">Receiver (Rx) focused probe</text>
<text x="332" y="335" text-anchor="end">Compliant gimbal + normal sensors</text>
<text x="70" y="228">CFRP panel under test</text>
<text x="406" y="119">Water in</text>
<text x="396" y="186">Sound path Tx to Rx</text>
<text x="535" y="150">C-frame yoke</text>
<text x="565" y="202" text-anchor="middle">Flange</text>
<text x="532" y="236" font-size="11">ISO 9409-1 interface</text>
<text x="310" y="376">Scan direction (position-triggered acquisition)</text>
</g>
</svg>

---

### Ultrasonic End-Effector Families

| Type | Coupling | Typical Use | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Squirter (water-jet) single-sided pulse-echo | Laminar water jet | Large CFRP skins, one-sided access | Non-contact, fast, tolerant of curvature | Water management, jet stability, needs near-normal incidence |
| Squirter through-transmission (two-sided) | Two water jets | Panels, skins, honeycomb skin quality | Robust against attenuation, good for porosity | Requires access to both sides and synchronized motion |
| Water-filled roller / wheel probe | Liquid-filled tire with thin surface film | Contact scanning, flatter surfaces | Continuous contact, compact | Wear, couplant film control, surface-quality dependence |
| Dry-coupled wheel / elastomer probe | Compliant elastomer, little or no fluid | Where water is undesirable | Clean, no liquid handling | Lower sensitivity, wear, contact-force sensitivity |
| Phased-array (PAUT) water-coupled head | Water column, wedge, or sled | High-coverage CFRP inspection | Wide swath, electronic scanning, focusing | Higher system cost, data volume |
| Conformable / radius PAUT | Wedge or gel | Stringer radii, T-joints, corners | Reaches difficult geometry | Geometry-specific, fixtures needed |
| Air-coupled UT | Air (typically 50 kHz to 1 MHz) | Honeycomb, moisture-sensitive parts | No fluid contact | Large impedance mismatch, low sensitivity, slow |
| Laser ultrasonics (LUT) | None (laser generation and detection) | Complex contours, high standoff | Couplant-free, tolerant of alignment | Lower sensitivity than piezo, heavy, Class 4 laser |

#### Squirter End-Effector Details

- **Nozzle:** diameters typically range from a few millimetres to around 10 mm. Jet laminarity is critical, because turbulence or air bubbles scatter and attenuate the beam.
- **Standoff:** the jet should be kept short enough to remain laminar. The focused probe's focal length determines optimal water path.
- **Water supply:** filtered, often degassed or deionized water with a recirculation and drain system. Flow requirements depend on nozzle size and pressure and vary by system.
- **Alignment:** angular tolerance is typically a few degrees, depending on frequency, jet diameter, and technique [Inference: verify with an angular sensitivity test for each application].
- **Residue:** specify cleaning or drying steps to avoid water contamination of bonded or painted surfaces.

#### Phased-Array Considerations

Throughput for an array head with $N_{beams}$ electronic scan positions per mechanical step, spatial resolution $\Delta x$ along the scan, pulse repetition frequency $f_{PRF}$, and averaging $N_{avg}$ is:

$$v_{max}=\frac{\Delta x\,f_{PRF}}{N_{beams}\,N_{avg}}$$

#### Sandwich Structures

For honeycomb, water ingress at cut edges and fasteners is a risk, so inspection techniques often avoid water. Common options are air-coupled UT, tap testing, thermography, shearography, or X-ray.

---

### Eddy Current End-Effectors

- **Surface and near-surface metals:** Eddy current array (ECA) heads with multiple coils cover wide swaths. They are used for aluminum skin lap joints, rivet rows, and fatigue cracks.
- **Fastener holes:** rotating or bolt-hole probes scan hole bores. These are often mounted on a spindle or fastening end-effector.
- **Lift-off control:** the end-effector uses compliant spring mounts, a gimbal, or active standoff control. Eddy current signals vary quickly with lift-off and tilt.
- **CFRP:** conductivity is low and anisotropic, so eddy current on CFRP is typically a specialized technique for fiber orientation or waviness [Inference: capability depends on frequency and laminate].

---

### Thermography End-Effectors

A typical **flash thermography** end-effector contains:

- Flash lamp head (high-energy pulse) or halogen lamps for lock-in modulated heating
- Infrared camera: cooled mid-wave for high speed or uncooled long-wave for lower cost
- Shroud or skirt that blocks ambient light and reflections
- Standoff sensing and trigger electronics

Design issues:

- **Illumination uniformity** strongly affects false indications.
- **Surface emissivity variation** from paint or contamination changes apparent temperature and can mask defects.
- **Field of view and tiling:** large areas are inspected in overlapping tiles and stitched. The robot must repeat poses accurately and consider the tile overlap.
- **Thermal dwell:** the robot must hold still until the thermal sequence has been captured.
- **Inductive or hot-air excitation** may be used for specific structures instead of flash lamps.

---

### Shearography, Radiography, and Other Sensor Heads

#### Shearography

- Laser illumination head, shearing-interferometer camera, and a stress source such as a vacuum hood or heater
- Must be vibration-isolated. Robot-held versions typically use a stable-hold and settle strategy.
- Well suited to large-area disbond and impact damage in sandwich panels.
- Lasers require appropriate safety class controls.

#### Robot-Held Radiography

- X-ray source on one robot and flat-panel detector on another, with synchronized positioning
- Backscatter X-ray allows single-sided inspection when access to the back is limited
- Requires a shielded cell, interlocks, and radiation safety management

#### Automated Tap Testing

- A solenoid-driven hammer and accelerometer or microphone detect local stiffness changes
- Fast and low-cost for detecting loose or disbonded skin-to-core regions
- Result depends on impact energy and local stiffness, so reference panels are needed

#### Optical and Metrology Sensors

- **3D structured-light scanners and laser profilometers** measure surface geometry and register the part to its CAD model.
- **In-process AFP/ATL inspection:** a laser profilometer or camera integrated into the fiber placement head measures gaps, overlaps, and foreign objects between plies.
- **Borescopes and snake-arm/continuum robots** carry cameras and lights into confined spaces such as wing boxes.

---

### Method Selection Guide

```mermaid
flowchart TD
    S["Start: structure and defect of interest"] --> M{"Material and structure"}
    M -->|"Solid CFRP laminate"| L{"Defect class"}
    M -->|"Sandwich / honeycomb"| H["Air-coupled UT, tap test, shearography, thermography, X-ray"]
    M -->|"Metallic skin or fastener rows"| ME["Eddy current array, rotating ECT, UT thickness"]
    L -->|"Delamination, porosity, inclusion"| U["Squirter UT (PE or TTU), roller UT, PAUT"]
    L -->|"Shallow damage, large area, fast screening"| T["Flash or lock-in thermography"]
    L -->|"Radius, stiffener, bondline"| P["Conformable PAUT radius probe"]
    L -->|"Ply gaps, overlaps, FOD during layup"| A["In-process laser profilometer or camera"]
    U --> Q{"Two-sided access?"}
    Q -->|"Yes"| TTU["Dual squirter through-transmission"]
    Q -->|"No"| PE["Single-sided pulse-echo or PAUT"]
```

---

### Mechanical Design

#### Compliance and Normality

Most NDI methods require the sensor axis to be close to the surface normal. The end-effector achieves this with:

- **Passive compliance:** springs or pneumatic cylinders in Z, and a gimbal (pitch/roll) that lets the probe self-align to the surface.
- **Active normality correction:** distance sensors measure tilt, and the robot corrects tool orientation in real time.
- **Remote center compliance:** places the compliant pivot near the probe tip to reduce lateral displacement when tilting.

**Three-point normal estimation.** Place three distance sensors at angles of 90°, 210°, and 330° on a radius $r$ around the sensor axis, reading distances $d_1,d_2,d_3$ along the tool Z axis. The local surface plane is $z=ax+by+c$ with slopes:

$$a=\frac{d_3-d_2}{\sqrt{3}\,r},\qquad b=\frac{2d_1-d_2-d_3}{3r}$$

The tilt angle and standoff are:

$$\theta=\arctan\sqrt{a^2+b^2},\qquad h=\frac{d_1+d_2+d_3}{3}$$

The direction the tool Z axis should align to is proportional to $(-a,-b,1)$.

#### Contact Force

For contact probes with a spring of stiffness $k$ and preload $F_0$, force at displacement $\delta$ is:

$$F=F_0+k\delta$$

A softer spring tolerates more robot path error at the cost of a larger travel range. Pneumatic regulators give nearly constant force over travel. Active force control uses a load cell and the robot's motion controller.

#### Other Design Requirements

- **Stiffness and dynamics:** the end-effector's first natural frequency should be well above the scan-induced excitation to avoid vibration artifacts.
- **Mass and center of gravity:** keep payload and moment within robot limits, and keep the center of gravity close to the flange to preserve path accuracy.
- **Materials:** use non-marring wear surfaces (UHMW, PEEK, PTFE) at contact points, and avoid galvanic couples with the structure. Avoid silicone-based lubricants or couplants where the part will later be bonded or painted.
- **Sealing:** water-exposed components need appropriate ingress protection, and cables should use sealed connectors and drip loops.
- **Collision protection:** a breakaway clutch with a sensor signal stops the robot when a limit is exceeded.
- **Quick-change interfaces:** tool changers and kinematic mounts allow probe swap without recalibration, when repeatability permits.
- **Fluid management:** rotary unions, drip trays or vacuum drains, and filters. Drying steps may be required before the part proceeds to the next process.

---

### Robot and Motion Considerations

#### Accuracy versus Repeatability

Industrial robots typically have good repeatability (often on the order of 0.05 to 0.1 mm) but much worse uncalibrated absolute accuracy (often on the order of millimetres at extended reach) [Inference: values vary widely by model, load, and pose]. Methods to manage this:

- **Part registration:** touch-probe, laser tracker, photogrammetry, or 3D scanning to find the part in the robot frame, using a best-fit transformation (for example Kabsch/ICP).
- **Robot calibration:** kinematic and compliance calibration to improve absolute accuracy (see ISO 9283 for performance criteria).
- **External position feedback:** laser tracker or encoder-based measurement for large cells.
- **Track or rail axes:** extra axes extend reach and are included in the kinematic calibration.

#### Scan Planning

For a sensor swath width $W$ and desired overlap fraction $o$, the index (step-over) distance is:

$$\Delta s=W(1-o)$$

**Coverage rate** has an acoustic (or acquisition) limit and a mechanical limit:

$$C_{acq}=\frac{\Delta x\,\Delta y\,f_{PRF}}{N_{avg}},\qquad C_{mech}=v_{mech}\,W_{eff}$$

The achievable coverage is $C=\min(C_{acq},C_{mech})$ before turnaround and overlap losses. A single-element probe has a narrow swath, so it is usually limited mechanically, while an array has a wide swath but is limited by acquisition rate.

#### Latency and Bidirectional Scanning

When position is read from the robot controller with delay $\tau$, data is shifted along the scan direction by:

$$\Delta x=v\,\tau$$

Forward and reverse passes shift in opposite directions, which produces a zig-zag or "comb" artifact at edges. For $v=300$ mm/s and $\tau=10$ ms, the error is 3 mm per pass and 6 mm between them. Fix this with hardware position triggering, timestamp interpolation, or a measured latency offset.

#### Multi-Robot and Alternative Platforms

- **Dual-robot synchronized motion** for two-sided TTU or X-ray, with tolerance requirements on relative position.
- **Gantry or bridge systems** for large flat or gently curved panels.
- **Turntables or rotators** for barrel sections and tubes.
- **Crawlers, vacuum-attached or magnetic** for in-service inspection of large structures [Inference: payload and sensor options vary by platform].

---

### Control and Data Integration

#### End-to-End Workflow

```mermaid
flowchart TD
    A["CAD model / digital twin"] --> B["Inspection plan: zones, method, sensitivity"]
    B --> C["Path generation: raster on surface with normals"]
    C --> D["Offline simulation: reachability, collision, cycle time"]
    D --> E["Part registration: scan or tracker fits CAD to cell"]
    E --> F["Scan execution with position-synchronized acquisition"]
    F --> G["Real-time QC: coupling loss, tilt, force"]
    G --> H["Data storage: A-scan / C-scan with pose metadata"]
    H --> I["Analysis: thresholds, sizing, optional ML"]
    I --> J["Projection onto CAD mesh and report"]
    J --> K{"Accept?"}
    K -->|"Yes"| L["Release part"]
    K -->|"No"| M["Disposition: rework or engineering review"]
```

#### Position-Synchronized Acquisition

Three common strategies:

1. **Hardware triggering:** the controller emits pulses at fixed distance intervals to the instrument. Low latency and a strong default.
2. **Timestamp interpolation:** acquire waveforms with timestamps, log robot poses, and interpolate afterwards. Flexible, but requires clock synchronization.
3. **Software streaming:** poses are sent via the robot's real-time interface. Latency and jitter vary by controller and network, so they should be measured.

#### Force Control Loop

An admittance controller converts force error into a position correction along the tool axis:

$$M\ddot{x}+D\dot{x}+Kx=F_{meas}-F_{des}$$

#### Data Formats and Reporting

- **DICONDE (ASTM E2339):** a standard for NDT data and metadata exchange.
- **C-scans** are mapped to the CAD surface mesh so the defect location is in part coordinates.
- **Acceptance** is evaluated by area, depth, amplitude drop, or attenuation versus reference. Thresholds are defined by the OEM specification.
- **Machine-learning-assisted analysis** can support defect classification. Its qualification depends on validated training data [Inference: regulatory acceptance varies].

#### Example Code

The following Python snippets are illustrative. Behavior depends on the robot controller, instrument interface, and sign conventions.

```python
import numpy as np

def tilt_from_three_sensors(d, r):
    """
    d = (d1, d2, d3): distances [mm] from three sensors at 90, 210, 330 deg
    r = sensor radius [mm]. Tool +Z points toward the surface.
    Returns: desired approach direction (tool frame), tilt [deg], standoff [mm].
    """
    d1, d2, d3 = d
    a = (d3 - d2) / (np.sqrt(3.0) * r)
    b = (2.0 * d1 - d2 - d3) / (3.0 * r)
    n = np.array([-a, -b, 1.0])
    n /= np.linalg.norm(n)
    tilt_deg = np.degrees(np.arctan(np.hypot(a, b)))
    standoff = (d1 + d2 + d3) / 3.0
    return n, tilt_deg, standoff


def max_scan_speed(dx, prf, n_beams=1, n_avg=1):
    """Acoustic-limited scan speed [mm/s]."""
    return dx * prf / (n_beams * n_avg)


def raster_path(surface, u_range, v_range, swath, overlap, step, standoff):
    """
    surface(u, v) -> (point[3], outward_normal[3])
    u: scan direction, v: index direction. Returns list of (tool_pos, approach_dir).
    """
    index = swath * (1.0 - overlap)
    v_vals = list(np.arange(v_range[0] + swath / 2,
                            v_range[1] - swath / 2 + 1e-9, index))
    # Add a final strip if the last strip does not reach the far edge
    if v_vals and v_vals[-1] + swath / 2 < v_range[1] - 1e-6:
        v_vals.append(v_range[1] - swath / 2)
    u_vals = np.arange(u_range[0], u_range[1] + 1e-9, step)
    path = []
    for i, v in enumerate(v_vals):
        us = u_vals if i % 2 == 0 else u_vals[::-1]   # boustrophedon
        for u in us:
            p, n = surface(u, v)
            path.append((p + n * standoff, -n))
    return path, len(v_vals)


R = 2900.0  # fuselage radius [mm]
def fuselage(u, v):
    th = v / R
    p = np.array([u, R * np.cos(th), R * np.sin(th)])
    n = np.array([0.0, np.cos(th), np.sin(th)])
    return p, n


n, tilt, h = tilt_from_three_sensors((52.0, 50.0, 51.0), r=30.0)
print("approach dir:", np.round(n, 4), "tilt [deg]:", round(tilt, 2), "standoff [mm]:", h)

v = max_scan_speed(dx=1.0, prf=5000, n_beams=64, n_avg=1)
print("v_max [mm/s]:", v, " coverage [mm^2/s]:", v * 64)

path, strips = raster_path(fuselage, (0, 1000), (0, 600), swath=64,
                           overlap=0.10, step=10.0, standoff=h)
print("strips:", strips, " waypoints:", len(path))
```

**Output**

```plaintext
approach dir: [-0.0192 -0.0333  0.9993] tilt [deg]: 2.2 standoff [mm]: 51.0
v_max [mm/s]: 78.125  coverage [mm^2/s]: 5000.0
strips: 11  waypoints: 1111
```

Position interpolation for timestamped acquisition:

```python
def interpolate_position(t_acq, t_pose, xyz):
    """Linear interpolation of translation. Use slerp for orientation."""
    return np.column_stack([np.interp(t_acq, t_pose, xyz[:, k]) for k in range(3)])
```

Admittance controller for contact force:

```python
class AdmittanceZ:
    """Convention: positive output retracts the tool from the surface."""
    def __init__(self, M=2.0, D=40.0, K=0.0, dt=0.004, f_des=20.0, x_lim=5.0):
        self.M, self.D, self.K, self.dt = M, D, K, dt
        self.f_des, self.x_lim = f_des, x_lim
        self.x = 0.0
        self.v = 0.0

    def step(self, f_meas):
        e = f_meas - self.f_des          # pressing harder than desired -> positive
        acc = (e - self.D * self.v - self.K * self.x) / self.M
        self.v += acc * self.dt
        self.x += self.v * self.dt
        self.x = float(np.clip(self.x, -self.x_lim, self.x_lim))
        return self.x                    # displacement command [mm], clamped
```

---

### Worked Example: Squirter PAUT End-Effector for a CFRP Wing Skin

**Example**

Requirements:

- Panel: 12 m² CFRP wing skin, 6 mm thick, gentle curvature
- Resolution cell: $\Delta x=\Delta y=1$ mm
- Instrument PRF: 5 kHz, no averaging
- Robot scan speed limit for stable path: 300 mm/s

Option A uses a single-element squirter with a 1.5 mm index step.

- $C_{mech}=300\times1.5=450$ mm²/s
- $C_{acq}$ is not limiting (the acoustic limit would be above 3000 mm²/s)
- Time $\approx12\times10^6/450\approx26{,}700$ s, or about 7.4 h

Option B uses a 64-element water-coupled PAUT head with 64 mm swath and 1 mm electronic resolution.

- $v_{max}=1\times5000/64\approx78$ mm/s
- $C_{acq}=1\times1\times5000=5000$ mm²/s
- $C_{mech}=300\times64=19{,}200$ mm²/s, so acquisition is the limit
- Time $\approx12\times10^6/5000=2400$ s, or about 40 min

**Output**

| Configuration | Limiting Factor | Coverage Rate | Estimated Scan Time |
| --- | --- | --- | --- |
| Single-element squirter | Mechanical speed | 450 mm²/s | about 7.4 h |
| 64-element PAUT head | Acquisition rate | 5000 mm²/s | about 40 min |

These values are idealized. Overlap, turnaround time, calibration checks, and reduced speed on curved regions will lengthen real cycle time. Arrays also produce roughly 64 times more A-scans per mechanical step, which affects storage and processing.

---

### Calibration, Qualification, and Validation

#### Calibration Layers

1. **Sensor calibration:** sensitivity setting using a reference standard, with time-corrected gain (TCG) or distance-amplitude correction for depth.
2. **TCP calibration:** determine the sensor's working point (for example, jet focal point or camera optical center) relative to the flange.
3. **Hand-eye / sensor-to-tool calibration** for cameras, scanners, and distance sensors.
4. **Cell calibration:** register the part and robot frames with a tracker or scanner.
5. **System latency calibration:** measure the delay between position and acquisition.

#### Reference Standards

- Flat-bottom holes, side-drilled holes, and stepped wedges for UT
- CFRP panels with embedded inserts (for example, PTFE film) simulating delaminations
- Impact-damaged reference panels
- Sandwich panels with known disbonds and core defects
- Notched metallic coupons for eddy current

#### Probability of Detection (POD)

POD characterizes how reliably a system finds flaws of size $a$. A common log-normal model:

$$\mathrm{POD}(a)=\Phi\!\left(\frac{\ln a-\mu}{\sigma}\right)$$

where $\Phi$ is the standard normal cumulative distribution, and $\mu,\sigma$ are fit from data. The metric $a_{90/95}$ is the flaw size detected with 90% probability at 95% confidence. Studies follow MIL-HDBK-1823A and include the robot, end-effector, and analysis workflow, not only the sensor.

#### Routine Checks

- Daily or per-shift reference-panel scan to verify sensitivity and positioning
- Periodic geometric verification against a tracker
- Wear checks on contact surfaces, nozzles, and wheels
- Water quality and filter checks
- Bidirectional alignment test (latency)

---

### Safety, Standards, and Compliance

| Topic | Reference | Relevance |
| --- | --- | --- |
| NDT of composites, general guide | ASTM E2533 | Method overview for polymer-matrix composites in aerospace |
| Ultrasonic testing of flat composite panels and sandwich core | ASTM E2580 | Practice for UT of flat panels and cores |
| Infrared flash thermography | ASTM E2582 | Flash thermography of composite panels and repairs |
| Digital radiography | ASTM E2698 | Radiological examination using digital detector arrays |
| NDT data exchange | ASTM E2339 (DICONDE) | Data and metadata format |
| NDT terminology | ASTM E1316 | Common vocabulary |
| Personnel qualification | ISO 9712, EN 4179 / NAS 410 | Qualification and certification of NDT personnel |
| POD methodology | MIL-HDBK-1823A | System reliability assessment |
| Robot safety | ISO 10218-1/-2, ISO/TS 15066 | Industrial and collaborative robot requirements |
| Robot performance | ISO 9283 | Accuracy and repeatability test criteria |
| Robot flange | ISO 9409-1 | Mechanical interface dimensions |
| Laser safety | IEC 60825-1 | Classification and controls |

Verify current revisions, and note that OEM process specifications generally take precedence for production acceptance.

Hazards and controls:

- **Laser (LUT, shearography):** enclosure, interlocks, and eyewear as required by class.
- **Ionizing radiation:** shielded cell, interlocks, dosimetry, and trained personnel.
- **High-energy flash lamps:** high voltage and intense light, so shrouds and interlocks are needed.
- **Water and electricity:** ingress protection, grounding, and leak detection.
- **Robot collisions:** workspace limits, speed limits, and breakaway protection.
- **Part damage:** force limits and compliant mounts protect thin skins and honeycomb.

---

### Troubleshooting

| Symptom | Likely Causes | Typical Remedy |
| --- | --- | --- |
| Signal dropouts in squirter UT | Air bubbles, turbulent jet, nozzle blockage | Degas water, clean/replace nozzle, check flow and pressure |
| Amplitude varies across panel | Tilt from normal, standoff drift, coupling variation | Verify normality sensing, recalibrate standoff, check TCG |
| Zig-zag edges in C-scan | Latency between acquisition and position | Hardware trigger, measure and apply offset |
| Banding along index direction | Insufficient overlap, swath edge sensitivity falloff | Increase overlap, check element sensitivity |
| False indications in thermography | Non-uniform lighting, emissivity variation, reflections | Use shroud, normalize, mask paint-boundary regions |
| Positioning error versus CAD | Poor registration, robot calibration drift | Re-register part, run tracker verification |
| Rapid probe wear | Excess contact force, abrasive surface | Reduce preload, change wear material |
| Noise bursts | Cable flexing, grounding, EMI from drives | Use shielded cables, review grounding, route separately from power |

---

### Emerging Developments

- **Digital twin integration:** inspection results linked to as-built data, and used to adapt future inspection plans.
- **Collaborative and mobile robots** for in-service inspection in hangars [Inference: adoption and certification path vary by operator].
- **In-process inspection** on layup heads to reduce downstream NDI burden.
- **Larger arrays and full-matrix capture** methods for improved resolution, with higher data and processing demands.
- **Laser-based and terahertz techniques** for non-contact inspection, still limited by sensitivity, penetration, or cost in certain applications.
- **Machine learning** for automated defect recognition, with qualification and traceability requirements for production use.

**Conclusion**

NDI end-effectors integrate sensing physics, mechanical compliance, fluid or optical management, and robot control into a repeatable measurement system. The sensor sets the theoretical detection capability. The end-effector determines whether that capability is realized on a curved, large, real-world structure at production speed. Good designs emphasize normality and standoff control, stable coupling, accurate position registration, and verified qualification through reference standards and POD studies.

**Related Topics**

- Phased array ultrasonic probe design and focal law generation
- Robot absolute accuracy calibration and laser tracker integration
- Force-controlled compliance devices and admittance control
- Automated fiber placement in-process inspection heads
- Offline programming and path generation from CAD surfaces
- DICONDE data pipelines and CAD-mapped C-scan visualization
- Laser ultrasonic systems and laser safety engineering
- Probability of detection study design for automated NDI
- Crawler and mobile platforms for in-service inspection
- Collision protection and tool changer design for robotic cells