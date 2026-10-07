## Hardware-software integration workflows


### Overview

**Hardware-software integration** is the disciplined process of combining physical components (compute, sensors, drives, power systems, and embedded controllers) with the software that operates them, so that the assembled Autonomous Mobile Robot (AMR) behaves as specified. The work covers interface definition, bring-up, drivers and firmware, middleware wiring, calibration, simulation, testing, deployment, and monitoring.

AMR integration is difficult because faults are often ambiguous. A wrong pose estimate can come from a bad wheel-radius parameter, a loose encoder connector, a timestamp offset, a driver bug, or an actual localization defect. A repeatable workflow narrows the search by verifying each layer before the next one is built on top of it.

**Key Points**

- Integrate **bottom-up and incrementally**: power, then buses, then firmware, then drivers, then middleware, then autonomy. Each stage has an explicit exit test.
- Write down every hardware-software boundary as an **Interface Control Document (ICD)** before writing code against it.
- Keep **hard real-time loops** (motor control, protective stops) on the microcontroller or drive, and keep **soft real-time and compute-heavy work** (perception, planning) on the main computer.
- Use **one hardware abstraction**, so the same software runs against real hardware, a simulator, and a bench rig with only a configuration change.
- Treat **time, frames, and units** as first-class interface properties. Most integration bugs are mismatches in one of these.
- Safety functions must be implemented in independent, safety-rated hardware and must not depend on the correctness of the application software.
- Automate what can be automated (builds, unit tests, simulation tests, flashing, hardware-in-the-loop tests) and keep manual vehicle tests for what cannot.

### Integration Lifecycle

```mermaid
flowchart TD
    A["Requirements and interface definition"] --> B["Hardware bring-up"]
    B --> C["Firmware and driver development"]
    C --> D["Middleware integration"]
    D --> E["Software-in-the-loop simulation"]
    E --> F["Hardware-in-the-loop bench testing"]
    F --> G["Vehicle integration and calibration"]
    G --> H["System validation"]
    H --> I["Deployment and updates"]
    I --> J["Field monitoring and feedback"]
    J --> A
    F -->|"interface or timing defects"| C
    G -->|"driver or parameter defects"| C
    H -->|"requirement gaps"| A
```

| Stage | Purpose | Exit criterion (example) |
| --- | --- | --- |
| Requirements and interfaces | Define what crosses each boundary | ICDs reviewed and versioned |
| Hardware bring-up | Prove power, wiring, and buses | Every device enumerates and responds |
| Firmware and drivers | Expose hardware as clean software interfaces | Raw data matches an independent reference |
| Middleware integration | Wire drivers into the robot software framework | Topics, frames, and rates as specified |
| Software-in-the-loop | Run the full stack against a simulator | Autonomy tests pass in simulation |
| Hardware-in-the-loop | Run real controllers against simulated or replayed I/O | Timing and fault handling verified |
| Vehicle integration | Assemble and calibrate on the robot | Calibration residuals within tolerance |
| System validation | Verify against requirements | Acceptance tests signed off |
| Deployment | Ship reproducibly | Robot reproducible from a tagged release |
| Field monitoring | Detect drift and faults | Health dashboards and alerts live |

### Layered Architecture and Responsibility Split

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="100%" role="img" aria-label="AMR hardware-software stack (svg_diagram)">
<title>AMR Hardware-Software Stack (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">AMR Hardware-Software Stack (svg_diagram)</text>
<rect x="40" y="46" width="520" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="300" y="73" text-anchor="middle" font-size="13" fill="currentColor">Application: missions, behavior logic, fleet interface</text>
<rect x="40" y="98" width="520" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="300" y="125" text-anchor="middle" font-size="13" fill="currentColor">Autonomy: perception, localization, planning, control</text>
<rect x="40" y="150" width="520" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="300" y="177" text-anchor="middle" font-size="13" fill="currentColor">Middleware: ROS 2 nodes, topics, TF, parameters, DDS</text>
<rect x="40" y="202" width="520" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="300" y="229" text-anchor="middle" font-size="13" fill="currentColor">Hardware abstraction: drivers, ros2_control hardware interfaces</text>
<rect x="40" y="254" width="520" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="300" y="281" text-anchor="middle" font-size="13" fill="currentColor">Operating system: Linux kernel, udev, network stack, time sync</text>
<rect x="40" y="306" width="520" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text x="300" y="333" text-anchor="middle" font-size="13" fill="currentColor">Buses and links: CAN, UART, Ethernet, USB, EtherCAT</text>
<rect x="40" y="358" width="520" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="300" y="385" text-anchor="middle" font-size="13" fill="currentColor">Firmware: motor loops, sensor sampling, protection, watchdog</text>
<rect x="40" y="410" width="520" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="300" y="437" text-anchor="middle" font-size="13" fill="currentColor">Electronics and mechanics: power, drives, motors, sensors</text>
<rect x="590" y="46" width="140" height="304" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="660" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Main computer</text>
<text x="660" y="92" text-anchor="middle" font-size="11" fill="currentColor">soft real-time</text>
<text x="660" y="108" text-anchor="middle" font-size="11" fill="currentColor">10 Hz to 200 Hz</text>
<rect x="590" y="358" width="140" height="96" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="660" y="384" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">MCU / drive</text>
<text x="660" y="404" text-anchor="middle" font-size="11" fill="currentColor">hard real-time</text>
<text x="660" y="420" text-anchor="middle" font-size="11" fill="currentColor">1 kHz to 20 kHz</text>
<text x="660" y="250" text-anchor="middle" font-size="11" fill="currentColor">boundary:</text>
<text x="660" y="266" text-anchor="middle" font-size="11" fill="currentColor">the ICD lives</text>
<text x="660" y="282" text-anchor="middle" font-size="11" fill="currentColor">on the dashed</text>
<text x="660" y="298" text-anchor="middle" font-size="11" fill="currentColor">bus layer</text>
</svg>

#### Deciding What Runs Where

| Function | Typical location | Reason |
| --- | --- | --- |
| Motor current and velocity loops | Drive or MCU | Needs deterministic timing at kHz rates |
| Encoder counting, PWM generation | MCU or drive | Hardware timers and counters |
| Safety stop, watchdogs, brake control | Safety-rated hardware plus MCU | Must work when the computer hangs |
| IMU sampling and timestamping | MCU or sensor with hardware timestamps | Low jitter timestamps |
| Battery management | Battery management system (BMS) | Cell-level protection is independent |
| Odometry integration and fusion | Main computer | Needs flexible math and sensor inputs |
| Perception, localization, planning | Main computer (CPU, GPU) | Compute-heavy, tolerant of jitter |
| Fleet communication, logging | Main computer | Networking and storage |

The general rule is that anything whose failure must be handled within milliseconds, regardless of what the operating system is doing, belongs on dedicated hardware.

### Interface Definition

An **Interface Control Document (ICD)** specifies everything both sides of a boundary must agree on. Writing it first turns integration from guesswork into verification.

| ICD field | Contents |
| --- | --- |
| Physical | Connector, pinout, voltage levels, cable type, length limit |
| Electrical | Power draw, inrush, signaling standard, termination |
| Protocol | Framing, message IDs, byte order, checksums, versioning |
| Semantics | Units, sign conventions, coordinate frames, valid ranges |
| Timing | Rates, latency budget, timeouts, startup order |
| Fault behavior | What each side does on timeout, CRC error, or invalid data |

**Example**

A machine-readable ICD fragment for a UART link between the main computer and a motor-control MCU:

```yaml
interface: mcu_to_host
version: 1.2.0
transport:
  type: uart
  port: /dev/amr_mcu
  baud: 921600
  framing: "sync AA55, len, type, payload, crc16-ccitt-false"
  byte_order: little_endian
messages:
  - id: 0x01
    name: CMD_WHEEL_VEL
    direction: host_to_mcu
    rate_hz: 50
    payload: "f32 left_rad_s, f32 right_rad_s"
    timeout_ms: 200
    on_timeout: zero_velocity
  - id: 0x81
    name: STATE_WHEELS
    direction: mcu_to_host
    rate_hz: 100
    payload: "i32 left_ticks, i32 right_ticks, u32 mcu_time_us"
  - id: 0x82
    name: STATE_POWER
    direction: mcu_to_host
    rate_hz: 10
    payload: "f32 battery_v, f32 current_a, u8 flags"
  - id: 0x90
    name: FAULT
    direction: mcu_to_host
    rate_hz: on_event
    payload: "u16 fault_code, u32 mcu_time_us"
conventions:
  wheel_positive_direction: forward
  units: "SI; angles in rad; times in seconds unless suffixed"
```

Practices that keep ICDs useful:

- Store ICDs in version control next to the code that implements them, and generate code, documentation, and test fixtures from a single source where possible.
- Include a **version handshake** at connect time. Refuse to operate on a major-version mismatch and warn on a minor mismatch.
- Specify **sign conventions and frames explicitly**. The most common bugs are a mirrored wheel, an inverted gyro axis, and degrees passed where radians are expected.
- Specify **fault behavior** for both sides, not only the nominal path.

### Hardware Bring-Up Workflow

Bring-up proves the physical layer before any application software depends on it.

#### Staged Procedure

1. **Visual and continuity inspection:** check connectors, polarity, crimps, shield terminations, and grounding against the wiring diagram.
2. **Unpowered measurements:** check for shorts between power rails and ground, and verify continuity of e-stop and safety loops.
3. **Powered, actuators disabled:** bring up rails one at a time through a current-limited supply where practical, and verify voltages under load.
4. **Compute and OS:** confirm boot, storage, networking, and thermal behavior.
5. **Buses and devices:** confirm each device enumerates and returns data.
6. **Actuators, wheels lifted:** command small motions with the robot on a stand, verifying direction, encoder sign, and stop behavior.
7. **Safety functions:** test e-stop, protective fields, and brake release before any floor testing.
8. **First floor motion:** low speed, clear area, with a person at the e-stop.

#### Communication Buses

| Bus or link | Typical AMR use | Integration notes |
| --- | --- | --- |
| UART (serial) | MCU link, GPS, simple sensors | Point-to-point, needs framing and CRC, watch baud and voltage levels |
| CAN / CAN FD | Motor drives, BMS, distributed nodes | Multi-node, needs correct termination (commonly 120 ohm at both ends), consistent bit timing |
| RS-485 / Modbus RTU | Industrial drives and sensors | Differential and multi-drop, needs termination and biasing |
| EtherCAT | Servo drives, distributed I/O | Needs a real-time master, network scan and configuration step |
| Gigabit Ethernet | LiDAR, GigE cameras | Needs static addressing, adequate bandwidth, jumbo frames sometimes |
| USB 3 | Cameras, depth sensors | Sensitive to cable quality and EMI, power budget on hubs |
| I2C | On-board sensors and expanders | Short distances, address conflicts, pull-up sizing |
| SPI | IMUs, ADCs, flash | High rate, short traces, chip-select management |

Rates and limits (for example, classical CAN up to 1 Mbit/s, CAN FD supporting longer payloads and a faster data phase) depend on the transceivers, cabling, and network length, so verify against the component datasheets.

#### Diagnostic Commands

```bash
# Identify USB and serial devices
lsusb
dmesg | tail -n 30
udevadm info -a -n /dev/ttyACM0 | grep -E "idVendor|idProduct|serial"

# CAN via SocketCAN
sudo ip link set can0 up type can bitrate 500000
candump can0
cansend can0 123#DEADBEEF
ip -details -statistics link show can0

# I2C
sudo i2cdetect -y 1

# Network sensors
ping -c 3 192.168.1.201
sudo tcpdump -i eth1 -c 20
```

Bench instruments remain essential. An oscilloscope or logic analyzer confirms signal integrity, timing, and voltage levels when software symptoms are ambiguous.

#### Stable Device Naming

USB serial devices can be enumerated in a different order after each boot. A udev rule binds a stable name to a specific device:

```plaintext
# /etc/udev/rules.d/99-amr.rules
SUBSYSTEM=="tty", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="5740", ATTRS{serial}=="AMR0001", SYMLINK+="amr_mcu", MODE="0660", GROUP="dialout"
```

```bash
sudo udevadm control --reload-rules && sudo udevadm trigger
```

The vendor, product, and serial values here are illustrative. Use the values reported by `udevadm info` for your own device, and give each production unit a unique serial where the firmware supports it.

### Firmware and Serial Protocol

Firmware turns hardware into a predictable, timestamped data source and enforces protection independent of the host.

#### Firmware Responsibilities

- Run the innermost control loops at fixed rates using hardware timers.
- Sample sensors and stamp each sample with a **hardware clock** reading.
- Apply **command timeouts** so the actuators stop if the host stops sending.
- Detect and latch faults (overcurrent, undervoltage, encoder fault, thermal) and report them.
- Expose a **version, build, and capability** message for the handshake.
- Prefer **fixed-size, versioned, checksummed messages** over ad-hoc text.

Common approaches for the host link are a custom binary protocol as below, micro-ROS (a ROS 2 client library for microcontrollers), or a standard fieldbus such as CANopen. The right choice depends on the MCU resources, the required determinism, and how much the team wants to reuse existing tooling.

#### Framed Binary Protocol with CRC

The frame layout is `0xAA 0x55`, a length byte (covering type plus payload), a type byte, the payload, and a big-endian CRC-16 computed over the length, type, and payload bytes. The CRC is CRC-16/CCITT-FALSE (polynomial 0x1021, initial value 0xFFFF).

```python
import struct


def crc16_ccitt(data, crc=0xFFFF):
    for b in data:
        crc ^= b << 8
        for _ in range(8):
            if crc & 0x8000:
                crc = ((crc << 1) ^ 0x1021) & 0xFFFF
            else:
                crc = (crc << 1) & 0xFFFF
    return crc


def encode(msg_type, payload):
    body = bytes([len(payload) + 1, msg_type]) + payload
    return b"\xAA\x55" + body + crc16_ccitt(body).to_bytes(2, "big")


class FrameParser:
    SYNC = b"\xAA\x55"

    def __init__(self):
        self.buf = bytearray()

    def feed(self, data):
        self.buf.extend(data)
        frames = []
        while True:
            i = self.buf.find(self.SYNC)
            if i < 0:
                del self.buf[:-1]          # keep one byte: may be half a sync
                break
            if i > 0:
                del self.buf[:i]
            if len(self.buf) < 3:
                break
            length = self.buf[2]           # type byte plus payload
            if length == 0:
                del self.buf[:1]
                continue
            total = 3 + length + 2
            if len(self.buf) < total:
                break
            body = bytes(self.buf[2:3 + length])
            crc_rx = (self.buf[3 + length] << 8) | self.buf[4 + length]
            if crc16_ccitt(body) == crc_rx:
                frames.append((self.buf[3], bytes(self.buf[4:3 + length])))
                del self.buf[:total]
            else:
                del self.buf[:1]           # bad CRC: resynchronize
        return frames


print(hex(crc16_ccitt(b"123456789")))      # standard check value

parser = FrameParser()
frame = encode(0x01, struct.pack("<ff", 0.5, 0.1))
noise = b"\x00\xAA\x13"
out = parser.feed(noise + frame[:5]) + parser.feed(frame[5:])
for msg_type, payload in out:
    print(msg_type, tuple(round(x, 3) for x in struct.unpack("<ff", payload)))
```

**Output**

```plaintext
0x29b1
1 (0.5, 0.1)
```

The first line matches the published check value for CRC-16/CCITT-FALSE, which is a useful self-test to run on both the host and the firmware implementation. The second line shows the parser discarding leading noise and reassembling a frame delivered in two chunks.

The same C implementation on the MCU must produce identical CRCs. Add a shared test vector to both code bases to catch any divergence early.

### Driver and Middleware Integration

**ROS 2** is a widely used robotics middleware providing nodes, topics, services, actions, parameters, and a transform system (TF). It communicates over **DDS** (Data Distribution Service), a publish-subscribe standard. **ros2_control** is a ROS 2 framework that separates hardware access from control logic, and it is commonly used to integrate wheeled AMR bases.

#### The ros2_control Pattern

| Component | Role |
| --- | --- |
| Hardware interface (plugin) | Talks to the real device (or simulator) and exposes named state and command interfaces |
| Controller manager | Loads controllers, runs the real-time update loop, and manages lifecycle |
| Controller (for example, differential drive) | Converts high-level commands such as velocity into joint commands, and computes odometry |
| Broadcasters | Publish joint states and other measured data as ROS topics |

The value of this split is that the same controller and the same URDF work with real hardware, a simulator, and a mock, because only the hardware plugin changes.

**Example**

The robot description declares the hardware plugin and the interfaces it provides:

```xml
<ros2_control name="amr_base" type="system">
  <hardware>
    <plugin>amr_hardware/AmrSystemHardware</plugin>
    <param name="serial_port">/dev/amr_mcu</param>
    <param name="baud_rate">921600</param>
  </hardware>
  <joint name="left_wheel_joint">
    <command_interface name="velocity"/>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
  <joint name="right_wheel_joint">
    <command_interface name="velocity"/>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
</ros2_control>
```

The controller configuration:

```yaml
controller_manager:
  ros__parameters:
    update_rate: 100
    joint_state_broadcaster:
      type: joint_state_broadcaster/JointStateBroadcaster
    diff_drive_controller:
      type: diff_drive_controller/DiffDriveController

diff_drive_controller:
  ros__parameters:
    left_wheel_names: ["left_wheel_joint"]
    right_wheel_names: ["right_wheel_joint"]
    wheel_separation: 0.40
    wheel_radius: 0.075
    base_frame_id: base_link
    odom_frame_id: odom
    enable_odom_tf: true
    publish_rate: 50.0
    cmd_vel_timeout: 0.5
    open_loop: false
```

Parameter names, the command message type (stamped or unstamped velocity), and the way the controller manager receives the robot description have changed between ROS 2 distributions. Check the documentation for the installed release before copying these configurations.

#### Hardware Interface Skeleton

```cpp
#include <hardware_interface/system_interface.hpp>
#include <hardware_interface/types/hardware_interface_type_values.hpp>
#include <pluginlib/class_list_macros.hpp>
#include <rclcpp_lifecycle/state.hpp>

namespace amr_hardware {

class AmrSystemHardware : public hardware_interface::SystemInterface {
public:
  hardware_interface::CallbackReturn on_init(
      const hardware_interface::HardwareInfo & info) override {
    if (hardware_interface::SystemInterface::on_init(info) !=
        hardware_interface::CallbackReturn::SUCCESS) {
      return hardware_interface::CallbackReturn::ERROR;
    }
    port_ = info_.hardware_parameters.at("serial_port");
    baud_ = std::stoi(info_.hardware_parameters.at("baud_rate"));
    const auto n = info_.joints.size();
    pos_.assign(n, 0.0);
    vel_.assign(n, 0.0);
    cmd_.assign(n, 0.0);
    return hardware_interface::CallbackReturn::SUCCESS;
  }

  std::vector<hardware_interface::StateInterface> export_state_interfaces() override {
    std::vector<hardware_interface::StateInterface> out;
    for (size_t i = 0; i < info_.joints.size(); ++i) {
      out.emplace_back(info_.joints[i].name, hardware_interface::HW_IF_POSITION, &pos_[i]);
      out.emplace_back(info_.joints[i].name, hardware_interface::HW_IF_VELOCITY, &vel_[i]);
    }
    return out;
  }

  std::vector<hardware_interface::CommandInterface> export_command_interfaces() override {
    std::vector<hardware_interface::CommandInterface> out;
    for (size_t i = 0; i < info_.joints.size(); ++i) {
      out.emplace_back(info_.joints[i].name, hardware_interface::HW_IF_VELOCITY, &cmd_[i]);
    }
    return out;
  }

  hardware_interface::CallbackReturn on_activate(const rclcpp_lifecycle::State &) override {
    // open the port, complete the version handshake, zero all commands
    return hardware_interface::CallbackReturn::SUCCESS;
  }

  hardware_interface::CallbackReturn on_deactivate(const rclcpp_lifecycle::State &) override {
    // send zero velocity, then close the port
    return hardware_interface::CallbackReturn::SUCCESS;
  }

  hardware_interface::return_type read(
      const rclcpp::Time &, const rclcpp::Duration &) override {
    // parse the latest STATE_WHEELS frame, convert ticks to rad and rad/s
    return hardware_interface::return_type::OK;
  }

  hardware_interface::return_type write(
      const rclcpp::Time &, const rclcpp::Duration &) override {
    // encode and send CMD_WHEEL_VEL from cmd_
    return hardware_interface::return_type::OK;
  }

private:
  std::string port_;
  int baud_{0};
  std::vector<double> pos_, vel_, cmd_;
};

}  // namespace amr_hardware

PLUGINLIB_EXPORT_CLASS(amr_hardware::AmrSystemHardware, hardware_interface::SystemInterface)
```

Method signatures and the recommended way to export interfaces differ between distributions, so treat this as a structural skeleton and adapt it to the installed API. Keep `read` and `write` non-blocking. Blocking I/O in the control loop is a frequent cause of missed update deadlines.

#### Bring-Up Launch File

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.conditions import UnlessCondition
from launch.substitutions import (Command, FindExecutable, LaunchConfiguration,
                                  PathJoinSubstitution)
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue
from launch_ros.substitutions import FindPackageShare


def generate_launch_description():
    use_sim = LaunchConfiguration("use_sim")
    xacro_file = PathJoinSubstitution(
        [FindPackageShare("amr_description"), "urdf", "amr.urdf.xacro"])
    controllers = PathJoinSubstitution(
        [FindPackageShare("amr_bringup"), "config", "controllers.yaml"])
    robot_description = ParameterValue(
        Command([FindExecutable(name="xacro"), " ", xacro_file, " use_sim:=", use_sim]),
        value_type=str)

    return LaunchDescription([
        DeclareLaunchArgument("use_sim", default_value="false"),
        Node(package="robot_state_publisher", executable="robot_state_publisher",
             parameters=[{"robot_description": robot_description}]),
        Node(package="controller_manager", executable="ros2_control_node",
             parameters=[{"robot_description": robot_description}, controllers],
             condition=UnlessCondition(use_sim), output="screen"),
        Node(package="controller_manager", executable="spawner",
             arguments=["joint_state_broadcaster"]),
        Node(package="controller_manager", executable="spawner",
             arguments=["diff_drive_controller"]),
    ])
```

When `use_sim` is true, the simulator's ros2_control plugin hosts the controller manager, so the standalone `ros2_control_node` must not also start. That is what the `UnlessCondition` does.

#### Verification Commands

```bash
ros2 control list_hardware_interfaces
ros2 control list_controllers
ros2 topic hz /joint_states
ros2 topic echo /diagnostics --once
ros2 run tf2_tools view_frames
```

### Odometry, Encoder Math, and Parameter Calibration

For a differential-drive base with wheel radius $r$, wheel separation $b$, and wheel angular velocities $\omega_L$ and $\omega_R$:

$$v = \frac{r}{2}\left(\omega_R + \omega_L\right), \qquad \omega = \frac{r}{b}\left(\omega_R - \omega_L\right)$$

The inverse, used to convert a velocity command into wheel speeds, is:

$$\omega_R = \frac{v + \omega b/2}{r}, \qquad \omega_L = \frac{v - \omega b/2}{r}$$

**Example**

For $v = 1.0$ m/s, $\omega = 0.5$ rad/s, $b = 0.40$ m, and $r = 0.075$ m: $\omega_R = (1.0 + 0.1)/0.075 = 14.667$ rad/s and $\omega_L = (1.0 - 0.1)/0.075 = 12.000$ rad/s.

#### Encoder Scaling

With $N$ counts per motor revolution after quadrature decoding and gear ratio $G$, the wheel angle change for a count change $\Delta n$ is:

$$\Delta\theta_{wheel} = \frac{2\pi\,\Delta n}{N\,G}$$

```python
import math

CPR = 4096       # counts per motor rev after 4x quadrature decoding
G = 20           # gear ratio
r = 0.075        # wheel radius, m
v_max = 1.5      # m/s

ticks_per_rev = CPR * G
m_per_tick = 2 * math.pi * r / ticks_per_rev
print(f"ticks per wheel rev: {ticks_per_rev}")
print(f"distance per tick: {m_per_tick * 1e6:.2f} um")
print(f"tick rate at {v_max} m/s: {v_max / m_per_tick:.0f} ticks/s")
```

**Output**

```plaintext
ticks per wheel rev: 81920
distance per tick: 5.75 um
tick rate at 1.5 m/s: 260759 ticks/s
```

Several integration consequences follow from these numbers:

- A tick rate of about 260 thousand per second is trivial for a hardware counter but can overrun a software GPIO interrupt handler. Use hardware quadrature decoder peripherals.
- Use a wide counter (32 bit) or handle **counter wrap-around** explicitly with signed differences.
- Send **cumulative ticks with a timestamp**, not per-cycle deltas, so a lost packet does not corrupt the pose.
- Compute velocity from position differences over a known interval, using the MCU timestamps rather than host arrival times.

#### Odometry Calibration Workflow

1. Measure wheel radius and separation directly as starting values.
2. Drive a straight line of known length (for example, 10 m) and compare commanded distance with measured distance to correct $r$.
3. Rotate in place for several full turns, comparing the integrated heading with the actual rotation to correct $b$.
4. Repeat in both directions, since systematic differences between wheels appear as a direction-dependent error. The UMBmark procedure (Borenstein and Feng) is a documented method for separating systematic odometry errors this way.
5. Store the calibrated values in a per-robot parameter file under version control.

Odometry drifts by nature, since slip and floor variation are not observable from encoders alone. The calibration removes the systematic part, and localization corrects the rest.

### Time, Frames, and Latency

#### Timestamping

Every sensor message must carry a timestamp representing when the physical measurement was taken, not when it was received or published. Fusion and localization algorithms assume this.

- Prefer **hardware timestamps** (sensor or MCU clock) mapped into the host clock.
- If only host arrival times are available, subtract the known transport delay where it can be estimated, and document the residual error.
- Synchronize clocks across computers with PTP or NTP-class synchronization when multiple machines contribute data.

For a client and server exchanging one round trip, with client send time $t_0$, server receive time $t_1$, server send time $t_2$, and client receive time $t_3$, the standard offset and delay estimates are:

$$\theta = \frac{(t_1 - t_0) + (t_2 - t_3)}{2}, \qquad \delta = (t_3 - t_0) - (t_2 - t_1)$$

These assume a symmetric network path. Asymmetric paths leave a residual offset error.

```bash
# On a machine that is a PTP client, with hardware timestamping-capable NIC
sudo ptp4l -i eth0 -m -H -s
sudo phc2sys -s eth0 -c CLOCK_REALTIME -w -m
chronyc tracking
```

Hardware timestamping needs NIC and driver support. Verify with `ethtool -T eth0` before relying on it.

#### Latency Budget

The delay from a physical event to the resulting actuation is additive:

$$L_{total} = t_{sensor} + t_{driver} + t_{transport} + t_{processing} + t_{command} + t_{actuation}$$

**Example** [Inference: illustrative values, dependent on hardware and configuration]: a 10 Hz LiDAR contributes up to 100 ms of sampling delay, driver and transport add a few milliseconds, perception adds tens of milliseconds, and a 50 Hz velocity command adds up to 20 ms of quantization. A useful practice is to assign each stage a budget, measure the real values, and investigate any stage that exceeds its budget.

#### Coordinate Frames

Sensor mounting poses are described as rigid transforms from the base frame to each sensor frame:

$$T^{base}_{sensor} = \begin{bmatrix} R & t \\ 0 & 1 \end{bmatrix}, \qquad R \in SO(3),\; t \in \mathbb{R}^3$$

Publish these as static transforms from the robot description, keep the frame naming consistent across the fleet, and verify with the TF tree viewer. Wrong frame conventions (for example, optical versus body frame axes for cameras) are a persistent source of errors.

#### Extrinsic Calibration Workflow

| Calibration | Typical method | Verify by |
| --- | --- | --- |
| Camera intrinsics | Checkerboard or AprilGrid target | Reprojection error |
| Camera to LiDAR | Target-based or motion-based tools | LiDAR points projected onto the image align with edges |
| IMU to camera or base | Dynamic calibration tools such as Kalibr | Residuals and repeatability |
| LiDAR to base | Fit a flat wall and floor, then refine | Scans of a wall are straight and consistent while rotating |
| Wheel odometry parameters | Straight-line and rotation tests | Repeated loops close |

Re-run calibrations after any mechanical service, and record the date and tool version with the result.

### Simulation, Software-in-the-Loop, and Hardware-in-the-Loop

| Approach | What is real | What is simulated | Best for |
| --- | --- | --- | --- |
| Unit test | Nothing | Everything | Logic, parsers, math |
| Mock hardware | Software stack | Hardware interface | Interface and configuration checks |
| Software-in-the-loop (SIL) | Software stack | Robot, sensors, world | Autonomy behavior, regression tests |
| Processor-in-the-loop | Target processor running the code | Plant and sensors | Performance and timing on the target CPU |
| Hardware-in-the-loop (HIL) | Controller hardware (MCU, drives) | Sensors, loads, environment | Timing, fault injection, protocol behavior |
| Bench rig | Actuators and sensors, robot on a stand | World | Drivers, calibration, safety functions |
| Vehicle test | Complete robot | Nothing | Validation and acceptance |

**Example**

The same description can select real or simulated hardware with one argument:

```xml
<xacro:arg name="use_sim" default="false"/>
<ros2_control name="amr_base" type="system">
  <hardware>
    <xacro:if value="$(arg use_sim)">
      <plugin>gz_ros2_control/GazeboSimSystem</plugin>
    </xacro:if>
    <xacro:unless value="$(arg use_sim)">
      <plugin>amr_hardware/AmrSystemHardware</plugin>
      <param name="serial_port">/dev/amr_mcu</param>
      <param name="baud_rate">921600</param>
    </xacro:unless>
  </hardware>
  <!-- joint and interface declarations identical in both cases -->
</ros2_control>
```

The Gazebo plugin name depends on the simulator generation and ROS distribution, so verify it against the installed packages.

Practices for useful simulation:

- Model the **known imperfections**: sensor noise, dropouts, latency, wheel slip, and actuator limits. A perfect simulator hides integration problems.
- Run the **same launch files, parameters, and message types** in simulation and on the robot.
- Treat the sim-to-real gap as measurable. Log the same metrics in both and compare them.
- Use HIL fault injection to exercise behaviors that are dangerous to trigger on a real robot: sensor loss, corrupted frames, link timeouts, and brownouts.

### Power, EMI, and Safety Integration

#### Power Budget

$$P_{total} = \sum_{i} P_i, \qquad t_{run} = \frac{E_{usable}}{P_{avg}}$$

**Example** [illustrative]

| Load | Average power |
| --- | --- |
| Main computer | 45 W |
| LiDAR | 12 W |
| Cameras | 8 W |
| MCU and I/O | 5 W |
| Drive motors (average) | 100 W |
| Safety devices and lights | 10 W |
| **Total** | **180 W** |

For a 24 V, 30 Ah pack, the nominal energy is 720 Wh. Using 80% as usable capacity gives 576 Wh, so the estimated runtime is $576/180 = 3.2$ h. Real runtime depends on the payload, floor, duty cycle, temperature, and battery aging.

Power integration checks:

- Design for **peak** current (acceleration, inrush, and stalls) as well as average.
- Separate or filter supplies so motor transients cannot brown out the computer or sensors.
- Verify **startup and shutdown sequencing**: the computer and MCU should be up before motion is enabled, and motors should be disabled before power is removed.
- Monitor battery voltage and current in software, and command a graceful stop at defined thresholds.

#### EMI and Grounding

- Route motor and power cables away from sensor and signal cables, and use twisted pair and shielded cable for encoders and buses.
- Terminate shields per the design (commonly at one end for low-frequency noise, with exceptions for high-frequency), and avoid ground loops.
- Add ferrites, filters, and proper decoupling where needed.
- Symptoms of EMI include CRC errors that correlate with motor current, USB devices disconnecting under load, and IMU noise that scales with drive activity. Log these correlations during bring-up.

#### Safety Integration

Safety functions are implemented in **independent, safety-rated hardware** so that a software failure cannot disable them:

- An emergency-stop circuit that removes drive power through certified components.
- Safety-rated laser scanners with configurable protective and warning fields.
- Safe torque off (STO) on the drives, and brake control that fails safe.
- A safety controller or relay that combines these inputs.

The application software should read the safety state and report it, and it should never be the only barrier between a hazard and a person. Relevant standards depend on the machine type and region. Examples include ISO 3691-4 for driverless industrial trucks, ISO 13849-1 for safety-related control system parts, and ANSI/RIA R15.08 for industrial mobile robots. Consult the current editions and a qualified safety engineer, and treat the software-side integration as a supplement to the certified safety design.

### Build, Continuous Integration, and Deployment

#### Reproducible Builds and Releases

- Pin dependencies (system packages, ROS packages, firmware toolchains) and record versions in a lockfile or container image tag.
- Build in containers or a controlled image so builds do not depend on an individual workstation.
- Tag releases so that a single identifier maps to a specific software commit, firmware build, ICD version, and parameter set.
- Maintain a **compatibility matrix** of software, firmware, and hardware revisions, and enforce it at startup through the version handshake.

| Artifact | Versioning practice |
| --- | --- |
| Robot software | Tagged release, container image digest |
| Firmware | Semantic version plus build hash, reported over the link |
| ICD | Major.minor version, checked at connect time |
| Calibration and parameters | Per-robot files under version control, with date and tool |
| Hardware | Revision recorded per unit (serial number, BOM revision) |

#### Continuous Integration Pipeline

```yaml
name: amr-ci
on: [push, pull_request]

jobs:
  build-test:
    runs-on: ubuntu-24.04
    container: ros:jazzy-ros-base
    steps:
      - uses: actions/checkout@v4
      - name: Install dependencies
        run: |
          apt-get update
          rosdep update
          rosdep install --from-paths src --ignore-src -y
      - name: Build
        run: . /opt/ros/jazzy/setup.sh && colcon build
      - name: Test
        run: . /opt/ros/jazzy/setup.sh && colcon test && colcon test-result --verbose

  firmware:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@v4
      - name: Build firmware
        run: pip install platformio && pio run -d firmware

  hil:
    needs: [build-test, firmware]
    runs-on: [self-hosted, amr-bench]
    steps:
      - uses: actions/checkout@v4
      - name: Flash and run bench tests
        run: |
          ./scripts/flash_firmware.sh
          pytest tests/hil --junitxml=hil-results.xml
```

The `hil` job runs on a self-hosted runner physically connected to a bench rig, which is the only way to test real controllers automatically. Keep bench rigs in a known state, and make tests power-cycle and reset the hardware between runs so results are repeatable.

#### Deployment and Updates

- Ship over-the-air updates in an **atomic, rollback-capable** form (for example, A/B partitions or container tag switches), so a failed update does not brick the robot.
- Update firmware only through a defined, verified procedure with a signed image where the platform supports it, and refuse downgrades that break the ICD.
- Stage rollouts: bench, pilot robots, then the fleet, and keep the ability to revert.
- Protect configuration and credentials, and separate per-robot secrets from the shared image.

### Diagnostics and Observability

Integration does not end at deployment. The robot should report enough about its own health that failures can be located quickly.

- Publish structured **diagnostics** for every hardware component: status level, message, and key values.
- Log with consistent timestamps and enough context to reconstruct an incident, and record raw sensor data for replay where storage allows.
- Monitor link quality (frame age, CRC error counts, retries), loop timing (missed deadlines), temperatures, currents, and battery state.
- Alert on trends, not only on hard failures. Slowly rising CRC errors often precede a connector failure.

```python
import rclpy
from rclpy.node import Node
from diagnostic_msgs.msg import DiagnosticArray, DiagnosticStatus, KeyValue


class McuLinkDiag(Node):
    def __init__(self):
        super().__init__("mcu_link_diag")
        self.pub = self.create_publisher(DiagnosticArray, "/diagnostics", 10)
        self.last_rx = self.get_clock().now()   # updated by the frame parser
        self.crc_errors = 0                     # updated by the frame parser
        self.create_timer(1.0, self.publish)

    def publish(self):
        age = (self.get_clock().now() - self.last_rx).nanoseconds * 1e-9
        st = DiagnosticStatus()
        st.name = "amr/mcu_link"
        st.hardware_id = "amr_mcu"
        if age < 0.2:
            st.level, st.message = DiagnosticStatus.OK, "link ok"
        elif age < 1.0:
            st.level, st.message = DiagnosticStatus.WARN, "link stale"
        else:
            st.level, st.message = DiagnosticStatus.ERROR, "link lost"
        st.values = [KeyValue(key="frame_age_s", value=f"{age:.3f}"),
                     KeyValue(key="crc_errors", value=str(self.crc_errors))]
        msg = DiagnosticArray()
        msg.header.stamp = self.get_clock().now().to_msg()
        msg.status = [st]
        self.pub.publish(msg)


def main():
    rclpy.init()
    rclpy.spin(McuLinkDiag())
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

In a real driver, the frame parser updates `last_rx` and `crc_errors`. The thresholds should come from the ICD's rates and timeouts.

### Test Strategy

| Level | Example tests | Automation |
| --- | --- | --- |
| Unit | CRC, parser, kinematics, unit conversions | Every commit |
| Component | Driver against recorded or simulated device data | Every commit |
| Integration (SIL) | Full stack in simulation, navigation scenarios | Every commit or nightly |
| HIL | Timeouts, fault injection, reset behavior, timing | Nightly or per release |
| Bench | Drives, encoders, sensors, safety chain on a stand | Per release and after service |
| Vehicle | Calibration, obstacle response, endurance | Per release |
| Acceptance | Requirements traceability in the target site | Before handover |

**Integration checklist (example):**

- All devices enumerate with stable names after repeated reboots and hot-plug events.
- Every message on every link arrives at the documented rate, with the documented latency and timestamps.
- Wheel direction, encoder sign, and IMU axes match the ICD sign conventions.
- Command timeout stops the actuators on the MCU regardless of the host state.
- Killing the host software, pulling the data cable, and cycling power each produce the documented safe behavior.
- The TF tree is complete, with sensor extrinsics verified against physical measurements.
- Odometry error after a calibrated loop is within the specified tolerance.
- E-stop and protective field tests pass at maximum speed on the bench and at low speed on the floor.
- Version handshake rejects an incompatible firmware.
- A fresh robot can be provisioned from a tagged release with no manual undocumented steps.

### Common Failure Modes

| Symptom | Likely causes | Mitigation |
| --- | --- | --- |
| Device names change after reboot | Enumeration order dependence | udev rules using serial numbers |
| Robot drives in a curve when commanded straight | Wheel radius mismatch, encoder sign, motor gain difference | Per-wheel calibration, sign check on the bench |
| Pose jumps or jitters | Wrong timestamps, missing TF, clock offset | Hardware timestamps, time synchronization |
| Intermittent CRC errors under motor load | EMI, grounding, poor shielding | Cabling changes, ferrites, filtering |
| Control loop misses deadlines | Blocking I/O in the real-time loop, CPU contention | Non-blocking I/O, priority and CPU isolation |
| Motors keep running after software crash | No command timeout in firmware | MCU-side timeout and hardware watchdog |
| Works in simulation, fails on hardware | Idealized simulator, unit or frame mismatch | Add noise and latency to simulation, verify units and frames |
| Integration breaks after firmware update | ICD change without version handling | Version handshake, compatibility matrix, HIL regression |
| USB camera drops frames | Bandwidth, hub power, cable quality | Dedicated controllers, powered hubs, better cables |
| Brownout resets the computer | Shared supply with motor transients | Isolated or filtered supplies, power sequencing |

### Best Practices

- Define interfaces first, version them, and make them machine-readable and testable.
- Integrate in small, verified steps, and do not proceed until each layer's exit test passes.
- Keep safety-critical and hard real-time behavior on dedicated hardware with independent timeouts.
- Standardize on one hardware abstraction so hardware, simulation, and mocks are interchangeable.
- Timestamp at the source, keep units and frames explicit, and measure end-to-end latency.
- Record calibration results with their date, tool, and residuals, and keep them per robot.
- Automate builds, tests, simulation, flashing, and bench tests, and gate releases on them.
- Make deployments reproducible and reversible, and keep hardware, firmware, software, and ICD versions traceable.
- Instrument the robot for diagnostics from the first bring-up, not after the first field failure.
- Document the exact bring-up procedure, so a new technician can repeat it without tribal knowledge.

**Conclusion**

Hardware-software integration workflows make the transition from separate components to a working robot systematic and repeatable. The core ideas are explicit interfaces, layered verification, a clean split between hard real-time and soft real-time responsibilities, careful handling of time and frames, and automation that extends from unit tests to hardware-in-the-loop benches. Treated this way, integration becomes an ongoing engineering process that continues through deployment and field monitoring, and each new hardware revision or software release can be verified with the same procedures.

**Related Topics**

- Interface control documents and code generation from interface specifications
- micro-ROS and embedded middleware
- ros2_control controllers and real-time considerations
- Real-time Linux (PREEMPT_RT), scheduling, and CPU isolation
- Time synchronization (PTP, chrony) and sensor timestamping
- Sensor calibration (intrinsic, extrinsic, IMU-camera, LiDAR-camera)
- Digital twins and simulation fidelity (Gazebo, Isaac Sim)
- Hardware-in-the-loop test rig design and fault injection
- Industrial fieldbuses for AMRs (CANopen, EtherCAT, Modbus)
- Power system design, EMC, and grounding for mobile robots
- Functional safety architecture and standards (ISO 3691-4, ISO 13849)
- Continuous integration, OTA updates, and fleet configuration management
- Robot diagnostics, logging, and observability