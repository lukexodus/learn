## rqt Tools and Plugins


### Overview

`rqt` is ROS2's Qt-based GUI framework, providing a plugin-hosting shell into which individual graphical tools — a node graph viewer, a topic monitor, a parameter editor, a logging console — are loaded as dockable widgets within a single window. Rather than one monolithic application, `rqt` is an extensible container: each capability is a separate plugin that can be combined, arranged, and saved as a custom perspective suited to a specific workflow. This section covers the most commonly used `rqt` plugins, the perspective/layout system, and where GUI-based introspection complements the CLI tools covered in prior material.

### Launching `rqt` and Individual Plugins

**Example**

```bash
rqt                       # launch the empty rqt shell, then add plugins via the GUI menu
rqt_graph                 # launch directly into the node graph plugin
rqt_console                # launch directly into the logging console plugin
rqt_plot                   # launch directly into the live plotting plugin
rqt_reconfigure             # launch directly into the parameter editor plugin
```

**Key Points**

- Running a specific plugin's standalone launcher (`rqt_graph`, `rqt_console`, etc.) opens `rqt`'s shell pre-loaded with just that plugin, which is the more common way to invoke `rqt` tooling day-to-day, since most debugging sessions need one specific view rather than the full plugin catalog.
- Any plugin can also be added to a running `rqt` instance via the **Plugins** menu, and multiple plugins can be docked together in one window — a common combination is `rqt_graph` alongside `rqt_console` for simultaneously viewing the graph topology and the log stream while debugging a multi-node startup sequence.

### `rqt_graph`: Visualizing the Computation Graph

**Key Points**

- `rqt_graph` renders every discoverable node as a box and every topic connection as a directed edge, providing the fastest visual overview of an unfamiliar or complex system's structure — this is the single most commonly reached-for `rqt` plugin, since spotting a missing or unexpected connection visually is often faster than composing the equivalent picture mentally from `ros2 node info` calls (covered in prior Inspection material).
- Display filtering options (hiding debug/dead-sink topics like `/rosout`, showing/hiding parameter-service edges, grouping by namespace) declutter the rendered graph for systems with many nodes — without these, a large system's `rqt_graph` view can become visually overwhelming with parameter-service and diagnostic edges that add little to structural understanding.
- **Key limitation**: `rqt_graph` shows *that* a connection exists (matching topic name and type) but does not surface QoS compatibility — a visually connected edge can still represent a QoS-mismatched, non-functional pair of endpoints (as covered in prior Topics and Inspection material), so `rqt_graph` findings should be followed up with `ros2 topic info --verbose` when a visually-connected topic isn't actually delivering data.

### `rqt_console`: Aggregated Logging

**Key Points**

- `rqt_console` aggregates log messages (the same underlying stream as `ros2 topic echo /rosout`, but rendered with severity-based color coding, filtering, and search) from every node in the graph into one scrollable, filterable view — substantially more usable than manually watching multiple terminal windows' scrollback for `RCLCPP_WARN`/`RCLCPP_ERROR` output during a multi-node system's startup or operation.
- Severity-level filtering (showing only `WARN` and above, for instance) and per-node filtering (isolating log output from one specific node amid a busy multi-node system) are the two most commonly used features, letting a developer quickly narrow a noisy log stream to the subset relevant to a specific investigation.

### `rqt_plot`: Live Numeric Plotting

**Example — plotting a numeric field from a topic**

```bash
rqt_plot /odom/twist/twist/linear/x
```

**Key Points**

- `rqt_plot` subscribes to a specified topic and plots a numeric field's value over time, using the same dotted field-path syntax as `ros2 topic echo` output structure — nested fields within a message (as in the odometry linear-x velocity example above) are addressed by chaining field names with dots.
- This is commonly used for quick sanity-checking of a control loop's output (does a velocity command oscillate unexpectedly, does a sensor value drift), providing a lightweight visual alternative to manually eyeballing scrolling numeric output from `ros2 topic echo`, though [Inference] for more rigorous data analysis (statistical summaries, multi-run comparison, saved plots) many practitioners move to recording with `ros2 bag` and post-processing rather than relying on `rqt_plot`'s live-only view.

### `rqt_reconfigure`: GUI Parameter Tuning

**Key Points**

- `rqt_reconfigure` presents every node's declared parameters as interactive GUI widgets (sliders for numeric ranges, checkboxes for booleans, text fields for strings), applying changes live via the same underlying `set_parameters` service mechanism covered in prior Parameters material — it is a GUI front-end for exactly the CLI `ros2 param set` operation, not a separate configuration channel.
- This is particularly valuable for interactive tuning sessions — adjusting a PID controller's gains, a perception threshold, or a planner's cost weights while observing the robot's behavior in real time — since a slider's continuous adjustment is considerably faster to iterate with than repeated `ros2 param set` CLI invocations for the same parameter.
- As with any parameter change (covered in prior Parameters material), a change made via `rqt_reconfigure` only affects a node's actual behavior if that node has registered a parameter-change callback (`add_on_set_parameters_callback`) reacting to it — the GUI cannot make a node dynamically reconfigurable if the node's own code doesn't support it.

### `rqt_topic` and `rqt_service_caller`

**Key Points**

- `rqt_topic` provides a GUI equivalent of `ros2 topic list`/`echo`/`hz`/`bw`, showing publish rate and bandwidth for selected topics in a live-updating table — useful for simultaneously monitoring several topics' health at a glance, which the CLI's one-topic-per-command model makes more cumbersome.
- `rqt_service_caller` provides a GUI form for constructing and sending a service request, auto-generating input fields from the service's `.srv` definition — a GUI equivalent of manually composing `ros2 service call` YAML syntax, useful when a service's request structure is complex enough that hand-writing the YAML is error-prone.

### Perspectives: Saving Custom Layouts

**Key Points**

- A **perspective** in `rqt` is a saved arrangement of loaded plugins, their docking positions, and their individual configuration (which topics `rqt_plot` is tracking, which log filters `rqt_console` has applied) — perspectives can be saved (`Perspectives > Save As`) and reloaded later, or shared with teammates as a `.perspective` file, so that a useful debugging layout doesn't need to be manually reassembled every session.
- [Inference] Teams working on the same robot platform commonly maintain a small set of standard perspectives (a "startup diagnostics" perspective combining `rqt_graph` and `rqt_console`, a "tuning" perspective combining `rqt_reconfigure` and `rqt_plot` for the parameters and signals relevant to a specific subsystem) checked into version control alongside the rest of the project, rather than each developer reconstructing their own layout from scratch.

### `rqt` Plugin Overview

```mermaid
flowchart TD
    A[rqt shell] --> B[rqt_graph: node/topic topology]
    A --> C[rqt_console: aggregated, filterable logs]
    A --> D[rqt_plot: live numeric field plotting]
    A --> E[rqt_reconfigure: GUI parameter tuning]
    A --> F[rqt_topic: rate/bandwidth monitoring table]
    A --> G[rqt_service_caller: GUI service request builder]
    A --> H[rqt_robot_monitor: diagnostic_msgs aggregation view]
```

### `rqt` vs CLI Tools: When Each Fits Best

| Task | Better Suited Tool |
| --- | --- |
| Quick, scriptable, single-value check | CLI (`ros2 topic echo --once`, `ros2 param get`) |
| Visual overview of an unfamiliar system's topology | `rqt_graph` |
| Watching for warnings/errors across many nodes simultaneously | `rqt_console` |
| Interactive, iterative parameter tuning while observing behavior | `rqt_reconfigure` |
| Automation, CI, or remote/headless (no display) environments | CLI exclusively — `rqt` requires a display |
| Constructing a complex service call without hand-writing YAML | `rqt_service_caller` |

**Key Points**

- `rqt` tools require a graphical display and are unsuitable for headless environments (a robot's onboard compute without a monitor, a CI pipeline, an SSH session without X11 forwarding) — the CLI tools from prior material remain necessary in these contexts regardless of `rqt`'s convenience for interactive desktop debugging sessions.

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| `rqt_graph` shows a connected edge but no data flows | QoS mismatch invisible in the graph view | Follow up with `ros2 topic info --verbose`, as `rqt_graph` doesn't surface QoS |
| `rqt_reconfigure` slider change has no visible effect | Node hasn't registered a parameter-change callback for that parameter | Verify the node implements `add_on_set_parameters_callback` for parameters intended to be dynamically reconfigurable |
| `rqt` fails to launch or shows a blank window over SSH | No display available, or X11 forwarding not configured | Use CLI tools instead for headless/remote sessions, or configure X11 forwarding/a VNC session if GUI access is genuinely required |
| Team members' debugging layouts differ, causing confusion when pairing | No shared perspective files established | Save and version-control a small set of standard team perspectives |
| `rqt_graph` view overwhelming on a large system | Default filters showing all parameter-service and diagnostic edges | Use `rqt_graph`'s filtering options to hide non-structural edges and focus on application topics |

**Next Steps**

- **`ros2 bag`: Recording and Replaying for Offline Analysis**
- **Inspecting Nodes, Topics, and Services: CLI Diagnostic Workflow**
- **Parameters and Dynamic Reconfiguration**
- **`diagnostic_aggregator` and `rqt_robot_monitor` for System Health**
- **RViz2: 3D Visualization Configuration and Displays**