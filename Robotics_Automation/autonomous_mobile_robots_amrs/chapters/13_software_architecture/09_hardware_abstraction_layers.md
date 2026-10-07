## Hardware Abstraction Layers


### Overview

A **Hardware Abstraction Layer (HAL)** is a software layer that exposes a stable, uniform interface to hardware (motors, encoders, IMUs, LiDARs, cameras, batteries, safety I/O, and buses) while hiding device-specific protocols, registers, timing, and vendor quirks. Code above the HAL (state estimation, navigation, behavior logic) depends only on the interface, and code below the HAL (drivers) implements it for particular devices.

For Autonomous Mobile Robots (AMRs), a HAL delivers four practical benefits:

- **Portability:** the same navigation stack runs on different chassis, drive units, and sensor suites.
- **Testability:** a simulated or mock implementation replaces real hardware in simulation, unit tests, and continuous integration.
- **Replaceability:** a component (for example, a LiDAR model) can be swapped by writing one new driver instead of modifying the stack.
- **Isolation of timing and fault behavior:** real-time and safety-critical hardware access is confined to a small, auditable layer.

Specific APIs, package names, and behaviors vary by framework, distribution, and version, so verify against current documentation.

### Where the HAL Sits

```mermaid
flowchart TD
    subgraph APP["Application layer"]
        BT["Behavior tree / mission logic"]
        NAV["Navigation and planning"]
        LOC["Localization and mapping"]
    end
    subgraph MID["Middleware and control layer"]
        CM["Controller manager and controllers"]
        EST["State estimation"]
    end
    subgraph HAL["Hardware abstraction layer"]
        DI["Drive interface"]
        SI["Sensor interfaces"]
        PI["Power and safety interfaces"]
    end
    subgraph DRV["Device drivers"]
        D1["CANopen / EtherCAT drive driver"]
        D2["LiDAR vendor driver"]
        D3["IMU serial driver"]
        D4["BMS driver"]
        D5["Simulated driver"]
    end
    subgraph HW["Physical hardware"]
        M["Motors and encoders"]
        L["LiDAR, IMU, cameras"]
        B["Battery, E-stop, bumpers"]
    end
    BT --> NAV
    NAV --> CM
    LOC --> EST
    CM --> DI
    EST --> SI
    DI --> D1
    DI --> D5
    SI --> D2
    SI --> D3
    PI --> D4
    D1 --> M
    D2 --> L
    D3 --> L
    D4 --> B
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="13">
<text x="20" y="28" font-size="15" font-weight="bold">HAL Layer Stack (svg_diagram)</text>
<rect x="120" y="50" width="480" height="45" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="360" y="78" text-anchor="middle">Application: navigation, behavior, localization</text>
<rect x="120" y="105" width="480" height="45" rx="6" fill="#fff4d6" stroke="#333" />
<text x="360" y="133" text-anchor="middle">HAL interface: abstract classes and message contracts</text>
<rect x="120" y="160" width="230" height="45" rx="6" fill="#e6f4ea" stroke="#333" />
<text x="235" y="188" text-anchor="middle">Real driver implementation</text>
<rect x="370" y="160" width="230" height="45" rx="6" fill="#e6f4ea" stroke="#333" />
<text x="485" y="188" text-anchor="middle">Simulated / mock implementation</text>
<rect x="120" y="215" width="230" height="45" rx="6" fill="#f3e8fd" stroke="#333" />
<text x="235" y="243" text-anchor="middle">Physical device and bus</text>
<rect x="370" y="215" width="230" height="45" rx="6" fill="#f3e8fd" stroke="#333" />
<text x="485" y="243" text-anchor="middle">Physics engine / recorded data</text>
<text x="20" y="288" font-size="12" fill="#555">One interface, multiple interchangeable implementations below it.</text>
</svg>

### Layered View of Hardware Access

A complete AMR typically has several abstraction levels, each with a different purpose.

| Level | Responsibility | Example |
| --- | --- | --- |
| **Register / board support** | Direct peripheral access, clocks, interrupts | MCU peripheral drivers, device tree, kernel drivers |
| **Bus / protocol driver** | Framing, addressing, error handling | SocketCAN, CANopen master, EtherCAT master, UART, I2C, SPI, USB |
| **Device driver** | Device-specific commands and data decoding | Motor drive object dictionary access, LiDAR packet parser |
| **HAL interface** | Uniform, device-independent contract | `read()` joint states, `write()` velocity commands |
| **Controller / estimator** | Algorithms consuming the contract | Differential-drive controller, EKF |
| **Application** | Mission-level behavior | Navigation, docking |

The HAL boundary is drawn where the application should stop caring which device is present. Placing it too low exposes vendor details, and placing it too high pushes algorithm logic into drivers.

### Design Principles

**Key Points**

1. **Define the interface by capability, not by product.** Use `VelocityDrive`, `RangeScanner`, `InertialSensor`, and `BatteryMonitor`, not `VendorXMotorController`.
2. **Use standard units and frames.** Expose SI units (meters, radians, seconds, amperes, volts) and named coordinate frames. Convert vendor units inside the driver.
3. **Expose state and health together.** Every interface reports data plus validity, timestamp, and fault status.
4. **Timestamp at the source.** Assign hardware or driver-level timestamps as close to the physical event as possible.
5. **Keep the interface small and stable.** Extend through optional capabilities instead of changing existing methods.
6. **Make the driver replaceable at configuration time.** Choose implementations through plugins or configuration, not conditional compilation scattered through the codebase.
7. **Separate real-time and non-real-time paths.** The cyclic read/write path must be allocation-free and non-blocking, while configuration and diagnostics may block.
8. **Fail safe by contract.** Define what the interface outputs on communication loss (zero torque, brake engaged, stale flag).
9. **Never hide safety.** Safety-rated signals (emergency stop, protective fields) should be exposed with clear semantics and must not depend on the HAL of non-safety components.
10. **Provide simulation and mock implementations from day one**, so the interface stays honest and testable.

### Interface Design Patterns

**Abstract interface with multiple implementations (C++)**

**Example**

```cpp
#include <cstdint>
#include <optional>
#include <string>

struct DriveState {
  double left_position_rad{0.0};
  double right_position_rad{0.0};
  double left_velocity_rad_s{0.0};
  double right_velocity_rad_s{0.0};
  double left_current_a{0.0};
  double right_current_a{0.0};
  int64_t stamp_ns{0};            // acquisition time from a monotonic or synchronized clock
  bool valid{false};
  uint32_t fault_flags{0};
};

struct DriveCommand {
  double left_velocity_rad_s{0.0};
  double right_velocity_rad_s{0.0};
};

class DriveInterface {
public:
  virtual ~DriveInterface() = default;

  // Non-real-time lifecycle
  virtual bool configure(const std::string & config_path) = 0;
  virtual bool enable() = 0;
  virtual void disable() = 0;      // must leave hardware in a safe state

  // Cyclic, real-time-safe path: no allocation, no blocking
  virtual bool read(DriveState & out) = 0;
  virtual bool write(const DriveCommand & cmd) = 0;

  // Capability queries
  virtual double max_wheel_velocity_rad_s() const = 0;
  virtual bool clear_faults() = 0;
};
```

**Real and simulated implementations**

```cpp
class CanopenDrive : public DriveInterface {
public:
  bool configure(const std::string & path) override { /* open CAN, map PDOs */ return true; }
  bool enable() override { /* run drive state machine to Operation Enabled */ return true; }
  void disable() override { /* command zero velocity, then disable power stage */ }
  bool read(DriveState & out) override {
    // decode process data objects (already received by a driver thread)
    // convert encoder counts to radians, vendor units to rad/s
    out.valid = true;
    return true;
  }
  bool write(const DriveCommand & cmd) override {
    // scale rad/s to vendor units, clamp to limits, queue PDO
    return true;
  }
  double max_wheel_velocity_rad_s() const override { return 30.0; }
  bool clear_faults() override { return true; }
};

class SimDrive : public DriveInterface {
public:
  bool configure(const std::string &) override { return true; }
  bool enable() override { enabled_ = true; return true; }
  void disable() override { enabled_ = false; }
  bool read(DriveState & out) override { out = state_; out.valid = enabled_; return true; }
  bool write(const DriveCommand & cmd) override {
    // first-order lag to emulate the velocity loop
    const double alpha = 0.2;
    state_.left_velocity_rad_s  += alpha * (cmd.left_velocity_rad_s  - state_.left_velocity_rad_s);
    state_.right_velocity_rad_s += alpha * (cmd.right_velocity_rad_s - state_.right_velocity_rad_s);
    return true;
  }
  double max_wheel_velocity_rad_s() const override { return 30.0; }
  bool clear_faults() override { return true; }
private:
  DriveState state_{};
  bool enabled_{false};
};
```

The application only sees `DriveInterface`. The concrete class is selected by configuration, and the simulated version can also model saturation, delay, and injected faults.

### Choosing the Implementation at Runtime

Common selection mechanisms:

| Mechanism | How it works | Trade-off |
| --- | --- | --- |
| **Plugin loading** | Implementations built as shared libraries and loaded by name (for example, `pluginlib` in ROS 2) | Flexible, runtime configurable, requires plugin infrastructure |
| **Factory with registry** | A factory maps a configuration string to a constructor | Simple and dependency-light |
| **Dependency injection** | The implementation is passed into the consumer at construction | Best for testing |
| **Compile-time selection** | Templates or build flags choose the implementation | Zero runtime overhead, less flexible |
| **Separate process behind an IPC contract** | Driver runs as a node and publishes standard messages | Strong isolation, adds communication latency |

**Example: minimal factory**

```cpp
#include <functional>
#include <map>
#include <memory>
#include <string>

class DriveFactory {
public:
  using Creator = std::function<std::unique_ptr<DriveInterface>()>;

  static DriveFactory & instance() {
    static DriveFactory f;
    return f;
  }
  void register_type(const std::string & name, Creator c) { creators_[name] = std::move(c); }
  std::unique_ptr<DriveInterface> create(const std::string & name) const {
    auto it = creators_.find(name);
    return it == creators_.end() ? nullptr : it->second();
  }
private:
  std::map<std::string, Creator> creators_;
};

// Registration at startup
// DriveFactory::instance().register_type("canopen", [] { return std::make_unique<CanopenDrive>(); });
// DriveFactory::instance().register_type("sim",     [] { return std::make_unique<SimDrive>(); });
```

### HAL in ROS 2: `ros2_control`

`ros2_control` is a widely used realization of the HAL concept for ROS 2. Its architecture separates hardware access from control algorithms.

- **Hardware interface (`SystemInterface`, `ActuatorInterface`, `SensorInterface`):** the plugin that talks to hardware and implements `read()` and `write()`.
- **Resource manager:** owns hardware interfaces and exposes named **command interfaces** (for example, `left_wheel_joint/velocity`) and **state interfaces** (for example, `left_wheel_joint/position`).
- **Controller manager:** runs the cyclic update loop, loads controllers, and hands them loans on interfaces.
- **Controllers:** algorithms such as differential-drive controller, joint state broadcaster, and IMU broadcaster, which consume state interfaces and write command interfaces.

```mermaid
flowchart LR
    CTRL["Controllers: diff_drive, broadcasters"] -->|"command interfaces"| RM["Resource manager"]
    RM -->|"state interfaces"| CTRL
    RM --> HI1["Hardware interface plugin: real drive"]
    RM --> HI2["Hardware interface plugin: simulation"]
    CM["Controller manager cyclic loop: read, update, write"] --> RM
    CM --> CTRL
    HI1 --> HW["CAN / EtherCAT / serial"]
```

**Example: hardware description in URDF for `ros2_control`**

```xml
<ros2_control name="amr_drive" type="system">
  <hardware>
    <plugin>amr_hardware/CanopenSystem</plugin>
    <param name="can_interface">can0</param>
    <param name="left_node_id">1</param>
    <param name="right_node_id">2</param>
  </hardware>
  <joint name="left_wheel_joint">
    <command_interface name="velocity">
      <param name="min">-30.0</param>
      <param name="max">30.0</param>
    </command_interface>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
  <joint name="right_wheel_joint">
    <command_interface name="velocity">
      <param name="min">-30.0</param>
      <param name="max">30.0</param>
    </command_interface>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
</ros2_control>
```

Swapping the `<plugin>` entry for a simulation plugin (for example, a Gazebo system plugin) changes the hardware backend without touching controllers or navigation. Plugin names, parameters, and lifecycle callbacks vary by `ros2_control` release.

**Example: skeleton of a hardware interface plugin (schematic)**

```cpp
#include <hardware_interface/system_interface.hpp>
#include <hardware_interface/types/hardware_interface_return_values.hpp>
#include <pluginlib/class_list_macros.hpp>

namespace amr_hardware {

class CanopenSystem : public hardware_interface::SystemInterface {
public:
  hardware_interface::CallbackReturn on_init(
    const hardware_interface::HardwareInfo & info) override
  {
    if (hardware_interface::SystemInterface::on_init(info) !=
        hardware_interface::CallbackReturn::SUCCESS) {
      return hardware_interface::CallbackReturn::ERROR;
    }
    // parse parameters, allocate all buffers here (not in read/write)
    return hardware_interface::CallbackReturn::SUCCESS;
  }

  hardware_interface::CallbackReturn on_activate(
    const rclcpp_lifecycle::State &) override
  {
    // enable drives; return ERROR if they do not reach the enabled state
    return hardware_interface::CallbackReturn::SUCCESS;
  }

  hardware_interface::CallbackReturn on_deactivate(
    const rclcpp_lifecycle::State &) override
  {
    // command zero velocity and disable power stage
    return hardware_interface::CallbackReturn::SUCCESS;
  }

  hardware_interface::return_type read(
    const rclcpp::Time &, const rclcpp::Duration &) override
  {
    // copy latest process data into state variables (no blocking, no allocation)
    return hardware_interface::return_type::OK;
  }

  hardware_interface::return_type write(
    const rclcpp::Time &, const rclcpp::Duration &) override
  {
    // clamp and send velocity commands
    return hardware_interface::return_type::OK;
  }
};

}  // namespace amr_hardware

PLUGINLIB_EXPORT_CLASS(amr_hardware::CanopenSystem, hardware_interface::SystemInterface)
```

Method signatures and state interface export functions differ between distributions, so treat this as a structural outline.

### Sensor Abstraction and Standard Message Contracts

For sensors, the abstraction often lives in **message contracts** instead of C++ classes. Any driver that publishes `sensor_msgs/LaserScan` (or `PointCloud2`) satisfies the range-sensing contract.

| Capability | Standard contract | Driver obligations |
| --- | --- | --- |
| 2D range scan | `sensor_msgs/LaserScan` | Correct `frame_id`, `angle_min/max/increment`, `range_min/max`, acquisition timestamp |
| 3D range data | `sensor_msgs/PointCloud2` | Field layout, per-point timestamps if motion distortion matters |
| Inertial | `sensor_msgs/Imu` | Units in rad/s and m/s², covariance fields filled or flagged unknown |
| Camera | `sensor_msgs/Image`, `CameraInfo` | Calibration published, exposure timestamp |
| Wheel odometry | `nav_msgs/Odometry` | Consistent frames, covariance |
| Battery | `sensor_msgs/BatteryState` | Voltage, current, percentage in 0 to 1, status |
| Emergency stop | Custom or `std_msgs/Bool` with defined semantics | Fail-safe polarity (open circuit means stopped) |

**Design rules for sensor drivers**

- Publish raw, calibrated-unit data, and do processing in separate nodes. Filtering inside a driver hides information and complicates reuse.
- Provide `diagnostic_msgs/DiagnosticArray` health reports (connection state, temperature, error counters).
- Report timeouts and stale data explicitly instead of republishing old values.
- Expose device parameters (range limits, rates, modes) as node parameters.

**Example: driver skeleton with health reporting (Python)**

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from sensor_msgs.msg import Imu
from diagnostic_msgs.msg import DiagnosticArray, DiagnosticStatus, KeyValue


class ImuDriver(Node):
    def __init__(self):
        super().__init__('imu_driver')
        self.declare_parameter('frame_id', 'imu_link')
        self.declare_parameter('port', '/dev/ttyUSB0')
        self.declare_parameter('timeout_s', 0.2)

        self.pub = self.create_publisher(Imu, 'imu/data_raw', qos_profile_sensor_data)
        self.diag = self.create_publisher(DiagnosticArray, '/diagnostics', 10)
        self.last_rx = None
        self.errors = 0
        self.create_timer(0.005, self.poll)      # poll device
        self.create_timer(1.0, self.publish_diag)

    def poll(self):
        sample = self.read_device()              # placeholder for device access
        if sample is None:
            return
        msg = Imu()
        msg.header.stamp = self.get_clock().now().to_msg()  # prefer device timestamp if available
        msg.header.frame_id = self.get_parameter('frame_id').value
        msg.angular_velocity.x, msg.angular_velocity.y, msg.angular_velocity.z = sample['gyro']
        msg.linear_acceleration.x, msg.linear_acceleration.y, msg.linear_acceleration.z = sample['accel']
        msg.orientation_covariance[0] = -1.0     # orientation not provided
        self.pub.publish(msg)
        self.last_rx = self.get_clock().now()

    def publish_diag(self):
        status = DiagnosticStatus(name='imu_driver', hardware_id='imu0')
        timeout = self.get_parameter('timeout_s').value
        stale = (self.last_rx is None or
                 (self.get_clock().now() - self.last_rx).nanoseconds * 1e-9 > timeout)
        status.level = DiagnosticStatus.ERROR if stale else DiagnosticStatus.OK
        status.message = 'no data' if stale else 'streaming'
        status.values = [KeyValue(key='error_count', value=str(self.errors))]
        arr = DiagnosticArray()
        arr.header.stamp = self.get_clock().now().to_msg()
        arr.status = [status]
        self.diag.publish(arr)

    def read_device(self):
        return None   # replace with serial/SPI/I2C access


def main():
    rclpy.init()
    rclpy.spin(ImuDriver())
    rclpy.shutdown()
```

### Real-Time Path and Threading Model

Drivers usually need two execution contexts.

- **Cyclic real-time context:** `read()` and `write()` are invoked at a fixed rate by the control loop, and must be bounded in time.
- **Asynchronous I/O context:** a separate thread handles blocking or event-driven communication (serial reads, CAN frame reception, vendor SDK callbacks), and exchanges data with the cyclic path through lock-free buffers.

```mermaid
sequenceDiagram
    participant IO as Driver I/O thread
    participant BUF as Lock-free buffer
    participant RT as Real-time control loop
    participant HW as Hardware
    HW->>IO: Frames or packets (asynchronous)
    IO->>BUF: Publish latest decoded state
    RT->>BUF: read() takes latest state
    RT->>RT: Controllers update
    RT->>BUF: write() places command
    IO->>BUF: Take latest command
    IO->>HW: Send command frame
```

**Key rules**

- The cyclic path must not call blocking system calls, allocate memory, or take locks shared with non-real-time threads.
- For bus systems with cyclic process data (for example, EtherCAT), the master's cycle and the control loop cycle should be aligned and jitter-monitored.
- If a driver cannot keep the cycle deadline, it must flag the state as invalid instead of silently delivering stale data.

**Latency contribution.** The HAL adds to end-to-end command latency

$$L_{HAL} = L_{buffer} + L_{encode} + L_{bus} + L_{device}$$

where $L_{buffer}$ is the wait for the next I/O cycle, $L_{encode}$ is protocol packing, $L_{bus}$ is transmission time, and $L_{device}$ is the device's own processing delay. For a classic CAN frame with 8 data bytes at a bit rate $R$, the transmission time is approximately

$$t_{frame} \approx \frac{\text{frame bits}}{R}$$

For a frame of roughly 111 bits (including stuffing overhead, an approximation) at $R = 1\ \text{Mbit/s}$, $t_{frame} \approx 0.11\ \text{ms}$. With several devices sharing the bus, arbitration and queueing must be included in the worst-case analysis.

### Unit Conversion and Calibration in the HAL

The HAL is the right place to convert raw device values into physical quantities.

Encoder counts to wheel angle, for $N$ counts per revolution and gear ratio $G$ (motor turns per wheel turn):

$$\theta_{wheel} = \frac{2\pi \cdot c}{N \cdot G}$$

Wheel velocity from count difference $\Delta c$ over interval $\Delta t$:

$$\omega_{wheel} = \frac{2\pi\,\Delta c}{N\,G\,\Delta t}$$

Command scaling from rad/s to a drive's integer velocity unit $u$ with scale factor $s$ (units per rad/s):

$$u = \text{clamp}\left(\text{round}(s \cdot \omega_{cmd}),\ u_{min},\ u_{max}\right)$$

**Example: encoder handling with wrap-around**

```cpp
#include <cstdint>

class EncoderConverter {
public:
  EncoderConverter(double counts_per_rev, double gear_ratio)
  : rad_per_count_(2.0 * M_PI / (counts_per_rev * gear_ratio)) {}

  // Handles 32-bit counter wrap using signed difference
  void update(uint32_t raw, double dt_s) {
    const int32_t delta = static_cast<int32_t>(raw - last_raw_);
    last_raw_ = raw;
    position_rad_ += delta * rad_per_count_;
    if (dt_s > 0.0) velocity_rad_s_ = delta * rad_per_count_ / dt_s;
  }

  double position() const { return position_rad_; }
  double velocity() const { return velocity_rad_s_; }

private:
  double rad_per_count_;
  uint32_t last_raw_{0};
  double position_rad_{0.0};
  double velocity_rad_s_{0.0};
};
```

Calibration data (wheel radius, track width, sensor offsets, IMU bias) belongs in versioned configuration files that the HAL loads, not in compiled constants.

### Fault Handling and Safe Behavior

The HAL defines how hardware faults are detected and communicated upward.

| Fault | Detection | HAL response |
| --- | --- | --- |
| Communication loss | Timeout on cyclic data, bus error counters | Mark state invalid, command safe output, raise fault |
| Drive fault or overcurrent | Drive status word, error registers | Latch fault, disable outputs as defined, publish fault code |
| Encoder failure | Implausible jump, stuck value, cross-check against motor current | Flag invalid, notify estimator |
| Sensor timeout | No new sample within deadline | Stop republishing, report stale |
| Command out of range | Limit check | Clamp and report saturation |
| Watchdog expiry | No fresh command within interval | Hardware or firmware stops the drive |

**Design rules**

1. **Latch faults** until an explicit reset command, so transient conditions are not lost.
2. **Use an actuator-side command timeout** so the drive stops if the software stack stalls.
3. **Define fault codes** in a documented, stable enumeration exposed to diagnostics and the mission layer.
4. **Do not auto-retry motion** after a serious fault without a defined recovery policy.
5. **Keep emergency-stop and safety-rated logic on an independent path.** A HAL for navigation hardware must not be the only mechanism that removes power in a hazardous condition.

### Portability Across Robot Platforms

A well-designed HAL localizes platform differences to configuration and plugins.

| Variation | Absorbed by |
| --- | --- |
| Different drive vendor or bus | Different hardware interface plugin |
| Different wheel geometry | Configuration parameters (radius, separation) |
| Different kinematics (differential, mecanum, Ackermann) | Different controller, same command interface types where possible |
| Different LiDAR model | Different driver, same `LaserScan` contract |
| Different battery management system | Different driver, same `BatteryState` contract |
| Sensor mounting differences | Transform tree (URDF/static transforms) |

**Example: configuration-driven selection**

```yaml
hardware:
  drive:
    type: canopen            # or "sim", "ethercat"
    params:
      can_interface: can0
      left_node_id: 1
      right_node_id: 2
  lidar:
    type: vendor_a_2d        # or "vendor_b_2d", "sim"
    params:
      ip: 192.168.1.20
      frame_id: laser_link
  battery:
    type: can_bms
```

### Testing a HAL

1. **Interface contract tests.** Run the same test suite against every implementation (real, simulated, mock) to confirm identical semantics (units, sign conventions, timestamps, fault behavior).
2. **Unit tests on conversion code.** Verify encoder wrap-around, scaling, clamping, and endianness using recorded byte sequences.
3. **Mock hardware.** A mock that returns scripted values or errors enables deterministic tests of controllers and fault handling.
4. **Loopback and replay.** Feed recorded bus traffic (for example, CAN logs) into the driver and compare decoded values against expectations.
5. **Hardware-in-the-loop.** Connect the real driver to a device simulator or test bench to exercise timing and error paths.
6. **Fault injection.** Drop frames, delay messages, corrupt checksums, and unplug devices, and confirm the driver reports faults and commands a safe output.
7. **Timing tests.** Measure cycle jitter and the worst-case duration of `read()` and `write()` under load.

**Example: contract test parameterized over implementations**

```cpp
#include <gtest/gtest.h>
#include <memory>

class DriveContract : public ::testing::TestWithParam<std::string> {
protected:
  void SetUp() override {
    drive_ = DriveFactory::instance().create(GetParam());
    ASSERT_NE(drive_, nullptr);
    ASSERT_TRUE(drive_->configure("test_config.yaml"));
    ASSERT_TRUE(drive_->enable());
  }
  std::unique_ptr<DriveInterface> drive_;
};

TEST_P(DriveContract, CommandsAreClampedToLimit) {
  DriveCommand cmd{1e6, -1e6};
  ASSERT_TRUE(drive_->write(cmd));
  DriveState s;
  for (int i = 0; i < 100; ++i) drive_->read(s);
  EXPECT_LE(std::abs(s.left_velocity_rad_s), drive_->max_wheel_velocity_rad_s() * 1.01);
}

TEST_P(DriveContract, DisableLeavesSafeState) {
  drive_->write({5.0, 5.0});
  drive_->disable();
  DriveState s;
  drive_->read(s);
  EXPECT_FALSE(s.valid);
}

INSTANTIATE_TEST_SUITE_P(Implementations, DriveContract,
                         ::testing::Values("sim" /*, "canopen" on the HIL bench */));
```

### Versioning, Documentation, and Maintenance

- **Semantic versioning of interfaces.** A breaking change to the interface increments the major version, and drivers declare which interface version they implement.
- **Document the contract:** units, frames, sign conventions (for example, positive velocity is forward), timestamp meaning, valid ranges, fault codes, and lifecycle behavior.
- **Pin vendor SDK versions** and isolate them in a single driver package so upgrades have a bounded blast radius.
- **Record hardware revision and firmware version** in diagnostics, so field issues can be correlated with device revisions.
- **Keep a hardware compatibility matrix** listing tested combinations of drive, sensor, and software versions.

### HAL Anti-Patterns

| Anti-pattern | Problem | Better approach |
| --- | --- | --- |
| **Leaky abstraction** | Application code checks for a specific vendor or uses vendor units | Push vendor details into the driver and expose capabilities |
| **Lowest-common-denominator interface** | Useful features of better hardware are unreachable | Optional capability interfaces |
| **God interface** | One giant class mixing drive, sensors, and power | Small, cohesive interfaces per capability |
| **Processing in the driver** | Filtering, fusion, and mapping hidden in the driver | Keep drivers thin, use downstream nodes |
| **Blocking in `read()`/`write()`** | Breaks real-time loop timing | Asynchronous I/O thread with lock-free handoff |
| **Silent stale data** | Old values look fresh | Validity flags and staleness checks |
| **Scattered `#ifdef` platform switches** | Unmaintainable and untestable | Plugins and configuration |
| **No simulation implementation** | Contract drifts and CI cannot run | Provide sim and mock backends |

### Common Pitfalls

1. **Mismatched units or sign conventions** between driver and consumer (for example, RPM versus rad/s, or wheel direction inverted), producing wrong odometry.
2. **Wrong timestamps**, using receive time instead of acquisition time, which degrades sensor fusion.
3. **Ignoring counter wrap-around** in encoders and timestamps.
4. **Endianness and struct-packing errors** when decoding binary protocols.
5. **Allocating memory or logging inside the cyclic path.**
6. **Missing command timeouts** at the drive, letting the robot continue moving after a software crash.
7. **Non-fail-safe signal polarity**, where a broken wire reads as "OK". Safety inputs should be normally-closed circuits.
8. **Different behavior between real and simulated backends** (for example, simulation ignores saturation), producing false confidence.
9. **Tight coupling to a vendor SDK** that is spread across the codebase.
10. **Unverified assumptions about bus load**, causing missed deadlines when devices are added.
11. **Not exposing diagnostics**, which makes field failures hard to diagnose.
12. **Treating the HAL as a safety layer** without independent safety-rated hardware and verification.

**Key Points**

- A HAL presents a stable, capability-based interface to hardware and hides protocols, vendor units, and timing quirks behind drivers.
- Multiple implementations (real, simulated, mock) behind one interface enable portability, testing, and replacement of components.
- `ros2_control` offers a standard structure: hardware interface plugins, a resource manager with named command and state interfaces, and controllers that never touch hardware directly.
- Sensors are commonly abstracted through standard message contracts with strict requirements on units, frames, timestamps, and health reporting.
- The cyclic read/write path must be real-time safe, with asynchronous I/O threads and lock-free handoff separating it from blocking device access.
- Unit conversion, calibration loading, fault detection, and fail-safe outputs belong in the HAL, while filtering and fusion belong above it.
- Contract tests run against every implementation, and fault injection and timing measurements validate behavior on target hardware.
- Safety-rated functions require independent, verified hardware and software, and the HAL must not be assumed to provide them.

**Conclusion**

Hardware abstraction layers give AMR software the separation needed to evolve independently of specific devices. A good HAL is defined by narrow, capability-oriented interfaces, correct units and timestamps, deterministic cyclic behavior, explicit fault semantics, and interchangeable real and simulated backends. Its quality is demonstrated by contract testing, fault injection, and timing measurement on the deployed hardware, since behavior depends on the drivers, buses, operating system, and framework versions in use.

**Related Topics**

- `ros2_control` hardware interfaces, controller manager, and chained controllers
- `pluginlib` and plugin-based driver architectures
- CANopen (CiA 402) and SocketCAN driver design
- EtherCAT master integration and distributed clocks
- Device tree, Linux kernel drivers, and udev rules for sensor access
- Microcontroller firmware interfaces (micro-ROS, rosserial alternatives)
- Sensor calibration and time synchronization
- Diagnostics aggregation and hardware health monitoring
- Mock hardware and hardware-in-the-loop test benches
- Safety controllers and functional safety interfaces (ISO 13849, ISO 3691-4)