## Sensor Data Logging and Playback

### Overview

Sensor data logging and playback is the practice of recording live sensor streams to persistent storage in a form that allows exact (or near-exact) reconstruction of the original data flow at a later time — for offline algorithm development, regression testing, debugging field incidents, and dataset creation for training perception models. A well-designed logging/playback system preserves not just the raw sensor values but their timing relationships, so that a fusion algorithm or control system replayed against logged data behaves identically (or predictably differently) to how it behaved against the live stream.

This capability is foundational to robotics development workflows: it decouples algorithm iteration from repeated physical trials, converts rare or hard-to-reproduce field failures into replayable test cases, and enables systematic benchmarking against a fixed, versioned dataset.

### Key Points

- **Fidelity vs. storage tradeoff**: Logging raw, uncompressed sensor data (e.g., raw camera frames, full-resolution point clouds) maximizes replay fidelity but can generate enormous data volumes; compression or selective logging reduces storage at some fidelity cost that must be evaluated against the intended downstream use.
- **Timing preservation is as important as data preservation**: A log that stores correct sensor values but loses or corrupts their relative timing is often nearly useless for fusion/control replay, since many failures are timing-dependent rather than purely data-dependent.
- **Playback is not always "real-time replay"**: Systems commonly support multiple playback modes — real-time (matching original timing), accelerated/decelerated (scaled timing, useful for rapid iteration), and step-through (manual advancement, useful for detailed debugging).
- **Log format determines tooling compatibility**: Standardized log formats (e.g., ROS bag files, MCAP) enable a shared ecosystem of recording, inspection, filtering, and visualization tools; proprietary or ad hoc formats require custom tooling for every use case.
- **Metadata and provenance matter**: A useful log includes not just sensor data but metadata — software version, calibration parameters active at recording time, environmental conditions, topic/schema definitions — without which the raw data may become difficult or impossible to correctly interpret later.

### Logging Architecture

```mermaid
flowchart LR
    S1["Sensor Stream 1<br/>(e.g., Camera)"] --> REC["Recorder Process"]
    S2["Sensor Stream 2<br/>(e.g., LiDAR)"] --> REC
    S3["Sensor Stream 3<br/>(e.g., IMU)"] --> REC
    REC -->|"Serializes messages + timestamps + metadata"| FILE["Log File<br/>(e.g., .bag, .mcap)"]
    FILE --> PLAY["Playback Process"]
    PLAY -->|"Re-publishes on original topics/channels"| CONSUMERS["Downstream Consumers<br/>(algorithms, visualization, logging tools)"]
```

The recorder's core responsibility is capturing each message alongside a timestamp suitable for later reconstructing correct relative timing (commonly the message's own header timestamp, the recording-time arrival timestamp, or both, depending on the format and intended use).

### Log File Structure: General Principles

Most sensor logging formats share a common conceptual structure, regardless of the specific serialization used:

| Component | Purpose |
| --- | --- |
| **Schema/type definitions** | Describes the structure of each message type present in the log, enabling correct deserialization without external context |
| **Channel/topic index** | Maps named channels (e.g., `/camera/image_raw`) to their schema and to the set of messages recorded on that channel |
| **Message records** | The actual serialized payload of each message, paired with its recording/arrival timestamp |
| **Metadata block** | Recording start/end time, software version, optional free-form key-value metadata (calibration files, environment notes) |
| **Index/summary** (in seekable formats) | Enables efficient random access (e.g., "jump to timestamp X") without linearly scanning the entire file |

**Example: ROS bag file command-line usage:**

```bash
# Record specific topics with compression
rosbag record -O session1.bag --lz4 /camera/image_raw /lidar/points /imu/data

# Inspect a bag's contents without full deserialization
rosbag info session1.bag

# Playback at half speed, useful for detailed frame-by-frame debugging
rosbag play session1.bag --rate 0.5

# Playback looping continuously, useful for stress-testing a consumer node
rosbag play session1.bag --loop
```

**Output of `rosbag info`** (illustrative): a summary listing the bag's duration, size, message count and rate per topic, and the message type of each topic — sufficient to understand a log's contents before writing any code to process it.

### MCAP: A Modern, Ecosystem-Agnostic Log Format

MCAP is an open, container log format designed to be middleware-agnostic (usable with ROS1, ROS2, or entirely non-ROS systems), addressing limitations of the original ROS bag format such as tight coupling to ROS-specific serialization and comparatively limited indexing performance for very large files.

**Key MCAP properties:**

- **Self-describing**: Embeds schema definitions inline, so a file can be correctly parsed without external dependency on the original software's message definitions being available.
- **Chunked, indexed structure**: Supports efficient random access and streaming reads even for very large files, rather than requiring full linear scans.
- **Serialization-agnostic**: Can store ROS messages, Protobuf, JSON, or other serialization formats within the same container structure — relevant when a system spans multiple middleware ecosystems.

```python
# Example: reading an MCAP file's messages using the mcap library
from mcap.reader import make_reader

with open("session1.mcap", "rb") as f:
    reader = make_reader(f)
    for schema, channel, message in reader.iter_messages(topics=["/imu/data"]):
        print(f"[{message.log_time}] {channel.topic}: {len(message.data)} bytes")
```

**Output**: Iterates through every message recorded on the `/imu/data` channel, yielding its schema (structure definition), channel metadata (topic name, encoding), and the raw serialized message payload with its log-time timestamp — providing the building blocks for custom analysis, conversion, or replay tooling independent of any specific robotics framework.

### Playback Modes and Their Use Cases

| Playback Mode | Behavior | Typical Use Case |
| --- | --- | --- |
| **Real-time replay** | Messages re-published preserving original inter-message timing | Validating a system's behavior as if the sensor data were live; testing timing-sensitive fusion/control logic |
| **Accelerated/decelerated** | Timing scaled by a fixed factor (e.g., 2× faster, 0.1× slower) | Rapid iteration during development (accelerated); fine-grained frame-by-frame debugging (decelerated) |
| **Step-through / paused** | Manual advancement, one message (or one timestep) at a time | Detailed inspection of algorithm behavior at a specific, reproducible instant |
| **Topic/channel filtering** | Only a subset of recorded channels replayed | Isolating a specific sensor's effect on a downstream system, or reducing load when only some data is relevant to the current debugging task |
| **Clock remapping** | Replayed messages presented on a simulated/replay clock distinct from wall-clock time | Allowing a consuming system's internal time-dependent logic (timeouts, rate limiters) to behave consistently regardless of actual replay speed |

### Timing Fidelity During Replay

Correct playback requires the receiving system to perceive the same relative timing between messages as during original recording — not merely that messages arrive "eventually" in the right order.

```mermaid
sequenceDiagram
    participant Log as Log File
    participant Player as Playback Process
    participant Consumer as Consuming Algorithm

    Log->>Player: Message A (recorded t=0.000s)
    Player->>Consumer: Publish Message A
    Note over Player: Wait until relative time matches recorded gap
    Log->>Player: Message B (recorded t=0.015s)
    Player->>Consumer: Publish Message B (15ms after A)
    Log->>Player: Message C (recorded t=0.016s)
    Player->>Consumer: Publish Message C (1ms after B)
```

If a playback tool instead republishes messages as fast as it can read them from disk (ignoring recorded timing gaps), any downstream algorithm with rate-dependent behavior (a filter's assumed $\Delta t$, a rate limiter, a debounce timer) will behave differently than it did — or would — against the live sensor stream, a common source of "works in playback, fails live" or vice versa discrepancies.

### Selective Logging and Storage Considerations

Full-fidelity logging of high-bandwidth sensors (raw camera video, dense point clouds) at length can generate data volumes that are impractical to store or transfer routinely. Common mitigation strategies:

- **Compression**: Lossless compression (e.g., LZ4, Zstandard) for general message data; lossy compression (e.g., JPEG for camera frames) when downstream use tolerates some fidelity loss — a decision that should be made deliberately, since lossy-compressed sensor data can silently degrade the accuracy of algorithms developed/tested against it relative to true raw sensor fidelity.
- **Topic/rate subsetting**: Logging only the channels and/or a downsampled rate actually needed for the intended analysis, rather than everything available.
- **Triggered/event-based logging**: Continuously buffering recent data in memory (a rolling window) and only committing to persistent storage when a trigger condition occurs (e.g., an anomaly detector fires, an operator presses a "save last N seconds" control) — common in field data collection where continuous full logging is impractical but post-hoc analysis of specific incidents is valuable.
- **Split/rotating log files**: Automatically splitting long recording sessions into multiple smaller files (by size or duration) to bound per-file size and simplify partial transfer/processing.

### Reproducibility and Metadata Practices

A log file's long-term value depends heavily on accompanying metadata that is easy to omit under time pressure but difficult to reconstruct after the fact:

- **Software/firmware version** active during recording (driver versions, calibration parameters, algorithm versions if any processing occurred pre-logging)
- **Calibration data** valid at recording time (intrinsic/extrinsic parameters), since these can change between recording sessions and a log without its associated calibration becomes ambiguous to correctly interpret
- **Environmental context** (indoor/outdoor, lighting conditions, weather, terrain) relevant to later understanding why a particular log does or does not exercise a given algorithm's edge cases
- **Recording configuration** (which topics/channels were included, any pre-filtering or downsampling applied at record time)

[Inference] The specific metadata fields worth capturing are domain- and application-dependent; the general principle — that a log's interpretability degrades over time without recorded context — applies broadly across robotics logging practices.

### Storage and Fidelity Tradeoff (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" font-family="sans-serif">
<text x="320" y="22" text-anchor="middle" font-size="16" font-weight="bold">Logging Fidelity vs. Storage Volume (svg_diagram)</text>
<line x1="80" y1="220" x2="580" y2="220" stroke="#333" stroke-width="1.5" />
<line x1="80" y1="220" x2="80" y2="50" stroke="#333" stroke-width="1.5" />
<text x="330" y="245" text-anchor="middle" font-size="12">Storage Volume</text>
<text x="30" y="135" text-anchor="middle" font-size="12" transform="rotate(-90 30 135)">Replay Fidelity</text>
<circle cx="150" cy="190" r="6" fill="#c05621" />
<text x="150" y="205" text-anchor="middle" font-size="9">Downsampled + lossy</text>
<circle cx="320" cy="130" r="6" fill="#d69e2e" />
<text x="320" y="145" text-anchor="middle" font-size="9">Lossless compressed</text>
<circle cx="500" cy="70" r="6" fill="#38a169" />
<text x="500" y="55" text-anchor="middle" font-size="9">Raw, uncompressed</text>
<path d="M 100,210 Q 300,150 550,60" fill="none" stroke="#999" stroke-dasharray="4,3" />
</svg>

### Common Failure Modes

| Symptom | Likely Cause |
| --- | --- |
| Algorithm behaves differently in playback vs. live operation | Playback tool not preserving original inter-message timing (e.g., "fast as possible" replay instead of rate-matched replay) |
| Log file cannot be correctly interpreted months later | Missing metadata: calibration parameters, software version, or schema definitions not embedded/recorded alongside raw data |
| Disk space exhausted during long recording sessions | No rate/topic subsetting, compression, or triggered logging strategy for high-bandwidth sensors |
| Playback of an old log fails after a message schema change | Log format lacking embedded/self-describing schemas, relying instead on external, potentially now-incompatible message definitions |
| Random access / seeking to a specific timestamp is extremely slow | Log format or file lacking an index structure, requiring full linear scan to locate a given point in time |

**Related Topics**

- MCAP Format Specification and Cross-Ecosystem Tooling
- `rosbag2` Storage Plugins and Compression Configuration
- Dataset Curation and Versioning for Perception Model Training
- Triggered/Event-Based Field Data Collection Strategies
- Time-Synchronized Multi-Sensor Log Replay for Fusion Algorithm Testing
- Data Anonymization and Privacy Considerations in Sensor Logging