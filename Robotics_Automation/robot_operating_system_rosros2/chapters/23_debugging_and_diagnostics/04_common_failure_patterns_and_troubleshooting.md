## Common Failure Patterns and Troubleshooting


### Overview

Common failure patterns in ROS 2 systems recur across projects with sufficient regularity that recognizing them by symptom accelerates diagnosis considerably compared to starting investigation from scratch each time. This covers the most frequent categories of failure — communication/discovery issues, TF problems, timing/synchronization failures, lifecycle/state issues, and resource exhaustion — along with the diagnostic commands and reasoning patterns used to isolate root cause.

### Key Points

- Most ROS 2 failures fall into a small number of recurring categories: **discovery/communication failures**, **TF tree problems**, **timing/synchronization issues**, **QoS mismatches**, and **resource exhaustion**.
- `ros2 doctor`, `ros2 topic`/`ros2 node`/`ros2 service` introspection commands, and `tf2_tools`/`tf2_echo` form the core first-line diagnostic toolkit before reaching for heavier tools like gdb.
- A systematic elimination approach — confirming each layer (process running → topic exists → publisher/subscriber matched → QoS compatible → data actually flowing) — is generally more efficient than guessing at root cause from symptoms alone.
- Many failures that appear to be logic bugs are actually **configuration or environment mismatches** (QoS, namespace, TF frame naming, missing parameter) rather than errors in the algorithmic code itself.

### Failure Category Overview

```mermaid
flowchart TD
    A[Common ROS 2 Failure Categories] --> B[Discovery / Communication]
    A --> C[TF Tree Issues]
    A --> D[Timing / Synchronization]
    A --> E[QoS Mismatches]
    A --> F[Lifecycle / State Machine Issues]
    A --> G[Resource Exhaustion]

    B --> B1[Nodes can't see each other, topics not connecting]
    C --> C1[Missing transforms, extrapolation errors]
    D --> D1[Message staleness, callback ordering]
    E --> E1[Publisher/subscriber never connect despite matching topic name]
    F --> F1[Lifecycle node stuck unconfigured/inactive]
    G --> G1[Memory growth, CPU saturation, disk fill]
```

### Systematic Diagnosis Approach

```mermaid
flowchart TD
    A[Symptom: Expected behavior not occurring] --> B{Is the node running?}
    B -->|No| C[Check launch logs, exit codes]
    B -->|Yes| D{Does the topic/service exist?}
    D -->|No| E[Check node's actual publishers/subscribers via ros2 node info]
    D -->|Yes| F{Are publisher and subscriber matched?}
    F -->|No| G[Check QoS compatibility]
    F -->|Yes| H{Is data actually being published?}
    H -->|No| I[Check upstream data source / trigger condition]
    H -->|Yes| J[Issue is likely in data content/processing logic]
```

### Discovery and Communication Failures

**Symptom**: `ros2 topic list` shows the expected topic, but `ros2 topic echo` shows nothing, or a subscriber node never receives messages.

```bash
ros2 topic list -t                    # confirm topic exists with expected type
ros2 topic info /my_topic --verbose   # show publisher/subscriber counts and their QoS
ros2 node info /my_node               # confirm the node actually has expected pub/sub
```

Common root causes, in rough order of frequency:

| Cause | Diagnostic Signal |
| --- | --- |
| **QoS incompatibility** | `ros2 topic info --verbose` shows publisher and subscriber present but with mismatched QoS (e.g. one `RELIABLE`, one `BEST_EFFORT` in an incompatible combination) |
| **Namespace mismatch** | Expected topic doesn't appear at all; actual topic is under an unexpected namespace prefix |
| **`ROS_DOMAIN_ID` mismatch** | Nodes on different domain IDs simply never discover each other; `ros2 node list` from one terminal doesn't show nodes started in another |
| **Absolute vs. relative topic name** | A hardcoded leading `/` in source code bypasses namespace remapping, causing an unexpected absolute topic name |

### QoS Mismatch Diagnosis

```bash
ros2 topic info /my_topic --verbose
```

```plaintext
Publisher count: 1
Subscription count: 1

Node name: publisher_node
QoS profile:
  Reliability: RELIABLE
  Durability: VOLATILE

Node name: subscriber_node
QoS profile:
  Reliability: BEST_EFFORT
  Durability: VOLATILE
```

A `RELIABLE` publisher and `BEST_EFFORT` subscriber (or vice versa in certain combinations) can be incompatible depending on which side has the stricter requirement — the offered/requested QoS compatibility rules determine whether connection succeeds. Mismatched **durability** (`TRANSIENT_LOCAL` vs. `VOLATILE`) is another frequent cause, particularly relevant for latched-style topics like map data (see Map Serving and Map Management).

### TF Tree Problems

**Symptom**: "Lookup would require extrapolation" errors, or a `tf2::TransformException` when attempting a frame lookup.

```bash
ros2 run tf2_tools view_frames   # generates a PDF visualizing the current TF tree
ros2 run tf2_ros tf2_echo <source_frame> <target_frame>
```

```mermaid
flowchart TD
    A[TF Lookup Failure] --> B{Does view_frames show the expected tree structure?}
    B -->|No - frame missing entirely| C[Publisher of that frame not running, or publishing to wrong topic]
    B -->|Yes - tree looks correct| D{Is the specific transform current?}
    D -->|Stale/old timestamp| E[Publisher not updating frequently enough, or clock desync]
    D -->|Current| F[Requested lookup time is invalid - future timestamp or before tree existed]
```

Common TF-specific root causes:

| Cause | Signal |
| --- | --- |
| Missing static transform (e.g. sensor mount offset) | `view_frames` shows a disconnected/missing branch of the tree |
| `use_sim_time` mismatch between publishers | Some nodes using simulated time, others wall-clock time, causing lookups to reference incompatible timelines |
| Publisher rate too low for requested lookup timing | `tf2_echo` shows updates arriving less frequently than the consuming code's lookup timing expects |
| Requesting a transform at `Time(0)` unintentionally vs. "latest available" | Subtly different semantics depending on API used; verify the intended lookup time semantics match what's actually requested |

### Timing and Synchronization Issues

**Symptom**: Intermittent, hard-to-reproduce failures that seem to depend on system load or execution order.

Common patterns:

- **Message filter / time synchronizer never triggers**: `message_filters::TimeSynchronizer` (or `ApproximateTimeSynchronizer`) requires messages within its configured time tolerance; clock skew or divergent publisher rates between the synchronized topics prevents callback firing.
- **Race condition between node startup and first message**: a subscriber missing an early message published before its subscription was fully established (particularly with `VOLATILE` durability and no message replay).
- **Callback group contention**: two callbacks that should run concurrently are unexpectedly serialized due to both being assigned to the same (default, mutually exclusive) callback group.

```bash
# Check actual publish rate vs expected
ros2 topic hz /my_topic

# Check for excessive latency between publish and receipt
ros2 topic delay /my_topic
```

### Lifecycle Node State Issues

**Symptom**: A managed lifecycle node (common in Nav2, `ros2_control`) never becomes active, or a dependent system reports it as unavailable.

```bash
ros2 lifecycle get /my_lifecycle_node
ros2 lifecycle list /my_lifecycle_node   # shows valid transitions from current state
```

```mermaid
flowchart TD
    A[Node stuck in Unconfigured] --> B{Lifecycle manager autostart enabled?}
    B -->|No| C[Manually trigger configure/activate, or fix autostart config]
    B -->|Yes| D{Did on_configure callback fail?}
    D -->|Check node logs for exception/error during configure| E[Fix underlying configuration error]
```

A frequent root cause is a lifecycle manager (e.g. `nav2_lifecycle_manager`) expecting a specific list of node names that doesn't exactly match the actually-running nodes' names/namespaces, silently leaving unlisted nodes unmanaged and stuck in their initial state.

### Resource Exhaustion

**Symptom**: Gradual performance degradation, eventual crash, or system-wide slowdown after extended runtime.

```bash
top -p $(pgrep -d',' -f my_node)     # monitor CPU/memory over time
ros2 topic bw /my_topic               # check bandwidth consumption of a specific topic
df -h                                  # check disk space, particularly if logging/bagging to disk
```

| Resource | Common Culprit |
| --- | --- |
| Memory growth over time | Unbounded internal buffer/queue growth, or a genuine memory leak in long-running node logic |
| CPU saturation | Unthrottled high-frequency callback doing excessive per-message work, or an inefficient algorithm scaling poorly with input size |
| Disk fill | Unrotated log files or an actively-recording `ros2 bag` session left running unattended |
| DDS discovery overhead | Excessive participant count without discovery scaling mitigations (see Distributed Discovery Across Networks) |

### General-Purpose Diagnostic Commands

```bash
ros2 doctor                  # broad environment/configuration sanity check
ros2 doctor --report         # detailed report including QoS, network, and package info
ros2 wtf                     # alias for ros2 doctor
ros2 node list
ros2 topic list -t
ros2 service list -t
ros2 param list /my_node
ros2 param get /my_node some_param
```

`ros2 doctor` performs a range of environment sanity checks (network configuration, platform compatibility, common misconfigurations) as a useful first step before deeper manual investigation, often surfacing straightforward environment issues before time is spent on more involved debugging.

### Common Issues (Meta-Level Patterns)

- **Assuming a logic bug when the actual cause is configuration**: before deep-diving into application code, first confirm the more mundane possibilities — correct namespace, matching QoS, correct `ROS_DOMAIN_ID`, actual topic name matching expectations — since these are frequently the true root cause of "nothing is happening" symptoms.
- **Debugging symptoms far from the actual root cause**: a downstream node reporting "no data received" may have its root cause several hops upstream (e.g. a sensor driver that silently stopped publishing); trace backward through the actual data flow rather than assuming the immediately-affected node's own logic is at fault.
- **Intermittent issues dismissed as "flaky" without investigation**: timing-sensitive bugs (race conditions, QoS edge cases under load) often have a genuine, findable root cause even when they don't reproduce on every run; `ros2 topic hz`/`delay` and careful log timestamp correlation can surface patterns that pure code review misses.
- **Fixing the symptom rather than the root cause**: e.g. increasing a timeout to "fix" an intermittent failure without understanding why the operation was slow in the first place, potentially masking a genuine underlying performance or resource issue that will resurface under different conditions.

**Related Topics**

- ROS2 Logging System and Diagnostic Aggregator and Messages as structured investigation data sources
- Debugging With gdb and Core Dumps for root-cause analysis once a failure is isolated to specific code
- Distributed Discovery Across Networks for discovery-scaling-related failure patterns
- QoS profile configuration and compatibility rules in depth
- `ros2 doctor` and environment sanity-checking tooling