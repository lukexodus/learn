## Black-Box Recorders and Rosbag-Style Data Capture


### Conceptual Overview

Black-box recording is the practice of continuously or triggerably capturing the full stream of data a system produced and consumed during operation, so that after an incident — a crash, a near-miss, an unexpected behavior — the exact sequence of sensor inputs, internal state, and commanded outputs can be reconstructed and replayed, rather than relying on whatever was captured in text logs at the time. The term is borrowed directly from aviation flight data recorders, and the analogy is deliberate: the goal is a record robust and complete enough to answer "what did the system actually perceive and decide" after the fact, independent of whether anyone anticipated needing that specific data point in advance.

In ROS/ROS 2-based robotics, **rosbag** (`ros2 bag`) is the canonical implementation of this pattern, recording the actual serialized messages passing over specified topics to disk with per-message timestamps, enabling both offline analysis and full replay of the original message traffic.

**Key Points**

- Black-box recording is distinct from application logging in what it captures: logs capture discrete, developer-chosen textual events; black-box recording captures the underlying data streams themselves (sensor readings, computed poses, control commands) at their native rate and format, regardless of whether any log statement referenced them.
- The core design tension in any black-box recorder is **completeness versus cost**: recording every topic at full rate provides maximum diagnostic power but consumes disk, bandwidth (if streamed off-robot), and potentially CPU (serialization overhead), which is why real deployments almost universally implement some form of selective recording, rotation, or triggering rather than naive record-everything-forever.

### rosbag Architecture and Formats

```mermaid
flowchart TD
    A[Topic: /scan] --> D[ros2 bag record process]
    B[Topic: /odom] --> D
    C[Topic: /cmd_vel] --> D
    D --> E[Serialize messages with timestamps]
    E --> F[Write to storage backend: SQLite3 or MCAP]
    F --> G[Bag file / directory on disk]
    G -->|ros2 bag play| H[Republish original messages<br/>at original timing, on original topics]
    G -->|ros2 bag info / mcap tooling| I[Offline inspection without replay]
```

ROS 2 supports two primary storage backends, selectable per recording:

| Backend | Characteristics |
| --- | --- |
| SQLite3 (`.db3`) | Original default; simple, widely compatible, but less efficient for very large recordings and lacks some indexing features |
| MCAP (`.mcap`) | Newer, purpose-built container format for robotics logs; supports efficient indexed seeking, chunked compression, and is increasingly the default/recommended format across the ROS 2 ecosystem and tools like Foxglove Studio |

```bash
ros2 bag record -o incident_capture --storage mcap /scan /odom /cmd_vel /tf
```

### Selective Recording Strategies

Recording every topic at full rate is rarely sustainable, particularly for high-bandwidth sensors (raw camera feeds, dense point clouds) on resource-constrained onboard storage. Common mitigation strategies:

- **Topic allowlisting**: recording only topics known to be diagnostically valuable for a given investigation, rather than every topic in the system.
- **Compression**: `ros2 bag record --compression-mode file --compression-format zstd` reduces on-disk size at the cost of CPU during recording and playback.
- **Downsampling before recording**: a dedicated node that republishes a high-rate topic (e.g., a 30Hz camera feed) at a reduced rate (e.g., 5Hz) to a separate topic specifically for black-box purposes, trading temporal resolution for storage savings.
- **QoS-aware recording**: ROS 2's Quality of Service settings (particularly `RELIABLE` vs `BEST_EFFORT`, and history depth) affect what a recorder actually captures under load — a `BEST_EFFORT` sensor topic under network or CPU pressure can silently drop messages before they ever reach the recording process, meaning the bag itself is an incomplete record of what the sensor produced, not just of what happened onboard.

### The Rolling Buffer / Triggered Snapshot Pattern

Because continuous full-fidelity recording is often impractical for long-duration operation, a widely used pattern maintains a **rolling local buffer** (the last N minutes of data, continuously overwritten) combined with a **trigger mechanism** that, upon detecting an anomaly, saves that buffer to persistent storage before it is overwritten — directly analogous to how an aviation flight data recorder retains only a recent rolling window under normal operation.

```mermaid
flowchart LR
    A[Live topics] --> B[Rolling in-memory / disk ring buffer<br/>last N minutes]
    B -->|Continuously overwritten| B
    C{Trigger event:<br/>fault code, E-stop, operator flag} -->|Detected| D[Snapshot buffer to<br/>permanent storage]
    B -.->|On trigger| D
```

Triggers commonly include: a raised fault/diagnostic code, an emergency stop activation, an operator-initiated "flag this moment" action, or a detected anomaly from a separate monitoring process (e.g., an unexpected deceleration, a planning failure). [Inference] Implementing this pattern reliably requires the ring buffer to already contain data *preceding* the trigger event, since the moments immediately before a fault are often the most diagnostically valuable — meaning the buffer must be continuously populated regardless of whether a trigger has fired yet, not started only after the trigger.

### Playback and Replay-Based Debugging

```bash
ros2 bag play incident_capture --rate 0.5   # half-speed replay for detailed inspection
ros2 bag play incident_capture --topics /scan /tf   # replay only a subset
```

Replaying a bag republishes the original messages on their original topics, meaning any node in the live system (RViz2, a perception node under test, a planning node with a code fix applied) can consume replayed data exactly as it would consume live data — a powerful pattern for **regression testing a fix against a historical failure**: replay the bag that captured the original failure and confirm the corrected node now produces the desired output against that exact historical input.

**Key Points**

- `use_sim_time` must typically be enabled on nodes consuming replayed data so they use the bag's embedded timestamps rather than wall-clock time, otherwise time-dependent logic (timeouts, rate-based control) behaves incorrectly against replayed data whose original timestamps no longer match the present moment.
- Bag playback preserves original inter-message timing by default, which is important for reproducing timing-sensitive bugs faithfully, but can be scaled via `--rate` for either faster iteration (skimming for the relevant moment) or slower, more careful frame-by-frame inspection.

### Offline Inspection Without Full Replay

```bash
ros2 bag info incident_capture
```

Returns per-topic message counts, types, and the recording's overall duration and size without requiring a live ROS 2 graph to replay into — useful as a first triage step to confirm a bag actually captured the topics of interest before investing time in a full replay-based investigation.

**mcap CLI tooling** and **Foxglove Studio** provide indexed, seekable inspection of `.mcap` files directly, allowing a developer to jump to a specific timestamp of interest within a multi-hour recording rather than replaying from the start — a significant advantage of the MCAP format's indexing over the sequential-read model of the legacy SQLite3 backend for large files.

### Data Retention and Fleet-Scale Considerations

**Key Points**

- At fleet scale, black-box data cannot practically be retained indefinitely for every robot; retention policy typically tiers by significance — routine operational recordings retained briefly (hours to days) on local storage, while incident-triggered recordings are retained long-term (uploaded to central storage) precisely because a trigger identified them as diagnostically significant.
- Uploading large bag files from a fleet of robots over constrained uplink bandwidth is itself an engineering problem — compressed incremental upload, prioritized upload of triggered (vs. routine) recordings, and local retention as fallback during connectivity loss are common mitigations, mirroring the store-and-forward patterns used in general fleet log aggregation architecture.
- Bag data can incidentally capture privacy- or security-sensitive content (camera frames of surroundings, precise location traces), making retention duration and access control a governance question that should be decided deliberately rather than defaulting to "keep everything forever because storage is cheap."

### Common Pitfalls

- **Recording topic mismatches with QoS assumptions**: recording a `BEST_EFFORT` topic under the assumption it behaves like a `RELIABLE` one can result in a bag that appears complete (no error is raised) but silently contains gaps where messages were dropped before reaching the recorder — a discrepancy only detectable by cross-checking expected message rate/count against `ros2 bag info` output.
- **Clock/timestamp confusion during replay**: forgetting to set `use_sim_time` on consuming nodes during replay causes time-dependent logic to behave against wall-clock time instead of the bag's recorded time, producing replay behavior that does not match the original incident.
- **Buffer window too short for the actual failure timescale**: a rolling buffer sized for typical transient faults (seconds) may not capture the true onset of a slower-developing issue (a sensor calibration drifting over minutes), meaning the trigger fires but the causally relevant data has already been overwritten — buffer duration should be chosen based on the diagnostic timescale of the failure modes it's meant to catch, not an arbitrary default.
- **Storage backend chosen without considering later tooling needs**: continuing to use the legacy SQLite3 backend for large, long-duration recordings when downstream tooling (Foxglove, `mcap` CLI) is optimized for MCAP's indexed access forfeits meaningful investigation-speed benefits, particularly on large files where sequential-only access becomes a practical bottleneck.
- **No validation that recording actually started**: a `ros2 bag record` process that fails to launch (e.g., due to a topic name typo or a permissions issue on the output directory) can fail silently or with an easily-missed error, meaning an operator believes an incident was captured when in fact no data exists — periodic automated verification that recording is active, rather than a fire-and-forget assumption, mitigates this.

**Related Topics**

- MCAP file format internals and its indexing/chunking design compared to SQLite3
- QoS policy design in ROS 2 and its interaction with data completeness guarantees
- Fleet-scale telemetry upload strategies under constrained and intermittent bandwidth
- Replay-based regression testing workflows for perception and planning algorithm changes
- Data governance and privacy considerations for sensor data retention in fleet operations