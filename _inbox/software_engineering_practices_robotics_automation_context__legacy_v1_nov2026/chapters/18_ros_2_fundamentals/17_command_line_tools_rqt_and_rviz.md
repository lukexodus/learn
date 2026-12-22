## Command Line Tools, rqt, and RViz


### Overview

ROS 2 ships three complementary families of introspection and debugging tools:

| Family | Interface | Strength | Typical use |
| --- | --- | --- | --- |
| **`ros2` command line (ros2cli)** | Terminal | Scriptable, low overhead, works over SSH, usable in CI | Inspect the graph, publish test data, call services, set parameters, measure rates |
| **rqt** | Qt plugin GUI | Many small task-specific panels that can be docked into one window | Graph view, plotting, log viewing, parameter editing, service calls, TF tree |
| **RViz2** | 3D Qt/OGRE GUI | Spatial visualization of sensor data, TF, models, maps, and markers | Verify that perception, localization, and planning outputs are geometrically sensible |

All three are ordinary ROS 2 clients. They discover nodes through the middleware, subscribe or call services like any other node, and therefore see only what the graph exposes. A tool that shows nothing is usually reporting a real graph, QoS, time, or transform problem, not a tool failure.

**Distribution notes**

- Lyrical Luth (May 2026) is the twelfth ROS 2 release and defaults to the Fast DDS middleware. Other long-lived releases still in use include Humble Hawksbill and Jazzy Jalisco. Command names are stable across them, but some options exist only in newer ones. [ros](https://docs.ros.org/en/ros2_documentation/humble/Releases/Release-Lyrical-Luth.html)
- The Lyrical package set includes rqt_bag, rqt_console, rqt_graph, rqt_msg, rqt_plot, rqt_publisher, rqt_py_console, rqt_reconfigure, rqt_service_caller, rqt_shell, and rqt_tf_tree. [openrobotics](https://discourse.openrobotics.org/t/new-packages-and-patch-release-for-lyrical-2026-06-23/55652)
- RViz2 builds against both Qt5 and Qt6, and its recent packaging selects the Qt dependency through rosdep keys that depend on the platform. Qt version differences can affect plugin builds and some widget behavior. [ros](https://docs.ros.org/en/ros2_packages/rolling/api/rviz2/__CHANGELOG.html)[ros](https://docs.ros.org/en/rolling/p/rviz2/__CHANGELOG.html)
- Treat `ros2 <verb> --help` on the installed distribution as authoritative for options.

**Key Points**

- Use the **CLI first** for facts (does the topic exist, what type, what QoS, what rate). Use **rqt** for live plots, logs, and graph structure. Use **RViz2** for spatial correctness.
- Most "no data" problems fall into five categories: wrong graph (domain, namespace, discovery), QoS incompatibility, wrong time base, missing or stale TF, and wrong message content.
- GUI tools consume bandwidth and CPU. Run them on a development machine, not on resource-constrained robot compute, and avoid subscribing to large topics you do not need.
- A tool that subscribes with a default profile may fail to match a `best_effort` or `transient_local` publisher. Set QoS explicitly when in doubt.

### Tooling Landscape

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img" font-family="Helvetica, Arial, sans-serif">
<title>ROS 2 Introspection Tool Landscape (svg_diagram)</title>
<rect width="720" height="340" fill="#ffffff" stroke="#cccccc" />
<text x="10" y="20" font-size="13" font-weight="bold" fill="#222222">ROS 2 Introspection Tool Landscape (svg_diagram)</text>
<rect x="20" y="40" width="200" height="120" rx="6" fill="#e8f0fe" stroke="#3367d6" stroke-width="1.5" />
<text x="120" y="60" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">ros2 CLI</text>
<text x="120" y="80" font-size="10" text-anchor="middle" fill="#333333">topic | node | service | action</text>
<text x="120" y="95" font-size="10" text-anchor="middle" fill="#333333">param | interface | pkg | launch</text>
<text x="120" y="110" font-size="10" text-anchor="middle" fill="#333333">lifecycle | component | bag</text>
<text x="120" y="125" font-size="10" text-anchor="middle" fill="#333333">doctor | daemon | multicast</text>
<text x="120" y="148" font-size="9" text-anchor="middle" fill="#555555">scriptable, headless, CI-friendly</text>
<rect x="260" y="40" width="200" height="120" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="360" y="60" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">rqt</text>
<text x="360" y="80" font-size="10" text-anchor="middle" fill="#333333">rqt_graph | rqt_plot | rqt_console</text>
<text x="360" y="95" font-size="10" text-anchor="middle" fill="#333333">rqt_reconfigure | rqt_tf_tree</text>
<text x="360" y="110" font-size="10" text-anchor="middle" fill="#333333">rqt_service_caller | rqt_publisher</text>
<text x="360" y="125" font-size="10" text-anchor="middle" fill="#333333">rqt_bag | rqt_image_view | custom</text>
<text x="360" y="148" font-size="9" text-anchor="middle" fill="#555555">dockable Qt plugin framework</text>
<rect x="500" y="40" width="200" height="120" rx="6" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="600" y="60" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">RViz2</text>
<text x="600" y="80" font-size="10" text-anchor="middle" fill="#333333">Displays: TF, RobotModel, LaserScan,</text>
<text x="600" y="95" font-size="10" text-anchor="middle" fill="#333333">PointCloud2, Map, Path, Marker, Image</text>
<text x="600" y="110" font-size="10" text-anchor="middle" fill="#333333">Tools: pose estimate, goal, measure</text>
<text x="600" y="125" font-size="10" text-anchor="middle" fill="#333333">Views: orbit, top-down, follower</text>
<text x="600" y="148" font-size="9" text-anchor="middle" fill="#555555">3D scene, fixed-frame based</text>
<line x1="120" y1="160" x2="120" y2="206" stroke="#555555" stroke-width="1.5" marker-end="url(#tl)" />
<line x1="360" y1="160" x2="360" y2="206" stroke="#555555" stroke-width="1.5" marker-end="url(#tl)" />
<line x1="600" y1="160" x2="600" y2="206" stroke="#555555" stroke-width="1.5" marker-end="url(#tl)" />
<rect x="20" y="208" width="680" height="54" rx="6" fill="#f5f5f5" stroke="#777777" stroke-width="1.5" />
<text x="360" y="230" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">ROS 2 graph (rclcpp / rclpy clients over the RMW and DDS discovery)</text>
<text x="360" y="248" font-size="10" text-anchor="middle" fill="#333333">nodes, topics, services, actions, parameters, /tf, /tf_static, /clock, /rosout, /parameter_events</text>
<rect x="20" y="276" width="200" height="40" rx="5" fill="#ffffff" stroke="#3367d6" stroke-dasharray="4 3" />
<text x="120" y="293" font-size="10" text-anchor="middle" fill="#111111">ros2 daemon</text>
<text x="120" y="307" font-size="9" text-anchor="middle" fill="#555555">caches discovery for CLI speed</text>
<line x1="120" y1="276" x2="120" y2="264" stroke="#555555" stroke-width="1.2" marker-end="url(#tl)" />
<text x="250" y="296" font-size="10" fill="#555555">All three tools are normal graph participants: they only see what the graph exposes.</text>
</svg>

### Foundational Concepts

**ROS graph.** The set of running nodes and the topics, services, actions, and parameters they expose. It is built dynamically by middleware discovery.

**Discovery and domain.** Nodes discover each other automatically within the same **domain ID** (`ROS_DOMAIN_ID`, default 0). Nodes in different domains cannot see each other. Discovery can be restricted (localhost only, static peers, discovery server) depending on the middleware and distribution.

**ros2 daemon.** A background process that caches graph discovery results so that repeated CLI commands return quickly instead of waiting for fresh discovery each time. A stale cache can show nodes that are gone or miss ones that just started. `--no-daemon` bypasses it for a single command.

**QoS compatibility.** A subscription receives data from a publisher only when their QoS profiles are compatible (for example, a `reliable` subscription cannot receive from a `best_effort` publisher). Incompatible endpoints connect silently, with no data and, in recent distributions, an event or warning.

**Fixed frame (RViz2).** The reference frame in which RViz2 renders all data. Every display transforms its data into the fixed frame through TF.

**Simulated time.** When nodes set `use_sim_time:=true`, their clocks follow the `/clock` topic. Mixed time bases are a leading cause of "transform not available" errors.

### The ros2 Command Line

#### Anatomy

```text
ros2 <command> <verb> [arguments] [options]
```

Examples: `ros2 topic list`, `ros2 node info /localizer`, `ros2 param get /localizer max_iterations`.

| Command | Purpose |
| --- | --- |
| `topic` | Inspect, echo, publish, and measure topics |
| `node` | List nodes and show their interfaces |
| `service` | List, call, and inspect services |
| `action` | List, inspect, and send goals to action servers |
| `param` | Get, set, list, dump, load, and delete node parameters |
| `interface` | Show message, service, and action definitions |
| `pkg` | Package lookup and creation |
| `run` | Run an executable from a package |
| `launch` | Run a launch file |
| `lifecycle` | Query and transition managed (lifecycle) nodes |
| `component` | List, load, and unload composable nodes |
| `bag` | Record, play, and inspect bags |
| `doctor` / `wtf` | System and network diagnostics |
| `daemon` | Manage the discovery cache process |
| `multicast` | Test multicast connectivity between machines |
| `control` | Controller manager commands, when `ros2_control` is installed |

#### Environment setup and shell integration

```bash
source /opt/ros/$ROS_DISTRO/setup.bash          # underlay
source ~/ws/install/setup.bash                  # overlay (after colcon build)
```

Tab completion is provided through `argcomplete` and works for commands, verbs, topic names, node names, package names, and message types once the environment is sourced. If completion fails after installing new packages, restart the shell. Newly installed message packages require the workspace to be sourced before the CLI can resolve their types.

Environment variables that change CLI behavior:

| Variable | Effect |
| --- | --- |
| `ROS_DOMAIN_ID` | Selects the discovery domain. All tools and nodes that should talk must share it |
| `RMW_IMPLEMENTATION` | Selects the middleware (for example `rmw_fastrtps_cpp`, `rmw_cyclonedds_cpp`). Mismatches between machines can prevent communication or reduce interoperability |
| `ROS_AUTOMATIC_DISCOVERY_RANGE`, `ROS_STATIC_PEERS` | Restrict discovery to the subnet, localhost, or listed peers in newer distributions |
| `ROS_LOCALHOST_ONLY` | Older switch for localhost-only communication, superseded by the discovery range settings in newer distributions |
| `ROS_NAMESPACE` | Default namespace for nodes started in that shell |
| `ROS_LOG_DIR` | Log file directory |
| `RCUTILS_COLORIZED_OUTPUT`, `RCUTILS_CONSOLE_OUTPUT_FORMAT` | Console log appearance |

#### Common ROS arguments for nodes

Any node built with the standard client libraries accepts ROS arguments after `--ros-args`:

```bash
ros2 run my_pkg localizer --ros-args \
  -r __node:=localizer_front \
  -r __ns:=/robot1 \
  -r scan:=/robot1/front/scan \
  -p max_iterations:=50 \
  --params-file config/localizer.yaml \
  --log-level localizer_front:=debug
```

| Flag | Meaning |
| --- | --- |
| `-r from:=to` | Remap a topic, service, node name (`__node`), or namespace (`__ns`) |
| `-p name:=value` | Set a parameter |
| `--params-file file.yaml` | Load parameters from YAML |
| `--log-level [name:=]LEVEL` | Set the global or per-logger level |
| `-e`, `--enclave` | Security enclave selection |

#### The daemon

```bash
ros2 daemon status
ros2 daemon stop
ros2 daemon start
ros2 node list --no-daemon       # one-off uncached discovery
ros2 node list --spin-time 5     # wait longer for discovery
```

Restart the daemon after changing `ROS_DOMAIN_ID`, `RMW_IMPLEMENTATION`, or discovery settings in a long-running shell, because the daemon was started with the old environment.

### Command Reference

#### ros2 topic

```bash
ros2 topic list                          # names only
ros2 topic list -t                       # with types
ros2 topic list --include-hidden-topics  # include hidden (leading underscore) topics
ros2 topic type /scan
ros2 topic find sensor_msgs/msg/LaserScan
ros2 topic info /scan                    # type, publisher and subscriber counts
ros2 topic info /scan --verbose          # per-endpoint node, GID, and QoS
ros2 topic echo /odom
ros2 topic echo /odom --once
ros2 topic echo /odom --field pose.pose.position
ros2 topic echo /scan --no-arr --csv
ros2 topic hz /scan
ros2 topic bw /camera/image_raw
ros2 topic delay /scan
ros2 topic pub --once /cmd_vel geometry_msgs/msg/Twist "{linear: {x: 0.1}, angular: {z: 0.0}}"
ros2 topic pub -r 10 /cmd_vel geometry_msgs/msg/Twist "{linear: {x: 0.1}}"
```

**Output** (`ros2 topic info /scan --verbose`, representative)

```text
Type: sensor_msgs/msg/LaserScan

Publisher count: 1

Node name: lidar_driver
Node namespace: /
Topic type: sensor_msgs/msg/LaserScan
Endpoint type: PUBLISHER
GID: 01.0f.xx.xx.xx.xx.xx.xx.xx.xx.xx.xx.xx.xx.xx.xx
QoS profile:
  Reliability: BEST_EFFORT
  History (Depth): KEEP_LAST (5)
  Durability: VOLATILE
  Lifespan: Infinite
  Deadline: Infinite
  Liveliness: AUTOMATIC
  Liveliness lease duration: Infinite

Subscription count: 2
...
```

Useful `echo` options:

| Option | Effect |
| --- | --- |
| `--once` | Print one message and exit |
| `--field a.b.c` | Print only one field (dotted path) |
| `--no-arr` | Hide array contents |
| `--csv` | Comma-separated output for numeric messages |
| `--truncate-length N` | Truncate long sequences and strings |
| `--full-length` | Print complete arrays and strings |
| `--flow-style` | Compact YAML flow style |
| `--filter "expr"` | Python expression filter on `m` (the message) |
| `--lost-messages` | Report messages lost due to QoS or queue overflows |
| `--raw` | Print raw serialized bytes |
| `--qos-*` | Set subscription QoS (see below) |

**Publishing caveats.**

- `ros2 topic pub --once` can send before discovery finishes, so no subscriber receives it. Publish repeatedly (`-r`) or use the option that waits for matching subscriptions where the distribution provides it (`--wait-matching-subscriptions`).
- Always bound the publish duration for actuator-related topics (`--times N`, `--once`) and confirm that the robot is safe to move. A repeated `cmd_vel` publication can continue after you lose attention, and a deadman or timeout in the driver is the proper safeguard.
- The message argument is YAML. Partial messages are allowed, and unspecified fields take defaults. Use `ros2 interface proto <type>` to print a full prototype to edit.

#### ros2 node

```bash
ros2 node list
ros2 node list --all                  # include hidden nodes
ros2 node info /localizer
ros2 node info /localizer --include-hidden
```

**Output** (`ros2 node info`, representative)

```text
/localizer
  Subscribers:
    /scan: sensor_msgs/msg/LaserScan
    /initialpose: geometry_msgs/msg/PoseWithCovarianceStamped
    /tf: tf2_msgs/msg/TFMessage
    /parameter_events: rcl_interfaces/msg/ParameterEvent
  Publishers:
    /pose: geometry_msgs/msg/PoseStamped
    /tf: tf2_msgs/msg/TFMessage
    /rosout: rcl_interfaces/msg/Log
  Service Servers:
    /localizer/get_parameters: rcl_interfaces/srv/GetParameters
    ...
  Service Clients:

  Action Servers:

  Action Clients:
```

Duplicate node names (two nodes with the same fully qualified name) produce warnings and ambiguous results. Give each node a unique name or namespace.

#### ros2 service

```bash
ros2 service list
ros2 service list -t
ros2 service type /clear_costmap
ros2 service find nav2_msgs/srv/ClearEntireCostmap
ros2 service call /add_two_ints example_interfaces/srv/AddTwoInts "{a: 2, b: 3}"
ros2 service call /trigger_calibration std_srvs/srv/Trigger "{}"
```

`ros2 service call` waits for the service and sends one request. Calls to a service that has no server block until discovery succeeds, so use a shell `timeout` where blocking is unacceptable. Newer distributions can also echo service request and response events through service introspection when the service has introspection enabled.

#### ros2 action

```bash
ros2 action list
ros2 action list -t
ros2 action info /navigate_to_pose
ros2 action send_goal /fibonacci example_interfaces/action/Fibonacci "{order: 5}" --feedback
```

`send_goal` prints acceptance, optional feedback, and the final result and status. A goal can be canceled with `Ctrl+C` in recent distributions, and the behavior depends on the action server's cancel handling.

#### ros2 param

```bash
ros2 param list                        # all nodes
ros2 param list /localizer
ros2 param get /localizer max_iterations
ros2 param set /localizer max_iterations 100
ros2 param describe /localizer max_iterations
ros2 param dump /localizer > localizer.yaml
ros2 param load /localizer localizer.yaml
ros2 param delete /localizer some_param
```

`ros2 param set` succeeds only when the node accepts the new value. A node can reject a change through its parameter callback or because the parameter is **read-only** (declared with a read-only descriptor), and the result message reports the reason. Parameters set from the CLI are runtime changes and are lost when the node restarts, so persist useful values in a YAML file.

#### ros2 interface

```bash
ros2 interface list
ros2 interface packages
ros2 interface package geometry_msgs
ros2 interface show geometry_msgs/msg/Twist
ros2 interface show nav2_msgs/action/NavigateToPose
ros2 interface proto geometry_msgs/msg/PoseStamped
```

`interface show` for a service prints the request fields, a `---` separator, and then the response fields. For an action it prints goal, result, and feedback separated by `---`.

#### ros2 pkg, run, and launch

```bash
ros2 pkg list
ros2 pkg prefix my_pkg
ros2 pkg executables my_pkg
ros2 run my_pkg localizer --ros-args -p use_sim_time:=true
ros2 launch my_pkg bringup.launch.py use_sim_time:=true
ros2 launch my_pkg bringup.launch.py --show-args      # list declared launch arguments
ros2 launch my_pkg bringup.launch.py --print          # print the launch description tree
```

`--show-args` (or `-s`) lists launch arguments and defaults without starting nodes. `--debug` (or `-d`) increases launch-system logging.

#### ros2 lifecycle and ros2 component

```bash
ros2 lifecycle nodes
ros2 lifecycle get /map_server
ros2 lifecycle list /map_server
ros2 lifecycle set /map_server configure
ros2 lifecycle set /map_server activate

ros2 component types
ros2 component list
ros2 component load /ComponentManager my_pkg my_pkg::Localizer
ros2 component unload /ComponentManager 1
```

Lifecycle states are `unconfigured`, `inactive`, `active`, and `finalized`, with transitions `configure`, `activate`, `deactivate`, `cleanup`, `shutdown`. Calling a transition invalid for the current state fails with an error.

#### ros2 doctor, daemon, multicast

```bash
ros2 doctor                 # checks of setup, network, and package versions
ros2 doctor --report        # full environment report (RMW, domain, platform, packages)
ros2 wtf                    # alias of doctor
ros2 multicast receive      # run on machine A
ros2 multicast send         # run on machine B; confirms multicast reachability
```

`ros2 doctor --report` is the first thing to attach to a bug report or to compare between a working and a failing machine.

#### ros2 bag and ros2 control

`ros2 bag record|play|info|convert|reindex` handles message recording and replay. When `ros2_control` is installed, `ros2 control list_controllers`, `list_hardware_interfaces`, `load_controller`, and `set_controller_state` (command names vary by version) inspect and drive the controller manager.

#### TF command line tools

```bash
ros2 run tf2_tools view_frames                         # PDF/gv of the current tree
ros2 run tf2_ros tf2_echo map base_link                # live transform between two frames
ros2 run tf2_ros tf2_monitor                           # per-frame rates and delays
ros2 run tf2_ros static_transform_publisher \
  --x 0.12 --y 0 --z 0.20 --roll 0 --pitch 0 --yaw 0 \
  --frame-id base_link --child-frame-id lidar_link
```

**Output** (`tf2_echo`, representative)

```text
At time 1790848800.123456789
- Translation: [1.532, -0.201, 0.000]
- Rotation: in Quaternion [0.000, 0.000, 0.131, 0.991]
- Rotation: in RPY (radian) [0.000, -0.000, 0.263]
- Rotation: in RPY (degree) [0.000, -0.000, 15.070]
```

Positional arguments for `static_transform_publisher` are deprecated in newer releases in favor of the named flags shown above.

### Quantitative Measurement with `hz`, `bw`, and `delay`

**Rate.** For a window of $N$ received messages with arrival times $t_1 \ldots t_N$, the reported inter-arrival periods are $\Delta_i = t_{i+1} - t_i$, and the displayed average rate and spread are:

$$\bar{\Delta} = \frac{1}{N-1}\sum_{i=1}^{N-1}\Delta_i,\qquad f = \frac{1}{\bar{\Delta}},\qquad \sigma_{\Delta} = \sqrt{\frac{1}{N-2}\sum_{i=1}^{N-1}\left(\Delta_i - \bar{\Delta}\right)^2}$$

(the exact estimator differs by version and window size). A large $\sigma_\Delta$ relative to $\bar{\Delta}$ indicates jitter. A driver that nominally runs at 25 Hz should show $\bar{\Delta} \approx 0.040$ s.

**Bandwidth.** `ros2 topic bw` reports the mean serialized message size and bytes per second over a window. For a topic with mean size $s$ bytes and rate $f$, the bandwidth is $B = s\,f$. For an uncompressed $1920\times1080$ `rgb8` image, $s \approx 1920 \cdot 1080 \cdot 3 = 6{,}220{,}800$ bytes (about 6.2 MB), so 30 Hz is about 187 MB/s. Subscribing to such a topic in a GUI over a network link is rarely sustainable.

**Delay.** `ros2 topic delay` measures, for messages with a `header.stamp`, the difference between receive time and stamp:

$$d_i = t_{recv,i} - t_{stamp,i}$$

It includes sensor-to-driver latency, transport, and clock offset. Between machines with unsynchronized clocks, $d_i$ may be negative or large and cannot be trusted until clocks are synchronized.

**Output** (representative)

```text
$ ros2 topic hz /scan
average rate: 24.998
  min: 0.039s max: 0.041s std dev: 0.00064s window: 26

$ ros2 topic bw /scan
8.70 KB/s from 26 messages
	Message size mean: 8.64 KB min: 8.64 KB max: 8.64 KB
```

`hz`, `bw`, and `delay` themselves subscribe to the topic, adding load. Use `--window N` to change the averaging window, and prefer them for diagnosis, not as monitoring in production.

### QoS-Aware CLI Usage

Subscription QoS can be set on `echo`, `hz`, `bw`, and `delay`, and publisher QoS on `pub`:

```bash
ros2 topic echo /scan   --qos-reliability best_effort --qos-depth 5
ros2 topic echo /map    --qos-durability transient_local --qos-reliability reliable
ros2 topic echo /tf_static --qos-durability transient_local
ros2 topic echo /scan   --qos-profile sensor_data
ros2 topic pub  -r 5 /initialpose geometry_msgs/msg/PoseWithCovarianceStamped "{...}" \
  --qos-durability transient_local
```

| Flag | Values |
| --- | --- |
| `--qos-reliability` | `reliable`, `best_effort` |
| `--qos-durability` | `volatile`, `transient_local` |
| `--qos-history` | `keep_last`, `keep_all` |
| `--qos-depth` | Integer queue depth |
| `--qos-profile` | Named profile such as `sensor_data`, `services_default`, `parameters`, `system_default` |

Recent distributions adapt the QoS of `echo`, `hz`, and `bw` to the discovered publishers automatically, but explicit flags remain necessary when there are no publishers yet or the adaptation chooses a profile that does not meet the need. Use `ros2 topic info --verbose` to see offered and requested profiles on both sides.

### Diagnostic Workflow

```mermaid
flowchart TD
    A["Symptom: data missing or wrong"] --> B{"ros2 node list shows the producer?"}
    B -- No --> B1["Check ROS_DOMAIN_ID, RMW_IMPLEMENTATION, discovery range, ros2 daemon restart, ros2 doctor"]
    B -- Yes --> C{"ros2 topic list -t shows topic with expected type?"}
    C -- No --> C1["Check namespaces and remaps: ros2 node info on producer"]
    C -- Yes --> D{"ros2 topic info -v: QoS compatible?"}
    D -- No --> D1["Match reliability and durability, set --qos-* flags or overrides"]
    D -- Yes --> E{"ros2 topic hz: expected rate and low jitter?"}
    E -- No --> E1["Producer overloaded or transport lossy: check CPU, bandwidth with topic bw"]
    E -- Yes --> F{"ros2 topic echo: content plausible?"}
    F -- No --> F1["Check frame_id, units, covariance, NaN or inf, header.stamp"]
    F -- Yes --> G{"TF available for the frame_id?"}
    G -- No --> G1["view_frames, tf2_echo, tf2_monitor, check use_sim_time consistency"]
    G -- Yes --> H["Visualize in RViz2 with correct Fixed Frame and per-display QoS"]
```

Question-to-command map:

| Question | Command |
| --- | --- |
| Is the node alive? | `ros2 node list`, `ros2 node info /name` |
| What does the node publish and subscribe? | `ros2 node info /name` |
| Is the topic's type correct? | `ros2 topic type /t`, `ros2 interface show <type>` |
| Why is no data arriving? | `ros2 topic info /t --verbose`, then QoS flags on `echo` |
| What is the actual rate and jitter? | `ros2 topic hz /t` |
| Is bandwidth excessive? | `ros2 topic bw /t` |
| How old is the data? | `ros2 topic delay /t` |
| What parameters are in effect? | `ros2 param list`, `ros2 param dump` |
| Why does a transform fail? | `tf2_echo`, `tf2_monitor`, `view_frames` |
| What is the middleware environment? | `ros2 doctor --report` |

### Scripting and Automation

CLI commands return exit codes and write structured text, so they can drive health checks and CI gates.

```bash
#!/usr/bin/env bash
# robot_healthcheck.sh : exit non-zero when expected graph elements or rates are missing
set -uo pipefail

EXPECTED_NODES=(/lidar_driver /localizer /controller)
MIN_SCAN_HZ=20

fail() { echo "FAIL: $*" >&2; exit 1; }

nodes="$(ros2 node list --no-daemon --spin-time 3 2>/dev/null)"
for n in "${EXPECTED_NODES[@]}"; do
  grep -qx "$n" <<<"$nodes" || fail "node $n not found"
done

# One message with a valid stamp must arrive within 5 seconds
timeout 5 ros2 topic echo --once /scan --field header.stamp >/dev/null 2>&1 \
|| fail "no /scan message received"

# Rate check: average rate from a short hz measurement
rate="$( (PYTHONUNBUFFERED=1 timeout 8 ros2 topic hz /scan 2>/dev/null || true) \
| awk '/average rate/ {r=$3} END {print r+0}')"
awk -v r="$rate" -v m="$MIN_SCAN_HZ" 'BEGIN {exit !(r >= m)}' \
|| fail "/scan rate ${rate} Hz below ${MIN_SCAN_HZ} Hz"

# Transform must resolve within 5 seconds
timeout 5 ros2 run tf2_ros tf2_echo map base_link 2>/dev/null | grep -q "Translation" \
|| fail "no transform map -> base_link"

echo "OK"
```

Practices for reliable scripts:

- Pass `--no-daemon` and a `--spin-time` when graph state must be fresh.
- Wrap commands that wait indefinitely (`echo`, `service call`, `tf2_echo`) in `timeout`.
- Set `PYTHONUNBUFFERED=1` when piping the output of long-running Python-based CLI tools, otherwise output appears only after the process exits.
- Treat the CLI as a diagnostic and prototyping tool, and use `rclpy` or `rclcpp` for production logic that needs typed access, deterministic behavior, and performance.

### rqt

#### Architecture

rqt is a Qt-based framework whose features are **plugins**. Each plugin is a widget that can be docked, tabbed, floated, or run standalone. A saved arrangement of plugins and their settings is a **perspective**. Plugins run inside a single rqt process, and Python plugins share an `rclpy` node provided by the framework.

```bash
rqt                                         # main window with a Plugins menu
rqt --list-plugins                          # (where available) list installed plugins
rqt -s rqt_graph                            # run one plugin standalone (also: ros2 run rqt_graph rqt_graph)
ros2 run rqt_plot rqt_plot
rqt --clear-config                          # reset saved layout and plugin settings
rqt --perspective-file my_layout.perspective
rqt --force-discover                        # rescan plugins after installing new ones
```

Option availability varies by version, so confirm with `rqt --help`. After installing an rqt plugin package, run `rqt --force-discover` once if it does not appear in the menu.

#### Plugin catalog

| Plugin | Purpose | Notes |
| --- | --- | --- |
| `rqt_graph` | Node and topic connectivity graph | Filter by node-only, active topics, or all. Hide debug nodes and topics. Group by namespace. Refresh manually |
| `rqt_plot` | Time-series plot of numeric topic fields | Enter paths such as `/odom/twist/twist/linear/x` or `/scan/ranges[0]`. Choose a plotting backend (matplotlib, pyqtgraph) where available |
| `rqt_console` | `/rosout` log viewer | Filter by severity, node, and text. Save and load logs |
| `rqt_logger_level` | Change logger levels at runtime | Requires nodes that expose logger-level control. Support depends on the node and distribution |
| `rqt_topic` | Topic monitor with type, bandwidth, and rate | Useful overview of every topic and its live rate |
| `rqt_publisher` | Publish messages with editable fields at a set rate | Convenient for sending test commands and expression-based values |
| `rqt_service_caller` | Call services from a form | Builds the request from the interface definition |
| `rqt_msg` | Browse message, service, and action definitions | GUI equivalent of `ros2 interface show` |
| `rqt_reconfigure` | Edit node parameters live | Operates through the ROS 2 parameter API, with sliders and descriptors for ranged parameters |
| `rqt_tf_tree` | Live TF tree | Shows parent-child links, broadcaster, and rates. Stale or missing branches are visible immediately |
| `rqt_image_view` | Display `sensor_msgs/Image` and compressed image topics | Select topic and transport. Subscribes with its own QoS |
| `rqt_bag` | Browse bags, view messages on a timeline | Available as a rosbag2 viewer on current distributions |
| `rqt_py_console` | Python console in the rqt process | Introspection and experiments |
| `rqt_shell` | Embedded shell | Convenience for running `ros2` commands in a docked pane |
| `rqt_top` | Per-node process resource monitor | CPU and memory per ROS node |
| `rqt_robot_monitor`, `rqt_runtime_monitor` | Diagnostics aggregator and diagnostic viewers | Display `diagnostic_msgs/DiagnosticArray` health |
| `rqt_controller_manager`, `rqt_joint_trajectory_controller` | `ros2_control` GUIs | Available when `ros2_control` GUI packages are installed |

#### Common workflows

**Graph structure with `rqt_graph`.** Open it, choose *Nodes/Topics (all)*, and uncheck *Hide: Debug*. A node with no incoming edge from the expected producer signals a remap or namespace mismatch. A topic with a publisher but no subscribers, or the reverse, signals a missing connection. Dashed or missing edges often mean QoS incompatibility, not absence of the endpoints.

**Signals with `rqt_plot`.** Add a topic path for each numeric field. Use plots to check sensor noise, controller step responses, and oscillation. Plotting high-rate topics (hundreds of hertz) consumes noticeable CPU in the GUI, so reduce the plotted window or sample rate for diagnosis.

**Logs with `rqt_console`.** Raise verbosity on a suspect node with `--log-level`, then filter by node and severity. Logs are stamped with the node's clock, so replayed data under simulated time shows simulated timestamps.

**Parameters with `rqt_reconfigure`.** Tune a controller gain while observing `rqt_plot`. Record the final values, then persist them to a YAML file, because GUI changes do not survive restarts.

**TF health with `rqt_tf_tree`.** A tree broken into separate roots means a missing broadcaster or a frame name mismatch. Frames whose rates are far below what is expected, or whose age grows, indicate stalled broadcasters.

#### Writing a custom rqt Python plugin

A plugin is an ordinary ROS 2 Python package that declares a `plugin.xml` and registers an entry point.

Package layout:

```text
rqt_battery_view/
├── package.xml
├── plugin.xml
├── setup.py
├── setup.cfg
├── resource/rqt_battery_view
└── rqt_battery_view/
    ├── __init__.py
    ├── main.py
    └── battery_plugin.py
```

`plugin.xml`:

```xml
<library path="rqt_battery_view">
  <class name="Battery View"
         type="rqt_battery_view.battery_plugin.BatteryPlugin"
         base_class_type="rqt_gui_py::Plugin">
    <description>Displays battery charge from /battery_state.</description>
    <qtgui>
      <group><label>Visualization</label></group>
      <label>Battery View</label>
      <statustip>Live battery percentage</statustip>
    </qtgui>
  </class>
</library>
```

`package.xml` (relevant parts):

```xml
<exec_depend>rqt_gui</exec_depend>
<exec_depend>rqt_gui_py</exec_depend>
<exec_depend>sensor_msgs</exec_depend>
<export>
  <build_type>ament_python</build_type>
  <rqt_gui plugin="${prefix}/plugin.xml"/>
</export>
```

`setup.py` (relevant parts):

```python
from setuptools import setup

package_name = "rqt_battery_view"

setup(
    name=package_name,
    version="0.1.0",
    packages=[package_name],
    data_files=[
        ("share/ament_index/resource_index/packages", ["resource/" + package_name]),
        ("share/" + package_name, ["package.xml", "plugin.xml"]),
    ],
    install_requires=["setuptools"],
    zip_safe=True,
    entry_points={"console_scripts": [package_name + " = " + package_name + ".main:main"]},
)
```

```ini
# setup.cfg
[develop]
script_dir=$base/lib/rqt_battery_view
[install]
install_scripts=$base/lib/rqt_battery_view
```

`main.py`:

```python
import sys
from rqt_gui.main import Main


def main():
    plugin = "rqt_battery_view.battery_plugin.BatteryPlugin"
    sys.exit(Main().main(sys.argv, standalone=plugin))
```

`battery_plugin.py`:

```python
from python_qt_binding.QtCore import Signal
from python_qt_binding.QtWidgets import QLabel, QProgressBar, QVBoxLayout, QWidget
from qt_gui.plugin import Plugin
from sensor_msgs.msg import BatteryState


class BatteryPlugin(Plugin):
    # ROS callbacks run outside the Qt GUI thread; widgets must be updated through a signal
    _percentage_changed = Signal(float)

    def __init__(self, context):
        super().__init__(context)
        self.setObjectName("BatteryPlugin")
        self._node = context.node          # rclpy node provided by rqt_gui_py

        self._widget = QWidget()
        layout = QVBoxLayout(self._widget)
        self._label = QLabel("Battery: waiting for data")
        self._bar = QProgressBar()
        self._bar.setRange(0, 100)
        layout.addWidget(self._label)
        layout.addWidget(self._bar)
        context.add_widget(self._widget)

        self._percentage_changed.connect(self._update_view)
        self._sub = self._node.create_subscription(
            BatteryState, "/battery_state", self._on_msg, 10
        )

    def _on_msg(self, msg):
        self._percentage_changed.emit(float(msg.percentage) * 100.0)   # percentage is 0..1

    def _update_view(self, percent):
        self._bar.setValue(int(percent))
        self._label.setText(f"Battery: {percent:.0f} %")

    def shutdown_plugin(self):
        self._node.destroy_subscription(self._sub)

    def save_settings(self, plugin_settings, instance_settings):
        pass

    def restore_settings(self, plugin_settings, instance_settings):
        pass
```

Build with `colcon build --packages-select rqt_battery_view`, source the workspace, and run `rqt --force-discover`. Direct widget updates from the ROS callback thread are a common cause of GUI freezes and crashes, which is why the signal is used.

#### rqt limitations

- Plugin quality varies. Some plugins depend on the specific distribution and Qt binding version.
- Plugins run in one process, so a blocked or crashing plugin can take the whole window with it.
- Heavy plotting and image plugins add load on the machine and, over a network, on the transport.
- GUI parameter and logger changes are runtime-only.

### RViz2

#### Concepts

RViz2 renders a 3D scene built from **displays**, each subscribing to a topic (or reading TF) and drawing the data in the **fixed frame**.

| Concept | Meaning |
| --- | --- |
| **Display** | A plugin that visualizes one data source (laser scan, point cloud, map, markers, TF, robot model) |
| **Fixed Frame** | Global reference frame for rendering. Pick a frame that does not move relative to the world for the data being viewed (commonly `map` or `odom`). A moving fixed frame such as `base_link` makes a moving robot appear stationary |
| **Panels** | Displays, Views, Selection, Tool Properties, Time |
| **Tools** | Interactive actions: move camera, select, measure, set initial pose, set goal, publish point |
| **Views** | Camera controllers (orbit, first-person, follower, top-down) |
| **Config** | A `.rviz` YAML file that stores displays, view, tools, and panel layout |

Every display must transform the message's `header.frame_id` into the fixed frame using TF at the message's timestamp. If the transform is not available, the display reports a status error and draws nothing.

#### Starting RViz2

```bash
rviz2                                             # default configuration
rviz2 -d ~/config/nav_debug.rviz                  # load a saved configuration
rviz2 -d nav_debug.rviz --ros-args -p use_sim_time:=true
rviz2 -f map                                      # override the fixed frame
```

From a launch file:

```python
from launch_ros.actions import Node

rviz = Node(
    package="rviz2",
    executable="rviz2",
    name="rviz2",
    arguments=["-d", rviz_config_path],
    parameters=[{"use_sim_time": use_sim_time}],
    output="screen",
)
```

Set `use_sim_time` to `true` whenever the rest of the system runs on simulated or replayed time, otherwise TF lookups fail with timestamp errors.

#### Commonly used displays

| Display | Data | Typical settings and notes |
| --- | --- | --- |
| `Grid` | Reference ground grid | Cell size and count, plane |
| `Axes` | A single frame's axes | Choose a reference frame |
| `TF` | All transforms | Show names, axes, and arrows. Toggle individual frames. Useful for checking extrinsics |
| `RobotModel` | URDF model | Description source is a topic (`/robot_description`) or a file. Requires TF for the model's links |
| `LaserScan` | `sensor_msgs/LaserScan` | Style, size, color by intensity or axis. Use `Best Effort` for typical sensor-data publishers |
| `PointCloud2` | `sensor_msgs/PointCloud2` | Style, point size, color transformer, decay time. Large clouds are costly to render |
| `Image` / `Camera` | `sensor_msgs/Image` | `Camera` overlays an image in the 3D view, which needs `camera_info` |
| `Map` | `nav_msgs/OccupancyGrid` | The map topic is typically transient-local. Set durability to match |
| `Path` | `nav_msgs/Path` | Line style, color, offset |
| `Odometry` | `nav_msgs/Odometry` | Arrow trail with keep count |
| `Pose`, `PoseArray`, `PoseWithCovariance` | Pose messages | Particle clouds appear as `PoseArray` |
| `Marker`, `MarkerArray` | `visualization_msgs` | Programmatic debug drawing |
| `InteractiveMarkers` | Interactive marker server | Drag handles in the scene |
| `Range`, `Polygon`, `PointStamped`, `WrenchStamped`, `Effort` | Specialized sensor and geometry types | Single-purpose displays |
| `Group` | Container | Organize and toggle sets of displays |

#### Tools

| Tool | Behavior |
| --- | --- |
| Move Camera | Orbit, pan, and zoom the active view |
| Select | Click or drag to select items and inspect their properties in the Selection panel |
| Focus Camera | Aim the camera at a clicked point |
| Measure | Measure distance between two points |
| 2D Pose Estimate | Publishes a `geometry_msgs/PoseWithCovarianceStamped` on `/initialpose` (topic configurable). Used to initialize localization |
| 2D Goal Pose | Publishes a `geometry_msgs/PoseStamped` on `/goal_pose` (topic configurable). Used to send navigation goals |
| Publish Point | Publishes a `geometry_msgs/PointStamped` on `/clicked_point` |
| Interact | Operates interactive markers |

The 2D pose and goal tools publish in the **fixed frame**, so the fixed frame must match what the consuming node expects (for example `map` for a localizer and navigation stack). Output topics are configurable in Tool Properties.

#### Views

| View | Use |
| --- | --- |
| Orbit | Default 3D inspection around a focal point |
| FPS | Free first-person camera |
| ThirdPersonFollower | Camera tracks a target frame, useful for a moving robot |
| TopDownOrthographic | Map-style top-down view, preferred for navigation work |
| XYOrbit | Orbit constrained to the XY plane |

#### Per-display QoS

Each display that subscribes to a topic exposes its subscription QoS under the topic property: **Reliability Policy**, **Durability Policy**, **History Policy** and **Depth**. Frequent settings:

| Data | Setting |
| --- | --- |
| Sensor streams (scan, image, point cloud) | Reliability `Best Effort`, Durability `Volatile`, small depth |
| `/map`, `/tf_static`-like latched data | Reliability `Reliable`, Durability `Transient Local` |
| Commands and state | Match the publisher, check with `ros2 topic info --verbose` |

A display with the wrong QoS draws nothing and shows no obvious error. Compare against the publisher's QoS before assuming the data is absent.

Displays that use message filters to synchronize with TF also expose a **Filter size** or queue size. If transform latency is $\tau$ seconds and the topic rate is $f$ hertz, the queue must hold at least about $f\,\tau$ messages to avoid drops while waiting for transforms. This is a sizing heuristic, and the right value should be confirmed by observing drop warnings.

#### Configuration file

RViz2 configurations are YAML. Create them in the GUI (*File → Save Config As*) rather than by hand, since the full file contains many additional fields. An abbreviated, illustrative structure:

```yaml
Panels:
  - Class: rviz_common/Displays
    Name: Displays
  - Class: rviz_common/Time
    Name: Time
Visualization Manager:
  Class: ""
  Global Options:
    Fixed Frame: odom
    Frame Rate: 30
  Displays:
    - Class: rviz_default_plugins/Grid
      Name: Grid
      Enabled: true
    - Class: rviz_default_plugins/TF
      Name: TF
      Enabled: true
    - Class: rviz_default_plugins/LaserScan
      Name: LaserScan
      Enabled: true
      Style: Points
      Size (m): 0.03
      Topic:
        Value: /scan
        Depth: 5
        Reliability Policy: Best Effort
        History Policy: Keep Last
        Durability Policy: Volatile
  Tools:
    - Class: rviz_default_plugins/MoveCamera
    - Class: rviz_default_plugins/Measure
    - Class: rviz_default_plugins/SetInitialPose
      Topic:
        Value: /initialpose
    - Class: rviz_default_plugins/SetGoal
      Topic:
        Value: /goal_pose
  Views:
    Current:
      Class: rviz_default_plugins/Orbit
      Distance: 10
```

Keep configurations under version control with the package that owns the system. Names such as `Reliability Policy` follow the GUI property names and can differ between RViz2 versions, so regenerate files from the installed version when a config stops loading cleanly.

#### Drawing debug geometry with Markers

Markers let any node draw primitives in RViz2 without writing a plugin.

```python
import rclpy
from builtin_interfaces.msg import Duration
from rclpy.node import Node
from visualization_msgs.msg import Marker


class MarkerDemo(Node):
    def __init__(self):
        super().__init__("marker_demo")
        self._pub = self.create_publisher(Marker, "debug_marker", 10)
        self._timer = self.create_timer(0.1, self._tick)

    def _tick(self):
        m = Marker()
        m.header.frame_id = "map"                       # must exist in TF
        m.header.stamp = self.get_clock().now().to_msg()
        m.ns = "goal"                                   # namespace + id identify the marker
        m.id = 0
        m.type = Marker.SPHERE
        m.action = Marker.ADD                           # ADD updates in place, DELETE removes
        m.pose.position.x = 2.0
        m.pose.position.y = 1.0
        m.pose.orientation.w = 1.0                      # all-zero quaternion is invalid
        m.scale.x = m.scale.y = m.scale.z = 0.3         # zero scale is invisible
        m.color.r = 1.0
        m.color.a = 1.0                                 # zero alpha is invisible
        m.lifetime = Duration(sec=1)                    # auto-expire if the node stops publishing
        self._pub.publish(m)


def main():
    rclpy.init()
    rclpy.spin(MarkerDemo())


if __name__ == "__main__":
    main()
```

Add a `Marker` display in RViz2 and set its topic to `/debug_marker`. Use `MarkerArray` to send many markers in one message. Markers with the same namespace and ID replace each other. Without a `lifetime`, they persist until deleted, even after the publisher exits.

#### Performance

- Reduce point cloud load: downsample upstream with a voxel filter, lower the display's decay time, use `Points` or `Flat Squares` over `Spheres`, and limit point size.
- Lower the frame rate in Global Options for large scenes.
- Hide displays you are not using. Disabled displays unsubscribe.
- Avoid subscribing to raw image topics over wireless links. Use compressed transports.
- On machines without a hardware OpenGL driver, rendering can be very slow. Software rendering (`LIBGL_ALWAYS_SOFTWARE=1`) works but at low frame rates.
- Under Wayland compositors, some systems need `QT_QPA_PLATFORM=xcb` to avoid rendering or input problems. [Inference] This is a configuration-specific workaround and not required on every system.

#### RViz2 troubleshooting

| Status or symptom | Likely cause | Remedy |
| --- | --- | --- |
| Fixed frame "does not exist" | No transform publishes the chosen frame yet | Select a frame present in TF. Start the TF source. Check `view_frames` |
| Display shows "Transform [sender=...] ... could not transform" | Missing, stale, or wrong-time TF between the message frame and the fixed frame | Check `tf2_echo`, the clock (`use_sim_time`), and frame names |
| Message dropped because the timestamp is earlier than all data in the transform cache | Message stamp older than TF buffer, or clock mismatch with replayed data | Align time bases, use `--clock` with replay, raise filter size |
| Queue full or messages discarded by a display | Transform latency is high compared to message rate | Raise the display's filter size. Fix the TF latency |
| Display enabled but empty | QoS incompatibility, wrong topic, or no data | `ros2 topic info -v`, set display QoS, `ros2 topic hz` |
| RobotModel is white or has no model | Missing `/robot_description`, no TF for links, or missing mesh packages | Check description topic and durability, `joint_states`, mesh paths |
| Map does not appear | Durability mismatch on the latched map topic | Set durability `Transient Local` and reliability `Reliable` |
| Markers invisible | Zero alpha, zero scale, invalid orientation, wrong frame | Set `color.a`, scale, `orientation.w = 1`, a valid `frame_id` |
| Robot appears stationary while moving | Fixed frame set to a frame that moves with the robot | Use `odom` or `map` as the fixed frame |
| 2D Goal Pose has no effect | Fixed frame or tool topic differs from what the consumer expects | Match fixed frame and topic names, check subscribers with `ros2 topic info` |
| Black screen or crash at startup | OpenGL driver or Qt platform issues | Update drivers, try software rendering or `QT_QPA_PLATFORM=xcb` |
| Very low frame rate | Large point clouds, software rendering, remote X forwarding | Downsample, enable hardware rendering, run locally |

### Remote and Headless Use

| Scenario | Approach |
| --- | --- |
| CLI on a remote robot | SSH to the robot, source the environment, and use the same `ROS_DOMAIN_ID` and RMW |
| GUI on a development machine against a robot's graph | Same domain, same subnet or a configured discovery path (static peers or discovery server), multicast or unicast discovery permitting, and synchronized clocks |
| GUI from a container | Pass `DISPLAY`, mount `/tmp/.X11-unix`, and use the host GPU device for rendering (for example `/dev/dri` or the vendor container runtime). Use host networking for DDS multicast |
| Automated screenshots in CI | A virtual X server (for example `xvfb-run`) with software rendering, and a saved `.rviz` config |
| Wide-area or lossy networks | Prefer `ros2 topic` on the robot with selected fields over streaming large topics to a remote GUI |

Verify network visibility between machines with `ros2 multicast`, `ros2 doctor --report`, and `ros2 node list --no-daemon`. Firewalls that block UDP multicast or the middleware's port ranges produce an empty graph on the remote side.

### Common Problems

| Symptom | Likely cause | Fix |
| --- | --- | --- |
| `ros2 node list` is empty although nodes run | Different `ROS_DOMAIN_ID`, localhost-only discovery, or stale daemon | Match environment, `ros2 daemon stop`, retry with `--no-daemon` |
| Nodes visible, topic echo shows nothing | QoS incompatibility | `ros2 topic info -v`, set `--qos-*` flags |
| `The message type '...' is invalid` | Workspace not sourced, or type package missing | Source the overlay. Check `ros2 interface list` |
| CLI is slow on first call | Daemon starting and discovery warming up | Wait, or keep the daemon running |
| `ros2 topic pub --once` had no effect | Published before the subscriber connected | Use `-r`, add a delay, or wait for matching subscriptions |
| `ros2 param set` is rejected | Read-only parameter, wrong type, or callback rejection | `ros2 param describe`, set the correct type |
| rqt plugin missing from the menu | New package not discovered | `rqt --force-discover`, re-source the environment |
| rqt GUI freezes | Heavy topic, or plugin updating widgets from a non-GUI thread | Reduce the data, update widgets only through Qt signals |
| Everything works locally, not across machines | Discovery blocked, different RMW, or clock skew | `ros2 multicast`, match RMW, synchronize time |
| Timestamps appear in the past | Replayed or simulated data with wall-clock consumers | Use `use_sim_time:=true` with a single `/clock` publisher |

### Best Practices

- Verify data **from the bottom up**: node, topic, type, QoS, rate, content, TF, then visualization.
- Start with `ros2 topic info --verbose` before suspecting a driver, since many "no data" cases are QoS mismatches.
- Keep one saved RViz2 config per subsystem (perception, localization, navigation) in version control, and load it with `-d`.
- Use explicit `--qos-*` flags in debug commands, and note the QoS used when reporting a problem.
- Name nodes, namespaces, and frames consistently so graph tools and TF trees remain readable.
- Treat GUI parameter changes as experiments, and record final values in YAML.
- Run heavy GUIs off the robot, subscribe to compressed or downsampled topics, and disable displays you do not need.
- Capture a bag when a problem is intermittent, then diagnose with the CLI, rqt, and RViz2 on the replayed data (with simulated time and a single `/clock` source).
- Use `ros2 doctor --report` output when comparing environments or filing issues.

### Limitations

- Introspection tools see only what discovery exposes. Hidden nodes and topics, restricted discovery, and security enclaves can hide parts of the graph.
- CLI measurement commands are themselves subscribers and alter system load. Their numbers describe what the tool received, which can differ from what other subscribers experience.
- `ros2 topic hz` and `bw` use finite windows, so short-lived bursts and drops may not show up.
- rqt and RViz2 plugin availability and options depend on the distribution, Qt version, and installed packages.
- RViz2 is a visualization tool, not a ground truth. It shows what the data and TF say, and a correct-looking scene can still hide unit, covariance, or timing errors that only numeric inspection reveals.
- Large-scale or long-duration analysis is better served by recorded bags and offline tools than by live GUIs.

**Conclusion**

The `ros2` command line, rqt, and RViz2 divide the debugging problem into complementary levels. The CLI gives exact, scriptable answers about graph structure, types, QoS, rates, parameters, and transforms. rqt provides live plots, logs, graph views, and parameter editors as dockable plugins that can be extended with custom Python widgets. RViz2 shows whether data is spatially and temporally consistent through its fixed-frame, TF-based rendering. Effective use follows a fixed order: confirm the graph and QoS, check rate and content, verify time and transforms, and only then visualize. Understanding that every tool is a normal graph participant explains most failure modes, including mismatched domains, QoS incompatibility, mixed time bases, and missing transforms.

**Related Topics**

- ROS 2 Quality of Service policies, compatibility, and the QoS overrides used by recording and replay tools
- TF2 internals: buffering, extrapolation, static versus dynamic transforms, and frame naming (REP-105)
- ROS 2 launch system and composable nodes for reproducible tool startup
- Lifecycle (managed) nodes and diagnostic aggregation
- Logging, rosout, and structured log analysis
- Recording and replay with rosbag2 and bag-based regression testing
- Writing RViz2 display and tool plugins in C++
- Foxglove, PlotJuggler, and web-based visualization alternatives
- DDS discovery configuration: discovery server, static peers, and multi-machine networking
- Tracing and performance analysis with `ros2_tracing`