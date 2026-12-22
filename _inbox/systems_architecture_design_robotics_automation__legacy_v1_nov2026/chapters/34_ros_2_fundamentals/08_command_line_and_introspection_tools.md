## Command Line and Introspection Tools


### Overview

A running ROS 2 system is a distributed graph of nodes exchanging topics, services, and actions, configured by parameters and positioned by a transform tree. Because this graph is assembled at runtime, developers need tools that let them **observe** it (what exists, who talks to whom, at what rate), **interact** with it (publish a test message, call a service, change a parameter), and **record** it (capture data for replay and analysis).

ROS 2 provides these capabilities through a single umbrella command, `ros2`, which dispatches to **verbs** (subcommands) supplied by plugin packages. Complementary graphical tools (`rqt`, `rviz2`) and tracing and diagnostics tools extend this.

**Key Points**

- The `ros2` command is extensible: each verb (`node`, `topic`, `service`, `action`, `param`, `bag`, `doctor`, ...) is a separate package that registers an entry point.
- Most introspection commands rely on **discovery**, so they only see entities reachable under the same `ROS_DOMAIN_ID`, network configuration, and RMW settings.
- The command-line tools are themselves ROS 2 nodes (often hidden, with names beginning with `_ros2cli_`), which means they are subject to QoS compatibility rules.
- Output formats and available flags vary by distribution (Humble, Iron, Jazzy, Rolling). Run `ros2 <verb> --help` on the installed release.

### Architecture of the Tooling

```mermaid
flowchart TD
    U["User shell: ros2 verb ..."] --> CLI["ros2cli (entry point + plugin loader)"]
    CLI --> V1["ros2node"]
    CLI --> V2["ros2topic"]
    CLI --> V3["ros2service / ros2action"]
    CLI --> V4["ros2param"]
    CLI --> V5["ros2bag"]
    CLI --> V6["ros2doctor / ros2multicast"]
    V1 --> D["ros2cli daemon (cached graph discovery)"]
    V2 --> D
    V3 --> D
    D --> RMW["RMW implementation (DDS discovery)"]
    RMW --> G["Running ROS 2 graph"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" font-family="sans-serif" font-size="12">
<title>Introspection Tool Map (svg_diagram)</title>
<rect x="0" y="0" width="720" height="340" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-weight="bold" font-size="14">Introspection Tool Map (svg_diagram)</text>
<rect x="270" y="130" width="180" height="70" rx="10" fill="#dbeafe" stroke="#1d4ed8" />
<text x="360" y="158" text-anchor="middle" font-weight="bold">Running ROS 2 graph</text>
<text x="360" y="176" text-anchor="middle" font-size="10">nodes, topics, services,</text>
<text x="360" y="190" text-anchor="middle" font-size="10">actions, parameters, tf</text>
<rect x="30" y="50" width="180" height="55" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="120" y="73" text-anchor="middle" font-weight="bold">Observe</text>
<text x="120" y="90" text-anchor="middle" font-size="10">node/topic list, info, echo, hz, bw</text>
<rect x="510" y="50" width="180" height="55" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="600" y="73" text-anchor="middle" font-weight="bold">Interact</text>
<text x="600" y="90" text-anchor="middle" font-size="10">topic pub, service call, param set</text>
<rect x="30" y="235" width="180" height="55" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="120" y="258" text-anchor="middle" font-weight="bold">Record / Replay</text>
<text x="120" y="275" text-anchor="middle" font-size="10">ros2 bag record, play, info</text>
<rect x="510" y="235" width="180" height="55" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="600" y="258" text-anchor="middle" font-weight="bold">Diagnose / Visualize</text>
<text x="600" y="275" text-anchor="middle" font-size="10">doctor, rqt_graph, rviz2, tracing</text>
<line x1="210" y1="90" x2="290" y2="135" stroke="#374151" stroke-width="1.5" marker-end="url(#cliarrow)" />
<line x1="510" y1="90" x2="430" y2="135" stroke="#374151" stroke-width="1.5" marker-end="url(#cliarrow)" />
<line x1="210" y1="250" x2="290" y2="195" stroke="#374151" stroke-width="1.5" marker-end="url(#cliarrow)" />
<line x1="510" y1="250" x2="430" y2="195" stroke="#374151" stroke-width="1.5" marker-end="url(#cliarrow)" />
</svg>

### Setup, Help, and Discovery Behavior

#### Environment

```bash
source /opt/ros/<distro>/setup.bash
source ~/ros2_ws/install/setup.bash     # overlay, if any

printenv | grep -E 'ROS|RMW'
# ROS_DISTRO, ROS_DOMAIN_ID, ROS_LOCALHOST_ONLY (or ROS_AUTOMATIC_DISCOVERY_RANGE), RMW_IMPLEMENTATION
```

| Variable | Effect on tools |
| --- | --- |
| `ROS_DOMAIN_ID` | Partitions the network; tools only see nodes in the same domain (0 to 101 are the commonly safe range) |
| `ROS_LOCALHOST_ONLY` / `ROS_AUTOMATIC_DISCOVERY_RANGE` | Restricts discovery to the local machine (variable name depends on distribution) |
| `RMW_IMPLEMENTATION` | Selects the middleware (for example `rmw_fastrtps_cpp`, `rmw_cyclonedds_cpp`) |
| `ROS_NAMESPACE` | Default namespace for nodes started from the shell |
| `RCUTILS_COLORIZED_OUTPUT`, `RCUTILS_CONSOLE_OUTPUT_FORMAT` | Log formatting |

#### Getting Help

```bash
ros2 --help
ros2 topic --help
ros2 topic echo --help
ros2 <verb> <subverb> -h
```

#### The Daemon

The first introspection command starts a background **ros2cli daemon** that caches graph discovery, so later commands return faster.

```bash
ros2 daemon status
ros2 daemon start
ros2 daemon stop

# Bypass the daemon and query the graph directly
ros2 node list --no-daemon
ros2 topic list --no-daemon
```

A stale daemon (for example one started with a different `ROS_DOMAIN_ID` or RMW) can show outdated or missing entities. Stopping it with `ros2 daemon stop` and retrying is a standard first diagnostic. Use `--spin-time` to extend the discovery window when the daemon is bypassed.

### Nodes

```bash
ros2 node list                         # all node names (fully qualified)
ros2 node list --all                   # include hidden nodes (leading underscore)
ros2 node info /velocity_controller    # publishers, subscribers, services, actions
```

**Output** (illustrative; formatting varies by distribution)



```
$ ros2 node info /velocity_controller
/velocity_controller
  Subscribers:
    /cmd_vel_raw: geometry_msgs/msg/Twist
    /parameter_events: rcl_interfaces/msg/ParameterEvent
  Publishers:
    /cmd_vel: geometry_msgs/msg/Twist
    /rosout: rcl_interfaces/msg/Log
  Service Servers:
    /velocity_controller/get_parameters: rcl_interfaces/srv/GetParameters
    /velocity_controller/set_parameters: rcl_interfaces/srv/SetParameters
  Service Clients:

  Action Servers:

  Action Clients:
```

**Key Points**

- `node info` is the quickest way to confirm that a node has the **expected topic names and types** after remapping.
- Duplicate node names appear as repeated entries and produce a warning. Two nodes with the same fully qualified name can cause ambiguous parameter and service behavior.

### Topics

#### Listing and Inspecting

```bash
ros2 topic list                  # names only
ros2 topic list -t               # names with types
ros2 topic list --include-hidden-topics
ros2 topic info /cmd_vel         # type and endpoint counts
ros2 topic info /cmd_vel --verbose   # per-endpoint QoS, node, GID
ros2 topic type /cmd_vel
ros2 topic find geometry_msgs/msg/Twist    # topics of a given type
```

**Output** (illustrative)



```
$ ros2 topic info /cmd_vel --verbose
Type: geometry_msgs/msg/Twist

Publisher count: 1

Node name: velocity_controller
Node namespace: /
Topic type: geometry_msgs/msg/Twist
Endpoint type: PUBLISHER
QoS profile:
  Reliability: RELIABLE
  History (Depth): UNKNOWN
  Durability: VOLATILE
  ...

Subscription count: 1
...
```

`--verbose` is the primary tool for diagnosing **QoS incompatibility**, where a publisher and subscriber exist but no data flows.

#### Echoing Data

```bash
ros2 topic echo /odom
ros2 topic echo /odom --once
ros2 topic echo /odom --field pose.pose.position
ros2 topic echo /scan --no-arr              # suppress large arrays
ros2 topic echo /image_raw --truncate-length 20
ros2 topic echo /tf_static --qos-durability transient_local --qos-reliability reliable
ros2 topic echo /chatter --qos-profile sensor_data
```

| Option | Purpose |
| --- | --- |
| `--once` | Print one message and exit |
| `--field a.b.c` | Print only a nested field |
| `--no-arr`, `--no-str` | Elide arrays or strings |
| `--csv` | Comma-separated output for easy parsing |
| `--full-length` / `--truncate-length N` | Control truncation of long sequences |
| `--qos-*` | Match the publisher's QoS so the echo subscriber can connect |
| `--filter "EXPR"` | Print only messages for which a Python expression evaluates to true (for example `--filter "m.data > 5"`) |

#### Measuring Rate, Bandwidth, and Delay

```bash
ros2 topic hz /scan                    # publication rate statistics
ros2 topic hz /scan --window 200       # sliding window size
ros2 topic bw /image_raw               # bandwidth
ros2 topic delay /scan                 # header.stamp vs receive time (needs a Header)
```

**Output** (illustrative)



```
$ ros2 topic hz /scan
average rate: 10.012
  min: 0.098s max: 0.103s std dev: 0.00123s window: 11
```

The statistics from `hz` reveal both the mean period and its jitter. For a nominal rate $f$, the expected period is $T = 1/f$ (for example $T = 0.1$ s at 10 Hz), and the standard deviation reflects scheduling and transport jitter. `ros2 topic delay` approximates end-to-end latency as $t_{\text{receive}} - t_{\text{header.stamp}}$, which is only meaningful if the clocks of publisher and subscriber are synchronized.

#### Publishing

```bash
# One message
ros2 topic pub --once /cmd_vel geometry_msgs/msg/Twist \
  "{linear: {x: 0.2, y: 0.0, z: 0.0}, angular: {x: 0.0, y: 0.0, z: 0.5}}"

# Repeated at 10 Hz
ros2 topic pub --rate 10 /cmd_vel geometry_msgs/msg/Twist "{linear: {x: 0.1}}"

# Fixed number of messages, with QoS
ros2 topic pub -t 5 --qos-reliability reliable /chatter std_msgs/msg/String "{data: 'hello'}"

# Auto-fill header stamp with current time
ros2 topic pub --once /pose geometry_msgs/msg/PoseStamped \
  "{header: {stamp: now, frame_id: map}, pose: {position: {x: 1.0}}}"
```

**Key Points**

- The message body is a **YAML** string. Unspecified fields take default values (zeros, empty strings), which can include an invalid zero quaternion.
- `stamp: now` (and `auto` in some forms) fills in the current time in `std_msgs/Header` fields.
- Publishing to a motor command topic on real hardware is a **safety-relevant action**. Use `--once` or a bounded rate, and have an emergency stop ready.
- `ros2 topic pub` has no memory of subscribers, so a one-shot publish can be lost if no subscriber has discovered it yet. A short delay or a repeated rate avoids this.

#### Remapping from the Command Line

```bash
ros2 run my_robot_control velocity_controller --ros-args \
  -r cmd_vel:=/robot1/cmd_vel \
  -r __node:=vel_ctrl \
  -r __ns:=/robot1
```

### Services

```bash
ros2 service list
ros2 service list -t
ros2 service type /set_mode
ros2 service find std_srvs/srv/Empty
ros2 service call /set_mode my_robot_interfaces/srv/SetMode "{mode: 2}"
ros2 service call /trigger std_srvs/srv/Trigger          # empty request
ros2 service call /reset std_srvs/srv/Empty --rate 1     # repeat once per second
```

**Output**



```
$ ros2 service call /set_mode my_robot_interfaces/srv/SetMode "{mode: 2}"
requester: making request: my_robot_interfaces.srv.SetMode_Request(mode=2)

response:
my_robot_interfaces.srv.SetMode_Response(success=True, message='Mode accepted')
```

If the service type is omitted on newer distributions, `ros2 service call` can sometimes infer it. [Unverified: depends on distribution.]

Newer distributions add `ros2 service echo` for observing request and response traffic, which requires service introspection to be enabled on the node. [Unverified: availability and enabling mechanism depend on the distribution.]

### Actions

```bash
ros2 action list
ros2 action list -t
ros2 action info /pick_place              # servers and clients
ros2 action type /pick_place
ros2 action send_goal /pick_place my_robot_interfaces/action/PickPlace \
  "{pick_pose: {header: {frame_id: base_link}, pose: {position: {x: 0.4}}}}" --feedback
```

`--feedback` prints feedback messages while the goal runs, and the final result is printed at completion. Pressing Ctrl+C during `send_goal` sends a cancellation request on newer releases. Under the hood, an action uses services (`_action/send_goal`, `_action/get_result`, `_action/cancel_goal`) and topics (`_action/feedback`, `_action/status`), visible with `--include-hidden-topics` and `ros2 service list --include-hidden-services`.

### Parameters

```bash
ros2 param list                                  # all nodes
ros2 param list /velocity_controller
ros2 param get /velocity_controller max_velocity
ros2 param set /velocity_controller max_velocity 2.0
ros2 param describe /velocity_controller max_velocity
ros2 param dump /velocity_controller --output-dir ./config
ros2 param load /velocity_controller ./config/velocity_controller.yaml
ros2 param delete /velocity_controller some_param
```

| Task | Command |
| --- | --- |
| See which nodes have a parameter | `ros2 param list` |
| Verify type and range constraints | `ros2 param describe` |
| Snapshot a live configuration | `ros2 param dump` |
| Restore a configuration | `ros2 param load` |

`ros2 param set` parses its value argument as YAML, so a string that looks numeric needs quoting. A set that violates a descriptor or a node's validation callback is rejected with the node's reason.

### Interfaces

```bash
ros2 interface list
ros2 interface list -m                 # messages only (also -s, -a)
ros2 interface packages
ros2 interface package geometry_msgs
ros2 interface show geometry_msgs/msg/Twist
ros2 interface proto geometry_msgs/msg/Twist       # a pre-filled YAML skeleton
```

**Output**



```
$ ros2 interface proto geometry_msgs/msg/Twist
"linear:
  x: 0.0
  y: 0.0
  z: 0.0
angular:
  x: 0.0
  y: 0.0
  z: 0.0
"
```

`ros2 interface proto` produces a ready-to-edit YAML body for `ros2 topic pub`, `ros2 service call`, and `ros2 action send_goal`.

### Packages and Executables

```bash
ros2 pkg list
ros2 pkg executables my_robot_control
ros2 pkg prefix my_robot_control
ros2 pkg xml my_robot_control              # print package.xml
ros2 run my_robot_control velocity_controller
ros2 run my_robot_control velocity_controller --ros-args --log-level debug
ros2 run --prefix 'gdb -ex run --args' my_robot_control velocity_controller
ros2 launch my_robot_bringup system.launch.py --show-args
```

### Lifecycle and Components

```bash
ros2 lifecycle nodes                         # list managed nodes
ros2 lifecycle get /driver                   # current state
ros2 lifecycle list /driver                  # available transitions
ros2 lifecycle set /driver configure         # trigger a transition
ros2 lifecycle set /driver activate

ros2 component types
ros2 component list
ros2 component load /ComponentManager my_robot_perception my_robot_perception::ImageFilter
ros2 component unload /ComponentManager 1
```

### Logging and Diagnostics

#### Log Output and Levels

Logs are written to the console (`stderr`) and published on `/rosout` (`rcl_interfaces/msg/Log`). File logs are written under `~/.ros/log` (or `ROS_LOG_DIR`).

```bash
ros2 topic echo /rosout
ros2 run my_pkg my_node --ros-args --log-level warn
ros2 run my_pkg my_node --ros-args --log-level my_node:=debug
ros2 run my_pkg my_node --ros-args --log-level rcl:=error
```

| Level | Typical use |
| --- | --- |
| `DEBUG` | Detailed tracing during development |
| `INFO` | Normal operation milestones |
| `WARN` | Unexpected but recoverable conditions |
| `ERROR` | Failures of a function |
| `FATAL` | Unrecoverable failures |

Loggers can also be changed at runtime through a node's `~/set_logger_levels` service on newer distributions. [Unverified: availability varies by distribution.]

#### `ros2 doctor`

```bash
ros2 doctor                    # run all checks (alias: ros2 wtf)
ros2 doctor --report           # detailed system report
ros2 doctor --include-warnings
```

The doctor checks the platform, the ROS distribution status, the RMW configuration, network settings, and package versions. Use the report when filing bug reports or comparing two machines.

#### Network and Multicast Checks

```bash
ros2 multicast receive           # on machine A
ros2 multicast send              # on machine B
```

If `send` and `receive` do not communicate, DDS multicast discovery will also fail. Firewalls, VPNs, and Wi-Fi access points that block multicast are common causes. Alternatives include unicast discovery configuration or the Fast DDS discovery server.

### Recording and Replay with `ros2 bag`

```bash
# Record
ros2 bag record -a                                  # all topics
ros2 bag record /scan /odom /tf /tf_static
ros2 bag record -o run_01 --max-bag-duration 600 --compression-mode file --compression-format zstd /scan /odom

# Inspect
ros2 bag info run_01

# Replay
ros2 bag play run_01
ros2 bag play run_01 --rate 0.5 --loop
ros2 bag play run_01 --clock --topics /scan /odom
ros2 bag play run_01 --start-offset 30

# Utilities
ros2 bag convert -i run_01 -o convert_options.yaml     # reindex / change storage
ros2 bag reindex run_01
```

**Output** (illustrative)



```
$ ros2 bag info run_01
Files:             run_01_0.mcap
Bag size:          48.2 MiB
Storage id:        mcap
Duration:          62.4s
Messages:          6840
Topic information: Topic: /scan | Type: sensor_msgs/msg/LaserScan | Count: 624 | Serialization Format: cdr
                   Topic: /odom | Type: nav_msgs/msg/Odometry | Count: 3120 | Serialization Format: cdr
```

**Key Points**

- Record `/tf_static` along with `/tf`, or replayed data will lack fixed transforms. For `/tf_static`, replay must preserve **transient-local** durability. Recent `rosbag2` versions record the offered QoS profiles to handle this.
- When replaying with `--clock`, run every consuming node with `use_sim_time:=true`.
- Storage plugins (`sqlite3` and `mcap`) and the default depend on the distribution. MCAP is the default in newer releases. [Unverified: check the default for the installed distribution.]
- A bag stores messages by topic and timestamp. Replay reproduces the **timing** of the recording, not the state of nodes.
- Recording high-bandwidth topics (images, point clouds) can saturate disk or network, so use compression, selective topic lists, and a fast storage device.

### Transform Tools (TF2)

```bash
ros2 run tf2_ros tf2_echo map base_link         # live transform
ros2 run tf2_tools view_frames                   # writes frames_<timestamp>.pdf
ros2 run tf2_ros tf2_monitor                     # delay and rate per frame
ros2 topic echo /tf_static --qos-durability transient_local --qos-reliability reliable
```

`view_frames` and `tf2_echo` are usually the first tools to use when a transform lookup fails, because they show the actual tree, the publisher of each edge, and its update rate.

### Graphical Tools

| Tool | Purpose | Launch |
| --- | --- | --- |
| `rqt_graph` | Visualize nodes and topic connections | `ros2 run rqt_graph rqt_graph` |
| `rqt` | Plugin-based GUI (console, topic monitor, plot, publisher, service caller) | `rqt` |
| `rqt_console` | Filterable log viewer | `ros2 run rqt_console rqt_console` |
| `rqt_plot` / PlotJuggler | Time-series plotting of numeric fields | `ros2 run rqt_plot rqt_plot` |
| `rqt_reconfigure` | Edit live parameters through a GUI | `ros2 run rqt_reconfigure rqt_reconfigure` |
| `rviz2` | 3D visualization of TF, sensor data, markers, maps | `ros2 run rviz2 rviz2` |
| `Foxglove` | Visualization and bag exploration with a bridge (third-party) | via `foxglove_bridge` |

`rqt_graph` can omit **dead sinks** and hidden nodes by default and may show stale entities, so refresh and adjust the filter options when a connection is expected but missing.

### Tracing and Performance Introspection

`ros2_tracing` and **LTTng** (Linux Trace Toolkit next generation) provide low-overhead tracing of ROS 2 internals (publish, take, callback start and end, executor activity).

```bash
sudo apt install ros-<distro>-ros2trace ros-<distro>-tracetools-analysis   # package names may vary
ros2 trace -s my_session -l           # start session and list events
# run the system, then stop tracing with Ctrl+C
```

Trace results can be analyzed with `tracetools_analysis` or visualized with Trace Compass. For a first-order view of a node's CPU use, standard Linux tools (`top`, `htop`, `perf`, `pidstat`) are often sufficient:

```bash
top -H -p $(pgrep -f velocity_controller)      # per-thread CPU
```

For end-to-end latency in a pipeline of $n$ stages, the total is the sum of stage latencies and queueing delays:

$$L_{\text{total}} = \sum_{i=1}^{n} \left( L_{\text{proc},i} + L_{\text{queue},i} + L_{\text{transport},i} \right)$$

`ros2 topic delay` measures an aggregate, whereas tracing can attribute each term separately.

### Systematic Troubleshooting Workflows

#### "My node does not receive messages"

```mermaid
flowchart TD
    A["Subscriber receives nothing"] --> B{"ros2 topic list shows the topic?"}
    B -- No --> B1["Check node running, namespace, remapping, ROS_DOMAIN_ID, daemon"]
    B -- Yes --> C{"ros2 topic info -v: publisher and subscriber both present?"}
    C -- No --> C1["Fix name or type mismatch; check node info"]
    C -- Yes --> D{"QoS compatible? (reliability, durability)"}
    D -- No --> D1["Align QoS; echo with matching --qos flags"]
    D -- Yes --> E{"ros2 topic echo shows data?"}
    E -- No --> E1["Publisher not publishing: check its logs, parameters, lifecycle state"]
    E -- Yes --> F{"ros2 topic hz as expected?"}
    F -- No --> F1["Check CPU, network, executor, publisher timer"]
    F -- Yes --> G["Check subscriber code: callback groups, executor spinning, filters (message_filters, TF)"]
```

#### Checklist by Symptom

| Symptom | First commands | Likely cause |
| --- | --- | --- |
| Node missing from `node list` | `ros2 daemon stop`, `ros2 node list --no-daemon`, `printenv ROS_DOMAIN_ID` | Stale daemon, different domain, discovery range, node crashed |
| Topic exists but no data | `ros2 topic info -v`, `ros2 topic echo --qos-*` | QoS incompatibility, wrong topic name or namespace |
| Data arrives slowly or irregularly | `ros2 topic hz`, `ros2 topic bw`, `top` | Executor starvation, network congestion, large messages |
| Service call hangs | `ros2 service list`, `ros2 service type`, `ros2 node info` | Server not running, name or type mismatch, server blocked in a callback |
| Parameter set rejected | `ros2 param describe` | Type mismatch, range violation, read-only parameter, callback rejection |
| TF lookup fails | `view_frames`, `tf2_echo`, `tf2_monitor` | Missing frame, disconnected tree, `use_sim_time` mismatch |
| Works locally, not across machines | `ros2 multicast`, `ros2 doctor`, check firewall and RMW | Multicast blocked, different RMW, clock skew |
| Replay shows nothing | `ros2 bag info`, `ros2 topic list`, `--clock` | Missing `/clock` handling, QoS mismatch, nodes not using sim time |

### Scripting and Automation

Command-line tools are convenient in shell scripts and CI, with a few cautions.

```bash
# Wait until a node appears (poll with a timeout)
for i in $(seq 1 30); do
  ros2 node list | grep -q "^/velocity_controller$" && break
  sleep 1
done

# Capture a single value
ros2 topic echo /battery --once --field percentage

# Check a service exists before calling it
ros2 service list | grep -q "^/set_mode$" && \
  ros2 service call /set_mode my_robot_interfaces/srv/SetMode "{mode: 0}"

# Machine-readable output
ros2 topic echo /odom --csv --once
ros2 param dump /velocity_controller          # YAML to stdout
```

**Guidelines**

- Prefer **programmatic clients** (`rclpy`, `rclcpp`) for logic in production systems. Shell wrappers incur process start-up cost and are timing-sensitive.
- Use `--once`, `--timeout`, or `timeout 5 ros2 ...` to avoid hanging scripts. [Inference: `timeout` is a coreutils command, not a ROS tool, and is a common pattern for bounding commands.]
- Add `--no-daemon` in CI containers where a background daemon is undesirable.
- Output formats are not guaranteed stable across releases, so parse defensively or use the Python API.

### Security and Safety Considerations

- Any participant on the ROS graph can typically publish, call services, and set parameters. Introspection tools exercise this capability, so use them carefully on live robots.
- Use SROS 2 (DDS security with enclaves, keys, and permissions) in deployed systems to restrict who may publish, subscribe, or modify parameters. The command-line tools then need a suitable enclave and security environment variables (`ROS_SECURITY_ENABLE`, `ROS_SECURITY_STRATEGY`, `ROS_SECURITY_KEYSTORE`) to join the graph.
- Never publish velocity commands from the shell to real hardware without a bounded rate, a tested emergency stop, and awareness of any watchdog or command-timeout behavior.
- Recorded bags may contain sensitive data (camera images, locations). Treat them according to the data policy of the deployment.

### Quick Reference

| Goal | Command |
| --- | --- |
| List nodes / info | `ros2 node list` / `ros2 node info <node>` |
| List topics with types | `ros2 topic list -t` |
| Inspect QoS | `ros2 topic info <topic> --verbose` |
| Watch data | `ros2 topic echo <topic>` |
| Rate / bandwidth | `ros2 topic hz <topic>` / `ros2 topic bw <topic>` |
| Publish test data | `ros2 topic pub --once <topic> <type> "<yaml>"` |
| Call a service | `ros2 service call <srv> <type> "<yaml>"` |
| Send an action goal | `ros2 action send_goal <action> <type> "<yaml>" --feedback` |
| Read / set parameter | `ros2 param get` / `ros2 param set` |
| Show an interface | `ros2 interface show <type>` |
| Record / replay | `ros2 bag record` / `ros2 bag play` |
| TF tree | `ros2 run tf2_tools view_frames` |
| Health check | `ros2 doctor --report` |
| Reset discovery cache | `ros2 daemon stop` |

### Common Pitfalls

- **Stale daemon:** `ros2 node list` or `topic list` shows outdated results. Stop the daemon or use `--no-daemon`.
- **Different `ROS_DOMAIN_ID` or discovery settings in each terminal:** the tools see an empty or partial graph. Print the variables in each shell.
- **QoS mismatch with `echo`:** the echo subscriber's default QoS can be incompatible with a best-effort or transient-local publisher. Use `--qos-reliability` and `--qos-durability` (or `--qos-profile`) to match.
- **Forgetting to source:** `ros2` verbs, custom message types, and executables of your workspace are not found until the setup script is sourced.
- **Wrong message type string:** types need the full `package/kind/Name` form (`geometry_msgs/msg/Twist`).
- **YAML quoting errors:** shells consume quotes and braces. Wrap the YAML in double quotes and use single quotes inside, or write YAML to a file and pass it with shell substitution.
- **Zero quaternion in `topic pub`:** an omitted orientation is $(0,0,0,0)$. Provide `w: 1.0` for identity.
- **One-shot publish lost:** discovery takes time, so a single `--once` publication can be missed by a subscriber that has not yet matched. Use a rate or wait for subscribers.
- **Hidden entities:** nodes, topics, and services beginning with `_` are hidden by default. Use `--all` or `--include-hidden-*` flags.
- **Bag replay without `--clock`:** nodes using `use_sim_time` receive no time. Replay with `--clock` and set the parameter consistently.
- **Missing `/tf_static` in bags:** transforms for fixed frames are absent during replay.
- **Large echo output freezing a terminal:** use `--no-arr`, `--field`, `--truncate-length`, or `--once`.
- **Assuming consistent output across releases:** flags, formats, and defaults change. Check `--help` and the release notes of the installed distribution.

**Conclusion**

The `ros2` command line and its companion tools give direct visibility into every layer of a ROS 2 system: the node and topic graph, interface definitions, QoS settings, parameters, transforms, timing, and recorded data. A disciplined workflow starts with the environment (`ROS_DOMAIN_ID`, sourced workspaces, daemon state), then moves from the coarse view (`node list`, `topic list`) to the detailed view (`topic info --verbose`, `echo`, `hz`), and uses `bag`, tracing, and GUI tools for deeper analysis. Most failures reduce to a short list of causes: discovery scope, name or type mismatch, QoS incompatibility, time source mismatch, and a missing transform, each of which has a direct command to confirm or rule it out.

**Related Topics**

- Quality of Service profiles and compatibility rules
- `rosbag2` storage plugins (SQLite3 and MCAP), compression, and bag transformation
- `ros2_tracing`, LTTng, and Trace Compass for latency analysis
- DDS discovery configuration (Fast DDS discovery server, Cyclone DDS peers)
- SROS 2 security enclaves and access-control policies
- `rqt` plugin development and custom RViz2 displays
- Diagnostics aggregation (`diagnostic_updater`, `diagnostic_aggregator`)
- PlotJuggler and Foxglove workflows for time-series and bag analysis
- Writing custom `ros2` CLI verbs and extensions