## ros2 CLI Fundamentals


### Overview

The `ros2` command-line tool is the unified entry point for interacting with a running ROS2 system — launching nodes, introspecting the computation graph, publishing and echoing messages, calling services, managing parameters and lifecycle states. It replaces the collection of separate ROS1-era tools (`rosrun`, `rostopic`, `rosservice`, etc.) with a single extensible command with verb-based subcommands. This section covers the CLI's overall structure, the most frequently used subcommand groups, common flags, and tab-completion/discovery conventions.

### CLI Structure: Verbs and Subcommands

**Key Points**

- Every `ros2` invocation follows the pattern `ros2 <verb> <subcommand> [arguments]` — `verb` names a category of functionality (`topic`, `node`, `service`, `param`, `run`, `launch`, `bag`, `action`, `lifecycle`, `doctor`, `pkg`, `interface`, `component`, `daemon`), and each verb exposes its own set of subcommands (`list`, `info`, `echo`, `pub`, `call`, `get`, `set`, and others, depending on the verb).
- Running any verb with no subcommand, or with `--help`, prints that verb's available subcommands and their descriptions — since the full command surface is large, `--help` at any level (`ros2 --help`, `ros2 topic --help`, `ros2 topic echo --help`) is the standard way to discover exact syntax rather than needing to memorize it all.

```mermaid
flowchart TD
    A[ros2] --> B[topic]
    A --> C[node]
    A --> D[service]
    A --> E[action]
    A --> F[param]
    A --> G[run]
    A --> H[launch]
    A --> I[bag]
    A --> J[lifecycle]
    A --> K[pkg]
    A --> L[interface]
    A --> M[doctor]
    B --> B1[list / info / echo / pub / hz / bw / find / type]
    D --> D1[list / info / call / type / find]
    F --> F1[list / get / set / dump / delete / describe]
```

### Core Introspection Verbs

**Example — the fundamental "what exists" commands**

```bash
ros2 node list                     # all running nodes
ros2 topic list                    # all active topics
ros2 topic list -t                 # topics with their message types shown
ros2 service list                  # all active services
ros2 action list                   # all active actions
ros2 pkg list                      # all packages ROS2 can discover
```

**Key Points**

- `ros2 <verb> list` is the consistent starting point across nearly every verb category — learning this one pattern (`list`, then `info` on a specific named entity) generalizes across topics, nodes, services, and actions rather than requiring a distinct mental model per category.
- `ros2 topic list -t` (and equivalents for other verbs where applicable) appending the type alongside the name is a small but frequently useful flag when debugging an unfamiliar system, since a bare name alone doesn't reveal what data structure is flowing over it.

### `ros2 topic`: Inspecting and Interacting with Topics

**Example — common `ros2 topic` subcommands**

```bash
ros2 topic echo /scan                       # print incoming messages live
ros2 topic echo /scan --once                # print exactly one message, then exit
ros2 topic hz /scan                         # measure publish rate
ros2 topic bw /scan                         # measure bandwidth (bytes/sec)
ros2 topic pub /cmd_vel geometry_msgs/msg/Twist "{linear: {x: 0.5}}"
ros2 topic pub -r 10 /cmd_vel geometry_msgs/msg/Twist "{linear: {x: 0.5}}"  # repeat at 10 Hz
ros2 topic type /scan                       # print the message type for a topic
ros2 topic find sensor_msgs/msg/LaserScan   # find all topics of a given type
```

**Key Points**

- `ros2 topic pub` without `-r` (rate) publishes the given message exactly once by default in most versions — for continuously commanding a robot (e.g., a sustained velocity command), the `-r <hz>` flag is required, otherwise the command sends a single message and the robot only briefly reacts before any downstream watchdog or timeout takes over.
- The YAML-like inline syntax for message content (`"{linear: {x: 0.5}}"`) only needs to specify the fields being set — unspecified fields default to their type's zero/empty value, so `angular` fields above default to all zeros without needing explicit mention.

### `ros2 service` and `ros2 action`: Calling and Introspecting

**Example**

```bash
ros2 service call /add_two_ints example_interfaces/srv/AddTwoInts "{a: 2, b: 3}"
ros2 service type /add_two_ints
ros2 action send_goal /fibonacci my_msgs/action/Fibonacci "{order: 10}"
ros2 action send_goal /fibonacci my_msgs/action/Fibonacci "{order: 10}" --feedback
```

**Key Points**

- `ros2 action send_goal` blocks in the terminal until the action completes (printing the result), and the `--feedback` flag additionally streams feedback messages as they arrive — useful for manually testing an action server's behavior without writing a client program.
- `ros2 service call` is a synchronous, one-shot call from the CLI process itself; it is a convenient manual testing tool but is not how a node should invoke a service programmatically (that uses the client APIs from prior Services material).

### `ros2 run` and `ros2 launch`

**Example**

```bash
ros2 run my_pkg my_node                              # run a single executable
ros2 run my_pkg my_node --ros-args -p update_rate:=20.0  # with a parameter override
ros2 run my_pkg my_node --ros-args -r __ns:=/robot1      # with a namespace remap

ros2 launch my_pkg my_launch_file.launch.py          # run a launch description
ros2 launch my_pkg my_launch_file.launch.py use_sim_time:=true  # with a launch argument
```

**Key Points**

- `--ros-args` marks the start of ROS2-specific arguments passed to `ros2 run`, distinguishing them from arguments the executable itself might otherwise parse as ordinary command-line arguments — everything after `--ros-args` follows ROS2's own flag conventions (`-p` for parameter, `-r` for remap, `--params-file` for a YAML file).
- `ros2 launch` arguments (like `use_sim_time:=true` above) are specific to whatever `DeclareLaunchArgument` entries the launch file itself defines — these are not universal flags but are declared per-launch-file, so `ros2 launch <pkg> <file> --show-args` (where supported) or reading the launch file itself is how to discover what arguments a specific launch file accepts.

### `ros2 param`: Parameter Introspection

Already covered in depth in prior Parameters material; the core commands are summarized here for CLI completeness:

```bash
ros2 param list /my_node
ros2 param get /my_node update_rate_hz
ros2 param set /my_node update_rate_hz 15.0
ros2 param dump /my_node
```

### `ros2 interface`: Inspecting Message/Service/Action Definitions

**Example**

```bash
ros2 interface show sensor_msgs/msg/Image     # print the .msg field definition
ros2 interface list                            # list all known interfaces
ros2 interface package sensor_msgs             # list interfaces defined in one package
ros2 interface proto sensor_msgs/msg/Image     # print a YAML template for the type
```

**Key Points**

- `ros2 interface show` is frequently the fastest way to check an unfamiliar message type's exact field names and types before writing `ros2 topic pub` YAML content or code referencing it, avoiding a trip to source code or online documentation for commonly-used standard types.
- `ros2 interface proto` generates a ready-to-fill YAML skeleton matching a type's structure, useful as a starting point for constructing a `ros2 topic pub` or `ros2 service call` argument for a complex, deeply-nested message type.

### `ros2 doctor` and `ros2 wtf`

```bash
ros2 doctor          # environment health check (covered in prior Installation material)
ros2 wtf             # alias for ros2 doctor
```

### `ros2 daemon`: Background Discovery Caching

**Key Points**

- The `ros2` CLI runs a background daemon process that caches graph discovery information, which is why repeated `ros2 topic list`/`ros2 node list` calls in quick succession return quickly rather than each re-performing DDS discovery from scratch — `ros2 daemon status`, `ros2 daemon start`, and `ros2 daemon stop` manage this process directly.
- [Inference] A stale daemon cache occasionally causing CLI output to lag behind the graph's actual current state (a node that has just been killed still briefly appearing in `ros2 node list`) is a plausible symptom worth checking via `ros2 daemon stop` followed by a fresh command if introspection output seems inconsistent with known reality, though this is a less common issue than genuine QoS or discovery misconfiguration.

### Common Flags Across Verbs

| Flag | Meaning |
| --- | --- |
| `--ros-args` | Marks the start of ROS2-specific arguments in `ros2 run` |
| `-p <name>:=<value>` | Set a parameter override |
| `-r <from>:=<to>` | Remap a name (topic, service, node name) |
| `--once` | For `topic echo`: print one message and exit |
| `-r <hz>` | For `topic pub`: repeat publishing at the given rate |
| `--include-hidden-topics` | Show topics ROS2 normally hides from default listings (e.g., some internal action-implementation topics) |

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| `ros2 topic pub` seems to have no lasting effect on the robot | Published only once (no `-r` rate flag), and a downstream node's watchdog reverted to a stopped/default state | Add `-r <hz>` to repeat the publish continuously |
| `ros2 run` ignores a parameter override | `--ros-args -p` flag placed before, rather than after, the executable name/arguments | Ensure `--ros-args` and subsequent flags come after the package/executable name in the command |
| CLI output for `ros2 node list`/`ros2 topic list` seems stale | Background daemon cache not yet refreshed after a recent graph change | `ros2 daemon stop` then retry, forcing fresh discovery |
| Uncertain what fields a message type has, leading to trial-and-error YAML for `topic pub` | Not using `ros2 interface show`/`ros2 interface proto` before attempting the command | Check the interface definition first via `ros2 interface show <type>` |
| Launch file argument seemingly ignored | Argument name typo, or the launch file doesn't actually declare that argument | Inspect the launch file's `DeclareLaunchArgument` calls, or use `--show-args` if supported, to confirm valid argument names |

**Related Topics**

- **`rqt` and GUI-Based Introspection Tools**
- **`ros2 bag`: Recording and Replaying Data**
- **Launch File Design: Arguments, Remapping, and Composition**
- **Parameters and Dynamic Reconfiguration**
- **Lifecycle Nodes and Managed States: CLI-Based Transition Control**