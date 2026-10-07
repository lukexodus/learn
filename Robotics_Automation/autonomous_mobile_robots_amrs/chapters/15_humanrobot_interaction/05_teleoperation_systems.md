## Teleoperation systems


### Overview

Teleoperation is the remote control of a robot by a human operator who is physically separated from it, using a communication link to send commands and receive sensory feedback. For Autonomous Mobile Robots (AMRs), teleoperation covers a spectrum from direct joystick driving to high-level remote assistance, in which a human resolves an exception and hands control back to the robot.

Teleoperation is used in AMR deployments for several reasons:

- **Exception handling:** resolving situations the autonomy stack cannot solve, such as blocked aisles, localization loss, or ambiguous obstacles.
- **Commissioning and mapping:** manually driving a robot to build a map or record a route.
- **Data collection:** producing demonstration data for imitation learning.
- **Hazardous environments:** inspection, disaster response, and hazardous-material handling.
- **Fleet supervision:** one operator assisting many robots on demand.

**Key Points**

- Every teleoperation system is a closed control loop that includes the human, the interface, the network, and the robot.
- End-to-end latency, jitter, and bandwidth dominate the design.
- The robot must remain safe when the link is degraded or lost, so safety cannot depend on the operator.
- More onboard autonomy makes the system more tolerant of delay but reduces operator control authority.

### Taxonomy of Teleoperation

| Mode | Operator input | Robot autonomy | Typical use | Delay tolerance |
| --- | --- | --- | --- | --- |
| Direct (manual) | Continuous velocity or steering | None (raw pass-through) | Commissioning, short-range driving | Low |
| Safeguarded | Continuous velocity | Onboard collision avoidance and speed limiting | Confined or cluttered spaces | Low to medium |
| Shared control | Continuous input blended with autonomous commands | Intent-aware blending | Assisted docking, narrow passages | Medium |
| Supervisory (goal-level) | Waypoints, goals, or regions | Full local planning and navigation | Remote inspection, long-range tasks | High |
| Remote assistance | Discrete decisions (approve, reroute, classify) | Full autonomy with exception escalation | Fleet operations | Very high |

The main trade-off across the taxonomy is that low autonomy gives high operator authority but demands low latency and high operator workload, while high autonomy gives the opposite.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="100%" role="img" aria-label="Teleoperation closed loop (svg_diagram)">
<title>Teleoperation Closed Loop (svg_diagram)</title>
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Teleoperation Closed Loop (svg_diagram)</text>
<rect x="20" y="50" width="260" height="320" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="150" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Operator Station</text>
<rect x="40" y="90" width="220" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="150" y="120" text-anchor="middle" font-size="12" fill="currentColor">Human operator</text>
<rect x="40" y="160" width="220" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="150" y="190" text-anchor="middle" font-size="12" fill="currentColor">Input device (gamepad, wheel, VR)</text>
<rect x="40" y="230" width="220" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="150" y="260" text-anchor="middle" font-size="12" fill="currentColor">HMI (video, map, HUD, haptics)</text>
<rect x="40" y="300" width="220" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="150" y="330" text-anchor="middle" font-size="12" fill="currentColor">Command encoder + timestamp</text>
<rect x="340" y="110" width="220" height="200" rx="8" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text x="450" y="135" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Network Link</text>
<text x="450" y="185" text-anchor="middle" font-size="12" fill="currentColor">Wi-Fi / 4G / 5G / mesh</text>
<text x="450" y="210" text-anchor="middle" font-size="12" fill="currentColor">latency, jitter, loss</text>
<text x="450" y="235" text-anchor="middle" font-size="12" fill="currentColor">bandwidth limits</text>
<rect x="620" y="50" width="260" height="320" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="750" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">AMR (onboard)</text>
<rect x="640" y="90" width="220" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="750" y="120" text-anchor="middle" font-size="12" fill="currentColor">Validator + watchdog</text>
<rect x="640" y="160" width="220" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="750" y="190" text-anchor="middle" font-size="12" fill="currentColor">Safety filter (speed, obstacles)</text>
<rect x="640" y="230" width="220" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="750" y="260" text-anchor="middle" font-size="12" fill="currentColor">Local autonomy + controllers</text>
<rect x="640" y="300" width="220" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="750" y="330" text-anchor="middle" font-size="12" fill="currentColor">Sensors + actuators</text>
<line x1="280" y1="150" x2="338" y2="150" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="562" y1="150" x2="618" y2="150" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="450" y="104" text-anchor="middle" font-size="11" fill="currentColor">commands (uplink)</text>
<line x1="618" y1="280" x2="562" y2="280" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="338" y1="280" x2="282" y2="280" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="450" y="330" text-anchor="middle" font-size="11" fill="currentColor">video + telemetry (downlink)</text>
</svg>

The architecture has these functional blocks:

1. **Operator input layer:** Converts human intent (stick deflection, pedal position, click on map) into normalized commands.
2. **Command encoder:** Adds a monotonically increasing sequence number and a timestamp to every command so the robot can detect staleness, reordering, and replay.
3. **Transport:** Carries commands (small, latency-critical) and video/telemetry (large, loss-tolerant) over separate logical channels with different quality-of-service settings.
4. **Validator and watchdog:** Rejects malformed, stale, or out-of-order commands and stops the robot if commands cease.
5. **Safety filter:** Enforces velocity, acceleration, and proximity limits regardless of what the operator commands.
6. **Local autonomy:** Executes the commands using onboard controllers and, in higher-autonomy modes, planners.
7. **Perception and feedback path:** Encodes camera, LiDAR, map, and state data and returns it to the operator display.

### Control Mode Management

Teleoperation should be implemented as an explicit state machine so that transitions between autonomy and human control are deterministic and auditable.

```mermaid
stateDiagram-v2
    [*] --> Autonomous
    Autonomous --> AssistRequested: exception / stuck / low confidence
    AssistRequested --> Supervisory: operator accepts (goal-level)
    AssistRequested --> Direct: operator accepts (manual)
    Supervisory --> Direct: operator escalates to manual
    Direct --> Supervisory: operator hands back to goal-level
    Supervisory --> Autonomous: operator releases robot
    Direct --> Autonomous: operator releases robot
    Direct --> SafeStop: link lost / watchdog / e-stop
    Supervisory --> SafeStop: fault / e-stop
    SafeStop --> AssistRequested: link restored and fault cleared
    SafeStop --> [*]: shutdown
```

Rules for the state machine:

- Only one controller (human or autonomy) may hold command authority at a time. Authority transfer needs an explicit acknowledgment from the robot.
- On entering `SafeStop`, the robot brakes using a controlled deceleration profile and holds position.
- Recovery from `SafeStop` should never resume motion automatically. It should require a deliberate operator or supervisor action.

### Operator Interfaces

| Interface | Strengths | Weaknesses |
| --- | --- | --- |
| Gamepad / joystick | Cheap, familiar, proportional control | Limited feedback, mapping ambiguity |
| Keyboard | Ubiquitous, good for debugging | Discrete velocity, poor proportional control |
| Steering wheel + pedals | Natural for car-like or large AMRs | Costly, needs calibration |
| Touchscreen / click-to-go | Fast goal-level commands, low training | Poor for precise maneuvering |
| VR headset (HMD) | Immersive depth cues, head-tracked camera | Motion sickness risk, latency-sensitive |
| Haptic joystick | Force feedback about proximity | Complexity, stability issues under delay |
| Voice / gesture | Hands-free | Ambiguity, low command bandwidth |

Interface design guidelines:

- Apply a **deadzone** and a **nonlinear mapping** (for example, cubic) to stick input for fine control near zero.
- Use **rate limiting** on the operator side too, so a stick slam does not create an impulsive command.
- Use a **deadman switch** (enable button that must be held) so that releasing the hand stops the robot.
- Show the **current control mode**, link quality, and command age on the display at all times.

### Feedback to the Operator

Operator performance depends heavily on the quality of situational awareness, which comes from these feedback channels:

- **Video:** Forward camera at minimum. Additional views (rear, side, surround) reduce blind spots. A stitched bird's-eye view helps in tight spaces.
- **Range data overlays:** LiDAR scan points, costmap, or virtual bumper zones drawn over the video or map.
- **Map and localization:** Robot pose on a global map, planned path, and goal location.
- **Telemetry HUD:** Speed, battery, heading, mode, link latency, packet loss, and fault indicators.
- **Audio:** Motor, collision, and ambient sound aid intuition about contact and terrain.
- **Haptic:** Force cues that push back against motion toward obstacles.
- **Predictive display:** A ghost of where the robot will be after the round-trip delay, described below.

### Latency Analysis

The loop from robot sensing to visible feedback to operator action and back to robot actuation has several additive components.

$$L_{g2g} = t_{capture} + t_{encode} + t_{net,down} + t_{jitter} + t_{decode} + t_{render}$$



$$T_{loop} = L_{g2g} + t_{human} + t_{cmd,enc} + t_{net,up} + t_{act}$$

where $L_{g2g}$ is glass-to-glass video latency, $t_{human}$ is operator reaction time, and $t_{act}$ is the actuation delay from command receipt to motion.

**Typical latency budget** [Inference: values are illustrative and hardware/network dependent]:

| Component | Typical range |
| --- | --- |
| Camera capture | 16–33 ms |
| Video encode (hardware) | 5–30 ms |
| Network downlink (LAN to cellular) | 5–100+ ms |
| Jitter buffer | 0–60 ms |
| Decode | 5–15 ms |
| Display refresh | 8–33 ms |
| Human reaction (simple visual) | ~200–250 ms |
| Command uplink | 5–100+ ms |

**Operator behavior under delay** [Inference: thresholds vary by task, interface, and operator]:

- Below roughly 100 ms, continuous control feels natural.
- Between roughly 100 and 300 ms, operators typically reduce speed and driving becomes noticeably less precise.
- Beyond several hundred milliseconds, operators tend to adopt a move-and-wait strategy (command, stop, observe, repeat), which was described in early delayed-teleoperation studies.
- At multi-second delays (for example, space applications), supervisory control is the practical approach.

### Latency-Aware Speed Limiting

The robot must be able to stop before hitting an obstacle even if the operator commands are late. With total command latency $t$, deceleration capability $a$, and clear distance $d$ ahead:

$$d \ge v\,t + \frac{v^2}{2a}$$

Solving this quadratic for the maximum safe speed:

$$v_{max} = -a\,t + \sqrt{a^2 t^2 + 2 a d}$$

**Example**

Given $a = 0.8\ \text{m/s}^2$ and $t = 0.4\ \text{s}$:

| Clear distance $d$ | $v_{max}$ | Check: $vt + v^2/(2a)$ |
| --- | --- | --- |
| 2.0 m | 1.497 m/s | 0.599 + 1.401 = 2.0 m |
| 0.5 m | 0.630 m/s | 0.252 + 0.248 = 0.5 m |

**Conclusion of the example:** Speed must fall as either latency or proximity to obstacles increases. The formula ignores moving obstacles, sensor noise, and braking-surface variation, so a safety margin is required in practice.

### Control-Theoretic Techniques for Delay

#### Predictive Display

The system estimates the robot's present pose from the last received state plus the commands sent since that state was measured (the commands still in flight). Using a unicycle model:

$$x_{k+1} = x_k + v_k \cos\theta_k\,\Delta t$$



$$y_{k+1} = y_k + v_k \sin\theta_k\,\Delta t$$



$$\theta_{k+1} = \theta_k + \omega_k\,\Delta t$$

The predicted pose is rendered as a ghost robot on the map or as an overlay on the video. The operator then drives the ghost, which removes much of the perceived delay. Prediction error accumulates with delay and with unmodeled slip or dynamics, so the display should show the last confirmed pose alongside the prediction.

#### Smith Predictor

For a plant $G(s)$ with delay $T$, the Smith predictor feeds back a model-based estimate that removes the delay from the loop's characteristic equation:

$$e(t) = r(t) - y(t) - G_m(s)\left(1 - e^{-sT}\right)u(t)$$

where $G_m(s)$ is the delay-free plant model. It works well when the model is accurate and the delay is known and stable, and it degrades under model mismatch or variable delay.

#### Wave Variables and Passivity (Bilateral Haptic Teleoperation)

When haptic feedback is closed over a delayed channel, the loop can become unstable because delay makes the communication channel non-passive. Wave variables encode power flow into waves that are passive for any constant delay:

$$u = \frac{b\,\dot{x} + F}{\sqrt{2b}}, \qquad v = \frac{b\,\dot{x} - F}{\sqrt{2b}}$$



$$\dot{x}\,F = \tfrac{1}{2}\left(u^2 - v^2\right)$$

Here $b$ is a characteristic impedance tuning parameter. The trade-off is that wave-variable transmission can distort force perception and adds tuning effort. For AMRs, it is mainly relevant to haptic joysticks or force-reflecting interfaces, not to simple gamepad driving.

### Shared Control and Safety Filtering

#### Linear Blending

$$u = \alpha\,u_h + (1 - \alpha)\,u_a$$

Here $u_h$ is the human command, $u_a$ is the autonomous command, and $\alpha \in [0,1]$ is the arbitration weight. The weight can be fixed, or it can depend on the robot's confidence, the estimated intent of the operator, or proximity to obstacles.

#### Control Barrier Function Safety Filter

A minimally invasive filter keeps the command as close as possible to the operator's intent while guaranteeing a safety constraint. Define the safety function $h(x) = d(x) - d_{min}$, where $d(x)$ is the distance to the nearest obstacle. The filtered command $u$ is the solution of:

$$\min_{u}\ \|u - u_h\|^2 \quad \text{s.t.} \quad \dot{h}(x,u) + \gamma\,h(x) \ge 0$$

with $\gamma > 0$ controlling how aggressively the constraint is enforced. This is a quadratic program that can be solved in real time onboard. Its guarantees depend on the accuracy of the dynamics model and of the obstacle distance estimate.

### Communication Systems

#### Transport Options

| Link | Typical use | Considerations |
| --- | --- | --- |
| Wi-Fi (private) | Indoor warehouse or factory | Roaming handoffs cause latency spikes |
| Private LTE / 5G | Campus or industrial site | Predictable latency, needs infrastructure |
| Public cellular (4G/5G) | Outdoor, wide-area | Variable latency and bandwidth |
| Mesh radio | Disaster response, off-grid | Lower bandwidth, multi-hop delay |
| Satellite | Remote regions | High latency, supervisory control only |
| Multi-link bonding | Critical outdoor operations | Combines links for redundancy |

#### Protocol Choices

| Purpose | Option | Notes |
| --- | --- | --- |
| Browser-based video with low latency | WebRTC | Built-in congestion control, NAT traversal, encryption |
| Custom video streaming | RTP over UDP (GStreamer) | Full control, needs your own congestion handling |
| ROS 2 topics over LAN | DDS (default middleware) | Multicast discovery can be problematic over Wi-Fi and WAN |
| ROS 2 topics over WAN | Zenoh bridge, rosbridge, foxglove_bridge | Behavior and features vary by version |
| Command channel | UDP with sequence numbers, or WebRTC data channel | Prefer latest-value semantics |
| Telemetry and events | MQTT or WebSocket | Reliable, lower rate |

#### Quality-of-Service Design

- **Commands:** Small messages, best-effort delivery, history depth of 1. A retransmitted old command is worse than a dropped one because the next command supersedes it.
- **Emergency stop and mode changes:** Reliable delivery with acknowledgment, plus periodic heartbeat messages so loss of the link is detected.
- **Video:** Loss-tolerant, with adaptive bitrate. Use small group-of-pictures intervals or intra-refresh so that decoding recovers quickly after a lost packet.
- **Priority:** If the link is shared, mark command packets with high-priority DSCP where the network honors it.

#### Bandwidth Budgeting

$$R_{total} = \sum_{i=1}^{N_{cam}} R_{cam,i} + R_{telemetry} + R_{lidar}$$

**Example:** Four cameras at 2 Mbps each, plus 0.5 Mbps of telemetry and 1.5 Mbps of compressed point cloud, need about 10 Mbps of sustained uplink from the robot. Cellular uplink is often the bottleneck, so the system should be able to lower resolution or drop secondary cameras when bandwidth falls.

### ROS 2 Implementation

#### Command Multiplexing with twist_mux

Multiple sources (navigation stack, teleoperation, emergency) produce velocity commands. A priority multiplexer selects which one reaches the base controller.

```yaml
twist_mux:
  ros__parameters:
    topics:
      navigation:
        topic: cmd_vel_nav
        timeout: 0.5
        priority: 10
      teleop:
        topic: cmd_vel_teleop
        timeout: 0.5
        priority: 50
      emergency:
        topic: cmd_vel_estop
        timeout: 0.2
        priority: 100
    locks:
      pause:
        topic: e_stop_lock
        timeout: 0.0
        priority: 255
```

The `timeout` value makes a source lose priority when it stops publishing, so the multiplexer falls back to the next active source. Parameter names and lock behavior can differ across `twist_mux` versions, so check the documentation for the installed release.

#### Gamepad Teleoperation

```bash
ros2 run joy joy_node
ros2 launch teleop_twist_joy teleop-launch.py joy_config:='xbox'
```

Keyboard teleoperation for debugging:

```bash
ros2 run teleop_twist_keyboard teleop_twist_keyboard
```

#### Safety Guard Node

This node sits between the remote operator and the multiplexer. It rejects stale commands, enforces a watchdog, applies speed and acceleration limits, and caps forward speed using the latency-aware formula.

```python
import math
import time

import rclpy
from rclpy.node import Node
from rclpy.qos import (QoSProfile, ReliabilityPolicy, HistoryPolicy,
                       qos_profile_sensor_data)
from rclpy.time import Time
from geometry_msgs.msg import Twist, TwistStamped
from sensor_msgs.msg import LaserScan


def clamp(x, lo, hi):
    return max(lo, min(hi, x))


class TeleopGuard(Node):
    def __init__(self):
        super().__init__('teleop_guard')
        self.declare_parameter('max_cmd_age', 0.30)       # s, stamp-based
        self.declare_parameter('watchdog_timeout', 0.50)  # s, receive-based
        self.declare_parameter('max_lin', 1.0)            # m/s
        self.declare_parameter('max_ang', 1.5)            # rad/s
        self.declare_parameter('max_lin_accel', 1.0)      # m/s^2
        self.declare_parameter('max_decel', 0.8)          # m/s^2 (braking)
        self.declare_parameter('stop_margin', 0.30)       # m
        self.declare_parameter('actuation_delay', 0.10)   # s
        self.declare_parameter('sector_deg', 20.0)        # half-angle
        self.declare_parameter('rate_hz', 30.0)

        cmd_qos = QoSProfile(depth=1,
                             reliability=ReliabilityPolicy.BEST_EFFORT,
                             history=HistoryPolicy.KEEP_LAST)
        self.create_subscription(TwistStamped, 'teleop/cmd_vel_stamped',
                                 self.on_cmd, cmd_qos)
        self.create_subscription(LaserScan, 'scan', self.on_scan,
                                 qos_profile_sensor_data)
        self.pub = self.create_publisher(Twist, 'cmd_vel_teleop', 10)

        self.cmd = None
        self.rx_mono = 0.0
        self.front_dist = None
        self.last_v = 0.0
        rate = self.get_parameter('rate_hz').value
        self.dt = 1.0 / rate
        self.create_timer(self.dt, self.tick)

    def on_cmd(self, msg):
        self.cmd = msg
        self.rx_mono = time.monotonic()  # independent of clock sync

    def on_scan(self, scan):
        half = math.radians(self.get_parameter('sector_deg').value)
        best = None
        for i, r in enumerate(scan.ranges):
            ang = scan.angle_min + i * scan.angle_increment
            if abs(ang) <= half and scan.range_min < r < scan.range_max:
                best = r if best is None else min(best, r)
        self.front_dist = best

    def safe_speed(self, dist, latency):
        a = self.get_parameter('max_decel').value
        d = dist - self.get_parameter('stop_margin').value
        if d <= 0.0:
            return 0.0
        return -a * latency + math.sqrt((a * latency) ** 2 + 2.0 * a * d)

    def publish_stop(self):
        self.last_v = 0.0
        self.pub.publish(Twist())

    def tick(self):
        p = self.get_parameter
        # 1. Watchdog: no command received recently -> stop
        if self.cmd is None or \
           (time.monotonic() - self.rx_mono) > p('watchdog_timeout').value:
            self.publish_stop()
            return

        # 2. Staleness: requires synchronized clocks (chrony/PTP)
        age = (self.get_clock().now()
               - Time.from_msg(self.cmd.header.stamp)).nanoseconds * 1e-9
        if age > p('max_cmd_age').value:
            self.publish_stop()
            return

        v = clamp(self.cmd.twist.linear.x, -p('max_lin').value, p('max_lin').value)
        w = clamp(self.cmd.twist.angular.z, -p('max_ang').value, p('max_ang').value)

        # 3. Latency-aware obstacle speed cap (forward motion only)
        if v > 0.0 and self.front_dist is not None:
            latency = max(age, 0.0) + p('actuation_delay').value
            v = min(v, self.safe_speed(self.front_dist, latency))

        # 4. Acceleration limit (deceleration is allowed to be immediate)
        dv_max = p('max_lin_accel').value * self.dt
        if v > self.last_v:
            v = min(v, self.last_v + dv_max)
        self.last_v = v

        out = Twist()
        out.linear.x = v
        out.angular.z = w
        self.pub.publish(out)


def main():
    rclpy.init()
    rclpy.spin(TeleopGuard())
    rclpy.shutdown()


if __name__ == '__main__':
    main()
```

**Notes on the code:**

- The watchdog uses the local monotonic clock, so it works even if operator and robot clocks disagree.
- The stale-command check uses the message timestamp, so it only works when both machines have synchronized clocks (for example, `chrony` or PTP). Without synchronization, disable this check or replace it with a measured round-trip estimate.
- The guard covers only forward motion against a single front sector. A production system also needs rear, side, and rotational checks, cliff detection, and a certified safety controller.
- QoS compatibility behavior can vary between ROS 2 distributions and DDS implementations, so verify publisher and subscriber profiles match.

#### Goal-Level (Supervisory) Teleoperation with Nav2

For click-to-go operation, the operator sends a navigation goal and the onboard stack handles path planning and obstacle avoidance:

```bash
ros2 action send_goal /navigate_to_pose nav2_msgs/action/NavigateToPose \
"{pose: {header: {frame_id: map}, pose: {position: {x: 2.0, y: 1.0, z: 0.0}, orientation: {w: 1.0}}}}"
```

This mode tolerates high latency well because the robot does not depend on continuous operator input. Remote assistance builds on it: when Nav2 recovery behaviors fail, the robot raises an assistance request and waits for a new goal, a costmap edit, or a manual takeover.

#### Web-Based Operator Interfaces

```bash
ros2 launch rosbridge_server rosbridge_websocket_launch.xml
ros2 launch foxglove_bridge foxglove_bridge_launch.xml
```

Both expose ROS 2 topics to browser or desktop clients over WebSocket. Neither should be exposed to the public internet without authentication and encryption. Default configurations are typically unauthenticated, though this varies by version.

### Video Pipeline

A low-latency H.264 pipeline with GStreamer over RTP/UDP:

```bash
# Robot (sender)
gst-launch-1.0 v4l2src device=/dev/video0 ! \
  video/x-raw,width=1280,height=720,framerate=30/1 ! videoconvert ! \
  x264enc tune=zerolatency speed-preset=ultrafast bitrate=3000 key-int-max=30 ! \
  rtph264pay config-interval=1 pt=96 ! udpsink host=<operator-ip> port=5000

# Operator (receiver)
gst-launch-1.0 udpsrc port=5000 \
  caps="application/x-rtp,media=video,encoding-name=H264,payload=96" ! \
  rtph264depay ! avdec_h264 ! videoconvert ! autovideosink sync=false
```

Latency reduction techniques:

- Use hardware encoders (for example, NVENC or VAAPI) instead of software `x264enc` where available.
- Avoid B-frames and use short keyframe intervals or intra-refresh.
- Minimize or disable receiver-side buffering (`sync=false`), accepting some visual jitter.
- Choose resolution and frame rate for the task. Driving usually benefits more from 30–60 fps at moderate resolution than from high resolution at low frame rate.
- Use adaptive bitrate (for example, WebRTC's congestion control) on variable links.
- Overlay the command age and measured latency on the operator display so degraded conditions are visible.

### Safety Architecture

Teleoperation safety follows the principle that **the robot must be safe even if the operator, the network, or the operator software fails**.

Layered protections:

1. **Certified hardware safety layer:** Safety-rated LiDAR with protective fields, an emergency-stop circuit, and safe torque off, independent of the software stack.
2. **Onboard safety filter:** Speed and acceleration limits, obstacle-based speed caps, and geofencing, applied to every command.
3. **Command validation:** Sequence numbers, timestamps, and range checks reject stale, replayed, and malformed commands.
4. **Watchdog and heartbeat:** Loss of commands or heartbeat triggers a controlled stop.
5. **Deadman input:** The operator must actively hold an enable control.
6. **Operator-side protections:** Mode indicators, confirmation for risky transitions, and limits on who can take control.

Relevant standards (applicability depends on the machine type, region, and environment, so consult the current editions and a qualified safety engineer):

- ISO 3691-4 for driverless industrial trucks.
- ISO 13849-1 for safety-related parts of control systems.
- ANSI/RIA R15.08 for industrial mobile robots.
- UL 3100 for automated mobile platforms.
- IEC 61508 for functional safety of electrical and electronic systems.

Whether remote human operation changes the safety classification of a system is a compliance question for the specific deployment.

### Cybersecurity

Remote control channels are high-value attack targets because a compromised session gives an attacker control of a moving machine.

- **Transport security:** TLS with mutual authentication, or a VPN such as WireGuard.
- **Authentication and authorization:** Individual operator accounts with role-based access, and multi-factor authentication for control sessions.
- **Command integrity:** Sequence numbers and timestamps prevent replay, and message authentication codes detect tampering.
- **Session control:** Explicit lock so only one operator holds control, with automatic release on disconnect.
- **Network segmentation:** Isolate robot control networks from general IT networks and expose only required ports.
- **Audit logging:** Record who controlled which robot, when, and with what commands, for incident review.
- **Fail-safe on security events:** Stop the robot if authentication fails or the session state is inconsistent.

### Fleet Remote Assistance

When one operator serves many robots, the concept of **fan-out** determines staffing. From the neglect-tolerance framework of Olsen and Goodrich, define neglect time $NT$ as how long a robot operates acceptably without attention, and interaction time $IT$ as how long an operator must spend helping it:

$$FO = \frac{NT + IT}{IT}$$

**Example:** If a robot runs on average 9 minutes between assistance requests and each assistance takes 1 minute, then $FO = (9 + 1)/1 = 10$ robots per operator, ignoring queueing and request bursts. Real staffing needs headroom because requests arrive randomly and bursts cause waiting.

Design practices:

- **Queue and triage:** Prioritize by safety impact, blocked-throughput cost, and waiting time.
- **Context packaging:** The robot sends a snapshot with recent video, map, planner state, and failure reason so the operator does not start from zero.
- **Discrete decision tools:** Let the operator pick from options (skip obstacle, reroute, mark as passable) rather than driving continuously.
- **Handback protocol:** The operator explicitly releases the robot, and the robot confirms it resumed autonomy.
- **Learning loop:** Log every intervention as a labeled failure case to improve autonomy and reduce future requests.

### Human Factors and Evaluation

Common human-factor problems in teleoperation include a narrow field of view, loss of depth perception, poor sense of robot size and scale, and difficulty judging speed. Mitigations include showing robot footprint and stopping-distance overlays, wide-angle or multiple cameras, and clear speed indicators.

| Metric | What it measures |
| --- | --- |
| Task completion time | Efficiency |
| Collision / near-miss count | Safety |
| Path deviation | Precision |
| NASA-TLX | Subjective workload |
| SAGAT or similar | Situation awareness |
| Command-to-motion latency | System responsiveness |
| Interventions per hour | Autonomy quality (fleet) |
| Fan-out $FO$ | Operator productivity (fleet) |

### Testing and Validation

Test under realistic network impairment before field deployment. On Linux, `tc netem` emulates delay, jitter, and loss:

```bash
sudo tc qdisc add dev eth0 root netem delay 100ms 20ms distribution normal loss 1%
# ... run teleoperation trials ...
sudo tc qdisc del dev eth0 root
```

**Test checklist:**

- Latency sweeps (0, 50, 100, 250, 500 ms) with task performance and stopping-distance measurement.
- Packet loss and jitter tests on both command and video channels.
- Full link-loss and reconnection tests, verifying the controlled stop and that no motion resumes automatically.
- Stale, replayed, and out-of-order command injection.
- Wi-Fi roaming and cellular handoff tests along the actual route.
- Watchdog, e-stop, and deadman verification at maximum speed.
- Operator training scenarios and human-factors trials with representative operators.

### Common Failure Modes

| Failure | Cause | Mitigation |
| --- | --- | --- |
| Robot keeps moving after link loss | No watchdog, or watchdog on wrong clock | Receive-time watchdog, controlled stop |
| Oscillating or overshooting driving | Operator reacts to delayed video | Predictive display, speed cap, lower gain |
| Video freezes while commands continue | Video and command on the same congested path | Separate channels, priority marking |
| Stale command executes after reconnect | Buffered reliable transport | Best-effort commands, timestamp check |
| Collision in narrow passage | Camera blind spots or scale misjudgment | Footprint overlay, safeguarded mode |
| Unintended takeover | Weak session control | Explicit lock and authentication |
| Instability with haptic joystick | Non-passive delayed loop | Wave variables or lower haptic gain |
| Clock mismatch rejects valid commands | Unsynchronized time | PTP/chrony, or measure round trip instead |

### Best Practices

- Put the safety filter and watchdog on the robot, never only on the operator side.
- Treat commands as latest-value data: send small, frequent, timestamped messages and never retransmit stale ones.
- Measure and display latency continuously, and scale allowed speed with it.
- Use the highest level of autonomy that the task and operator trust allow, and keep manual mode as a fallback.
- Separate command, safety-critical, video, and telemetry channels with appropriate QoS.
- Make control authority and mode transitions explicit and auditable.
- Validate with network impairment and human trials, not only in simulation or on a lab LAN.

**Conclusion**

Teleoperation systems combine control theory, networking, safety engineering, and human factors. The design goal is a robot that stays safe under any communication condition and gives operators the awareness and control authority appropriate to the task. Latency-aware speed limiting, onboard safety filtering, layered autonomy modes, and disciplined channel design form the foundation. Predictive displays, shared control, and fleet-scale remote assistance extend the same foundation to more demanding deployments.

**Related Topics**

- Shared autonomy and intent inference
- Haptic interfaces and force-feedback design
- Augmented reality and VR operator interfaces
- Video streaming and congestion control for robotics (WebRTC, adaptive bitrate)
- 5G and private-network connectivity for robot fleets
- Time synchronization (PTP, chrony) for distributed robots
- Control barrier functions and safety-critical control
- Functional safety standards for AMRs (ISO 3691-4, ISO 13849, UL 3100)
- Imitation learning from teleoperated demonstrations
- Fleet management and remote assistance queueing
- Robot cybersecurity and secure remote access