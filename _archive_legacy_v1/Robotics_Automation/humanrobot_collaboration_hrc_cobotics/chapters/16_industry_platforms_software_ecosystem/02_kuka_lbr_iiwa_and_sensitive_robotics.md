## KUKA LBR iiwa and Sensitive Robotics


### Overview

The **KUKA LBR iiwa** (Leichtbauroboter, "lightweight robot", *intelligent industrial work assistant*) is a seven-axis lightweight collaborative manipulator built for human-robot collaboration (HRC) in industrial settings. It descends from research at the German Aerospace Center (DLR) on lightweight, torque-controlled arms, which was later commercialized by KUKA. The term **Sensitive Robotics** is KUKA's name for the capability set that makes the platform "sensitive": joint-level torque sensing, compliant control, contact detection, and force-limited operation that allow safe physical interaction with people and delicate processes.

The LBR iiwa is available in two payload classes, the **LBR iiwa 7 R800** and the **LBR iiwa 14 R820**, with the number giving the rated payload in kilograms and the R-value the approximate reach in millimeters. A **Medical** variant (LBR Med) exists for certified medical-device integration. Specifications below are approximate and should be verified against the current manufacturer datasheet.

**Key Points**

- Seven degrees of freedom (a **redundant** kinematic chain) give elbow-null-space flexibility and better obstacle avoidance and reachability than six-axis arms.
- **Joint torque sensors in every axis** (in addition to motor encoders) enable force and contact sensing without an external force-torque sensor.
- Control is programmed through **KUKA Sunrise.OS**, **Sunrise Workbench**, and a Java-based API, with the **Fast Robot Interface (FRI)** for real-time external control.
- Safety-rated monitoring and collaboration-oriented features support power and force limiting (PFL) applications, though a full application still requires its own risk assessment.

---

### Platform Specifications (Approximate)

| Parameter | LBR iiwa 7 R800 | LBR iiwa 14 R820 |
| --- | --- | --- |
| Axes | 7 | 7 |
| Rated payload | ~7 kg | ~14 kg |
| Reach | ~800 mm | ~820 mm |
| Repeatability | ~±0.1 mm | ~±0.15 mm |
| Sensing | Torque sensor in each joint | Torque sensor in each joint |
| Controller | KUKA Sunrise Cabinet | KUKA Sunrise Cabinet |
| Mounting | Floor, ceiling, wall | Floor, ceiling, wall |

Exact values, protection ratings, and payload-versus-reach curves vary by variant and revision. **[Unverified]** for the precise figures above; consult the current datasheet.

---

### Sensitive Robotics: Core Concepts

#### Joint Torque Sensing

Each joint combines a motor-side position encoder with a **link-side torque sensor** (and dual position sensing in the joint, depending on design). This allows the controller to estimate the external torque acting on each joint:

$$\boldsymbol{\tau}_{\text{ext}} = \boldsymbol{\tau}_{\text{meas}} - \left( M(\mathbf{q})\ddot{\mathbf{q}} + C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + \mathbf{g}(\mathbf{q}) + \boldsymbol{\tau}_{\text{friction}} \right)$$

where $M(\mathbf{q})$ is the inertia matrix, $C(\mathbf{q},\dot{\mathbf{q}})$ the Coriolis and centrifugal matrix, $\mathbf{g}(\mathbf{q})$ gravity torque, and $\boldsymbol{\tau}_{\text{friction}}$ friction. Accuracy depends on the dynamic model, including correct **tool load data**.

The Cartesian external wrench at the flange is then estimated via the Jacobian:

$$\mathbf{F}_{\text{ext}} = \left(J^{T}(\mathbf{q})\right)^{\dagger}\boldsymbol{\tau}_{\text{ext}}$$

where $J(\mathbf{q})$ is the manipulator Jacobian and $(\cdot)^{\dagger}$ denotes the pseudo-inverse.

#### Impedance Control

The signature compliant behavior is **Cartesian impedance control**, in which the end effector behaves like a programmable spring-damper system around a desired pose:

$$\mathbf{F}_{\text{cmd}} = K\,(\mathbf{x}_d - \mathbf{x}) + D\,(\dot{\mathbf{x}}_d - \dot{\mathbf{x}}) + \mathbf{F}_{\text{ff}}$$

where $K$ is the stiffness matrix, $D$ the damping matrix, $\mathbf{x}_d$ and $\mathbf{x}$ the desired and actual poses, and $\mathbf{F}_{\text{ff}}$ a feedforward force term. Low stiffness makes the arm yield to contact, and high stiffness approaches position control. The joint-level equivalent is:

$$\boldsymbol{\tau}_{\text{cmd}} = K_j(\mathbf{q}_d - \mathbf{q}) + D_j(\dot{\mathbf{q}}_d - \dot{\mathbf{q}}) + \mathbf{g}(\mathbf{q}) + \boldsymbol{\tau}_{\text{ff}}$$

#### Redundancy and Null-Space Motion

With 7 DOF and a 6-DOF task, there is one degree of redundancy. The joint velocity solution is:

$$\dot{\mathbf{q}} = J^{\dagger}\dot{\mathbf{x}} + \left(I - J^{\dagger}J\right)\dot{\mathbf{q}}_0$$

The second term moves the arm in the **null space**, changing the elbow configuration without altering the end-effector pose. This helps avoid obstacles, joint limits, and singularities, and lets an operator push the elbow aside during physical interaction.

---

### Sensitive Robotics Feature Set

| Capability | Description | Typical Use |
| --- | --- | --- |
| Collision detection | Detects contact from torque deviation and reacts (stop or compliance) | Safe workspace sharing |
| Contact and force monitoring | Configurable force and torque thresholds | Process monitoring, part verification |
| Hand guiding | Operator physically moves the arm, often with a handle or button | Teaching, path recording |
| Cartesian and joint impedance | Programmable compliance | Assembly, polishing, insertion |
| Force and torque control | Applies a target contact force | Grinding, pressing, surface finishing |
| Path-related force control | Modulates force along a trajectory | Surface treatment |
| Safety-rated monitoring | Safe velocity, safe zone, and safe force monitoring functions | Collaborative operation |
| Compliant stop reactions | Controlled reaction after a detected contact | Reducing clamping hazard |

Available features depend on the Sunrise.OS version and installed option packages, so verify against the release notes for a given system.

---

### Software Ecosystem

#### Sunrise.OS and Sunrise Workbench

**Sunrise.OS** is the operating system running on the Sunrise Cabinet controller. **Sunrise Workbench** is the Eclipse-based development environment used to configure stations, define safety settings, and write and deploy applications in **Java**.

Typical project artifacts include:

- **Station configuration**: robot type, tool, media flange, I/O, and network settings.
- **Safety configuration**: safety-rated limits, monitoring zones, and stop reactions.
- **Application code**: Java classes extending robot application base classes.
- **Tool and workpiece data**: mass, center of mass, and inertia for accurate dynamics.

#### Programming Layers

```mermaid
flowchart TB
    A[Application Layer<br/>Java robot application] --> B[Sunrise API<br/>Motion, control modes, IO, safety-aware commands]
    B --> C[Sunrise.OS Real-Time Controller]
    C --> D[Joint Controllers and Torque Sensing]
    E[External PC / ROS / Research Code] -- FRI over UDP --> C
    F[PLC / Fieldbus] -- PROFINET / EtherCAT / EtherNet-IP --> C
    G[Safety Controller<br/>Safe monitoring and stop reactions] --> C
```

#### Java API Example

The following sketch shows an impedance-controlled motion using the Sunrise Java API. Class and method names follow the commonly documented API pattern, but details vary by Sunrise.OS version, so verify against the installed API documentation.

**Example**

```java
package application;

import com.kuka.roboticsAPI.applicationModel.RoboticsAPIApplication;
import com.kuka.roboticsAPI.deviceModel.LBR;
import com.kuka.roboticsAPI.motionModel.controlModeModel.CartesianImpedanceControlMode;
import static com.kuka.roboticsAPI.motionModel.BasicMotions.*;

import javax.inject.Inject;

public class ImpedanceInsertion extends RoboticsAPIApplication {

    @Inject
    private LBR lbr;

    @Override
    public void initialize() {
        // Tool and load data must be configured for accurate dynamics
    }

    @Override
    public void run() {
        // Move to an approach position with position control
        lbr.move(ptpHome());

        // Configure Cartesian impedance
        CartesianImpedanceControlMode impedance = new CartesianImpedanceControlMode();
        impedance.parametrize(com.kuka.roboticsAPI.geometricModel.CartDOF.X,
                              com.kuka.roboticsAPI.geometricModel.CartDOF.Y)
                 .setStiffness(2000.0);   // N/m in the tool X and Y directions
        impedance.parametrize(com.kuka.roboticsAPI.geometricModel.CartDOF.Z)
                 .setStiffness(500.0);    // softer in Z for insertion
        impedance.parametrize(com.kuka.roboticsAPI.geometricModel.CartDOF.ROT)
                 .setStiffness(200.0);    // Nm/rad
        impedance.setNullSpaceStiffness(100.0);

        // Execute a compliant motion (frame and target are illustrative)
        // lbr.move(lin(targetFrame).setMode(impedance));
    }
}
```

**Output**

```plaintext
The arm moves to home under position control, then approaches the target with the
configured stiffness. Under contact in Z, it yields according to the programmed
spring behavior instead of applying full position-control force. (Behavior depends on
safety configuration, load data, and Sunrise.OS version.)
```

#### Fast Robot Interface (FRI)

**FRI** streams robot state to an external computer and accepts commands in a real-time loop over UDP. It is widely used in research for external controllers.

Common client command modes include:

- **Position**: send joint position commands.
- **Wrench**: superimpose Cartesian force and torque commands.
- **Torque**: send additive joint torque commands (typically superimposed on a gravity-compensating base control).

The loop period is configurable, commonly in the low-millisecond range (often quoted between about 1 ms and a few ms), and timing quality depends on the network and the external system's real-time behavior. FRI requires a corresponding software option on the controller. **[Unverified]** for the precise minimum cycle times, which vary with version and configuration.

#### Other Integration Options

| Interface | Purpose |
| --- | --- |
| **ROS / ROS 2 drivers** | Community and vendor-supported drivers (e.g., `iiwa_stack`, `lbr_fri_ros2_stack`) bridge Sunrise with ROS; maintenance status and ROS distribution support vary |
| **Fieldbus (PROFINET, EtherCAT, EtherNet/IP)** | Integration with PLCs and I/O |
| **Smart Servo / Direct Servo** | Real-time motion streaming from within Sunrise applications |
| **Robotics API / OPC UA options** | Higher-level integration in some configurations |

---

### Safety Configuration for Collaboration

Safety is configured in Sunrise Workbench and enforced by the safety controller.

- **Safety-rated monitoring**: axis-specific and Cartesian velocity limits, workspace and protected-zone monitoring, and tool orientation monitoring.
- **Safe stop reactions**: configurable stop behavior when a limit is violated or an E-stop is triggered.
- **Collision reaction**: a torque-deviation-based reaction that can stop or make the arm compliant.
- **Enabling and safety peripherals**: enabling switch on the smartPAD, external E-stop, and safety inputs and outputs.

**Key Points**

- The robot's collaboration capability is **necessary but not sufficient** for a safe application. Tooling, workpieces, sharp edges, pinch points, and payload hazards can make an application non-collaborative regardless of the arm's force-limiting.
- The application-level **risk assessment** is mandatory, and force and pressure limits for contact with humans are commonly evaluated against body-region thresholds (e.g., guidance in ISO/TS 15066) using measured contact data.
- A tool that is sharp, heavy, or hot generally requires additional safeguarding or a change from a collaborative to a separated mode.

---

### Application Patterns

#### 1. Hand Guiding and Teaching

The operator grasps the arm or handle, and the arm follows in gravity-compensated, low-stiffness mode. Poses are recorded through the smartPAD or code and replayed under position control.

#### 2. Force-Controlled Assembly and Insertion

Compliance absorbs positional error during peg-in-hole and connector insertion. A common strategy is:

1. Approach under position control.
2. Switch to impedance with low lateral stiffness.
3. Monitor the contact force in the insertion direction.
4. Detect completion by force signature or displacement.

#### 3. Surface Finishing

Force control maintains a constant contact force along the surface (grinding, polishing, deburring), making the process less sensitive to part variation.

#### 4. Human-Robot Handover

Torque sensing detects when a person grips a transferred object, which can trigger release. Threshold tuning matters to avoid premature release or failure to release.

#### 5. Machine Tending and Inspection

The arm interacts with fixtures and equipment while sharing space with operators, using collision reaction and zone monitoring.

#### 6. Research and Teleoperation

Compliant control and torque-level access via FRI support learning-from-demonstration, bilateral teleoperation, and haptic research.

---

### Comparison With Other Collaborative Platforms

| Aspect | KUKA LBR iiwa | Typical 6-axis Cobot |
| --- | --- | --- |
| Degrees of freedom | 7 (redundant) | 6 |
| Torque sensing | Sensor in every joint | Varies (current-based estimation or joint sensors) |
| Compliance | Programmable Cartesian and joint impedance | Varies by vendor |
| Programming | Java (Sunrise), FRI for real-time external | Vendor-specific (script, teach pendant, URCaps, etc.) |
| Positioning | Precision and research-grade sensitivity | Often emphasis on ease of deployment and cost |
| Ecosystem | KUKA Sunrise, ROS community drivers | Vendor ecosystems and app stores |

Such comparisons are general and model-dependent, so verify against current product lines. **[Unverified]** for any specific claim about competing products' sensing architecture.

---

### Commissioning and Best Practices

1. **Define tool and load data accurately** (mass, center of mass, inertia). Inaccurate data degrades gravity compensation, contact detection, and force estimates.
2. **Calibrate the tool center point (TCP)** and workpiece frames.
3. **Set conservative safety limits first**, then relax them only as risk assessment permits.
4. **Validate contact behavior** by measurement rather than relying on nominal specifications.
5. **Tune impedance gradually**: low stiffness can drift under disturbance, and high stiffness increases contact force.
6. **Handle singularities and joint limits** using null-space motion.
7. **Version-lock software**: keep Sunrise.OS, option packages, and external drivers consistent, and re-validate after updates.
8. **Plan the real-time link**: for FRI, use a dedicated network segment and a real-time-capable host where possible.

---

### Common Pitfalls

- Assuming a collaborative arm makes the whole **application** collaborative.
- Entering incorrect or omitted tool load data, causing false collision triggers or missed contacts.
- Setting impedance stiffness too high near contact, negating compliance.
- Running FRI over a congested or non-deterministic network, causing jitter and dropped cycles.
- Ignoring **null-space drift** during long compliant tasks.
- Mixing incompatible ROS driver and Sunrise.OS versions.
- Treating collision detection as a substitute for **safety-rated** protective functions.
- Not re-running risk assessment after changing a tool or process.

---

### Conclusion

The KUKA LBR iiwa embodies the **Sensitive Robotics** approach: a redundant seven-axis arm with joint torque sensing, programmable impedance, and safety-rated monitoring that enable close physical collaboration and force-sensitive processes. Its software ecosystem, centered on Sunrise.OS, Sunrise Workbench, the Java API, and the Fast Robot Interface, serves both industrial deployment and research. Effective use depends on accurate load and tool data, carefully tuned compliance, a properly configured safety system, and a complete application-level risk assessment, since the arm's sensitivity supports safe HRC but does not by itself guarantee it.

---

**Related Topics**

- Impedance and Admittance Control Fundamentals
- Redundant Manipulator Kinematics and Null-Space Control
- KUKA Sunrise.OS Safety Configuration in Depth
- Fast Robot Interface (FRI) Client Development
- ROS 2 Integration for Torque-Controlled Manipulators
- Force Control for Assembly and Surface Finishing
- Hand Guiding and Programming by Demonstration
- Power and Force Limiting and ISO/TS 15066 Contact Evaluation
- Comparison of Cobot Platforms (Universal Robots, Franka Emika, FANUC CRX, ABB GoFa)
- Human-Robot Handover Strategies