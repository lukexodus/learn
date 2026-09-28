## Inspecting Nodes, Topics, and Services

### Overview

While prior CLI material surveyed the `ros2` command's overall structure, this section focuses specifically on the *diagnostic workflow* of inspecting a running system — the sequence of commands used to answer "what is actually happening in this graph right now" when debugging a communication problem, verifying a new node's behavior, or understanding an unfamiliar system for the first time. This section covers `ros2 node info` in depth, verbose topic/service introspection revealing QoS and endpoint details, and the practical order of operations for diagnosing a "why isn't my data arriving" problem.

### `ros2 node info`: A Node's Complete Interface Surface

**Example**

```bash
ros2 node info /perception_node
```

**Example output**



```
/perception_node
  Subscribers:
    /image_raw: sensor_msgs/msg/Image
    /camera_info: sensor_msgs/msg/CameraInfo
  Publishers:
    /detected_objects: my_msgs/msg/DetectionArray
    /rosout: rcl_interfaces/msg/Log
  Service Servers:
    /perception_node/get_parameters: rcl_interfaces/srv/GetParameters
    /perception_node/set_parameters: rcl_interfaces/srv/SetParameters
    /perception_node/list_parameters: rcl_interfaces/srv/ListParameters
  Service Clients:

  Action Servers:
    /classify_region: my_msgs/action/ClassifyRegion
  Action Clients:
```

**Key Points**

- This single command answers the most common first diagnostic question — "what does this node actually talk to?" — in one call, covering every communication surface (topics both directions, services both directions, actions both directions) rather than requiring separate commands per category.
- The parameter-related service servers (`get_parameters`, `set_parameters`, `list_parameters`, `describe_parameters`) appear on *every* node automatically, regardless of whether that node declares any application-specific parameters — their presence is not itself informative about the node's actual function, and should be mentally filtered out when scanning output for application-relevant services.
- An empty section (e.g., "Service Clients:" with nothing listed) is meaningful and not an error — it confirms the node genuinely does not call any services, which is either expected or itself diagnostic information if a service call was assumed to be happening.

### Verbose Topic Info: Revealing QoS Details

**Example**

```bash
ros2 topic info /scan --verbose
```

**Example output**



```
Type: sensor_msgs/msg/LaserScan
Publisher count: 1
Node name: lidar_driver
Node namespace: /
Topic type: sensor_msgs/msg/LaserScan
Endpoint type: PUBLISHER
GID: 01.0f....
QoS profile:
  Reliability: RELIABLE
  History (Depth): KEEP_LAST (5)
  Durability: VOLATILE
  Lifespan: Infinite
  Deadline: Infinite
  Liveliness: AUTOMATIC
  Liveliness lease duration: Infinite

Subscription count: 1
Node name: rviz2
Node namespace: /
Topic type: sensor_msgs/msg/LaserScan
Endpoint type: SUBSCRIPTION
GID: 02.3a....
QoS profile:
  Reliability: RELIABLE
  History (Depth): KEEP_LAST (10)
  Durability: VOLATILE
  ...
```

**Key Points**

- This is the single most important command for diagnosing the "topic appears in `ros2 topic list`, both endpoints look connected, but no data is arriving" symptom, since it is the only standard CLI view that surfaces each endpoint's actual negotiated QoS profile side-by-side — a mismatch here (as covered in prior Topics material) produces no error anywhere else in the system.
- Without `--verbose`, `ros2 topic info` shows only publisher/subscriber counts and the message type, omitting QoS entirely — the `--verbose` flag is not optional when QoS compatibility is the thing being investigated.

### Diagnostic Order of Operations

When data isn't flowing as expected between two nodes, the following sequence isolates the cause efficiently:

```mermaid
flowchart TD
    A["Does the topic appear in ros2 topic list?"] -->|No| B["Publisher node not running,<br/>or hasn't advertised yet — check ros2 node list"]
    A -->|Yes| C["Does ros2 topic echo show messages?"]
    C -->|Yes, data flows| D["Problem is downstream:<br/>check the specific subscriber node's own logic"]
    C -->|No data| E["Check ros2 topic info --verbose:<br/>QoS mismatch between endpoints?"]
    E -->|Mismatch found| F["Align QoS profiles<br/>(relax subscriber or match publisher)"]
    E -->|QoS matches| G["Check ROS_DOMAIN_ID consistency<br/>across both nodes' shells"]
    G -->|Mismatched| H["Align ROS_DOMAIN_ID in both environments"]
    G -->|Matches| I["Check for namespace/remap issues:<br/>absolute vs relative topic names"]
```

**Key Points**

- `ros2 topic echo <topic>` is itself a diagnostic subscriber — if it successfully receives messages but the application's own subscriber does not, the problem is isolated to the application subscriber's specific configuration (its own QoS settings, its own topic name string, or its own callback logic), not a graph-wide or transport-level issue, since `ros2 topic echo` is proof the data is genuinely being published and is reachable.
- Working through this order (existence → data flow via echo → QoS → domain/namespace) from the most general to the most specific check avoids the common mistake of immediately assuming complex causes (a DDS configuration issue, a network problem) before ruling out simpler ones (the publisher node isn't even running, or a namespace typo).

### `ros2 service info` and `ros2 service type`

**Example**

```bash
ros2 service type /add_two_ints
ros2 service find example_interfaces/srv/AddTwoInts   # find all services of a given type
```

**Key Points**

- Unlike topics, services do not currently expose an equivalent `--verbose` QoS breakdown through a dedicated `ros2 service info` in the same way `ros2 topic info --verbose` does for topics — [Unverified] the exact CLI parity between topic and service introspection commands has evolved across ROS2 distributions, so checking the currently available subcommands under `ros2 service --help` for the target distribution is worthwhile if a specific introspection need isn't met by `type`/`list`/`find` alone.

### Combining Introspection with `rqt_graph`

**Key Points**

- While the CLI commands above are precise and scriptable, `rqt_graph` provides the fastest *visual* overview of an unfamiliar or complex system — rendering every node as a box and every topic connection as an edge — making a missing or unexpected connection immediately visible without composing multiple `ros2 node info` calls mentally into a mental graph.
- [Inference] A practical workflow combining both: use `rqt_graph` for an initial visual survey to identify *which* connection looks suspicious or missing, then switch to the precise CLI commands (`ros2 topic info --verbose`, `ros2 node info`) to investigate that specific connection's details, rather than relying on either tool exclusively for the entire diagnostic process.

### Filtering and Searching Large Graphs

**Example — useful flags for systems with many nodes/topics**

```bash
ros2 topic list | grep camera            # simple text filtering for large graphs
ros2 node list --include-hidden-nodes     # show nodes normally hidden (e.g., some internal composition-related nodes)
ros2 topic list --include-hidden-topics   # show topics normally hidden (e.g., internal action-implementation topics)
```

**Key Points**

- "Hidden" nodes/topics are typically internal implementation details (action status/feedback topics, certain composition-manager-internal entities) that ROS2 filters from default listings to keep routine `list` output focused on application-relevant entities — the `--include-hidden-*` flags surface these when a deeper investigation genuinely requires seeing them, such as debugging an action's underlying topic-level behavior directly.

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| `ros2 node info` shows an unexpectedly empty section | Assumed the node does something it doesn't (e.g., expecting a service client that was never implemented) | Treat an empty section as accurate information about the node's actual interface, not a tool failure |
| Endpoints look connected in `rqt_graph` but no data flows | QoS mismatch invisible without `--verbose` | Always check `ros2 topic info --verbose` when `rqt_graph` shows a connection that isn't actually delivering data |
| Diagnosing jumps straight to network/DDS-level troubleshooting | Skipping the simpler checks (node running? topic listed? does `echo` show data?) first | Follow the diagnostic order of operations, ruling out simple causes before complex ones |
| Relevant topic/node missing from `list` output | It's a "hidden" entity filtered from default listings | Add `--include-hidden-topics`/`--include-hidden-nodes` if investigating internal/implementation-level behavior |
| Confusing a node's own parameter services with its application-specific services | Not recognizing the standard, auto-exposed parameter service names | Mentally filter out `get_parameters`/`set_parameters`/`list_parameters`/`describe_parameters` as universal, non-diagnostic entries |

**Next Steps**

- **QoS Policies and Compatibility Rules in Depth**
- **`rqt` and GUI-Based Introspection Tools**
- **`ros2 bag`: Recording and Replaying for Offline Diagnosis**
- **Nodes and the Computation Graph: Discovery and Namespacing Fundamentals**
- **Actions and Long-Running Tasks: Introspecting the Underlying Topics/Services**