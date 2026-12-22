## Compliance Devices and Collision Protection


### Overview

**Compliance devices** are mechanical (and sometimes active) elements placed between the robot flange and the end effector, or within the end effector itself, that allow controlled relative motion between tool and workpiece. **Collision protection devices** are a related class of elements that detect or absorb unintended contact and stop the robot before the tool, workpiece, or robot is damaged.

Both address the same underlying reality: a robot's positioning accuracy, fixture tolerances, part variation, and tool wear mean that the commanded tool pose never matches the true required pose exactly. Compliance absorbs the **small, expected mismatch** (for example, a peg slightly misaligned with a hole). Collision protection handles the **large, unexpected mismatch** (for example, a fixture left in the path).

**Key Points**

- Compliance converts a position error into a bounded contact force, so assembly can succeed despite misalignment.
- Collision protection limits the energy transferred into the tool and robot during a crash and signals the controller to stop.
- The two are distinct functions. A compliance device is designed to operate continuously within a small deflection range; a collision protector is designed to remain rigid under normal loads, then release or deflect abruptly above a threshold.
- Passive devices are simple and fast but fixed in behavior. Active (controlled) compliance is programmable but depends on sensing, control bandwidth, and software.
- Selection depends on misalignment magnitude, process forces, payload and moment loads, repeatability needs, cycle time, and safety requirements.

### Why Compliance Is Needed

| Source of Error | Typical Effect |
| --- | --- |
| Robot absolute accuracy and repeatability limits | Tool pose differs from commanded pose |
| Fixture and pallet position tolerance | Part location differs from taught position |
| Part-to-part dimensional variation | Features do not line up exactly with nominal |
| Thermal drift and wear | Slow change in tool and part geometry |
| Tool center point (TCP) calibration error | Systematic offset in tool pose |
| Dynamic deflection of arm and tool | Pose error under acceleration or process load |

Without compliance, a rigid robot attempting a tight-clearance insertion or a surface-contact process tends to generate very large contact forces, since a small positional error multiplies through the stiffness of the robot, tool, and part.

#### Stiffness and Contact Force

For a contact with equivalent stiffness $k$ and a position error $\delta$, the resulting force is approximately:

$$F = k\,\delta$$

A rigid industrial robot with a tool and part can have an effective contact stiffness on the order of tens of N/µm to hundreds of N/µm in some configurations [Inference: actual values vary strongly by robot, pose, and tooling]. A 0.2 mm error would then yield forces in the thousands of newtons, far above what delicate parts tolerate. Adding a compliance element with stiffness $k_c$ in series gives a combined stiffness:

$$\frac{1}{k_{eq}} = \frac{1}{k_{robot}} + \frac{1}{k_{c}}$$

so $k_{eq} \approx k_c$ when $k_c \ll k_{robot}$. The compliance device effectively sets the contact stiffness.

**Example:** with $k_c = 5\ \text{N/mm}$ and an error $\delta = 0.5\ \text{mm}$:

$$F \approx 5 \times 0.5 = 2.5\ \text{N}$$

This is far gentler than the contact force a rigid system would generate for the same error.

### Taxonomy of Compliance

```mermaid
flowchart TD
    A[Compliance Approaches] --> B[Passive Compliance]
    A --> C[Active Compliance]
    A --> D[Hybrid]
    B --> B1[Remote Center Compliance - RCC]
    B --> B2[Elastomer / Spring Float Units]
    B --> B3[Pneumatic Float / Constant-Force Units]
    B --> B4[Compliant Fingers and Soft Pads]
    C --> C1[Impedance / Admittance Control]
    C --> C2[Hybrid Force/Position Control]
    C --> C3[Force-Torque Guided Search]
    C --> C4[Series Elastic Actuators]
    D --> D1[Passive Float + Force Sensing]
    D --> D2[Variable Stiffness Actuators]
```

### Passive Compliance Devices

#### Remote Center Compliance (RCC)

An **RCC device** is a passive mechanism (typically a set of elastomeric shear pads or flexure elements arranged in parallel or via linkage) designed so that lateral forces and angular moments applied at the tool tip produce motion about a point (the **remote center**) located near the tool tip, rather than at the device itself.

**Principle:** a peg entering a chamfered hole contacts the chamfer, producing a lateral force. In a poorly designed compliant mount, that force would also tilt the peg (wedging or jamming). An RCC decouples lateral translation from rotation, so the peg translates toward the hole axis without tilting.

**Characteristics:**

- Decoupled lateral and angular stiffness, with the center of compliance placed near the insertion tip.
- Passive, requires no power or control, and responds at mechanical speed.
- Fixed behavior: the compliance center and stiffness are set at design time and may need adjustment (shim or different elastomer set) for different parts.
- Works best for **peg-in-hole and similar insertion tasks** with small misalignment (typically fractions of a millimeter to a few millimeters, depending on device size).

**Insertion jamming conditions.** For a rigid peg of diameter $d$ inserted a depth $l$ into a hole with friction coefficient $\mu$, the classical analysis (Whitney) shows two failure modes: **wedging** (peg contacts two points on opposite sides, with forces opposing each other) and **jamming** (peg tilts and binds). A commonly cited approximate criterion for avoiding jamming in rigid-peg insertion is that the insertion depth-to-diameter ratio must satisfy:

$$\frac{l}{d} < \frac{1}{2\mu}$$

[Inference: this is an idealized planar criterion that assumes specific contact geometry and compliance center placement; real behavior varies with chamfers, clearance, and tolerances.] Chamfers, correct compliance center location, and low friction widen the success region.

#### Elastomer and Spring Float Units

Simpler than RCC, these devices permit **XY float** (and sometimes rotation about Z) with a **centering force** that returns the tool to nominal when unloaded.

- **Elastomer-based:** compact, inexpensive, with damping. Stiffness is determined by the elastomer hardness and geometry; elastomers creep and age.
- **Spring-based:** higher accuracy of return to center, adjustable stiffness through spring selection.
- **Lockable float:** many devices include a pneumatic lock that rigidly fixes the float during high-speed transport and releases it only during the insertion phase, preserving positioning accuracy where it is needed.

#### Pneumatic Float and Constant-Force Devices

A **constant-force (axial compliance) device** uses a pneumatic cylinder or regulator to maintain a nearly constant contact force along the tool axis over a range of stroke.

**Typical uses:**

- Deburring, sanding, and polishing (maintaining uniform pressure on surfaces of variable geometry).
- Screwdriving and press-fitting (axial compliance and thrust force control).
- Surface-contact inspection or probing.

The force is set by regulated pressure $P$ acting on the piston area $A$:

$$F = P\,A - F_{friction} - F_{weight}$$

where the weight term depends on the tool orientation (gravity can add or subtract). Because pressure-regulator response and cylinder friction limit bandwidth, constant-force devices work best on slowly varying surfaces. Some versions use proportional regulators for adjustable force during the cycle.

**Example:** a 40 mm bore cylinder at 3 bar gauge pressure (0.3 MPa):

$$A = \frac{\pi (0.040)^2}{4} = 1.257\times10^{-3}\ \text{m}^2, \qquad F = 0.3\times10^{6} \times 1.257\times10^{-3} \approx 377\ \text{N}$$

Friction in the cylinder reduces the effective force, and a real design would use a low-friction cylinder when force accuracy matters.

#### Compliant Fingers, Pads, and Gripper Float

- **Floating jaws and self-centering fingers** allow the gripper to self-align on the part rather than forcing it into the gripper's frame.
- **Soft or compliant finger pads** deform around the part, increasing contact area and tolerating misalignment.
- **Flexure-based (compliant mechanism) fingers** provide repeatable, friction-free motion without wear.

#### Comparison of Passive Devices

| Device | Compliance Type | Strengths | Limitations |
| --- | --- | --- | --- |
| RCC | Decoupled lateral and angular about a remote center | Excellent for insertion; passive and fast | Fixed center; part-specific tuning |
| Elastomer float | XY and rotational | Low cost, compact, damping | Creep, hysteresis, limited accuracy |
| Spring float with lock | XY float with centering and lockable state | Accurate return, switchable rigidity | More complex; needs air for lock |
| Pneumatic constant-force | Axial, adjustable force | Uniform contact pressure | Limited bandwidth, friction effects |
| Compliant fingers/pads | Local to the grasp | Adapts to part shape | Reduced position precision of the part in the grip |

### Active Compliance

Active compliance uses **sensing and control** instead of (or in addition to) mechanical flexibility to make the robot behave as if compliant.

#### Force/Torque Sensing

A wrist-mounted 6-axis force/torque (F/T) sensor measures the wrench between the robot and tool. Alternatives include joint torque sensors (as in many collaborative robots), motor-current-based estimation, and tactile sensors on the tool.

#### Impedance Control

Impedance control regulates the dynamic relationship between motion error and contact force, emulating a virtual mass-spring-damper:

$$F = M_d(\ddot{x} - \ddot{x}_d) + D_d(\dot{x} - \dot{x}_d) + K_d(x - x_d)$$

where $M_d$, $D_d$, $K_d$ are the desired inertia, damping, and stiffness matrices. Lowering $K_d$ makes the robot yield more to contact; raising it improves positioning accuracy.

#### Admittance Control

Admittance control measures force and commands motion in response. The robot moves in the direction of the applied force with a velocity (or position) given by:

$$M_d\ddot{x} + D_d\dot{x} + K_d (x - x_d) = F_{ext}$$

solved for $x$ and sent to the robot's position controller. It suits position-controlled industrial robots, which typically cannot execute torque commands directly, but it can become unstable against stiff environments if the control loop delay and sensor noise are not accounted for.

#### Hybrid Force/Position Control

Task space is split into directions controlled by force and directions controlled by position, using a **selection matrix** $S$:

$$\tau \text{ or } u = S\,u_{force} + (I - S)\,u_{position}$$

For example, in a surface-polishing task: force control along the surface normal (maintain contact pressure) and position control along the tangent directions (follow the path).

#### Force-Guided Search for Assembly

When position error exceeds passive compliance range, controllers use search strategies:

| Strategy | Description |
| --- | --- |
| **Spiral search** | Tool moves in an expanding spiral while applying light axial force until the hole is found (detected by axial position drop or force change) |
| **Raster search** | Back-and-forth scan across the expected region |
| **Tilt-and-rock** | Small angular motion to engage chamfers |
| **Wiggle/vibration insertion** | Superimposed oscillation reduces friction and aids alignment |
| **Learned policies** | Reinforcement or imitation learning for force-based insertion [Inference: performance depends on the training setup and transfer to the target hardware] |

```mermaid
flowchart TD
    A[Approach to Pre-Insertion Pose] --> B[Move Down Until Contact Force Threshold]
    B --> C{Axial Position Dropped Below Hole Entry Depth?}
    C -- Yes --> D[Insert With Force Limit and Compliance]
    C -- No --> E[Spiral Search Step]
    E --> F{Search Radius Exceeded?}
    F -- No --> C
    F -- Yes --> G[Abort: Report Failure / Retry]
    D --> H{Insertion Depth Reached and Force OK?}
    H -- Yes --> I[Success: Release and Retract]
    H -- No --> J{Force Above Limit?}
    J -- Yes --> G
    J -- No --> D
```

#### Pseudocode Example: Spiral Search Insertion

```python
# Illustrative force-guided peg-in-hole with spiral search.
# Names are generic; thresholds and gains must be tuned for the specific system.

import math

def spiral_insert(robot, ft, hole_pose, cfg):
    robot.move_to(hole_pose.pre_insert)
    robot.set_compliance(stiffness_xy=cfg.k_xy, stiffness_z=cfg.k_z)

    # Establish light contact along -Z.
    robot.move_until_force(axis="z", force_n=cfg.contact_force, max_dist_mm=cfg.approach_mm)

    r = 0.0
    theta = 0.0
    step_r = cfg.spiral_pitch_mm / (2 * math.pi)

    while r <= cfg.search_radius_mm:
        # Command a small spiral offset in XY while holding axial force.
        dx = r * math.cos(theta)
        dy = r * math.sin(theta)
        robot.move_relative_xy(hole_pose.xy_nominal, dx, dy,
                               hold_axial_force_n=cfg.contact_force)

        if robot.z_position_mm() < hole_pose.entry_depth_mm - cfg.entry_detect_mm:
            return insert_with_limits(robot, ft, hole_pose, cfg)

        theta += cfg.angle_step_rad
        r += step_r * cfg.angle_step_rad

        if ft.force_magnitude() > cfg.max_force_n:
            robot.retract(cfg.retract_mm)
            raise InsertionError("Force limit exceeded during search")

    raise InsertionError("Hole not found within search radius")
```

#### Series Elastic and Variable-Stiffness Actuation

- **Series Elastic Actuators (SEAs)** place a spring between the motor and the load. Measuring spring deflection gives torque, and the spring filters impact loads.
- **Variable stiffness actuators (VSAs)** adjust mechanical stiffness during operation, trading off precision (stiff) against safety and compliance (soft).
- These are most common in collaborative robots, legged robots, and dexterous hands rather than as standalone tool-mounted devices.

#### Passive vs. Active Compliance Comparison

| Aspect | Passive | Active |
| --- | --- | --- |
| Response speed | Mechanical (very fast) | Limited by sensor and control loop rate |
| Reconfigurability | Fixed unless adjustable | Programmable per task |
| Cost and complexity | Low | Higher (sensor, controller, tuning) |
| Reliability | High, no software dependency | Depends on sensing and software |
| Stability concerns | Inherently stable | Possible instability in stiff contact |
| Best for | Repetitive tight-clearance insertion, surface following | Variable tasks, force-controlled processes, adaptive search |

### Collision Protection Devices

#### Purpose

A collision protector (also called a **crash protection device**, **breakaway**, **overload protector**, or **safety clutch**) sits between flange and tool, rigidly holds the tool during normal operation, and **deflects, retracts, or releases** when an external force or moment exceeds a set threshold, while signaling the robot controller to stop.

#### Operating Principle

A typical device uses a **spring- or pneumatically-preloaded mechanism** (for example, balls seated in detents, or a piston held against a seat) that keeps the tool locked until the applied load exceeds the preload. When the threshold is exceeded, the mechanism displaces and a **sensor switch** (a normally closed or normally open contact, proximity sensor, or pneumatic pressure change) opens or changes state, which the robot's safety circuit uses to trigger an emergency stop or protective stop.

The trip threshold under a pure axial load is set by the preload:

$$F_{trip} \approx F_{preload}$$

For lateral or moment loads, the threshold depends on the geometry:

$$M_{trip} \approx F_{trip,lat} \cdot L$$

where $L$ is the lever arm from the tool contact point to the device pivot. Because the tool length changes the moment at the device, **the effective sensitivity to side impacts increases with tool length**, and the trip setting should be adjusted for the specific tool.

#### Types of Collision Protectors

| Type | Mechanism | Reset | Notes |
| --- | --- | --- | --- |
| **Spring-loaded (mechanical)** | Springs and balls/detents hold alignment | Auto-return after reset, or manual re-seat | Common in welding torch mounts; threshold adjusted by spring preload |
| **Pneumatic** | Air pressure sets the trip threshold | Re-pressurize to reset | Easily adjustable by regulator; needs an air supply; threshold changes with pressure |
| **Breakaway with shear pin** | Pin or break element fractures at the set load | Replace the pin | Simple, predictable, but one-shot |
| **Magnetic breakaway** | Magnetic coupling separates under overload | Re-attach the tool | Quick re-seating and simple; threshold less adjustable |
| **Electronic / active (sensor-based)** | F/T sensor, current monitoring, or capacitive skin | Software reset | Fast detection with programmable thresholds; needs correct tuning |
| **Collaborative-robot built-in detection** | Joint torque or current monitoring | Software reset | No extra hardware, with limits determined by the robot's detection accuracy |

#### Multi-Axis Protection

Collisions can occur in any direction, so a good protector provides protection for:

- **Axial (Z) compression** (tool pushed back into the flange).
- **Lateral (X/Y) shear and tilt** (side impacts).
- **Torsion (about Z)**, for example from a snagged torch cable.

Some devices provide protection in all axes; others need configuration for each, and some provide only a subset, so confirm the supported axes for the application.

#### Sensor Signal and Safety Circuit Integration

- The device output is wired into the **robot controller's external stop or safety input**, so that a trip causes a stop (and typically disables the process, such as the arc or the paint flow).
- Use **normally closed (NC)** circuits with a fail-safe design: a broken wire is read as a trip, so the failure is detected rather than silently disabling protection.
- For safety-rated applications, consider **dual-channel** wiring and a safety relay or safety PLC input, with the required performance level evaluated per applicable standards (see Safety and Standards).
- After a trip, the controller should require a deliberate recovery sequence (inspection, reseating, reset) before motion resumes.

```mermaid
sequenceDiagram
    participant T as Tool
    participant C as Collision Protector
    participant S as Safety Circuit
    participant R as Robot Controller
    T->>C: Impact load exceeds threshold
    C->>C: Mechanism displaces from seat
    C->>S: Opens NC contact (trip signal)
    S->>R: Protective stop input
    R->>R: Decelerates and stops, disables process
    Note over R: Operator inspects tool and reseats protector
    R->>R: Reset and resume
```

#### Setting the Trip Threshold

The threshold must satisfy two opposing constraints:

1. **Above the maximum normal operating load** (tool weight, acceleration inertia, process forces) so there are no nuisance trips.
2. **Below the damage limit** of the tool, workpiece, robot wrist, and flange.

$$F_{normal,max} \cdot S_{margin} < F_{trip} < F_{damage}$$

where $S_{margin}$ is a safety margin (commonly 1.5 to 2, [Inference]: depends on load variability). Inertial loads at the tool tip during robot acceleration are a common source of nuisance trips:

$$F_{inertial} = m_{tool}\,a$$

For a 6 kg tool at a peak acceleration of 10 m/s², $F_{inertial} = 60\ \text{N}$. A trip setting that is too close to this value will trigger unexpectedly during fast moves.

**Example:** a welding torch with $m_{tool} = 3\ \text{kg}$, peak acceleration $a = 8\ \text{m/s}^2$, so $F_{inertial} = 24\ \text{N}$. With a margin of 2, the minimum trip setting is about 48 N axial-equivalent (adjusted for the lateral lever arm, which increases moment at the device). The upper limit is the force that would damage the torch neck or fixture.

### Combining Compliance and Collision Protection

Many installations use both, in a deliberate order from the flange outward:

```mermaid
flowchart LR
    A[Robot Flange] --> B[Collision Protector]
    B --> C[Tool Changer Master/Tool Unit]
    C --> D[Compliance Device: RCC or Float Unit]
    D --> E[End Effector / Process Tool]
    E --> F[Workpiece]
```

**Placement guidance:**

- **Collision protector near the flange** protects the largest assembly (tool changer and tool) from the broadest range of impacts, but it adds mass and length (see the stack-up discussion below).
- **Compliance device near the tool** places the remote center (for RCC) close to the contact point.
- Some integrated tools combine both functions; others place the protector at the tool side, so only the tool itself is protected.

#### Stack-Up Penalties

Every added device increases:

- **Weight** (reducing available payload).
- **Distance from flange to TCP** (increasing moments and reducing stiffness).
- **Positioning error** from added tolerance and play.
- **Cost and maintenance** (more wear parts and sensors).

The payload budget becomes:

$$m_{tool,max} = m_{robot\ rated} - m_{protector} - m_{changer} - m_{compliance} - m_{workpiece}$$

and the robot manufacturer's load chart (mass and center-of-gravity offset) must be checked with the complete stack.

### Compliance in Specific Applications

| Application | Preferred Compliance Approach | Notes |
| --- | --- | --- |
| **Peg-in-hole / assembly** | RCC, XY float with lock, or force-guided search | Chamfers and lead-in features greatly improve success |
| **Screwdriving** | Axial compliance (spring or pneumatic) with a small radial float | Prevents cross-threading and over-pressing |
| **Deburring / sanding / polishing** | Constant-force (pneumatic) device, radial compliance for spindles | Maintains uniform contact pressure; large stroke needed |
| **Welding torches** | Breakaway collision protector, with optional seam tracking | Torch cable and neck are exposed to collisions |
| **Machine tending** | Floating gripper jaws, lockable float, collision sensors | Handles pallet and chuck misalignment |
| **Palletizing and depalletizing** | Compliant vacuum cups, collision sensors | Handles box shifts and uneven stacks |
| **Press-fit and bearing installation** | Force/displacement monitoring with a compliant mount | Monitor force curve to detect defects |
| **Cobot applications** | Built-in force limiting and compliant grippers | Collision detection may be part of the robot's safety function |

### Design and Selection Procedure

1. **Characterize the error budget:** combine robot repeatability, fixture tolerance, part variation, and TCP error (root-sum-square for independent random errors; add systematic errors directly).



   $$\delta_{total} \approx \sqrt{\delta_{robot}^2 + \delta_{fixture}^2 + \delta_{part}^2 + \delta_{tcp}^2}$$
2. **Decide the strategy:** if $\delta_{total}$ is within the capture range of a passive device, use passive compliance; if it exceeds that range or the task varies, add active or search strategies.
3. **Define process loads:** axial thrust, side loads, torque, and the required position stiffness during the process phase.
4. **Size the device** for payload, moment, and torque, with a safety factor, and verify the **stiffness** is low enough for the misalignment but high enough for the process.
5. **Place the remote center (for RCC)** at or near the contact point of the insertion feature.
6. **Select the collision protector** based on tool mass, length, expected collision direction, and trip threshold range.
7. **Specify signaling:** NC contact or sensor type, wiring into the safety circuit, and performance level.
8. **Check the stack-up:** weight, length, and wrist load limits for the complete assembly.
9. **Define recovery procedures:** how to reset after a trip, and how to confirm the tool is correctly seated and the TCP is intact.
10. **Validate** with tolerance-stack tests, deliberate-collision tests (at reduced speed in a controlled setup), and repeated-cycle testing.

### Calibration, Testing, and Maintenance

- **TCP re-verification after any trip or collision.** A deflected torch or a displaced tool may no longer match the taught TCP.
- **Threshold testing:** periodically verify trip force with a calibrated force gauge, because springs, elastomers, and seals age.
- **Lock/unlock function tests** for lockable float units (check air supply and seals).
- **Elastomer inspection:** look for cracks, set (permanent deformation), and loss of centering.
- **Sensor and wiring checks:** verify NC circuits, connector integrity, and controller response to a trip signal.
- **Cleanliness:** debris, spatter, and coolant degrade sliding and sealing surfaces.
- **Cycle counting** to schedule preventive replacement.

### Common Failure Modes and Mitigations

| Failure | Likely Cause | Mitigation |
| --- | --- | --- |
| Nuisance trips | Threshold too low, high inertial loads, long tool lever arm | Raise the threshold within safe limits, reduce acceleration, shorten the tool |
| No trip on collision | Threshold too high, sensor failure, wiring fault | Lower the threshold, use NC fail-safe wiring, test regularly |
| Tool drifts from taught position after a bump | Protector not fully reseated, deformed tool | Reseat per procedure, re-verify TCP |
| Insertion jams despite compliance | Wrong remote center location, insufficient chamfer, excessive friction | Adjust RCC, add chamfers, reduce friction, add search strategy |
| Positioning error during transport | Float not locked, soft elastomer, sag | Use lockable float, stiffer elements, shorter stack |
| Oscillation in active compliance | Control gain too high, sensor noise, delay | Reduce gain, filter signals, add damping, check loop timing |
| Elastomer creep or hardening | Aging, temperature, chemicals | Replace on schedule, choose compatible material |
| Air leak or pressure drift (pneumatic devices) | Worn seals, contamination | Replace seals, filter air, monitor pressure |
| Repeated collisions | Programming errors, unmodeled obstacles | Offline simulation, collision checks, improved fixturing |

### Safety and Standards

- **Robot safety:** ISO 10218-1/-2 for industrial robots and ISO/TS 15066 for collaborative operation (verify current editions). Collision detection and force limiting in collaborative robots must be assessed against the body-region force and pressure limits provided in the collaborative-operation guidance.
- **Safety-related control:** ISO 13849-1 or IEC 62061 apply when a collision protector's signal is used as part of a safety function. The required performance level depends on the risk assessment, and an ordinary protection switch may not meet it by default.
- **Protection of equipment versus protection of people:** many collision protectors are designed to **protect the tool and workpiece**, not people. Do not rely on a tool-mounted breakaway device as a personnel-safety measure unless it is specifically rated and assessed for that role.
- **Stored energy:** pneumatic and spring devices can release stored energy suddenly on trip or reset, which can pinch fingers or move the tool.
- **Active compliance caution:** software-based compliance depends on correct sensor data; sensor failure or incorrect configuration could lead to unintended high forces, so use monitoring, force limits, and safe-state behavior.
- **Behavior disclaimer:** thresholds, stiffness values, response times, and failure behavior vary by product, configuration, and installation, and must be validated in the actual application and risk assessment.

### Example Application Scenarios

**Example 1: Peg-in-hole assembly with an RCC**

A robot inserts a bearing shaft into a housing with a 0.05 mm clearance and a lead-in chamfer. An RCC device with the remote center placed near the shaft tip absorbs about ±1 mm of lateral error and a few degrees of tilt without jamming, and the cycle remains faster than force-search methods.

**Example 2: Robotic deburring with constant-force compliance**

A pneumatic constant-force unit holds a deburring spindle against a cast edge at a regulated force while the robot follows an imprecise path. Contact pressure stays near-constant even as casting geometry varies, which gives uniform material removal.

**Example 3: Welding torch with breakaway protection**

A spring-loaded collision protector on a welding torch trips when the torch strikes a clamp. The NC signal stops the arc and the robot, the operator reseats the torch, and a TCP verification routine confirms the wire tip location before production resumes.

**Example 4: Force-controlled assembly on a collaborative robot**

A cobot with joint-torque sensing inserts a connector using admittance control, spiral search, and a force limit. Contact forces stay below configured limits, and a failure to insert within the search radius flags the part for manual inspection.

**Example 5: Machine tending with a lockable float gripper**

A gripper with a lockable XY float picks raw parts rigidly at high speed, then unlocks the float as it enters a chuck, allowing the part to self-center against the chuck jaws before clamping.

### Conclusion

Compliance devices and collision protection address different sides of the same problem: tolerating positional uncertainty. Compliance turns small mismatches into bounded forces so assembly and contact processes succeed, using passive mechanisms (RCC, float units, constant-force devices) for fast, simple, repetitive tasks and active methods (impedance, admittance, hybrid force control, search strategies) for variable or force-critical tasks. Collision protection limits damage and stops the system when a load exceeds a set threshold, and it must be integrated into the robot's stop circuit with fail-safe wiring, appropriate thresholds, and recovery procedures. Effective design accounts for the error budget, process loads, stack-up weight and length, and the safety classification of the protective function, and it relies on validation and periodic testing, since actual performance varies with the specific hardware and installation.

**Related Topics**

- Tool Center Point (TCP) Calibration and Re-verification
- Force/Torque Sensor Selection and Calibration
- Impedance, Admittance, and Hybrid Force/Position Control
- Peg-in-Hole Assembly Strategies and Learned Insertion Policies
- Tool Changers and Quick-Change Interfaces
- Collision Detection in Collaborative Robots
- Safety-Rated Monitoring and Performance Level Assessment
- Series Elastic and Variable Stiffness Actuators
- Process Tools for Welding, Deburring, and Screwing