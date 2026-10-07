## Bead Shape, Volume Control, and Path Planning


### Overview

In robotic dispensing (adhesives, sealants, gaskets, potting compounds, thermal interface materials, lubricants), the quality of a joint or seal is determined by three tightly coupled factors:

- **Bead shape**: the cross-sectional geometry (width, height, profile) of the deposited material.
- **Volume control**: the accuracy and repeatability of the material mass or volume delivered per unit path length or per dot.
- **Path planning**: the trajectory, speed profile, and orientation of the dispensing end-effector relative to the substrate.

These cannot be tuned independently. Bead cross-section depends on flow rate, travel speed, nozzle geometry, standoff height, and material rheology. Flow rate depends on pump behavior, pressure, temperature, and viscosity. Travel speed depends on the robot path, including accelerations at corners.

**Key Points**

- The governing relationship is **flow-rate to speed matching**: the bead cross-sectional area is approximately $A = Q / v$, where $Q$ is volumetric flow rate and $v$ is tool travel speed.
- Corners, start points, and stop points are the dominant sources of defects (blobs, skips, tails, thin spots).
- Closed-loop control (flow feedback, vision inspection) improves consistency but does not replace correct open-loop tuning of path and dispensing parameters.
- Material behavior (viscosity, thixotropy, shear thinning, pot life) varies with temperature and time, so parameters validated at one condition may not hold at another.

---

### Bead Geometry Fundamentals

#### Cross-Section Parameters

| Parameter | Symbol | Description |
| --- | --- | --- |
| Bead width | $w$ | Lateral extent of the deposited material on the substrate |
| Bead height | $h$ | Peak height above the substrate |
| Cross-sectional area | $A$ | Area of the bead profile, linked to volume per unit length |
| Contact angle | $\theta$ | Angle between the substrate and the bead edge tangent |
| Standoff height | $g$ | Distance between the nozzle tip and the substrate |
| Nozzle inner diameter | $d_n$ | Internal diameter of the dispensing tip |
| Aspect ratio | $h/w$ | Indicates how tall or flat the bead is |

#### Volume per Unit Length

For a continuous bead, conservation of volume gives

$$A = \frac{Q}{v}$$

so the volume deposited per unit length is

$$\frac{dV}{dL} = A = \frac{Q}{v}$$

**Example.** A sealant is dispensed at $Q = 0.6\ \text{cm}^3/\text{min}$ while the robot travels at $v = 200\ \text{mm/s}$.

Convert units: $Q = 0.6\ \text{cm}^3/\text{min} = 600\ \text{mm}^3/\text{min} = 10\ \text{mm}^3/\text{s}$.

$$A = \frac{10\ \text{mm}^3/\text{s}}{200\ \text{mm/s}} = 0.05\ \text{mm}^2$$

**Output:** a bead cross-sectional area of $0.05\ \text{mm}^2$ (for instance, approximately a $0.5\ \text{mm}$ wide by $0.13\ \text{mm}$ high lens-shaped profile, under an assumed parabolic shape). The actual width and height depend on the material, wetting, and nozzle.

#### Common Bead Profiles

| Profile | Typical Cause | Typical Application |
| --- | --- | --- |
| Round / semicircular | Round nozzle, moderate standoff, non-slumping material | General sealing, gasketing |
| Flat / ribbon | Low standoff, nozzle pressed toward the surface, or flat nozzle | Wide bonding area, uniform thin layers |
| Triangular / V-shaped | V-notch nozzle | Windshield urethane, structural adhesive beads |
| Tall / peaked | High standoff with high-yield-stress material | Formed-in-place gaskets, ribbed seals |
| Slumped / spread | Low-viscosity or low-yield-stress material, long open time | Self-leveling coatings, thin film coverage |

#### Approximating Cross-Section Area

For a bead idealized as a parabolic cap of width $w$ and height $h$:

$$A \approx \frac{2}{3}\, w\, h$$

For a circular segment, a different formula applies. [Inference] These idealizations are first-order estimates for process setup, and measured profiles (laser profilometry or sectioning) should be used for validation.

---

### Factors Governing Bead Shape

#### Nozzle Geometry

- **Round nozzles** give symmetric beads and are the default choice. Bead width is typically near the nozzle inner diameter, scaled by standoff and flow.
- **Flat, slotted, or fan nozzles** produce wide, thin beads or films.
- **V-notch and shaped nozzles** give specific profiles, with orientation sensitivity. The nozzle must be oriented relative to the path direction, which adds a rotational degree of freedom to the path plan.
- **Needle length and bore** affect pressure drop, so smaller bores demand higher pressure for the same flow.

#### Standoff Height

Standoff height $g$ strongly influences bead shape:

- **Low standoff** (nozzle close to the surface) compresses the material and widens the bead, which can improve adhesion but risks nozzle contact with the part.
- **High standoff** lets the material form a rope before contact. This can cause stringing, waviness, or poor placement accuracy.

A common starting point in process development is a standoff on the order of 0.5 to 1 times the nozzle inner diameter, then tuning from there. [Unverified] This rule of thumb varies by material and application and should be confirmed experimentally.

#### Material Rheology

Most dispensed materials are **non-Newtonian**. A common model for shear-thinning fluids is the power-law:

$$\eta = K\, \dot{\gamma}^{\,n-1}$$

where $\eta$ is apparent viscosity, $\dot{\gamma}$ is shear rate, $K$ is the consistency index, and $n$ is the flow behavior index ($n < 1$ for shear-thinning).

Related considerations:

- **Yield stress** determines whether the bead holds its height after deposition (non-slumping) or flows out.
- **Thixotropy** means viscosity recovers over time after shear, so the bead may be fluid in the nozzle and then stiffen on the part.
- **Die swell** (extrudate swell) can make the deposited bead wider than the nozzle bore for viscoelastic materials.
- **Temperature** shifts viscosity significantly. Heated cartridges, hoses, and nozzles are used to stabilize it.
- **Cure and pot life** change viscosity during the working window, particularly for two-component systems.

#### Surface Interaction

Substrate surface energy, cleanliness, and roughness affect wetting, spreading, and contact angle. Plasma or primer treatments change wetting and therefore change bead width for the same dispensed volume.

---

### Volume Control

#### Dispensing Technologies and Their Control Characteristics

| Technology | Principle | Volume Control Characteristic |
| --- | --- | --- |
| Time-pressure | Air pressure applied to a syringe or cartridge for a set time | Simple and inexpensive. Output varies with fill level, viscosity, and temperature |
| Positive displacement piston | Piston meters a defined volume per stroke | Good volumetric repeatability, suited to dots and short beads |
| Progressive cavity (screw / auger) | Rotor-stator or auger meters material per revolution | Flow approximately proportional to speed, suited to continuous beads and filled materials |
| Gear pump | Meshing gears meter volume per revolution | Smooth flow, common in inline sealing systems |
| Servo-driven cartridge / ram | Servo drives a piston at a commanded rate | Direct flow-rate control, easy to synchronize with robot speed |
| Jetting | Rapid piston or valve action ejects discrete droplets | Non-contact, high-speed dot or short-line deposition |
| Metering (mix) systems for 2K | Ratio-controlled dual pumps feeding a static or dynamic mixer | Controls both flow rate and mix ratio |

#### Flow Calculation for Pumps

For a positive-displacement pump with displacement per revolution $V_{rev}$ and rotational speed $N$ (rev/s):

$$Q = \eta_v\, V_{rev}\, N$$

where $\eta_v$ is the volumetric efficiency. Volumetric efficiency is below unity because of internal leakage or compressibility, and it varies with pressure and viscosity.

For a Newtonian fluid in a long tube (laminar flow), the Hagen–Poiseuille relation describes pressure drop:

$$Q = \frac{\pi\, d^4\, \Delta P}{128\, \mu\, L}$$

with tube diameter $d$, pressure drop $\Delta P$, dynamic viscosity $\mu$, and length $L$. The strong $d^4$ dependence shows why small nozzle bores require much higher pressure. Real dispensing materials are generally non-Newtonian, so this equation is only a qualitative guide. [Inference] For shear-thinning materials, the actual flow at a given pressure is typically higher than the Newtonian estimate.

#### Speed-Synchronized Flow (Flow-to-Speed Tracking)

To maintain constant bead area while the robot speed changes (for example in corners), the controller commands flow proportional to the tool speed:

$$Q_{cmd}(t) = A_{target}\, v(t)$$

Implementation approaches:

1. **Analog or fieldbus flow command**: the robot controller outputs a signal proportional to Cartesian speed to the pump or metering controller.
2. **Electronic gearing / encoder-linked dispensing**: dispenser flow follows robot position or speed through a shared timing signal.
3. **Pressure-regulated systems**: the electropneumatic regulator setpoint is varied with speed. This is simpler but has a slower, less predictable response.

#### Compressibility and Lag

Material, hoses, and air inclusions are compressible, so flow does not respond instantly to a command change. This causes:

- **Start-up lag**: a thin or missing bead at the start.
- **Stop-lag (dribble / tailing)**: material continues to flow after the command stops.

A first-order model of the delivery system is

$$\tau\, \frac{dQ_{out}}{dt} + Q_{out} = Q_{cmd}$$

where $\tau$ is the system time constant. Typical mitigations:

- **Lead-on (pre-flow)**: command flow before the robot starts moving, by a time offset on the order of $\tau$.
- **Lag-off (early close)**: stop flow before the end of the path so the residual flow completes the bead.
- **Suck-back (retraction)**: reverse the piston or open a bypass to relieve pressure at the end.
- **Dispense-valve mounting close to the nozzle**: this reduces the compressible volume.

**Example. Selecting lead-on distance:**

With a time constant $\tau = 0.08\ \text{s}$ and a path speed of $v = 150\ \text{mm/s}$, a lead time of approximately $\tau$ corresponds to

$$d_{lead} \approx v\, \tau = 150 \times 0.08 = 12\ \text{mm}$$

**Output:** the flow command should start roughly 12 mm of travel equivalent before the bead starting point, as an initial value to be tuned on the actual system.

---

### Path Planning

#### Path Elements

| Element | Description | Dispensing Concern |
| --- | --- | --- |
| Start point | Where flow begins | Blob or thin start due to lag |
| Straight segments | Constant-speed lines | Easiest to control |
| Corners | Direction change | Speed drop causes over-deposition if flow is not tracked |
| Arcs / circles | Curved segments | Constant speed possible, tool orientation changes |
| Closed loops | Path returns to start | Overlap or gap at the closure point |
| Splines | Smooth freeform curves | Speed varies with curvature limits |
| Z / standoff variation | Height changes over curved surfaces | Standoff must stay constant to keep bead shape stable |
| End point | Where flow ends | Tail or stringing |

#### Constant Speed and Cartesian Interpolation

The robot controller should move the tool center point (TCP) at a **constant Cartesian speed** along the bead path. Joint-interpolated moves do not keep constant TCP speed, so they should be avoided during dispensing. Linear and circular (or spline) interpolation modes are used instead.

#### Corner Handling

At a sharp corner, a robot must decelerate, which means $v$ drops while $Q$ is fixed, so $A = Q/v$ rises and the bead swells. Strategies:

1. **Corner blending / rounding (continuous-path blending)**: set a blend radius so that the robot passes through the corner at reduced but nonzero speed. The path deviates slightly from the sharp corner geometry.
2. **Flow tracking**: reduce $Q$ in proportion to the actual speed (described above).
3. **Speed limits by curvature**: limit speed so that lateral acceleration $a_n = v^2 / r$ stays within the robot's capability:

$$v_{max} = \sqrt{a_{n,max}\; r}$$

where $r$ is the local radius of curvature. A smaller radius requires a lower speed.

**Example.** A path has a curve with $r = 5\ \text{mm}$ and the allowable lateral acceleration is $a_{n,max} = 2000\ \text{mm/s}^2$.

$$v_{max} = \sqrt{2000 \times 5} = \sqrt{10000} = 100\ \text{mm/s}$$

**Output:** the speed through this curve must not exceed $100\ \text{mm/s}$, so if the straight-line speed is $200\ \text{mm/s}$, flow tracking or a slower overall speed is needed to keep bead area constant.

#### Start/End and Closed-Loop Strategy

For a closed bead (such as a gasket around a perimeter):

- **Overlap strategy**: the path continues past the start point by a short distance, with flow tapering off, so the start and end blend.
- **Offset-end strategy**: the end is placed slightly before the start, and then flow lag fills the gap.
- **Cut-in with tail-off**: the end is ramped down while the path moves along the existing bead.

The best strategy depends on material and tolerance for double-thickness regions. [Unverified] Preferred overlap lengths are typically reported in the range of a few nozzle diameters, but this is application-dependent.

#### Tool Orientation

- **Nozzle perpendicularity**: keep the nozzle axis normal to the surface unless the process requires a deliberate angle (for example, angled placement into a corner or seam).
- **Trailing vs. pushing**: dragging the nozzle (pulling the bead) generally gives better wetting and more controlled placement than pushing the nozzle ahead of the bead. The preferred direction depends on the nozzle type.
- **Shaped nozzles**: the nozzle's rotational orientation must follow the path tangent, so the planner adds a tool-rotation axis (such as a wrist axis or a rotary stage) synchronized to the path.

#### Standoff Control over Curved or Uneven Surfaces

If the surface varies, the standoff $g$ must be held constant to maintain bead shape. Methods:

- **Offline programming from CAD**: path points are generated at constant offset from the CAD surface.
- **Vision or laser-guided path correction**: a 2D or 3D sensor measures the part pose or seam location, and the path is corrected before or during dispensing.
- **Contact or proximity sensing**: a mechanical probe or capacitive sensor measures actual surface height.
- **Compliant mounting**: a spring-loaded nozzle holder tolerates small height errors, though it adds a degree of uncertainty to nozzle position.

#### Multi-Pass and Layered Paths

Applications such as potting, wide-area coating, and 3D-printed structures use multiple passes:

- **Raster (zig-zag) paths**: parallel lines with a defined pitch $p$ for area coverage.
- **Pitch selection**: to achieve a continuous film from adjacent beads, the pitch is usually set smaller than the bead width so neighboring beads overlap or merge:

$$p \le w$$

- **Layer height**: in stacked beads, each layer's height must account for compression and settling.
- **Spiral and contour-parallel paths**: used for circular or irregular areas to minimize start/stop events.

---

### Integration Architecture

```mermaid
flowchart LR
    CAD[CAD / Part Model] --> PP[Path Planner / Offline Programming]
    PP --> RC[Robot Controller]
    VS[Vision / Laser Sensor] --> RC
    RC -->|Speed and position signal| DC[Dispense Controller]
    DC --> PUMP[Pump / Metering Unit]
    PUMP --> NOZ[Nozzle End-Effector]
    NOZ --> PART[Part / Substrate]
    FB[Flow / Pressure Sensor] --> DC
    INSP[Bead Inspection: Vision / Profilometer] --> RC
    INSP --> LOG[Process Data Logger]
    DC --> LOG
```

**Key components:**

1. **Path planner**: generates TCP waypoints, speeds, orientations, and dispense on/off events.
2. **Robot controller**: executes the path at controlled Cartesian speed and sends speed-linked or position-linked signals.
3. **Dispense controller**: converts speed signals into flow commands, handles pre-flow, lag-off, and suck-back.
4. **Pump / metering unit**: delivers volume at the commanded rate.
5. **Sensors and inspection**: monitor flow, pressure, temperature, and the resulting bead.

---

### Example: Dispense Path Generation

The following Python sketch generates waypoints with a lead-on offset, a lag-off offset, and per-segment flow commands proportional to speed. It is a structural illustration, not a drop-in controller program.

```python
import math
from dataclasses import dataclass

@dataclass
class Waypoint:
    x: float
    y: float
    z: float
    speed: float      # mm/s
    flow: float       # mm^3/s

def segment_length(p0, p1):
    return math.dist((p0[0], p0[1], p0[2]), (p1[0], p1[1], p1[2]))

def build_bead_path(points, standoff, target_area, nominal_speed,
                    lead_time, lag_off_dist):
    """
    points:        list of (x, y, z_surface) tuples along the bead
    standoff:      nozzle height above surface (mm)
    target_area:   desired bead cross-section (mm^2)
    nominal_speed: TCP speed on straight segments (mm/s)
    lead_time:     seconds of pre-flow before motion starts
    lag_off_dist:  distance before the end where flow command is cut (mm)
    """
    flow_nominal = target_area * nominal_speed  # Q = A * v

    path = []
    for (x, y, zs) in points:
        path.append(Waypoint(x, y, zs + standoff, nominal_speed, flow_nominal))

    # Total length for lag-off placement
    total_len = sum(segment_length(
        (path[i].x, path[i].y, path[i].z),
        (path[i+1].x, path[i+1].y, path[i+1].z))
        for i in range(len(path) - 1))

    # Mark flow-off position
    flow_off_at = max(total_len - lag_off_dist, 0.0)

    events = {
        "pre_flow_time_s": lead_time,
        "flow_off_distance_mm": flow_off_at,
        "total_length_mm": total_len,
    }
    return path, events

def corner_speed_limit(radius, a_n_max, v_nominal):
    """Limit speed by lateral acceleration, v = sqrt(a_n * r)."""
    if radius <= 0:
        return 0.0
    return min(v_nominal, math.sqrt(a_n_max * radius))

def flow_for_speed(target_area, speed):
    """Flow command that keeps bead area constant: Q = A * v."""
    return target_area * speed

# Example usage
pts = [(0, 0, 0), (50, 0, 0), (50, 30, 0), (0, 30, 0), (0, 0, 0)]
path, ev = build_bead_path(
    pts, standoff=0.4, target_area=0.05, nominal_speed=200.0,
    lead_time=0.08, lag_off_dist=3.0)

print(f"Total length: {ev['total_length_mm']:.1f} mm")
print(f"Flow-off at:  {ev['flow_off_distance_mm']:.1f} mm")
print(f"Corner speed (r=5 mm): {corner_speed_limit(5, 2000, 200):.1f} mm/s")
print(f"Flow at corner speed:  {flow_for_speed(0.05, 100):.2f} mm^3/s")
```

**Output:**



```
Total length: 160.0 mm
Flow-off at:  157.0 mm
Corner speed (r=5 mm): 100.0 mm/s
Flow at corner speed:  5.00 mm^3/s
```

Corner geometry, blend radius, and controller look-ahead determine the real speed profile, so the controller's actual speed should be verified (for example, by logging TCP speed during a dry run) and not assumed from this calculation alone.

---

### Inspection and Quality Verification

| Method | Measures | Notes |
| --- | --- | --- |
| 2D vision (inline) | Bead presence, position, width, continuity | Fast and inexpensive. Limited height information |
| Laser line profilometry | Full cross-section $w$, $h$, $A$ | Gives direct volume per length. Needs line-of-sight and a controlled scan speed |
| Weight check (gravimetric) | Total dispensed mass | Simple periodic calibration check. Converts to volume with known density |
| Flow sensor | Real-time flow rate | Detects clogs, air, and drift. Sensor compatibility with the material matters |
| Pressure monitoring | Pressure trend | A proxy for nozzle clog, viscosity change, or air inclusion |
| Sectioning | Internal voids, wetting, bond line | Destructive, used for validation and troubleshooting |

**Typical acceptance criteria** (to be set per application and customer specification):

- Minimum and maximum bead width and height
- No gaps (continuity) and no overlap beyond tolerance
- Positional tolerance relative to the part feature
- Volume per length within a defined percent window of the target

---

### Calibration Procedure (Generic)

1. **Prime and purge** the system until the material flows bubble-free.
2. **Stabilize temperature** of cartridge, hose, and nozzle at the process setpoint.
3. **Gravimetric calibration**: dispense a known time or stroke into a container, weigh, and compute actual flow versus command. Repeat to assess repeatability.
4. **Set flow-to-speed gain**: determine the command that gives the target bead area $A$ at the nominal speed.
5. **Tune lead-on, lag-off, and suck-back** using a straight test line and a corner test pattern.
6. **Measure bead cross-section** with a profilometer or section, adjusting standoff and flow.
7. **Validate on production geometry**, including worst-case corners and start/stop points.
8. **Record baseline data** (pressure, flow, temperature, bead metrics) for later drift detection.

---

### Troubleshooting

| Symptom | Likely Causes | Corrective Action |
| --- | --- | --- |
| Blob at start | Excess pressure buildup, no lead-on compensation, nozzle dwell before motion | Reduce pre-pressure, adjust lead-on timing, start moving as flow starts |
| Thin or missing start | Lag in flow response, air in line | Add lead-on, purge air, shorten hose |
| Tail or string at end | Residual pressure, no suck-back, high-viscosity material | Add lag-off and suck-back, increase end speed, raise nozzle at the end |
| Swollen corners | Speed drops at corners with fixed flow | Enable flow-to-speed tracking, use blending, reduce path speed |
| Thin spots in curves | Flow not matched to speed at higher speed segments | Verify flow gain and tracking latency |
| Bead width varies along the path | Standoff variation, temperature drift, viscosity change | Hold standoff constant, stabilize temperature, check cartridge fill |
| Intermittent skips | Air entrainment, partial nozzle clog, cavitation | Degas material, clean or replace nozzle, check feed pressure |
| Satellite droplets (jetting) | Excessive speed or velocity, mismatched pulse parameters | Adjust jetting waveform, lower pressure, optimize stroke |
| Bead slumps after deposition | Low yield stress, high temperature, long open time | Adjust formulation or temperature, increase speed, change profile |
| Gap at closed-loop closure | Insufficient overlap, lag at end | Add overlap and taper, adjust lag-off |
| Mix ratio drift (2K) | Pump wear, check-valve leakage, unequal viscosity change | Calibrate ratio, service pumps, monitor ratio sensor |
| Cured material in mixer or nozzle | Idle time beyond pot life | Purge on schedule, replace static mixer, use dwell-purge routines |

---

### Safety and Handling Notes

**Key Points**

- **Material safety**: follow the manufacturer's safety data sheet for isocyanates, solvents, epoxies, and similar chemistries, including ventilation and personal protective equipment.
- **Pressure systems**: cartridges, hoses, and pumps operate under pressure, so depressurize before servicing and inspect hoses for wear.
- **Heated components**: heated cartridges and nozzles can cause burns.
- **Pot-life management**: reactive materials can cure in the system and cause blockages or pressure surges. Establish purge schedules.
- **Collision protection**: needle-type nozzles are delicate and easily damaged. Collision sensors or breakaway mounts protect the nozzle and part.
- **Cleanliness**: contamination in the material path alters flow and bead shape, so use filtered supply and clean-handling practice.

---

**Conclusion**

Bead shape, volume control, and path planning form a single closed engineering problem. The central relation $A = Q/v$ links the dispensing system to the robot trajectory, so any change in path speed must be matched by a corresponding change in flow if the bead is to stay constant. Well-performing dispensing cells combine a rheology-aware choice of nozzle and standoff, a metered and temperature-stabilized delivery system with compensated lead and lag behavior, constant-speed Cartesian paths with deliberate corner and closure handling, and inspection that measures actual bead geometry against specification.

**Related Topics**

- Rheology of adhesives and sealants (shear thinning, thixotropy, yield stress)
- Two-component (2K) metering, mixing, and ratio control
- Jetting valve design and waveform tuning
- Vision-guided seam tracking and adaptive path correction
- Laser profilometry for inline bead inspection
- Offline programming and CAD-to-path generation for dispensing
- Robot blending, look-ahead, and speed-profile planning
- Nozzle design, wear, and cleaning systems
- Statistical process control for dispensing quality
- Thermal management of dispensing materials