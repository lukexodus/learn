## PX4 and ArduPilot Architectures


### Overview

**PX4** and **ArduPilot** are the two dominant open-source autopilot stacks. They run on a flight-controller microcontroller and provide sensor drivers, state estimation, cascaded control, navigation and mission logic, failsafes, logging, and external interfaces. Both started in aerial robotics but now support multirotors, fixed-wing aircraft, VTOLs, ground rovers, boats, and (in ArduPilot) submarines, blimps, and antenna trackers.

Their internal architectures take different approaches to the same problem:

- **PX4** is a modular, message-passing system. Independent modules communicate through a publish/subscribe bus called **uORB**.
- **ArduPilot** is a library-centric system with a central cooperative scheduler. Vehicle firmwares are assembled from shared libraries over a **hardware abstraction layer (AP_HAL)**.

**Version snapshot** (verify before depending on any detail, since both projects change continuously):

- ArduPilot 4.7.0 was released as the stable version for multicopters and traditional helicopters on 21 July 2026. Plane, Rover, Sub, and Tracker 4.7.1 followed on 4 September 2026. The 4.7 release notes warn of a large number of parameter renames. ArduPilot also replaced the Plane `ARMING_CHECK` parameter with `ARMING_SKIPCHK`.
- The PX4 v1.17 release notes describe it as building on v1.16, with refinements to MAVLink, RC handling, logging, failsafes, and rovers. The notes also warn upgraders to check RC deadzones, update ground stations or companions that rely on MAVLink v1, and verify magnetometer configuration. The page carries a banner saying it is documented on an alpha/beta release branch, so confirm tagged stable status before relying on it. The PX4 main-branch ROS 2 documentation already references v1.18.

**Key Points**

- PX4 splits into a **flight stack** (estimation and control) and a **middleware** layer (drivers, uORB, external communication, simulation). The middleware is a general robotics layer that could support any autonomous robot.
- ArduPilot divides into **vehicle code**, **shared libraries**, **AP_HAL**, **tools**, and **external support code** such as ChibiOS, DroneCAN, and MAVLink.
- PX4 uses **event-driven, topic-triggered execution** on tasks and work queues. ArduPilot uses a **fixed-rate scheduler** with a fast main loop plus supporting threads.
- PX4 is licensed under BSD 3-Clause. ArduPilot is licensed under GPLv3. This has real consequences for proprietary derivatives (not legal advice).
- Both are typically used as the **low-level real-time layer** beneath a higher-level companion-computer stack (for example ROS 2), connected through MAVLink or DDS.

### Architectural Philosophy at a Glance

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 490" width="900" height="490" role="img" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>PX4 versus ArduPilot Layered Architecture (svg_diagram)</title>
<rect width="900" height="490" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">PX4 versus ArduPilot Layered Architecture (svg_diagram)</text>
<rect x="30" y="40" width="840" height="46" rx="6" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="450" y="60" text-anchor="middle" fill="#111111" font-weight="bold">External interfaces</text>
<text x="450" y="78" text-anchor="middle" fill="#111111">MAVLink (GCS, companion) | DDS bridge (uXRCE-DDS client) | DroneCAN peripherals</text>
<text x="230" y="112" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">PX4</text>
<text x="670" y="112" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">ArduPilot</text>
<rect x="30" y="122" width="400" height="56" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="230" y="144" text-anchor="middle" fill="#111111">Modules: commander, navigator, ekf2, mc_pos/att/rate_control,</text>
<text x="230" y="162" text-anchor="middle" fill="#111111">control_allocator, flight_mode_manager, mavlink, logger</text>
<rect x="30" y="198" width="400" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="230" y="220" text-anchor="middle" fill="#111111" font-weight="bold">uORB publish/subscribe bus</text>
<text x="230" y="238" text-anchor="middle" fill="#111111">shared memory in a single address space</text>
<rect x="30" y="274" width="400" height="56" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="230" y="296" text-anchor="middle" fill="#111111">Drivers and platform layer</text>
<text x="230" y="314" text-anchor="middle" fill="#111111">work queues, parameters, ULog, px4_platform</text>
<rect x="30" y="350" width="400" height="56" rx="6" fill="#eceff1" stroke="#455a64" />
<text x="230" y="372" text-anchor="middle" fill="#111111">RTOS: NuttX on flight controllers</text>
<text x="230" y="390" text-anchor="middle" fill="#111111">POSIX (Linux, macOS) for SITL and companion builds</text>
<rect x="30" y="426" width="400" height="44" rx="6" fill="#fafafa" stroke="#607d8b" />
<text x="230" y="453" text-anchor="middle" fill="#111111">Hardware: IMU, baro, mag, GNSS, ESC and servo outputs, CAN</text>
<rect x="470" y="122" width="400" height="56" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="670" y="144" text-anchor="middle" fill="#111111">Vehicle code: ArduCopter, ArduPlane, Rover, ArduSub,</text>
<text x="670" y="162" text-anchor="middle" fill="#111111">Blimp, AntennaTracker (modes, parameters, GCS glue)</text>
<rect x="470" y="198" width="400" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="670" y="220" text-anchor="middle" fill="#111111">Shared libraries: AP_AHRS, EKF3, AC_AttitudeControl,</text>
<text x="670" y="238" text-anchor="middle" fill="#111111">AP_Motors, AP_Scheduler (direct calls, singletons)</text>
<rect x="470" y="274" width="400" height="56" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="670" y="296" text-anchor="middle" fill="#111111" font-weight="bold">AP_HAL interface</text>
<text x="670" y="314" text-anchor="middle" fill="#111111">scheduler, UART, I2C/SPI, storage, RC in/out</text>
<rect x="470" y="350" width="400" height="56" rx="6" fill="#eceff1" stroke="#455a64" />
<text x="670" y="372" text-anchor="middle" fill="#111111">HAL backends: ChibiOS (STM32), Linux,</text>
<text x="670" y="390" text-anchor="middle" fill="#111111">ESP32, SITL</text>
<rect x="470" y="426" width="400" height="44" rx="6" fill="#fafafa" stroke="#607d8b" />
<text x="670" y="453" text-anchor="middle" fill="#111111">Hardware: IMU, baro, mag, GNSS, ESC and servo outputs, CAN</text>
<line x1="230" y1="178" x2="230" y2="196" stroke="#37474f" stroke-width="2" marker-end="url(#ap)" />
<line x1="230" y1="254" x2="230" y2="272" stroke="#37474f" stroke-width="2" marker-end="url(#ap)" />
<line x1="230" y1="330" x2="230" y2="348" stroke="#37474f" stroke-width="2" marker-end="url(#ap)" />
<line x1="230" y1="406" x2="230" y2="424" stroke="#37474f" stroke-width="2" marker-end="url(#ap)" />
<line x1="670" y1="178" x2="670" y2="196" stroke="#37474f" stroke-width="2" marker-end="url(#ap)" />
<line x1="670" y1="254" x2="670" y2="272" stroke="#37474f" stroke-width="2" marker-end="url(#ap)" />
<line x1="670" y1="330" x2="670" y2="348" stroke="#37474f" stroke-width="2" marker-end="url(#ap)" />
<line x1="670" y1="406" x2="670" y2="424" stroke="#37474f" stroke-width="2" marker-end="url(#ap)" />
<text x="450" y="484" text-anchor="middle" fill="#111111" font-style="italic">PX4 decouples modules through a message bus; ArduPilot composes libraries through a scheduler and a HAL.</text>
</svg>

| Dimension | PX4 | ArduPilot |
| --- | --- | --- |
| License | BSD 3-Clause | GPLv3 |
| Primary composition mechanism | Modules exchanging uORB messages | Libraries called from vehicle code and scheduler tasks |
| Execution model | Tasks and work queues, mostly triggered by topic updates | Fixed-rate cooperative scheduler plus helper threads |
| Hardware portability layer | Platform layer (NuttX, POSIX, and others) with board configs | AP_HAL with backends (ChibiOS, Linux, ESP32, SITL) |
| State sharing | Topics (copy semantics, multi-instance) | Singletons and shared objects (direct reads) |
| Estimator | `ekf2` (EKF with multiple instances) | `AP_AHRS` front end over DCM and EKF3 (multiple lanes) |
| Parameter system | Parameter definitions with generated metadata | `AP_Param` tree defined in `var_info` tables |
| Onboard scripting | No runtime comparable to Lua scripting [Unverified for newest release] | Lua scripting via `AP_Scripting` |
| Log format | ULog (`.ulg`) | DataFlash binary (`.bin`) |
| Native ROS 2 path | uXRCE-DDS client exposing uORB topics | Optional `AP_DDS` library (not in standard builds) |
| Typical ground station | QGroundControl | Mission Planner, QGroundControl, MAVProxy |

### PX4 Architecture

#### Layers and Execution Model

PX4 consists of two main layers: the **flight stack** (a collection of guidance, navigation, and control algorithms for autonomous drones) and the **middleware**. The middleware is a general robotics layer made mainly of device drivers, external communication links (companion computer, GCS), the uORB message bus, and a simulation layer that lets flight code run on a desktop OS against a modeled vehicle. The design is reactive: modules respond to incoming data and can handle varying workload. Message update rates can be inspected live with `uorb top`.

Inter-module communication through uORB is based on shared memory, and the whole middleware runs in a single address space. NuttX is the primary RTOS on flight-control boards. The system is designed so modules could run in separate address spaces with limited changes, namely to uORB, the parameter interface, dataman, and perf. A module can run as its own task (own stack and priority) or, more commonly for periodic and topic-driven logic, as a **work item** on a shared **work queue**.

| Execution style | Description | Typical use |
| --- | --- | --- |
| Task | Dedicated thread with its own stack and priority | Long-running or blocking modules (for example `mavlink` instances) |
| Scheduled work item | Runs on a work queue at a fixed interval | Periodic sensors and monitors |
| Callback work item | Runs on a work queue when a subscribed topic updates | Control loops driven by gyro or estimator output |
| Shared work queues | A small number of threads (for example for rate control, navigation and controllers, per-bus drivers, low-priority tasks) serve many work items | Keeps thread count low and makes timing predictable |

Rate controllers are typically triggered by new angular-velocity data, so the sensor sample rate effectively drives the inner loop [Version-dependent; check `IMU_GYRO_RATEMAX` and related parameters].

#### uORB

**uORB** is PX4's publish/subscribe message bus: a **topic** is a typed struct defined in a `.msg` file, publishers write to it, and subscribers read the latest value or (for queued topics) a short history.

Key properties:

- **Typed, generated structs.** Each `.msg` file generates a C/C++ struct used by `uORB::Publication<T>` and `uORB::Subscription`.
- **Latest-value semantics by default.** Subscribers get the most recent sample, which suits control loops where stale data is worthless. Topics can be declared with a queue depth for events that must not be lost.
- **Multi-instance topics.** Redundant sensors publish the same topic type with different instance indices (for example `sensor_accel` instance 0, 1, 2), and selection or voting modules consume them.
- **Timestamps in microseconds** inside each message.
- **Zero-copy-ish, in-process.** Because everything lives in one address space, delivery is a memory copy and a wake-up signal, with no serialization.

**Example** (a message definition)



```
# my_status.msg
uint64 timestamp          # time since system start (microseconds)
float32 value
uint8 mode
uint8 MODE_IDLE = 0
uint8 MODE_ACTIVE = 1
```

The `msg/` build list must include the new file. The same definitions are exported for ROS 2 consumers (see the uXRCE-DDS section).

#### Flight Stack Module Map (Multicopter)

```mermaid
flowchart LR
    subgraph Sensing["Sensing"]
        IMU["IMU, baro, mag drivers"] --> SEN["sensors: selection and voting"]
        GNSS["GNSS and other aiding drivers"] --> EKF
        SEN --> EKF["ekf2: state estimator"]
    end
    EKF -->|"vehicle_attitude, vehicle_local_position"| FMM["flight_mode_manager: setpoint generation"]
    NAV["navigator: missions, RTL, loiter"] -->|"position_setpoint_triplet"| FMM
    CMD["commander: arming, modes, failsafes"] -->|"vehicle_status, vehicle_control_mode"| FMM
    FMM -->|"trajectory_setpoint"| MPC["mc_pos_control"]
    MPC -->|"vehicle_attitude_setpoint"| MAC["mc_att_control"]
    MAC -->|"vehicle_rates_setpoint"| MRC["mc_rate_control"]
    MRC -->|"vehicle_torque_setpoint, vehicle_thrust_setpoint"| CA["control_allocator"]
    CA -->|"actuator_motors, actuator_servos"| OUT["Output drivers: DShot, PWM, CAN"]
    MAV["mavlink and uxrce_dds_client"] <--> CMD
    LOG["logger: ULog"] -.records.-> EKF
```

Module roles:

| Module | Responsibility |
| --- | --- |
| `sensors` | Aggregates raw sensor topics, applies calibration, handles redundancy selection |
| `ekf2` | Fuses IMU, GNSS, barometer, magnetometer, optical flow, vision, and range data into attitude, velocity, and position estimates |
| `commander` | Arming and disarming, mode state machine, failsafe decisions, preflight checks |
| `navigator` | Mission execution, return-to-launch, loiter, takeoff, and landing logic |
| `flight_mode_manager` | Runs flight tasks that produce trajectory setpoints for the active mode |
| `mc_pos_control`, `mc_att_control`, `mc_rate_control` | Multicopter cascade: position/velocity, attitude, angular rate |
| `fw_*` modules | Fixed-wing attitude and position/energy control |
| `vtol_att_control` | Transition logic and blending for VTOL aircraft |
| `control_allocator` | Maps desired torque and thrust to individual actuator commands |
| `mavlink` | MAVLink protocol streams, command handling |
| `uxrce_dds_client` | Bridges uORB topics to DDS via a micro XRCE-DDS agent |
| `logger` | High-rate ULog recording to SD card or over MAVLink |

Module names, topic names, and structure shift between releases, so treat this map as a representative model and confirm against the version you build.

#### Multicopter Control Cascade

The cascade nests faster inner loops inside slower outer loops:

$$\begin{aligned}
\mathbf{v}^{*} &= K_{p}^{pos}\,(\mathbf{p}^{*}-\mathbf{p}) \\
\mathbf{a}^{*} &= \mathrm{PID}^{vel}\,(\mathbf{v}^{*}-\mathbf{v}) \\
\mathbf{q}^{*} &= \Phi(\mathbf{a}^{*},\psi^{*}) \\
\boldsymbol{\omega}^{*} &= K_{p}^{att}\,\mathrm{vec}\!\left(\mathbf{q}^{-1}\otimes\mathbf{q}^{*}\right) \\
\boldsymbol{\tau}^{*} &= \mathrm{PID}^{rate}\,(\boldsymbol{\omega}^{*}-\boldsymbol{\omega})
\end{aligned}$$

Here $\Phi$ converts the desired acceleration and yaw into a target attitude by aligning the thrust vector, and $\mathrm{vec}(\cdot)$ extracts the vector part of the error quaternion (up to scaling conventions). The rate loop uses a discrete PID with derivative on measurement to avoid derivative kick:

$$u_k = K_p e_k + K_i T_s \sum_{j\le k} e_j - K_d\,\frac{y_k - y_{k-1}}{T_s}$$

A common design rule is to keep each inner loop several times faster than the loop outside it, so the outer loop sees the inner loop as nearly ideal. Typical rates are on the order of a few hundred hertz to over a kilohertz for the rate loop, and tens to a hundred hertz for position control. Actual rates depend on the board, IMU, and configuration.

#### Control Allocation

PX4's `control_allocator` replaced the older mixer system in recent releases [Verify the removal timeline for your version]. It treats actuator mapping as a linear problem:

$$\mathbf{v} = B\,\mathbf{u}, \qquad \mathbf{u} = B^{+}\mathbf{v}, \qquad B^{+} = B^{\top}\left(B B^{\top}\right)^{-1}$$

where $\mathbf{v}$ holds the desired virtual controls (roll, pitch, yaw torque and thrust), $\mathbf{u}$ the actuator commands, and $B$ the effectiveness matrix derived from the airframe geometry. When commands exceed actuator limits, the allocator redistributes or prioritizes (for example, protecting roll and pitch authority over yaw). A generic allocation framework supports multirotors, fixed-wings, VTOLs, and custom vehicles by changing the effectiveness matrix rather than the controller code.

#### Estimation and Sensor Handling

`ekf2` is an extended Kalman filter with roughly two dozen states, including attitude quaternion, velocity, position, gyro and accelerometer biases, earth and body magnetic fields, and wind. The filter selects and fuses available aiding sources and can run multiple instances on different IMU or magnetometer combinations so a bad sensor can be isolated. A sensor-selection stage chooses between redundant sensor instances. The estimator publishes validity flags and test ratios; `commander` uses them to decide on failsafes.

#### Commander, Navigator, and Failsafes

`commander` owns the arming state machine and the **mode state machine**. A failsafe framework maps conditions (RC loss, data-link loss, offboard loss, low battery, geofence breach, estimator failure) to actions (warn, hold, return, land, terminate). Parameters such as `COM_RC_LOSS_T`, `COM_OF_LOSS_T`, `NAV_DLL_ACT`, and `COM_LOW_BAT_ACT` configure the behavior. Parameter names and defaults are version-dependent.

Recent releases also support **external modes** that register a mode with PX4 from a companion computer through the PX4 ROS 2 interface library [Verify availability and maturity for your version]. The architectural point is that a mode can be implemented outside the flight controller while PX4 retains failsafe authority.

#### Parameters, Startup, and Board Configuration

- **Parameters** are declared in code or in `module.yaml` files, compiled into metadata, stored in flash or on SD, and edited via QGroundControl or the shell (`param set`, `param show`).
- **Startup** is script-driven (`rcS` and airframe files in ROMFS). An airframe selection determines which modules start and with which defaults.
- **Board configuration** lives under `boards/<vendor>/<board>/` with a `.px4board` Kconfig file selecting modules and drivers, plus NuttX configuration and board-specific init scripts.

#### Logging

The `logger` module writes **ULog** files with topic definitions, timestamped samples, parameters, and messages. Because uORB topics are the system's data model, anything published can be logged by name and rate. Analysis tools include Flight Review, `pyulog`, and PlotJuggler.

#### External Interfaces

**MAVLink** is a lightweight message protocol used between flight controllers, ground stations, and companion computers. PX4 implements it in the `mavlink` module with multiple instances and configurable stream sets.

**uXRCE-DDS** is the native ROS 2 path. PX4 uses an eProsima Micro XRCE-DDS implementation that lets uORB messages be published and subscribed on a companion computer as ROS 2 topics. A uXRCE-DDS client runs on PX4 and connects to a Micro XRCE-DDS Agent on the companion, which acts as the client's proxy in the DDS/ROS 2 network. This replaced the Fast-RTPS bridge used in v1.13. ROS 2 applications must be built against the same message definitions that the firmware was built with. These are exported to matching branches of the `px4_msgs` repository, and branches correspond to PX4 releases. The simulator starts the client automatically, connecting to UDP port 8888 on localhost. The agent version must be compatible with the client's XRCE-DDS version.

**Example** (companion setup)

```bash
# On the companion computer (binary name depends on how the agent was installed)
MicroXRCEAgent udp4 -p 8888
# or over a serial link
MicroXRCEAgent serial --dev /dev/ttyUSB0 -b 921600

# ROS 2 workspace with matching message definitions
git clone https://github.com/PX4/px4_msgs.git      # select the branch matching your PX4 release
colcon build
ros2 topic list                                     # expect /fmu/out/... and /fmu/in/... topics
```

**Example** (ROS 2 offboard position hold, simplified)

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, ReliabilityPolicy, DurabilityPolicy, HistoryPolicy
from px4_msgs.msg import OffboardControlMode, TrajectorySetpoint, VehicleCommand

class OffboardDemo(Node):
    def __init__(self):
        super().__init__("offboard_demo")
        qos = QoSProfile(reliability=ReliabilityPolicy.BEST_EFFORT,
                         durability=DurabilityPolicy.TRANSIENT_LOCAL,
                         history=HistoryPolicy.KEEP_LAST, depth=1)
        self.mode_pub = self.create_publisher(OffboardControlMode, "/fmu/in/offboard_control_mode", qos)
        self.sp_pub = self.create_publisher(TrajectorySetpoint, "/fmu/in/trajectory_setpoint", qos)
        self.cmd_pub = self.create_publisher(VehicleCommand, "/fmu/in/vehicle_command", qos)
        self.count = 0
        self.timer = self.create_timer(0.1, self.tick)      # 10 Hz, above the 2 Hz minimum

    def now_us(self):
        return int(self.get_clock().now().nanoseconds / 1000)

    def tick(self):
        mode = OffboardControlMode()
        mode.position = True
        mode.timestamp = self.now_us()
        self.mode_pub.publish(mode)

        sp = TrajectorySetpoint()
        sp.position = [0.0, 0.0, -5.0]     # NED frame: negative z is up
        sp.yaw = 0.0
        sp.timestamp = self.now_us()
        self.sp_pub.publish(sp)

        if self.count == 10:               # stream first, then switch mode and arm
            self.send_cmd(VehicleCommand.VEHICLE_CMD_DO_SET_MODE, 1.0, 6.0)
            self.send_cmd(VehicleCommand.VEHICLE_CMD_COMPONENT_ARM_DISARM, 1.0)
        self.count += 1

    def send_cmd(self, command, p1=0.0, p2=0.0):
        msg = VehicleCommand()
        msg.command = command
        msg.param1, msg.param2 = p1, p2
        msg.target_system = msg.source_system = 1
        msg.target_component = msg.source_component = 1
        msg.from_external = True
        msg.timestamp = self.now_us()
        self.cmd_pub.publish(msg)

def main():
    rclpy.init()
    rclpy.spin(OffboardDemo())

if __name__ == "__main__":
    main()
```

Notes:

- Offboard control requires a continuous stream of setpoints and an `OffboardControlMode` heartbeat (above roughly 2 Hz) before and during the mode. If the stream stops, PX4 triggers its offboard-loss failsafe.
- PX4 uses **NED/FRD** frames, while ROS conventionally uses **ENU/FLU**. Convert at the boundary.
- Message field names and versioned topic names (for example suffixes on `vehicle_status`) change between releases. Always build against the `px4_msgs` branch that matches the firmware.

#### Extending PX4: A Minimal Module

**Example**

```cpp
// src/modules/my_module/my_module.cpp (boilerplate for ModuleBase omitted)
#include <px4_platform_common/px4_work_queue/ScheduledWorkItem.hpp>
#include <uORB/Publication.hpp>
#include <uORB/SubscriptionInterval.hpp>
#include <uORB/topics/vehicle_local_position.h>
#include <uORB/topics/my_status.h>

void MyModule::Run()
{
    if (should_exit()) {
        ScheduleClear();
        exit_and_cleanup();
        return;
    }

    vehicle_local_position_s lpos;

    if (_lpos_sub.update(&lpos)) {            // true only when a new sample arrived
        my_status_s out{};
        out.timestamp = hrt_absolute_time();
        out.value = lpos.z * _param_my_gain.get();
        _pub.publish(out);
    }
}
```

Registration steps:

1. Add `my_status.msg` to the message list.
2. Add the module directory with a `CMakeLists.txt` using `px4_add_module`, plus a Kconfig entry.
3. Enable it in the board's `.px4board` file.
4. Start it from an init script or the shell.

The `examples/` tree in the PX4 repository contains complete work-item templates with the module boilerplate.

#### Build and Simulation

```bash
git clone https://github.com/PX4/PX4-Autopilot.git --recursive
cd PX4-Autopilot
bash ./Tools/setup/ubuntu.sh
make px4_sitl gz_x500              # SITL with a Gazebo-simulated quadrotor
make px4_fmu-v6x_default           # build firmware for a hardware target
make px4_fmu-v6x_default upload    # flash over USB
```

Target names depend on the board and simulator versions.

### ArduPilot Architecture

#### Code Organization

ArduPilot's structure has five parts: vehicle code, shared libraries, the hardware abstraction layer, tools, and external support code. The vehicle directories define each firmware (Plane, Copter, Rover, Sub, Blimp, and AntennaTracker). The libraries are shared among all vehicle types and include sensor drivers, attitude and position estimation (the EKF), and control code. External support code imported as git submodules includes ChibiOS (RTOS for STM32 boards), DroneCAN (the CAN bus implementation), and the MAVLink protocol and code generator.

A repository layout summary:

| Path | Contents |
| --- | --- |
| `ArduCopter/`, `ArduPlane/`, `Rover/`, `ArduSub/`, `Blimp/`, `AntennaTracker/` | Vehicle code: modes (`mode_*.cpp`), parameters, GCS interface, scheduler task table, and a `wscript` listing required libraries |
| `libraries/AP_*` | General libraries (GPS, barometer, AHRS, logger, scripting, and many more) |
| `libraries/AC_*` | Mostly Copter-oriented control libraries (PID, waypoint navigation), also used by QuadPlane |
| `libraries/AR_*` | Rover-specific libraries (motors, waypoint navigation) |
| `libraries/AP_HAL*` | HAL interface plus backends: ChibiOS, Linux, ESP32, SITL |
| `libraries/GCS_MAVLink/` | MAVLink ground-station interface |
| `libraries/SITL/` | Simulation backends and physics models |
| `Tools/AP_Periph/` | Firmware for CAN peripherals |
| `Tools/autotest/` | SITL-based integration test framework |

The build system is Waf.

#### HAL and Threading Model

`AP_HAL` is a top-level interface defining how the rest of the code reaches board features. Each platform provides a backend: ChibiOS for STM32 boards, ESP32, Linux boards, and SITL. All portable code uses HAL abstractions such as `AP_HAL::millis()` and `AP_HAL::micros()` instead of platform-specific timing calls.

A typical ChibiOS-based firmware runs these execution contexts:

| Context | Role |
| --- | --- |
| **Main thread** | Runs the scheduler: the fast loop and the periodic task table |
| **Timer thread** | High-rate periodic callbacks (about 1 kHz) registered by drivers |
| **IO thread** | Lower-priority work: storage writes, log flushing, and similar |
| **Per-bus device threads** | SPI and I2C bus threads run device periodic callbacks, such as IMU sampling |
| **UART and RC threads** | Serial and RC input and output handling |

The exact thread inventory and priorities are board- and version-dependent. Sensor drivers register periodic callbacks on their bus thread, so IMU data can be sampled and filtered at high rates independently of the main-loop rate.

#### Scheduler and Main Loop

ArduPilot's `AP_Scheduler` runs a **task table** where each entry gives a function, a target rate, a maximum allowed runtime, and a priority. Vehicle code additionally defines **fast tasks** that run on every main-loop iteration. The main loop is synchronized to IMU data availability.

```mermaid
flowchart TD
    W["Wait for new IMU sample at loop rate"] --> F1["Fast tasks: ins update"]
    F1 --> F2["AHRS and EKF update"]
    F2 --> F3["Attitude and rate controller"]
    F3 --> F4["Motors mixing and output"]
    F4 --> F5["Fast logging"]
    F5 --> S{"Time left in this loop slice?"}
    S -- "yes" --> T["Run due scheduled tasks by priority and rate"]
    S -- "no" --> W
    T --> T1["50 Hz: position control, mode update, GPS, GCS"]
    T --> T2["10 Hz and slower: battery, compass, logging, scripting"]
    T1 --> W
    T2 --> W
```

**Example** (illustrative task-table style; values vary by version)

```cpp
const AP_Scheduler::Task Copter::scheduler_tasks[] = {
    //         function          rate_hz  max_time_us  priority
    SCHED_TASK(rc_loop,              100,      130,       3),
    SCHED_TASK(throttle_loop,         50,       75,       6),
    SCHED_TASK(update_batt_compass,   10,      120,      15),
    SCHED_TASK(run_nav_updates,       50,      100,      18),
    // ... many more entries
};
```

The loop rate is configurable (`SCHED_LOOP_RATE`), and defaults differ by vehicle: Copter commonly runs the main loop at 400 Hz, while Plane and Rover typically use lower rates [Version-dependent]. Because scheduled tasks share the main thread cooperatively, each task must finish within its time budget, and the scheduler logs overruns.

#### Frontend and Backend Pattern, Singletons

ArduPilot libraries commonly follow a **frontend/backend** pattern. A frontend class (for example `AP_GPS`, `AP_Baro`, `AP_InertialSensor`) owns parameters, state, and a public API. Backend classes implement individual hardware drivers. Frontends are typically **singletons** accessed through `AP::gps()`, `AP::baro()`, `AP::ahrs()`, and similar accessors. Data sharing is mostly through direct reads of shared objects rather than message passing.

Consequences:

- **Low overhead and simple call graphs.** There is no publish/subscribe indirection, which keeps the code compact and efficient on small MCUs.
- **Tighter coupling.** A new consumer of data calls the library directly, and dependencies are compile-time. Runtime replacement of modules is not a design goal.
- **Feature selection at compile time.** Boards and custom builds select features, so firmware size and capabilities are tuned per target.

#### Parameters: `AP_Param`

Parameters are defined in static `var_info` tables and arranged in a tree. Structured comments above each entry generate documentation and ground-station metadata.

**Example**

```cpp
const AP_Param::GroupInfo AP_MyLib::var_info[] = {
    // @Param: ENABLE
    // @DisplayName: My feature enable
    // @Description: Enable or disable the feature
    // @Values: 0:Disabled,1:Enabled
    // @User: Standard
    AP_GROUPINFO_FLAGS("ENABLE", 1, AP_MyLib, _enable, 0, AP_PARAM_FLAG_ENABLE),

    AP_GROUPEND
};
```

Parameter names change between releases, and the 4.7 series included many renames. When maintaining configuration files across versions, diff parameter sets rather than assuming names are stable.

#### Estimation

`AP_AHRS` is a front end that chooses among estimators. The primary one is **EKF3** (an extended Kalman filter, with approximately two dozen states like PX4's), and **DCM** (a lightweight complementary-style attitude estimator) acts as a fallback. EKF3 can run multiple **lanes**, typically one per IMU, and a lane-switching logic selects the healthiest. External AHRS integrations let a separate INS supply navigation data. The estimator output feeds the control libraries directly.

#### Control

Copter's cascade is conceptually the same as PX4's: position controller, velocity controller, acceleration-to-attitude mapping, attitude controller, rate controller, and motor mixer. In ArduPilot these are library classes (for example `AC_PosControl`, `AC_AttitudeControl_Multi`, `AP_MotorsMatrix`, `AC_PID`) invoked by the vehicle code. Plane uses **TECS** (total energy control system) for coupled speed and altitude control, a navigation controller for lateral guidance, and separate roll, pitch, and yaw controllers. **QuadPlane** integrates VTOL control from the Copter libraries into Plane.

#### Modes, Missions, and Failsafes

Each flight mode is a class (files `mode_*.cpp`) implementing `init()`, `run()`, and related methods. Missions are handled by `AP_Mission`. Failsafes cover RC or throttle loss, GCS loss, battery, EKF failures, and geofence breaches. Typical Copter parameters are `FS_THR_ENABLE`, `FS_GCS_ENABLE`, `FS_EKF_ACTION`, `BATT_FS_LOW_ACT`, and `FENCE_ENABLE` [names are version-dependent]. Arming checks are centralized in `AP_Arming`.

#### Lua Scripting

`AP_Scripting` embeds a Lua interpreter that runs sandboxed scripts from the SD card with bindings to vehicle state, parameters, and some control functions. It enables behaviors such as custom flight logic, peripheral drivers, and automation without rebuilding firmware.

**Example**

```lua
-- APM/scripts/rel_alt_report.lua
local function update()
  local d = ahrs:get_relative_position_D_home()   -- down distance from home (nil if unknown)
  if d then
    gcs:send_text(6, string.format("Rel alt: %.1f m", -d))   -- severity 6 = info
  end
  return update, 1000                              -- run again in 1000 ms
end

return update, 1000
```

Enable scripting with `SCR_ENABLE = 1` and reboot. Scripts share the CPU with flight tasks, so their time and memory use are bounded by `SCR_*` parameters. Keep scripts light and avoid placing safety-critical logic in them without thorough testing.

#### Logging

`AP_Logger` writes a binary **DataFlash** log with message formats defined in code, recorded at configurable rates and optionally with batch-sampled raw IMU data for post-flight spectral analysis. Analysis tools include Mission Planner, MAVExplorer, and UAV Log Viewer.

#### External Interfaces

**MAVLink** is implemented in `GCS_MAVLink` with one handler per serial or network channel. Guided mode and related commands let a companion computer provide position, velocity, or attitude targets.

**DroneCAN** is the CAN-bus protocol used for sensors, ESCs, and peripherals. `AP_Periph` provides firmware for CAN peripherals.

**DDS (ROS 2)** is supported through the `AP_DDS` library using Micro XRCE-DDS. It is **not part of the standard ArduPilot build**: you enable it through the custom build server (select MicroXRCE DDS support) or the `--enable-DDS` Waf flag. A micro-ROS agent (or XRCE-DDS agent) runs on the companion computer, and the flight controller connects over serial, UDP, or Ethernet (Ethernet is supported from ArduPilot 4.5). DDS message types follow OMG IDL files, and the `DDS_ENABLE` parameter turns the client on.

**Example**

```bash
# Build firmware with DDS support
./waf configure --board CubeOrange --enable-DDS
./waf copter

# Flight controller parameters (verify names for your release)
#   DDS_ENABLE   = 1
#   DDS_UDP_PORT = 2019        (when using Ethernet or UDP)

# On the companion computer
ros2 run micro_ros_agent micro_ros_agent udp4 -p 2019
ros2 topic list
```

#### Build, SITL, and Board Support

```bash
git clone --recurse-submodules https://github.com/ArduPilot/ardupilot.git
cd ardupilot
Tools/environment_install/install-prereqs-ubuntu.sh -y
. ~/.profile

# Software-in-the-loop simulation
Tools/autotest/sim_vehicle.py -v ArduCopter --console --map

# Build for hardware
./waf configure --board CubeOrange
./waf copter
```

Board support is mostly declarative. Each ChibiOS board has a `hwdef.dat` file (plus a bootloader variant) describing pins, buses, sensors, and peripherals, from which board-specific code is generated. This makes porting to a new flight-controller board largely a configuration exercise.

### Comparative Analysis

#### Component Model Perspective

| Question | PX4 | ArduPilot |
| --- | --- | --- |
| What is a "component"? | A module (task or work item) with declared topics and parameters | A library class or vehicle-level function wired into the scheduler |
| How do components communicate? | Typed pub/sub topics (copy semantics, multi-instance) | Direct calls and shared singleton state |
| How are they composed? | Runtime startup scripts and board configuration | Compile-time selection and parameters |
| Fault isolation | Logical isolation by topics (single address space, so no memory protection between modules) | No isolation within the main firmware (shared memory, cooperative scheduling) |
| Observability | Topic-level introspection (`uorb top`), uniform logging of any topic | Logged messages defined per subsystem, scripting hooks |
| Extensibility | Add modules and topics, external modes over ROS 2 | Add libraries, Lua scripts, user hooks |

Neither system provides separate-process isolation or memory protection between components in the main flight firmware. Both rely on code review, testing, and watchdogs for safety.

#### Strengths and Trade-offs

| Aspect | PX4 | ArduPilot |
| --- | --- | --- |
| Modularity and decoupling | High (message bus) | Moderate (library layering) |
| Runtime overhead | Small copy and wake-up cost per topic | Minimal (direct calls) |
| Analyzability of timing | Event-driven, so latency depends on topic chains and queue scheduling | Fixed task table with explicit time budgets simplifies reasoning |
| Vehicle breadth | Strong in multirotor, fixed-wing, and VTOL; rover support evolving | Very broad (copter, heli, plane, quadplane, rover, boat, sub, blimp, tracker) |
| Customization without rebuilding | Parameters and external ROS 2 modes | Parameters and Lua scripts |
| Commercial integration | Permissive BSD license eases proprietary derivatives | GPLv3 requires compliance for distributed derivatives |
| Ecosystem tooling | QGroundControl, Flight Review, MAVSDK, ROS 2 interface libraries | Mission Planner, MAVProxy, large parameter and community knowledge base |

#### Deriving Generic Design Lessons

1. **Separate fast, safety-critical loops from slow, flexible logic.** Stabilization and failsafes stay on the MCU; perception and planning run on a companion computer.
2. **Use a message bus when many consumers need the same data** (PX4's approach), and use direct calls when the dependency is intrinsic and the overhead matters (ArduPilot's approach).
3. **Make time budgets explicit** (ArduPilot's task table) or **drive loops by data arrival** (PX4's callback work items).
4. **Define redundancy at the sensor and estimator level** with multiple instances or lanes and an explicit selector.
5. **Centralize arming checks and failsafes** so the safety policy is auditable.

### Companion Computer and System-Level Integration

```mermaid
flowchart LR
    subgraph FC["Flight controller MCU"]
        A["PX4 or ArduPilot firmware"]
    end
    subgraph CC["Companion computer"]
        BR["Bridge: XRCE-DDS agent, micro-ROS agent, or MAVLink router"]
        R["ROS 2 nodes: perception, planning, mission logic"]
        BR <--> R
    end
    A <-->|"serial, UDP, or Ethernet"| BR
    A <-->|"MAVLink over telemetry radio"| GCS["Ground station: QGroundControl or Mission Planner"]
    R -->|"cloud uplink"| CL["Fleet and cloud services"]
```

**Integration options**

| Path | Description | Notes |
| --- | --- | --- |
| **MAVLink** (both) | Mature, vehicle-agnostic. Works with MAVSDK, MAVROS, and pymavlink. | Hand-defined messages, limited to the MAVLink message set. Mind MAVLink version and signing options. |
| **DDS** (PX4 native, ArduPilot optional) | ROS 2 topics mirror internal data. | PX4 exposes uORB topics, so the interface tracks firmware internals and needs matching message definitions. ArduPilot needs a DDS-enabled build. |
| **External flight modes** (PX4) | Mode logic implemented in ROS 2 with PX4 retaining failsafe authority | Verify availability for your version. |
| **Guided mode / Lua** (ArduPilot) | External setpoints or onboard scripted behavior | Lua is bounded by scheduler budgets. |

**Integration guidelines**

- **Treat the link as unreliable.** Both stacks have link-loss and offboard-loss failsafes. Configure them explicitly and test them in simulation and on the bench.
- **Mind frames and units.** The autopilots use NED conventions, while ROS commonly uses ENU. Place conversions in one bridging layer.
- **Time synchronization.** Use timestamps from the bridge's time-sync mechanism and avoid mixing clocks. For perception-heavy systems, synchronize companion and flight-controller clocks and record both sides.
- **Version pinning.** PX4 message definitions and ArduPilot parameter names change between releases. Pin firmware, message packages, and parameter files together and review release notes before upgrades.
- **Define authority.** Decide which side owns arming, mode changes, and termination. The flight controller should keep final authority over failsafes.

### Timing and Scheduling Analysis

**Loop latency and phase margin.** A control loop with total delay $L$ (sampling, filtering, computation, and output) adds phase lag $\phi = \omega_c L$ at crossover frequency $\omega_c$. For example, with $L = 4$ ms and a rate-loop crossover of 30 Hz ($\omega_c \approx 188$ rad/s):

$$\phi = 188 \times 0.004 \approx 0.75\ \text{rad} \approx 43^\circ$$

This is a large fraction of the available phase margin, which is why both projects work to minimize IMU-to-output latency (high-rate sampling, DMA, efficient filters).

**Filter sampling.** Notch and low-pass filters on gyro data require $f_s > 2 f_{max}$ for the highest frequency of interest (Nyquist). High-rate IMU sampling is therefore used even when the control loop runs slower.

**Scheduler utilization.** For a set of periodic tasks with execution time $C_i$ and period $T_i$:

$$U = \sum_i \frac{C_i}{T_i}$$

A classical sufficient bound for preemptive rate-monotonic scheduling is $U \le n\,(2^{1/n}-1)$, approaching about 0.69 for many tasks. ArduPilot's main-thread tasks are cooperative and PX4's work queues are priority-based, so this bound is only a sizing heuristic. For an illustrative 400 Hz fast loop ($T = 2.5$ ms) that spends 1.2 ms on IMU processing, estimation, rate control, and output (figures for illustration only), fast-loop utilization is $1.2/2.5 = 0.48$, leaving about 1.3 ms per cycle for scheduled tasks. Measure real CPU load on your board and keep headroom for worst-case estimator and logging activity.

### Testing and Verification

| Level | PX4 | ArduPilot |
| --- | --- | --- |
| Unit tests | Module and library unit tests built with the PX4 test framework | Library-level tests under `libraries/<lib>/tests/` |
| Simulation | SITL via `make px4_sitl <model>`, with Gazebo and other simulators | SITL via `sim_vehicle.py`, with built-in physics backends and external simulators |
| Integration tests | MAVSDK-based scenario tests, replay tooling | Autotest framework in `Tools/autotest/` |
| Hardware-in-the-loop | HITL and SIH (simulation on the flight controller) | HITL and SITL-on-hardware setups |
| Log replay | Replay a ULog to re-run estimators and compare | Replay a log through the EKF replay tool |
| CI | Board builds and SITL tests per commit | Board builds and autotests per commit |

Good practice: run the same mission in SITL before every hardware flight, replay logs after flights to test estimator and controller changes against real data, and inject faults (sensor dropouts, link loss, GNSS jumps) to verify failsafe behavior.

### Choosing and Adapting an Autopilot

| Requirement | Leaning |
| --- | --- |
| Proprietary product with closed-source modifications | PX4 (BSD license) |
| Broadest vehicle variety (heli, sub, blimp, tracker) in one codebase | ArduPilot |
| Native, topic-level ROS 2 integration | PX4 (uXRCE-DDS, ROS 2 interface library) |
| Onboard behavior changes without rebuilding firmware | ArduPilot (Lua) |
| Modular C++ development with a uniform message bus | PX4 |
| Large existing community configuration knowledge for a specific platform | Check both. Platform support varies. |
| Custom board bring-up | Both; ArduPilot's `hwdef` and PX4's board config both reduce porting effort |

Both can serve **non-aerial robots**. PX4 describes its middleware as a general robotics layer, and ArduPilot's Rover, Sub, and Blimp vehicle types exist for ground, underwater, and lighter-than-air platforms. For a general mobile robot, consider the autopilot as the low-level real-time controller and estimator, and keep mission-level intelligence on a companion computer.

### Common Pitfalls

| Pitfall | Cause | Mitigation |
| --- | --- | --- |
| Offboard mode rejected or exits unexpectedly | Setpoint stream not established before the switch, or stream rate drops | Publish heartbeat and setpoints continuously before requesting the mode; monitor link quality |
| ROS 2 topics missing or garbled | `px4_msgs` branch does not match the firmware, or agent version incompatible with client | Match message branch, firmware, and agent versions |
| DDS not available on ArduPilot | Standard builds exclude it | Use a custom build with DDS enabled, set `DDS_ENABLE`, run the agent |
| Frame confusion | NED/FRD versus ENU/FLU | Centralize frame conversions in one bridge layer; test with known poses |
| Parameter files stop working after upgrade | Renamed or removed parameters (notably in ArduPilot 4.7) | Diff parameter sets and read release notes before upgrading |
| Scheduler overruns | Heavy tasks or scripts on the main thread | Profile, move work off the main thread where supported, reduce rates |
| Stale or missing data in a PX4 module | Using the wrong topic instance or not checking `update()` result | Check instance selection and use update flags |
| Estimator divergence | Poor sensor calibration, vibration, magnetic interference | Calibrate, isolate vibration, check magnetometer placement, review estimator test ratios in logs |
| Treating the autopilot as certified | Open-source firmware has no inherent safety certification | Provide independent safety layers and follow local regulations |

### Development Workflow Summary

1. **Simulate first.** Use SITL to develop behavior and failsafe logic without hardware risk.
2. **Configure through parameters** where possible; keep parameter files in version control.
3. **Extend minimally.** Prefer parameters, external modes, or Lua over modifying core control code.
4. **Instrument.** Log the topics or messages you need, and review logs after every flight.
5. **Pin versions** for firmware, message definitions, companion software, and parameter sets.
6. **Test failsafes** deliberately: RC loss, link loss, low battery, estimator failure, geofence breach.

**Conclusion**

PX4 and ArduPilot solve the same real-time autopilot problem with contrasting architectural styles. PX4 emphasizes decoupled modules, a typed publish/subscribe bus, and event-driven execution on work queues, which gives uniform introspection, logging, and a native path to ROS 2 via uXRCE-DDS. ArduPilot emphasizes layered libraries, singleton access, and an explicit fixed-rate scheduler, which gives compact code, predictable timing budgets, wide vehicle coverage, and onboard Lua scripting. For a robotics systems architect, the main takeaways are to keep fast stabilization and failsafes on the flight controller, treat the companion link as unreliable and version-sensitive, pin firmware and interface definitions together, and choose between the two based on licensing, integration style, vehicle type, and the team's tolerance for coupling versus overhead.

**Related Topics**

- uORB internals: queues, multi-instance topics, and message versioning
- PX4 control allocation and custom airframes
- EKF2 and EKF3 tuning, sensor fusion, and innovation-based fault detection
- MAVLink protocol details: messages, signing, routing, and microservices
- MAVSDK, MAVROS, and `mavlink-router` in companion architectures
- ROS 2 DDS configuration, QoS, and micro-ROS
- DroneCAN and CAN-bus peripheral architectures
- ArduPilot Lua scripting applets and safety limits
- Hardware-in-the-loop and SITL simulation pipelines (Gazebo and others)
- NuttX, ChibiOS, and RTOS scheduling on STM32 flight controllers
- Autopilot alternatives: Betaflight, iNav, and Paparazzi
- Failsafe design, redundancy, and safety cases for autonomous vehicles
- Fleet management, logging pipelines, and over-the-air update architectures