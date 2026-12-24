## ros2 bag Recording and Playback

### Overview

`ros2 bag` is the command-line tool in ROS2 for recording published topic data to disk and replaying it later. It serializes messages along with their timestamps and type information into a storage backend, enabling offline analysis, regression testing, and reproduction of system behavior without live hardware or simulation.

### Architecture

The `rosbag2` framework separates concerns into distinct layers:

- **Storage plugin layer**: Pluggable backends (default: `sqlite3`; also `mcap`) that determine how serialized data is written to disk.
- **Serialization layer**: Uses the middleware's serialization format (CDR by default) to store messages independent of a live DDS session.
- **Recorder/Player nodes**: Underlying components that subscribe to topics (recording) or publish stored messages (playback) using standard ROS2 node APIs.

```mermaid
flowchart LR
    A[Live Topics] -->|subscribe| B[ros2 bag record]
    B --> C[Serializer CDR]
    C --> D[Storage Plugin sqlite3/mcap]
    D --> E[.db3 / .mcap file + metadata.yaml]
    E --> F[Storage Plugin]
    F --> G[Deserializer]
    G --> H[ros2 bag play]
    H -->|publish| I[Subscriber Nodes]
```

### Recording

**Basic Syntax**

```bash
ros2 bag record <topic_name> [<topic_name> ...]
```

**Key Points**

- Recording all topics currently visible on the graph:

```bash
ros2 bag record -a
```

- Recording specific topics:

```bash
ros2 bag record /odom /scan /cmd_vel
```

- Specifying an output directory name:

```bash
ros2 bag record -o my_bag_dir /odom /scan
```

- Excluding topics when recording all (regex-based):

```bash
ros2 bag record -a -x "/camera/.*"
```

- Recording with a compression mode:

```bash
ros2 bag record -a --compression-mode file --compression-format zstd
```

A bag "file" is actually a directory containing a `metadata.yaml` (topic list, message counts, durations, QoS profiles) and one or more storage files (e.g., `.db3` for sqlite3, `.mcap` for the MCAP backend).

### Playback

**Basic Syntax**

```bash
ros2 bag play <bag_directory>
```

**Key Points**

- Looping playback:

```bash
ros2 bag play my_bag_dir --loop
```

- Adjusting playback rate:

```bash
ros2 bag play my_bag_dir --rate 2.0
```

- Playing back specific topics only:

```bash
ros2 bag play my_bag_dir --topics /odom /scan
```

- Remapping topics during playback:

```bash
ros2 bag play my_bag_dir --remap /odom:=/odom_replay
```

- Starting playback paused, then stepping through messages (useful for debugging):

```bash
ros2 bag play my_bag_dir --start-paused
```

During a paused session, pressing the space bar in the terminal toggles play/pause; the `s` key (in supported versions) steps a single message forward. [Inference — exact key bindings for stepping vary by distro version; verify against the installed distribution's `ros2 bag play --help`.]

### QoS Considerations

`ros2 bag record` captures the QoS profile of each recorded topic in `metadata.yaml`. During playback, the player attempts to republish using compatible QoS settings, but mismatches can occur if the original publisher used non-default profiles (e.g., `BEST_EFFORT` reliability or a `TRANSIENT_LOCAL` durability). Overriding QoS at playback time is possible via a `--qos-profile-overrides-path` file supplying a YAML QoS specification per topic. This is relevant when replaying sensor topics (typically `BEST_EFFORT`) into nodes expecting `RELIABLE` subscriptions, since a mismatch will drop or block message delivery entirely depending on subscriber-side settings.

### Inspecting Bag Contents

```bash
ros2 bag info my_bag_dir
```

**Output**

```text
Files:             my_bag_dir_0.db3
Bag size:          482.3 MiB
Storage id:        sqlite3
Duration:          45.2s
Start:             Sep 27 2026 10:15:03.123 (1758960903.123)
End:               Sep 27 2026 10:15:48.301 (1758960948.301)
Messages:          9021
Topic information: Topic: /odom | Type: nav_msgs/msg/Odometry | Count: 4520 | Serialization Format: cdr
                    Topic: /scan | Type: sensor_msgs/msg/LaserScan | Count: 4501 | Serialization Format: cdr
```

### Programmatic API (rosbag2_py)

For custom recording/playback logic embedded in a node or script, the `rosbag2_py` Python bindings expose the same functionality:

```python
import rosbag2_py

def create_writer(uri: str, storage_id: str = "sqlite3") -> rosbag2_py.SequentialWriter:
    writer = rosbag2_py.SequentialWriter()
    storage_options = rosbag2_py.StorageOptions(uri=uri, storage_id=storage_id)
    converter_options = rosbag2_py.ConverterOptions(
        input_serialization_format="cdr",
        output_serialization_format="cdr"
    )
    writer.open(storage_options, converter_options)
    return writer
```

This pattern is used when selective, condition-triggered recording is needed (e.g., only recording after a fault is detected) rather than continuous CLI-based recording.

### Storage Backend Comparison

| Backend | File Extension | Notes |
| --- | --- | --- |
| sqlite3 | `.db3` | Default; broad tooling support; slower for very high-throughput topics |
| mcap | `.mcap` | Better performance for high-frequency data; growing ecosystem support (Foxglove, PlotJuggler) |

### Common Pitfalls

- **Disk space exhaustion**: Recording `-a` on systems with high-frequency image or point cloud topics can produce multi-gigabyte bags within seconds; use topic filtering or `--max-bag-size` to split output.
- **Clock source mismatch**: When `use_sim_time` was `true` during recording, playback must also set `use_sim_time` on downstream nodes, and `ros2 bag play --clock` may be needed to publish a `/clock` topic for simulation-time-dependent nodes.
- **Splitting bags for size control**:

```bash
ros2 bag record -a --max-bag-size 1073741824
```

### Related Topics

- rosbag2 Storage Plugin Architecture (mcap vs sqlite3 internals)
- Working with `/clock` and `use_sim_time` in ROS2
- QoS Profiles and Compatibility in ROS2
- PlotJuggler and Foxglove Studio for Bag Visualization
- Writing Custom rosbag2 Storage Plugins