## Franka Robotics and Research-Oriented Platforms


### Overview

**Franka Robotics** (formerly Franka Emika, based in Munich) produces the **Franka Emika Panda** (now marketed as **Franka Research 3**, FR3, in its current generation) and related products, a 7-degree-of-freedom torque-controlled collaborative arm designed as a research and development platform. Unlike cobots optimized for turnkey industrial deployment, research-oriented platforms prioritize **open low-level control interfaces**, **high-rate torque or joint-level access**, **accurate dynamics models**, and **integration with research middleware** such as ROS and ROS 2.

This reference covers the Franka platform in depth and surveys other research-oriented manipulators commonly used in academic and industrial R&D: the **KUKA LBR iiwa**, **Kinova Gen3**, **Universal Robots (via RTDE and ExternalControl)**, **UFactory xArm**, and the **ROS 2 ecosystem** that ties them together.

**Key Points**

- Research platforms expose **real-time control at the joint torque or joint position/velocity level**, which conventional industrial cobots often restrict.
- The Franka arm uses **joint torque sensors in every joint** and a **1 kHz real-time control loop** through the Franka Control Interface (FCI).
- Product names, model generations, and interface versions change over time. [Unverified] Verify the current product naming (Panda, FER, FR3, FP3), supported software versions, and licensing against Franka Robotics' current documentation.
- Specifications in this reference are representative and should be verified against current datasheets.

### Franka Platform Architecture

#### Product Family

| Product | Description |
| --- | --- |
| **Franka Emika Panda / Franka Emika Robot (FER)** | Original 7-DoF research arm with Franka Hand, widely used in academia |
| **Franka Research 3 (FR3)** | Successor research platform with updated hardware and software stack |
| **Franka Production 3 (FP3)** | Industry-oriented variant with certified safety features [Unverified] Confirm availability and naming |
| **Franka Hand** | Parallel-jaw electric gripper with a rated continuous payload and adjustable grasp force |
| **Franka Control (control box)** | External real-time controller connected to the arm through a dedicated interface |
| **Desk** | Browser-based interface for setup, apps, and the "Apps" programming paradigm |

#### Mechanical and Sensing Design

- **Seven revolute joints** (7-DoF) giving one degree of kinematic redundancy, which enables null-space motion for elbow repositioning and secondary objectives.
- **Torque sensors integrated in all joints**, measuring joint torque on the output side, which supports impedance control, collision detection, and contact-rich manipulation.
- **Lightweight carbon-composite and aluminum structure**, with a rated payload of about 3 kg on the Panda-class arm and a reach of about 855 mm. [Unverified] Verify per model, since FR3 specifications differ.
- **Repeatability** on the order of ±0.1 mm on the Panda class. [Unverified] Verify against the datasheet.
- **Pilot buttons and guiding buttons** on the wrist flange for hand guiding and teaching.
- **Enabling switch** and external activation device (a push-button device connected to the control) for safe operation.

#### Control Architecture

The Franka arm is controlled by an external **real-time control box**, and user programs connect through the **Franka Control Interface (FCI)** over Ethernet.

| Layer | Function |
| --- | --- |
| Arm firmware | Joint-level torque control, sensing, safety monitoring |
| Control box | Real-time kernel, 1 kHz control loop, Desk web server |
| FCI | Network interface for external real-time commands at 1 kHz |
| libfranka | C++ library for FCI communication |
| franka_ros / franka_ros2 | ROS and ROS 2 integration packages |
| Desk | Browser-based UI for setup, Apps, and robot state |

**Key Points**

- FCI requires a **real-time-capable client machine** (Linux with a PREEMPT_RT kernel is the documented approach), and network jitter directly affects control performance.
- The client must send a command every 1 ms. Missing deadlines triggers a **communication constraint violation** and the arm's safety reflex stops motion.
- Users choose a **control mode**: joint position, joint velocity, Cartesian pose, Cartesian velocity, or joint torque.

### Franka Control Interface (FCI)

#### Control Modes

| Mode | Input | Typical Use |
| --- | --- | --- |
| **Joint position** | Desired joint angles $q_d$ | Smooth joint-space trajectories |
| **Joint velocity** | Desired joint velocities $\dot{q}_d$ | Velocity-based teleoperation, servoing |
| **Cartesian pose** | Desired end-effector pose | Task-space trajectory following |
| **Cartesian velocity** | Desired end-effector twist | Visual servoing, teleoperation |
| **Torque** | Desired joint torques $\tau_d$ | Custom impedance, force, and whole-body controllers |

In torque mode, the user controller commands joint torques while the arm internally compensates gravity. The commanded torque $\tau_d$ is added to the arm's internal gravity and friction compensation rather than replacing it. [Unverified] Confirm the exact compensation behavior for the software version in use.

#### Impedance Control

A Cartesian impedance controller makes the end effector behave like a virtual spring-damper:

$$\tau = J^T(q)\left[K_p (x_d - x) + K_d (\dot{x}_d - \dot{x})\right] + \tau_{ff}$$

where $J(q)$ is the manipulator Jacobian, $K_p$ and $K_d$ are stiffness and damping matrices, $x_d$ and $x$ are desired and measured poses, and $\tau_{ff}$ is a feed-forward term (for example, Coriolis compensation).

A related expression is the rigid-body manipulator dynamics:

$$M(q)\ddot{q} + C(q,\dot{q})\dot{q} + g(q) = \tau + \tau_{ext}$$

where $M(q)$ is the inertia matrix, $C(q,\dot{q})$ captures Coriolis and centrifugal effects, $g(q)$ is gravity, $\tau$ is the commanded torque, and $\tau_{ext}$ is the external torque from contact.

**Key Points**

- Low stiffness gives compliant behavior suitable for contact-rich or human-interactive tasks. High stiffness gives accurate tracking but increases contact force for a given position error.
- Impedance gains must be bounded: excessively high gains combined with communication delay can lead to instability.

#### Redundancy and Null Space

With 7 joints and a 6-DoF task, one degree of redundancy remains. Null-space motion is projected as:

$$\dot{q} = J^{+}\dot{x} + (I - J^{+}J)\dot{q}_0$$

where $J^{+}$ is the Moore-Penrose pseudo-inverse and $\dot{q}_0$ is a secondary-objective joint velocity (for example, moving toward a preferred elbow posture or away from joint limits).

### Software Stack

#### libfranka (C++)

`libfranka` is the C++ client library implementing the FCI protocol. Example usage: reading robot state and commanding a joint-velocity motion.

```cpp
#include <array>
#include <cmath>
#include <iostream>

#include <franka/exception.h>
#include <franka/robot.h>

int main() {
  try {
    franka::Robot robot("192.168.1.10");  // robot IP (illustrative)

    // Conservative collision behavior thresholds (values illustrative)
    robot.setCollisionBehavior(
        {{20.0, 20.0, 18.0, 18.0, 16.0, 14.0, 12.0}},  // lower torque thresholds
        {{40.0, 40.0, 36.0, 36.0, 32.0, 28.0, 24.0}},  // upper torque thresholds
        {{20.0, 20.0, 20.0, 25.0, 25.0, 25.0}},        // lower force thresholds
        {{40.0, 40.0, 40.0, 50.0, 50.0, 50.0}});       // upper force thresholds

    double time = 0.0;
    robot.control([&](const franka::RobotState& state,
                      franka::Duration period) -> franka::JointVelocities {
      time += period.toSec();
      constexpr double kMaxSpeed = 0.2;  // rad/s
      double omega = kMaxSpeed * (1.0 - std::cos(M_PI / 2.0 * time)) / 2.0;

      franka::JointVelocities velocities{{0.0, 0.0, 0.0, omega, omega, omega, omega}};
      if (time >= 4.0) {
        return franka::MotionFinished(velocities);
      }
      return velocities;
    });
  } catch (const franka::Exception& e) {
    std::cerr << e.what() << std::endl;
    return -1;
  }
  return 0;
}
```

[Unverified] The IP address, threshold values, and joint selection are illustrative. Behavior depends on the libfranka and robot system version. Thresholds must be set for the specific application and validated. The callback must return within the 1 ms control cycle.

#### ROS and ROS 2 Integration

| Package | Purpose |
| --- | --- |
| `franka_ros` (ROS 1) | ROS 1 wrappers, controllers via `ros_control`, MoveIt configuration |
| `franka_ros2` | ROS 2 driver with `ros2_control` hardware interface |
| `franka_description` | URDF/Xacro robot model |
| `franka_moveit_config` (or equivalent) | MoveIt motion planning configuration |
| `franka_gripper` | Gripper action interface |

**Example: Launching a Franka ROS 2 bringup (conceptual)**

```bash
# Source ROS 2 and workspace (distribution name illustrative)
source /opt/ros/humble/setup.bash
source ~/franka_ws/install/setup.bash

# Bring up controllers for the robot (package and launch names may vary by release)
ros2 launch franka_bringup example.launch.py robot_ip:=192.168.1.10
```

[Unverified] Package names, launch files, supported ROS distributions, and controller names change between releases. Consult the repository README for the release in use.

#### Python Access

Python access is commonly provided through community bindings, for example **panda-py**, **frankx**, and **franky**. [Unverified] These are community-maintained libraries with varying maintenance status and API stability. Verify the current state of each before adoption.

```python
# Illustrative use of a community Python binding (API differs by library)
import panda_py
from panda_py import controllers

hostname = "192.168.1.10"
desk = panda_py.Desk(hostname, "user", "password")  # credentials illustrative
desk.unlock()
desk.activate_fci()

panda = panda_py.Panda(hostname)
panda.move_to_start()

controller = controllers.CartesianImpedance()  # default gains
panda.start_controller(controller)
# ... update controller.set_control(position, orientation) at a regular rate ...
panda.stop_controller()
```

[Unverified] The above is a conceptual sketch. Class names, methods, and authentication differ between libraries and versions.

### Real-Time System Requirements

FCI requires the client machine to deliver commands at a consistent 1 kHz rate.

**Setup checklist**

1. **Linux with a PREEMPT_RT patched kernel** on the control workstation.
2. **Direct Ethernet connection** between the workstation and the control box, or a low-latency dedicated network. Wi-Fi and shared congested networks are unsuitable.
3. **CPU frequency scaling disabled** or set to the performance governor to reduce jitter.
4. **Real-time scheduling priority** for the control thread (for example, `SCHED_FIFO`).
5. **Memory locking** (`mlockall`) to avoid page faults in the control loop.
6. **Minimized background load** on the control machine.

**Example: Setting CPU governor and checking kernel**

```bash
uname -a                          # confirm PREEMPT_RT in kernel string
sudo cpupower frequency-set -g performance
ulimit -r                         # check real-time priority limit
```

[Unverified] Exact commands, package names, and kernel-installation steps vary by distribution and version.

**Key Points**

- Failures in real-time delivery appear as **communication_constraint_violation** or **cartesian_reflex** style errors and stop the robot.
- Real-time performance should be measured (for example with `cyclictest`) before attributing control problems to the controller design.

### Safety and Collision Handling

Franka arms include built-in safety behaviors, but they are not a substitute for an application-level risk assessment.

| Mechanism | Description |
| --- | --- |
| **Collision behavior thresholds** | User-set joint torque and Cartesian force thresholds beyond which the arm triggers a reflex stop |
| **Reflex and error recovery** | After a reflex, the client must call error recovery before commanding again |
| **Joint and Cartesian limits** | Velocity, acceleration, and jerk limits enforced by the controller |
| **Enabling and external activation device** | Hardware devices to allow motion and stop safely |
| **Guiding mode** | Hand guiding via the guiding buttons |

**Key Points**

- Setting collision thresholds too high reduces protection. Setting them too low causes false triggers during dynamic motion.
- Payload and tool parameters must be configured correctly, since contact detection and gravity compensation depend on them.
- Research use of a torque-controlled arm around humans requires the same disciplined risk assessment (ISO 12100, ISO 10218, ISO/TS 15066 principles) as an industrial application.

### Architecture Diagrams

#### System Architecture

```mermaid
flowchart TD
    subgraph Client[Real-Time Workstation - Linux PREEMPT_RT]
        APP[User Controller / Planner]
        LIB[libfranka]
        ROS[franka_ros2 / ros2_control]
        APP --> LIB
        ROS --> LIB
    end

    subgraph Robot[Franka System]
        CB[Control Box]
        ARM[7-DoF Arm with Joint Torque Sensors]
        HAND[Franka Hand]
        DESK[Desk Web Interface]
        CB --> ARM
        ARM --> HAND
        CB --> DESK
    end

    subgraph Perception[Perception and Planning]
        CAM[RGB-D Camera]
        PLAN[MoveIt / Planner]
        CAM --> PLAN
    end

    LIB -- FCI 1 kHz over Ethernet --> CB
    PLAN --> ROS
    USER[Operator Browser] --> DESK
```

#### Control Mode Selection

```mermaid
flowchart TD
    A[Research Task] --> B{Need contact force or compliance control?}
    B -- Yes --> C{Custom dynamics or whole-body control?}
    C -- Yes --> D[Torque mode with custom controller]
    C -- No --> E[Cartesian impedance controller]
    B -- No --> F{Task space or joint space motion?}
    F -- Task space --> G[Cartesian pose or velocity mode]
    F -- Joint space --> H[Joint position or velocity mode]
    D --> I[Verify 1 kHz timing and thresholds]
    E --> I
    G --> I
    H --> I
```

### Other Research-Oriented Platforms

| Platform | Key Characteristics | Typical Interface |
| --- | --- | --- |
| **KUKA LBR iiwa** | 7-DoF, joint torque sensors, 7 or 14 kg payload variants; strong in industrial-research and medical robotics | Sunrise.OS with Java API, Fast Robot Interface (FRI) for real-time control (option) |
| **Kinova Gen3 / Gen3 Lite** | 7-DoF (Gen3) or 6-DoF (Gen3 Lite), lightweight, integrated vision module option, assistive robotics heritage | Kortex API (gRPC-based), ROS and ROS 2 packages |
| **Universal Robots (e-Series, UR20, UR30)** | 6-DoF, wide adoption, large accessory ecosystem | RTDE (real-time data exchange), URScript, ExternalControl URCap, ROS drivers |
| **UFactory xArm / Lite** | Lower-cost 6/7-DoF arms, common in education and prototyping | Python SDK, ROS packages |
| **Franka Research 3** | 7-DoF, 1 kHz torque-level control, open ecosystem | FCI, libfranka, ROS 2 |
| **ABB via EGM** | Industrial arm with a real-time external guidance option | EGM (UDP/protobuf) |
| **Flexiv Rizon** | 7-DoF arm with joint torque sensing and force-control emphasis | Vendor SDK [Unverified] |

[Unverified] Specifications, licensing terms, real-time rates, and API availability differ by model and software version. Verify against vendor documentation.

**Key Points**

- The defining research-platform properties are **open low-level access**, **accurate dynamics and torque sensing**, and **community software support**.
- Industrial cobots typically expose real-time interfaces as licensed options with coarser rates, while research platforms provide them as core features.

### ROS 2 Ecosystem for Research Manipulation

| Component | Role |
| --- | --- |
| **ros2_control** | Hardware abstraction and controller manager for real-time control loops |
| **MoveIt 2** | Motion planning, kinematics, collision checking, and manipulation pipelines |
| **Nav2** | Navigation stack for mobile manipulation platforms |
| **Gazebo / Ignition, Isaac Sim, MuJoCo** | Simulation environments for testing controllers and learning policies |
| **RViz 2** | Visualization of robot state, plans, and sensor data |
| **tf2** | Coordinate frame transformation management |
| **behavior trees (BehaviorTree.CPP)** | Task-level orchestration and reactive behavior |

**Example: A minimal ros2_control-style controller configuration (conceptual)**

```yaml
controller_manager:
  ros__parameters:
    update_rate: 1000  # Hz

    joint_state_broadcaster:
      type: joint_state_broadcaster/JointStateBroadcaster

    joint_trajectory_controller:
      type: joint_trajectory_controller/JointTrajectoryController

joint_trajectory_controller:
  ros__parameters:
    joints:
      - fr3_joint1
      - fr3_joint2
      - fr3_joint3
      - fr3_joint4
      - fr3_joint5
      - fr3_joint6
      - fr3_joint7
    command_interfaces:
      - effort
    state_interfaces:
      - position
      - velocity
```

[Unverified] Joint names, interface types, and controller parameters differ by driver release and controller type. Consult the driver documentation.

### Research Workflows Enabled by These Platforms

| Research Area | How the Platform Is Used |
| --- | --- |
| **Learning from demonstration** | Kinesthetic teaching via hand guiding, recording joint or Cartesian trajectories, then fitting dynamic movement primitives or neural policies |
| **Reinforcement learning** | Sim-to-real transfer, low-level torque or velocity policies, safety-constrained exploration |
| **Imitation learning and teleoperation** | Leader-follower or VR teleoperation for demonstration collection |
| **Contact-rich manipulation** | Peg-in-hole, wiping, polishing using impedance or hybrid force-position control |
| **Human-robot interaction** | Handover experiments, physical human-robot interaction, intent recognition |
| **Whole-body and mobile manipulation** | Arm on mobile base with coordinated control |
| **Shared autonomy and assistive robotics** | Blending human input with autonomous assistance |

**Example: Kinesthetic demonstration recording loop (pseudocode)**

```text
enable guiding mode
start recording at fixed rate (for example 100 Hz)
while operator is guiding:
    append (timestamp, joint_positions, ee_pose, gripper_width, wrench)
stop recording
smooth and time-normalize trajectory
fit policy or primitive
replay under impedance control with conservative gains
```

### Deployment and Lab Practice

**Example: Typical research-cell setup sequence**

1. **Risk assessment** for the lab environment, including who may be near the arm.
2. **Mount the arm** on a rigid base and verify the mounting hardware and orientation limits.
3. **Connect the control box** to the arm and the real-time workstation via Ethernet.
4. **Unlock joints and activate FCI** through Desk.
5. **Configure the workstation** with a PREEMPT_RT kernel and validated real-time performance.
6. **Set tool, payload, and collision thresholds** appropriate to the experiment.
7. **Test with low speed and low gains** before increasing performance.
8. **Log state data** (joint positions, torques, external wrench estimates) for analysis and safety review.
9. **Maintain an emergency stop** within immediate reach of the operator.

**Key Points**

- Version-lock the full software stack (robot system version, libfranka, franka_ros2, kernel) for reproducible experiments.
- Keep a written record of the collision thresholds and gains used in each experiment.

### Common Pitfalls

- Running FCI on a non-real-time kernel or a shared network and misattributing resulting instability to the controller design.
- Version mismatch between robot system software and libfranka, which prevents connection or causes undefined behavior.
- Using high impedance gains with delayed or jittery command streams, risking oscillation.
- Forgetting to set the correct payload and tool data, which degrades gravity compensation and contact detection.
- Leaving collision thresholds at very high values to avoid nuisance stops, thereby weakening protection.
- Treating simulation results as sufficient without validating on hardware, since contact dynamics and friction are difficult to model accurately.
- Assuming a research platform meets industrial safety certification requirements by default.

### Conclusion

Franka Robotics' 7-DoF torque-controlled arm and comparable research platforms provide open, high-rate control access, accurate dynamics, and strong middleware support, making them the standard tools for research in compliant manipulation, learning from demonstration, and physical human-robot interaction. Productive use depends on disciplined real-time system configuration, careful safety threshold selection, and version-controlled software stacks, while deployment in shared human environments still requires an application-specific risk assessment.

**Related Topics**

- Franka Control Interface (FCI) real-time setup and PREEMPT_RT kernel configuration
- libfranka C++ API and franka_ros2 with ros2_control
- Cartesian impedance and admittance control design
- Null-space control and redundancy resolution for 7-DoF arms
- MoveIt 2 motion planning pipelines
- KUKA LBR iiwa Fast Robot Interface (FRI)
- Kinova Kortex API
- Universal Robots RTDE and ExternalControl
- Learning from demonstration and imitation learning frameworks
- Sim-to-real transfer with Isaac Sim, MuJoCo, and Gazebo
- Physical human-robot interaction safety and ISO/TS 15066