## Foxglove and Visualization Ecosystem


### Overview

Robotics visualization turns the high-rate, multimodal data produced by a robot (transforms, images, point clouds, diagnostics, planner state, logs) into views a developer can inspect, correlate, and replay. In a ROS 2 system, this involves three questions:

1. **Where does the data come from?** It can come from a live DDS graph, a recorded bag or MCAP file, or a non-ROS process.
2. **How does it travel?** It can be shared over native DDS on the same network, over a WebSocket bridge, or uploaded to cloud storage.
3. **Where is it rendered?** It can appear in a native desktop tool, a browser-based workspace, or a programmable viewer.

Foxglove is one of the most widely used answers to these questions in the ROS 2 world. It is a multimodal visualization and observability platform built around:

- a web and desktop application with a panel-based UI,
- the Foxglove WebSocket protocol,
- the Foxglove SDK,
- a ROS bridge,
- an edge upload agent,
- a cloud data platform,
- the open **MCAP** container format.

Around it sits a broader ecosystem: **RViz2**, **rqt**, **PlotJuggler**, **Rerun**, community forks such as **Lichtblick**, and **rosbridge**-based web dashboards.

**Key Points**

- ROS 2's native tools (RViz2, rqt) speak DDS directly. Foxglove, Rerun, and web dashboards speak their own protocols through a bridge or SDK, which decouples the viewer from the robot's middleware.
- The `foxglove_bridge` package is a high-performance C++ WebSocket bridge built on the Foxglove SDK. It follows a protocol similar to rosbridge, but supports ROS 2 `.msg` and `.idl` schemas, parameters, graph introspection, and non-ROS systems. [ros](https://docs.ros.org/en/humble/p/foxglove_bridge/__README.html)
- The bridge packages have been released through the ROS build farm for Humble, Jazzy, Kilted, Lyrical, and Rolling. [github](https://github.com/ros2-gbp/foxglove_bridge-release)
- MCAP is the recommended recording container for multimodal data. It is self-describing, indexed, compressible, and readable by many tools.
- Choose the visualization tool by workflow: RViz2 for native 3D debugging, PlotJuggler for fast time-series analysis, Foxglove for team workflows with live and recorded data, and Rerun for programmatic logging.

---

### The Visualization Landscape

| Tool | Model | Primary strength | Typical limitation | Licensing |
| --- | --- | --- | --- | --- |
| **RViz2** | Native Qt/C++ app, DDS subscriber | Rich 3D scene for TF, markers, maps, costmaps, point clouds, robot models | Little built-in plotting; no timeline playback of recorded data; needs ROS on the viewing machine | Open source (BSD-style) |
| **rqt** (`rqt_graph`, `rqt_plot`, `rqt_console`, `rqt_reconfigure`, `rqt_image_view`) | Qt plugin framework | Quick introspection of graph, logs, parameters, simple plots | Limited layout, performance, and collaboration features | Open source |
| **PlotJuggler** | Native app with ROS 2 plugins | Fast time-series plotting, bag loading, live streaming, function transforms, Lua scripts | Not a 3D scene tool | Open source |
| **Foxglove** | Web and desktop app, WebSocket/MCAP/cloud | Panels for 3D, image, plot, logs, diagnostics, teleop; shared layouts; live and recorded data in one UI | Proprietary application; plan limits apply | Application proprietary; SDK, bridge, and MCAP libraries open source |
| **Lichtblick** | Community fork of the open-source Studio codebase | Self-hosted, open-source Studio-style workflow | Feature set diverges from the commercial Foxglove app | Open source [Inference: inherits the upstream MPL-style license] |
| **Rerun** | SDK logs to an embedded viewer (Python, Rust, C++) | Programmatic, time-aware logging of structured data from custom code | Not a drop-in ROS topic browser | Open source under MIT and Apache 2.0 for the core |
| **rosbridge + roslibjs/ros3djs** | JSON over WebSocket | Custom browser dashboards and operator UIs | JSON serialization overhead; no built-in rich panels | Open source |
| **Simulator GUIs** (Gazebo, Isaac Sim) | Embedded in simulator | Ground-truth scene views | Not applicable to hardware logs | Varies [dev](https://dev.to/reductstore/comparing-robotics-visualization-tools-rviz-foxglove-rerun-458n) |

The Foxglove SDK is MIT-licensed and available for C++, Python, and Rust. The `foxglove_bridge` package is also MIT-licensed. In its 2.0 release, Foxglove merged its Studio visualizer and Data Platform into one product and discontinued the open-source edition of Studio, while stating that MCAP and its other open-source projects remain supported. The final open-source 1.x update was in February 2024. Community forks such as Lichtblick continue from that open-source code. [rviz vs foxglove vs rerun +3](https://foxglove.dev/robotics/rviz-vs-foxglove-vs-rerun)

---

### Architecture

The diagram below shows the main data paths between a robot, local ROS tools, the Foxglove application, and cloud storage.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Foxglove and Visualization Ecosystem Data Paths (svg_diagram)</title>
<rect width="800" height="380" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Visualization Data Paths (svg_diagram)</text>
<rect x="20" y="45" width="300" height="300" rx="8" fill="#eff6ff" stroke="#3b82f6" />
<text x="170" y="64" text-anchor="middle" font-weight="bold" fill="#1e3a8a">Robot / Edge Compute</text>
<rect x="40" y="75" width="260" height="45" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="170" y="102" text-anchor="middle" fill="#0f172a">ROS 2 nodes (DDS graph)</text>
<rect x="40" y="145" width="260" height="45" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="170" y="172" text-anchor="middle" fill="#0f172a">foxglove_bridge (WebSocket :8765)</text>
<rect x="40" y="215" width="260" height="45" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="170" y="242" text-anchor="middle" fill="#0f172a">rosbag2 recorder (MCAP files)</text>
<rect x="40" y="285" width="260" height="45" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="170" y="312" text-anchor="middle" fill="#0f172a">Foxglove Agent (buffered upload)</text>
<line x1="170" y1="120" x2="170" y2="145" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<path d="M40,97 H30 V237 H38" fill="none" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="170" y1="260" x2="170" y2="285" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="350" y="75" width="150" height="45" rx="6" fill="#fef9c3" stroke="#ca8a04" />
<text x="425" y="95" text-anchor="middle" fill="#0f172a">RViz2 / rqt /</text>
<text x="425" y="111" text-anchor="middle" fill="#0f172a">PlotJuggler</text>
<line x1="300" y1="97" x2="350" y2="97" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<text x="560" y="97" fill="#334155" font-size="12">native DDS peers</text>
<rect x="560" y="145" width="220" height="45" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="670" y="172" text-anchor="middle" fill="#0f172a">Foxglove App (web / desktop)</text>
<line x1="300" y1="167" x2="560" y2="167" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<text x="430" y="160" text-anchor="middle" fill="#334155" font-size="12">ws:// or wss:// (live)</text>
<rect x="560" y="285" width="220" height="45" rx="6" fill="#ede9fe" stroke="#7c3aed" />
<text x="670" y="312" text-anchor="middle" fill="#0f172a">Foxglove Data Platform (cloud)</text>
<line x1="300" y1="307" x2="560" y2="307" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<text x="430" y="300" text-anchor="middle" fill="#334155" font-size="12">HTTPS upload</text>
<line x1="670" y1="285" x2="670" y2="192" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<text x="680" y="240" fill="#334155" font-size="12">recorded data</text>

<text x="400" y="364" text-anchor="middle" fill="`#475569`" font-size="12">Local .mcap files can also be opened directly in the App without any network path.</text>

</svg>

The sequence below shows a live streaming session between the Foxglove application and `foxglove_bridge`.

```mermaid
sequenceDiagram
    participant App as Foxglove App
    participant Bridge as foxglove_bridge
    participant ROS as ROS 2 Graph (DDS)
    App->>Bridge: WebSocket connect (subprotocol negotiation)
    Bridge-->>App: serverInfo (capabilities, session id)
    Bridge-->>App: advertise (channels: topic, encoding, schema)
    App->>Bridge: subscribe (selected channel ids)
    Bridge->>ROS: create generic subscriptions
    ROS-->>Bridge: serialized CDR messages
    Bridge-->>App: binary message frames (timestamp + payload)
    App->>Bridge: publish (requires clientPublish capability)
    Bridge->>ROS: publish to topic
```

Three properties of this design matter for engineering decisions:

- **Subscribe-on-demand.** The bridge advertises everything it is allowed to expose, but it creates DDS subscriptions only for channels the client subscribes to. Panels that are not on screen cost little.
- **Schema delivery.** The bridge sends the message definition with each advertised channel (for ROS 2, `.msg` or `.idl` text) so the client can deserialize CDR payloads without a local ROS installation.
- **Capabilities.** Optional features (client publishing, parameters, services, connection graph, assets) are negotiated at connect time. Disabling a capability on the server removes it from the attack surface.

---

### Foxglove Platform Components

#### Foxglove App

The application runs in the browser or as a desktop app. It combines a global timeline, a layout of panels, and a set of data sources. A **data source** can be:

- a Foxglove WebSocket connection to a bridge or SDK server,
- a local or remote MCAP file (ROS 1 bags and ROS 2 `.db3` files can also be opened),
- data held in the Foxglove cloud.

Foxglove natively handles MCAP, ROS 1, ROS 2, and custom formats such as Protobuf, JSON, or FlatBuffers, using an encoding-agnostic WebSocket connection or a local or remote MCAP file. [foxglove](https://foxglove.dev/product)

A connection can be opened with a deep link, which is useful for runbooks and team documentation:

```text
https://app.foxglove.dev/view?ds=foxglove-websocket&ds.url=ws://localhost:8765
```

Browsers restrict mixed content, so a page served over HTTPS may refuse plain `ws://` connections to non-local hosts. For remote robots, use `wss://` with TLS, a tunnel, the desktop app, or the remote access feature. The exact behavior depends on the browser.

#### Foxglove Bridge

The bridge is the recommended starting point for ROS systems. It exposes ROS middleware over WebSocket connections for ROS 1 and ROS 2, and over Remote Access connections for ROS 2, and the ROS 2 bridge is built on top of the SDK. [foxglove](https://docs.foxglove.dev/docs/fleet)

#### Foxglove SDK

The SDK is an open-source library for streaming bidirectional data over WebSocket and Remote Access connections. It targets non-ROS platforms and custom middleware, can also log to MCAP files, and is available for C++, Python, and Rust. [foxglove](https://docs.foxglove.dev/docs/fleet)

#### Foxglove Agent and Data Platform

The Agent buffers local data on the device for transmission to the Foxglove Data Platform. The Data Platform provides cloud storage, indexing, search, and query of recordings, organized around devices, events, and projects, with access through the UI, an API, and a CLI. Retention, quotas, and plan limits change over time, so check the current pricing documentation. At the time of the 2.0 announcement, there was a free plan for small teams of up to three users and a free academic plan. [Unverified: current plan names, quotas, and remote-access allowances may differ from earlier announcements.] [foxglove](https://docs.foxglove.dev/docs/fleet)[openrobotics](https://discourse.openrobotics.org/t/foxglove-2-0-integrated-ui-new-pricing-and-open-source-changes/36583)

#### Remote Access

The Foxglove Bridge supports remote access so that authorized organization members can visualize and teleoperate a device without direct inbound network access to it. The pricing documentation lists a per-device monthly allowance of remote-access minutes on paid tiers. Enable it through the bridge's remote-access option. The exact parameter name for your bridge version is documented in the Foxglove Bridge reference. [foxglove](https://docs.foxglove.dev/docs/pricing)

---

### Setting Up the ROS 2 Bridge

#### Installation

```bash
# Binary install (Humble, Jazzy, Kilted, Lyrical, Rolling, depending on availability)
sudo apt update
sudo apt install ros-$ROS_DISTRO-foxglove-bridge

# Or build from source (the ROS 2 bridge lives in the foxglove-sdk repository)
git clone https://github.com/foxglove/foxglove-sdk
cd foxglove-sdk/ros
```

A containerized image is also published, which suits robots where installing apt packages is undesirable. Pull the image tag matching your ROS distribution from the registry listed in the bridge documentation.

#### Launching

```bash
source /opt/ros/$ROS_DISTRO/setup.bash
ros2 launch foxglove_bridge foxglove_bridge_launch.xml port:=8765
```

Parameters and defaults vary by bridge version. List the parameters of your installed version with:

```bash
ros2 launch foxglove_bridge foxglove_bridge_launch.xml --show-args
```

Commonly used parameters (names and defaults may differ across versions):

| Parameter | Purpose |
| --- | --- |
| `port` | Listening port (commonly 8765) |
| `address` | Bind address; restrict it on untrusted networks |
| `tls`, `certfile`, `keyfile` | Enable `wss://` |
| `topic_whitelist` | Regex list of topics the bridge may expose |
| `service_whitelist`, `param_whitelist` | Restrict services and parameters |
| `client_topic_whitelist` | Topics clients may publish to |
| `capabilities` | Enabled features (for example `clientPublish`, `parameters`, `services`, `connectionGraph`, `assets`) |
| `send_buffer_limit` | Per-client outgoing buffer limit in bytes; slow clients are dropped or throttled once it is exceeded |
| `min_qos_depth`, `max_qos_depth` | Bounds on subscription queue depth |
| `include_hidden` | Whether hidden topics are exposed |
| `asset_uri_allowlist` | Regexes of permitted asset URIs, such as `package://` meshes for URDF |
| `num_threads` | Executor threads |

The bridge can also collect system information (CPU, memory, swap, and operating system details) and forward it to the Foxglove application on a `sysinfo` topic when that option is configured. [foxglove](https://docs.foxglove.dev/docs/fleet/bridge)

#### Python Launch File

Embed the bridge in the robot's bringup so it starts with the rest of the stack:

```python
from launch import LaunchDescription
from launch_ros.actions import Node


def generate_launch_description():
    return LaunchDescription([
        Node(
            package="foxglove_bridge",
            executable="foxglove_bridge",
            name="foxglove_bridge",
            output="screen",
            parameters=[{
                "port": 8765,
                "address": "0.0.0.0",
                "topic_whitelist": [r"^/tf.*", r"^/viz_demo/.*", r"^/camera/.*"],
                "send_buffer_limit": 10_000_000,
                "capabilities": ["clientPublish", "parameters", "services", "connectionGraph", "assets"],
            }],
        ),
    ])
```

The `capabilities` parameter is shown for illustration. Omit `clientPublish` unless an operator panel must publish to the robot.

---

### Worked Example: A Demo Node and Panel Layout

#### A ROS 2 Node That Produces Visualizable Data

This node publishes a moving coordinate frame, a marker attached to it, and a trail of past positions. It exercises the 3D panel's TF, marker, and path rendering.

```python
import math

import rclpy
from geometry_msgs.msg import PoseStamped, TransformStamped
from nav_msgs.msg import Path
from rclpy.node import Node
from tf2_ros import TransformBroadcaster
from visualization_msgs.msg import Marker


class VizDemo(Node):
    def __init__(self):
        super().__init__("viz_demo")
        self.br = TransformBroadcaster(self)
        self.marker_pub = self.create_publisher(Marker, "/viz_demo/marker", 10)
        self.path_pub = self.create_publisher(Path, "/viz_demo/path", 10)
        self.path = Path()
        self.path.header.frame_id = "map"
        self.t0 = self.get_clock().now()
        self.create_timer(0.05, self.tick)  # 20 Hz

    def tick(self):
        now = self.get_clock().now()
        t = (now - self.t0).nanoseconds * 1e-9
        x, y = 2.0 * math.cos(0.5 * t), 2.0 * math.sin(0.5 * t)
        yaw = 0.5 * t + math.pi / 2

        tf = TransformStamped()
        tf.header.stamp = now.to_msg()
        tf.header.frame_id = "map"
        tf.child_frame_id = "base_link"
        tf.transform.translation.x = x
        tf.transform.translation.y = y
        tf.transform.rotation.z = math.sin(yaw / 2)
        tf.transform.rotation.w = math.cos(yaw / 2)
        self.br.sendTransform(tf)

        m = Marker()
        m.header.stamp = now.to_msg()
        m.header.frame_id = "base_link"
        m.ns, m.id = "demo", 0
        m.type, m.action = Marker.CUBE, Marker.ADD
        m.scale.x, m.scale.y, m.scale.z = 0.6, 0.4, 0.2
        m.color.r, m.color.g, m.color.b, m.color.a = 0.1, 0.6, 1.0, 1.0
        m.pose.orientation.w = 1.0
        self.marker_pub.publish(m)

        ps = PoseStamped()
        ps.header.stamp = now.to_msg()
        ps.header.frame_id = "map"
        ps.pose.position.x, ps.pose.position.y = x, y
        ps.pose.orientation.w = 1.0
        self.path.poses.append(ps)
        self.path.poses = self.path.poses[-400:]  # bound memory and bandwidth
        self.path.header.stamp = now.to_msg()
        self.path_pub.publish(self.path)


def main():
    rclpy.init()
    rclpy.spin(VizDemo())


if __name__ == "__main__":
    main()
```

Run the node and the bridge in separate terminals, then connect from Foxglove with the deep link shown earlier.

#### Suggested Layout

| Panel | Configuration |
| --- | --- |
| **3D** | Display frame `map`; enable topics `/tf`, `/viz_demo/marker`, `/viz_demo/path`; follow `base_link` |
| **Plot** | Message path `/viz_demo/path.poses[:].pose.position.x` for the trail, or a numeric topic of your own |
| **Raw Messages** | Topic `/viz_demo/marker` for field inspection |
| **Log** | `/rosout` for node logs |
| **Topic Graph** | Inspect publishers and subscribers (uses the connection-graph capability) |
| **Transform Tree** | Verify the `map` to `base_link` relationship |

Layouts can be exported and imported as JSON, so teams can version-control them next to the robot code.

---

### Panels and Core Concepts

Panels are the units of the Foxglove UI. Each subscribes to topics, and the app synchronizes them on a shared timeline.

| Panel | Typical use |
| --- | --- |
| **3D** | TF trees, markers, scene entities, point clouds, occupancy grids, URDF models, paths, poses, camera frustums |
| **Image** | Raw, compressed, and video images, with annotation overlays and camera calibration |
| **Plot** | Time-series and scatter plots using message paths |
| **State Transitions** | Discrete state or mode changes over time |
| **Raw Messages** | Field-by-field message inspection |
| **Log** | Log messages with level filtering |
| **Diagnostics** | `diagnostic_msgs` summary and detail |
| **Topic Graph** | Node and topic connectivity (live connections) |
| **Map** | GPS fixes and GeoJSON on a tile map |
| **Table, Gauge, Indicator** | Compact dashboards |
| **Teleop, Publish, Call Service** | Operator control (needs publishing and service capabilities) |
| **Parameters** | Read and set ROS parameters (needs the parameters capability) |
| **User Scripts** | TypeScript transformations that produce derived topics |
| **Variable Slider** | Drive global variables used in message paths |

#### Message Path Syntax

Panels such as Plot and Raw Messages select data using message paths:

```text
/odom.pose.pose.position.x                       # a field
/scan.ranges[0]                                  # an array element
/detections.items[:]{id==3}.score                # all matching elements
/odom.twist.twist.linear.x.@abs                  # a modifier (absolute value)
/odom.twist.twist.linear.x.@derivative           # a modifier (derivative)
/detections.items[:]{id==$selectedId}.score      # filter by a global variable
```

Available modifiers and exact syntax can vary between app versions.

#### Foxglove Schemas

Foxglove defines its own well-known schemas for visualization, available over MCAP and WebSocket sources. They include `foxglove.SceneUpdate`, `foxglove.FrameTransform`, `foxglove.PointCloud`, `foxglove.LaserScan`, `foxglove.Grid`, `foxglove.CompressedImage`, `foxglove.CompressedVideo`, `foxglove.ImageAnnotations`, `foxglove.LocationFix`, `foxglove.GeoJSON`, and pose types. ROS standard types (`sensor_msgs`, `visualization_msgs`, `nav_msgs`, `tf2_msgs`) are rendered natively when the source is ROS. A `foxglove_msgs` package exists for ROS 2 users who want to publish Foxglove-native types from their nodes.

---

### Extending Foxglove

Foxglove can be extended in three ways: panel extensions, message converters, and user scripts. The first two are TypeScript packages created with the extension toolkit; the third is authored inside the app.

```bash
npm init foxglove-extension@latest my-extension
cd my-extension
npm run local-install   # installs into the desktop app for development
npm run package         # produces a .foxe file for distribution
```

#### Custom Panel

```tsx
import { ExtensionContext, PanelExtensionContext, RenderState, MessageEvent } from "@foxglove/extension";
import { useEffect, useLayoutEffect, useState } from "react";
import { createRoot } from "react-dom/client";

type Battery = { percentage?: number; voltage?: number };

function BatteryPanel({ context }: { context: PanelExtensionContext }): JSX.Element {
  const [last, setLast] = useState<MessageEvent | undefined>();
  const [done, setDone] = useState<(() => void) | undefined>();

  useLayoutEffect(() => {
    context.onRender = (state: RenderState, doneCb) => {
      setDone(() => doneCb);
      const frame = state.currentFrame;
      if (frame && frame.length > 0) {
        setLast(frame[frame.length - 1]);
      }
    };
    context.watch("currentFrame");
    context.subscribe([{ topic: "/battery_state" }]);
  }, [context]);

  useEffect(() => { done?.(); }, [done]);

  const b = last?.message as Battery | undefined;
  const pct = b?.percentage != undefined ? (b.percentage * 100).toFixed(0) : "--";
  return <div style={{ padding: 16, fontSize: 32 }}>Battery: {pct}%\</div\>;
}

export function activate(extensionContext: ExtensionContext): void {
  extensionContext.registerPanel({
    name: "Battery Gauge",
    initPanel: (context) => {
      const root = createRoot(context.panelElement);
      root.render(<BatteryPanel context={context} />);
      return () => root.unmount();
    },
  });
}
```

The `done` callback tells the app that the panel has finished rendering the current frame, which lets the app pace data delivery. The template generated by the toolkit may use a different React mounting API depending on its version.

#### Message Converter

Converters turn one schema into another at the client, which is useful when the robot publishes domain-specific messages and you want them to appear in built-in panels. This example renders a `sensor_msgs/msg/Range` reading as a bar in the 3D panel:

```ts
import { ExtensionContext } from "@foxglove/extension";

export function activate(extensionContext: ExtensionContext): void {
  extensionContext.registerMessageConverter({
    type: "schema",
    fromSchemaName: "sensor_msgs/msg/Range",
    toSchemaName: "foxglove.SceneUpdate",
    converter: (msg: any) => ({
      deletions: [],
      entities: [{
        timestamp: { sec: msg.header.stamp.sec, nsec: msg.header.stamp.nanosec },
        frame_id: msg.header.frame_id,
        id: "range",
        lifetime: { sec: 0, nsec: 200_000_000 },
        frame_locked: true,
        metadata: [], arrows: [], spheres: [], cylinders: [],
        lines: [], triangles: [], texts: [], models: [],
        cubes: [{
          pose: { position: { x: msg.range / 2, y: 0, z: 0 }, orientation: { x: 0, y: 0, z: 0, w: 1 } },
          size: { x: msg.range, y: 0.05, z: 0.05 },
          color: { r: 1, g: 0.2, b: 0.2, a: 0.9 },
        }],
      }],
    }),
  });
}
```

#### User Script

Use the User Scripts panel for quick derived signals without building an extension:

```ts
import { Input } from "./types";

type Output = { magnitude: number };

export const inputs = ["/imu/data"];
export const output = "/studio_script/accel_magnitude";

export default function script(event: Input<"/imu/data">): Output {
  const a = event.message.linear_acceleration;
  return { magnitude: Math.sqrt(a.x ** 2 + a.y ** 2 + a.z ** 2) };
}
```

The derived topic can be plotted like any other topic. Scripts run in the client, so heavy computation belongs in a ROS node or in an offline pipeline instead.

---

### Streaming and Logging with the Foxglove SDK

The SDK is the route for non-ROS stacks (custom middleware, simulators, embedded firmware gateways) and for ROS-free tools. The Python API below starts a live server and records MCAP at the same time. API details can change between SDK releases, so check the current SDK documentation.

```python
import math
import time

import foxglove
from foxglove.channels import SceneUpdateChannel
from foxglove.schemas import Color, CubePrimitive, SceneEntity, SceneUpdate, Vector3

foxglove.set_log_level("INFO")

server = foxglove.start_server(port=8765)          # live WebSocket server
mcap = foxglove.open_mcap("run.mcap")              # concurrent MCAP log

scene = SceneUpdateChannel("/scene")

try:
    while True:
        size = abs(math.sin(time.time())) + 0.5
        scene.log(SceneUpdate(entities=[
            SceneEntity(cubes=[CubePrimitive(
                size=Vector3(x=size, y=size, z=size),
                color=Color(r=1.0, g=0.3, b=0.2, a=1.0),
            )])
        ]))
        foxglove.log("/status", {"mode": "AUTO", "speed": 1.2})   # schemaless JSON
        time.sleep(0.033)
except KeyboardInterrupt:
    mcap.close()
    server.stop()
```

Typed channels (such as `SceneUpdateChannel`) carry a known schema and render in the matching panel automatically. JSON logging is convenient for prototyping, but typed schemas are better for production because they validate fields and compress better.

---

### MCAP: The Recording Format

MCAP is a container for timestamped, heterogeneous messages. A file holds:

- **Schemas**, each describing a message type.
- **Channels**, each associating a topic, a schema, and a message encoding.
- **Messages**, with log time and publish time.
- **Chunks**, groups of messages with optional compression (zstd or lz4).
- **Indexes and a summary section**, which allow random access and fast metadata queries without scanning the whole file.

```mermaid
flowchart TD
    A[MCAP File] --> B[Header: profile, library]
    A --> C[Data Section]
    A --> D[Summary Section]
    A --> E[Footer]
    C --> C1[Schema records]
    C --> C2[Channel records]
    C --> C3[Chunks: compressed message groups]
    C3 --> C4[Messages: log time, publish time, payload]
    D --> D1[Chunk indexes]
    D --> D2[Channel and schema copies]
    D --> D3[Statistics: counts, start/end times]
```

#### Recording from ROS 2

```bash
ros2 bag record -s mcap -o run_001 \
  /tf /tf_static /scan /odom /camera/image_raw/compressed

# With a compression-oriented storage preset
ros2 bag record -s mcap --storage-preset-profile zstd_fast -o run_002 -a
```

Newer ROS 2 distributions may default to MCAP for rosbag2 storage, while older ones default to SQLite. [Unverified: check your distribution's default with `ros2 bag record --help`.]

#### Inspecting and Repairing with the `mcap` CLI

```bash
mcap info run_001/run_001_0.mcap
mcap list channels run_001/run_001_0.mcap
mcap doctor run_001/run_001_0.mcap          # validate structure
mcap recover broken.mcap -o recovered.mcap  # salvage truncated recordings
mcap merge a.mcap b.mcap -o merged.mcap
mcap filter in.mcap -y '^/(tf|scan)$' -o small.mcap
```

**Output**

An illustrative `mcap info` result (fields, units, and formatting vary by CLI version):

```text
library:   rosbag2_storage_mcap
profile:   ros2
messages:  48210
duration:  2m 0.0s
compression:
    zstd: [57/57 chunks] [62.1 MiB/18.4 MiB (70.37%)]
channels:
    (1) /tf             2400 msgs (20.00 Hz)  : tf2_msgs/msg/TFMessage [ros2msg]
    (2) /scan           1200 msgs (10.00 Hz)  : sensor_msgs/msg/LaserScan [ros2msg]
    (3) /odom           6000 msgs (50.00 Hz)  : nav_msgs/msg/Odometry [ros2msg]
```

#### Reading MCAP in Python

```python
# pip install mcap-ros2-support
from mcap_ros2.reader import read_ros2_messages

for m in read_ros2_messages("run_001/run_001_0.mcap", topics=["/tf"]):
    t = m.ros_msg.transforms[0]
    print(m.log_time_ns, t.header.frame_id, "->", t.child_frame_id)
```

This pattern underpins regression analysis, dataset extraction, and CI checks. For example, a pipeline can assert that a simulated run never loses the `map` to `base_link` transform.

---

### Other Tools in Practice

#### RViz2

```bash
ros2 run rviz2 rviz2 -d config/nav.rviz
```

RViz2 is best when you need native TF, markers, costmaps, and robot model displays on the same machine or network as the robot. Always set the **Fixed Frame** to a frame that exists in the TF tree, or displays show errors. Configurations are saved as `.rviz` files that can be launched with the robot's stack.

#### rqt Utilities

```bash
ros2 run rqt_graph rqt_graph                  # node/topic graph
ros2 run rqt_console rqt_console              # rosout log viewer
ros2 run rqt_reconfigure rqt_reconfigure      # live parameter tuning
ros2 run rqt_image_view rqt_image_view        # quick image checks
```

#### PlotJuggler

```bash
sudo apt install ros-$ROS_DISTRO-plotjuggler-ros
ros2 run plotjuggler plotjuggler
```

PlotJuggler can subscribe to live topics or load rosbag2 files. It then offers drag-and-drop plotting, derived series via function editors, and timeline playback. It is a strong complement to RViz2 when the question is "what did this signal do," rather than "where was the robot."

#### Rerun

```python
import numpy as np
import rerun as rr

rr.init("perception_debug", spawn=True)
for step in range(100):
    rr.set_time_sequence("frame", step)
    pts = np.random.rand(500, 3)
    rr.log("world/points", rr.Points3D(pts))
    rr.log("metrics/loss", rr.Scalar(1.0 / (step + 1)))
```

Rerun organizes data by hierarchical entity paths and timelines. It fits algorithm development and ML workflows where the developer controls the logging code. It is less suited to browsing an existing ROS graph without additional adapters.

#### Selecting a Tool

```mermaid
flowchart TD
    S[What do you need to see?] --> Q1{Live robot or recorded data?}
    Q1 -->|Live, same network| Q2{Mostly 3D scene or time series?}
    Q1 -->|Live, remote or fleet| F[Foxglove with bridge and remote access]
    Q1 -->|Recorded MCAP or bag| Q3{Team sharing or cloud search needed?}
    Q2 -->|3D scene, TF, costmaps| R[RViz2]
    Q2 -->|Time series| P[PlotJuggler]
    Q3 -->|Yes| F2[Foxglove with Agent and Data Platform]
    Q3 -->|No| Q4{Open-source requirement?}
    Q4 -->|Yes| L[Lichtblick or PlotJuggler]
    Q4 -->|No| F3[Foxglove desktop or web with local file]
    S --> Q5{Custom code logs structured data?}
    Q5 -->|Yes| RR[Rerun or Foxglove SDK]
```

---

### Performance Engineering

Visualization can load the robot's compute and network. Estimate the load before exposing a topic.

For an image stream, the uncompressed bandwidth is:

$$B = w \cdot h \cdot c \cdot f$$

where $w$ and $h$ are the image dimensions in pixels, $c$ is bytes per pixel, and $f$ is the frame rate. For a 1920×1080 RGB8 stream at 30 Hz:

$$B = 1920 \cdot 1080 \cdot 3 \cdot 30 = 186{,}624{,}000 \text{ bytes/s} \approx 1.49 \text{ Gbit/s}$$

For a point cloud with $N$ points, point step $s$ bytes, and rate $f$:

$$B = N \cdot s \cdot f$$

A cloud of 131,072 points at 16 bytes per point and 10 Hz gives about 21 MB/s, roughly 168 Mbit/s. These figures exceed what many Wi-Fi links can sustain, which is why compression and downsampling matter.

Practical measures:

- **Use compressed image topics** (`sensor_msgs/CompressedImage`) or `foxglove.CompressedVideo` (H.264 or similar) instead of raw images over the network.
- **Whitelist topics** so only needed channels are exposed, and keep heavy topics such as raw cameras and full-rate clouds off remote links.
- **Downsample** point clouds (voxel filtering) and cap path lengths in the producer, as the demo node does.
- **Tune the bridge buffer** with `send_buffer_limit` so a slow client cannot grow memory unboundedly.
- **Match QoS.** Sensor topics are usually published with best-effort reliability, and static data such as `/tf_static` and `/robot_description` with transient-local durability. A subscription whose QoS is incompatible with the publisher receives nothing. The bridge adapts to publisher QoS, but custom subscriptions must be set deliberately.
- **Record in a dedicated process** (rosbag2 or the SDK) rather than relying on the visualization connection for logging.
- **Use simulated time deliberately.** When running with `use_sim_time`, ensure `/clock` is available. Otherwise timestamps from different sources will not line up on the timeline.

---

### Security and Operations

- **Treat the bridge as a control surface.** With `clientPublish`, services, and parameters enabled, anyone who can connect can influence the robot. Enable only the capabilities required for the task.
- **Do not expose the port to the public internet.** Use a VPN, an SSH tunnel, TLS with certificates, or the managed remote access feature.
- **Restrict what is exposed** with topic, service, and parameter whitelists, and with `client_topic_whitelist` for anything operators may publish.
- **Restrict assets.** Allow only the URI patterns required to load robot models (for example `package://` mesh paths).
- **Manage layouts as code.** Export layouts as JSON, review them, and store them with the repository. Standardize frame names and topic namespaces so layouts are portable between robots.
- **Retain raw recordings under policy.** Camera and microphone data can contain personal information. Apply retention and access rules before uploading recordings to shared cloud storage.

---

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Browser cannot connect to `ws://` robot address | Mixed-content restriction, firewall, or wrong bind address | Use the desktop app, `wss://`, a tunnel, or remote access; check the port and `address` parameter |
| Topic list is empty | Whitelist excludes topics, wrong `ROS_DOMAIN_ID`, or DDS discovery blocked | Verify with `ros2 topic list` in the same environment; adjust the whitelist |
| Topic listed but no data | QoS mismatch or no publisher on that channel | Compare `ros2 topic info -v` QoS profiles |
| 3D panel shows nothing or errors | Display frame missing from the TF tree or old TF timestamps | Choose an existing frame; verify `/tf` and `/tf_static`; check clock settings |
| URDF not loading | `/robot_description` not available or assets blocked | Confirm the topic is latched or durable; check `asset_uri_allowlist` |
| Choppy playback or high latency | Bandwidth saturation or large messages | Use compressed topics, whitelists, and downsampling |
| Bridge drops a client | Send buffer exceeded | Reduce subscribed topics or raise `send_buffer_limit` cautiously |
| Recorded file will not open | Truncated by power loss or crash | Use `mcap recover` |
| Timeline jumps or desynchronizes | Mixed wall and simulated time across sources | Use one time base; run bags with `--clock` when needed |

Behavior varies between versions of the bridge, the app, and ROS distributions. Consult the release notes of the versions you deploy.

---

### Engineering Guidance

1. **Start with the bridge, not custom code.** For ROS 2 systems the bridge gives schema delivery, parameters, services, and graph introspection with little configuration.
2. **Treat MCAP as the system of record.** Record with rosbag2's MCAP storage so that field debugging, simulation regression, and offline analysis all use the same files and tools.
3. **Pair native and web tools.** Use RViz2 for on-robot native debugging and Foxglove or PlotJuggler for analysis, sharing, and remote work. The two are complementary.
4. **Standardize conventions.** Consistent frame IDs, topic namespaces, and QoS profiles make layouts reusable across robots.
5. **Budget bandwidth explicitly,** using the estimates above, before enabling a new stream remotely.
6. **Plan for vendor and licensing shifts.** Keep data in open formats (MCAP, ROS messages), keep visualization logic in layouts and extensions you can export, and know the open-source alternatives (Lichtblick, PlotJuggler, Rerun) as fallbacks.

**Conclusion**

The ROS 2 visualization ecosystem is a set of complementary tools connected by a few key interfaces: DDS for native tools, the Foxglove WebSocket protocol for bridge-based live viewing, and MCAP for recorded data. RViz2 and rqt remain the fastest route to native debugging, and PlotJuggler excels at signals. Foxglove adds a unified workspace for live and recorded data with team and remote-access features, and Rerun serves developers who log data from their own code. Mastering the bridge configuration, the MCAP workflow, bandwidth budgeting, and security controls lets you pick the right tool for each task and move between them without losing data or context.

**Related Topics**

- MCAP internals: chunking, indexing, compression, and writing custom MCAP producers
- rosbag2 storage plugins, record/play options, and bag conversion
- TF2 transform tree design and debugging
- ROS 2 QoS profiles and DDS tuning for streaming
- Foxglove SDK in C++ and Rust, including custom schemas with Protobuf or JSON Schema
- Image transport, video encoding (H.264/H.265), and point cloud compression
- URDF and robot model visualization
- Foxglove Agent deployment, Data Platform APIs, and CLI automation
- Automated log analysis and regression testing in CI with MCAP
- Rerun, PlotJuggler plugins, and Lichtblick customization
- Web dashboards with rosbridge and roslibjs
- Teleoperation panels and safe operator-control design
- Fleet observability with Prometheus and Grafana alongside visualization tools