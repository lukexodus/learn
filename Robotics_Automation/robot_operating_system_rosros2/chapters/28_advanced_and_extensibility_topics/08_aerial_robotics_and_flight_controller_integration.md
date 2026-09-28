## Aerial Robotics and Flight Controller Integration


### Overview

Aerial robotics — primarily multirotor UAVs (drones) and fixed-wing systems — integrates with ROS 2 through a distinct architectural pattern compared to ground robots: flight-critical, low-level stabilization and control typically runs on a dedicated flight controller (an embedded autopilot board) separate from the ROS 2 compute payload, with ROS 2 handling higher-level autonomy (mission planning, perception, navigation) and communicating with the flight controller over a defined protocol. This separation exists because flight stabilization has hard real-time and safety requirements that a general-purpose ROS 2 compute stack is not typically certified or architected to guarantee directly.

### Why Aerial Robotics Separates Flight Control from ROS 2

- **Hard real-time stabilization requirements**: Attitude and rate control loops for a multirotor typically run at several hundred Hz to maintain stability; this is usually implemented on a dedicated real-time-capable microcontroller (the flight controller) rather than directly in a general ROS 2 node, for the same real-time-determinism reasons covered under general real-time systems concerns.
- **Safety criticality**: A flight controller failure is immediately catastrophic (loss of the vehicle) in a way that is less immediately dangerous for many ground robot failure modes, motivating a conservative, well-tested, dedicated flight-control firmware layer independent of the more flexible/frequently-updated companion computer software stack.
- **Sensor fusion for attitude estimation**: Flight controllers integrate high-rate IMU, barometer, and often GPS data through a dedicated state estimator (e.g., an Extended Kalman Filter) running at rates and with timing guarantees not typically expected of a companion computer's general-purpose OS.

### Architecture Pattern

```mermaid
flowchart TD
    subgraph FC["Flight Controller (Autopilot)"]
        A[Attitude/Rate Control Loops<br/>High-rate, real-time]
        B[State Estimator<br/>IMU/Baro/GPS Fusion]
        C[Low-Level Safety Logic<br/>Failsafe, Geofence]
    end
    subgraph CC["Companion Computer (ROS 2)"]
        D[Mission Planning]
        E[Perception / Obstacle Avoidance]
        F[High-Level Navigation]
    end
    D <-->|MAVLink / DDS-XRCE| A
    E --> F
    F -->|Setpoint Commands| A
    A -->|Telemetry, State| D
```

The companion computer (running full ROS 2, typically on an SBC like a Jetson or Raspberry Pi mounted on the airframe) sends high-level setpoints (position, velocity, or attitude targets) to the flight controller and receives telemetry/state feedback, while the flight controller retains authority over actual motor output and immediate safety responses (failsafe behaviors, geofencing) independent of the companion computer's software state.

### Major Flight Controller Firmware Options

| Firmware | Characteristics | ROS 2 Integration Path |
| --- | --- | --- |
| PX4 | Widely used open-source autopilot, strong ROS 2 integration focus | `px4_ros_com`, MAVLink, or native DDS-XRCE (uXRCE-DDS) |
| ArduPilot | Mature, broad vehicle-type support (multirotor, fixed-wing, rover, sub) | MAVROS (MAVLink-based bridge) |

Both are established, actively maintained open-source options; the choice between them often depends on vehicle type support, community/ecosystem preferences, and specific feature requirements rather than one being universally superior for ROS 2 integration.

### MAVLink and MAVROS Integration

MAVLink is the long-established lightweight messaging protocol used for communication between ground control stations, companion computers, and flight controllers, predating and remaining widely used alongside newer DDS-based integration paths.

```mermaid
flowchart LR
    A[Flight Controller<br/>PX4/ArduPilot] -->|MAVLink over Serial/UDP| B[MAVROS Node]
    B --> C[ROS 2 Topics/Services]
    C --> D[Navigation/Mission Nodes]
    D --> C
    C --> B
    B -->|MAVLink Commands| A
```

`mavros` bridges MAVLink messages to ROS 2 topics and services, exposing vehicle state (`mavros_msgs/msg/State`), pose/velocity estimates, and command interfaces (arming, mode switching, setpoint publishing) as standard ROS 2 entities:

```python
import rclpy
from rclpy.node import Node
from geometry_msgs.msg import PoseStamped
from mavros_msgs.srv import CommandBool, SetMode

class OffboardControlNode(Node):
    def __init__(self):
        super().__init__('offboard_control')
        self.pose_pub = self.create_publisher(
            PoseStamped, '/mavros/setpoint_position/local', 10)
        self.arm_client = self.create_client(CommandBool, '/mavros/cmd/arming')
        self.mode_client = self.create_client(SetMode, '/mavros/set_mode')

    def set_offboard_mode(self):
        req = SetMode.Request()
        req.custom_mode = 'OFFBOARD'
        self.mode_client.call_async(req)

    def arm(self):
        req = CommandBool.Request()
        req.value = True
        self.arm_client.call_async(req)

    def send_setpoint(self, x, y, z):
        msg = PoseStamped()
        msg.pose.position.x = x
        msg.pose.position.y = y
        msg.pose.position.z = z
        self.pose_pub.publish(msg)
```

Sending setpoints continuously at a sufficient rate is typically required to remain in offboard control mode — most flight controllers implement a timeout that reverts to a failsafe mode if setpoint commands stop arriving, a safety behavior application code must account for by maintaining a steady publish rate.

### DDS-XRCE / uXRCE-DDS Native ROS 2 Integration (PX4)

As an alternative to the MAVLink/MAVROS bridge pattern, PX4 has developed native ROS 2 integration using the micro-ROS/DDS-XRCE architecture (uXRCE-DDS), where the flight controller runs a DDS-XRCE client and communicates with a companion-computer-side agent, structurally similar to the general micro-ROS agent/client pattern:

```bash
# On the companion computer, running the micro-ROS/DDS-XRCE agent
MicroXRCEAgent udp4 -p 8888
```

This exposes PX4 topics (vehicle attitude, GPS position, actuator status) directly as ROS 2 topics via the standard `px4_msgs` interface package, without an intermediate MAVLink translation layer, potentially reducing translation overhead compared to the MAVROS bridge approach. [Unverified: the relative maturity, feature completeness, and recommended use cases for uXRCE-DDS versus MAVROS integration continue to evolve; consult current PX4 documentation for the specific distribution/firmware version combination being used before choosing an integration path.]

```mermaid
flowchart LR
    A[PX4 Flight Controller] -->|DDS-XRCE| B[Micro XRCE-DDS Agent]
    B -->|Standard DDS| C[ROS 2 Graph]
    C --> D[px4_msgs Topics]
```

### Offboard Control and Setpoint Modes

Aerial vehicles typically support multiple control abstraction levels, selected based on the autonomy task:

- **Position setpoints**: Commanding a target 3D position (and optionally yaw), with the flight controller handling all lower-level trajectory tracking and stabilization — suitable for most waypoint navigation and mission execution tasks.
- **Velocity setpoints**: Commanding a target velocity vector, useful for reactive behaviors (obstacle avoidance, visual servoing) where continuous velocity adjustment based on sensor feedback is more natural than discrete position targets.
- **Attitude/thrust setpoints**: Commanding target orientation and thrust directly, bypassing the flight controller's position/velocity control loops — used for more specialized control research or aggressive maneuvering scenarios requiring tighter control-loop integration between the companion computer and vehicle dynamics.

### Perception and Obstacle Avoidance Integration

Aerial platforms commonly integrate ROS 2-based perception (using the same general ML integration and sensor processing patterns applicable to ground robots) for obstacle avoidance and autonomous navigation:

- Depth cameras or LiDAR mounted on the airframe feed obstacle detection nodes, whose output modifies velocity setpoints sent to the flight controller in real time.
- Given the safety-critical nature of aerial obstacle avoidance, perception-to-command latency (from the general latency optimization concerns applicable to any ROS 2 pipeline) is particularly consequential — a slow perception pipeline directly translates into reduced reaction margin for a fast-moving vehicle.
- Simulation-based validation (Gazebo with PX4/ArduPilot SITL — software-in-the-loop — or Isaac Sim-based digital twin workflows) is standard practice before flight testing, given the substantially higher physical risk of iterating obstacle avoidance logic directly on a flying vehicle compared to ground robot testing.

### Safety Considerations Specific to Aerial Systems

- **Failsafe behavior configuration**: Flight controllers implement configurable failsafe responses (return-to-launch, land, hold) triggered by lost companion computer communication, low battery, or geofence breach — these should be configured deliberately rather than left at default values inappropriate for the specific operating environment.
- **Geofencing**: Defining hard operational boundaries enforced at the flight-controller level (not solely in ROS 2 application logic), ensuring boundary enforcement persists even if the companion computer's ROS 2 stack becomes unresponsive.
- **Regulatory compliance**: Aerial robotics operation is typically subject to aviation regulatory frameworks (varying substantially by jurisdiction) governing where and how UAVs may legally operate, a consideration largely absent from ground robot deployment and outside the scope of the ROS 2 software stack itself.

### Common Pitfalls

- Implementing safety-critical failsafe logic solely in ROS 2 application code rather than relying on the flight controller's own independent failsafe systems, creating a single point of failure if the companion computer or its software stack becomes unresponsive mid-flight.
- Insufficient setpoint publish rate when using offboard control modes, causing unintended failsafe mode switches due to the flight controller's communication timeout being exceeded.
- Underestimating perception-to-command latency requirements for obstacle avoidance on fast-moving aerial platforms, where the safety margin implications of latency are more severe than for typically slower-moving ground robots.
- Skipping software-in-the-loop (SITL) simulation validation before physical flight testing, given the significantly higher cost and risk of a failure during real flight compared to ground robot field testing.
- Assuming MAVROS and native DDS-XRCE integration paths are interchangeable without evaluating feature completeness and latency characteristics for the specific application's requirements.

**Related Topics**

- Communication Bridges for Embedded Devices
- micro-ROS Fundamentals
- Latency and Throughput Optimization
- Simulation-Based Validation with Gazebo
- Integrating Machine Learning With ROS2
- Real-Time Considerations in ROS 2 Control Loops
- Digital Twins and Synthetic Data