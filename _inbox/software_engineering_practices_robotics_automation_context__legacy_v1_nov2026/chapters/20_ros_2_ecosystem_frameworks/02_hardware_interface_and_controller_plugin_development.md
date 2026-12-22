## Hardware Interface and Controller Plugin Development


### Introduction

`ros2_control` is the ROS 2 framework for real-time robot control. Its central idea is a strict separation between two kinds of plugins:

- **Hardware components** know how to talk to a physical (or simulated) device. They read sensor values into *state interfaces* and push actuator targets from *command interfaces*.
- **Controllers** implement control laws. They never talk to hardware directly. They only read state interfaces and write command interfaces that the framework *loans* to them.

A third piece, the **Controller Manager** (together with its **Resource Manager**), owns the real-time loop, loads plugins through `pluginlib` (ROS 2's runtime plugin loading library, which instantiates classes from shared libraries by name), manages lifecycle transitions, and arbitrates which controller may claim which interface.

This reference covers how to write both plugin types in C++, register them, configure them through URDF and YAML, test them, and keep them real-time safe.

**Version baseline.** API signatures change between ROS 2 distributions. The examples target **ROS 2 Jazzy Jalisco** (`ros2_control` 4.x). Newer distributions (Kilted and later) introduce changes such as an `on_init` overload taking `HardwareComponentInterfaceParams`, `get_optional<T>()` / `set_value<T>()` accessors on interface handles, and `on_export_*` hooks. Behavior and signatures may vary by distribution, so verify against the headers installed on your system.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 470" width="860" height="470" font-family="sans-serif" font-size="13">
<title>ros2_control Architecture (svg_diagram)</title>
<rect width="860" height="470" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-size="17" font-weight="bold" fill="#1a1a1a">ros2_control Architecture (svg_diagram)</text>
<rect x="40" y="46" width="780" height="50" rx="8" fill="#eef3fb" stroke="#4a6fa5" />
<text x="430" y="76" text-anchor="middle" fill="#1a1a1a">ROS 2 graph: topics, services, parameters, robot_description</text>
<rect x="40" y="130" width="240" height="210" rx="8" fill="#fff4e0" stroke="#c98a1b" />
<text x="160" y="154" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Controllers (plugins)</text>
<text x="160" y="190" text-anchor="middle" fill="#1a1a1a">JointPController</text>
<text x="160" y="218" text-anchor="middle" fill="#1a1a1a">JointStateBroadcaster</text>
<text x="160" y="246" text-anchor="middle" fill="#1a1a1a">DiffDriveController</text>
<text x="160" y="290" text-anchor="middle" font-size="12" fill="#444444">read state interfaces</text>
<text x="160" y="308" text-anchor="middle" font-size="12" fill="#444444">write command interfaces</text>
<rect x="310" y="130" width="240" height="210" rx="8" fill="#e6f5ea" stroke="#3b8f55" />
<text x="430" y="154" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Controller Manager</text>
<text x="430" y="190" text-anchor="middle" fill="#1a1a1a">RT loop: read, update, write</text>
<text x="430" y="218" text-anchor="middle" fill="#1a1a1a">Resource Manager</text>
<text x="430" y="246" text-anchor="middle" fill="#1a1a1a">Interface loaning and claiming</text>
<text x="430" y="274" text-anchor="middle" fill="#1a1a1a">Lifecycle management</text>
<text x="430" y="308" text-anchor="middle" font-size="12" fill="#444444">pluginlib loads both plugin types</text>
<rect x="580" y="130" width="240" height="210" rx="8" fill="#f3e8fb" stroke="#8a4fb3" />
<text x="700" y="154" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Hardware Components (plugins)</text>
<text x="700" y="190" text-anchor="middle" fill="#1a1a1a">SystemInterface</text>
<text x="700" y="218" text-anchor="middle" fill="#1a1a1a">ActuatorInterface</text>
<text x="700" y="246" text-anchor="middle" fill="#1a1a1a">SensorInterface</text>
<text x="700" y="290" text-anchor="middle" font-size="12" fill="#444444">export state/command</text>
<text x="700" y="308" text-anchor="middle" font-size="12" fill="#444444">interfaces from URDF</text>
<rect x="580" y="380" width="240" height="60" rx="8" fill="#fde8e8" stroke="#b34a4a" />
<text x="700" y="406" text-anchor="middle" fill="#1a1a1a">Physical hardware</text>
<text x="700" y="426" text-anchor="middle" font-size="12" fill="#444444">motors, encoders, IMU (Serial / CAN / EtherCAT)</text>
<rect x="40" y="380" width="510" height="60" rx="8" fill="#f5f5f5" stroke="#888888" />
<text x="295" y="406" text-anchor="middle" fill="#1a1a1a">Interfaces are named joint/interface_type</text>
<text x="295" y="426" text-anchor="middle" font-size="12" fill="#444444">e.g. left_wheel_joint/velocity, left_wheel_joint/position, imu/orientation.x</text>
<line x1="430" y1="96" x2="430" y2="130" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="280" y1="235" x2="310" y2="235" stroke="#333333" stroke-width="1.5" marker-start="url(#arrs)" marker-end="url(#arr)" />
<line x1="550" y1="235" x2="580" y2="235" stroke="#333333" stroke-width="1.5" marker-start="url(#arrs)" marker-end="url(#arr)" />
<line x1="700" y1="340" x2="700" y2="380" stroke="#333333" stroke-width="1.5" marker-start="url(#arrs)" marker-end="url(#arr)" />
<text x="295" y="226" text-anchor="middle" font-size="11" fill="#333333">update()</text>
<text x="565" y="226" text-anchor="middle" font-size="11" fill="#333333">read/write</text>
</svg>

### Core Concepts

#### Interfaces and Handles

An **interface** is a single named `double` (in the Jazzy baseline) exposed by a hardware component:

- **State interface** (`hardware_interface::StateInterface`): read-only for controllers, for example `joint1/position`.
- **Command interface** (`hardware_interface::CommandInterface`): writable by exactly one controller at a time, for example `joint1/velocity`.

Interface names have the form `<prefix>/<interface_type>`, where the prefix is a joint, sensor, or GPIO name. Standard type strings are available as constants in `hardware_interface/types/hardware_interface_type_values.hpp`: `HW_IF_POSITION`, `HW_IF_VELOCITY`, `HW_IF_ACCELERATION`, `HW_IF_EFFORT`. Custom names such as `temperature` or `motor_current` are allowed.

Controllers do not own interfaces. The Resource Manager *loans* them (`LoanedStateInterface` / `LoanedCommandInterface`) on activation and reclaims them on deactivation.

#### Hardware Component Types

| Type | Base class | Typical use | Exports |
| --- | --- | --- | --- |
| System | `hardware_interface::SystemInterface` | Multi-joint robot, one bus, one read/write cycle | State and command interfaces for many joints/GPIOs/sensors |
| Actuator | `hardware_interface::ActuatorInterface` | One independent drive (single joint) | State and command interfaces for one joint |
| Sensor | `hardware_interface::SensorInterface` | IMU, force-torque, encoder-only | State interfaces only |

Use a **System** when the devices share a bus or must be synchronized. Use **Actuator** or **Sensor** for independent devices.

#### Lifecycle

Hardware components and controllers are both managed lifecycle objects (`rclcpp_lifecycle` states). A *lifecycle node* is a ROS 2 node with a standardized state machine (unconfigured, inactive, active, finalized) and transition callbacks.

```mermaid
stateDiagram-v2
    [*] --> Unconfigured : on_init
    Unconfigured --> Inactive : on_configure
    Inactive --> Active : on_activate
    Active --> Inactive : on_deactivate
    Inactive --> Unconfigured : on_cleanup
    Unconfigured --> Finalized : on_shutdown
    Inactive --> Finalized : on_shutdown
    Active --> Finalized : on_shutdown
    Active --> Finalized : on_error
```

Each callback returns `CallbackReturn::SUCCESS`, `FAILURE`, or `ERROR`. Do heavy, non-real-time work (opening ports, allocating memory, loading parameters) in `on_init`/`on_configure`. Do cheap, safe enabling work (turning on drives, zeroing commands) in `on_activate`.

#### The Control Loop

```mermaid
sequenceDiagram
    participant CM as Controller Manager
    participant HW as Hardware Component
    participant C as Controller
    loop every 1 over update_rate seconds
        CM->>HW: read(time, period)
        HW-->>CM: state interfaces refreshed
        CM->>C: update(time, period)
        C-->>CM: command interfaces written
        CM->>HW: write(time, period)
    end
```

The loop period is $T = 1/f_{update}$. For stable real-time behavior, the combined execution time must stay well below the period:

$$T_{read} + T_{update} + T_{write} \ll T$$

**Key Points**

- Hardware plugins translate between a device protocol and named interfaces. Controllers translate between interface values and control laws.
- A command interface can be claimed by only one active controller. State interfaces can be shared.
- `read()`, `update()`, and `write()` run in a periodic, ideally real-time thread. Everything else is non-real-time.
- Plugins are discovered through `pluginlib` and the ament index. A missing plugin export is the most common reason a plugin "does not load".

### Package Layout

Keep hardware and controllers in separate packages. They have different dependencies and release cadences.

```text
my_robot_hardware/
├── CMakeLists.txt
├── package.xml
├── my_robot_hardware_plugins.xml
├── include/my_robot_hardware/
│   ├── conversions.hpp
│   ├── motor_bus.hpp
│   └── diffbot_system.hpp
├── src/diffbot_system.cpp
└── test/test_conversions.cpp

my_robot_controllers/
├── CMakeLists.txt
├── package.xml
├── my_robot_controllers_plugins.xml
├── include/my_robot_controllers/joint_p_controller.hpp
└── src/
    ├── joint_p_controller.cpp
    └── joint_p_controller_parameters.yaml

my_robot_bringup/
├── config/controllers.yaml
├── urdf/diffbot.urdf.xacro
└── launch/bringup.launch.py
```

### Hardware Interface Development

#### Describing the Hardware in URDF

The `<ros2_control>` tag in the robot description declares which plugin to load and which interfaces each joint exposes. The framework parses it into a `hardware_interface::HardwareInfo` struct and passes it to `on_init`.

```xml
<ros2_control name="DiffBotSystem" type="system">
  <hardware>
    <plugin>my_robot_hardware/DiffBotSystem</plugin>
    <param name="serial_port">/dev/ttyUSB0</param>
    <param name="baud_rate">115200</param>
    <param name="encoder_cpr">2048</param>
    <param name="gear_ratio">30.0</param>
    <param name="velocity_filter_tau">0.02</param>
    <param name="use_sim">false</param>
  </hardware>
  <joint name="left_wheel_joint">
    <command_interface name="velocity">
      <param name="min">-10</param>
      <param name="max">10</param>
    </command_interface>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
  <joint name="right_wheel_joint">
    <command_interface name="velocity">
      <param name="min">-10</param>
      <param name="max">10</param>
    </command_interface>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
</ros2_control>
```

For testing without hardware, swap the plugin for the stock `mock_components/GenericSystem` (loopback commands to states), or use a simulator plugin such as `gz_ros2_control/GazeboSimSystem`. The controllers do not change.

#### Unit Conversions

Encoder ticks convert to joint angle as:

$$\theta = \frac{2\pi \cdot n_{ticks}}{N_{cpr} \cdot G}$$

where $N_{cpr}$ is counts per motor revolution and $G$ is the gear ratio. When the hardware reports only position, estimate velocity by backward difference, optionally smoothed by a first-order low-pass filter:

$$\omega_{raw,k} = \frac{\theta_k - \theta_{k-1}}{\Delta t_k}, \qquad \hat{\omega}_k = \alpha\,\omega_{raw,k} + (1-\alpha)\,\hat{\omega}_{k-1}, \qquad \alpha = \frac{\Delta t_k}{\tau + \Delta t_k}$$

Setting $\tau = 0$ gives $\alpha = 1$, which disables filtering.

Keep pure math in a header you can unit-test without ROS:

```cpp
// include/my_robot_hardware/conversions.hpp
#ifndef MY_ROBOT_HARDWARE__CONVERSIONS_HPP_
#define MY_ROBOT_HARDWARE__CONVERSIONS_HPP_

#include <cstdint>

namespace my_robot_hardware
{
constexpr double kTwoPi = 6.283185307179586;

inline double ticks_to_rad(const int64_t ticks, const double cpr, const double gear_ratio)
{
  return kTwoPi * static_cast<double>(ticks) / (cpr * gear_ratio);
}

inline double lowpass_alpha(const double dt, const double tau)
{
  return dt / (tau + dt);
}
}  // namespace my_robot_hardware

#endif  // MY_ROBOT_HARDWARE__CONVERSIONS_HPP_
```

#### Isolating the Device Driver

Do not embed protocol code in the plugin class. Define a small abstraction so the plugin logic can be tested against a simulated bus:

```cpp
// include/my_robot_hardware/motor_bus.hpp
#ifndef MY_ROBOT_HARDWARE__MOTOR_BUS_HPP_
#define MY_ROBOT_HARDWARE__MOTOR_BUS_HPP_

#include <chrono>
#include <cstdint>
#include <vector>

#include "my_robot_hardware/conversions.hpp"

namespace my_robot_hardware
{
class MotorBus
{
public:
  virtual ~MotorBus() = default;
  virtual bool open() = 0;
  virtual void close() = 0;
  // Must be non-blocking or strictly time-bounded (called from the RT loop).
  virtual bool read_ticks(std::vector<int64_t> & ticks) = 0;
  virtual bool write_rad_s(const std::vector<double> & rad_s) = 0;
};

// Kinematic simulation: integrates commanded velocity into encoder ticks.
class SimMotorBus : public MotorBus
{
public:
  SimMotorBus(size_t n, double cpr, double gear)
  : ticks_(n, 0.0), cmd_(n, 0.0), cpr_(cpr), gear_(gear) {}

  bool open() override { last_ = std::chrono::steady_clock::now(); return true; }
  void close() override {}

  bool read_ticks(std::vector<int64_t> & ticks) override
  {
    const auto now = std::chrono::steady_clock::now();
    const double dt = std::chrono::duration<double>(now - last_).count();
    last_ = now;
    for (size_t i = 0; i < ticks_.size(); ++i) {
      ticks_[i] += cmd_[i] * dt * cpr_ * gear_ / kTwoPi;
      ticks[i] = static_cast<int64_t>(ticks_[i]);
    }
    return true;
  }

  bool write_rad_s(const std::vector<double> & rad_s) override { cmd_ = rad_s; return true; }

private:
  std::vector<double> ticks_, cmd_;
  double cpr_, gear_;
  std::chrono::steady_clock::time_point last_;
};
}  // namespace my_robot_hardware

#endif  // MY_ROBOT_HARDWARE__MOTOR_BUS_HPP_
```

A real driver (serial, CAN, EtherCAT, Modbus) implements the same `MotorBus` interface in your own project code.

#### The SystemInterface Plugin

```cpp
// include/my_robot_hardware/diffbot_system.hpp
#ifndef MY_ROBOT_HARDWARE__DIFFBOT_SYSTEM_HPP_
#define MY_ROBOT_HARDWARE__DIFFBOT_SYSTEM_HPP_

#include <memory>
#include <string>
#include <vector>

#include "hardware_interface/handle.hpp"
#include "hardware_interface/hardware_info.hpp"
#include "hardware_interface/system_interface.hpp"
#include "hardware_interface/types/hardware_interface_return_values.hpp"
#include "rclcpp/duration.hpp"
#include "rclcpp/time.hpp"
#include "rclcpp_lifecycle/state.hpp"

#include "my_robot_hardware/motor_bus.hpp"

namespace my_robot_hardware
{
class DiffBotSystem : public hardware_interface::SystemInterface
{
public:
  hardware_interface::CallbackReturn on_init(
    const hardware_interface::HardwareInfo & info) override;
  hardware_interface::CallbackReturn on_configure(
    const rclcpp_lifecycle::State & previous_state) override;
  hardware_interface::CallbackReturn on_cleanup(
    const rclcpp_lifecycle::State & previous_state) override;
  hardware_interface::CallbackReturn on_activate(
    const rclcpp_lifecycle::State & previous_state) override;
  hardware_interface::CallbackReturn on_deactivate(
    const rclcpp_lifecycle::State & previous_state) override;

  std::vector<hardware_interface::StateInterface> export_state_interfaces() override;
  std::vector<hardware_interface::CommandInterface> export_command_interfaces() override;

  hardware_interface::return_type read(
    const rclcpp::Time & time, const rclcpp::Duration & period) override;
  hardware_interface::return_type write(
    const rclcpp::Time & time, const rclcpp::Duration & period) override;

private:
  struct Config
  {
    std::string serial_port;
    int baud_rate{115200};
    double encoder_cpr{0.0};
    double gear_ratio{1.0};
    double vel_filter_tau{0.0};
    bool use_sim{false};
  } cfg_;

  std::unique_ptr<MotorBus> bus_;

  // Storage whose addresses are handed to the framework. Sized once in on_init.
  std::vector<double> hw_pos_, hw_vel_, hw_cmd_vel_;
  // Scratch buffers preallocated so read()/write() never allocate.
  std::vector<int64_t> ticks_;
  std::vector<double> cmd_buf_;
  bool first_read_{true};
};
}  // namespace my_robot_hardware

#endif  // MY_ROBOT_HARDWARE__DIFFBOT_SYSTEM_HPP_
```

```cpp
// src/diffbot_system.cpp
#include "my_robot_hardware/diffbot_system.hpp"

#include <cmath>
#include <limits>

#include "hardware_interface/types/hardware_interface_type_values.hpp"
#include "pluginlib/class_list_macros.hpp"
#include "rclcpp/logging.hpp"

namespace my_robot_hardware
{
using hardware_interface::CallbackReturn;

CallbackReturn DiffBotSystem::on_init(const hardware_interface::HardwareInfo & info)
{
  if (hardware_interface::SystemInterface::on_init(info) != CallbackReturn::SUCCESS) {
    return CallbackReturn::ERROR;
  }
  const auto logger = rclcpp::get_logger("DiffBotSystem");

  // 1. Parse <param> entries from the <hardware> block.
  try {
    const auto & p = info_.hardware_parameters;
    cfg_.serial_port = p.at("serial_port");
    cfg_.baud_rate = std::stoi(p.at("baud_rate"));
    cfg_.encoder_cpr = std::stod(p.at("encoder_cpr"));
    cfg_.gear_ratio = std::stod(p.at("gear_ratio"));
    if (p.count("velocity_filter_tau")) {cfg_.vel_filter_tau = std::stod(p.at("velocity_filter_tau"));}
    cfg_.use_sim = p.count("use_sim") && p.at("use_sim") == "true";
  } catch (const std::exception & e) {
    RCLCPP_FATAL(logger, "Invalid hardware parameter: %s", e.what());
    return CallbackReturn::ERROR;
  }
  if (cfg_.encoder_cpr <= 0.0 || cfg_.gear_ratio <= 0.0) {
    RCLCPP_FATAL(logger, "encoder_cpr and gear_ratio must be positive");
    return CallbackReturn::ERROR;
  }

  // 2. Validate that the URDF asks only for interfaces this plugin implements.
  for (const auto & joint : info_.joints) {
    if (joint.command_interfaces.size() != 1 ||
      joint.command_interfaces[0].name != hardware_interface::HW_IF_VELOCITY)
    {
      RCLCPP_FATAL(logger, "Joint '%s' needs exactly one velocity command interface",
        joint.name.c_str());
      return CallbackReturn::ERROR;
    }
    if (joint.state_interfaces.size() != 2 ||
      joint.state_interfaces[0].name != hardware_interface::HW_IF_POSITION ||
      joint.state_interfaces[1].name != hardware_interface::HW_IF_VELOCITY)
    {
      RCLCPP_FATAL(logger, "Joint '%s' needs position and velocity state interfaces",
        joint.name.c_str());
      return CallbackReturn::ERROR;
    }
  }

  // 3. Allocate everything once. NaN means "not yet valid".
  const size_t n = info_.joints.size();
  const double nan = std::numeric_limits<double>::quiet_NaN();
  hw_pos_.assign(n, nan);
  hw_vel_.assign(n, nan);
  hw_cmd_vel_.assign(n, nan);
  ticks_.assign(n, 0);
  cmd_buf_.assign(n, 0.0);
  return CallbackReturn::SUCCESS;
}

CallbackReturn DiffBotSystem::on_configure(const rclcpp_lifecycle::State &)
{
  const size_t n = info_.joints.size();
  if (cfg_.use_sim) {
    bus_ = std::make_unique<SimMotorBus>(n, cfg_.encoder_cpr, cfg_.gear_ratio);
  } else {
    // SerialMotorBus is your vendor-specific MotorBus implementation (not shown).
    // bus_ = std::make_unique<SerialMotorBus>(cfg_.serial_port, cfg_.baud_rate, n);
    RCLCPP_ERROR(rclcpp::get_logger("DiffBotSystem"), "No real driver linked; set use_sim:=true");
    return CallbackReturn::ERROR;
  }
  if (!bus_->open()) {
    RCLCPP_ERROR(rclcpp::get_logger("DiffBotSystem"), "Cannot open %s", cfg_.serial_port.c_str());
    return CallbackReturn::ERROR;
  }
  return CallbackReturn::SUCCESS;
}

CallbackReturn DiffBotSystem::on_cleanup(const rclcpp_lifecycle::State &)
{
  if (bus_) {bus_->close(); bus_.reset();}
  return CallbackReturn::SUCCESS;
}

std::vector<hardware_interface::StateInterface> DiffBotSystem::export_state_interfaces()
{
  std::vector<hardware_interface::StateInterface> out;
  out.reserve(info_.joints.size() * 2);
  for (size_t i = 0; i < info_.joints.size(); ++i) {
    out.emplace_back(info_.joints[i].name, hardware_interface::HW_IF_POSITION, &hw_pos_[i]);
    out.emplace_back(info_.joints[i].name, hardware_interface::HW_IF_VELOCITY, &hw_vel_[i]);
  }
  return out;
}

std::vector<hardware_interface::CommandInterface> DiffBotSystem::export_command_interfaces()
{
  std::vector<hardware_interface::CommandInterface> out;
  out.reserve(info_.joints.size());
  for (size_t i = 0; i < info_.joints.size(); ++i) {
    out.emplace_back(info_.joints[i].name, hardware_interface::HW_IF_VELOCITY, &hw_cmd_vel_[i]);
  }
  return out;
}

CallbackReturn DiffBotSystem::on_activate(const rclcpp_lifecycle::State &)
{
  // Start from a known-safe state: stopped, with the first read re-seeding state.
  for (size_t i = 0; i < hw_cmd_vel_.size(); ++i) {
    hw_cmd_vel_[i] = 0.0;
    hw_vel_[i] = 0.0;
  }
  first_read_ = true;
  return CallbackReturn::SUCCESS;
}

CallbackReturn DiffBotSystem::on_deactivate(const rclcpp_lifecycle::State &)
{
  std::fill(cmd_buf_.begin(), cmd_buf_.end(), 0.0);
  if (bus_) {bus_->write_rad_s(cmd_buf_);}  // best-effort stop
  return CallbackReturn::SUCCESS;
}

hardware_interface::return_type DiffBotSystem::read(
  const rclcpp::Time &, const rclcpp::Duration & period)
{
  if (!bus_->read_ticks(ticks_)) {
    return hardware_interface::return_type::ERROR;
  }
  const double dt = period.seconds();
  for (size_t i = 0; i < hw_pos_.size(); ++i) {
    const double pos = ticks_to_rad(ticks_[i], cfg_.encoder_cpr, cfg_.gear_ratio);
    if (first_read_ || dt <= 1e-9) {
      hw_vel_[i] = 0.0;
    } else {
      const double raw = (pos - hw_pos_[i]) / dt;
      const double a = lowpass_alpha(dt, cfg_.vel_filter_tau);
      hw_vel_[i] = a * raw + (1.0 - a) * hw_vel_[i];
    }
    hw_pos_[i] = pos;
  }
  first_read_ = false;
  return hardware_interface::return_type::OK;
}

hardware_interface::return_type DiffBotSystem::write(
  const rclcpp::Time &, const rclcpp::Duration &)
{
  for (size_t i = 0; i < hw_cmd_vel_.size(); ++i) {
    // Never forward NaN/inf to a motor driver.
    cmd_buf_[i] = std::isfinite(hw_cmd_vel_[i]) ? hw_cmd_vel_[i] : 0.0;
  }
  return bus_->write_rad_s(cmd_buf_) ?
         hardware_interface::return_type::OK : hardware_interface::return_type::ERROR;
}
}  // namespace my_robot_hardware

PLUGINLIB_EXPORT_CLASS(my_robot_hardware::DiffBotSystem, hardware_interface::SystemInterface)
```

**Key Points**

- Interface handles store raw pointers to member variables. The vectors must therefore never be resized after `export_*` runs.
- Validate the URDF against what the plugin supports in `on_init`, and fail early with a clear message.
- `read()` and `write()` must not allocate, block on unbounded I/O, or throw.
- Initialize command values to a safe value (zero velocity) in `on_activate`, and send a stop in `on_deactivate`.

#### Plugin Registration

Create the plugin description file:

```xml
<!-- my_robot_hardware_plugins.xml -->
<library path="my_robot_hardware">
  <class name="my_robot_hardware/DiffBotSystem"
         type="my_robot_hardware::DiffBotSystem"
         base_class_type="hardware_interface::SystemInterface">
    <description>Differential-drive system with velocity commands and encoder feedback.</description>
  </class>
</library>
```

Registration needs three things to line up: the `PLUGINLIB_EXPORT_CLASS` macro in the `.cpp`, this XML file, and the CMake call that installs it into the ament index.

```cmake
cmake_minimum_required(VERSION 3.16)
project(my_robot_hardware LANGUAGES CXX)

if(CMAKE_CXX_COMPILER_ID MATCHES "(GNU|Clang)")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

find_package(ament_cmake REQUIRED)
find_package(hardware_interface REQUIRED)
find_package(pluginlib REQUIRED)
find_package(rclcpp REQUIRED)
find_package(rclcpp_lifecycle REQUIRED)

add_library(my_robot_hardware SHARED src/diffbot_system.cpp)
target_compile_features(my_robot_hardware PUBLIC cxx_std_17)
target_include_directories(my_robot_hardware PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:include/${PROJECT_NAME}>)
ament_target_dependencies(my_robot_hardware PUBLIC
  hardware_interface pluginlib rclcpp rclcpp_lifecycle)

# Registers the plugin XML under the base-class package name.
pluginlib_export_plugin_description_file(hardware_interface my_robot_hardware_plugins.xml)

install(DIRECTORY include/ DESTINATION include/${PROJECT_NAME})
install(TARGETS my_robot_hardware
  EXPORT export_my_robot_hardware
  ARCHIVE DESTINATION lib
  LIBRARY DESTINATION lib
  RUNTIME DESTINATION bin)

if(BUILD_TESTING)
  find_package(ament_cmake_gtest REQUIRED)
  ament_add_gtest(test_conversions test/test_conversions.cpp)
  target_include_directories(test_conversions PRIVATE include)
endif()

ament_export_targets(export_my_robot_hardware HAS_LIBRARY_TARGET)
ament_export_dependencies(hardware_interface pluginlib rclcpp rclcpp_lifecycle)
ament_package()
```

`package.xml` dependencies:

```xml
<buildtool_depend>ament_cmake</buildtool_depend>
<depend>hardware_interface</depend>
<depend>pluginlib</depend>
<depend>rclcpp</depend>
<depend>rclcpp_lifecycle</depend>
<test_depend>ament_cmake_gtest</test_depend>
```

On newer distributions, `ament_target_dependencies` is being deprecated in favor of linking imported targets directly, for example `target_link_libraries(my_robot_hardware PUBLIC hardware_interface::hardware_interface pluginlib::pluginlib rclcpp::rclcpp rclcpp_lifecycle::rclcpp_lifecycle)`.

#### Actuator and Sensor Variants

The same pattern applies to the other two base classes.

```cpp
// Single-joint drive
class MyActuator : public hardware_interface::ActuatorInterface
{
  CallbackReturn on_init(const hardware_interface::HardwareInfo & info) override;
  std::vector<hardware_interface::StateInterface> export_state_interfaces() override;
  std::vector<hardware_interface::CommandInterface> export_command_interfaces() override;
  hardware_interface::return_type read(const rclcpp::Time &, const rclcpp::Duration &) override;
  hardware_interface::return_type write(const rclcpp::Time &, const rclcpp::Duration &) override;
};

// Read-only device (no command interfaces, no write())
class MyImu : public hardware_interface::SensorInterface
{
  CallbackReturn on_init(const hardware_interface::HardwareInfo & info) override;
  std::vector<hardware_interface::StateInterface> export_state_interfaces() override;
  hardware_interface::return_type read(const rclcpp::Time &, const rclcpp::Duration &) override;
};
```

A sensor is declared with a `<sensor>` tag instead of `<joint>`:

```xml
<ros2_control name="Imu" type="sensor">
  <hardware><plugin>my_robot_hardware/MyImu</plugin></hardware>
  <sensor name="imu">
    <state_interface name="orientation.x"/>
    <state_interface name="orientation.y"/>
    <state_interface name="orientation.z"/>
    <state_interface name="orientation.w"/>
    <state_interface name="angular_velocity.z"/>
  </sensor>
</ros2_control>
```

Non-joint, non-sensor signals such as digital I/O, brakes, or temperatures use `<gpio>` tags with arbitrary interface names.

#### Command Mode Switching

If a joint supports multiple command types (for example position and velocity), the hardware must know which one is active. Override the mode-switch hooks on the hardware component:

```cpp
hardware_interface::return_type prepare_command_mode_switch(
  const std::vector<std::string> & start_interfaces,
  const std::vector<std::string> & stop_interfaces) override
{
  // Validate (non-RT): reject mixing modes on the same joint.
  // Return ERROR to refuse the switch.
  return hardware_interface::return_type::OK;
}

hardware_interface::return_type perform_command_mode_switch(
  const std::vector<std::string> & start_interfaces,
  const std::vector<std::string> & stop_interfaces) override
{
  // Apply (called right before the next write): reconfigure the drive.
  return hardware_interface::return_type::OK;
}
```

#### Error Handling

| Event | Recommended handling |
| --- | --- |
| Bad URDF parameter | Return `CallbackReturn::ERROR` from `on_init` with a clear log message |
| Cannot open device | Return `ERROR` or `FAILURE` from `on_configure` |
| Transient bus error | Count consecutive failures in `read()`, return `ERROR` only past a threshold |
| Unrecoverable fault | Return `return_type::ERROR` from `read()`/`write()`. The framework then handles the component's error state |
| Component error recovery | Implement `on_error()` to bring the device to a safe state |

Details of how the Controller Manager reacts to `return_type::ERROR` (for example deactivating the component or the controllers that use it) differ by version. Check the release documentation for your distribution.

#### Threading and Asynchronous Components

If device I/O can exceed the control period (slow serial, network, vendor SDK), do not block the RT loop. Two standard patterns apply:

1. **Background I/O thread.** A non-RT thread owns the device, continuously refreshes a double buffer or lock-free snapshot, and consumes the latest command. `read()` and `write()` only copy between that snapshot and the interface variables in bounded time.
2. **Asynchronous hardware component.** Recent `ros2_control` releases can run a component's `read()`/`write()` in its own thread, configured from the `<ros2_control>` tag (`is_async` and a thread priority). [Unverified] The exact attribute names and availability depend on the distribution, so confirm in the documentation of your release.

### Controller Plugin Development

This example implements a `JointPController`: a proportional position controller that outputs velocity commands. It uses state interfaces `position` and command interfaces `velocity`, accepts targets over a topic, saturates the output, and stops safely if targets go stale:

$$v_{cmd,i} = \mathrm{clip}\big(K_p\,(\theta_{ref,i} - \theta_i),\,-v_{max},\,v_{max}\big)$$

#### Declarative Parameters

`generate_parameter_library` generates a typed parameter struct, a listener, and validators from YAML.

```yaml
# src/joint_p_controller_parameters.yaml
joint_p_controller:
  joints:
    type: string_array
    default_value: []
    description: "Joint names to control."
    validation:
      size_gt<>: [0]
      unique<>: null
  gain:
    type: double
    default_value: 1.0
    description: "Proportional gain Kp (1/s)."
    validation:
      gt_eq<>: [0.0]
  max_velocity:
    type: double
    default_value: 1.0
    description: "Output saturation (rad/s)."
    validation:
      gt<>: [0.0]
  command_timeout:
    type: double
    default_value: 0.5
    description: "Seconds without a target before stopping. 0 disables."
    validation:
      gt_eq<>: [0.0]
```

#### Header

```cpp
// include/my_robot_controllers/joint_p_controller.hpp
#ifndef MY_ROBOT_CONTROLLERS__JOINT_P_CONTROLLER_HPP_
#define MY_ROBOT_CONTROLLERS__JOINT_P_CONTROLLER_HPP_

#include <memory>
#include <string>
#include <vector>

#include "controller_interface/controller_interface.hpp"
#include "rclcpp/subscription.hpp"
#include "realtime_tools/realtime_buffer.hpp"
#include "std_msgs/msg/float64_multi_array.hpp"

#include "joint_p_controller_parameters.hpp"  // generated

namespace my_robot_controllers
{
class JointPController : public controller_interface::ControllerInterface
{
public:
  controller_interface::CallbackReturn on_init() override;

  controller_interface::InterfaceConfiguration command_interface_configuration() const override;
  controller_interface::InterfaceConfiguration state_interface_configuration() const override;

  controller_interface::CallbackReturn on_configure(
    const rclcpp_lifecycle::State & previous_state) override;
  controller_interface::CallbackReturn on_activate(
    const rclcpp_lifecycle::State & previous_state) override;
  controller_interface::CallbackReturn on_deactivate(
    const rclcpp_lifecycle::State & previous_state) override;

  controller_interface::return_type update(
    const rclcpp::Time & time, const rclcpp::Duration & period) override;

protected:
  struct Target
  {
    std::vector<double> values;
    double stamp_s{0.0};
  };

  std::shared_ptr<joint_p_controller::ParamListener> param_listener_;
  joint_p_controller::Params params_;
  realtime_tools::RealtimeBuffer<Target> rt_target_;
  rclcpp::Subscription<std_msgs::msg::Float64MultiArray>::SharedPtr target_sub_;
};
}  // namespace my_robot_controllers

#endif  // MY_ROBOT_CONTROLLERS__JOINT_P_CONTROLLER_HPP_
```

#### Implementation

```cpp
// src/joint_p_controller.cpp
#include "my_robot_controllers/joint_p_controller.hpp"

#include <algorithm>
#include <cmath>

#include "hardware_interface/types/hardware_interface_type_values.hpp"
#include "pluginlib/class_list_macros.hpp"

namespace my_robot_controllers
{
using controller_interface::CallbackReturn;

CallbackReturn JointPController::on_init()
{
  try {
    param_listener_ = std::make_shared<joint_p_controller::ParamListener>(get_node());
  } catch (const std::exception & e) {
    fprintf(stderr, "Exception during on_init: %s\n", e.what());
    return CallbackReturn::ERROR;
  }
  return CallbackReturn::SUCCESS;
}

controller_interface::InterfaceConfiguration
JointPController::command_interface_configuration() const
{
  controller_interface::InterfaceConfiguration cfg;
  cfg.type = controller_interface::interface_configuration_type::INDIVIDUAL;
  for (const auto & j : params_.joints) {
    cfg.names.push_back(j + "/" + hardware_interface::HW_IF_VELOCITY);
  }
  return cfg;
}

controller_interface::InterfaceConfiguration
JointPController::state_interface_configuration() const
{
  controller_interface::InterfaceConfiguration cfg;
  cfg.type = controller_interface::interface_configuration_type::INDIVIDUAL;
  for (const auto & j : params_.joints) {
    cfg.names.push_back(j + "/" + hardware_interface::HW_IF_POSITION);
  }
  return cfg;
}

CallbackReturn JointPController::on_configure(const rclcpp_lifecycle::State &)
{
  params_ = param_listener_->get_params();
  const size_t n = params_.joints.size();

  Target init;
  init.values.assign(n, 0.0);  // allocate here, never in update()
  rt_target_.writeFromNonRT(init);

  target_sub_ = get_node()->create_subscription<std_msgs::msg::Float64MultiArray>(
    "~/target", rclcpp::SystemDefaultsQoS(),
    [this, n](const std_msgs::msg::Float64MultiArray::SharedPtr msg) {
      if (msg->data.size() != n) {
        RCLCPP_WARN(get_node()->get_logger(),
          "Target has %zu entries, expected %zu", msg->data.size(), n);
        return;
      }
      Target t;
      t.values = msg->data;
      t.stamp_s = get_node()->now().seconds();
      rt_target_.writeFromNonRT(t);
    });
  return CallbackReturn::SUCCESS;
}

CallbackReturn JointPController::on_activate(const rclcpp_lifecycle::State &)
{
  // Hold the current pose on activation to avoid a jump.
  Target hold;
  hold.values.resize(state_interfaces_.size());
  for (size_t i = 0; i < state_interfaces_.size(); ++i) {
    const double pos = state_interfaces_[i].get_value();
    if (std::isnan(pos)) {
      RCLCPP_ERROR(get_node()->get_logger(), "Initial position of joint %zu is NaN", i);
      return CallbackReturn::ERROR;
    }
    hold.values[i] = pos;
  }
  hold.stamp_s = get_node()->now().seconds();
  rt_target_.writeFromNonRT(hold);
  return CallbackReturn::SUCCESS;
}

CallbackReturn JointPController::on_deactivate(const rclcpp_lifecycle::State &)
{
  for (auto & c : command_interfaces_) {c.set_value(0.0);}
  return CallbackReturn::SUCCESS;
}

controller_interface::return_type JointPController::update(
  const rclcpp::Time & time, const rclcpp::Duration &)
{
  const Target * t = rt_target_.readFromRT();
  const size_t n = command_interfaces_.size();
  if (t == nullptr || t->values.size() != n) {
    return controller_interface::return_type::ERROR;
  }

  const bool stale = params_.command_timeout > 0.0 &&
    (time.seconds() - t->stamp_s) > params_.command_timeout;

  for (size_t i = 0; i < n; ++i) {
    double v = 0.0;
    if (!stale) {
      const double err = t->values[i] - state_interfaces_[i].get_value();
      v = std::clamp(params_.gain * err, -params_.max_velocity, params_.max_velocity);
    }
    command_interfaces_[i].set_value(v);
  }
  return controller_interface::return_type::OK;
}
}  // namespace my_robot_controllers

PLUGINLIB_EXPORT_CLASS(my_robot_controllers::JointPController, controller_interface::ControllerInterface)
```

**Key Points**

- `command_interface_configuration()` and `state_interface_configuration()` declare what the controller needs. The vector order of `command_interfaces_` and `state_interfaces_` matches the order of the names returned.
- Parameters are read into `params_` in `on_configure`, which is non-RT. Copying a parameter struct that contains vectors or strings in `update()` can allocate memory, so avoid it there.
- A `RealtimeBuffer` hands data from the non-RT subscriber callback to the RT `update()` without locks that could block the RT thread.
- `update()` compares `time` (the Controller Manager's clock) with a timestamp from `get_node()->now()`. Both normally use ROS time, so the difference is meaningful. If you mix clock types, convert explicitly.
- `LoanedStateInterface::get_value()` and `LoanedCommandInterface::set_value()` are the Jazzy-baseline accessors. In newer releases these evolve toward `get_optional<T>()` / `set_value<T>()` with return values you should check.

#### Registration and Build

```xml
<!-- my_robot_controllers_plugins.xml -->
<library path="my_robot_controllers">
  <class name="my_robot_controllers/JointPController"
         type="my_robot_controllers::JointPController"
         base_class_type="controller_interface::ControllerInterface">
    <description>Proportional joint position controller with velocity output.</description>
  </class>
</library>
```

```cmake
cmake_minimum_required(VERSION 3.16)
project(my_robot_controllers LANGUAGES CXX)

find_package(ament_cmake REQUIRED)
find_package(controller_interface REQUIRED)
find_package(generate_parameter_library REQUIRED)
find_package(hardware_interface REQUIRED)
find_package(pluginlib REQUIRED)
find_package(rclcpp REQUIRED)
find_package(rclcpp_lifecycle REQUIRED)
find_package(realtime_tools REQUIRED)
find_package(std_msgs REQUIRED)

generate_parameter_library(joint_p_controller_parameters
  src/joint_p_controller_parameters.yaml)

add_library(my_robot_controllers SHARED src/joint_p_controller.cpp)
target_compile_features(my_robot_controllers PUBLIC cxx_std_17)
target_include_directories(my_robot_controllers PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:include/${PROJECT_NAME}>)
target_link_libraries(my_robot_controllers PUBLIC joint_p_controller_parameters)
ament_target_dependencies(my_robot_controllers PUBLIC
  controller_interface hardware_interface pluginlib rclcpp
  rclcpp_lifecycle realtime_tools std_msgs)

pluginlib_export_plugin_description_file(controller_interface my_robot_controllers_plugins.xml)

install(DIRECTORY include/ DESTINATION include/${PROJECT_NAME})
install(TARGETS my_robot_controllers joint_p_controller_parameters
  EXPORT export_my_robot_controllers
  ARCHIVE DESTINATION lib
  LIBRARY DESTINATION lib
  RUNTIME DESTINATION bin)

ament_export_targets(export_my_robot_controllers HAS_LIBRARY_TARGET)
ament_export_dependencies(controller_interface hardware_interface pluginlib
  rclcpp rclcpp_lifecycle realtime_tools std_msgs)
ament_package()
```

#### Chainable Controllers

A **chainable controller** exposes *reference interfaces* that another controller can write, so controllers can be stacked (for example position loop feeding a velocity loop) inside one real-time cycle without topic latency. Derive from `controller_interface::ChainableControllerInterface` and implement these hooks (names and signatures follow the Jazzy baseline):

```cpp
class CascadeController : public controller_interface::ChainableControllerInterface
{
protected:
  // Interfaces other controllers may command (the "input" of this controller).
  std::vector<hardware_interface::CommandInterface> on_export_reference_interfaces() override;

  // Called when another controller starts/stops commanding this one.
  bool on_set_chained_mode(bool chained_mode) override;

  // Chained mode off: fill reference_interfaces_ from topic subscribers.
  controller_interface::return_type update_reference_from_subscribers(
    const rclcpp::Time & time, const rclcpp::Duration & period) override;

  // Always: compute outputs and write the command interfaces.
  controller_interface::return_type update_and_write_commands(
    const rclcpp::Time & time, const rclcpp::Duration & period) override;
};
```

The Controller Manager sorts chained controllers so upstream controllers update before downstream ones. In chained mode, the downstream controller ignores its topic input and reads `reference_interfaces_` written by the upstream controller.

### Configuration and Launch

#### Controller Manager YAML

```yaml
# config/controllers.yaml
controller_manager:
  ros__parameters:
    update_rate: 100  # Hz

    joint_state_broadcaster:
      type: joint_state_broadcaster/JointStateBroadcaster

    joint_p_controller:
      type: my_robot_controllers/JointPController

joint_p_controller:
  ros__parameters:
    joints: [left_wheel_joint, right_wheel_joint]
    gain: 4.0
    max_velocity: 6.28
    command_timeout: 0.5
```

The `type` string must match the `name` attribute of the `<class>` entry in the plugin XML.

#### Launch File

```python
from launch import LaunchDescription
from launch.substitutions import Command, FindExecutable, PathJoinSubstitution
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue
from launch_ros.substitutions import FindPackageShare


def generate_launch_description():
    pkg = FindPackageShare("my_robot_bringup")
    xacro_file = PathJoinSubstitution([pkg, "urdf", "diffbot.urdf.xacro"])
    robot_description = {
        "robot_description": ParameterValue(
            Command([FindExecutable(name="xacro"), " ", xacro_file, " use_sim:=true"]),
            value_type=str,
        )
    }
    controllers = PathJoinSubstitution([pkg, "config", "controllers.yaml"])

    return LaunchDescription([
        Node(package="robot_state_publisher", executable="robot_state_publisher",
             parameters=[robot_description]),
        Node(package="controller_manager", executable="ros2_control_node",
             parameters=[robot_description, controllers], output="screen"),
        Node(package="controller_manager", executable="spawner",
             arguments=["joint_state_broadcaster"]),
        Node(package="controller_manager", executable="spawner",
             arguments=["joint_p_controller"]),
    ])
```

The `spawner` loads, configures, and activates each controller through the Controller Manager's services.

### Build, Run, and Verify

**Example**

```bash
# Build both packages
colcon build --packages-select my_robot_hardware my_robot_controllers my_robot_bringup
source install/setup.bash

# Confirm the plugins were registered in the ament index
ls "$(ros2 pkg prefix my_robot_hardware)/share/ament_index/resource_index/hardware_interface__pluginlib__plugin/"
ls "$(ros2 pkg prefix my_robot_controllers)/share/ament_index/resource_index/controller_interface__pluginlib__plugin/"

# Launch and inspect
ros2 launch my_robot_bringup bringup.launch.py
ros2 control list_hardware_components
ros2 control list_hardware_interfaces
ros2 control list_controllers

# Send a target (rad) to both wheels
ros2 topic pub --once /joint_p_controller/target std_msgs/msg/Float64MultiArray "{data: [1.0, 1.0]}"
ros2 topic echo /joint_states --once
```

**Output**

The exact formatting of `ros2 control` output may vary by version. A representative result:

```text
$ ros2 control list_hardware_components
Hardware Component 1
        name: DiffBotSystem
        type: system
        plugin name: my_robot_hardware/DiffBotSystem
        state: id=3 label=active
        command interfaces
                left_wheel_joint/velocity [available] [claimed]
                right_wheel_joint/velocity [available] [claimed]
        state interfaces
                left_wheel_joint/position [available]
                left_wheel_joint/velocity [available]
                right_wheel_joint/position [available]
                right_wheel_joint/velocity [available]

$ ros2 control list_controllers
joint_state_broadcaster joint_state_broadcaster/JointStateBroadcaster  active
joint_p_controller      my_robot_controllers/JointPController          active
```

A command interface marked `[claimed]` is currently loaned to an active controller. If you try to activate a second controller that needs the same command interface, the activation is rejected.

### Real-Time Design

The `read` → `update` → `write` loop is a hard-deadline path. Missing deadlines produces jitter in motor commands, which shows up as vibration, instability, or watchdog trips.

#### Rules for RT Code

| Do | Avoid in `read`/`update`/`write` |
| --- | --- |
| Preallocate all vectors, buffers, and filters in `on_init`/`on_configure` | `new`, `malloc`, `std::vector::push_back` growth, `std::string` construction |
| Use `realtime_tools::RealtimeBuffer` or lock-free structures for cross-thread data | `std::mutex::lock()` (can block on a non-RT holder) |
| Use bounded or non-blocking device I/O | Blocking serial reads, DNS, file I/O |
| Log rarely (state changes, once on error) | Unthrottled `RCLCPP_INFO` every cycle |
| Keep per-cycle work $O(\text{joints})$ and small | Heavy math, dynamic dispatch chains, exceptions |

#### System Setup

For hard real-time behavior, use a `PREEMPT_RT` kernel and grant the user real-time scheduling rights:

```text
# /etc/security/limits.conf
@realtime soft rtprio 99
@realtime soft priority 99
@realtime soft memlock unlimited
```

Add the control user to the `realtime` group. `ros2_control_node` can then request a real-time scheduling priority and lock memory. [Unverified] The parameter names for thread priority and CPU affinity differ between releases, so check the documentation for your distribution. [Inference] A common practical goal is for worst-case cycle jitter to stay under roughly 10% of $T$. Measure on your own hardware with a tool such as `cyclictest` rather than assuming this figure.

#### Watchdogs and Safe States

- The controller zeroes commands on deactivation and on stale targets.
- The hardware component zeroes commands on `on_deactivate` and rejects non-finite values in `write()`.
- Put a hardware-level watchdog on the device (many motor drives stop if no command arrives within a deadline). This protects against a crashed or stalled control process.

### Testing

#### Unit Tests for Pure Logic

```cpp
// test/test_conversions.cpp
#include <gtest/gtest.h>

#include <cmath>

#include "my_robot_hardware/conversions.hpp"

using my_robot_hardware::ticks_to_rad;
using my_robot_hardware::lowpass_alpha;

TEST(Conversions, FullOutputRevolution)
{
  // 2048 counts/rev motor with 30:1 gearbox -> 61440 ticks per output revolution.
  EXPECT_NEAR(ticks_to_rad(2048 * 30, 2048.0, 30.0), 2.0 * M_PI, 1e-9);
}

TEST(Conversions, NegativeTicksGiveNegativeAngle)
{
  EXPECT_LT(ticks_to_rad(-100, 2048.0, 30.0), 0.0);
}

TEST(Conversions, ZeroTauDisablesFilter)
{
  EXPECT_DOUBLE_EQ(lowpass_alpha(0.01, 0.0), 1.0);
}
```

#### Integration Tests

1. **Mock hardware first.** Replace the plugin with `mock_components/GenericSystem` in the xacro so controller logic can be validated with no custom hardware code.
2. **Simulated bus second.** Run your plugin with `use_sim:=true` (the `SimMotorBus`) to exercise `on_init`, interface export, and the read/write path.
3. **Launch-level tests.** Use `launch_testing` to start `ros2_control_node`, wait for `list_controllers` to report `active`, publish a target, and assert that `/joint_states` converges.
4. **Hardware-in-the-loop last.** Use low gains, limited velocity (`<param name="max">` on command interfaces), and a physical e-stop.

Controller unit tests can also instantiate the controller class in a gtest fixture and call `init`, `configure`, and `update` with hand-assigned interface handles. The test utilities and fixture signatures differ by release, so base them on the controller tests shipped in the `ros2_controllers` repository for your distribution.

### Debugging and Common Pitfalls

| Symptom | Likely cause | Resolution |
| --- | --- | --- |
| `According to the loaded plugin descriptions the class X with base class type Y does not exist` | Plugin XML not exported, wrong `name`, or library `path` mismatch | Verify `pluginlib_export_plugin_description_file`, the `<class name=...>` string, and the ament index listing |
| `Failed to load controller` with type error | `type:` in YAML does not match the plugin XML class name | Make the strings identical (`package/ClassName`) |
| Controller fails to activate with unavailable or claimed interface | Interface name mismatch, or another controller owns it | Compare `ros2 control list_hardware_interfaces` against your configuration |
| Crash or garbage values in states | Interface vectors resized after export, or dangling pointers | Allocate member vectors once in `on_init` and never resize them |
| Robot jumps on activation | Command not initialized, or target not seeded | Zero commands in `on_activate`. Seed the controller target with current state |
| NaN in `/joint_states` | State variables initialized to NaN and never read | Seed state in the first `read()` after activation |
| Update-rate warnings or jitter | Blocking I/O, allocation, or logging in the RT path | Profile with `perf`/`ltrace`, move I/O to a background thread |
| Parameters ignored | Param file namespace differs from the node name, or parameters read before configure | Match the YAML top-level key to the controller name; load in `on_configure` |
| Controller works in mock but not on hardware | Units, sign conventions, or gear ratio wrong | Unit-test conversions and verify against a measured revolution |

Useful commands:

```bash
ros2 control list_controllers -v
ros2 control list_hardware_components -v
ros2 control set_controller_state joint_p_controller inactive
ros2 control load_controller --set-state active joint_p_controller
ros2 param get /joint_p_controller gain
ros2 topic hz /joint_states
```

### Design Best Practices

- **Separate driver from plugin.** Keep device protocol code in a ROS-free library behind an interface (like `MotorBus`) so it can be tested with simulation and reused outside `ros2_control`.
- **Validate early, fail loudly.** Check URDF structure and parameters in `on_init`, with messages that name the offending joint or parameter.
- **Be explicit about units.** Interfaces use SI units by convention (rad, rad/s, N·m, m). Convert at the hardware boundary.
- **Make safety the default.** Zero commands on activation, deactivation, stale input, and non-finite values.
- **Use limits.** Declare `min`/`max` on command interfaces in URDF and apply joint limits in the controller or via the limits library your stack uses.
- **Keep controllers hardware-agnostic.** A controller should request only interface *names*. This allows swapping hardware, mock, and simulation plugins without recompiling.
- **Prefer declarative parameters.** Use `generate_parameter_library` for typed access, validation, and documentation in one YAML.
- **Document the interface contract.** For each plugin, record exported interfaces, required URDF parameters, units, and expected update rate.

**Conclusion**

Developing for `ros2_control` comes down to implementing two small, well-defined contracts. A hardware plugin exports named state and command interfaces and moves values between those interfaces and a device within a bounded `read()`/`write()` cycle. A controller plugin declares the interfaces it needs, then computes commands inside a real-time-safe `update()`. Correct `pluginlib` registration, lifecycle-aware initialization, preallocated memory, and safe-state handling matter as much as the control law itself. Because both plugin types depend on stable interface names rather than on each other, the same controller can run unchanged on mock hardware, a simulator, and a real robot.

**Related Topics**

- Chainable controllers and controller chaining (cascade position, velocity, and effort loops)
- `joint_state_broadcaster`, `diff_drive_controller`, and `joint_trajectory_controller` internals
- Custom interfaces: GPIO, sensors, and non-standard command types
- Asynchronous hardware components and multi-rate read/write
- Joint limits, transmissions, and mimic joints in `ros2_control`
- Simulator integration with `gz_ros2_control` and `mock_components`
- Real-time Linux (`PREEMPT_RT`), CPU isolation, and latency profiling
- EtherCAT, CAN (CANopen/CiA 402), and Modbus drivers behind `ros2_control`
- `generate_parameter_library` advanced validation and dynamic parameters
- `realtime_tools` utilities: real-time publishers, buffers, and clocks
- Testing strategies: launch_testing, hardware-in-the-loop, and fault injection
- Safety architectures: watchdogs, e-stop chains, and fail-safe state machines