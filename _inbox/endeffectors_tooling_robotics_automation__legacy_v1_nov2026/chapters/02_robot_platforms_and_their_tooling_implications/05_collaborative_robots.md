## Collaborative Robots


### Definition and Scope

A **collaborative robot (cobot)** is a robot designed so that it can work in a shared workspace with people, without conventional fixed fencing, under defined safety conditions. Three distinctions matter for end-effector and tooling design:

- **Collaborative robot**: the manipulator, including its built-in safety-rated functions (force/torque sensing, speed monitoring, rounded geometry, low inertia).
- **Collaborative operation**: a state in which a purposely designed robot system and a human work together in a defined *collaborative workspace* (terminology from ISO 8373 and ISO 10218).
- **Collaborative application**: the whole installation, including the end-effector, workpiece, fixtures, and environment. Safety is a property of this application, not of the arm alone. A cobot carrying a bare knife is not a collaborative application.

This last point drives most of the tooling decisions in this document. The end-effector and the part it carries often become the most hazardous element of the system.

**Key Points**

- "Cobot" describes a robot's *capability*. "Collaborative" describes a validated *application*.
- The tool mass, shape, force, and sharpness are part of the safety case.
- Cobots trade speed, payload, and stiffness for inherent safety and flexibility.

### Historical Background

- **1996**: Colgate and Peshkin coined "cobot" for passive, intelligent assist devices (continuously variable transmissions that guide human-applied force).
- **Early 2000s**: DLR and KUKA developed the lightweight robot concept with joint torque sensing, which led to the KUKA LBR family.
- **2008**: Universal Robots released the UR5, the first widely adopted commercial cobot.
- **2010s**: Standards matured (ISO 10218 and ISO/TS 15066) and traditional vendors (FANUC, ABB, Yaskawa, Doosan, Techman, Kinova, Franka, and others) entered the market.
- **2020s**: Cobots with 20–30 kg payloads, integrated vision, and AI-assisted programming arrived. Tool ecosystems (grippers, screwdrivers, vacuum tools) became cobot-specific product categories.

### Core Technology of a Cobot

#### Mechanical Design

- Lightweight links and low moving mass reduce kinetic energy and impact severity.
- Rounded, smooth surfaces reduce contact pressure and eliminate shear points.
- Harmonic (strain-wave) or cycloidal gearing gives backlash-free, compact joints.
- Joint brakes hold the pose during power loss.
- Large joint-to-joint gaps and covered cabling reduce pinch points on the arm.

#### Sensing

- **Joint torque sensors** (strain-gauge based, in each joint) are used in robots such as the KUKA LBR iiwa and Franka Research family.
- **Motor-current estimation** infers external torque from drive current. It is cheaper but less sensitive, and it depends on accurate friction and dynamic models.
- **Flange force/torque sensors** are integrated in some designs (per vendor documentation, UR e-Series robots add an integrated flange sensor) or added as tooling.
- **Skins and proximity sensors** include capacitive skins, pneumatic pads such as AIRSKIN, and time-of-flight sensors that detect contact or approach before force builds.

#### Safety Controller

A cobot controller typically contains a dual-channel, redundant, cross-checked safety system that implements safety-rated functions. Typical performance targets are Performance Level d, Category 3 per ISO 13849-1, or SIL 2 per IEC 62061.

| Function | Abbreviation | Purpose |
| --- | --- | --- |
| Safe Torque Off | STO | Removes drive power |
| Safe Stop 1 / 2 | SS1 / SS2 | Controlled deceleration followed by STO or a monitored stop |
| Safe Operating Stop | SOS | Maintains position under monitoring |
| Safely-Limited Speed | SLS | Caps joint or TCP speed |
| Safely-Limited Position | SLP | Defines joint or Cartesian limits and safety planes |
| Safe Tool Orientation | — | Restricts tool pointing direction |
| Force/Power Limit | — | Triggers protective stop at force or power thresholds |
| Safe Tool Zones | — | Models the tool as spheres or capsules for zone monitoring |

### The Four Collaborative Operation Modes

ISO 10218 defines four collaborative operation types. Many applications combine them.

| Mode | Principle | Human Contact | Typical Tool Implication |
| --- | --- | --- | --- |
| **Safety-rated Monitored Stop (SMS)** | Robot stops when a human enters the collaborative space and resumes automatically when the human leaves | None while the robot moves | Tool may be hazardous when moving but must be safe in the stopped state. Tool power state and workpiece retention during the stop must be defined. |
| **Hand Guiding (HG)** | Operator moves the robot by hand through a guiding device with an enabling switch | Intentional | Hand-guide handle, enabling device, and an e-stop on the tool or handle. Speed is monitored (limits around 250 mm/s are common practice [verify against the current standard]). |
| **Speed and Separation Monitoring (SSM)** | Robot slows or stops based on the human–robot separation distance | Avoided in normal operation | Protective distance depends on the stopping distance, which depends on tool and part mass. Tool reach extends the hazardous zone. |
| **Power and Force Limiting (PFL)** | Contact is allowed but force, pressure, and energy are limited to biomechanical thresholds | Permitted (incidental or intentional) | The tool's mass, edges, pinch zones, and contact area decide whether PFL is attainable at all. |

#### SMS Details

- The human enters, the robot stops with a monitored stop, and the human works near or with the workpiece or fixture.
- The tool must hold its workpiece when stopped. Use normally-closed grippers or vacuum with a reservoir.
- Process energy at the tool (spindle, torch, laser) must be isolated, not merely paused.

#### Hand Guiding Details

- Guiding device is mounted close to the tool, with an enabling device and e-stop.
- Used for teaching waypoints, ergonomic load assist, or direct lead-through of lightweight tools.
- A tool that is heavy or has hazardous edges needs a guiding device placed so hands stay clear of hazards.

#### SSM Details

- Sensors: safety laser scanners, 3D safety cameras, radar, and capacitive floor or area sensors, typically certified to IEC 61496 or equivalent.
- The robot operates at full programmed speed while far from people, decelerates inside a warning zone, and protective-stops at the protective separation distance.

#### PFL Details

- Requires a risk assessment that identifies *which body regions* can be contacted and *how* (free or constrained contact).
- Contact may be **transient** (free-moving body part, impact) or **quasi-static** (clamping against a fixed object, such as between the tool and a table).
- Quasi-static clamping is generally the more dangerous case, so tool geometry and fixtures are scrutinized closely.

### Standards and Regulatory Landscape

| Standard | Scope |
| --- | --- |
| ISO 10218-1 | Safety requirements for industrial robots (the manipulator) |
| ISO 10218-2 | Safety requirements for robot systems, integration, and cells |
| ISO/TS 15066 | Technical specification for collaborative robot systems, including biomechanical thresholds |
| ISO 12100 | General risk assessment and risk reduction principles |
| ISO 13849-1 / IEC 62061 | Functional safety of control systems |
| ISO 13855 | Positioning of safeguards with respect to approach speeds |
| ISO 13854 | Minimum gaps to avoid crushing of body parts |
| ISO 13857 | Safety distances to prevent reaching hazard zones |
| IEC 61496 | Electro-sensitive protective equipment (scanners, light curtains) |
| ISO/TR 20218-1 | Safety design for end-effectors |
| ISO 9409-1 | Mechanical interface (flange) of manipulating industrial robots |
| ISO 11593 | Automatic end-effector exchange systems (tool changers) |
| ANSI/RIA R15.06 | U.S. adoption of ISO 10218 |
| RIA TR R15.806 | Test methods for PFL measurement |
| Regulation (EU) 2023/1230 | EU Machinery Regulation, replacing Directive 2006/42/EC, applicable from 20 January 2027 |

**Version note:** ISO 10218 Parts 1 and 2 were revised and published in 2025. The revised edition is reported to incorporate collaborative-operation content previously held in ISO/TS 15066 [Unverified]. Confirm the current edition status and any national adoption before relying on a specific clause.

### Power and Force Limiting: Physics

#### Contact Energy Model

When a moving robot strikes a human body region modeled as a spring of stiffness $k$, the kinetic energy of the colliding masses converts to spring energy. Define the **two-body reduced (effective) mass**:

$$\mu = \left(\frac{1}{m_H} + \frac{1}{M}\right)^{-1}$$

where $m_H$ is the effective mass of the human body region and $M$ is the effective mass of the robot at the contact point:

$$M = \frac{m_R}{2} + m_L$$

Here $m_R$ is the effective mass of the moving parts of the robot (arm) and $m_L$ is the **payload mass, meaning the tool plus workpiece**. The tool therefore enters the safety calculation directly.

Setting kinetic energy equal to stored spring energy gives:

$$\frac{1}{2}\mu v_{rel}^2 = \frac{F_{max}^2}{2k}$$

Solving for the maximum permissible relative speed:

$$v_{rel,max} = \frac{F_{max}}{\sqrt{k\,\mu}}$$

Contact pressure also matters:

$$p = \frac{F}{A}$$

A smaller contact area $A$ raises pressure for the same force, so sharp or small-radius tool features can violate pressure limits even when force is acceptable.

#### Illustrative Biomechanical Parameters

[Unverified] The following values are recalled from published tables and are shown for illustration only. Use the current edition of the standard for any real assessment.

| Body Region | Quasi-static Max Force (N) | Max Pressure (N/cm²) | Spring Constant $k$ (N/mm) | Effective Mass $m_H$ (kg) |
| --- | --- | --- | --- | --- |
| Chest | ~140 | ~120 | ~25 | ~40 |
| Abdomen | ~110 | ~140 | ~10 | ~40 |
| Upper arm and elbow | ~150 | ~190 | ~30 | ~3 |
| Hand and fingers | ~140 | ~200–300 | ~75 | ~0.6 |

For transient (free) contact, the permitted force is often taken as up to about twice the quasi-static value, depending on the body region and the edition of the standard in use.

**Example**: Maximum Relative Speed vs. Tool Payload

```python
import math

def pfl_max_relative_speed(f_max_n, k_n_per_mm, m_human_kg, m_robot_eff_kg, m_load_kg):
    k = k_n_per_mm * 1000.0                      # N/mm -> N/m
    big_m = m_robot_eff_kg / 2.0 + m_load_kg     # M = m_R/2 + m_L
    mu = 1.0 / (1.0 / m_human_kg + 1.0 / big_m)  # reduced mass
    return f_max_n / math.sqrt(k * mu), mu

# Illustrative chest contact: F = 280 N (transient), k = 25 N/mm, m_H = 40 kg, m_R = 12 kg
for label, load in [("No load", 0.0), ("1.5 kg load", 1.5), ("10 kg load", 10.0)]:
    v, mu = pfl_max_relative_speed(280.0, 25.0, 40.0, 12.0, load)
    print(f"{label:<13} mu = {mu:.3f} kg, v_max = {v:.3f} m/s")
```

**Output**



```
No load       mu = 5.217 kg, v_max = 0.775 m/s
1.5 kg load   mu = 6.316 kg, v_max = 0.705 m/s
10 kg load    mu = 11.429 kg, v_max = 0.524 m/s
```

**Key Points**

- Increasing the tool and workpiece mass from 0 to 10 kg lowers the allowable relative speed by roughly one third in this illustration, so a heavy tool directly reduces cycle-time potential under PFL.
- The result is a simplified analytic model. Real validation uses measured forces and pressures from calibrated devices at actual contact locations.

### Speed and Separation Monitoring: Physics

The protective separation distance, following the structure used in ISO/TS 15066 and ISO 13855, is:

$$S_p(t_0) = S_h + S_r + S_s + C + Z_d + Z_r$$

where:

- $S_h$ is the distance the human travels during the reaction and stopping time.
- $S_r$ is the distance the robot travels during the sensing and reaction time.
- $S_s$ is the robot's stopping distance.
- $C$ is the intrusion distance (how far a body part can penetrate the sensing field before detection).
- $Z_d$ is the position uncertainty of the human measurement.
- $Z_r$ is the position uncertainty of the robot.

With constant velocities, the simplified form is:

$$S_p = v_h(T_r + T_s) + v_r T_r + S_s + C + Z_d + Z_r$$

**Example**

```python
def protective_separation_distance(v_h, t_r, t_s, v_r, s_s, c, z_d, z_r):
    s_h = v_h * (t_r + t_s)   # human travel during reaction + stopping time
    s_r = v_r * t_r           # robot travel during reaction time
    return s_h + s_r + s_s + c + z_d + z_r

# v_h = 1.6 m/s (common walking-speed assumption), T_r = 0.10 s, T_s = 0.25 s,
# v_r = 0.5 m/s, S_s = 0.08 m, C = 0.10 m, Z_d = 0.10 m, Z_r = 0.02 m
print(round(protective_separation_distance(1.6, 0.10, 0.25, 0.5, 0.08, 0.10, 0.10, 0.02), 3))
```

**Output**



```
0.91
```

**Key Points**

- The separation is measured to the **closest point of the robot including the tool and workpiece**, so a long tool enlarges the effective robot envelope.
- $S_s$ and $T_s$ depend on payload mass, inertia, speed, and pose. They must be measured per the manufacturer's procedure at representative extensions and loads, not estimated from an unloaded arm.

### Collision Detection and Compliance Control

#### Momentum-Based Collision Detection

A commonly used detection scheme is the generalized momentum observer. With generalized momentum $p = M(q)\dot{q}$, the residual $r$ is:

$$r(t) = K_O\left[p(t) - p(0) - \int_0^t\left(\tau_m + C^T(q,\dot q)\dot q - g(q) + r\right)ds\right]$$

so that $r \approx \tau_{ext}$ (external joint torque). The terms $C(q,\dot q)$ and $g(q)$ depend on the robot model **including the configured payload**. A wrong tool mass or center of gravity (CoG) produces a bias in $g(q)$, causing either nuisance protective stops or reduced sensitivity to real contacts. This is why payload and CoG configuration is a safety-relevant tooling task.

#### Impedance and Admittance Control

For compliant interaction (assembly, polishing, hand guiding), a desired impedance relation can be imposed:

$$F_{ext} = M_d\ddot{e} + D_d\dot{e} + K_d e$$

where $e$ is the pose error, and $M_d$, $D_d$, $K_d$ are the desired inertia, damping, and stiffness. Admittance control converts a measured force (often from a flange or tool force/torque sensor) into a motion command. Passive compliance in the tooling (compliant wrists, floating spindles) complements active control and limits contact force even if the controller reacts slowly.

#### Static Torque and Inertia from the Tool

For a tool assembly of mass $m$ with CoG offset $d$ from the wrist axis:

$$\tau_{static} = m\,g\,d \qquad I_{total} = I_{cg} + m\,d^2$$

**Example**: tool assembly of gripper 1.0 kg, force/torque sensor 0.3 kg, tool changer 0.2 kg, workpiece 1.0 kg, giving $m = 2.5$ kg with $d = 0.12$ m:

- $\tau_{static} = 2.5 \times 9.81 \times 0.12 \approx 2.94$ N·m
- Parallel-axis inertia contribution $m d^2 = 2.5 \times 0.0144 = 0.036$ kg·m²

On a 5 kg-rated cobot, this uses 50% of the rated payload before considering the offset CoG, which is normally derated further by the vendor.

### Representative Platforms

Approximate published figures. Verify against current manufacturer datasheets, as models and specifications change.

| Platform | Rated Payload (kg) | Reach (mm) | Notes |
| --- | --- | --- | --- |
| Universal Robots UR5e | 5 | ~850 | 6-axis, ISO 9409-1-50-4-M6 flange, tool I/O connector |
| Universal Robots UR10e | 12.5 | ~1300 | Common for machine tending and palletizing |
| Universal Robots UR20 / UR30 | 20 / 30 | ~1750 / ~1300 | Heavier-payload class |
| FANUC CRX-10iA | 10 | ~1250 | Cobot-class arm from an industrial vendor |
| FANUC CRX-25iA | 25 | ~1890 | Higher-payload variant |
| ABB GoFa CRB 15000 | 5 | ~950 | Integrated safety functions |
| KUKA LBR iiwa 14 R820 | 14 | ~820 | 7-axis, torque sensor in every joint |
| Franka Research 3 | 3 | ~855 | 7-axis, torque sensing, popular in research |
| Kinova Gen3 | ~4 | ~900 | 7-axis, lightweight, mobile-manipulation friendly |
| Doosan M1013 | 10 | ~1300 | 6-axis, 10 kg class |
| Techman TM12 | 12 | ~1300 | Integrated vision on the arm |

The rated payload **includes the end-effector** in virtually all vendor specifications. A 5 kg cobot holding a 2.5 kg gripper can lift at most about 2.5 kg of workpiece, and less at full reach or with offset CoG.

### Tooling Implications

#### Payload Budget

1. Sum the masses of the tool changer (robot side and tool side), force/torque sensor, adapter plates, gripper body, fingers, cabling, and workpiece.
2. Determine the combined CoG relative to the tool flange.
3. Compute the combined inertia tensor (or use CAD values).
4. Enter payload, CoG, and (if supported) inertia into the controller, and **update the payload when the workpiece is picked or released** if the mass change is significant.
5. Keep a margin below the vendor's rated payload. Higher payload usually means lower allowable speed under PFL.

**Key Points**

- Lighter tooling gives faster cycles, lower contact energy, and a smaller stopping distance.
- Use lightweight materials (aluminum alloys, carbon-fiber reinforced plastic, 3D-printed polymers with adequate strength) in non-critical structures.

#### Geometry and Contact Pressure

- Radius all external edges and corners, and cover or pad protruding features.
- Maximize contact area where a body part can touch the tool: $p = F/A$.
- Avoid pointed features, thin sheet edges, exposed screw heads, and exposed cable lugs.
- Avoid pinch points between the tool and the robot links. For gaps, compare with minimum clearances from ISO 13854:

| Body Part | Minimum Gap (mm) |
| --- | --- |
| Whole body | 500 |
| Head | 300 |
| Leg | 180 |
| Arm | 120 |
| Foot | 120 |
| Hand, wrist, fist | 100 |
| Toes | 50 |
| Finger | 25 |

Verify the values against the current edition of ISO 13854 for your assessment.

**Example**: Finger contact pressure

A gripper closes with $F = 100$ N.

- Flat pad, $A = 2$ cm²: $p = 50$ N/cm².
- Narrow rounded finger edge, $A = 0.25$ cm²: $p = 400$ N/cm², which could exceed hand or finger pressure limits even though the force itself is acceptable.

#### Gripper Selection

| Gripper Type | Strengths for Cobots | Concerns |
| --- | --- | --- |
| Electric parallel (e.g., Robotiq 2F series, OnRobot RG, Schunk co-act) | Adjustable force and stroke, cobot-ready mounting and communication, integrated safety variants | Pinch hazard, force and speed must be limited, self-locking is needed for power-loss holding |
| Electric 3-finger or adaptive | Conforms to varied shapes | Heavier, greater clamping zones |
| Pneumatic parallel / angular | Low cost, fast | Requires air supply, force is not easily adjustable per cycle, drops part on air loss unless spring-closed |
| Soft / fin-ray fingers | Distributes pressure, suits fragile or food items | Lower holding force, compliance affects accuracy |
| Vacuum | No finger pinch point | Surface quality dependent, vacuum-loss drop risk |
| Magnetic | Fast, simple | Only ferromagnetic parts, residual magnetism, drop on power loss for electromagnets |
| Collaborative-certified grippers | Pre-assessed force and speed limits | Certification applies only to the gripper, not to the whole application |

**Gripping force required** (two-finger friction grip, $n=2$ contacts, friction coefficient $\mu_f$, safety factor $S$, acceleration $a$):

$$F_g \ge \frac{m\,(g + a)\,S}{2\,\mu_f}$$

**Example**: $m = 1$ kg, $a = 5$ m/s² (cobot motion is typically gentler than a conventional robot), $S = 2$, $\mu_f = 0.3$:

$$F_g \ge \frac{1 \times (9.81 + 5) \times 2}{2 \times 0.3} \approx 49.4 \text{ N}$$

This force is then compared against the force limit established in the risk assessment. Lower accelerations reduce the grip force required, which in turn eases the pinch hazard.

#### Vacuum Tooling

Theoretical holding force per cup is $F = \Delta p \cdot A$. For a vertical lift with $n$ cups, efficiency factor $\eta$, and safety factor $S$:

$$m_{max} = \frac{\Delta p\,A\,n\,\eta}{S\,(g + a)}$$

**Example**: $\Delta p = 60$ kPa, cup diameter 40 mm ($A \approx 1.257\times10^{-3}$ m²), $n = 4$, $\eta = 0.8$, $S = 2$, $a = 5$ m/s²:

- Per-cup theoretical force: $60{,}000 \times 1.257\times10^{-3} \approx 75.4$ N
- $m_{max} \approx \dfrac{75.4 \times 4 \times 0.8}{2 \times 14.81} \approx 8.1$ kg (vertical pull only)

Horizontal or shear loads, porous surfaces, and tilted lifting reduce capacity significantly, so test with real parts.

**Safety measures for vacuum tools**:

- A vacuum reservoir or check valve to delay part release on supply loss
- Vacuum-level monitoring with a signal to the robot controller
- Reduced speed while the vacuum is below threshold
- Cup material and hardness suited to the part, with attention to part edge sharpness

#### Process Tools

| Process Tool | Hazard to Human | Collaborative Approach |
| --- | --- | --- |
| Screwdriver / nutrunner | Pinch at the bit, torque reaction | Torque-limited electric drivers, shrouded bit, feeder separated from the operator, reaction-arm design |
| Deburring / sanding / polishing | Rotating abrasives, dust, projectiles | Enclosed or guarded cell, compliant force-controlled head, collaborative only if the abrasive tool is guarded and the process energy is minimal |
| Welding torch | Arc radiation, fume, hot surfaces | Generally requires guarding, screens, and fume extraction. A cobot welding station is commonly *not* collaborative at the torch. |
| Dispensing / gluing | Chemical exposure, hot melt | Shielded nozzle, low-force design, chemical safety controls |
| Cutting blade / knife | Laceration | Blade guard, retracting blade, restricted zone, SMS or guarded operation |
| Laser tool | Eye and skin injury | Laser-safety enclosure, interlocks, laser classification and control measures |
| Spindle / milling | Rotating tool | Guarded cell, SMS with spindle lock-out |

The practical rule: if the tool's hazard cannot be reduced to an acceptable level by design, treat the tool as a **non-collaborative hazard** and apply guarding, SSM with large margins, or interlocking. Do not rely on the cobot's force sensing to protect against a sharp or rotating tool.

#### Sensors on the End-Effector

- **Wrist force/torque sensors** (ATI, Robotiq FT, OnRobot HEX class) enable force-controlled insertion, polishing, hand guiding, and contact detection on the tool.
- **Capacitive or tactile skins** on gripper housings or fingers detect human proximity before contact.
- **Wrist cameras and depth sensors** support vision-guided picking and tool-center-point calibration.
- **Part-presence and gripper-position sensors** confirm the grasp, and are often needed for fail-safe logic.
- **Tool-state sensors** for blade or tool cover position, spindle status, and vacuum level feed the application safety logic.

#### Mechanical Interface

- Common flange standard: ISO 9409-1-50-4-M6 (50 mm pitch circle, four M6 holes), used on several cobot families. Confirm for your robot model.
- Use dowel pins or locating features for repeatable tool-to-flange alignment.
- Keep the TCP close to the flange where possible to minimize moment arm and inertia.
- Provide dedicated mounting for the hand-guide handle when used.

#### Electrical and Communication Interface

| Interface | Typical Use |
| --- | --- |
| Tool I/O (digital in/out, analog in) | Simple grippers, sensors, valves. Tool connector power is limited, so check the datasheet (on the order of several hundred mA continuous at 12 V or 24 V on many models). |
| RS-485 (Modbus RTU) | Smart grippers and screwdrivers via the tool connector |
| EtherNet/IP, PROFINET, Modbus TCP, EtherCAT | Higher-bandwidth tools, vision, and force/torque sensors on controller or tool Ethernet |
| IO-Link | Smart sensors and valves, often through a master on the tool |
| Vendor plugin ecosystems (e.g., URCaps) | Install drivers and UI for a tool directly on the robot |
| ROS and ROS 2 drivers | Research and custom integration, with `ros2_control` hardware interfaces |

**Safety signals** (e-stop, protective stop, enabling device) must be wired using safety-rated dual-channel circuits, not standard I/O.

#### Tool Changers

- **Manual** (quick-release) changers are cheap and simple but require an operator to approach the tool.
- **Automatic** changers (pneumatic or electric locking) allow multi-tool cells and stations. They need locking-state sensing and a **fail-safe lock** so the tool does not release on power or air loss.
- Check the changer's moment and load rating against the combined tool and part mass, and use rated mounting orientation.
- Pass-through of power, air, vacuum, and signals adds mass and stiffness, so keep module count minimal.
- Tool docking stations should be located and guarded so that tool-change motion does not create pinch or crush hazards.

#### Fail-Safe Holding

ISO 10218-2 and ISO/TR 20218-1 emphasize that end-effector behavior on loss of energy must not create a hazard. A workpiece dropping, a tool unlocking, or a blade extending are examples of hazardous failures. Typical patterns:

- Spring-closed or self-locking electric grippers hold on power loss.
- Pneumatic grippers use springs or check valves to retain pressure.
- Vacuum systems use reservoirs and non-return valves.
- Tool changers use mechanical locks that engage on power loss.
- Hazardous tools retract or are guarded when not active.

#### Hand-Guiding Devices

- Mount at a comfortable ergonomic position near the TCP.
- Include an enabling device (typically three-position), an e-stop, and clear mode indication.
- Keep the guided tool lightweight, or ensure gravity compensation is accurately configured with the correct payload.

#### Cable Management

- Use a rotary joint or sufficient slack for continuous rotation of the last axis.
- Route cables along the arm with soft clamps, avoiding snag points.
- Specify cable jackets rated for continuous flexing.

### Application-to-Tooling Matrix

| Application | Typical End-Effector | Primary Collaborative Hazards | Common Mitigations |
| --- | --- | --- | --- |
| Machine tending | Parallel or dual gripper | Pinch at the gripper, machine door, part edges | Force-limited gripper, machine interlock, SMS or SSM near the machine |
| Palletizing | Vacuum gripper or clamp tool | Heavy payload, large moving mass, pallet area | Area scanner (SSM), reduced speed, light curtains at the pallet exchange |
| Pick and place / packaging | Vacuum or soft gripper | Low severity | PFL, rounded tooling |
| Screwdriving / assembly | Electric screwdriver, compliant wrist | Bit pinch, torque reaction | Torque limit, shroud, controlled approach speed |
| Polishing / sanding | Force-controlled compliant head | Abrasive hazard, dust | Guarding or enclosure, extraction |
| Welding | Cobot torch | Arc, fume, heat | Screens, extraction, barrier. Generally non-collaborative at the torch. |
| Dispensing / gluing | Dispense nozzle | Chemicals, hot material | Shielded nozzle, ventilation |
| Inspection / metrology | Camera or probe | Low severity | PFL, rounded sensor housing |
| Laboratory automation | Pipetting or microplate gripper | Biological and chemical | Containment, contamination control |
| Food handling | Soft, washdown-rated gripper | Hygiene, wet environments | IP-rated grippers, food-grade materials |

### Design and Selection Workflow

```mermaid
flowchart TD
    A["Define task and workpiece"] --> B["Hazard identification including tool and workpiece"]
    B --> C{"Hazardous tool at TCP, e.g. blade, torch, spindle?"}
    C -- Yes --> D["Non-collaborative tool: guarding, safe tool state, or SSM with large separation"]
    C -- No --> E["Select collaborative mode: PFL, SSM, SMS, or HG"]
    D --> F["Select end-effector: mass, geometry, force, fail-safe holding"]
    E --> F
    F --> G["Configure payload, CoG, TCP, safety planes"]
    G --> H["Measure forces and pressures at contact points"]
    H --> I{"Within limits?"}
    I -- No --> J["Reduce speed, force, mass; add padding; change geometry"]
    J --> F
    I -- Yes --> K["Validate stopping time and distance, document, commission"]
```

The following diagram shows a typical SSM behavior state flow:

```mermaid
stateDiagram-v2
    [*] --> FullSpeed
    FullSpeed --> ReducedSpeed: Human enters warning zone
    ReducedSpeed --> FullSpeed: Human leaves warning zone
    ReducedSpeed --> ProtectiveStop: Separation falls below Sp
    ProtectiveStop --> ReducedSpeed: Separation restored
    ProtectiveStop --> ManualRecovery: Contact or safety fault
    ManualRecovery --> FullSpeed: Reset and confirm
```

The following SVG shows the structure of a cobot end-of-arm tooling stack and the key design checks.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Cobot End-of-Arm Tooling Stack (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Cobot End-of-Arm Tooling Stack (svg_diagram)</text>
<rect x="32" y="50" width="128" height="70" rx="6" fill="#dbe9f6" stroke="#2a5d8f" stroke-width="2" />
<text x="96" y="80" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Wrist and Flange</text>
<text x="96" y="100" text-anchor="middle" font-size="11" fill="#111111">ISO 9409-1</text>
<rect x="174" y="50" width="128" height="70" rx="6" fill="#e6f2dc" stroke="#4a7a2a" stroke-width="2" />
<text x="238" y="80" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Tool Changer</text>
<text x="238" y="100" text-anchor="middle" font-size="11" fill="#111111">Fail-safe lock</text>
<rect x="316" y="50" width="128" height="70" rx="6" fill="#fdf0d5" stroke="#b07a10" stroke-width="2" />
<text x="380" y="80" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Force/Torque Sensor</text>
<text x="380" y="100" text-anchor="middle" font-size="11" fill="#111111">Contact and guiding</text>
<rect x="458" y="50" width="128" height="70" rx="6" fill="#f3dede" stroke="#9a3a3a" stroke-width="2" />
<text x="522" y="80" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Gripper Body</text>
<text x="522" y="100" text-anchor="middle" font-size="11" fill="#111111">Force-limited drive</text>
<rect x="600" y="50" width="128" height="70" rx="6" fill="#e8e0f2" stroke="#5e45a0" stroke-width="2" />
<text x="664" y="80" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Fingers and Pads</text>
<text x="664" y="100" text-anchor="middle" font-size="11" fill="#111111">Rounded, padded</text>
<line x1="160" y1="85" x2="173" y2="85" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="302" y1="85" x2="315" y2="85" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="444" y1="85" x2="457" y2="85" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="586" y1="85" x2="599" y2="85" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<path d="M174 134 V146 H728 V134" fill="none" stroke="#444444" stroke-width="2" />
<text x="451" y="166" text-anchor="middle" font-size="12" fill="#111111">Payload m_L (tool stack + workpiece) adds to effective mass M = m_R/2 + m_L</text>
<rect x="600" y="184" width="128" height="34" rx="6" fill="#eeeeee" stroke="#555555" stroke-width="2" />
<text x="664" y="206" text-anchor="middle" font-size="12" fill="#111111">Workpiece</text>
<rect x="32" y="252" width="224" height="60" rx="6" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="144" y="276" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">1. Mass and CoG</text>
<text x="144" y="296" text-anchor="middle" font-size="11" fill="#111111">Correct in controller</text>
<rect x="268" y="252" width="224" height="60" rx="6" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="380" y="276" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">2. Force and Pressure</text>
<text x="380" y="296" text-anchor="middle" font-size="11" fill="#111111">Limit pinch and contact</text>
<rect x="504" y="252" width="224" height="60" rx="6" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="616" y="276" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">3. Fail-Safe Holding</text>
<text x="616" y="296" text-anchor="middle" font-size="11" fill="#111111">Power or air loss</text>
</svg>

### Practical Examples

#### Example: Setting Payload, TCP, and Tool Power (URScript)



```
# URScript fragment (Universal Robots)
set_tool_voltage(24)
set_payload(2.5, [0.0, 0.0, 0.120])            # mass in kg, CoG [x, y, z] in m from the tool flange
set_tcp(p[0.0, 0.0, 0.185, 0.0, 0.0, 0.0])      # TCP offset from the flange

def close_gripper():
  set_tool_digital_out(0, True)
  sleep(0.3)
end
```

Update the payload after a pick if the workpiece is a significant fraction of the rated payload, then restore it after the release. Verify command names and behavior against the controller software version in use.

#### Example: Tool Inertial Properties in a URDF

```xml
<link name="tool0_assembly">
  <inertial>
    <origin xyz="0 0 0.120" rpy="0 0 0"/>
    <mass value="2.5"/>
    <inertia ixx="0.012" ixy="0" ixz="0" iyy="0.012" iyz="0" izz="0.004"/>
  </inertial>
</link>
```

Accurate inertial data supports dynamics-aware planning and simulation. The values here are illustrative and should be taken from CAD or measurement.

#### Example: Scaling Speed for Collaborative Motion (MoveIt-style)

```python
# Conceptual: scale a planned trajectory to remain below the validated PFL speed
v_limit = 0.5   # m/s TCP limit from the risk assessment (illustrative)
v_planned = 1.2
scale = min(1.0, v_limit / v_planned)
print(round(scale, 3))
```

**Output**



```
0.417
```

Software scaling does not replace a safety-rated speed limit. Safety speed limits must be enforced by the safety controller.

### Risk Assessment and Validation

#### Risk Assessment Process (ISO 12100 Based)

1. **Define limits**: intended use, foreseeable misuse, workspace, people involved, task sequence.
2. **Identify hazards**: include the tool, workpiece, fixtures, and environment. Consider sharp edges, pinch and clamping, process energy, ejected parts, dropped parts.
3. **Estimate and evaluate risk**: severity, exposure, probability, and avoidance.
4. **Reduce risk** in order: inherently safe design, safeguarding and protective measures, information for use.
5. **Validate** the risk reduction with measurement and testing.
6. **Document** the technical file and re-assess after any tool, speed, or layout change.

#### Contact Measurement (PFL)

- Use a calibrated force and pressure measuring device with a spring element approximating the body region stiffness, plus pressure-sensitive film or a pressure sensor for contact area.
- Measure at the highest-risk contact points: tool edges, fingers closing, tool-to-fixture clamping locations.
- Test at representative speeds, payloads, and poses. Repeat to obtain statistical confidence.
- Compare transient and quasi-static results to the thresholds used in the assessment.

#### Stopping Performance (SSM and SMS)

- Measure stopping time and stopping distance at several speeds, loads, and arm extensions, as described in ISO 10218-1 procedures.
- Re-measure when the tool or payload changes.
- Include sensor response time and the controller reaction time in $T_r$.

### Common Failure Modes

| Failure Mode | Cause | Consequence | Prevention |
| --- | --- | --- | --- |
| Frequent protective stops | Wrong payload or CoG | Nuisance stops or missed detections | Measure and enter payload and CoG, update on grasp |
| Part drops on power or air loss | Normally-open gripper, no reservoir | Falling part, injury or damage | Spring-closed or self-locking gripper, vacuum reservoir |
| Finger pinch | High gripper force, small gap | Crush injury | Force-limited gripper, finger guards, gap design |
| Tool unlocks | Changer without mechanical lock | Falling tool | Fail-safe locking changer with lock-state sensing |
| Excess contact pressure | Small or sharp tool features | Exceeds pressure limit | Radius edges, pad, increase contact area |
| Underestimated protective distance | Stopping distance measured unloaded | Collision before stop | Measure with real tool and part mass |
| Snagged cable | Loose routing | Tool or cable damage, hazard | Routed dress pack, strain relief |
| Hazardous tool treated as collaborative | Relying on force sensing for a blade or torch | Serious injury | Classify as non-collaborative, add guarding |
| Latency in tool signals | Slow bus or filtering | Delayed gripper reaction | Safety-rated wiring for safety signals, measure end-to-end latency |

### Commissioning Checklist

1. Confirm the tool mass, CoG, and inertia against measured values and the rated payload.
2. Enter payload and TCP, and confirm gravity compensation by hand-guiding the empty tool.
3. Verify gripper force, speed, and stroke settings and the fail-safe state on power and air loss.
4. Verify all safety-rated I/O wiring and e-stop and enabling-device function.
5. Configure safety planes, tool spheres or capsules, speed and force limits, and tool orientation limits.
6. Measure contact forces and pressures at each identified contact location.
7. Measure stopping time and distance with the actual tool and load.
8. Validate sensors and zones (SSM) with a test body and confirm detection at the specified minimum size.
9. Train operators on intended use, hand-guiding procedure, restart procedure, and tool-change procedure.
10. Document everything, and define when re-validation is required (tool change, speed change, layout change).

### Limitations of Cobots

- **Speed and cycle time**: PFL commonly restricts TCP speed. Cobots are often slower than caged industrial robots for the same task.
- **Payload and reach**: Lower payload-to-weight ratio than industrial robots, and payload includes the tool.
- **Accuracy and stiffness**: Compliance and torque-sensing structures can reduce absolute accuracy and stiffness compared with high-stiffness industrial arms.
- **Process hazards**: Cobot safety features do not address hazards from the process itself (heat, radiation, chemicals, projectiles).
- **Safety is application-specific**: Certification of the arm or of a gripper does not certify the integrated application.

### Conclusion

Collaborative robots combine inherently safer mechanical design, integrated sensing, and safety-rated control functions to allow shared workspaces. For end-effector and tooling engineers, the central lesson is that the tool is part of the safety system. Tool mass drives allowable speed and stopping distance. Tool geometry drives contact pressure and pinch hazards. Tool energy-failure behavior decides whether a power loss is safe. A collaborative application is only collaborative if the full robot-plus-tool-plus-workpiece combination has been assessed and validated.

**Related Topics**

- Power and Force Limiting validation and measurement devices
- Safety-rated sensing for Speed and Separation Monitoring (laser scanners, 3D cameras, radar)
- Force/torque sensing and compliance control at the end-effector
- Cobot-ready grippers and force-limited gripper design
- Vacuum gripper design and fail-safe vacuum circuits
- Quick-change and automatic tool-changer design
- ISO/TR 20218-1 end-effector safety requirements
- Hand-guiding devices and lead-through programming
- Collaborative welding, screwdriving, and finishing cells
- Mobile manipulators and tooling implications of moving bases
- Payload identification and gravity compensation calibration

**Next Steps**

- Perform a worked risk assessment for a sample pick-and-place cell with a specific gripper, including contact measurement points.
- Calculate payload, CoG, and inertia for a candidate tool stack and compare against vendor limits.
- Compare vendor-specific safety configuration workflows (tool spheres, safety planes, force limits).
- Study the current edition of ISO 10218 Parts 1 and 2 and any applicable national adoption.