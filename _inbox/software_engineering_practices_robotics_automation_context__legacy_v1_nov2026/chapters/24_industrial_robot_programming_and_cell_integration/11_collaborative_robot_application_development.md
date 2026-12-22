## Collaborative Robot Application Development


### Scope and Definitions

A **collaborative robot (cobot)** application is a robot cell in which a human and a robot may share workspace during production, so safety is a design input rather than a late-stage add-on. Application development covers risk assessment, workcell and tooling design, robot programming, sensor and PLC integration, safety configuration, validation, and lifecycle maintenance.

Terminology matters. A robot is not "collaborative" in isolation. The **application** (robot + end-effector + workpiece + layout + task + human interaction) is what gets assessed and validated. A low-force arm carrying a sharp tool or a heavy payload can still be hazardous.

**Key Points**

- Collaboration is a property of the whole application, not of the robot model.
- Safety functions run in a certified safety controller or safety-rated sensor. Application software must not be the sole implementation of a safety function.
- Application code focuses on task logic, motion, perception, and process quality, and must degrade safely when safety functions trigger.

### Standards and Regulatory Landscape

| Standard | Relevance |
| --- | --- |
| ISO 12100 | General risk assessment and risk reduction methodology for machinery |
| ISO 10218-1 / 10218-2 | Safety requirements for industrial robots (robot) and robot systems/integration (cell) |
| ISO/TS 15066 | Collaborative operation guidance: modes, biomechanical limits, separation distance |
| ISO 13849-1 / IEC 62061 | Functional safety performance levels (PL) and SIL for safety-related control; cobot safety functions are commonly specified at PL d, Category 3 |
| ISO 13855 | Positioning of safeguards relative to approach speeds of body parts |
| IEC 62443 | Industrial cybersecurity for networked automation components |
| IEC 61508 | Functional safety of electrical/electronic/programmable systems |
| ANSI/RIA R15.06, CSA Z434 | North American adoption/equivalents |

[Unverified] The 2025 revisions of ISO 10218 are reported to fold much of the ISO/TS 15066 content into the main standard. Confirm which edition applies in your jurisdiction and certification route before citing clause numbers.

### The Four Collaborative Operation Modes

| Mode | Principle | Typical implementation | Application impact |
| --- | --- | --- | --- |
| Safety-rated monitored stop (SMS) | Robot stops when human enters the collaborative zone; resumes when the human leaves | Light curtain, safety laser scanner, safety-rated I/O | Cycle time loss; simplest to certify |
| Hand guiding (HG) | Human directly moves the robot using a guiding device | Enabling device + handle/force-torque sensor, free-drive | Teaching, heavy-load assist |
| Speed and separation monitoring (SSM) | Robot speed is reduced as separation shrinks, stopping before contact | Safety laser scanner zones or safety-rated vision/radar | Higher throughput, more integration effort |
| Power and force limiting (PFL) | Contact is permitted but forces/pressures stay below biomechanical limits | Inherent torque/force limiting in the robot's safety controller | Speed and payload limited by contact analysis |

A single application often combines modes, for example PFL at a shared bench with SMS or SSM when the human approaches a pallet station.

### Application Development Lifecycle

```mermaid
flowchart TD
    A[Task and process definition] --> B[Hazard identification and risk assessment]
    B --> C[Select collaborative mode per task step]
    C --> D[Cell layout, tooling, and guarding design]
    D --> E[Safety configuration: limits, zones, I/O]
    E --> F[Application programming and integration]
    F --> G[Simulation and virtual commissioning]
    G --> H[On-site validation: stopping tests, contact measurement]
    H --> I{Risk acceptable?}
    I -- No --> B
    I -- Yes --> J[Documentation, sign-off, CE or equivalent]
    J --> K[Operation, monitoring, change management]
    K -->|Any change to tool, payload, layout, program| B
```

**Key Points**

- The loop back to risk assessment is mandatory: changing a gripper, payload, trajectory, or speed can invalidate prior validation.
- Risk assessment is task-based. Enumerate each human interaction (loading, clearing jams, handover, teaching, maintenance), not just the "normal" cycle.

### Software Architecture of a Collaborative Cell

The architecture separates certified safety from non-safety application logic. The application layer may request motion or speed changes, but the safety layer enforces limits independently.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="720" height="400" font-family="sans-serif" font-size="13">
<title>Collaborative Cell Software Architecture (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-weight="bold" font-size="15">Collaborative Cell Software Architecture (svg_diagram)</text>
<rect x="30" y="40" width="660" height="70" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="360" y="62" text-anchor="middle" font-weight="bold">Application Layer (non-safety)</text>
<text x="360" y="84" text-anchor="middle">Task state machine / behavior tree · Process recipes · HMI · MES/ERP link</text>
<rect x="30" y="130" width="320" height="80" rx="8" fill="#f0f7ee" stroke="#2f855a" />
<text x="190" y="152" text-anchor="middle" font-weight="bold">Motion and Perception</text>
<text x="190" y="174" text-anchor="middle">Planner (e.g. MoveIt 2) · Vision · Force control</text>
<text x="190" y="194" text-anchor="middle">Speed-scaling requests</text>
<rect x="370" y="130" width="320" height="80" rx="8" fill="#f0f7ee" stroke="#2f855a" />
<text x="530" y="152" text-anchor="middle" font-weight="bold">Cell Integration</text>
<text x="530" y="174" text-anchor="middle">PLC · Fieldbus (PROFINET, EtherNet/IP)</text>
<text x="530" y="194" text-anchor="middle">Grippers · Feeders · Fixtures</text>
<rect x="30" y="235" width="660" height="60" rx="8" fill="#fff5e6" stroke="#c05621" />
<text x="360" y="258" text-anchor="middle" font-weight="bold">Robot Controller (real-time)</text>
<text x="360" y="280" text-anchor="middle">Trajectory execution · Servo loops · Driver interface (RTDE, FRI, FCI, ...)</text>
<rect x="30" y="315" width="660" height="70" rx="8" fill="#fde8e8" stroke="#c53030" stroke-width="2" />
<text x="360" y="338" text-anchor="middle" font-weight="bold">Safety Layer (certified, independent)</text>
<text x="360" y="360" text-anchor="middle">Safety controller · Joint/TCP/force limits · Safety scanners · E-stop · Enabling device</text>
<line x1="360" y1="110" x2="190" y2="130" stroke="#333" marker-end="url(#arr)" />
<line x1="360" y1="110" x2="530" y2="130" stroke="#333" marker-end="url(#arr)" />
<line x1="190" y1="210" x2="260" y2="235" stroke="#333" marker-end="url(#arr)" />
<line x1="530" y1="210" x2="460" y2="235" stroke="#333" marker-end="url(#arr)" />
<line x1="360" y1="315" x2="360" y2="295" stroke="#c53030" stroke-width="2" marker-end="url(#arr)" />
</svg>

**Key Points**

- The safety layer has authority over the controller. It can stop or limit motion regardless of what the application commands.
- Application logic must treat protective stops, reduced-speed modes, and lost communication as normal events and recover deterministically.

### Risk Assessment for Application Developers

#### Hazard Sources Specific to Cobot Applications

- **Tooling:** sharp or hot tools, screwdrivers, grippers with pinch points, unguarded cutters.
- **Workpiece:** sharp edges, heavy parts, parts that can be ejected on gripper release.
- **Motion:** clamping/trapping between robot and fixed structure, flange or link pinch points.
- **Payload misconfiguration:** wrong mass/center of gravity makes force estimation and collision detection inaccurate.
- **Human factors:** foreseeable misuse, fatigue, operators bypassing safeguards, unexpected approach directions.

#### Contact Types

- **Transient contact:** brief impact, the human body part can recoil. Governed by allowable force/pressure and energy transfer.
- **Quasi-static contact (clamping):** body part is trapped and cannot retreat. Typically permits much lower force thresholds.

### Power and Force Limiting (PFL) Calculations

For transient contact, ISO/TS 15066 relates the maximum permissible relative speed to a body-region force limit $F_{max}$ and an effective stiffness $k$ of that region:

$$v_{rel,max} = \frac{F_{max}}{\sqrt{k\,\mu}}$$

where the two-body reduced mass is

$$\mu = \left(\frac{1}{m_H} + \frac{1}{M}\right)^{-1}, \qquad M = \frac{m_R}{2} + m_L$$

with $m_H$ the effective mass of the human body region, $m_R$ the robot's effective moving mass, and $m_L$ the payload (including tool). The energy transferred satisfies $E = \frac{F^2}{2k}$ for a spring-like contact model.

**Key Points**

- Per-body-region limits ($F_{max}$, pressure, $k$, $m_H$) come from the standard's tables. Use the values from the edition in force rather than recalled numbers.
- A heavier payload increases $M$, which lowers $v_{rel,max}$. Replacing a gripper can change the allowed speed.
- Sharp or small-radius contact surfaces increase pressure for the same force. Pressure limits often govern before force limits do.
- The analytical result is a design estimate. Final acceptance relies on measurement with a calibrated force/pressure measurement device at identified contact points.

### Speed and Separation Monitoring (SSM) Calculations

The protective separation distance at time $t_0$ is

$$S_p(t_0) = S_h + S_r + S_s + C + Z_d + Z_r$$

where:

- $S_h$ is the distance the human travels during the system reaction and stopping time: $S_h \approx K_h\,(T_r + T_s)$, with $K_h$ the assumed human approach speed (1.6 m/s is the commonly used value from ISO 13855-based practice).
- $S_r = v_r\,T_r$ is the distance the robot travels during the reaction time $T_r$.
- $S_s$ is the robot's stopping distance. A constant-deceleration approximation gives $S_s = \frac{v_r^2}{2a}$ and $T_s = \frac{v_r}{a}$. Real stopping behavior must be measured and is typically configuration- and load-dependent.
- $C$ is the intrusion distance, and $Z_d$, $Z_r$ are position uncertainties of the human detection and robot position measurement.

Solving $S_p \le d$ for the maximum robot speed $v_r$, given a measured separation $d$, yields a quadratic:

$$\frac{1}{2a}\,v_r^2 + \left(\frac{K_h}{a} + T_r\right)v_r + \left(K_h T_r + C + Z - d\right) = 0$$

where $Z = Z_d + Z_r$.

**Example**

The following Python module implements this as a pure function for speed modulation. It is useful for non-safety process optimization and for validating the parameters your safety configuration should be consistent with. It does not replace a certified safety function.

```python
# ssm.py
from dataclasses import dataclass
import math


@dataclass(frozen=True)
class SsmParams:
    k_h: float = 1.6      # m/s, assumed human approach speed
    t_r: float = 0.10     # s, sensing + processing + controller reaction time
    a_stop: float = 2.0   # m/s^2, conservative effective deceleration (from stopping tests)
    c: float = 0.10       # m, intrusion distance
    z: float = 0.15       # m, combined uncertainties Z_d + Z_r
    v_task: float = 0.50  # m/s, nominal task speed (full speed)


def protective_distance(v_r: float, p: SsmParams) -> float:
    """Protective separation distance S_p for robot speed v_r (m/s)."""
    t_s = v_r / p.a_stop
    s_h = p.k_h * (p.t_r + t_s)
    s_r = v_r * p.t_r
    s_s = v_r ** 2 / (2.0 * p.a_stop)
    return s_h + s_r + s_s + p.c + p.z


def allowed_speed(distance: float, p: SsmParams) -> float:
    """Largest speed (m/s) such that S_p(v) <= distance, clamped to [0, v_task]."""
    qa = 1.0 / (2.0 * p.a_stop)
    qb = p.k_h / p.a_stop + p.t_r
    qc = p.k_h * p.t_r + p.c + p.z - distance
    if qc >= 0.0:           # even at v = 0 the human is inside the protective distance
        return 0.0
    disc = qb * qb - 4.0 * qa * qc
    v = (-qb + math.sqrt(disc)) / (2.0 * qa)
    return max(0.0, min(v, p.v_task))


def speed_scale(distance: float, p: SsmParams) -> float:
    """Speed fraction in [0, 1] for a speed slider."""
    return allowed_speed(distance, p) / p.v_task
```

**Output**

With the default parameters, $S_p(0) = 1.6 \cdot 0.10 + 0.10 + 0.15 = 0.41$ m, so `allowed_speed(0.41, SsmParams())` returns `0.0`. As distance increases the permitted speed rises monotonically until it reaches `v_task`.

### Programming Patterns

#### Pattern 1: Task State Machine with Safety-Event Recovery

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> WaitForPart: cycle_start
    WaitForPart --> Approach: part_present
    Approach --> Pick: at_pre_grasp
    Pick --> Transfer: grasp_ok
    Pick --> Recover: grasp_failed
    Transfer --> Handover: handover_mode
    Transfer --> Place: place_mode
    Handover --> Idle: part_taken
    Place --> Idle: place_ok
    Approach --> ProtectiveStop: safety_event
    Pick --> ProtectiveStop: safety_event
    Transfer --> ProtectiveStop: safety_event
    ProtectiveStop --> Recover: safety_cleared_and_operator_ack
    Recover --> Approach: resume_from_known_pose
    Recover --> Idle: abort_cycle
```

Design rules for the state machine:

- Every motion state must define behavior on `safety_event`. Never assume a motion command completes.
- **Resume requires operator acknowledgement** and a re-validated starting condition (part state, gripper state, pose).
- Keep recovery idempotent: the same recovery path should work regardless of which state was interrupted.

**Example**

```python
# cell_fsm.py
from enum import Enum, auto
import logging
import time

log = logging.getLogger("cell")


class S(Enum):
    IDLE = auto()
    WAIT_PART = auto()
    APPROACH = auto()
    PICK = auto()
    HANDOVER = auto()
    PROTECTIVE_STOP = auto()
    RECOVER = auto()


class CellFsm:
    def __init__(self, robot, gripper, sensors, hmi):
        self.robot, self.gripper, self.sensors, self.hmi = robot, gripper, sensors, hmi
        self.state = S.IDLE
        self.resume_state = S.IDLE

    def step(self):
        # A safety event pre-empts every state.
        if self.robot.is_protective_stopped() and self.state != S.PROTECTIVE_STOP:
            log.warning("Safety event in %s", self.state.name)
            self.resume_state = self.state
            self.state = S.PROTECTIVE_STOP
            return

        match self.state:
            case S.IDLE:
                if self.hmi.start_requested():
                    self.state = S.WAIT_PART
            case S.WAIT_PART:
                if self.sensors.part_present():
                    self.state = S.APPROACH
            case S.APPROACH:
                if self.robot.move_to_pre_grasp():        # blocking, returns False if interrupted
                    self.state = S.PICK
            case S.PICK:
                self.state = S.HANDOVER if self.gripper.grasp() else S.RECOVER
            case S.HANDOVER:
                if self.robot.handover(self.gripper):
                    self.state = S.IDLE
            case S.PROTECTIVE_STOP:
                if (not self.robot.is_protective_stopped()
                        and self.hmi.operator_acknowledged()):
                    self.state = S.RECOVER
            case S.RECOVER:
                self.gripper.release_if_safe()
                self.robot.move_to_known_pose("home")
                self.state = S.IDLE

    def run(self, period=0.02):
        while True:
            t0 = time.monotonic()
            self.step()
            time.sleep(max(0.0, period - (time.monotonic() - t0)))
```

#### Pattern 2: Hand-Guided Waypoint Teaching

Hand guiding lets non-programmers teach poses. Treat taught waypoints as untrusted data: validate them against workspace bounds, speed limits, and tool orientation before using them in automatic mode.

```python
# teach.py  (uses ur_rtde; API names may vary by version)
from rtde_control import RTDEControlInterface as RTDEControl
from rtde_receive import RTDEReceiveInterface as RTDEReceive
import json

ROBOT_IP = "192.168.0.10"
Z_MIN, Z_MAX = 0.05, 0.60            # m, allowed TCP height band in base frame
X_LIM, Y_LIM = (-0.5, 0.5), (-0.5, 0.5)


def valid_waypoint(tcp_pose):
    x, y, z = tcp_pose[:3]
    return (X_LIM[0] <= x <= X_LIM[1] and Y_LIM[0] <= y <= Y_LIM[1]
            and Z_MIN <= z <= Z_MAX)


def teach(names):
    rtde_c, rtde_r = RTDEControl(ROBOT_IP), RTDEReceive(ROBOT_IP)
    waypoints = {}
    try:
        rtde_c.teachMode()                       # enable free-drive
        for name in names:
            input(f"Guide the robot to '{name}', then press Enter...")
            tcp = rtde_r.getActualTCPPose()
            if not valid_waypoint(tcp):
                print(f"Rejected '{name}': outside permitted workspace")
                continue
            waypoints[name] = {"q": rtde_r.getActualQ(), "tcp": tcp}
    finally:
        rtde_c.endTeachMode()                    # always leave free-drive
        rtde_c.stopScript()
    with open("waypoints.json", "w") as f:
        json.dump(waypoints, f, indent=2)
    return waypoints
```

#### Pattern 3: Force-Triggered Handover

A handover is a deliberate contact event. Release the object only after a sustained pull along the expected axis, and never release on a single noisy sample.

```python
# handover.py
import time
from collections import deque

PULL_THRESHOLD_N = 8.0     # tune per application and validate in risk assessment
DEBOUNCE_SAMPLES = 10      # consecutive samples above threshold
TIMEOUT_S = 15.0


def handover(rtde_c, rtde_r, gripper, pose_handover, tool_axis=2):
    rtde_c.moveL(pose_handover, 0.15, 0.5)       # slow, deliberate approach
    rtde_c.zeroFtSensor()                        # remove static load bias
    window = deque(maxlen=DEBOUNCE_SAMPLES)
    t_end = time.monotonic() + TIMEOUT_S

    while time.monotonic() < t_end:
        if rtde_r.isProtectiveStopped():
            return False                         # hand control back to the state machine
        f = rtde_r.getActualTCPForce()           # [Fx, Fy, Fz, Mx, My, Mz]
        window.append(abs(f[tool_axis]) > PULL_THRESHOLD_N)
        if len(window) == window.maxlen and all(window):
            gripper.open()
            return True
        time.sleep(0.008)                        # ~125 Hz polling

    return False                                 # timeout: caller decides (retract or wait)
```

**Key Points**

- Force thresholds must exceed sensor noise and gravity-compensation error, yet remain low enough for comfortable human use. Validate on the actual tool and payload.
- Reaching force or torque limits configured in the safety controller triggers a protective stop. Handover thresholds in application code must stay well below those limits.

#### Pattern 4: Dynamic Speed Modulation from Perception

A common non-safety optimization: use a vision or presence sensor to scale speed smoothly so the safety-rated zones are rarely triggered.

```python
# speed_supervisor.py
import time
from ssm import SsmParams, speed_scale

class SpeedSupervisor:
    def __init__(self, rtde_c, distance_source, params=SsmParams(), alpha=0.3):
        self.c, self.src, self.p, self.alpha = rtde_c, distance_source, params, alpha
        self.scale = 1.0

    def tick(self):
        d = self.src.min_human_distance()          # metres; None if no data
        target = 0.0 if d is None else speed_scale(d, self.p)   # fail-safe on data loss
        # Reduce immediately, increase gradually (asymmetric filtering).
        if target < self.scale:
            self.scale = target
        else:
            self.scale += self.alpha * (target - self.scale)
        self.c.setSpeedSlider(max(0.0, min(1.0, self.scale)))

    def run(self, hz=50):
        period = 1.0 / hz
        while True:
            t0 = time.monotonic()
            self.tick()
            time.sleep(max(0.0, period - (time.monotonic() - t0)))
```

Important properties of this design:

- **Fail-safe default:** missing or stale distance data produces speed scale 0, not the last value.
- **Asymmetric filtering:** decrease instantly, increase slowly to avoid "pumping" and to reduce operator surprise.
- **Safety independence:** if this process crashes, the certified safety function still enforces limits. Availability of `setSpeedSlider` and its semantics depend on the ur_rtde version and controller software, so verify against your deployment.

### ROS 2 Integration Considerations

ROS 2 is common for perception-rich cobot applications. Typical building blocks:

| Concern | Typical component |
| --- | --- |
| Hardware interface | `ros2_control` hardware plugin or vendor driver (e.g., the Universal Robots ROS 2 driver) |
| Trajectory execution | `JointTrajectoryController` (vendor drivers often provide a speed-scaled variant) |
| Motion planning | MoveIt 2 with collision objects for fixtures and a human-occupancy zone |
| Perception | Depth cameras, safety scanners publishing `sensor_msgs` / custom zone messages |
| Orchestration | Behavior trees (e.g., BehaviorTree.CPP / `py_trees`) or state machines |
| Safety signals | Digital I/O topics; driver state topics for safety mode and protective stop |

**Example**

A minimal rclpy node that publishes a speed fraction derived from a distance topic and calls a driver's speed-slider service. Service names and message types depend on the driver and its version, so check your driver's documentation.

```python
# speed_scaler_node.py
import rclpy
from rclpy.node import Node
from std_msgs.msg import Float32
from ur_msgs.srv import SetSpeedSliderFraction
from ssm import SsmParams, speed_scale


class SpeedScaler(Node):
    def __init__(self):
        super().__init__("speed_scaler")
        self.p = SsmParams()
        self.cli = self.create_client(
            SetSpeedSliderFraction, "/io_and_status_controller/set_speed_slider")
        self.sub = self.create_subscription(
            Float32, "/human_min_distance", self.on_distance, 10)
        self.last_rx = self.get_clock().now()
        self.timer = self.create_timer(0.1, self.watchdog)

    def on_distance(self, msg: Float32):
        self.last_rx = self.get_clock().now()
        self.apply(speed_scale(msg.data, self.p))

    def watchdog(self):
        stale = (self.get_clock().now() - self.last_rx).nanoseconds * 1e-9 > 0.3
        if stale:
            self.apply(0.0)                       # fail safe on sensor timeout

    def apply(self, fraction: float):
        if not self.cli.service_is_ready():
            return
        req = SetSpeedSliderFraction.Request()
        req.speed_slider_fraction = float(max(0.0, min(1.0, fraction)))
        self.cli.call_async(req)


def main():
    rclpy.init()
    rclpy.spin(SpeedScaler())
    rclpy.shutdown()
```

**Key Points**

- ROS 2 DDS communication is not a safety-rated channel. Do not use it as the sole path for a safety function.
- Use a watchdog on every safety-relevant input topic and fail to a safe state on timeout.

### Configuration and Parameter Management

Keep application parameters declarative, versioned, and reviewable:

```yaml
# cell_config.yaml
cell_id: bench_03
payload:
  mass_kg: 1.35
  cog_m: [0.0, 0.0, 0.07]       # must match robot controller payload setting
  tool: "two_finger_gripper_v2"
speeds:
  nominal_mps: 0.50
  handover_mps: 0.15
  collaborative_zone_mps: 0.25
ssm:
  k_h: 1.6
  t_r_s: 0.10
  a_stop_mps2: 2.0              # from measured stopping tests, with margin
  c_m: 0.10
  z_m: 0.15
workspace_bounds_m:
  x: [-0.5, 0.5]
  y: [-0.5, 0.5]
  z: [0.05, 0.60]
```

Practices:

- **Single source of truth:** payload and TCP values in the application must match the robot controller and safety configuration. A mismatch degrades collision detection.
- **Safety configuration checksum:** record the safety configuration checksum or hash in the validation report and verify it at startup. Alert on mismatch.
- **Change control:** treat changes to speeds, payloads, tool geometry, or zones as controlled changes that trigger re-assessment.

### Simulation, Testing, and Virtual Commissioning

#### Layered Test Strategy

| Level | What is tested | Tools |
| --- | --- | --- |
| Unit | Pure logic (SSM math, thresholds, FSM transitions) | `pytest`, mocks of the robot interface |
| Integration | Application against a vendor simulator | URSim or equivalent vendor offline simulators |
| Simulation | Kinematics, reachability, cycle time, collision checking | Gazebo, Isaac Sim, vendor offline-programming tools |
| Hardware-in-the-loop | Real PLC and I/O with simulated robot | PLC test benches |
| On-site validation | Stopping distances, contact force/pressure, zone behavior | Calibrated force/pressure measurement device, stopping-distance tests |

**Example**

```python
# test_ssm.py
import pytest
from ssm import SsmParams, allowed_speed, protective_distance

P = SsmParams()

def test_zero_speed_when_too_close():
    assert allowed_speed(0.20, P) == 0.0

def test_speed_monotonic_in_distance():
    speeds = [allowed_speed(d / 100, P) for d in range(30, 300, 10)]
    assert all(b >= a for a, b in zip(speeds, speeds[1:]))

def test_allowed_speed_respects_protective_distance():
    for d in (0.6, 0.9, 1.5, 2.5):
        v = allowed_speed(d, P)
        assert protective_distance(v, P) <= d + 1e-9 or v == P.v_task

def test_capped_at_task_speed():
    assert allowed_speed(10.0, P) == P.v_task
```

**Key Points**

- Simulation cannot replace on-site validation. Simulators do not reproduce real stopping distances, sensor latency, or body-region contact behavior.
- Measure stopping distance and time at the worst-case payload, extension, and speed, and use the measured values (with margin) as parameters in calculations.

### Validation and Commissioning

A typical validation record includes:

1. **Risk assessment** with all identified hazards, the chosen risk-reduction measure, and residual risk.
2. **Safety configuration report:** limits, zones, safety I/O mapping, checksum, and passwords/access control.
3. **Stopping tests:** stopping distance and time under worst-case conditions for each safety stop type used.
4. **Contact measurement** (for PFL): force and pressure at each identified contact location, compared with the applicable body-region limits.
5. **Sensor verification:** detection capability, response time, and coverage including blind spots and reflective or dark clothing cases for optical sensors.
6. **Functional tests:** E-stop, enabling device, protective stop recovery, power loss and restart, communication loss.
7. **Operator documentation and training records.**

### Cybersecurity and Networking

- Segment the cell network (robot, PLC, cameras) from corporate IT. Use firewalls and allow-lists.
- Disable unused remote-control ports and services. Use role-based access, and protect safety configuration changes with passwords.
- Apply a defense-in-depth model following IEC 62443 concepts (zones and conduits).
- Log all configuration changes, program loads, and mode changes with timestamps and user identity.

### Observability and Operations

Recommended telemetry from a cobot application:

- Safety events: protective stop type, cause code, location in cycle, recovery time.
- Process metrics: cycle time, grasp success rate, handover success rate, retries.
- Machine health: joint temperatures, torque trends, brake test results.
- Human-interaction metrics: zone intrusion counts, average speed scale, nuisance-stop frequency.

High nuisance-stop rates are a design signal: operators begin bypassing or defeating safeguards when stops are frequent. Use telemetry to tune layout, sensor zones, and speed profiles through the formal change process.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assessing the robot rather than the application | Hazards from tool/workpiece missed | Task-based assessment including end-effector and parts |
| Wrong payload/COG in controller | Poor collision detection, spurious or missed stops | Verify with payload identification; sync config |
| Implementing safety logic in non-certified code | Invalid safety claim | Use safety-rated controller/sensors; application only requests |
| Resuming automatically after a protective stop | Unexpected motion near human | Require operator acknowledgement and state validation |
| Using last-known sensor value on data loss | Unsafe speed with stale data | Watchdogs; fail to zero speed |
| Ignoring clamping scenarios | Injuries from trapped body parts | Eliminate pinch points; use quasi-static limits; add guards |
| Not re-validating after changes | Invalidated safety case | Strict change control |
| Optimizing only cycle time | Frequent stops, bypass behavior | Balance with nuisance-stop metrics |

### Deployment Checklist

- [ ] Task-based risk assessment complete and approved
- [ ] Collaborative mode(s) selected per task step and justified
- [ ] Payload, TCP, and tool geometry configured and verified
- [ ] Safety parameters configured, checksum recorded
- [ ] Stopping distance/time measured at worst case
- [ ] Contact force/pressure measured where PFL is claimed
- [ ] Safety sensors validated (coverage, response time)
- [ ] Application handles protective stop, communication loss, and restart
- [ ] Network segmented; access control and logging enabled
- [ ] Operator training and documentation delivered
- [ ] Change-control process established

**Conclusion**

Collaborative robot application development is the discipline of making a human-robot task both productive and demonstrably safe. The robot's inherent safety features are only one input. The application's layout, tooling, motion design, sensing, and software behavior determine the actual risk. Sound practice separates certified safety functions from non-safety application logic, derives speeds and distances from stated models and measured data, treats every safety event as a first-class state in the software, and puts all changes through re-assessment. Behavior of specific robots, drivers, and standards editions varies, so confirm vendor documentation and the applicable standards edition for each deployment.

**Related Topics**

- Risk assessment methodology for machinery (ISO 12100) and task-based hazard analysis
- Functional safety architectures (ISO 13849 PL/Category, IEC 62061 SIL) for robot cells
- Safety-rated sensing: laser scanners, safety vision, radar, and capacitive skins
- Force/torque control and compliance control (impedance and admittance control)
- Behavior trees for robot task orchestration
- ROS 2 `ros2_control` and MoveIt 2 integration
- Robot-PLC integration via PROFINET, EtherNet/IP, and OPC UA
- End-effector design and gripper safety for collaborative use
- Digital twins and virtual commissioning of robot cells
- Industrial cybersecurity for robot cells (IEC 62443)
- Human-robot interaction design: intent communication, lights, audio, and AR interfaces