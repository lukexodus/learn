## Collaborative Operation Modes and Tooling Implications


### Overview

A **collaborative operation** is a robot application in which a person and a robot share a workspace while the robot is working, and contact or close proximity is possible by design. The end-effector (the tool at the robot flange: gripper, screwdriver, vacuum cup, dispenser, abrasive head, and so on) is almost always the part that touches the person and the workpiece. This makes tooling the dominant factor in collaborative safety, in two ways:

- The tool determines the **injury potential** at a contact point: its sharpness, edge radii, contact area, hot or rotating elements, clamping force, and the energy it carries.
- The tool changes the **robot's dynamics**: it adds mass and reach, which alter stopping distance, effective mass in a collision, and sensor visibility.

The industrial robot safety standard family, ISO 10218, was revised in 2025 for the first time in a major way since 2011, with functional safety requirements made more explicit. The collaborative application requirements that were previously in the separate technical specification ISO/TS 15066 are now consolidated into the ISO 10218 series, and that technical specification no longer exists as a standalone document. The revised Part 1 also distinguishes two robot classes, recognizing that large, heavy robots differ from smaller, weaker robots used in collaborative applications. Edition details and clause numbering vary, so confirm the current text for your jurisdiction before relying on any specific value in this document. [Revised industrial robot safety standards now available +2](https://www.controleng.com/revised-industrial-robot-safety-standards-now-available/)

**Key Points**

- "Collaborative robot" describes the arm. "Collaborative application" describes the whole system: arm, tool, workpiece, fixtures, layout, and task. Safety is assessed on the application, so a tool labeled "collaborative" does not make an application safe by itself.
- Four classic collaborative operation modes exist: **safety-rated monitored stop**, **hand guiding**, **speed and separation monitoring**, and **power and force limiting**. They can be combined within one application.
- Each mode places different demands on the tool: its hazard level, mass, geometry, safe state on power loss, and the data the safety controller needs about it.
- Tool hazards that cannot be made safe for contact (sharp cutters, laser, welding arc, hot surfaces) are usually handled by not allowing contact while the tool is active, using zoning, monitored stops, or guarding.
- Validation by measurement (force and pressure at real contact points) and re-validation after any tool, speed, payload, or program change are part of the design process.

### The Four Collaborative Operation Modes

(svg_diagram) The bar below shows how the protective separation distance used in speed and separation monitoring is built from components, using the worked example later in this document.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" role="img" aria-label="Protective Separation Distance Composition (svg_diagram)">
<title>Protective Separation Distance Composition (svg_diagram)</title>
<rect x="0" y="0" width="760" height="250" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="24" font-family="sans-serif" font-size="15" font-weight="bold" text-anchor="middle">Protective Separation Distance Composition (svg_diagram)</text>
<text x="30" y="56" font-family="sans-serif" font-size="11" text-anchor="start">Human</text>
<text x="729" y="56" font-family="sans-serif" font-size="11" text-anchor="end">Tool tip (hazard point)</text>
<line x1="30" y1="64" x2="729" y2="64" stroke="#333333" stroke-width="1.5" />
<line x1="30" y1="58" x2="30" y2="70" stroke="#333333" stroke-width="1.5" />
<line x1="729" y1="58" x2="729" y2="70" stroke="#333333" stroke-width="1.5" />
<rect x="30" y="80" width="448" height="50" fill="#cfe0f5" stroke="#2f4f9d" />
<rect x="478" y="80" width="37" height="50" fill="#f5d7cf" stroke="#9d4f2f" />
<rect x="515" y="80" width="51" height="50" fill="#f5e6cf" stroke="#a87a1a" />
<rect x="566" y="80" width="74" height="50" fill="#d7efd2" stroke="#2f7d3b" />
<rect x="640" y="80" width="74" height="50" fill="#e6d7f2" stroke="#6a2f9d" />
<rect x="714" y="80" width="15" height="50" fill="#d9d9d9" stroke="#555555" />
<text x="254" y="110" font-family="sans-serif" font-size="12" text-anchor="middle">S_h = 0.604 m</text>
<text x="380" y="152" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle">S_p = 0.944 m (example, to scale)</text>
<rect x="30" y="172" width="12" height="12" fill="#cfe0f5" stroke="#2f4f9d" />
<text x="48" y="183" font-family="sans-serif" font-size="11">S_h: human approach (reaction + stop)</text>
<rect x="280" y="172" width="12" height="12" fill="#f5d7cf" stroke="#9d4f2f" />
<text x="298" y="183" font-family="sans-serif" font-size="11">S_r: robot motion in reaction time</text>
<rect x="530" y="172" width="12" height="12" fill="#f5e6cf" stroke="#a87a1a" />
<text x="548" y="183" font-family="sans-serif" font-size="11">S_s: robot stopping distance</text>
<rect x="30" y="200" width="12" height="12" fill="#d7efd2" stroke="#2f7d3b" />
<text x="48" y="211" font-family="sans-serif" font-size="11">C: intrusion distance</text>
<rect x="280" y="200" width="12" height="12" fill="#e6d7f2" stroke="#6a2f9d" />
<text x="298" y="211" font-family="sans-serif" font-size="11">Z_d: human position uncertainty</text>
<rect x="530" y="200" width="12" height="12" fill="#d9d9d9" stroke="#555555" />
<text x="548" y="211" font-family="sans-serif" font-size="11">Z_r: robot position uncertainty</text>
<text x="380" y="238" font-family="sans-serif" font-size="10" text-anchor="middle">Heavier or longer tools increase S_s (and the stopping time inside S_h), lengthening the bar</text>
</svg>

| Mode | Safety principle | Human-robot interaction | Dominant tooling concerns |
| --- | --- | --- | --- |
| **Safety-rated monitored stop (SMS)** | Robot stops (and remains stopped, monitored) when a person is in the collaborative workspace; resumes automatically when the person leaves | Person works in the space only while the robot is stationary | Tool hazards allowed during motion; tool must be in a safe state at stop; stopping performance with the tool load |
| **Hand guiding (HG)** | Operator moves the robot by direct physical input through a guiding device, with an enabling device and limited speed | Operator and robot in continuous contact via the handle | Handle design and ergonomics, enabling device and emergency stop on the tool, mass and balance, pinch points near the operator's hand |
| **Speed and separation monitoring (SSM)** | Robot speed is reduced as separation to a person shrinks, and it stops before contact | Person and robot in the same area, maintaining distance | Tool geometry and reach set the safety envelope, stopping distance depends on tool mass, sensor line of sight is affected by tool shape |
| **Power and force limiting (PFL)** | Contact is allowed, and forces and pressures are limited to values that avoid injury for the body region contacted | Intentional or incidental contact | Contact area, edge radii, covers and padding, effective mass, gripper clamping force, workpiece hazards |

#### Safety-Rated Monitored Stop (SMS)

The robot motion stops when a person enters the collaborative workspace (sensed by a scanner, light curtain, mat, or similar safeguarding). The stop is monitored by the safety function, so the robot cannot move while the person is in the space.

**Tooling implications**

- The tool may remain powered or hazardous while the robot is stopped. Decide the **tool state at stop**: tool power may need to be removed (a rotating spindle or heated tool continuing to run is a hazard to the person who has just entered), or the tool may be allowed to run only if its hazard is contained.
- **Stored energy**: a spindle coasting down, a spring-loaded gripper, a charged vacuum reservoir, or a pressurized pneumatic line can still cause injury after the stop. Stop category (controlled stop, then removal of power, or immediate removal of power) should be chosen with the tool in mind, and brake or coast-down times verified.
- **Gripper state at stop**: a gripper holding a workpiece must keep holding (to avoid dropping) unless the application demands release. A gripper that opens on power loss may drop a payload, and one that stays closed may hold a hand that was caught in it. Choose the failure state with a risk assessment.
- **Tool actuation interlocks**: a gripper or process tool command should not execute during a monitored stop unless the risk assessment permits it.
- **Restart behavior**: automatic restart after the person leaves needs tool-side checks (for example confirming grip status or tool position) so resumed motion is safe.

#### Hand Guiding (HG)

An operator uses a guiding device at or near the flange to move the robot, for example to teach positions or to position a heavy payload. The 2025 revision of the standard specifies manual operation in setup mode (teach mode) in more detail. [sick](https://www.sick.com/br/en/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)

**Tooling implications**

- The **guiding handle** is part of the tool or sits close to it. It typically carries an **enabling device** (a three-position device for a hold-to-run function) and an **emergency stop**, and a force-torque sensor often measures operator input.
- **Mass and balance**: a heavy or off-center tool raises the effort to move the arm and can cause drift or sag. Correct load data (mass, center of gravity, inertia) keeps gravity compensation accurate.
- **Hand position hazards**: the operator's hand is close to the tool, so there must be no pinch or shear point between the tool, the workpiece, fixtures, and the robot body within the hand's reach. Maintain gaps large enough to avoid crushing (ISO 13854 gives minimum gaps by body part, for example about 25 mm for a finger and about 100 mm for a hand; confirm values in the current text).
- **Active tool functions** should be inhibited or limited during hand guiding unless explicitly enabled (for example, no rotating cutter while someone steers by hand).
- **Speed limit**: hand guiding uses a monitored reduced speed. The limit comes from the standard and the risk assessment, and it applies at the point on the tool that moves fastest.

#### Speed and Separation Monitoring (SSM)

Sensors measure the distance between the robot (including its tool) and any person. The robot slows or stops so that a minimum **protective separation distance** is always kept. A commonly used form of the distance is

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

with the human contribution $S_h = K_h\,(T_r + T_s)$, the robot reaction contribution $S_r = v_r\,T_r$, and the robot stopping distance $S_s$. Here $K_h$ is the assumed human approach speed (a value of about 1.6 m/s has been widely used, so confirm in the current edition), $T_r$ is the system reaction time (sensing, processing, and controller response), $T_s$ is the robot stopping time, $v_r$ is the robot speed toward the person, $C$ is the intrusion distance (how far a body part can penetrate the sensing field before detection), $Z_d$ is the measurement uncertainty of the person's position, and $Z_r$ is the position uncertainty of the robot.

**Tooling implications**

- **Reach and swept envelope**: the monitored point is the *tool tip or the farthest point of the tool and workpiece*, not the flange. A long tool or a long workpiece increases both the robot's reach and its tip speed during rotation, because $v_{tip} = v_{flange} + \omega \times r$.
- **Stopping performance**: heavier tools and payloads reduce achievable deceleration and lengthen $T_s$ and $S_s$. The distance is often modeled with constant deceleration $a$, so $S_s = v^2/(2a)$ and $T_s = v/a$. Stopping distance should be measured with the real tool and payload.
- **Sensor visibility**: a bulky or reflective tool can shadow a scanner or radar, creating blind zones. Sensor placement and tool geometry should be reviewed together.
- **Tool configuration in the safety controller**: the safety controller needs the tool's geometry (safety volumes or spheres around the tool and workpiece) and mass. Wrong data leads to wrong limits.
- **Tool changes**: different tools mean different envelopes. Use tool identification (for example coded connectors or RFID) to load the matching safety configuration, and prevent operation with a mismatched or unrecognized tool.
- **Hazardous tool functions** can be gated by separation: for example, a process tool is enabled only when the separation is above a threshold, and it is shut off automatically as a person approaches.

**Example**

A cobot moves toward the workspace edge at $v_r = 0.5\ \text{m/s}$, with $T_r = 0.1\ \text{s}$, $C = 0.1\ \text{m}$, $Z_d = 0.1\ \text{m}$, $Z_r = 0.02\ \text{m}$, and $K_h = 1.6\ \text{m/s}$. With a light tool the deceleration is $a = 1.8\ \text{m/s}^2$ (so $T_s = 0.278\ \text{s}$ and $S_s = 0.069\ \text{m}$):

$$S_p = 1.6\,(0.1 + 0.278) + 0.5\times 0.1 + 0.069 + 0.1 + 0.1 + 0.02 \approx 0.944\ \text{m}$$

With a heavy tool the deceleration drops to $a = 1.0\ \text{m/s}^2$ ($T_s = 0.5\ \text{s}$, $S_s = 0.125\ \text{m}$) and the required distance rises to about 1.355 m, a 0.41 m increase from the tool alone. This extra distance either takes workspace away or forces a lower robot speed.

#### Power and Force Limiting (PFL)

The robot is designed or configured so that contact with a person does not exceed limits for force and pressure. Limits depend on the **body region** (for example, hand, forearm, chest, skull) and on the **contact type**: **transient contact** (a brief impact, after which the body part can move away) versus **quasi-static contact** (clamping or squeezing, where the body part cannot escape). Body-region values come from the applicable standard (previously ISO/TS 15066, now incorporated into the ISO 10218 series per the revision above).

**Two-body collision model.** A common simplified model treats a body region as a mass $m_H$ with effective stiffness $k$, striking or being struck by a robot with effective mass $m_R$ at relative speed $v_{rel}$. The reduced mass is

$$\mu = \frac{1}{\frac{1}{m_H} + \frac{1}{m_R}}$$

Equating kinetic energy to energy stored in the compressed body region, $\tfrac{1}{2}\mu v_{rel}^2 = \tfrac{F^2}{2k}$, gives the peak force and the maximum speed for a force limit $F_{lim}$:

$$F_{max} = v_{rel}\sqrt{k\,\mu},\qquad v_{rel,max} = \frac{F_{lim}}{\sqrt{k\,\mu}}$$

The pressure on the skin is

$$p = \frac{F}{A}$$

where $A$ is the contact area. This model is a simplification that tends to be conservative in some conditions, and measured values should confirm it.

**Tooling implications**

- **Pressure is a tool property.** The same force on a sharp corner exceeds the pressure limit while it passes on a rounded, padded surface. Contact area depends directly on edge radius, cover design, and padding.
- **Effective mass** includes the tool, workpiece, and the part of the arm that moves with the contact. Because the reduced mass saturates near $m_H$ when $m_R \gg m_H$, adding tool mass has a diminishing effect on speed limits, but it still increases injury potential in clamping scenarios and increases the energy involved in a collision.
- **Gripper clamping**: if fingers can close on a hand, the contact is quasi-static, and the gripper's force must be below the quasi-static limit for the body region likely to be trapped. Options include force-limited grippers, reduced-force fingertip designs, restricting gripper stroke, guards that block hand entry, and ensuring gaps are above the minimum crush gaps.
- **Workpiece hazards**: a sharp or hot workpiece makes the application non-collaborative at that contact point, even if the gripper itself is safe. Covers, workpiece fixtures, or process changes may be needed.
- **Soft covers and compliant pads** lower pressure by spreading force, and lower effective stiffness, but they wear and must be inspected.
- **Edge treatment**: avoid sharp edges, corners, protruding screws, pinch points, and exposed cables on the tool.
- **Measurement**: force and pressure at representative contact points are checked with calibrated measurement equipment (a force gauge with adjustable spring stiffness and a pressure-sensing film or sensor are typical). Tests are repeated at maximum speeds and in the worst-case postures and tool orientations.

**Example**

Take illustrative body-region values $F_{lim} = 140\ \text{N}$, $k = 75\ \text{N/mm} = 75{,}000\ \text{N/m}$, $m_H = 0.6\ \text{kg}$:

- With $m_R = 5\ \text{kg}$: $\mu = 0.536\ \text{kg}$, so $v_{rel,max} = 140/\sqrt{75000 \times 0.536} \approx 0.70\ \text{m/s}$.
- With $m_R = 10\ \text{kg}$: $\mu = 0.566\ \text{kg}$, so $v_{rel,max} \approx 0.68\ \text{m/s}$.

Doubling the effective mass changes the speed limit by only a few percent, but pressure sensitivity to geometry is large: a 50 N contact over $0.5\ \text{cm}^2$ gives $100\ \text{N/cm}^2$, while the same force over $0.1\ \text{cm}^2$ gives $500\ \text{N/cm}^2$.

These numbers are illustrative only. Use body-region data from the applicable standard edition.

### Calculation Sketch in Python

The following sketch computes protective separation distance (with a constant-deceleration stopping model) and the PFL speed limit and contact pressure. It is a teaching aid, not a substitute for a validated safety calculation.

```python
import math

def protective_separation(v_h, v_r, T_r, a_stop, C, Zd, Zr):
    T_s = v_r / a_stop                    # stopping time (constant deceleration)
    S_s = v_r**2 / (2.0 * a_stop)         # stopping distance
    S_h = v_h * (T_r + T_s)
    S_r = v_r * T_r
    return S_h + S_r + S_s + C + Zd + Zr

def pfl_max_speed(F_lim, k, m_h, m_r):
    mu = 1.0 / (1.0 / m_h + 1.0 / m_r)    # reduced mass
    return F_lim / math.sqrt(k * mu)

def contact_pressure(F, area_cm2):
    return F / area_cm2                   # N/cm^2

# Illustrative values only.
common = dict(v_h=1.6, v_r=0.5, T_r=0.1, C=0.1, Zd=0.1, Zr=0.02)
for label, a in (("Light tool", 1.8), ("Heavy tool", 1.0)):
    sp = protective_separation(a_stop=a, **common)
    print(f"{label} (a_stop={a:.1f} m/s^2): Sp = {sp:.3f} m")

for m_r in (5.0, 10.0):
    v = pfl_max_speed(F_lim=140.0, k=75000.0, m_h=0.6, m_r=m_r)
    print(f"m_R={m_r:4.1f} kg: v_max={v:.3f} m/s")

for area in (0.5, 0.1):
    print(f"contact {area:.2f} cm^2: {contact_pressure(50.0, area):.0f} N/cm^2")
```

**Output**



```
Light tool (a_stop=1.8 m/s^2): Sp = 0.944 m
Heavy tool (a_stop=1.0 m/s^2): Sp = 1.355 m
m_R= 5.0 kg: v_max=0.698 m/s
m_R=10.0 kg: v_max=0.680 m/s
contact 0.50 cm^2: 100 N/cm^2
contact 0.10 cm^2: 500 N/cm^2
```

### Choosing and Combining Modes

```mermaid
flowchart TD
    A["Define task, tool, workpiece, layout"] --> B{"Can the tool or workpiece injure on contact?"}
    B -- "Yes, cannot be made safe" --> C["Avoid contact while hazard is active"]
    C --> D["SMS or SSM with hazard gated by separation, or guarding"]
    B -- "No, or can be made safe by design" --> E{"Does the operator need to touch or steer the robot?"}
    E -- "Yes" --> F["Hand guiding with enabling device and limited speed"]
    E -- "No" --> G{"Is contact acceptable at expected speeds?"}
    G -- "Yes after measurement" --> H["PFL with validated force and pressure"]
    G -- "No" --> I["SSM to reduce speed near people"]
    D --> J["Validate stopping distance, sensing, tool states"]
    F --> J
    H --> K["Validate force and pressure at real contact points"]
    I --> J
    J --> L["Document, train, and set revalidation triggers"]
    K --> L
```

Real applications often **combine** modes. A typical example: SSM while a person is far away so the robot runs at higher speed, switching to PFL-limited speeds when a person is near the shared workstation, and to an SMS stop when a person enters the immediate pick-and-place zone. Hand guiding is used during teaching and setup. The tool is configured for each regime: process power gated off in the close zone, gripper force limited, and speed limits applied at the tool tip.

### Tool Types and Collaborative Hazards

| Tool type | Typical hazards | Common mitigations |
| --- | --- | --- |
| Parallel or angular gripper | Finger pinch and crush, dropped payload, sharp fingertips | Force-limited grippers, limited stroke, finger covers, rounded fingertips, minimum crush gaps, spring-closed or retained grip on power loss as justified |
| Vacuum gripper | Payload drop on vacuum loss, high-speed airflow, sharp workpiece edges | Vacuum reservoir and check valve, vacuum monitoring, speed limit tied to vacuum level, covers |
| Electric screwdriver or nutrunner | Rotating parts, torque reaction, pinch at the bit | Torque limiting, guards or shrouds, enable only when the tool is on the fastener, SMS when a person is near |
| Dispensing or gluing | Chemical exposure, hot adhesive, nozzle sharpness | Containment and ventilation, hot-surface insulation, nozzle shielding |
| Sanding, polishing, deburring | Rotating abrasive, dust, ejected particles, heat | Guarding, extraction, process disabled when a person is detected |
| Cutting (knife, ultrasonic, saw) | Laceration | Normally non-collaborative at the cutter, so use guarding or separation gating and retractable shields |
| Welding (arc, spot) | Arc radiation, spatter, heat, electrical hazards | Typically enclosed or guarded rather than collaborative at the process, with light and spatter barriers |
| Laser processing | Radiation hazard (high-power classes) | Enclosure and interlocks per laser safety standards, not collaborative during emission |
| Inspection camera or probe | Low hazard, but sharp or protruding mounts | Rounded mounts, cable management |
| Tool changer | Pinch during exchange, unintended release | Safe exchange procedure with robot stopped, positive locking, release interlocked to safe state |

### Safety Functions and Controls for the Tool

- **Performance level**: safety functions for the robot are typically designed to ISO 13849-1 performance level d with category 3 (or equivalent under IEC 62061), unless the risk assessment justifies otherwise. A tool safety function (for example monitored gripper force or a safe tool-power cutoff) is designed to the same level when it contributes to risk reduction. The 2025 revision makes functional safety requirements more explicit, as noted in the revision announcements.
- **Safe tool I/O**: dual-channel, monitored outputs for tool power, valves, and enabling, with fault detection.
- **Safe tool state**: define states on emergency stop, protective stop, power loss, and air loss. Document them.
- **Tool identification and configuration**: tool-specific load data (mass, center of gravity, inertia), safety geometry, and force limits loaded automatically and verified (for example by checksum), with the application disabled if the tool does not match.
- **Safety-rated limits on the tool point**: monitored tool tip speed, monitored force at the tool, and safety planes or zones that restrict where the tool may go or when it may be active.
- **Collision detection and force estimation**: methods based on motor current or joint torque depend on accurate load data. A wrong payload setting degrades detection and may cause both false stops and missed contacts.
- **Enabling devices** and emergency stops within reach of the operator for hand guiding.

### Design Guidelines for Collaborative Tooling

1. **Minimize mass and length.** Lighter, shorter tools reduce stopping distance, collision energy, and the swept envelope.
2. **Shape for contact.** Use generous edge radii, smooth transitions, no exposed screw heads or sharp corners, and compliant or padded outer surfaces where contact is expected.
3. **Eliminate pinch and shear points** between the tool and other parts of the robot, fixtures, and workpieces. Keep gaps above minimum crush gaps or close them fully.
4. **Control clamping force and stroke** for grippers, and verify the quasi-static limits for the body region most likely to be trapped.
5. **Design the safe state** for power, air, and vacuum loss, and make sure the safe state does not create a different hazard (for example a dropped load).
6. **Contain hazardous processes** with shields, shrouds, or interlocks, and gate them with separation or zone monitoring.
7. **Keep sensor sightlines clear.** Review tool geometry against scanner and radar fields.
8. **Provide accurate tool data** to the controller and verify it, including after a tool change.
9. **Protect cables and hoses** with routing that avoids snagging, loops, and pinch points.
10. **Plan for wear and inspection**: pads, covers, and force-limiting elements degrade, so define inspection intervals and replacement criteria.
11. **Label and document** the tool's collaborative limits, including maximum speed, payload, and any restrictions.

### Risk Assessment and Validation Workflow

1. **Define the application**: task sequence, speeds, postures, workpieces, tools, fixtures, layout, who is present, and foreseeable misuse. Risk assessment follows the general principles of ISO 12100 and the robot-specific requirements of ISO 10218.
2. **Identify contact scenarios**: which body regions can reach which tool or workpiece surfaces at which locations, and whether contact is transient or quasi-static.
3. **Select modes and risk reduction measures** using the order of priority: inherently safe design first, then safeguarding, then information for use.
4. **Specify tool requirements** that follow from those decisions: geometry, mass limit, force limit, safe states, safety functions.
5. **Validate by measurement**: stopping distance and time with the real tool and payload, SSM sensing performance at the worst-case positions, and force and pressure at the actual contact points for PFL.
6. **Document**: risk assessment, calculations, measurement records, configuration, and the information for use that the standard requires. The 2025 revision of the integration part also covers the information the manufacturer must provide for safe operation, such as checks and inspection cycles, as described by an industry safety expert. [sick](https://www.sick.com/br/en/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)
7. **Define revalidation triggers**: tool change, speed or payload change, program change, layout change, sensor or controller update, wear or damage of covers and pads, and periodic intervals.
8. **Train** operators and maintenance staff on the modes, the limits, and what to do after a stop or incident.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Treating a "collaborative" gripper as proof the application is safe | Hazards from workpiece, tool-tip motion, or clamping remain | Assess the whole application, not the component |
| Using the flange speed rather than the tool tip speed | Underestimated speed and force | Evaluate the fastest point on tool and workpiece, including rotation |
| Wrong or default payload data | Poor collision detection, wrong stopping distances | Verify mass, center of gravity, and inertia after every tool change |
| Ignoring workpiece edges and temperature | Injury at the workpiece despite a safe tool | Include workpiece in contact analysis, add covers or process changes |
| Gripper force too high for quasi-static contact | Crush injury | Force limiting, stroke limits, guards, and measurement |
| No defined state on power or air loss | Dropped loads or entrapment | Specify and test safe states |
| Sensor blind spots from tool geometry | SSM fails to detect a person | Review fields of view with the actual tool, add sensors |
| No revalidation after changes | Safety data no longer matches the system | Define and enforce revalidation triggers |
| Padding that wears or is removed | Hidden loss of protection | Inspection schedule and replacement criteria |

Behavior depends on the robot model, tool, application, and the edition of the standards in force, so confirm each design with measurement and an up-to-date risk assessment.

**Conclusion**

Collaborative operation is achieved by choosing one or more modes (monitored stop, hand guiding, speed and separation monitoring, power and force limiting) and designing the tool so that the chosen safety principles actually hold at the tool point. The tool shapes contact pressure, clamping risk, stopping behavior, sensing visibility, and the data the safety controller relies on. Light, rounded, force-limited, and properly configured tooling widens the set of workable collaborative strategies, whereas hazardous process tools usually require separation, gating, or guarding. Measured validation and disciplined revalidation after any change keep the application's safety claims true over time.

**Related Topics**

- Power and Force Limiting: Body-Region Limits and Contact Measurement
- Speed and Separation Monitoring Sensors and Safety Controllers
- Safe Grippers: Force Limiting and Fail-Safe Retention
- Tool Changers, Tool Identification, and Safety Configuration
- Risk Assessment Methods for Collaborative Applications
- Padding, Covers, and Compliant Surfaces for Robot Tooling
- Functional Safety Design with ISO 13849-1 and IEC 62061
- Hand-Guiding Devices and Enabling Switches
- Collision Detection and Payload Identification
- Collaborative Process Tooling: Screwdriving, Dispensing, and Finishing