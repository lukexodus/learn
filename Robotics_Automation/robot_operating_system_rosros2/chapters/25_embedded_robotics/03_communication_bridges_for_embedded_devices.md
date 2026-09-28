## Communication Bridges for Embedded Devices


### Overview

A communication bridge connects an embedded device — a microcontroller, a legacy sensor board, or any subsystem that does not speak native ROS 2/DDS — to the ROS 2 graph. The bridge sits on a host with sufficient resources to run a full ROS 2 node and a protocol parser, translating between the embedded device's native protocol and standard ROS 2 topics, services, or actions. This pattern is distinct from micro-ROS: instead of the embedded device becoming a native DDS participant, the bridge acts as a proxy, and the embedded device remains invisible to the graph except through the bridge node's interfaces.

### When to Use a Bridge Versus micro-ROS

| Consideration | Bridge Pattern | micro-ROS |
| --- | --- | --- |
| Device already has fixed/legacy firmware | Preferred (no reflash needed) | Requires firmware rewrite |
| Device uses an established protocol (MAVLink, CAN, Modbus) | Preferred | Not applicable directly |
| Need MCU as an independently addressable ROS 2 node | Not satisfied (bridge proxies it) | Satisfied |
| Development effort | Lower on MCU side, higher on bridge/parsing side | Higher on MCU side (ROS 2 build integration) |
| Native QoS control at the device | Not available | Available via DDS-XRCE |

Bridges are the pragmatic choice when integrating third-party hardware (flight controllers, industrial PLCs, off-the-shelf sensor modules) that already has a defined, stable protocol and cannot or should not be reflashed with ROS-aware firmware.

### General Bridge Architecture

```mermaid
flowchart LR
    A[Embedded Device<br/>Native Protocol] -->|Serial/CAN/I2C/Network| B[Bridge Node]
    B --> C[Protocol Parser/Encoder]
    C --> D[ROS 2 Topics/Services/Actions]
    D --> E[Rest of ROS 2 Graph]
```

A bridge node typically performs:

1. **Transport handling**: Opening and managing the physical/logical connection (serial port, socket, CAN interface).
2. **Framing and parsing**: Extracting well-formed messages from a byte stream (start/end delimiters, length-prefixed frames, checksums/CRC).
3. **Semantic translation**: Mapping the device's native data structures to ROS 2 message types (e.g., raw IMU register values to `sensor_msgs/msg/Imu`).
4. **Timing and rate management**: Buffering, rate-limiting, or timestamping data to match ROS 2 conventions (populating `Header.stamp`).
5. **Bidirectional command flow**: Translating ROS 2 service calls or command topics back into the device's native command protocol, where applicable.

### Example: Custom Serial Protocol Bridge

A minimal framed serial protocol bridge in Python using `pyserial`:

```python
import serial
import struct
import rclpy
from rclpy.node import Node
from std_msgs.msg import Float32

class SerialBridge(Node):
    def __init__(self):
        super().__init__('serial_bridge')
        self.port = serial.Serial('/dev/ttyUSB0', baudrate=115200, timeout=0.1)
        self.pub = self.create_publisher(Float32, 'sensor_value', 10)
        self.timer = self.create_timer(0.02, self.poll_serial)

    def poll_serial(self):
        if self.port.in_waiting >= 6:
            frame = self.port.read(6)
            if frame[0] == 0xAA and frame[-1] == 0x55:  # start/end markers
                value = struct.unpack('<f', frame[1:5])[0]
                msg = Float32()
                msg.data = value
                self.pub.publish(msg)

def main():
    rclpy.init()
    node = SerialBridge()
    rclpy.spin(node)
```

This pattern generalizes to any framed byte-protocol: define a frame structure, poll or use event-driven reads, validate integrity (checksum/CRC), and republish as a standard ROS 2 message.

### Established Protocol Bridges

Several widely used bridges exist for common embedded/robotics protocols rather than requiring a custom parser:

- **MAVLink / `mavros`**: Bridges flight-controller firmware (ArduPilot, PX4) speaking the MAVLink protocol to ROS 2 topics/services, covering telemetry, state estimation, and command/control (arm, mode change, waypoint navigation).
- **CAN bus / `ros2_canopen` or `socketcan_bridge`**: Bridges CAN-based industrial and automotive-style networks, commonly used for motor controllers and distributed actuator networks.
- **Modbus**: Used to bridge PLCs and industrial sensors via ROS 2 packages implementing Modbus TCP/RTU client wrappers.
- **rosbridge / `rosbridge_suite`**: A WebSocket/JSON-based protocol bridge, primarily for browser/web-client integration rather than embedded MCUs, but architecturally the same bridge pattern (protocol-to-ROS-topic translation).

### Frame Design Considerations

When designing a custom protocol for a bridge (rather than using an established one):

- **Start/end delimiters or length-prefixing**: Enables reliable frame boundary detection in a continuous byte stream.
- **Checksum or CRC**: Detects corrupted frames from electrical noise or transmission errors; a simple XOR or CRC-8/16 is typical for low-bandwidth embedded links.
- **Fixed vs. variable-length payloads**: Fixed-length frames simplify parsing state machines; variable-length frames need explicit length fields.
- **Endianness consistency**: Must match between MCU and host parsing code (`struct.unpack` format strings in Python specify endianness explicitly, e.g., `<` for little-endian).

```mermaid
flowchart TD
    A[Raw Byte Stream] --> B{Start Marker Found?}
    B -->|No| A
    B -->|Yes| C[Buffer Bytes Until Length/End Marker]
    C --> D{Checksum Valid?}
    D -->|No| E[Discard Frame]
    D -->|Yes| F[Decode Payload]
    F --> G[Publish ROS 2 Message]
    E --> A
```

### Latency and Reliability Considerations

- Polling-based serial reads (fixed-rate timer callbacks) introduce jitter bounded by the timer period; interrupt-driven or event-based reads (where the OS/driver supports it) reduce latency variance.
- Bridge nodes should apply their own timeout/reconnection logic for transport failures (USB disconnects, CAN bus-off states) rather than assuming the connection is always live.
- For command paths (ROS 2 to embedded device), acknowledgment or feedback messages from the device help the bridge report command success/failure back into the ROS 2 graph (e.g., via an action server wrapping a lower-level command/ack exchange).

### Bidirectional Bridge Pattern

For devices that both publish sensor data and accept commands, a bridge node typically implements both directions concurrently:

```python
class BidirectionalBridge(Node):
    def __init__(self):
        super().__init__('bidirectional_bridge')
        self.port = serial.Serial('/dev/ttyACM0', 115200, timeout=0.1)
        self.sensor_pub = self.create_publisher(Float32, 'sensor_value', 10)
        self.cmd_sub = self.create_subscription(
            Float32, 'actuator_cmd', self.send_command, 10)
        self.create_timer(0.02, self.poll_serial)

    def send_command(self, msg):
        frame = struct.pack('<Bf B', 0xAA, msg.data, 0x55)
        self.port.write(frame)

    def poll_serial(self):
        # sensor read/publish logic as above
        pass
```

### Common Pitfalls

- Blocking serial reads inside a ROS 2 callback without a timeout, stalling the executor and delaying unrelated callbacks.
- Missing or inconsistent checksums, causing corrupted frames to be silently accepted and published as valid sensor data.
- Failing to populate `Header.stamp` in bridged messages, making the bridged data unusable with `ros2 topic delay` and other timestamp-dependent tooling.
- Treating a bridge as functionally equivalent to micro-ROS for graph introspection — tools like `ros2 node info` will show only the bridge node, not the embedded device itself.
- Hardcoding device paths (e.g., `/dev/ttyUSB0`) instead of using udev rules or serial-by-ID paths, causing bridges to silently connect to the wrong device after a reboot or hardware change.

**Related Topics**

- micro-ROS Fundamentals
- MAVLink and `mavros` Integration
- CAN Bus Robotics Protocols (`ros2_canopen`)
- Serial Protocol Design and Framing
- `rosbridge_suite` and Web-Based ROS Integration
- Timestamping and Header Conventions in ROS 2
- Fault Tolerance and Reconnection Strategies for Embedded Links