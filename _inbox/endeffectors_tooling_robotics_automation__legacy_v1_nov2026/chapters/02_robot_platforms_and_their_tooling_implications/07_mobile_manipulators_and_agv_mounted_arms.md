## Mobile Manipulators and AGV Mounted Arms


### Definition and Scope

A **mobile manipulator** is a robot system in which one or more manipulator arms are mounted on a mobile base, so the arm's workspace can be relocated from one station to another. When the base is an **Automated Guided Vehicle (AGV)** or **Autonomous Mobile Robot (AMR)**, the system is often called an "AGV mounted arm" or "AMR with arm". For end-effector and tooling engineers, the defining feature is that **the tool's position in the world is the product of two independent positioning systems**: a navigation system with centimeter-level accuracy and an arm with sub-millimeter repeatability. Tooling has to bridge the gap between them.

Key terms used in this reference:

- **AGV**: a vehicle that follows fixed or virtual guidance (magnetic tape, wire, floor QR codes, reflectors). Its routes are predefined and its stop positions are usually repeatable.
- **AMR**: a vehicle that localizes itself on a map (typically using LiDAR-based SLAM) and plans paths dynamically around obstacles.
- **Tool Center Point (TCP)**: the reference frame at the working point of a tool, used for motion planning and force control.
- **Stop-and-manipulate**: the base is stationary and braked while the arm works. This is the dominant industrial mode.
- **Coordinated (whole-body) mobile manipulation**: base and arm move simultaneously to achieve one tool motion, for example when opening a door or pushing a cart.
- **Local referencing**: measuring the position of a station or workpiece relative to the arm at run time, so the taught arm motions can be corrected for base positioning error.
- **Power and Force Limiting (PFL)**: a collaborative operating mode that permits human contact as long as contact forces and pressures stay below biomechanical limits.

**Key Points**

- Mobile manipulation couples two subsystems, each usually with its own controller and safety system. Most integration problems occur at the interface between them.
- Base positioning error is typically one to two orders of magnitude larger than arm repeatability, so tools need capture range, compliance, or closed-loop sensing.
- The arm, tool, and workpiece all consume the base's payload and push the center of mass upward, which affects tipping, braking, and runtime.
- Safety is a property of the whole moving system, including the tool and workpiece, not of the arm or the base alone.

### Historical Background

- **1960s–1980s**: Research mobile robots such as Shakey (SRI) established navigation, perception, and planning for mobile platforms, without articulated manipulation.
- **1990s–2000s**: Industrial pilots placed arms on AGVs for machine tending and large-workpiece assembly. They relied on stop-and-locate procedures with mechanical docking features.
- **2010**: The PR2 (Willow Garage) popularized open-source mobile manipulation research, together with the ROS software ecosystem.
- **Mid-2010s**: Commercial industrial mobile manipulators appeared, such as KUKA's KMR iiwa, which mounts a torque-sensing LBR iiwa arm on an omnidirectional platform. Research-oriented platforms such as Fetch and TIAGo followed.
- **Late 2010s**: Integrators began combining collaborative arms (for example Universal Robots) with AMRs (for example MiR), usually with separate base and arm controllers.
- **2020–2021**: Legged platforms with arms (Spot Arm) and purpose-built logistics mobile manipulators (Boston Dynamics Stretch for case handling, Hello Robot Stretch for research) were introduced.
- **2024 onward**: Low-cost mobile bimanual research platforms (Mobile ALOHA) and learned manipulation policies renewed interest in general-purpose mobile manipulation. [Unverified: deployment scale and capability claims change quickly and vary by vendor.]

### Platform Taxonomy

#### Base Types

| Base Type | Motion | Strengths | Tooling-Related Drawbacks |
| --- | --- | --- | --- |
| Differential drive (two drive wheels plus casters) | Nonholonomic | Simple, robust, common in AMRs | Cannot move sideways. Fine lateral alignment needs a maneuver. |
| Mecanum | Holonomic | Sideways alignment without rotation | Wheel slip degrades odometry. Floor-sensitive vibration. Lower load per wheel. |
| Steerable (swerve) | Holonomic | Good traction and accuracy | Mechanical complexity. |
| Ackermann or forklift-type | Car-like | Pallet handling | Large turning radius. Poor for fine station alignment. |
| Tracked | Skid-steer | Rough terrain | Slip, high odometry error, vibration. |
| Legged | Dynamic | Stairs, rough terrain | Balance couples arm and tool forces. Tool reaction force is stability-limited. |

#### AGV vs. AMR as the Platform

| Property | AGV | AMR |
| --- | --- | --- |
| Guidance | Tape, wire, magnets, floor markers, reflectors | Map-based localization (LiDAR SLAM, vision) |
| Route flexibility | Low (fixed routes) | High (dynamic replanning) |
| Stop-position repeatability | Often good at marked stations [Unverified: varies by system] | Typically centimeter-level without additional referencing |
| Layout changes | Require physical changes | Mostly software changes |
| Effect on tooling | Predictable approach, so smaller capture range | More variable approach, so larger capture range and referencing are needed |

#### Arm Mounting Options

| Mounting | Pros | Cons |
| --- | --- | --- |
| Top-center fixed arm | Symmetric reach, lowest tipping moment | Limited reach to floor and low shelves, uses deck area |
| Front or side offset arm | Extends reach toward a station, allows close approach | Shifts the CoM, larger tipping moment, bigger swept area |
| Arm on a vertical lift column | Covers floor to high shelves | Raises the CoM when extended, adds an axis to coordinate, mounting stiffness matters |
| Telescoping arm on a mast | Narrow stowed envelope, reaches into shelves and trailers | Fewer DOF and less tool-orientation freedom |
| Dual arm on a mobile base | Two-handed handling, holder-and-processor tasks | Larger payload budget, more safety integration |

#### Representative Platforms (non-exhaustive, verify current catalogs)

| Platform | Base | Arm | Notes |
| --- | --- | --- | --- |
| KUKA KMR iiwa | Omnidirectional (mecanum) | LBR iiwa, 7-DOF, joint torque sensing | Integrated industrial offering |
| MiR AMR plus UR cobot (integrator solutions) | Differential-drive AMR | Universal Robots arms | Typically separate base and arm controllers and safety systems |
| Clearpath Ridgeback plus UR | Omnidirectional | Universal Robots arms | Research and light industrial use |
| TIAGo (PAL Robotics) | Differential drive | 7-DOF arm on a lift torso | Research and service |
| Boston Dynamics Stretch | Mobile base with turntable | Long telescoping arm with vacuum tool | Case handling and trailer unloading |
| Spot with Spot Arm | Legged | Arm with gripper and camera | Inspection, door opening, valve operation |
| Mobile ALOHA | Wheeled AGV-class base | Two low-cost arms | Imitation-learning research |

### Kinematics and Reference Frames

#### Frame Chain

The pose of the tool in the world is a chain of transforms:

$$^{map}T_{tcp} = {}^{map}T_{base}\;{}^{base}T_{arm}\;{}^{arm}T_{flange}(q)\;{}^{flange}T_{tcp}$$

- $^{map}T_{base}$ comes from localization or from the guidance system and carries the largest uncertainty.
- $^{base}T_{arm}$ is the fixed mounting transform. It is calibrated once and can shift with chassis tilt, flex, or remounting.
- $^{arm}T_{flange}(q)$ is arm forward kinematics, with joint-dependent accuracy.
- $^{flange}T_{tcp}$ is the tool calibration.

A typical ROS 2 frame tree is `map → odom → base_link → arm_base_link → arm links → tool0 → tcp`, with extra frames for cameras, fiducial markers, and station fixtures.

#### Whole-Body Jacobian and Redundancy

For coordinated motion, the tool twist depends on both base and arm velocities:

$$\dot{x}_{tcp} = \begin{bmatrix} J_b & J_a \end{bmatrix}\begin{bmatrix} u_b \\ \dot{q} \end{bmatrix}$$

Here $u_b$ is the base velocity command, for example $[v, \omega]^T$ for a differential drive, which cannot produce lateral velocity because it is nonholonomic. The 6-DOF tool task is accomplished with the following degrees of freedom:

| Configuration | Base DOF | Arm DOF | Total | Redundancy for a 6D Task |
| --- | --- | --- | --- | --- |
| Differential base plus 6-DOF arm | 2 | 6 | 8 | 2 |
| Omnidirectional base plus 6-DOF arm | 3 | 6 | 9 | 3 |
| Omnidirectional base plus 7-DOF arm | 3 | 7 | 10 | 4 |
| Differential base plus lift plus 6-DOF arm | 2 | 7 | 9 | 3 |

The redundancy is used to choose base placement, improve manipulability, avoid singularities and joint limits, and keep the arm near a favorable posture. Most industrial deployments avoid solving it online. They choose a docking pose where the arm's reachable and dexterous workspace covers the station.

#### Mount Height and Reach Coverage

For an arm with base-mount height $h_m$ and nominal reach $R$, a point at height $z$ and horizontal distance $d$ from the arm base axis is reachable (with margin) if:

$$\sqrt{d^2 + (z - h_m)^2} \le R_{eff}, \qquad R_{eff} \approx 0.8\text{–}0.9\,R$$

The derating $R_{eff} < R$ is a rule of thumb for singularity and tool-orientation margin, not a vendor value.

**Example**: Reach into a shelf

- Arm reach $R = 1.3$ m (UR10e-class), $h_m = 0.75$ m, $R_{eff} = 0.85 \times 1.3 = 1.105$ m.
- Shelf pick height $z = 1.6$ m, so the vertical offset is $0.85$ m.
- $d_{max} = \sqrt{1.105^2 - 0.85^2} = \sqrt{0.4985} \approx 0.71$ m.

If the base cannot approach closer than 0.2 m from the shelf front and the arm axis is 0.3 m behind the base front, the usable shelf depth is roughly $0.71 - 0.5 = 0.21$ m. A longer tool adds reach but also adds mass and reduces orientation freedom near the shelf, so deep shelves usually need a lift axis or a different arm mount.

### Positioning Accuracy and Local Referencing

#### Error Propagation

A heading error $\delta\theta$ of the base produces a lateral tool error that grows with the lever arm $r$ from the base reference point to the TCP:

$$\delta_{lat} = r\,\delta\theta$$

Independent error sources combine approximately as a root-sum-square (RSS):

$$\sigma_{tcp} \approx \sqrt{\sum_i \sigma_i^2}$$

**Example**: Open-loop vs. referenced error budget

```python
import math

def rss(*v):
    return math.sqrt(sum(x * x for x in v))

lever = 0.8                                            # m, base reference to TCP
heading_err = lever * math.radians(0.3) * 1000.0       # mm, from 0.3 deg heading error

# Open loop: base x, base y, heading-induced, arm absolute accuracy (all 1 sigma, mm)
open_loop = rss(6.0, 6.0, heading_err, 1.0)

# Referenced: hand-eye calibration, perception, arm absolute accuracy (mm)
referenced = rss(1.5, 0.5, 1.0)

print(f"Heading-induced tip error: {heading_err:.2f} mm")
print(f"Open-loop tip error (1 sigma, RSS): {open_loop:.2f} mm")
print(f"Referenced tip error (1 sigma, RSS): {referenced:.2f} mm")
```

**Output**



```
Heading-induced tip error: 4.19 mm
Open-loop tip error (1 sigma, RSS): 9.52 mm
Referenced tip error (1 sigma, RSS): 1.87 mm
```

The input values are illustrative. The pattern is general: base error dominates open-loop accuracy, and referencing replaces it with the measurement error of the sensing chain. A floor tilt of only $0.5^\circ$ between the robot and a level fixture produces $1\,\text{m} \times \sin 0.5^\circ \approx 8.7$ mm at a 1 m lever arm.

#### Referencing Methods

Accuracy figures below are typical orders of magnitude [Unverified: values depend heavily on product, calibration quality, and environment].

| Method | Principle | Typical Positioning Accuracy | Notes |
| --- | --- | --- | --- |
| Navigation only | Arrive at a map pose | Several mm to a few cm | Rarely sufficient for tight-tolerance tool work |
| Fiducial markers | Wrist or base camera detects markers on the station | About 1–2 mm | Needs lighting control and a clean, unobstructed marker |
| Laser or 2D profile scan | Measures fixture edges or features | Sub-mm to 1 mm | Good for known edges, reflective surfaces may disturb |
| Mechanical docking | Cone, pin, or V-notch engages a station plate | Sub-mm to 1 mm repeatability | Needs a capture range and docking force, creates wear |
| Tactile touch-off | Tool or probe contacts reference surfaces | Sub-mm | Slow, needs force sensing and safe contact speeds |
| Vision on the workpiece | Detect the part pose directly | Mm to sub-mm | Handles part variation, depends on calibration and lighting |
| Force-guided insertion | Contact reaction guides the final alignment | Absorbs mm-level residual error | Needs compliant or force-controlled tooling |

#### Station-Frame Correction

The standard pattern is to **teach waypoints in the station (marker) frame, then convert them to the arm base frame at run time**:

$$^{base}T_{wp} = {}^{base}T_{marker}\;{}^{marker}T_{wp}$$

**Example**: Rotation sensitivity

```python
import numpy as np

def make_pose(x, y, z, yaw_deg):
    a = np.radians(yaw_deg)
    c, s = np.cos(a), np.sin(a)
    T = np.eye(4)
    T[:3, :3] = [[c, -s, 0], [s, c, 0], [0, 0, 1]]
    T[:3, 3] = [x, y, z]
    return T

T_base_marker_nominal  = make_pose(0.600, 0.050, 0.400, 0.0)  # pose assumed at teaching time
T_base_marker_measured = make_pose(0.600, 0.050, 0.400, 3.0)  # measured now: 3 deg yaw offset
T_marker_wp = make_pose(0.000, 0.300, 0.020, 0.0)             # waypoint taught in the marker frame

wp_nominal   = (T_base_marker_nominal  @ T_marker_wp)[:3, 3]
wp_corrected = (T_base_marker_measured @ T_marker_wp)[:3, 3]

fmt = lambda v: ", ".join(f"{x:.4f}" for x in v)
print("Nominal   :", fmt(wp_nominal))
print("Corrected :", fmt(wp_corrected))
print(f"Correction magnitude: {np.linalg.norm(wp_corrected - wp_nominal) * 1000:.2f} mm")
```

**Output**



```
Nominal   : 0.6000, 0.3500, 0.4200
Corrected : 0.5843, 0.3496, 0.4200
Correction magnitude: 15.71 mm
```

A 3° rotation of the station relative to the taught pose moves a waypoint 0.3 m from the marker by about 15.7 mm. Rotation errors matter more than translation errors for waypoints far from the reference marker. Place the marker as close as practical to the working area, and use at least two non-collinear references (or a marker pose estimate with orientation) on stations with long reach.

#### Calibration Set

| Calibration | Purpose | Re-do When |
| --- | --- | --- |
| Base-to-arm mounting transform | Maps arm frame into the vehicle frame | Arm remount, collision, structural change |
| Hand-eye (camera-to-flange) | Lets wrist-camera detections be used by the arm | Camera or tool change, collision |
| Tool TCP | Correct tool tip in flange frame | Tool change, finger change, wear |
| Payload and CoG | Gravity compensation, collision detection | Tool change or significant load change |
| Station fixture frame | Marker-to-fixture offset | Fixture remount or wear |

### Mechanics: Stability, Payload, and Base Compliance

#### Static Stability and Push Limits

The combined center of mass (CoM) of base, arm, tool, and load determines the tipping margin to each edge of the support polygon (the area spanned by wheel contact points). For parts $i$ with mass $m_i$, horizontal position $x_i$, and height $z_i$:

$$x_c = \frac{\sum m_i x_i}{\sum m_i}, \qquad z_c = \frac{\sum m_i z_i}{\sum m_i}$$

Forward-tipping deceleration, with $d_f$ the distance from the CoM to the front tipping edge:

$$a_{tip} = \frac{g\,d_f}{z_c}$$

A horizontal force $F$ applied by the tool at height $h$ against a fixed object reacts on the robot. Rearward tipping and wheel slip limits are:

$$F_{tip} = \frac{m\,g\,d_r}{h}, \qquad F_{slip} = \mu\,\phi\,m\,g$$

where $d_r$ is the distance from the CoM to the rear tipping edge, $\mu$ is the wheel-floor friction coefficient, and $\phi$ is the fraction of vehicle weight on the drive wheels.

```python
G = 9.81

def combined_com(parts):
    m = sum(p[0] for p in parts)
    x = sum(p[0] * p[1] for p in parts) / m
    z = sum(p[0] * p[2] for p in parts) / m
    return m, x, z

# (mass kg, x ahead of base center m, z above floor m)
base = (120.0, 0.00, 0.20)
arm  = ( 25.0, 0.45, 0.80)
load = ( 10.0, 0.90, 0.90)

m, x, z = combined_com([base, arm, load])
edge = 0.35                      # base center to front/rear tipping edge (m)
margin = edge - x                # front margin
a_tip = G * margin / z           # forward-tipping braking limit

h_push = 0.90                    # tool height for a horizontal push (m)
w = m * G
f_tip = w * (edge + x) / h_push  # pushing forward tips the robot rearward
f_slip = 0.5 * 0.6 * w           # mu = 0.5, 60 percent of weight on drive wheels

print(f"Total mass: {m:.0f} kg")
print(f"Combined CoM: x = {x:.3f} m, z = {z:.3f} m")
print(f"Front margin: {margin:.3f} m")
print(f"Forward-tip braking limit: {a_tip:.2f} m/s^2")
print(f"Push tip limit (rearward): {f_tip:.0f} N")
print(f"Push slip limit: {f_slip:.0f} N")
```

**Output**



```
Total mass: 155 kg
Combined CoM: x = 0.131 m, z = 0.342 m
Front margin: 0.219 m
Forward-tip braking limit: 6.29 m/s^2
Push tip limit (rearward): 812 N
Push slip limit: 456 N
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 345" width="760" height="345" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Mobile Manipulator Tipping Geometry (svg_diagram)</title>
<rect x="0" y="0" width="760" height="345" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Mobile Manipulator Tipping Geometry (svg_diagram)</text>
<circle cx="52" cy="56" r="6" fill="#ffffff" stroke="#2a5d8f" stroke-width="2" />
<text x="66" y="60" font-size="12" fill="#111111">Base CoM (120 kg, 0.20 m high)</text>
<circle cx="52" cy="80" r="6" fill="#9a3a3a" stroke="#9a3a3a" stroke-width="2" />
<text x="66" y="84" font-size="12" fill="#111111">Combined CoM (155 kg): x = 131 mm, z = 342 mm</text>
<rect x="46" y="98" width="12" height="8" fill="#9bb7d4" stroke="#2a5d8f" stroke-width="1" />
<text x="66" y="106" font-size="12" fill="#111111">Support polygon (wheel contact span 700 mm)</text>
<line x1="40" y1="270" x2="720" y2="270" stroke="#555555" stroke-width="2" />
<rect x="210" y="268" width="220" height="6" fill="#9bb7d4" stroke="#2a5d8f" stroke-width="1" />
<rect x="170" y="205" width="300" height="45" rx="6" fill="#dbe9f6" stroke="#2a5d8f" stroke-width="2" />
<circle cx="210" cy="250" r="20" fill="#eeeeee" stroke="#555555" stroke-width="2" />
<circle cx="430" cy="250" r="20" fill="#eeeeee" stroke="#555555" stroke-width="2" />
<polyline points="320,205 320,150 440,125 583,125" fill="none" stroke="#4a7a2a" stroke-width="6" stroke-linejoin="round" />
<circle cx="320" cy="150" r="7" fill="#ffffff" stroke="#4a7a2a" stroke-width="2" />
<circle cx="440" cy="125" r="7" fill="#ffffff" stroke="#4a7a2a" stroke-width="2" />
<text x="500" y="146" font-size="11" fill="#111111">arm 25 kg</text>
<rect x="583" y="113" width="40" height="24" rx="3" fill="#f3dede" stroke="#9a3a3a" stroke-width="2" />
<text x="603" y="129" text-anchor="middle" font-size="11" fill="#111111">10 kg</text>
<text x="603" y="102" text-anchor="middle" font-size="11" fill="#111111">load 900 mm ahead of base center</text>
<circle cx="320" cy="228" r="6" fill="#ffffff" stroke="#2a5d8f" stroke-width="2" />
<line x1="361" y1="177" x2="361" y2="268" stroke="#9a3a3a" stroke-width="1.5" stroke-dasharray="5,4" />
<circle cx="361" cy="170" r="7" fill="#9a3a3a" stroke="#9a3a3a" stroke-width="2" />
<line x1="430" y1="190" x2="430" y2="270" stroke="#b07a10" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="482" y="262" font-size="11" fill="#111111">front tipping edge</text>
<line x1="320" y1="292" x2="361" y2="292" stroke="#333333" stroke-width="2" />
<line x1="320" y1="286" x2="320" y2="298" stroke="#333333" stroke-width="2" />
<line x1="361" y1="286" x2="361" y2="298" stroke="#333333" stroke-width="2" />
<text x="372" y="296" font-size="12" fill="#111111">combined CoM shifts 131 mm forward</text>
<line x1="361" y1="318" x2="430" y2="318" stroke="#333333" stroke-width="2" />
<line x1="361" y1="312" x2="361" y2="324" stroke="#333333" stroke-width="2" />
<line x1="430" y1="312" x2="430" y2="324" stroke="#333333" stroke-width="2" />
<text x="442" y="322" font-size="12" fill="#111111">margin to front tipping edge ≈ 219 mm</text>
<text x="40" y="338" font-size="11" fill="#555555">Schematic: horizontal positions approximate, vertical dimensions not to scale</text>
</svg>

**Key Points**

- In this illustration the base slides (about 456 N) before it tips (about 812 N), and sliding destroys the station-frame calibration. Tasks with high reaction force, such as drilling, torque tightening, or pulling, usually need deployable stabilizers, floor clamps, or a docked station that reacts the load.
- The model is quasi-static. Arm acceleration, braking, ramps, and turning add dynamic loads. Values are illustrative and are not a substitute for the vendor's rated limits.
- Real push capability also depends on the base's holding brake or drive torque, which may be lower than the friction limit. [Unverified: varies by platform.]

#### Base and Chassis Compliance

Wheels, tires, and suspension make the base a compliant mount. A moment $M$ at the arm base rotates the chassis by $\theta = M/k_\theta$ and moves the tool by:

$$\delta_{tip} \approx L\,\frac{M}{k_\theta}$$

**Example**: $M = 150$ N·m (arm plus payload at long reach), $k_\theta = 50{,}000$ N·m/rad, $L = 1.0$ m gives $\theta = 0.003$ rad ($\approx 0.17^\circ$) and a tip shift of about 3 mm. Shifting arm load while working changes this deflection. This is one reason for locking out the suspension, deploying jacks, or measuring the pose after the arm has loaded the base.

#### Payload Budget

Several payload ratings apply at once:

1. **Base payload** must cover the arm, controller, power electronics, tool, tool storage, workpieces, and any carrier or tray. Arm masses of cobots in the 5–12.5 kg payload class are on the order of 20–35 kg. [Verify against current datasheets.]
2. **Arm payload** includes the end-effector. The rated value typically applies at a stated reach and CoG offset, and is derated for greater offset.
3. **Tool changer and gripper ratings** for force, moment, and mass apply separately.
4. **Wheel and floor loading** at the highest total mass, including the extended-arm load shift.

### Power and Energy

Battery-powered operation constrains tool design. Total average power over a cycle is the duty-weighted sum of loads, divided by conversion efficiency:

$$P_{avg} = \sum_i \frac{P_i\,d_i}{\eta_i}, \qquad t_{run} = \frac{E_{batt}\,f_{usable}}{P_{avg}}$$

```python
def runtime_h(v_batt, ah, usable, loads):
    energy_wh = v_batt * ah * usable
    p_avg = sum(p * duty / eff for p, duty, eff in loads)
    return energy_wh, p_avg, energy_wh / p_avg

loads = [  # (power W when active, duty fraction, conversion efficiency)
    (80.0, 1.0, 1.0),    # base electronics, safety scanners, compute
    (250.0, 0.4, 1.0),   # drive motors while traveling
    (200.0, 0.5, 0.9),   # arm average power through DC/DC or inverter
    (30.0, 0.5, 0.9),    # tool and sensors
]
e, p, t = runtime_h(48.0, 40.0, 0.8, loads)
print(f"Usable energy: {e:.0f} Wh | Average load: {p:.0f} W | Runtime: {t:.2f} h")
```

**Output**



```
Usable energy: 1536 Wh | Average load: 308 W | Runtime: 4.99 h
```

Power loads and duty values are illustrative. Practical design points:

- Some arm controllers accept only AC mains, so a battery platform needs an inverter. Others accept DC directly. [Verify per arm model.]
- Peak current (arm acceleration, gripper closing, vacuum pump start) can exceed average power by a large factor, so size the battery and DC/DC converters for the peaks.
- Prefer tools that **draw no holding power**: self-locking electric grippers, vacuum with a reservoir, or magnetic latching, rather than continuously energized solenoids or compressed-air holding.
- Battery sag or an undervoltage trip must put the arm and tool into a safe state (brakes engaged, gripper retaining the part).
- Keep runtime margin for aging, cold temperatures, and the energy needed to return to a charger. [Inference: derating of 20–30% from rated capacity is a common planning practice.]

### Tooling Implications

#### Requirements Summary

| Requirement | Reason | Design Response |
| --- | --- | --- |
| Low mass | Base payload, CoM height, tipping margin, runtime | Lightweight materials, optimized fingers, integrated electronics |
| Compact stowed envelope | Safety-scanner fields, aisle width, rack clearance | Short fingers, foldable tools, tool inside the footprint when stowed |
| Large capture range | Residual base error after docking | Chamfers, V-groove fingers, wide finger stroke, compliance |
| Fail-safe holding | Brownout, e-stop, battery empty | Self-locking or spring-closed grippers, vacuum reservoir, locked changers |
| Low power draw | Battery life | Electric grippers with unpowered hold, on-demand vacuum |
| Shock and vibration tolerance | Floor joints, thresholds, bumps | Retention margin, vibration-rated connectors, retaining features |
| Closed-loop sensing | Pose uncertainty | Wrist camera, force/torque sensor, part presence, vacuum sensing |
| Contamination and washdown | Shop floors, labs, food | IP-rated housings, sealed joints, cleanable surfaces |

#### Capture Range from the Error Budget

A simple finger-opening requirement for a parallel gripper is:

$$S_{open} \ge w_{part} + 2\left(3\sigma + c\right)$$

where $w_{part}$ is the part width along the grasp axis, $\sigma$ is the combined positioning uncertainty, and $c$ is clearance per side. This treats $\sigma$ conservatively as the uncertainty along the grasp axis.

**Example**: $w_{part} = 40$ mm, $c = 2$ mm.

- Referenced ($\sigma = 1.87$ mm): $S_{open} \ge 40 + 2(5.61 + 2) \approx 55.2$ mm.
- Open-loop ($\sigma = 9.52$ mm): $S_{open} \ge 40 + 2(28.56 + 2) \approx 101.1$ mm.

Open-loop operation can force a much larger stroke, a bigger and heavier gripper, and sloppier part location, so referencing usually pays for itself in tooling terms.

#### Holding Force During Transport

If a part is carried while the base moves, the friction hold must withstand base acceleration, arm motion, and floor shock. For a two-finger friction grip with safety factor $S$, friction coefficient $\mu_f$, and design acceleration $a$:

$$F_g \ge \frac{m\,(g + a)\,S}{2\,\mu_f}$$

**Example**: $m = 2$ kg, $a = 10$ m/s² (a design allowance for floor shock), $S = 2$, $\mu_f = 0.3$ gives $F_g \ge 2 \times 19.81 \times 2 / 0.6 \approx 132$ N.

The preferred design avoids this: **place the part in a base-mounted tray or fixture before the base travels**, so retention comes from geometry rather than from continuous grip force. This also lowers pinch hazard, power draw, and vacuum duty.

#### Stowed Pose and Footprint

- The arm should have a defined **stowed (travel) posture** in which the arm, tool, and carried parts remain inside the footprint monitored by the base's safety scanners and navigation costmap.
- Tooling geometry sets the stowed envelope. A tool that protrudes beyond the footprint requires either a different stow posture, a foldable tool, or a larger monitored footprint.
- Enforce the interlock: **no base motion above a low safe speed unless the stow-complete signal is true.**

#### Gripper and Process Tool Choices

| Tool Type | Mobile-Specific Advantages | Mobile-Specific Concerns |
| --- | --- | --- |
| Electric parallel gripper | No air supply, adjustable force and stroke, self-locking variants | Weight, stroke vs. capture range, pinch force |
| Dual or multi-gripper head | Multiple parts per station visit, improves throughput | Mass, larger envelope, collision with fixtures |
| Vacuum with onboard pump | Handles boxes, trays, and flat parts, no finger pinch | Pump power and noise, loss of vacuum on power loss, surface dependence |
| Vacuum with compressed-air ejector | Light tool, fast | Needs an onboard compressor or tank, higher energy cost |
| Soft or compliant fingers | Tolerates position error and part variation | Lower holding force and accuracy |
| Passive hooks and pushers | Open doors, press buttons, pull drawers without active force control | Task-specific, limited force |
| Screwdriver or nutrunner | Process tasks on large assemblies | Reaction torque transmitted to the base, needs stabilization |
| Sensors, probes, scanners | Inspection and metrology | Calibration, cabling, sensor protection |

#### Compliance and Force-Guided Insertion

Passive compliance (compliant wrists, floating spindles, remote center compliance devices) absorbs the residual error that referencing cannot remove. As a rough orientation, passive devices often handle lateral errors on the order of a few millimeters, depending on design. [Unverified: capability varies by product.] For tighter fits, combine a wrist force/torque sensor with search strategies or impedance control. Compliant tooling also reduces the sensitivity of the task to chassis flex and floor tilt.

#### Station-Side Tooling

Part of the tooling system lives on the station, not on the robot:

| Station Element | Function |
| --- | --- |
| Docking plate with cone or pin and V-notch | Mechanical reference and capture of the base |
| Fiducial markers or reference surfaces | Local referencing for vision or touch-off |
| Fixtures and nests | Locate the part to the station frame, accept the gripper with lead-ins |
| Tool racks or magazines | Store tools for automatic changes |
| Presence and ready sensors | Confirm part available, machine ready, door open |
| Tool or part carriers (trays, totes) | Convert free grasping into repeatable pick locations |

Kinematic coupling principles (three contact points constraining six degrees of freedom) give highly repeatable docking if the mating surfaces are clean and loads are controlled. Plan for wear, contamination, and the force needed to seat the base.

#### Throughput and Multi-Part Handling

Non-manipulation overhead dominates cycle time for many mobile manipulators:

$$T_{visit} = T_{nav} + T_{dock} + T_{ref} + n\,T_{pick} + T_{stow}$$

**Example**: $T_{nav} = 45$ s, $T_{dock} = 10$ s, $T_{ref} = 3$ s, $T_{stow} = 4$ s (62 s overhead), $T_{pick} = 8$ s per part.

| Parts per Visit $n$ | Time per Part |
| --- | --- |
| 1 | 70 s |
| 2 | 39 s |
| 4 | 23.5 s |

Tools and carriers that handle several parts per visit (dual grippers, trays, multi-cup vacuum heads) often improve throughput more than a faster arm, at the cost of more tool mass and a larger envelope.

#### Tool Changers

- An onboard tool magazine lets the arm swap tools at a docked station. Changer locking must be fail-safe, with lock-state sensing, so the tool does not release on power or air loss.
- Check the changer's moment and mass rating against the tool and part loads, including transport shock.
- Plan docking-station locations so tool change motion does not conflict with the base's safety fields or with people.
- Pass-through of air, power, and signals adds mass and stiffness, so keep the module count small.

#### Interfaces

| Interface | Notes |
| --- | --- |
| Mechanical flange (commonly ISO 9409-1 on industrial arms and cobots) | Confirm the flange pattern for the specific arm model |
| Tool I/O power (12 V or 24 V, limited current) | Check the datasheet. High-current tools need a separate supply. |
| RS-485, EtherCAT, EtherNet/IP, PROFINET, CAN | Smart grippers, screwdrivers, force/torque sensors |
| Base-to-arm network | Typically Ethernet, with time synchronization between controllers |
| Safety I/O | Dual-channel safety-rated circuits, or safety fieldbus (PROFIsafe, CIP Safety, FSoE) |
| Wireless links | Not a substitute for safety-rated functions unless the wireless safety device is certified for that use |

### Control and Software Architecture

```mermaid
flowchart LR
    A["Fleet manager or MES"] --> B["Task orchestrator (behavior tree)"]
    B --> C["Navigation stack"]
    B --> D["Manipulation stack"]
    C --> E["Base controller and safety scanners"]
    D --> F["Arm controller and safety"]
    D --> G["Tool controller"]
    H["Perception: wrist and mast cameras"] --> B
    H --> D
    E <--> I["Safety interlock logic"]
    F <--> I
    G --> I
```

#### Integration Patterns

| Pattern | Description | Typical Use |
| --- | --- | --- |
| Loosely coupled | Base and arm have independent controllers. A PLC or orchestrator sequences them with handshakes. | Integrator solutions, stop-and-manipulate |
| Tightly coupled | One controller or one time base commands both. | Coordinated motion, integrated industrial products |
| Behavior-tree orchestration | A task tree sequences navigation, docking, perception, manipulation, and error recovery. | ROS 2-based systems |
| Fleet-level integration | Fleet manager assigns missions and monitors state. VDA 5050 is a common AGV-to-master-control interface for vehicles. | Multi-robot facilities |

#### Behavior Tree for a Station Visit

```xml
<root BTCPP_format="4">
  <BehaviorTree ID="PickAtStation">
    <Sequence>
      <Action ID="StowArm"/>
      <Action ID="NavigateToStation" station="{station_id}"/>
      <Action ID="DockPrecise" station="{station_id}"/>
      <Action ID="DetectFiducial" marker_pose="{marker_pose}"/>
      <RetryUntilSuccessful num_attempts="3">
        <Action ID="PickPart" marker_pose="{marker_pose}"/>
      </RetryUntilSuccessful>
      <Action ID="PlaceInTray"/>
      <Action ID="StowArm"/>
      <Action ID="Undock"/>
    </Sequence>
  </BehaviorTree>
</root>
```

The action node IDs are application-defined and must be registered by the integrator in the behavior-tree runtime.

#### Footprint and Frames in ROS 2

Nav2 plans using a footprint polygon. It must include the arm, tool, and any carried parts in the stowed posture:

```yaml
local_costmap:
  local_costmap:
    ros__parameters:
      footprint: "[[0.45, 0.35], [0.45, -0.35], [-0.45, -0.35], [-0.45, 0.35]]"
global_costmap:
  global_costmap:
    ros__parameters:
      footprint: "[[0.45, 0.35], [0.45, -0.35], [-0.45, -0.35], [-0.45, 0.35]]"
```

The mounting transform from the vehicle to the arm belongs in the robot description:

```xml
<joint name="arm_mount_joint" type="fixed">
  <parent link="base_link"/>
  <child link="arm_base_link"/>
  <origin xyz="0.10 0.0 0.45" rpy="0 0 0"/>
</joint>
```

#### Orchestration Sketch with an Interlock

```python
import rclpy
from geometry_msgs.msg import PoseStamped
from nav2_simple_commander.robot_navigator import BasicNavigator, TaskResult

def make_goal(nav, x, y, qz, qw):
    p = PoseStamped()
    p.header.frame_id = "map"
    p.header.stamp = nav.get_clock().now().to_msg()
    p.pose.position.x, p.pose.position.y = x, y
    p.pose.orientation.z, p.pose.orientation.w = qz, qw
    return p

def visit_station(nav, arm, station):
    # 'arm' is an application-defined wrapper around the manipulation stack (pseudocode API)
    arm.move_to_named_pose("stow")
    if not arm.is_stowed():                       # never drive with the arm deployed
        raise RuntimeError("Arm not stowed, refusing to navigate")
    nav.goToPose(make_goal(nav, *station.approach_pose))
    while not nav.isTaskComplete():
        rclpy.spin_once(nav, timeout_sec=0.1)     # monitor feedback, timeouts, safety state
    if nav.getResult() != TaskResult.SUCCEEDED:
        return False
    # docking, fiducial detection, and manipulation follow here
    return True
```

Nav2 and MoveIt 2 interfaces change between distributions, so verify API names against the documentation for the distribution in use.

**Key Points**

- Synchronize clocks between base and arm controllers (NTP or PTP) so perception timestamps and joint states line up.
- Software interlocks (stow-before-drive) are not safety functions. If an unstowed arm during travel is hazardous, enforce it in the safety controller.
- Update the payload parameter in the arm controller when a significant mass is picked or released, so gravity compensation and collision detection stay correct.

### Safety and Standards

#### Layers of Safety

| Layer | Examples | Notes |
| --- | --- | --- |
| Base safety | Safety laser scanners with speed-dependent protective fields, bumpers, e-stop, safe speed monitoring | Typically assessed under driverless industrial truck or mobile robot standards |
| Arm safety | Safety-rated joint limits, speed and force limits, tool zones, PFL or other collaborative functions | Assessed under industrial robot and collaborative standards |
| System safety | Interlocks between base and arm, field switching, safe stop coordination, docking handshake | The integrator's responsibility |
| Tool safety | Fail-safe holding, guarding of hazardous tools, tool-state monitoring | Part of the arm hazard assessment |
| Energy and battery safety | Battery protection, charging interface, brake release | Often overlooked at system level |

#### Interlock Rules

| Condition | Required Behavior |
| --- | --- |
| Base moving or accelerating | Arm stowed and in a low-energy state. Tool and part inside the monitored footprint. |
| Arm deployed and moving | Base braked and held, base speed command locked out |
| Arm or base protective stop | The other subsystem enters a defined safe state |
| Base e-stop | Arm stops and brakes engage, gripper retains the part |
| Battery undervoltage | Controlled stop, brakes holding, gripper self-locking |
| Hazardous tool (blade, torch, spindle) | Treated as a non-collaborative hazard. Guard it, and keep the tool inert during travel. |

#### Safety State Machine

```mermaid
stateDiagram-v2
    [*] --> StowedTravel
    StowedTravel --> Docking: Arrive at station
    Docking --> Manipulating: Dock confirmed, base braked
    Manipulating --> Stowing: Task complete
    Stowing --> StowedTravel: Stow confirmed
    StowedTravel --> ProtectiveStop: Scanner field violated
    Manipulating --> ProtectiveStop: Person detected or contact
    Docking --> ProtectiveStop: Fault or field violation
    ProtectiveStop --> StowedTravel: Cleared while stowed
    ProtectiveStop --> Manipulating: Cleared and base still docked
    ProtectiveStop --> ManualRecovery: Fault not self-clearing
    ManualRecovery --> StowedTravel: Reset and confirm
```

#### Scanner Field Sets

A typical design switches protective field sets by robot state:

| State | Field Set |
| --- | --- |
| Stowed travel | Speed-dependent fields covering the stopping distance, sized for the footprint including the stowed tool |
| Docking | Reduced-speed fields with tight tolerances near the station |
| Manipulating | Base held. Arm uses its own protection (for example PFL or speed and separation monitoring), possibly supported by additional scanners that watch the work area. |

#### Stopping Distance of the Base

The base's stopping distance is the sum of reaction travel and braking travel:

$$s_{stop} = v\,t_r + \frac{v^2}{2\,a_{decel}}$$

```python
def base_stopping_distance(v, a_decel, t_react):
    return v * t_react + v ** 2 / (2.0 * a_decel)

for label, a in [("Nominal brake", 1.0), ("Wet floor / heavy load", 0.6)]:
    print(f"{label}: {base_stopping_distance(1.2, a, 0.3):.2f} m")
```

**Output**



```
Nominal brake: 1.08 m
Wet floor / heavy load: 1.56 m
```

A change in load or floor friction changes deceleration, so validate stopping distance with the heaviest load and the worst-case floor condition. Protective field size follows from this distance. A heavy, tool-laden mobile manipulator has a longer stopping distance than the same base without the arm.

#### Speed and Separation Monitoring Distance

The protective separation distance for a speed-and-separation-monitoring design is:

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

where $S_h$ is human travel during reaction and stopping, $S_r$ is robot travel during reaction, $S_s$ is stopping distance, $C$ is intrusion distance, and $Z_d$, $Z_r$ are position uncertainties of the person and robot. On a mobile manipulator, robot speed combines base motion and tool motion, and the stopping distance must reflect the base and any arm that keeps moving while the base stops.

#### PFL Contact: Arm vs. Whole Vehicle

The PFL energy model treats body-region contact as a spring of stiffness $k$ and gives a maximum relative speed:

$$v_{max} = \frac{F_{max}}{\sqrt{k\,\mu}}, \qquad \mu = \left(\frac{1}{m_H} + \frac{1}{M}\right)^{-1}$$

where $m_H$ is the effective mass of the human body region and $M$ is the effective robot mass at the contact point. For an arm, $M = m_R/2 + m_L$ (moving arm mass and payload). For a collision with the vehicle, $M$ is closer to the whole vehicle mass.

```python
import math

def pfl_vmax(f_max, k_n_per_mm, m_h, m_eff):
    mu = 1.0 / (1.0 / m_h + 1.0 / m_eff)
    return f_max / math.sqrt(k_n_per_mm * 1000.0 * mu), mu

# Illustrative chest contact: F = 280 N, k = 25 N/mm, m_H = 40 kg
cases = [("Arm only (m_R = 12 kg, tool+part 2.5 kg)", 12.0 / 2 + 2.5),
         ("Whole vehicle (155 kg)", 155.0)]
for label, m_eff in cases:
    v, mu = pfl_vmax(280.0, 25.0, 40.0, m_eff)
    print(f"{label}: mu = {mu:.2f} kg, v_max = {v:.3f} m/s")
```

**Output**



```
Arm only (m_R = 12 kg, tool+part 2.5 kg): mu = 7.01 kg, v_max = 0.669 m/s
Whole vehicle (155 kg): mu = 31.79 kg, v_max = 0.314 m/s
```

The biomechanical values are illustrative [Unverified: use the current edition of the applicable standard for real assessments]. The comparison shows why base-in-motion safety is typically handled by scanners and bumpers with speed-dependent protective fields rather than by relying on PFL for the vehicle's mass.

#### Relevant Standards

| Standard | Relevance |
| --- | --- |
| ISO 3691-4 | Safety requirements for driverless industrial trucks and their systems |
| ANSI/A3 R15.08 series (industrial mobile robots) | U.S. standard series for industrial mobile robots, including those with attached manipulators. [Unverified: part structure and scope details should be confirmed.] |
| UL 3100 | Automated mobile platforms. [Unverified: confirm scope and edition.] |
| ISO 10218-1 and ISO 10218-2 | Safety of industrial robots and robot systems. Revised editions were published in 2025. [Unverified: confirm edition status and how mobile manipulators are addressed.] |
| ISO/TS 15066 | Collaborative operation, including PFL biomechanical limits |
| ISO 12100 | Risk assessment and risk reduction |
| ISO 13849-1 and IEC 62061 | Functional safety of control systems |
| IEC 61496 (including part 3 for laser scanners) | Electro-sensitive protective equipment |
| ISO/TR 20218-1 | Safety of end-effectors for industrial robots |
| ISO 9409-1 | Robot mechanical interface (flange) |
| ISO 13482 | Personal care robots, for non-industrial mobile servant robots |
| IEC 62619 | Safety of industrial lithium-ion batteries |
| VDA 5050 | Communication interface for AGV fleets. It is not a safety standard. |
| Regulation (EU) 2023/1230 | EU Machinery Regulation, applicable from 20 January 2027 |

Applicability depends on jurisdiction, the intended environment, and whether the product is classified as a vehicle, a robot, or a robot system. Confirm with a qualified safety professional.

### Selection Workflow

```mermaid
flowchart TD
    A["Define stations, parts, cycle time, environment"] --> B{"Flat indoor floor?"}
    B -- Yes --> C{"Tight maneuvering or sideways alignment needed?"}
    C -- Yes --> D["Omnidirectional base: mecanum or swerve"]
    C -- No --> E["Differential-drive base"]
    B -- No --> F{"Stairs or very rough terrain?"}
    F -- Yes --> G["Legged or tracked base"]
    F -- No --> H["Outdoor wheeled or tracked base"]
    D --> I{"Reach covers all station heights?"}
    E --> I
    G --> I
    H --> I
    I -- No --> J["Add lift or telescoping axis, or change the arm mount"]
    I -- Yes --> K{"People share the work area?"}
    J --> K
    K -- Yes --> L["Collaborative arm plus base scanners, validate combined stopping"]
    K -- No --> M["Industrial arm with a guarded docking cell"]
    L --> N["Select tool: mass, stowed envelope, capture range, fail-safe holding"]
    M --> N
    N --> O["Budget payload, tip margin, power, and referencing method"]
    O --> P["Validate accuracy, stopping distance, and safety state machine"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Mobile Manipulator Pose Error Chain (svg_diagram)</title>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Mobile Manipulator Pose Error Chain (svg_diagram)</text>
<rect x="32" y="46" width="128" height="112" rx="6" fill="#dbe9f6" stroke="#2a5d8f" stroke-width="2" />
<text x="96" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Map Frame</text>
<text x="96" y="90" text-anchor="middle" font-size="11" fill="#111111">Global localization</text>
<text x="96" y="116" text-anchor="middle" font-size="10" fill="#111111">Typical 10–50 mm</text>
<text x="96" y="132" text-anchor="middle" font-size="10" fill="#111111">Drifts with map change</text>
<text x="96" y="148" text-anchor="middle" font-size="10" fill="#111111">(varies by system)</text>
<rect x="174" y="46" width="128" height="112" rx="6" fill="#e6f2dc" stroke="#4a7a2a" stroke-width="2" />
<text x="238" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Base Pose</text>
<text x="238" y="90" text-anchor="middle" font-size="11" fill="#111111">Stop at station</text>
<text x="238" y="116" text-anchor="middle" font-size="10" fill="#111111">±5–30 mm position</text>
<text x="238" y="132" text-anchor="middle" font-size="10" fill="#111111">±0.3–1° heading</text>
<text x="238" y="148" text-anchor="middle" font-size="10" fill="#111111">navigation only</text>
<rect x="316" y="46" width="128" height="112" rx="6" fill="#fdf0d5" stroke="#b07a10" stroke-width="2" />
<text x="380" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Arm Mount</text>
<text x="380" y="90" text-anchor="middle" font-size="11" fill="#111111">Base-to-arm transform</text>
<text x="380" y="116" text-anchor="middle" font-size="10" fill="#111111">Calibrated offset</text>
<text x="380" y="132" text-anchor="middle" font-size="10" fill="#111111">Chassis tilt and flex</text>
<text x="380" y="148" text-anchor="middle" font-size="10" fill="#111111">Lever arm × angle</text>
<rect x="458" y="46" width="128" height="112" rx="6" fill="#f3dede" stroke="#9a3a3a" stroke-width="2" />
<text x="522" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Arm and Tool</text>
<text x="522" y="90" text-anchor="middle" font-size="11" fill="#111111">Kinematics and TCP</text>
<text x="522" y="116" text-anchor="middle" font-size="10" fill="#111111">Repeatability ≈ 0.1 mm</text>
<text x="522" y="132" text-anchor="middle" font-size="10" fill="#111111">Abs. accuracy ≈ 1 mm</text>
<text x="522" y="148" text-anchor="middle" font-size="10" fill="#111111">TCP calibration</text>
<rect x="600" y="46" width="128" height="112" rx="6" fill="#e8e0f2" stroke="#5e45a0" stroke-width="2" />
<text x="664" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Workpiece</text>
<text x="664" y="90" text-anchor="middle" font-size="11" fill="#111111">Station fixture frame</text>
<text x="664" y="116" text-anchor="middle" font-size="10" fill="#111111">Fixture tolerance</text>
<text x="664" y="132" text-anchor="middle" font-size="10" fill="#111111">Part-in-fixture play</text>
<text x="664" y="148" text-anchor="middle" font-size="10" fill="#111111">Marker placement</text>
<line x1="160" y1="102" x2="173" y2="102" stroke="#333333" stroke-width="2" marker-end="url(#arrE)" />
<line x1="302" y1="102" x2="315" y2="102" stroke="#333333" stroke-width="2" marker-end="url(#arrE)" />
<line x1="444" y1="102" x2="457" y2="102" stroke="#333333" stroke-width="2" marker-end="url(#arrE)" />
<line x1="586" y1="102" x2="599" y2="102" stroke="#333333" stroke-width="2" marker-end="url(#arrE)" />
<path d="M664 158 V196 H522 V160" fill="none" stroke="#9a3a3a" stroke-width="2" marker-end="url(#arrE)" />
<text x="32" y="190" font-size="11" fill="#111111">Open-loop errors accumulate left to right (RSS if independent)</text>
<text x="380" y="218" text-anchor="middle" font-size="11" fill="#111111">Local referencing: wrist camera or fixture touch-off measures the workpiece in the arm frame</text>
<rect x="32" y="244" width="224" height="66" rx="6" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="144" y="270" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">1. Error budget</text>
<text x="144" y="290" text-anchor="middle" font-size="11" fill="#111111">Open-loop vs. referenced</text>
<rect x="268" y="244" width="224" height="66" rx="6" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="380" y="270" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">2. Capture range</text>
<text x="380" y="290" text-anchor="middle" font-size="11" fill="#111111">Stroke ≥ part + 2(3σ + c)</text>
<rect x="504" y="244" width="224" height="66" rx="6" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="616" y="270" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">3. Fail-safe holding</text>
<text x="616" y="290" text-anchor="middle" font-size="11" fill="#111111">Brownout and e-stop</text>
</svg>

### Application-to-Tooling Matrix

| Application | Typical Arm and Base | End-Effector | Key Hazards or Challenges | Common Mitigations |
| --- | --- | --- | --- | --- |
| CNC machine tending | Cobot or industrial arm on AMR or AGV | Dual-finger or dual gripper, part-presence sensor | Docking accuracy, machine door interface, chips and coolant, pinch | Docking plate plus fiducial, compliant fingers, air blow-off, machine interlock |
| Case and tote handling | Telescoping or cobot arm | Vacuum array, paddle, or fork | Variable cases, payload, uneven floors | Vision, vacuum sensing, speed limits |
| Kitting and line-side feeding | Cobot on AMR | Soft or parallel gripper, carrier tray | Part variety, retention in transit | Trays with fixtures, wrist camera |
| Laboratory automation | Cobot on AMR | Labware grippers, pipette-handling tools | Contamination, small tolerances, spills | Kinematic docking, closed containers, force limits |
| Hospital and facility logistics | Arm on AMR | Hooks, button pushers, drawer grippers | Doors, elevators, people nearby | Passive tools, soft covers, low speeds |
| Plant inspection and maintenance | Wheeled or legged base with arm | Sensor head, valve-turning tool, door hook | Terrain, ingress protection, hazardous areas | IP-rated hardware, area-specific certification as needed |
| Agriculture | Outdoor platform with arm | Soft gripper, suction cup with cutter | Uneven terrain, vibration, dust | Rugged design, visual servoing |
| Large-workpiece assembly (aircraft, vehicles) | AMR with industrial arm | Fastening tools, nutrunners, drills | Tool reaction forces, positioning accuracy | Deployable stabilizers, metrology, local referencing |
| EV charging | Arm on a mobile base | Charging connector with compliant wrist | Vehicle position variability, cable weight | Vision, compliant insertion, connector sensing |

### Common Failure Modes

| Failure Mode | Cause | Consequence | Prevention |
| --- | --- | --- | --- |
| Missed pick or insertion | Residual base error not corrected | Process failure | Referencing, capture range, compliance |
| Base slides during force task | Reaction force exceeds friction or brake holding | Pose error, collision | Stabilizers, floor clamps, force limits |
| Part falls in transit | Friction-only hold under shock or power loss | Damage, hazard | Tray retention, self-locking gripper, vacuum reservoir |
| Scanner trips on stowed tool | Tool protrudes into the monitored field | Nuisance stops | Define stowed posture and tool envelope in the footprint |
| Wrong payload or CoG | Missing update after a grasp | Nuisance stops or missed contact detection | Update payload per grasp, verify with hand guiding |
| Chassis tilt shifts tool | Floor slope, suspension flex | Millimeter-level error | Lock suspension, measure after loading, reference after settling |
| Battery sag during arm peaks | Undersized battery or converter | Controller reset, gripper release | Size for peak current, undervoltage handling, hold-on-power-loss |
| Docking plate wear or debris | Repeated mating, contamination | Loss of repeatability | Cleaning, wear inspection, wide capture features |
| Arm moves while base is not held | Missing interlock | Unexpected motion, tipping | Brake confirmation signal before arm motion |
| Hazardous tool treated as collaborative | Relying on arm force sensing for blades or spindles | Serious injury | Guard it, keep it inert during travel, treat as a non-collaborative hazard |
| Marker not detected | Glare, occlusion, dirt | Reference failure | Lighting control, redundant markers, fallback behavior |

### Commissioning Checklist

1. Weigh and enter tool mass, CoG, and TCP for every tool, and verify by hand guiding or a payload test.
2. Verify total mass, CoM height, and tipping margin with the heaviest load at full reach, including on any ramps.
3. Calibrate base-to-arm, hand-eye, and tool TCP transforms. Record the baseline.
4. Measure docking repeatability over many cycles at each station, and compare against the capture range.
5. Verify referencing (marker detection, fixture touch-off) under real lighting and contamination conditions.
6. Verify gripper force, speed, stroke, and fail-safe state on power or air loss for every tool.
7. Verify the stow posture, footprint, and scanner field coverage, including tool and carried parts.
8. Test interlocks: no base motion unless stowed, no arm motion unless the base is braked and docked.
9. Measure stopping distance of the base and arm with the real tool and load, at worst-case floor conditions.
10. Test e-stop, undervoltage, and loss-of-communication behavior, including part retention.
11. Validate force and pressure at contact points for any collaborative operation.
12. Document everything and define re-validation triggers (tool change, remount, layout change, software update).

### Limitations

- **Accuracy**: absolute tool accuracy depends on the base and on the referencing method. Tight-tolerance work usually needs docking features or vision.
- **Payload and speed**: the base carries the arm and tooling, so usable payload, stability, and speed are lower than for a fixed arm of the same class.
- **Reaction forces**: heavy-process tools such as drilling or tightening are limited by base stability and friction unless stabilization is added.
- **Cycle time**: navigation, docking, and referencing overhead often exceed manipulation time, so tool throughput strategies matter.
- **Power**: battery runtime limits duty cycle, and tool choice changes energy use.
- **Safety integration**: two safety systems (vehicle and robot) must be combined into one validated system, and standards coverage of mobile manipulators is still evolving. [Unverified: how the 2025 revisions address mobile manipulators should be confirmed.]
- **Environment**: floors, lighting, and contamination influence sensors and docking features.

**Conclusion**

A mobile manipulator is a manipulator with a movable, imprecise, and heavy foundation. Tooling must therefore compensate for base positioning error through capture range, compliance, and sensing, and must respect the combined limits of two machines: base payload, tipping margin, battery energy, and stopping distance. The most reliable designs reduce reliance on continuous grip by using trays and fixtures, define a stowed posture that stays inside the monitored footprint, reference the workpiece locally rather than trusting navigation, and build interlocks so the base never moves while the arm is deployed. Validation should be performed on the complete moving system with the real tool, load, and floor conditions.

**Related Topics**

- Local referencing: fiducial, laser, and tactile methods
- Docking mechanisms and kinematic couplings for mobile stations
- Force/torque sensing and compliance control at the end-effector
- Collaborative-robot tooling and Power and Force Limiting validation
- Vacuum gripper design and fail-safe vacuum circuits
- Tool changers and onboard tool magazines
- Safety laser scanners, field switching, and stopping-distance validation
- Whole-body planning and control for mobile manipulation
- Legged and tracked mobile manipulators
- Battery systems, charging interfaces, and energy management for mobile robots
- Fleet management and AGV interface standards (VDA 5050)

**Next Steps**

- Compute a complete mass, CoM, tipping, and runtime budget for a candidate base, arm, and tool stack.
- Build a measured error budget for one station by logging docking repeatability and referencing residuals.
- Design a station with docking features, fiducials, and fixtures, and size the gripper stroke from the measured error.
- Draft a safety state machine and field-set table for stowed travel, docking, and manipulation.
- Review the current editions of ISO 3691-4, ANSI/A3 R15.08, ISO 10218, and any applicable mobile-manipulator guidance for your jurisdiction.