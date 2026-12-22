## Data Recording with Rosbag and MCAP


### Overview

Debugging, validating, and improving a robot all depend on being able to capture what the system actually saw and did, then examine it later. **Data recording** captures messages from a running ROS 2 graph into persistent storage with timestamps. **Replay** re-publishes the recorded messages so that algorithms can be re-run against real data without the robot or the original environment.

In ROS 2 this is provided by **rosbag2**, a set of packages (`rosbag2_cpp`, `rosbag2_py`, `rosbag2_transport`, `ros2bag`, and storage plugins) that records subscribed topics, stores them through a pluggable **storage plugin**, and can replay them. **MCAP** is an open-source container file format for multimodal, timestamped log data. It is available as a rosbag2 storage plugin (`rosbag2_storage_mcap`) and is the default storage format in recent ROS 2 distributions. [Unverified: which storage plugin is the default depends on the distribution; Jazzy and later use MCAP by default, while earlier releases default to SQLite3. Check `ros2 bag record --help` on the installed release.]

**Key Points**

- A bag is a **time-indexed log of serialized messages** grouped by topic. It records data, not node state.
- rosbag2 stores messages in their **serialized form** (CDR by default), so recording does not need the message types to be deserialized.
- Storage is **pluggable**: `sqlite3` (the original) and `mcap` are the main options.
- MCAP supports chunking, compression, indexing, and embedded schemas, which enable fast seeking and tools that read bags without a ROS installation.
- Recording is a subscriber workload and subject to QoS compatibility, bandwidth, and disk throughput limits.
- Option names, defaults, and plugin availability vary between distributions, so confirm with `--help` for the installed release.

### Architecture

```mermaid
flowchart LR
    G["Running ROS 2 graph (topics)"] --> R["rosbag2 recorder node (subscriptions)"]
    R --> W["rosbag2_cpp Writer"]
    W --> C["Compression (optional, per file or per message)"]
    C --> S["Storage plugin"]
    S --> F1["sqlite3 (.db3)"]
    S --> F2["mcap (.mcap)"]
    F1 --> M["metadata.yaml"]
    F2 --> M
    M --> P["rosbag2 player (replay)"]
    F1 --> P
    F2 --> P
    P --> G2["Republished topics (and /clock)"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" font-family="sans-serif" font-size="12">
<title>Bag Directory and MCAP File Structure (svg_diagram)</title>
<rect x="0" y="0" width="720" height="340" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-weight="bold" font-size="14">Bag Directory and MCAP File Structure (svg_diagram)</text>
<rect x="30" y="50" width="230" height="130" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="145" y="72" text-anchor="middle" font-weight="bold">Bag directory: run_01/</text>
<text x="50" y="100" font-size="11">metadata.yaml</text>
<text x="50" y="120" font-size="11">run_01_0.mcap</text>
<text x="50" y="140" font-size="11">run_01_1.mcap (after split)</text>
<text x="50" y="160" font-size="11">...</text>
<rect x="330" y="45" width="360" height="250" rx="8" fill="#f3f4f6" stroke="#6b7280" />
<text x="510" y="67" text-anchor="middle" font-weight="bold">One MCAP file</text>
<rect x="350" y="80" width="320" height="28" rx="4" fill="#ede9fe" stroke="#6d28d9" />
<text x="510" y="99" text-anchor="middle" font-size="11">Magic + Header (profile, library)</text>
<rect x="350" y="116" width="320" height="28" rx="4" fill="#fef3c7" stroke="#b45309" />
<text x="510" y="135" text-anchor="middle" font-size="11">Schema and Channel records (type definitions, topics)</text>
<rect x="350" y="152" width="320" height="52" rx="4" fill="#dcfce7" stroke="#15803d" />
<text x="510" y="172" text-anchor="middle" font-size="11">Chunks (optionally compressed)</text>
<text x="510" y="190" text-anchor="middle" font-size="10">Message records: channel id, log time, publish time, data</text>
<rect x="350" y="212" width="320" height="28" rx="4" fill="#fee2e2" stroke="#b91c1c" />
<text x="510" y="231" text-anchor="middle" font-size="11">Message indexes, chunk indexes, statistics</text>
<rect x="350" y="248" width="320" height="28" rx="4" fill="#ede9fe" stroke="#6d28d9" />
<text x="510" y="267" text-anchor="middle" font-size="11">Summary section + Footer + Magic</text>
<line x1="260" y1="115" x2="328" y2="115" stroke="#374151" stroke-width="1.5" marker-end="url(#bagarrow)" />
<text x="360" y="320" text-anchor="middle" font-size="11">The summary and indexes at the end let readers seek by time and topic without scanning all data.</text>
</svg>

### Bag Anatomy

A rosbag2 recording is a **directory**, not a single file.



```
run_01/
├── metadata.yaml
├── run_01_0.mcap
└── run_01_1.mcap          # present only if the bag was split
```

`metadata.yaml` describes the bag: storage identifier, files, duration, message count, per-topic type, serialization format, and offered QoS profiles.

```yaml
rosbag2_bagfile_information:
  version: 9
  storage_identifier: mcap
  duration:
    nanoseconds: 62400000000
  starting_time:
    nanoseconds_since_epoch: 1718040000000000000
  message_count: 6840
  topics_with_message_count:
    - topic_metadata:
        name: /scan
        type: sensor_msgs/msg/LaserScan
        serialization_format: cdr
        offered_qos_profiles: ""
      message_count: 624
  compression_format: ""
  compression_mode: ""
  relative_file_paths:
    - run_01_0.mcap
```

The `version` number and field set vary by release. Treat the file as a rosbag2-managed artifact. When reindexing or moving a bag, move the **whole directory**.

#### Timestamps

Each stored message carries:

| Time | Meaning |
| --- | --- |
| **Receive (log) time** | When the recorder received the message (recorder's clock) |
| **Publish (source) time** | When the publisher stamped it, where available |
| `header.stamp` | Inside the message payload; set by the producing node, independent of storage times |

Replay uses the stored receive time to reproduce **inter-message timing**. Analysis of sensor data should usually use `header.stamp`, because receive time includes transport delay and recorder scheduling jitter.

### Storage Formats: SQLite3 and MCAP

| Aspect | `sqlite3` | `mcap` |
| --- | --- | --- |
| File extension | `.db3` | `.mcap` |
| Backing format | SQLite database (tables of topics and messages) | Open container format with chunks and indexes |
| Seeking by time | Via SQL index on timestamp | Chunk and message indexes in the summary section |
| Compression | rosbag2 file-level or message-level (zstd) | Built-in chunk compression (zstd, lz4) plus rosbag2 options |
| Crash robustness | Database journaling; generally recoverable | Streaming format; unfinished files can often be reindexed or recovered by tools. [Inference: recovery depends on how the file was cut off] |
| Tooling outside ROS | SQLite clients, rosbag2 | MCAP CLI, Foxglove, Python/C++/Go/Rust/TS libraries |
| Write throughput | Adequate for moderate data rates | Designed for high-rate streaming writes |
| Self-describing schemas | Message definitions not embedded in the database (rosbag2 can store them in newer versions) | Schemas embedded per channel |
| Typical default | Older distributions | Newer distributions |

Switching storage is a command-line choice:

```bash
ros2 bag record -s mcap /scan /odom
ros2 bag record --storage sqlite3 /scan /odom
```

#### MCAP Concepts

| Concept | Role |
| --- | --- |
| **Schema** | Describes a message type (name, encoding such as `ros2msg`, and the definition text) |
| **Channel** | A stream of messages under a topic name, linked to a schema and a message encoding (for example `cdr`) |
| **Message** | One record: channel id, sequence, log time, publish time, payload bytes |
| **Chunk** | A group of records compressed together; the unit of read/seek efficiency |
| **Attachment** | An embedded file (for example a calibration file or URDF) |
| **Metadata** | Named key-value records (run information, operator, git commit) |
| **Summary / indexes** | Statistics and indexes at the end of the file for fast access |

Because schemas are embedded, an MCAP file can be opened by tools without the original message packages installed, which simplifies sharing recordings.

#### MCAP Storage Configuration

Storage options are passed in a YAML file supplied with `--storage-config-file`:

```yaml
# mcap_options.yaml
noChunking: false
chunkSize: 4194304          # bytes per chunk (4 MiB)
compression: "Zstd"         # "None", "Lz4", or "Zstd"
compressionLevel: "Default" # "Fastest", "Fast", "Default", "Slow", "Slowest"
```

```bash
ros2 bag record -s mcap --storage-config-file mcap_options.yaml /scan /odom
```

Accepted keys and values vary by version of `rosbag2_storage_mcap`, and there are also named storage presets (for example `zstd_fast`, `zstd_small`) in newer releases. [Unverified: check the plugin documentation for the installed release.]

Chunk size trades off compression ratio and seek granularity: larger chunks compress better and reduce index overhead, but a reader must decompress a larger block to reach a single message and a crash can lose a larger unflushed chunk.

### Recording

#### Basic Commands

```bash
ros2 bag record -a                                   # every topic currently visible
ros2 bag record /scan /odom /tf /tf_static           # selected topics
ros2 bag record -o run_01 /scan /odom                # output name
ros2 bag record -e "/camera/.*" "/lidar/.*"          # regex include
ros2 bag record -a -x "/camera/.*/compressedDepth"   # all but excluded regex
ros2 bag record -a --exclude-topic-types sensor_msgs/msg/Image
ros2 bag record --include-hidden-topics -a
```

| Option | Purpose |
| --- | --- |
| `-a`, `--all` | Record all topics |
| `-e`, `--regex` | Record topics matching a regular expression |
| `-x`, `--exclude` | Exclude topics matching a regular expression |
| `-o`, `--output` | Output bag directory name |
| `-s`, `--storage` | Storage plugin identifier |
| `--storage-config-file` | Plugin-specific YAML options |
| `-b`, `--max-bag-size` | Split after this many bytes |
| `-d`, `--max-bag-duration` | Split after this many seconds |
| `--compression-mode` | `none`, `file`, or `message` |
| `--compression-format` | Currently `zstd` for rosbag2-level compression |
| `--qos-profile-overrides-path` | YAML with per-topic QoS overrides |
| `--custom-data KEY=VALUE` | Attach metadata (newer releases) |
| `--snapshot-mode` | Keep a ring buffer and write only on request |
| `--max-cache-size` | Size of the in-memory write cache |
| `--polling-interval` | Interval for discovering new topics (ms) |
| `--use-sim-time` | Timestamp with the simulated clock |
| `--include-unpublished-topics` | Record topics that have no publisher yet |

Option names and short flags differ across releases, so confirm with `ros2 bag record --help`.

**Output** (illustrative)



```
$ ros2 bag record -o run_01 /scan /odom /tf /tf_static
[INFO] [rosbag2_storage]: Opened database 'run_01/run_01_0.mcap' for READ_WRITE.
[INFO] [rosbag2_transport]: Listening for topics...
[INFO] [rosbag2_transport]: Subscribed to topic '/scan'
[INFO] [rosbag2_transport]: Subscribed to topic '/odom'
...
```

Stop with Ctrl+C. A clean shutdown finalizes indexes and metadata. Killing the recorder (`SIGKILL`, power loss) may leave an unindexed bag that needs recovery (see below).

#### What to Record

| Recording goal | Typical topics |
| --- | --- |
| Localization or SLAM debugging | `/scan` or point clouds, `/odom`, `/imu`, `/tf`, `/tf_static`, `/map`, `/initialpose` |
| Controller tuning | `/cmd_vel`, `/odom`, `/joint_states`, `/tf`, controller state topics |
| Perception development | Camera images, `CameraInfo`, point clouds, `/tf`, `/tf_static` |
| Navigation failures | Costmaps, plans, `/goal_pose`, `/behavior_tree_log`, diagnostics, `/rosout` |
| Full field-test archive | Most topics, with heavy ones compressed or excluded |

**Always include `/tf_static`** (and `/tf`), otherwise replayed data cannot be transformed. Also consider `/rosout`, `/diagnostics`, `/parameter_events`, and `/clock` (in simulation), because they explain *why* the system behaved as it did.

#### QoS and Recording

The recorder subscribes with QoS that must be compatible with each publisher. rosbag2 adapts automatically by inspecting publishers' offered QoS and choosing compatible settings. Overrides are available through a YAML file:

```yaml
# qos_overrides.yaml
/tf_static:
  history: keep_all
  durability: transient_local
  reliability: reliable
/scan:
  history: keep_last
  depth: 50
  reliability: best_effort
```

```bash
ros2 bag record --qos-profile-overrides-path qos_overrides.yaml /scan /tf_static
```

- **Transient-local topics** (for example `/tf_static`, `/map`): the recorder must subscribe with transient-local durability to receive the retained sample. Recent rosbag2 versions handle this automatically.
- **Best-effort sensor topics**: a reliable subscriber cannot connect to a best-effort publisher, so the recorder must use best effort, which can drop messages under load.
- The offered QoS profiles are written to the bag metadata and used on replay to republish with matching QoS.

#### Splitting Bags

Long recordings are split into multiple files for manageability and robustness:

```bash
ros2 bag record -a -b 1073741824 -d 600     # new file at 1 GiB or 600 s, whichever comes first
```

Split files are listed in `metadata.yaml` and read as one logical bag. Splitting limits the damage of a crash to the last file and keeps files transferable.

#### Compression

rosbag2 offers two levels in addition to MCAP's own chunk compression:

| Mode | Behavior | Trade-off |
| --- | --- | --- |
| `file` | Compress each finished bag file (zstd) | Compression happens after the file is closed; lowest recording overhead, but the uncompressed file must exist first |
| `message` | Compress each message before writing | Spreads CPU cost across recording; poorer ratio than chunk compression |
| MCAP chunk compression | Compress chunks inside the MCAP file | Usually the better choice with MCAP; configured in the storage config |

```bash
ros2 bag record -s mcap --storage-config-file mcap_options.yaml /image_raw   # chunk compression
ros2 bag record --compression-mode file --compression-format zstd /scan      # rosbag2-level
```

Avoid stacking multiple compression layers on the same data, since the second layer costs CPU and yields little. Image topics already using `compressed` transports (JPEG, PNG) will not shrink further.

#### Snapshot Mode

In snapshot mode, the recorder keeps the most recent data in memory and writes it to disk only on a trigger:

```bash
ros2 bag record --snapshot-mode --max-cache-size 536870912 -a
ros2 service call /rosbag2_recorder/snapshot rosbag2_interfaces/srv/Snapshot
```

This provides a "black box" that captures the seconds before a failure without writing continuously. The service name depends on the recorder node name.

#### Recorder Control Services

The recorder node exposes services such as `pause`, `resume`, `is_paused`, and `split_bagfile`, so an operator or supervisor can control recording from a launch file or script.

```bash
ros2 service call /rosbag2_recorder/pause rosbag2_interfaces/srv/Pause
ros2 service call /rosbag2_recorder/resume rosbag2_interfaces/srv/Resume
ros2 service call /rosbag2_recorder/split_bagfile rosbag2_interfaces/srv/SplitBagfile
```

Available services and their names vary by release.

#### Recording from a Launch File

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, ExecuteProcess
from launch.conditions import IfCondition
from launch.substitutions import LaunchConfiguration, PathJoinSubstitution
from launch_ros.substitutions import FindPackageShare


def generate_launch_description():
    storage_cfg = PathJoinSubstitution(
        [FindPackageShare("my_robot_bringup"), "config", "mcap_options.yaml"])

    return LaunchDescription([
        DeclareLaunchArgument("record", default_value="false"),
        DeclareLaunchArgument("bag_name", default_value="run"),
        ExecuteProcess(
            cmd=[
                "ros2", "bag", "record",
                "-o", LaunchConfiguration("bag_name"),
                "-s", "mcap",
                "--storage-config-file", storage_cfg,
                "-d", "600",
                "/tf", "/tf_static", "/scan", "/odom", "/imu", "/rosout",
            ],
            output="screen",
            condition=IfCondition(LaunchConfiguration("record")),
        ),
    ])
```

`ExecuteProcess` runs the CLI as a child process, which is simple and robust. For in-process recording inside a node, use the `rosbag2_py` API (below) or the `Recorder` component.

### Inspecting and Managing Bags

```bash
ros2 bag info run_01
ros2 bag info run_01 --verbose                 # per-topic QoS, extra metadata
ros2 bag reindex run_01                        # rebuild metadata (SQLite3 and some other cases)
ros2 bag convert -i run_01 -o convert.yaml     # rewrite using an output options file
```

**Output** (illustrative)



```
$ ros2 bag info run_01

Files:             run_01_0.mcap
Bag size:          48.2 MiB
Storage id:        mcap
Duration:          62.4s
Start:             Jun 10 2026 12:00:00.000 (1718020800.000)
End:               Jun 10 2026 12:01:02.400 (1718020862.400)
Messages:          6840
Topic information: Topic: /scan | Type: sensor_msgs/msg/LaserScan | Count: 624 | Serialization Format: cdr
                   Topic: /odom | Type: nav_msgs/msg/Odometry | Count: 3120 | Serialization Format: cdr
```

#### Converting and Merging with `ros2 bag convert`

`convert` reads one or more input bags and writes one or more output bags according to a YAML options file. It can change storage format, apply compression, **filter topics**, and **merge** bags.

```yaml
# convert.yaml: merge two bags, drop heavy topics, write MCAP with zstd
output_bags:
  - uri: merged
    storage_id: mcap
    storage_config_uri: mcap_options.yaml
    topic_type_exclude: ["sensor_msgs/msg/Image"]
    all_topics: true
```

```bash
ros2 bag convert -i run_01 -i run_02 -o convert.yaml
```

The supported keys of the options file depend on the release.

#### Recovery of Damaged Bags

| Situation | Typical action |
| --- | --- |
| `metadata.yaml` missing or inconsistent | `ros2 bag reindex <bag> -s <storage>` to rebuild metadata from the data files |
| Unfinalized MCAP (recorder killed) | Use the MCAP CLI `mcap recover` to rebuild the index and summary, then reindex the bag |
| Truncated last file | Recover what is readable; earlier split files are unaffected |
| Bag moved without metadata | Copy the whole directory; do not move only the data file |

```bash
mcap recover broken_0.mcap -o recovered_0.mcap
mcap info recovered_0.mcap
mcap doctor recovered_0.mcap
```

### Replay

```bash
ros2 bag play run_01
ros2 bag play run_01 --clock                       # publish /clock
ros2 bag play run_01 --rate 0.5                    # half speed
ros2 bag play run_01 --loop
ros2 bag play run_01 --start-offset 30             # skip first 30 s
ros2 bag play run_01 --topics /scan /odom /tf /tf_static
ros2 bag play run_01 --remap /scan:=/scan_replay
ros2 bag play run_01 -p                            # start paused
ros2 bag play run_01 --read-ahead-queue-size 2000
```

| Option | Purpose |
| --- | --- |
| `-r`, `--rate` | Playback speed multiplier |
| `-l`, `--loop` | Restart at the end |
| `--clock [HZ]` | Publish simulated time on `/clock` |
| `--start-offset` | Skip initial seconds |
| `--topics` | Play only the listed topics |
| `--remap` | Rename topics on replay |
| `--qos-profile-overrides-path` | Override publish QoS |
| `-p`, `--start-paused` | Begin paused |
| `--read-ahead-queue-size` | Messages buffered ahead of publishing |
| `--disable-keyboard-controls` | Do not capture the keyboard |
| `--exclude-topics` | Skip topics (newer releases) |

During playback, keyboard controls typically include space (pause or resume), `s`/arrow keys (step or change rate), depending on version.

#### Replay and Time

```mermaid
sequenceDiagram
    participant B as Bag (stored receive times)
    participant P as ros2 bag play --clock
    participant C as /clock topic
    participant N as Your nodes (use_sim_time true)
    B->>P: Messages with timestamps t_i
    P->>C: Publish simulated time derived from t_i
    P->>N: Publish message at (t_i - t_0) / rate after start
    N->>C: Read simulated time
    N->>N: TF lookups, timers, message_filters use sim time
```

When replaying with `--clock`:

1. Every node that consumes the data (including RViz2, `robot_state_publisher`, and localization) must run with `use_sim_time:=true`.
2. **Do not run live sources** (real drivers, a live `robot_state_publisher` publishing the same transforms) that publish the same topics as the bag, or the data will conflict, producing duplicate TF parents and flickering.
3. If the bag contains `/tf`, do not also run a node that publishes the same transforms from the same sources.

The scheduled replay time of message $i$ (wall clock) for playback rate $\rho$ is:

$$t^{\text{wall}}_i = t^{\text{start}}_{\text{wall}} + \frac{t_i - t_0}{\rho}$$

where $t_0$ is the first message's stored time and $t_i$ is that of message $i$. A rate $\rho = 2$ halves all gaps. Replay reproduces recorded **timing**, but heavy consumers may fall behind, because the player does not wait for subscribers.

#### Replaying Transient-Local Topics

For `/tf_static` and `/map`, the player republishes with transient-local durability (using the offered QoS saved in the metadata), so late-joining subscribers still receive the retained message. A bag recorded without the correct QoS profile can be replayed with an override file.

### Programmatic Access with `rosbag2_py`

#### Writing a Bag from Python

```python
import rosbag2_py
from rclpy.serialization import serialize_message
from std_msgs.msg import String


def write_bag(path: str):
    writer = rosbag2_py.SequentialWriter()
    storage_options = rosbag2_py.StorageOptions(uri=path, storage_id="mcap")
    converter_options = rosbag2_py.ConverterOptions(
        input_serialization_format="cdr", output_serialization_format="cdr")
    writer.open(storage_options, converter_options)

    topic = rosbag2_py.TopicMetadata(
        id=0, name="/chatter", type="std_msgs/msg/String",
        serialization_format="cdr")
    writer.create_topic(topic)

    for i in range(100):
        msg = String(data=f"hello {i}")
        timestamp_ns = i * 100_000_000          # 10 Hz, starting at 0
        writer.write("/chatter", serialize_message(msg), timestamp_ns)
    # Writer is finalized when it goes out of scope or is deleted


if __name__ == "__main__":
    write_bag("generated_bag")
```

The `TopicMetadata` constructor signature (for example whether an `offered_qos_profiles` argument is required) varies between releases.

#### Reading a Bag from Python

```python
import rosbag2_py
from rclpy.serialization import deserialize_message
from rosidl_runtime_py.utilities import get_message


def read_bag(path: str, topic_filter=None):
    reader = rosbag2_py.SequentialReader()
    reader.open(
        rosbag2_py.StorageOptions(uri=path, storage_id="mcap"),
        rosbag2_py.ConverterOptions("cdr", "cdr"))

    if topic_filter:
        reader.set_filter(rosbag2_py.StorageFilter(topics=topic_filter))

    type_map = {t.name: t.type for t in reader.get_all_topics_and_types()}

    while reader.has_next():
        topic, raw, stamp_ns = reader.read_next()
        msg_type = get_message(type_map[topic])
        msg = deserialize_message(raw, msg_type)
        yield topic, stamp_ns, msg


if __name__ == "__main__":
    for topic, t, msg in read_bag("run_01", ["/odom"]):
        p = msg.pose.pose.position
        print(f"{t * 1e-9:.3f}s x={p.x:.2f} y={p.y:.2f}")
```

Reading deserializes messages, which requires the message packages to be installed and sourced. Reading raw bytes without deserialization is faster when only counting or copying.

#### Extracting Time-Series with pandas

```python
import pandas as pd

rows = []
for topic, t, msg in read_bag("run_01", ["/odom"]):
    rows.append({
        "t": t * 1e-9,
        "x": msg.pose.pose.position.x,
        "y": msg.pose.pose.position.y,
        "vx": msg.twist.twist.linear.x,
    })
df = pd.DataFrame(rows).set_index("t")
print(df.describe())
```

For large bags, filter by topic and process in streaming fashion to avoid loading everything into memory.

#### Writing a Bag Without ROS: the `mcap` Python Library

MCAP files can be created and read with the standalone `mcap` and `mcap-ros2-support` packages, with no ROS installation:

```python
from mcap.reader import make_reader
from mcap_ros2.reader import read_ros2_messages

with open("run_01/run_01_0.mcap", "rb") as f:
    for msg in read_ros2_messages(f, topics=["/odom"]):
        t_ns = msg.log_time_ns
        x = msg.ros_msg.pose.pose.position.x
        print(t_ns, x)
```

This works because the schema (message definition) is embedded in each channel. It is convenient for analysis in notebooks and cloud pipelines.

### The MCAP Command-Line Tool

The `mcap` CLI works directly on `.mcap` files:

```bash
mcap info run_01_0.mcap                     # summary: duration, channels, counts, compression
mcap list channels run_01_0.mcap
mcap list chunks run_01_0.mcap
mcap cat run_01_0.mcap --topics /odom --json | head
mcap filter run_01_0.mcap -y /scan -o scan_only.mcap          # keep matching topics
mcap filter run_01_0.mcap -S 1718020810 -E 1718020830 -o clip.mcap   # time range (units vary by version)
mcap merge a.mcap b.mcap -o merged.mcap
mcap compress input.mcap -o output.mcap --compression zstd
mcap decompress input.mcap -o output.mcap
mcap recover broken.mcap -o recovered.mcap
mcap doctor run_01_0.mcap
```

Flags change between CLI versions, so check `mcap --help`. These tools operate on single `.mcap` files. For a multi-file rosbag2 directory, run them per file or use `ros2 bag convert`.

### Bandwidth, Storage, and Throughput Planning

#### Estimating Data Rate

The write rate of a recording is the sum over recorded topics of publication rate times serialized message size:

$$R_{\text{write}} = \sum_{k=1}^{K} f_k \, s_k$$

where $f_k$ is the rate (Hz) and $s_k$ the serialized size (bytes) of topic $k$. Example: a $640 \times 480$ RGB8 image has $s = 640 \times 480 \times 3 = 921{,}600$ bytes, so at $f = 30$ Hz it adds about $27.6$ MB/s. A 16-beam lidar point cloud of $\approx 300{,}000$ bytes at 10 Hz adds about $3$ MB/s. [Inference: actual sizes depend on field layout, padding, and point count.]

Storage needed for a recording of duration $T$ with compression ratio $c$ (compressed size over original):

$$S = c \cdot R_{\text{write}} \cdot T$$

For example, $R_{\text{write}} = 30$ MB/s over $T = 3600$ s gives about 108 GB uncompressed. If $c = 0.5$, about 54 GB.

Raw images compress moderately; already-compressed images (JPEG) and noisy point clouds compress poorly. Measure the ratio on representative data instead of assuming one.

#### Disk and CPU Considerations

| Concern | Guidance |
| --- | --- |
| Disk throughput | Use an SSD or NVMe for high-rate topics; confirm sustained write speed exceeds $R_{\text{write}}$ with margin |
| CPU load of compression | zstd levels trade CPU for size; lower levels or `lz4` help on weak CPUs |
| Write cache | `--max-cache-size` buffers bursts; too small causes drops, too large uses memory and risks losing more data in a crash |
| Dropped messages | Visible as gaps in `ros2 topic hz` of the replay or as count mismatches versus expected rate; the recorder may log queue overflow warnings |
| Network recording | Recording on a remote machine adds DDS traffic equal to the subscribed topics; prefer recording on the robot for heavy topics |
| Filesystem | Prefer a filesystem with large-file support and avoid network mounts for primary recording |

#### Reducing Volume

- Exclude topics not needed for the question being studied.
- Record **compressed** image transports (`compressed`, `theora`) instead of raw, or both only when necessary.
- Downsample or throttle debug topics at the source.
- Use MCAP with zstd chunk compression.
- Split bags and offload completed files asynchronously.

### Time-Related Practices

| Practice | Reason |
| --- | --- |
| Record `/clock` in simulation, and record with `--use-sim-time` | Keeps bag timestamps aligned with simulation time |
| Keep wall-clock sync (NTP or PTP) on multi-machine robots | Consistent `header.stamp` values and receive times |
| Use `header.stamp` for analysis, receive time for transport diagnostics | Receive time includes network and scheduling delay |
| Do not mix sim-time and wall-time recordings in one analysis without care | Timestamps differ by an arbitrary offset |
| Record `/tf` and `/tf_static` together | Transform queries need both |

### Data Management and Metadata

A recording is only valuable if it can be found and understood later.

- **Naming:** include robot id, date, location, and scenario (`robot1_2026-06-10_lab_nav01`).
- **Metadata:** attach run information (software git commit, parameters file, operator notes, hardware revision) using `--custom-data` or an MCAP **metadata record**, or store a sidecar `README` in the bag directory.
- **Attachments:** embed URDF, calibration files, and parameter dumps (`ros2 param dump`) as MCAP attachments or alongside the bag.
- **Versioning of message definitions:** if an interface changes, old bags still contain their embedded schemas (MCAP) but replay requires matching message packages for deserialization on the ROS side. Keep old interface versions available, or convert the data.
- **Indexing:** keep a catalog (database or spreadsheet) of bags, durations, topics, and tags to find relevant runs.
- **Retention:** define policies for raw archives versus derived datasets, and consider storage cost and privacy.
- **Privacy and security:** camera images, microphones, and location data can identify people or sensitive sites. Handle, store, and share bags according to the applicable data policy, and consider anonymization of faces and license plates before sharing.

### Workflows

#### Debugging a Navigation Failure

```bash
# 1. During tests, record with a ring buffer or full recording
ros2 bag record -s mcap -o nav_fail_01 /tf /tf_static /scan /odom /imu /map \
  /global_costmap/costmap /local_costmap/costmap /plan /cmd_vel /rosout /diagnostics

# 2. Inspect
ros2 bag info nav_fail_01

# 3. Replay with sim time, only inputs (not the outputs under test)
ros2 bag play nav_fail_01 --clock --topics /tf_static /scan /odom /imu /map

# 4. Run the modified algorithm against the same input
ros2 launch my_robot_navigation navigation.launch.py use_sim_time:=true
```

Replay **inputs** (sensors, odometry), not the **outputs** (commands, plans) of the node being tested. Otherwise recorded outputs compete with the live outputs.

#### Regression Testing with Bags

```mermaid
flowchart TD
    A["Curated bag of a known scenario"] --> B["Replay inputs with --clock"]
    B --> C["Run algorithm under test (use_sim_time true)"]
    C --> D["Record outputs to a new bag"]
    D --> E["Extract metrics (RMSE, success flags, timing)"]
    E --> F{"Within thresholds?"}
    F -- Yes --> G["Pass"]
    F -- No --> H["Fail and attach output bag as CI artifact"]
```

A deterministic comparison is difficult because replay timing, thread scheduling, and nondeterministic algorithms (sampling-based planners, particle filters with random seeds) vary between runs. [Inference: use tolerance-based metrics and fixed random seeds where possible, and consider playing back faster than real time only if the algorithm is time-agnostic.]

#### Building Datasets for Learning or Evaluation

- Record synchronized sensor streams with calibrations as attachments.
- Extract and export frames or point clouds with `rosbag2_py` or the `mcap` libraries into dataset formats.
- Keep the original bag as the source of truth, and treat exports as derived.

### Visualization and Tooling Around Bags

| Tool | Use |
| --- | --- |
| **Foxglove** | Opens MCAP and rosbag2 directories directly, with 3D, plots, images, and raw message panels, without a running ROS graph |
| **PlotJuggler** | Loads bags for time-series plots and transformations |
| **RViz2 + `ros2 bag play`** | 3D inspection of replayed data |
| **`rqt_bag`** | GUI timeline view of a bag (availability varies by distribution) |
| **`mcap` CLI** | Summaries, filtering, merging, recovery |
| **Custom `rosbag2_py` scripts** | Metric extraction, dataset export |

### Common Pitfalls

- **Forgetting `/tf_static`:** replayed data cannot be placed in the frame tree. Always record it, and verify with `ros2 bag info`.
- **Zero or low message counts for a topic:** QoS mismatch (reliable recorder against best-effort publisher without override), topic not publishing during recording, or a name typo. Check `ros2 topic info -v` before recording.
- **Recording started before publishers:** with `-a`, topics are discovered by polling, and new topics can be missed or begin late. Use explicit topic lists, or `--include-unpublished-topics` where needed.
- **Dropped messages under load:** disk too slow, cache too small, or CPU saturated by compression. Lower rates, adjust compression, enlarge the cache, or use faster storage.
- **Replay without `--clock`, or with mismatched `use_sim_time`:** timers, TF lookups, and `message_filters` misbehave. Consumers must use `use_sim_time:=true` when `/clock` is published.
- **Live and replayed sources both active:** two publishers of `/tf` or `/scan` produce flickering and conflicting data.
- **Replaying outputs of the node under test:** recorded commands and plans interfere with live ones.
- **Moved or renamed files:** moving only the `.mcap`/`.db3` file without `metadata.yaml`, or editing relative paths, breaks the bag. Move the directory, then reindex if needed.
- **Killed recorder, unfinalized file:** recover with `mcap recover` or `ros2 bag reindex`.
- **Missing message packages during deserialization:** replay with ROS needs the interface packages; tools that use embedded MCAP schemas do not.
- **Message definition changes between recording and replay:** field changes can break deserialization. Preserve interface versions or convert data.
- **Large uncompressed image recordings:** fill disks quickly. Estimate $R_{\text{write}}$ first.
- **Assuming replay equals the original run:** replay reproduces inputs and timing, not hidden state, nondeterminism, or hardware effects.
- **Mixing clocks:** bags recorded with sim-time and wall-time cannot be compared directly.
- **Treating `ros2 bag convert` options and CLI flags as stable:** option names and YAML keys vary between releases. Verify with the documentation of the installed distribution.
- **Privacy oversights:** sharing raw bags without reviewing image, audio, or location content.

**Conclusion**

rosbag2 gives ROS 2 a standard way to capture, inspect, and replay system data, and MCAP provides a modern, indexed, schema-embedded container that scales to high-rate multimodal logging and works with tools outside ROS. Reliable recording depends on choosing the right topics (always including `/tf` and `/tf_static`), matching QoS, budgeting disk and CPU for the aggregate data rate $R_{\text{write}} = \sum_k f_k s_k$, splitting and compressing sensibly, and finalizing files cleanly. Reliable replay depends on a consistent simulated clock, replaying inputs rather than outputs, and avoiding duplicate live publishers. Combined with disciplined metadata, version-controlled interfaces, and analysis through `rosbag2_py`, the `mcap` tools, Foxglove, or PlotJuggler, recorded data becomes a reproducible basis for debugging, regression testing, and dataset building.

**Related Topics**

- Quality of Service profiles and recorder-publisher compatibility
- MCAP specification, custom profiles, and non-ROS writers (C++, Rust, Go, TypeScript)
- Foxglove and PlotJuggler workflows for bag analysis
- `image_transport` and point cloud compression for efficient recording
- Time synchronization (NTP, PTP) and `message_filters` for multi-sensor alignment
- Simulation time, `/clock`, and deterministic replay strategies
- CI regression pipelines with bag-based scenarios and metric thresholds
- Data governance, anonymization, and retention for robot-collected data
- Cloud upload, indexing, and fleet-scale log management