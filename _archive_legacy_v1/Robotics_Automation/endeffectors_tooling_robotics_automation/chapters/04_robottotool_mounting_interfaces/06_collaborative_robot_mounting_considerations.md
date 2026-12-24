## Collaborative Robot Mounting Considerations


### Overview

A collaborative robot (cobot) is an industrial manipulator designed to operate near people, typically with power and force limiting, hand guiding, speed and separation monitoring, or safety-rated monitored stop. Mounting a cobot involves two interfaces: the **base interface** (robot to table, pedestal, mobile platform, rail, or machine) and the **tool interface** (robot wrist flange to end-effector). Both determine accuracy, safety, payload capacity, and long-term reliability.

Cobots are lighter and often lower-cost than traditional industrial robots, which tempts integrators to mount them on lightweight tables or improvised fixtures. This is a common failure source: a compliant base adds pose error, excites vibration, and can trigger false protective stops from force or torque limit violations.

**Key Points**

- The base must react static weight, dynamic acceleration loads, and (for power and force limiting) contact loads from collisions.
- Mounting stiffness affects repeatability, path accuracy, and the validity of the robot's internal dynamic model.
- Mounting orientation (floor, ceiling, wall, tilted) must be configured in the controller so gravity compensation and payload estimation are correct.
- Mounting position and height determine which human body regions are exposed to contact, which feeds directly into the risk assessment.
- The tool-side interface (flange, adapter plates, quick changer, force/torque sensor) adds mass, moment arm, and cable load that reduce usable payload.

---

### Base Mounting Configurations

| Configuration | Typical Use | Main Advantages | Main Concerns |
| --- | --- | --- | --- |
| Fixed tabletop or bench | Assembly, pick-and-place, screwdriving | Simple, low cost, ergonomic height | Table stiffness, tipping if light, flatness |
| Dedicated pedestal or stand | Standalone workcell, machine tending | Height adjustable, portable | Footprint vs. overturning moment, anchoring |
| Machine-mounted (on CNC or press) | Machine tending | Compact, fixed relative datum | Vibration transmitted from machine, thermal drift |
| Mobile cart (manual dock) | Multi-station sharing | Flexible deployment | Docking repeatability, locking, tipping |
| AMR/AGV mobile manipulator | Logistics, inspection | Large effective workspace | Dynamic tip-over, pose uncertainty, stopping distance |
| Linear rail (7th axis) | Long-line tending, palletizing | Extended reach | Rail straightness, carriage stiffness, cable carriers |
| Ceiling or inverted | Frees floor space, top-down reach | Overhead access to conveyors | Structure rigidity, fall hazard, controller orientation setting |
| Wall or angled | Tight cells, lateral access | Space saving | Reach envelope shape, gravity-compensation setup |

---

### Rigidity, Flatness, and Repeatability

#### Stiffness of the support structure

The base-plus-support acts as a spring in series with the robot's own joint compliance. A support that deflects under load shifts the robot base frame, so the tool center point (TCP) moves even when the joint encoders report the commanded pose. Design guidance:

- Use a **rigid plate** (commonly steel or thick aluminum) between the robot and a lighter frame to spread load.
- Avoid mounting to thin sheet metal, extruded profile without gussets, or cantilevered plates.
- Check the structure's lowest natural frequency. A support whose first mode falls near the robot's motion-induced excitation frequencies can resonate. [Inference] A common rule of thumb is to keep the structure's first mode well above the servo bandwidth and typical motion frequencies, but the specific margin depends on the robot and application.

#### Surface flatness and mating

- Mount on a machined or verified-flat surface. Manufacturers commonly specify a flatness tolerance for the mounting surface, so check the datasheet for your model.
- Shim gaps to avoid **bolt-induced distortion** of the base casting. Tightening bolts against an uneven surface can warp the base and affect joint alignment.
- Remove paint, powder coat, or burrs at bolted interfaces to avoid preload loss from surface embedding.

#### Locating pins for repeatable re-mounting

When a cobot is moved between fixtures, use **dowel pins** (typically two, in a reamed hole and a slot or diamond pin arrangement) so the base returns to the same pose. Bolts provide clamping, not location, because clearance holes permit shift. Dowel-located re-mounting can avoid full recalibration of the workcell frame, though verification of key points is still recommended.

---

### Load Analysis for the Base

#### Reaction loads

At the base, the robot exerts forces $F_x, F_y, F_z$ and moments $M_x, M_y, M_z$ on the support. The largest overturning moment typically occurs with the arm fully extended, carrying maximum payload, during a rapid stop or direction change.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img">
<title>Base Reaction Loads on a Cobot Mount (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Base Reaction Loads (svg_diagram)</text>

<rect x="60" y="250" width="440" height="20" fill="#b0b0b0" stroke="#555" />
<text x="280" y="285" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">Support structure (table / pedestal)</text>

<rect x="120" y="225" width="70" height="25" fill="#6d8fb3" stroke="#234" />
<text x="155" y="242" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#fff">Base</text>

<line x1="155" y1="225" x2="155" y2="140" stroke="#234" stroke-width="12" stroke-linecap="round" />
<line x1="155" y1="140" x2="380" y2="115" stroke="#234" stroke-width="10" stroke-linecap="round" />

<rect x="372" y="112" width="18" height="40" fill="#c0703a" stroke="#532" />
<text x="381" y="170" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Tool + payload</text>

<line x1="381" y1="175" x2="381" y2="225" stroke="#c00" stroke-width="2" />
<polygon points="381,232 375,220 387,220" fill="#c00" />
<text x="400" y="215" font-family="sans-serif" font-size="12" fill="#c00">m·g</text>

<line x1="155" y1="95" x2="381" y2="95" stroke="#555" stroke-width="1.5" />
<text x="268" y="88" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">reach r</text>

<line x1="155" y1="300" x2="155" y2="272" stroke="#090" stroke-width="2" />
<polygon points="155,268 149,280 161,280" fill="#090" />
<text x="170" y="296" font-family="sans-serif" font-size="12" fill="#090">Fz</text>

<path d="M 100 215 A 40 40 0 0 1 130 200" fill="none" stroke="#909" stroke-width="2" />
<text x="70" y="205" font-family="sans-serif" font-size="12" fill="#909">M (tipping)</text>

<line x1="240" y1="235" x2="205" y2="235" stroke="#f80" stroke-width="2" />
<polygon points="200,235 212,229 212,241" fill="#f80" />
<text x="245" y="239" font-family="sans-serif" font-size="12" fill="#f80">Fx (accel. / stop)</text>
</svg>

#### Static moment estimate

The static tipping moment about the base axis with the arm horizontal is:

$$M_{static} = (m_{payload} + m_{tool})\,g\,r + m_{arm}\,g\,d_{cg}$$

where $r$ is the horizontal distance from the base axis to the tool CoG, $m_{arm}$ is the arm mass, and $d_{cg}$ is the horizontal offset of the arm's own center of gravity from the base axis.

Robot manufacturers publish maximum base forces and moments (often as dynamic worst-case values) in their installation manuals. **Use the published figures whenever available**, because the simple static estimate omits acceleration and emergency-stop transients.

**Example**

Illustrative values (hypothetical cobot, not a specific model):

- Payload plus tool: $6.5\ \text{kg}$ at $r = 0.85\ \text{m}$
- Arm mass: $20\ \text{kg}$, effective CoG offset $d_{cg} = 0.3\ \text{m}$
- Pedestal footprint: $0.4 \times 0.4\ \text{m}$ (tipping edge at $0.2\ \text{m}$ from base axis)

$$M_{static} = 6.5(9.81)(0.85) + 20(9.81)(0.3) \approx 54.2 + 58.9 = 113.1\ \text{N·m}$$

Applying an assumed dynamic factor of 2 and a stability safety factor of 1.5 gives a design moment of $113.1 \times 2 \times 1.5 \approx 339\ \text{N·m}$. [Inference] The dynamic factor of 2 is a placeholder; the real value depends on the robot's acceleration limits, stop category, and payload.

The stabilizing moment about the tipping edge is:

$$M_{stab} = (m_{ped} + m_{robot+payload})\,g\,(0.2)$$

Requiring $M_{stab} \ge 339\ \text{N·m}$ with $m_{robot+payload} = 26.5\ \text{kg}$:

$$m_{ped} + 26.5 \ge \frac{339}{9.81 \times 0.2} \approx 172.8 \Rightarrow m_{ped} \gtrsim 146\ \text{kg}$$

**Conclusion of the example:** an unanchored pedestal for this hypothetical cobot needs roughly 146 kg of mass, or must be bolted to the floor. This is why lightweight carts often require outriggers, ballast, or floor anchoring.

#### Bolted joint sizing

Preload from tightening torque is estimated with the torque-tension relationship:

$$T = K\,D\,F$$

where $T$ is tightening torque, $K$ is the nut factor (commonly quoted near $0.2$ for dry or lightly lubricated steel threads, and it varies widely with lubrication and finish), $D$ is nominal diameter, and $F$ is preload.

For an M8 class 8.8 bolt with stress area of about $36.6\ \text{mm}^2$ and proof strength of about $600\ \text{MPa}$, 75% of proof load is:

$$F \approx 0.75 \times 600 \times 36.6 \approx 16.5\ \text{kN}$$



$$T \approx 0.2 \times 0.008 \times 16{,}500 \approx 26\ \text{N·m}$$

Many cobot manufacturers specify a lower value (for example, some publish M8 bolts, class 8.8, around 20 N·m). **Always follow the manufacturer's specified bolt size, class, and torque**, since the base casting and thread engagement, not just the bolt, limit permissible preload.

**Key Points for fastening**

- Use the specified strength class and a calibrated torque wrench, tightening in a cross pattern.
- Consider thread-locking compound or locking washers where machine vibration is present.
- Use through-bolts or threaded inserts rated for the moment loads, not sheet-metal screws or wood inserts.
- Re-check torque after an initial run-in period, since embedding can relax preload.

---

### Mounting Orientation and Controller Configuration

Cobots calculate gravity compensation, payload estimation, and collision detection thresholds from an internal dynamic model. That model assumes a gravity vector relative to the base frame. If the robot is mounted on a ceiling, wall, or tilted surface, the **mounting orientation must be entered in the controller** (commonly as roll/pitch angles of the base relative to gravity). Errors here can cause:

- Drift or sagging in freedrive (hand-guiding) mode
- False protective stops or missed collision detections
- Incorrect force readings from integrated joint torque sensing

Some manufacturers also restrict payload, joint ranges, or speed in non-upright orientations. Consult the specific model's documentation, since behavior varies by vendor and version.

---

### Reach, Workspace, and Placement

- **Reach envelope**: Place the base so the working area sits in the robot's high-dexterity region, away from the singularity zones directly above the base and at full extension.
- **Dead zone**: Most six-axis cobots cannot reach a cylindrical region around and above the base, so keep workpieces out of it.
- **Height**: Raising the base increases downward reach and lowers the robot's exposure to feet and shins, but moves the moving arm closer to head and neck height for a standing operator.
- **Cable routing**: Leave room for the robot cable, tool dress pack, and cable-carrier bend radii. Cable strain at the base connector is a frequent field failure.
- **Controller and teach pendant location**: Keep the emergency stop within reach and outside the robot's motion envelope.

---

### Safety Considerations Tied to Mounting

#### Standards context

Cobot applications are governed by ISO 10218-1 and ISO 10218-2 (robot and system safety, revised in 2025) and by ISO/TS 15066 (collaborative operation guidance, whose content has been aligned with the newer ISO 10218 editions). Because editions and clause structure change, confirm the current edition before design sign-off.

#### Mounting-driven hazards

- **Crushing and trapping**: Mounting a cobot close to a wall, table edge, fixture, or machine creates gaps where a body part can be trapped. ISO 13854 defines minimum gaps by body part (commonly cited values include about 500 mm for the whole body, 120 mm for the arm, 100 mm for the hand or fist, and 25 mm for a finger); verify against the current standard.
- **Body region exposure**: Base height and orientation determine which body regions the moving arm can contact. ISO/TS 15066 gives region-specific quasi-static force and pressure limits for power and force limiting operation (for example, roughly 140 N for hands and fingers or chest, and roughly 110 N for the abdomen, as published in the technical specification; verify against the current edition).
- **Tool-induced hazards**: Sharp tool edges, pinch points in grippers, and workpiece hazards are often the dominant risk even when the robot arm itself is compliant. A mounting design that places the tool in a person's face or torso line raises the risk.
- **Fall hazard**: Ceiling or elevated mounts require structural verification and secondary retention if a mounting failure could drop the arm.
- **Mobile bases**: Add braking, stop-distance analysis, tip-over analysis with the arm extended, and lockout when the platform moves.

**Key Points**

- The risk assessment must cover the **application as installed**, including base position, tool, workpiece, and layout, not just the robot as delivered.
- Behavior of collision detection depends on correct payload, mounting orientation, and base rigidity settings.
- Speed and force limits are tied to the assessed contact scenario and may need reduction for sensitive body regions.

---

### Tool-Side Mounting Considerations

#### Flange standard

Most cobots use a flange conforming to ISO 9409-1 (manipulating industrial robots: mechanical interfaces, plates). A common pattern is ISO 9409-1-50-4-M6: 50 mm pitch circle, four M6 threaded holes, and a centering feature. Smaller cobots may use smaller patterns such as 31.5 mm with M5 fasteners. Confirm the exact flange type and locating diameter in the robot datasheet.

#### Payload, center of gravity, and inertia

The rated payload applies only when the load's center of gravity lies within a specified offset from the flange. Effective capacity falls as the CoG moves outward, often shown as a derating diagram. The wrist joint torque from a offset load is:

$$\tau = m\,g\,d$$

where $m$ is tool plus workpiece mass and $d$ is the CoG offset from the joint axis. Inertia about the wrist axes also limits acceleration and can trigger speed reduction or protective stops.

**Best practices**

- Keep the tool CoG close to the flange axis and low profile.
- Use lightweight materials (aluminum, carbon fiber, additive-manufactured parts) for brackets.
- Enter tool mass, CoG, and inertia in the controller so payload compensation is accurate.
- Include the workpiece in the payload when it is grasped, and update the payload setting when the part is released.

#### Stack-up of interface components

A typical stack from the flange outward is: adapter plate, force/torque sensor, quick changer master, quick changer tool plate, then the gripper or process tool. Each layer adds:

- Mass and moment arm (reducing payload margin)
- Compliance and possible backlash (reducing accuracy)
- Cable and connector complexity

Use alignment pins or centering diameters at every interface, and account for the sensor's calibration and overload rating when mounting. Verify that any collision or dynamic load does not exceed the sensor's rated limits.

#### Cabling and dress pack

- Route tool cables along the arm with enough slack for full joint motion and no tight bends.
- Use rotating or continuous-rotation-rated connectors where the wrist can spin repeatedly.
- Where the robot supports a tool I/O connector at the wrist, prefer it over external cabling to reduce snag hazards.

---

### Mobile Manipulator Mounting

When a cobot is mounted on an AMR or AGV:

- **Center of mass and tip-over**: Evaluate the combined platform and arm CoG across the arm's full pose range, including extended reach with payload.
- **Dynamic stability**: Platform acceleration and braking add inertial loads on the arm base; the arm's motion also loads the platform. [Inference] Simulation or a conservative acceleration limit is typically needed before commissioning.
- **Pose uncertainty**: Platform docking error adds directly to end-effector error, so use fiducial markers, vision, or touch-probing to re-register the workpiece frame after docking.
- **Vibration and shock**: Floor irregularities transmit through the wheels, so consider stiffness and isolation of the mounting plate.
- **Power and stopping**: Coordinate safety-rated stop signals between the arm and the platform, and define behavior for loss of power.

---

### Post-Mounting Verification and Calibration

1. **Inspect** the mounting surface, bolt class, torque marks, and pin fit.
2. **Configure** mounting orientation, payload, tool CoG, and TCP in the controller.
3. **Register the base frame** in the workcell using a known fixture or probing routine.
4. **Verify repeatability** by cycling to reference points and measuring deviation with a dial indicator, probe, or vision check.
5. **Test protective stops** by running the application near payload limits and at worst-case poses to confirm no false stops or missed detections.
6. **Validate safety functions** and, for power and force limiting, measure contact force and pressure with an approved measurement device where required by the risk assessment.
7. **Document** torque values, orientation settings, and revision of mounting hardware for maintenance.

---

### Decision Flow for Selecting a Mounting Approach

```mermaid
flowchart TD
    A[Define task, payload, reach, cycle time] --> B{Fixed or mobile?}
    B -->|Fixed| C{Space to bolt to floor or heavy table?}
    B -->|Mobile| M[AMR or cart: tip-over and stopping analysis]
    C -->|Yes| D[Bolt to rigid plate or floor with dowel pins]
    C -->|No| E[Add ballast, outriggers, or wider footprint]
    D --> F{Orientation floor, wall, or ceiling?}
    E --> F
    M --> F
    F --> G[Enter mounting orientation in controller]
    G --> H[Select flange adapter, F/T sensor, tool; check payload and CoG]
    H --> I[Risk assessment: clearances, body regions, tool hazards]
    I --> J{Risk acceptable?}
    J -->|No| K[Relocate base, reduce speed, add guarding or sensing]
    K --> I
    J -->|Yes| L[Commission, calibrate, verify, document]
```

---

### Quick Calculation Script

The following Python snippet estimates the static tipping moment and minimum pedestal mass for a design review. It is a screening tool only and does not replace manufacturer-published base loads.

```python
import math

G = 9.81  # m/s^2

def static_moment(m_load, r, m_arm, d_cg):
    """Static tipping moment about the base axis in N·m."""
    return m_load * G * r + m_arm * G * d_cg

def min_pedestal_mass(M_design, m_robot_payload, half_footprint):
    """Minimum unanchored pedestal mass (kg) for a given design moment."""
    required_total = M_design / (G * half_footprint)
    return max(0.0, required_total - m_robot_payload)

# Illustrative inputs (hypothetical cobot)
m_load, r = 6.5, 0.85
m_arm, d_cg = 20.0, 0.30
dyn_factor, safety_factor = 2.0, 1.5   # assumed values
half_footprint = 0.20

M_s = static_moment(m_load, r, m_arm, d_cg)
M_d = M_s * dyn_factor * safety_factor
m_ped = min_pedestal_mass(M_d, m_arm + m_load, half_footprint)

print(f"Static moment:   {M_s:6.1f} N·m")
print(f"Design moment:   {M_d:6.1f} N·m")
print(f"Min pedestal:    {m_ped:6.1f} kg (or anchor to floor)")
```

**Output**

```text
Static moment:    113.1 N·m
Design moment:    339.4 N·m
Min pedestal:     146.4 kg (or anchor to floor)
```

---

### Common Mistakes and Remedies

| Mistake | Consequence | Remedy |
| --- | --- | --- |
| Mounting on a flexible or thin table | Pose error, vibration, false stops | Add a rigid plate and gussets, or use a heavier structure |
| Skipping orientation setup for wall or ceiling mounts | Drift in freedrive, wrong collision thresholds | Enter mounting angles in the controller |
| Omitting tool mass and CoG data | Payload errors, unexpected stops | Measure or compute and enter tool parameters |
| Relying on bolts alone for re-positioning | Loss of repeatability after moves | Use dowel pins or a kinematic locator |
| Ignoring clearance gaps near walls and edges | Crush and trapping hazards | Apply minimum gap guidance and relocate or guard |
| Overtightening or undersized fasteners | Base casting damage, loosening under vibration | Follow specified bolt class and torque |
| Treating a cobot as inherently safe | Uncontrolled tool or workpiece hazards | Assess the whole application per ISO 10218 and ISO/TS 15066 |

---

**Conclusion**

Sound cobot mounting combines structural engineering (stiffness, load path, fastening), controller configuration (orientation, payload, TCP), tool-interface design (ISO 9409-1 flange, stack-up, CoG), and safety engineering (clearances, body-region exposure, risk assessment). The base and tool interfaces are coupled: a heavier tool raises base moments, and a compliant base degrades tool accuracy. Verify all figures against the specific manufacturer's documentation and the current editions of the applicable standards, since limits, tolerances, and behavior vary by model and software version.

**Related Topics**

- ISO 9409-1 flange patterns and adapter plate design
- Quick-change tool changers for collaborative robots
- Force/torque sensor integration and overload protection
- Payload identification and TCP calibration
- Power and force limiting contact force measurement
- Mobile manipulator stability analysis
- Linear rail (seventh axis) integration
- Cable management and dress pack design for wrist-mounted tools
- Vibration analysis and modal testing of robot support structures
- Workcell layout and hand-eye calibration after mounting